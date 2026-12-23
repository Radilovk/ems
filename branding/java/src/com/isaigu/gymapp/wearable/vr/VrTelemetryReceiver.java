package com.isaigu.gymapp.wearable.vr;

import android.content.Context;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.os.Process;
import android.util.Log;

import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.SocketException;
import java.net.SocketTimeoutException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/**
 * UDP gateway for the Quest 3 OpenXR haptic layer (vr-bridge/quest-layer). One thread does everything:
 * receive, pairing (ACK), clock sync (PING every {@link #PING_INTERVAL_MS}), session / sequence filtering,
 * staleness drop and dispatch to the {@link VrHapticSink}. One headset at a time; a new game session
 * (new HELLO session id) replaces the old one. A game's own impulse controls (T_CTRL, XEMS Studio's dock) go to the
 * {@link VrControlSink} and are answered with a T_STATE — only from the paired headset's address.
 */
public final class VrTelemetryReceiver implements Runnable {
    private static final String TAG = "XemsVr";

    public static final int PING_INTERVAL_MS = 250;
    public static final int LINK_TIMEOUT_MS = 5000;
    public static final int DEFAULT_MAX_STALE_MS = 60;

    private final VrHapticSink sink;
    private final int port;
    private final long maxStaleNs;
    private final Context context;
    private final VrClockSync clock = new VrClockSync();

    private final byte[] rx = new byte[1500];            // T_APPS: the headset's games, up to 1200 B
    private final ByteBuffer rxb = ByteBuffer.wrap(rx).order(ByteOrder.LITTLE_ENDIAN);
    private final byte[] tx = new byte[VrWire.HEADER];
    private final ByteBuffer txb = ByteBuffer.wrap(tx).order(ByteOrder.LITTLE_ENDIAN);
    private final DatagramPacket rxp = new DatagramPacket(rx, rx.length);
    private final DatagramPacket txp = new DatagramPacket(tx, tx.length);
    private final byte[] stx = new byte[VrWire.LEN_STATE];
    private final ByteBuffer stxb = ByteBuffer.wrap(stx).order(ByteOrder.LITTLE_ENDIAN);
    private final DatagramPacket stxp = new DatagramPacket(stx, stx.length);
    private volatile VrControlSink control;
    private volatile VrZoneSink zones;
    private volatile VrViewSink views;
    private volatile VrPoseSink poses;
    private volatile VrSoundSink sounds;
    private volatile VrHeadsetSink headset;

    /** HELLO name of the bHaptics listener (bhaptics-spy/): it may run beside a patched game's layer. */
    public static final String LISTENER = "xems-bhaptics-spy";
    // The listener as a second peer while the layer of a patched game is the main one — receiver thread only.
    private InetAddress auxAddr;
    private int auxPort;
    private int auxSession;
    private boolean auxUp;
    private long auxLastRxNs;
    private int auxLastSeq;
    private boolean auxHaveSeq;
    /** Where the listener answers (main peer or aux), for the tablet's notes and app commands; null = not linked. */
    private volatile InetSocketAddress listenerTo;

    private volatile boolean running;
    private volatile DatagramSocket socket;
    private Thread thread;
    private WifiManager.WifiLock wifiLock;
    private WifiManager.MulticastLock mcLock;

    // Peer state — receiver thread only.
    private InetAddress peerAddr;
    private int peerPort;
    private int peerSession;
    private boolean peerUp;
    private String peerApp = "";
    private long lastRxNs;
    private long nextPingNs;
    private int txSeq;
    private int lastSeq;
    private boolean haveSeq;

    // Stats — read from any thread.
    private volatile long statHaptics;
    private volatile long statStale;
    private volatile long statReordered;
    private volatile long statLastLatencyNs = -1;
    private volatile long statRttNs = -1;

    /** @param context may be null (no Wi-Fi locks — host tests). */
    public VrTelemetryReceiver(Context context, VrHapticSink sink) {
        this(context, sink, VrWire.PORT, DEFAULT_MAX_STALE_MS);
    }

    public VrTelemetryReceiver(Context context, VrHapticSink sink, int port, int maxStaleMs) {
        this.context = context == null ? null : context.getApplicationContext();
        this.sink = sink;
        this.port = port;
        this.maxStaleNs = maxStaleMs * 1000000L;
    }

    /** The game's impulse dock (null = T_CTRL ignored). Set before {@link #start}. */
    /** Zone hits (the bHaptics listener on the headset); optional. */
    public void setZoneSink(VrZoneSink z) {
        zones = z;
    }

    public void setControl(VrControlSink c) {
        control = c;
    }

    /** The game's VIEW for the trainer (XEMS Studio coach.gd); optional. */
    public void setViewSink(VrViewSink v) {
        views = v;
    }

    /** The layer's head + hands (any patched game); optional. */
    public void setPoseSink(VrPoseSink p) {
        poses = p;
    }

    /** The headset's sound, 8 bands every 10 ms (the bHaptics listener's SoundTap). */
    public void setSoundSink(VrSoundSink s) {
        sounds = s;
    }

    /** The headset agent (the listener's games, what is in front); optional. */
    public void setHeadsetSink(VrHeadsetSink h) {
        headset = h;
    }

    /** The listener's address while it is linked (main peer or beside a layer), else null. Any thread. */
    public InetSocketAddress listener() {
        return listenerTo;
    }

    /** One datagram to the game (the trainer's CMD) — any thread but the main one. */
    public void sendRaw(byte[] data, InetAddress to, int toPort) {
        DatagramSocket s = socket;
        if (s == null || !running || to == null) return;
        try {
            s.send(new DatagramPacket(data, data.length, to, toPort));
        } catch (Exception e) {
            if (running) Log.w(TAG, "send cmd", e);
        }
    }

    public synchronized void start() throws SocketException {
        if (running) return;
        DatagramSocket s = new DatagramSocket(null);
        s.setReuseAddress(true);
        s.setBroadcast(true);
        s.setReceiveBufferSize(64 * 1024);
        try {
            s.setTrafficClass(0xB8);  // DSCP EF -> WMM voice queue
        } catch (SocketException ignored) {
        }
        s.bind(new InetSocketAddress(port));
        socket = s;
        acquireWifi();
        running = true;
        thread = new Thread(this, "xems-vr-rx");
        thread.start();
    }

    public synchronized void stop() {
        if (!running) return;
        running = false;
        DatagramSocket s = socket;
        if (s != null) s.close();
        try {
            if (thread != null) thread.join(500);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
        thread = null;
        releaseWifi();
    }

    public boolean isLinked() {
        return peerUp;
    }

    public long haptics() {
        return statHaptics;
    }

    public long droppedStale() {
        return statStale;
    }

    public long droppedReordered() {
        return statReordered;
    }

    /** Last delivered event: Quest call -> tablet receive, ns (-1 = unsynced). */
    public long lastLatencyNs() {
        return statLastLatencyNs;
    }

    public long rttNs() {
        return statRttNs;
    }

    @Override
    public void run() {
        try {
            Process.setThreadPriority(Process.THREAD_PRIORITY_URGENT_AUDIO);
        } catch (Throwable ignored) {
        }
        DatagramSocket s = socket;
        while (running) {
            long now = System.nanoTime();
            if (peerUp && now - lastRxNs > LINK_TIMEOUT_MS * 1000000L) linkDown();
            if (auxUp && now - auxLastRxNs > LINK_TIMEOUT_MS * 1000000L) auxDown();
            if (peerUp && now >= nextPingNs) {
                sendSmall(s, VrWire.T_PING, now);
                nextPingNs = now + PING_INTERVAL_MS * 1000000L;
            }
            long waitNs = peerUp ? nextPingNs - System.nanoTime() : 1000000000L;
            try {
                s.setSoTimeout((int) Math.max(1, waitNs / 1000000L));
                rxp.setLength(rx.length);
                s.receive(rxp);
            } catch (SocketTimeoutException e) {
                continue;
            } catch (Exception e) {
                if (running) Log.w(TAG, "receive", e);
                break;
            }
            try {
                handle(s, rxp.getLength(), System.nanoTime());
            } catch (RuntimeException e) {
                Log.e(TAG, "dispatch", e);  // a faulty sink must not kill the link (stops would be lost)
            }
        }
        if (peerUp) linkDown();
    }

    private void handle(DatagramSocket s, int len, long t3) {
        if (len < VrWire.HEADER) return;
        if (rxb.getInt(0) != VrWire.MAGIC || (rx[4] & 0xFF) != VrWire.VERSION) return;
        int type = rx[5] & 0xFF;
        int session = rxb.getInt(8);
        int seq = rxb.getInt(12);
        long tNs = rxb.getLong(16);
        InetAddress from = rxp.getAddress();
        int fromPort = rxp.getPort();

        if (type == VrWire.T_CTRL) {
            // The game itself (its own socket, not the layer's): only from the headset the layer is paired with.
            VrControlSink c = control;
            if (len >= VrWire.LEN_CTRL && c != null && peerUp && from.equals(peerAddr)) {
                c.onVrControl(rx[24] & 0xFF, rx[25] & 0xFF, rxb.getInt(28));
                sendState(s, c, from, fromPort, session, t3);
            }
            return;
        }
        if (type == VrWire.T_VIEW) {
            // The game's own socket too: only from the headset the layer is paired with.
            VrViewSink v = views;
            if (len >= VrWire.LEN_VIEW && v != null && peerUp && from.equals(peerAddr)) {
                v.onVrView(VrView.parse(rxb, t3 / 1000000L), from, fromPort);
            }
            return;
        }
        boolean fromPeer = peerUp && session == peerSession && fromPort == peerPort && from.equals(peerAddr);
        if (!fromPeer) {
            if (auxUp && session == auxSession && fromPort == auxPort && from.equals(auxAddr)) {
                handleAux(s, type, len, seq, t3);
                return;
            }
            // Only a HELLO opens a session (it carries the app name); anything else from a stranger is ignored.
            if (type != VrWire.T_HELLO || len < VrWire.LEN_HELLO) return;
            String name = helloName();
            if (LISTENER.equals(name) && peerUp && !LISTENER.equals(peerApp)) {
                // a patched game's layer is paired: the listener runs beside it instead of taking its place
                auxAddr = from;
                auxPort = fromPort;
                auxSession = session;
                auxUp = true;
                auxHaveSeq = false;
                auxLastRxNs = t3;
                listenerTo = new InetSocketAddress(from, fromPort);
                Log.i(TAG, "listener beside " + peerApp + " @" + from.getHostAddress());
                sendSmallTo(s, VrWire.T_ACK, t3, from, fromPort, session);
                return;
            }
            adopt(from, fromPort, session);
            if (LISTENER.equals(name)) {
                auxDown();
                listenerTo = new InetSocketAddress(from, fromPort);
            } else if (listenerTo != null && !auxUp) {
                listenerTo = null;
            }
        }
        lastRxNs = t3;

        switch (type) {
            case VrWire.T_HELLO:
                if (!fromPeer) {
                    peerApp = helloName();
                    peerUp = true;
                    Log.i(TAG, "link up " + peerApp + " @" + from.getHostAddress() + ":" + fromPort);
                    sink.onVrLink(true, peerApp);
                }
                sendSmall(s, VrWire.T_ACK, t3);
                if (!fromPeer) {
                    sendSmall(s, VrWire.T_PING, System.nanoTime());
                    nextPingNs = System.nanoTime() + PING_INTERVAL_MS * 1000000L;
                }
                return;
            case VrWire.T_PONG:
                if (len < VrWire.LEN_PONG) return;
                if (clock.add(rxb.getLong(24), rxb.getLong(32), tNs, t3)) statRttNs = clock.rttNs();
                return;
            case VrWire.T_HAPTIC:
                if (len < VrWire.LEN_HAPTIC || !inOrder(seq)) return;
                onHaptic(seq, tNs, t3);
                return;
            case VrWire.T_POSE: {
                VrPoseSink ps = poses;
                if (len >= VrWire.LEN_POSE && ps != null) ps.onVrPose(VrPose.parse(rxb, t3 / 1000000L), from, fromPort);
                return;
            }
            case VrWire.T_AUDIO: {
                VrSoundSink ss = sounds;
                if (len < VrWire.LEN_AUDIO || ss == null) return;
                float[] bands = new float[8];
                for (int i = 0; i < 8; i++) bands[i] = rxb.getFloat(32 + i * 4);
                // capture time on the tablet's clock; before the clock settles, assume ~15 ms on the way
                long capNs = clock.synced() ? clock.toTablet(tNs) : t3 - 15000000L;
                ss.onVrSound(capNs, t3, rx[24] & 0xFF, rxb.getInt(28) & 0xFFFFFFFFL, bands, rxb.getFloat(64),
                        rxb.getFloat(68));
                return;
            }
            case VrWire.T_ZHIT:
                if (len < VrWire.LEN_ZHIT || !inOrder(seq)) return;
                onZoneHit(seq, tNs, t3);
                return;
            case VrWire.T_APPS:
            case VrWire.T_NOW:
                onHeadset(type, len);
                return;
            case VrWire.T_STOP:
                if (len < VrWire.LEN_STOP || !inOrder(seq)) return;
                // Never dropped as stale: a late stop is still a stop.
                int reason = rx[25] & 0xFF;
                sink.onVrStop(rx[24] & 0xFF, reason, clock.synced() ? clock.toTablet(tNs) : t3);
                if (reason == VrWire.SR_SHUTDOWN) {  // game closed: drop the link now, not after the timeout
                    peerUp = false;
                    Log.i(TAG, "link closed " + peerApp);
                    sink.onVrLink(false, peerApp);
                }
                return;
            default:
        }
    }

    private String helloName() {
        int n = Math.min(rx[VrWire.HEADER + 2] & 0xFF, VrWire.LEN_HELLO - VrWire.HEADER - 3);
        return new String(rx, VrWire.HEADER + 3, n, java.nio.charset.Charset.forName("UTF-8"));
    }

    /** The listener beside a layer: its heartbeat, zone hits, sound and the headset agent. */
    private void handleAux(DatagramSocket s, int type, int len, int seq, long t3) {
        auxLastRxNs = t3;
        switch (type) {
            case VrWire.T_HELLO:
                sendSmallTo(s, VrWire.T_ACK, t3, auxAddr, auxPort, auxSession);
                return;
            case VrWire.T_ZHIT:
                if (len < VrWire.LEN_ZHIT) return;
                if (auxHaveSeq && seq - auxLastSeq <= 0) return;
                auxHaveSeq = true;
                auxLastSeq = seq;
                onZoneHit(seq, rxb.getLong(16), t3);
                return;
            case VrWire.T_AUDIO: {
                VrSoundSink ss = sounds;
                if (len < VrWire.LEN_AUDIO || ss == null) return;
                float[] bands = new float[8];
                for (int i = 0; i < 8; i++) bands[i] = rxb.getFloat(32 + i * 4);
                // the clock is synced to the layer, not to the listener: ~15 ms on the way
                ss.onVrSound(t3 - 15000000L, t3, rx[24] & 0xFF, rxb.getInt(28) & 0xFFFFFFFFL, bands,
                        rxb.getFloat(64), rxb.getFloat(68));
                return;
            }
            case VrWire.T_APPS:
            case VrWire.T_NOW:
                onHeadset(type, len);
                return;
            default:
        }
    }

    private void auxDown() {
        if (auxUp) Log.i(TAG, "listener gone");
        auxUp = false;
        if (!(peerUp && LISTENER.equals(peerApp))) listenerTo = null;
    }

    private void onHeadset(int type, int len) {
        VrHeadsetSink h = headset;
        if (h == null) return;
        java.nio.charset.Charset u = java.nio.charset.Charset.forName("UTF-8");
        if (type == VrWire.T_NOW) {
            if (len < VrWire.LEN_NOW) return;
            int n = Math.min(rx[25] & 0xFF, VrWire.TEXT_MAX);
            h.onHeadsetNow(rx[24] & 0xFF, new String(rx, 28, n, u));
        } else {
            int n = Math.min(rxb.getShort(26) & 0xFFFF, len - 28);
            if (n < 0) return;
            h.onHeadsetApps(rx[24] & 0xFF, rx[25] & 0xFF, new String(rx, 28, n, u));
        }
    }

    private void onHaptic(int seq, long tNs, long t3) {
        long eventNs = t3;
        long latency = -1;
        if (clock.synced()) {
            eventNs = clock.toTablet(tNs);
            latency = Math.max(0, t3 - eventNs);
            if (latency > maxStaleNs) {
                statStale++;
                return;
            }
        }
        int hand = rx[24] & 0xFF;
        int flags = rx[25] & 0xFF;
        float amp = rxb.getFloat(28);
        if (!(amp > 0f)) amp = 0f;
        else if (amp > 1f) amp = 1f;
        long durUs = rxb.getInt(32) & 0xFFFFFFFFL;
        float hz = rxb.getFloat(36);
        statLastLatencyNs = latency;
        statHaptics++;
        sink.onVrHaptic(new VrHapticEvent(hand, amp, durUs, hz, flags, seq, eventNs, latency, peerApp));
    }

    private void onZoneHit(int seq, long tNs, long t3) {
        VrZoneSink z = zones;
        if (z == null) return;
        long eventNs = t3;                    // a hit 100 ms late is still a hit: no clock, no staleness for zones
        int n = Math.min(rx[28] & 0xFF, VrWire.ZHIT_LEVELS);
        int[] lv = new int[n];
        for (int i = 0; i < n; i++) {
            lv[i] = Math.min(100, rx[32 + i] & 0xFF);
        }
        long lat = clock.synced() ? Math.max(0L, t3 - clock.toTablet(tNs)) : -1L;     // measured, never waited for
        z.onVrZoneHit(new VrZoneHit(rx[24] & 0xFF, rxb.getShort(26) & 0xFFFF, lv, eventNs, seq, lat));
    }

    /** Wrap-safe: rejects duplicates and anything older than the newest packet seen. */
    private boolean inOrder(int seq) {
        if (haveSeq && seq - lastSeq <= 0) {
            statReordered++;
            return false;
        }
        haveSeq = true;
        lastSeq = seq;
        return true;
    }

    private void adopt(InetAddress addr, int p, int session) {
        if (peerUp) linkDown();
        peerAddr = addr;
        peerPort = p;
        peerSession = session;
        haveSeq = false;
        clock.reset();
        statRttNs = -1;
        statLastLatencyNs = -1;
    }

    private void linkDown() {
        peerUp = false;
        if (LISTENER.equals(peerApp) && !auxUp) listenerTo = null;
        auxUp = false;                         // the layer left: the listener's next HELLO makes it the main peer
        Log.i(TAG, "link down " + peerApp);
        sink.onVrStop(VrWire.HAND_BOTH, VrWire.SR_SHUTDOWN, System.nanoTime());
        sink.onVrLink(false, peerApp);
    }

    private void sendSmall(DatagramSocket s, int type, long tNs) {
        sendSmallTo(s, type, tNs, peerAddr, peerPort, peerSession);
    }

    private void sendSmallTo(DatagramSocket s, int type, long tNs, InetAddress addr, int toPort, int session) {
        txb.putInt(0, VrWire.MAGIC);
        tx[4] = (byte) VrWire.VERSION;
        tx[5] = (byte) type;
        txb.putShort(6, (short) 0);
        txb.putInt(8, session);
        txb.putInt(12, txSeq++);
        txb.putLong(16, tNs);
        txp.setAddress(addr);
        txp.setPort(toPort);
        try {
            s.send(txp);
        } catch (Exception e) {
            if (running) Log.w(TAG, "send", e);
        }
    }

    private void sendState(DatagramSocket s, VrControlSink c, InetAddress to, int toPort, int session, long tNs) {
        stxb.putInt(0, VrWire.MAGIC);
        stx[4] = (byte) VrWire.VERSION;
        stx[5] = (byte) VrWire.T_STATE;
        stxb.putShort(6, (short) 0);
        stxb.putInt(8, session);
        stxb.putInt(12, txSeq++);
        stxb.putLong(16, tNs);
        c.fillState(stxb, VrWire.HEADER);
        stxp.setAddress(to);
        stxp.setPort(toPort);
        try {
            s.send(stxp);
        } catch (Exception e) {
            if (running) Log.w(TAG, "send state", e);
        }
    }

    private void acquireWifi() {
        if (context == null) return;
        try {
            WifiManager wm = (WifiManager) context.getSystemService(Context.WIFI_SERVICE);
            if (wm == null) return;
            int mode = Build.VERSION.SDK_INT >= 29 ? 4 /* WIFI_MODE_FULL_LOW_LATENCY */
                    : 3 /* WIFI_MODE_FULL_HIGH_PERF */;
            wifiLock = wm.createWifiLock(mode, "xems-vr");
            wifiLock.setReferenceCounted(false);
            wifiLock.acquire();
            mcLock = wm.createMulticastLock("xems-vr");  // HELLO discovery is a broadcast
            mcLock.setReferenceCounted(false);
            mcLock.acquire();
        } catch (Throwable t) {
            Log.w(TAG, "wifi locks", t);
        }
    }

    private void releaseWifi() {
        try {
            if (wifiLock != null && wifiLock.isHeld()) wifiLock.release();
            if (mcLock != null && mcLock.isHeld()) mcLock.release();
        } catch (Throwable ignored) {
        }
        wifiLock = null;
        mcLock = null;
    }
}
