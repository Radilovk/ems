package com.isaigu.gymapp.bodytech;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;

import com.clj.fastble.BleManager;
import com.clj.fastble.callback.BleWriteCallback;
import com.clj.fastble.data.BleDevice;
import com.clj.fastble.exception.BleException;
import com.isaigu.gymapp.train.ble.BleDeviceConfig;
import com.isaigu.gymapp.train.ble.BleDeviceManager;
import com.isaigu.gymapp.train.listener.OnReceiveCommandListener;
import com.isaigu.gymapp.wearable.WearableBleDiagLog;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * A bodytech suit (EMSFIT 5.1 hardware, service FE50) driven from the stock XEMS training row. Everything the row
 * says to its suit goes through {@code BleDeviceManager.write} as the XEMS frame (0x53 …); for a bodytech suit that
 * frame is turned into bodytech frames here ({@link BtTranslator}) and written one at a time, each after the ACK of
 * the one before. The row's own CommandSender waits for the last of them, so its pacing, SoftRamp, safety limits
 * and reconnect work unchanged. Hooks: scripts/apply-bodytech.py.
 * <p>
 * Keep-alive: SYNC 3 s every 1 s (the suit's watchdog, 1.1.462) from the moment the link is up (1.1.410: no longer from the
 * first command — EMSFIT keeps it beating all the time); an output nobody renewed in time is switched off
 * ({@link BtTranslator#heartbeat}). Battery answers become the percent the row expects.
 * <p>
 * Every drop of a suit's link (XEMS or bodytech) is written to the diag log with Android's reason
 * ({@link #dropped}): 8 = the signal was lost (distance / interference), 19 = the suit closed it, 22 = the tablet.
 */
public final class BtBridge {
    private BtBridge() {}

    static final String TAG = "xems-bt";
    static final String SVC = "0000fe50-0000-1000-8000-00805f9b34fb";
    static final String CHR = "0000fe51-0000-1000-8000-00805f9b34fb";
    /**
     * Keep-alive (1.1.462): SYNC 3 s every 1 s — a lost link stops the suit's output within ~3 s (was 6 s every 4.5 s;
     * 2 s would leave too little room for a busy main thread: a missed SYNC would stop a running training).
     * SYNC goes first in the queue (urgent), so at most one frame in flight delays it.
     */
    static final long SYNC_EVERY_MS = 1000L;
    static final int SYNC_S = 3;
    static final long TICK_MS = 500L;
    /** After a connect the vendor first sets up its notify: the keep-alive starts this much later. */
    static final long LINK_BEAT_MS = 1500L;

    private static final Handler main = new Handler(Looper.getMainLooper());
    private static final Map<String, Boolean> KIND = new HashMap<String, Boolean>();
    private static final Map<String, Dev> DEVS = new HashMap<String, Dev>();
    private static BleDeviceConfig config;
    private static boolean beating;
    private static final Beat BEAT = new Beat();

    // ------------------------------------------------------------------ hooks (smali)

    /** BleDeviceManager.getConfig: the service / characteristics of a bodytech suit (null = not one: stock). */
    public static synchronized BleDeviceConfig config(BleDevice d) {
        BleDeviceConfig w = WiBridge.config(d);             // a WiEMS unit rides on the same hooks (WiBridge)
        if (w != null) return w;
        if (!isBodytech(d)) return null;
        if (config == null) config = new BleDeviceConfig("ems", SVC, CHR, CHR);
        return config;
    }

    /**
     * CommandSender.sendDuration / sendActivePause / sendPause start: which phase the commands queued next belong to.
     * Only remembered here: CommandSender writes its queue later, one command after the other, and a phase switch
     * often comes while the last ramp step of the phase before is still queued (each bodytech command is many
     * frames). Until 1.1.386 the translator took the phase at once, so that step went out as the new phase — wrong
     * channels, Hz and leg values, and the impulse's off-time taken from the other phase. Now every queued command
     * carries its phase ({@link #tag}) and the translator gets it when the command is written ({@link #sending}).
     */
    public static void phase(BleDevice d, int p) {
        WiBridge.phase(d, p);
        if (d == null || !isBodytech(d)) return;
        dev(d).enqPhase = p;
    }

    /**
     * train.model.SoftRamp at every phase start of a bodytech row (1.1.462): the row's rise / fall and whether the suit
     * may run the plain impulse / pause itself ({@link BtSettings#cycle}).
     */
    public static void cycle(String mac, int upMs, int downMs, boolean ok) {
        try {
            Dev v;
            synchronized (BtBridge.class) {
                v = mac != null ? DEVS.get(mac) : null;
            }
            if (v != null) v.tr.cycle(upMs, downMs, ok);
        } catch (Throwable t) {
            Log.e(TAG, "cycle: " + t);
        }
    }

    /** Queued XEMS commands (their pdu, by identity) → the phase they were queued in. */
    private static final Map<byte[], Integer> TAGS = new java.util.WeakHashMap<byte[], Integer>();

    /** CommandSender.sendCommend start: the command with this pdu was queued in the phase set last by {@link #phase}. */
    public static void tag(BleDevice d, byte[] pdu) {
        try {
            WiBridge.tag(d, pdu);
            if (d == null || pdu == null || !isBodytech(d)) return;
            Dev v = dev(d);
            int p = v.enqPhase;
            synchronized (TAGS) {
                TAGS.put(pdu, Integer.valueOf(p));
            }
            // the other impulse is queued: the strength frames of the command still on the link (a ramp step, ≈ 8
            // frames) are not waited for — it is answered at once and the switch goes next (1.1.460)
            if (p != v.tr.phaseNow()) v.preempt();
        } catch (Throwable t) {
            Log.e(TAG, "tag: " + t);
        }
    }

    /** CommandSender.writeCommend start: the command with this pdu goes out now — the translator is in its phase. */
    public static void sending(BleDevice d, byte[] pdu) {
        try {
            if (d == null || pdu == null) return;
            WiBridge.sending(d, pdu);
            Integer p;
            synchronized (TAGS) {
                p = TAGS.remove(pdu);
            }
            if (p != null && isBodytech(d)) dev(d).tr.phase(p.intValue());
        } catch (Throwable t) {
            Log.e(TAG, "sending: " + t);
        }
    }

    /** TrainItem.reset start (stop, end of the time, connect): all off, strengths 0, the suit programmed afresh. */
    public static void reset(BleDevice d) {
        try {
            WiBridge.reset(d);
            if (d == null || !isBodytech(d)) return;
            Dev v = dev(d);
            v.begin();
            boolean ran = v.tr.ran();
            BtLoad.cancel(d);                               // a start that waited for the program is called off
            boolean was = v.tr.programmed();
            List<byte[]> frames = v.tr.reset();
            v.add(frames, null, null, false, !was && v.tr.programmed());
            if (ran) BtBeep.stop();                         // a real stop (the suit ran since its program), not a connect
        } catch (Throwable t) {
            Log.e(TAG, "reset: " + t);
        }
    }

    /**
     * BleDeviceManager.write start. true = taken (a bodytech suit and an XEMS frame): translated and queued, the
     * callback fires after the last frame. false = the stock write goes on (not a bodytech suit, or one of our own
     * bodytech frames).
     */
    public static boolean write(BleDevice d, byte[] data, BleWriteCallback cb) {
        try {
            if (d == null || data == null || data.length < 4) return false;
            if (WiBridge.isWiems(d)) return WiBridge.write(d, data, cb);
            if ((data[0] & 0xFF) == BtProto.BEGIN) return false;
            if (!isBodytech(d)) return false;
            byte[] pdu = new byte[data.length - 4];
            System.arraycopy(data, 3, pdu, 0, pdu.length);
            Dev v = dev(d);
            v.begin();
            boolean was = v.tr.armed();
            boolean prog = v.tr.programmed();
            int cmd = data[2] & 0xFF;
            List<byte[]> frames = v.tr.command(cmd, pdu, SystemClock.elapsedRealtime());
            boolean load = !prog && v.tr.programmed();
            v.soft = cmd == BtTranslator.CMD_RUN && !load;   // its strength frames may be overtaken by the next phase
            int ph = v.tr.phaseNow();
            if (cmd == BtTranslator.CMD_RUN && !load && ph != v.loggedPhase && cb != null) {
                // diag (1.1.461): every switch between the impulses — how many frames and how long until the last ACK
                cb = new Timed(cb, v.d.getMac(), v.loggedPhase, ph, frames.size(), SystemClock.elapsedRealtime());
                v.loggedPhase = ph;
            }
            long[] slide = v.tr.takeSlide();
            int slow = slide != null ? (int) slide[2] : 0;
            if (slide != null && !load && slow > 0 && slow <= frames.size()) {
                // the slide's clock starts at the ACK of its FIRST slow frame (1.1.455): every slow channel is then
                // slow for the same time, the frames back going in the same order (BtTranslator.slideEnd)
                int first = frames.size() - slow + 1;
                v.add(new ArrayList<byte[]>(frames.subList(0, first)), null, null, false);
                v.add(new ArrayList<byte[]>(), new SlideAnchor(v, slide[1], slide[0]), null, false);
                v.add(new ArrayList<byte[]>(frames.subList(first, frames.size())), cb, data, false);
            } else {
                v.add(frames, cb, data, false, load);
                if (slide != null) v.add(new ArrayList<byte[]>(), new SlideAnchor(v, slide[1], slide[0]), null, false);
            }
            v.soft = false;
            int[] g = v.tr.gate();
            if (g != null) v.gate(g[0], g[1]);
            boolean now = v.tr.armed();
            if (!was && now) BtBeep.start();
            else if (was && !now) BtBeep.pause();
            return true;
        } catch (Throwable t) {
            Log.e(TAG, "write: " + t);
            return false;
        }
    }

    /**
     * Settings sheet: hold "test" on one channel (which muscle it is; which Hz / width / waveform feels how). down = on at pct %
     * (renew every ≤ 1 s), !down = off. Returns "ok", "no_suit" (no connected bodytech suit has been used yet — connect it
     * from Тренировка first) or "training" (a real training runs on it).
     */
    public static String test(String mac, int ch, int pct, int hz, int us, int wave, boolean uncapped, boolean down) {
        return test(mac, ch, pct, hz, us, wave, 0, 0, 1, down);
    }

    /** As above, with a burst (onMs / offMs, 0 = continuous) and the STEP_NOR byte (BtTranslator full testOn). */
    public static String test(String mac, int ch, int pct, int hz, int us, int wave, int onMs, int offMs, int step,
                              boolean down) {
        try {
            Dev v = null;
            synchronized (BtBridge.class) {
                for (Dev x : DEVS.values()) {
                    if (mac != null && !mac.equalsIgnoreCase(x.d.getMac())) continue;
                    if (BleManager.getInstance().isConnected(x.d)) {
                        v = x;
                        break;
                    }
                }
            }
            if (v == null) return "no_suit";
            if (v.tr.training()) return "training";
            v.begin();
            if (down) v.add(v.tr.testOn(ch, pct, hz, us, wave, onMs, offMs, step, SystemClock.elapsedRealtime()),
                    null, null, false);
            else v.add(v.tr.testOff(), null, null, true);
            return "ok";
        } catch (Throwable t) {
            Log.e(TAG, "test: " + t);
            return "no_suit";
        }
    }

    /**
     * Australian-current program ({@link BtAusRun}): several channels at once (pcts / hzs indexed by channel 1..8), held
     * like a test — renewed every ≤ 1 s, off with {@code down = false}. Returns "ok", "no_suit" or "training".
     */
    public static String program(String mac, int[] pcts, int[] hzs, int us, int wave, int onMs, int offMs, int step,
                                 boolean down) {
        return program(mac, pcts, hzs, us, wave, onMs, offMs, step, 0, down);
    }

    /** {@code owned}: every channel of the program, resting ones too (BtTranslator#programOn). */
    public static String program(String mac, int[] pcts, int[] hzs, int us, int wave, int onMs, int offMs, int step,
                                 int owned, boolean down) {
        try {
            Dev v = null;
            synchronized (BtBridge.class) {
                for (Dev x : DEVS.values()) {
                    if (mac != null && !mac.equalsIgnoreCase(x.d.getMac())) continue;
                    if (BleManager.getInstance().isConnected(x.d)) {
                        v = x;
                        break;
                    }
                }
            }
            if (v == null) return "no_suit";
            if (v.tr.training()) return "training";
            v.begin();
            if (down) v.add(v.tr.programOn(pcts, hzs, us, wave, onMs, offMs, step, owned, SystemClock.elapsedRealtime()),
                    null, null, false);
            else v.add(v.tr.testOff(), null, null, true);
            return "ok";
        } catch (Throwable t) {
            Log.e(TAG, "program: " + t);
            return "no_suit";
        }
    }

    /**
     * Deep Wave (DwScreen): the MAC of a connected bodytech suit — the wanted one if it is connected, else the first
     * connected; null = none. {@code out[0]} (if given) = 1 while a training runs on it.
     */
    public static String connectedMac(String want, int[] out) {
        try {
            synchronized (BtBridge.class) {
                Dev pick = null;
                for (Dev x : DEVS.values()) {
                    if (x.d == null || x.d.getMac() == null || !BleManager.getInstance().isConnected(x.d)) continue;
                    if (pick == null || (want != null && want.equalsIgnoreCase(x.d.getMac()))) pick = x;
                }
                if (pick == null) return null;
                if (out != null && out.length > 0) out[0] = pick.tr.training() ? 1 : 0;
                return pick.d.getMac();
            }
        } catch (Throwable t) {
            return null;
        }
    }

    /**
     * The suit's program is being written (connect / stop, ~3 s): percent done 0..99; −1 = not loading (or not a
     * bodytech suit). BtLoad holds a start until it is −1.
     */
    public static int loadPercent(BleDevice d) {
        try {
            if (d == null || d.getMac() == null) return -1;
            if (WiBridge.isWiems(d)) return WiBridge.loadPercent(d);
            Dev v;
            synchronized (BtBridge.class) {
                v = DEVS.get(d.getMac());
            }
            if (v == null) return -1;
            synchronized (v) {
                if (!v.loading) return -1;
                return v.loadTotal <= 0 ? 0 : Math.min(99, v.loadDone * 100 / v.loadTotal);
            }
        } catch (Throwable t) {
            return -1;
        }
    }

    /** What leg slider i of the row gives this suit (raw = the row's 10 values); −1 for an unknown suit. */
    public static int legValue(String mac, int[] raw, int i) {
        try {
            if (mac == null) return -1;
            Dev v = null;
            synchronized (BtBridge.class) {
                for (Dev x : DEVS.values()) {
                    if (mac.equalsIgnoreCase(x.d.getMac())) v = x;
                }
            }
            return v != null ? v.tr.legValue(raw, i) : -1;
        } catch (Throwable t) {
            return -1;
        }
    }

    /** A connect attempt to an approved device (Deep Wave open, none connected): not more often than this. */
    static final long SEEK_EVERY_MS = 12000L;
    private static long seekAt;
    private static int seekNext;
    /** Chosen in Deep Wave's «Свържи устройство»: approved on this tablet once it links. */
    private static final java.util.Set<String> PICKED = new java.util.HashSet<String>();

    /**
     * Deep Wave is open and no device is connected (owner, 1.1.686): the devices once approved on this tablet are
     * tried in turn; the one switched on connects by itself, as from the connect dialog (BleDeviceManager.connect →
     * linked). One attempt at a time.
     */
    public static void seek(Context c) {
        try {
            if (c == null || !SuitStandard.bodytech()) return;
            long now = SystemClock.elapsedRealtime();
            if (seekAt != 0 && now - seekAt < SEEK_EVERY_MS) return;
            if (connectedMac(null, null) != null) return;
            android.bluetooth.BluetoothAdapter ad = android.bluetooth.BluetoothAdapter.getDefaultAdapter();
            if (ad == null || !ad.isEnabled()) return;
            List<String> cand = new ArrayList<String>();
            for (String mac : pairedMacs(c)) {
                if (isBodytechMac(mac) && !linkedNow(mac)) cand.add(mac);
            }
            if (cand.isEmpty()) return;
            seekAt = now;
            String mac = cand.get(seekNext++ % cand.size());
            WearableBleDiagLog.log("suit", "seek " + mac + " (Deep Wave, " + cand.size() + " approved)");
            BleDeviceManager.connect(mac);
        } catch (Throwable t) {
            Log.e(TAG, "seek: " + t);
        }
    }

    /** «Свържи устройство» is searching: no own attempt meanwhile. */
    static void holdSeek() {
        seekAt = SystemClock.elapsedRealtime();
    }

    /** Paired on this tablet (setup / studio's Deep Wave tablet / Deep Wave's own list) and a bodytech device. */
    static boolean approved(Context c, String mac) {
        if (mac == null) return false;
        for (String m : pairedMacs(c)) {
            if (m.equalsIgnoreCase(mac)) return isBodytechMac(mac);
        }
        return false;
    }

    /** A Deep Wave device is approved on this tablet. */
    public static boolean hasApproved(Context c) {
        for (String m : pairedMacs(c)) {
            if (isBodytechMac(m)) return true;
        }
        return false;
    }

    /** May a new device be approved here: the setup, the studio's Deep Wave tablet, or listed on the licence. */
    static boolean mayPair(Context c, String mac) {
        try {
            if (SuitStandard.unlocked()) return true;
            int m = com.isaigu.gymapp.widget.XemsDwMode.mode(c);
            if (m == com.isaigu.gymapp.widget.XemsDwMode.ONLY || m == com.isaigu.gymapp.widget.XemsDwMode.STUDIO) {
                return true;
            }
            Object r = Class.forName("com.isaigu.gymapp.widget.XemsLocalStore")
                    .getMethod("isAllowed", Context.class, String.class).invoke(null, c, mac);
            return Boolean.TRUE.equals(r);
        } catch (Throwable t) {
            return false;
        }
    }

    /** Deep Wave's list: this one (a bodytech device seen in the scan) — connect; approved once it links. */
    static synchronized void connectPicked(String mac) {
        try {
            KIND.put(mac, Boolean.TRUE);
            remember(mac);
            PICKED.add(mac.toUpperCase());
            holdSeek();
            WearableBleDiagLog.log("suit", "dw pick " + mac);
            BleDeviceManager.connect(mac);
        } catch (Throwable t) {
            Log.e(TAG, "connectPicked: " + t);
        }
    }

    private static synchronized boolean takePicked(String mac) {
        return mac != null && PICKED.remove(mac.toUpperCase());
    }

    private static List<String> pairedMacs(Context c) {
        List<String> out = new ArrayList<String>();
        try {
            String raw = c.getSharedPreferences("xems_local_store", Context.MODE_PRIVATE).getString("paired_macs", "");
            String[] macs = raw == null ? new String[0] : raw.split(",");
            for (String m : macs) {
                String mac = m.trim().toUpperCase();
                if (mac.length() == 17) out.add(mac);
            }
        } catch (Throwable ignored) {
        }
        return out;
    }

    private static boolean linkedNow(String mac) {
        try {
            List<BleDevice> all = BleManager.getInstance().getAllConnectedDevice();
            for (int i = 0; all != null && i < all.size(); i++) {
                BleDevice d = all.get(i);
                if (d != null && mac.equalsIgnoreCase(d.getMac())) return true;
            }
        } catch (Throwable ignored) {
        }
        return false;
    }

    /** Is the suit with this MAC a bodytech one (seen as such when it was connected)? */
    public static synchronized boolean isBodytechMac(String mac) {
        if (mac == null || !SuitStandard.bodytech()) return false;
        for (Map.Entry<String, Boolean> e : KIND.entrySet()) {
            if (e.getKey().equalsIgnoreCase(mac)) return e.getValue().booleanValue();
        }
        return known(mac);
    }

    /** CommandReceiver.onReceiveData start: a bodytech reply → battery percent for the row. true = handled. */
    public static boolean reply(BleDevice d, byte[] data, OnReceiveCommandListener l) {
        try {
            if (WiBridge.isWiems(d)) return WiBridge.reply(d, data, l);
            if (d == null || data == null || !isBodytech(d)) return false;
            int raw = BtProto.batteryRaw(data);
            if (raw > 0 && l != null) l.onReceiveBattery(BtProto.percent(raw));
            return true;
        } catch (Throwable t) {
            Log.e(TAG, "reply: " + t);
            return true;
        }
    }

    // ------------------------------------------------------------------ link up / down (diag)

    /**
     * Hook: a suit connected (BleDeviceManager$2.onConnectSuccess, SuitReconnect). A bodytech suit gets its
     * keep-alive at once, not only with the first command: an idle row (or one bound again after a drop) must not
     * leave the suit's watchdog without SYNC.
     */
    public static void linked(BleDevice d) {
        try {
            if (d == null) return;
            if (WiBridge.isWiems(d)) {
                WiBridge.linked(d);
                return;
            }
            boolean bt = isBodytech(d);
            WearableBleDiagLog.log("suit", "linked " + d.getMac() + (bt ? " bodytech" : " xems"));
            if (bt && takePicked(d.getMac())) {
                // chosen in Deep Wave's list: approved on this tablet, as a connect in the connect dialog
                try {
                    Class.forName("com.isaigu.gymapp.widget.XemsLocalStore").getMethod("onDeviceConnected", String.class)
                            .invoke(null, d.getMac());
                } catch (Throwable ignored) {
                }
            }
            if (!bt) return;
            Dev v = dev(d);
            v.linkedAt = SystemClock.elapsedRealtime();
            main.postDelayed(new Link(v), LINK_BEAT_MS);
        } catch (Throwable t) {
            Log.e(TAG, "linked: " + t);
        }
    }

    static final class Link implements Runnable {
        final Dev v;

        Link(Dev v) {
            this.v = v;
        }

        @Override
        public void run() {
            try {
                if (BleManager.getInstance().isConnected(v.d)) v.begin();
            } catch (Throwable t) {
                Log.e(TAG, "link beat: " + t);
            }
        }
    }

    /**
     * Hook: a suit's link dropped (BleDeviceManager$2.onDisConnected, SuitReconnect) — the reason into the diag log
     * (Settings → diag / wearable-ble.log): Android's status, who closed it, how long it was up, how long since the
     * suit last ACKed a frame, whether the outputs were on.
     */
    public static void dropped(BleDevice d, boolean active, int status) {
        try {
            String mac = d != null ? d.getMac() : "?";
            WiBridge.dropped(d);
            StringBuilder sb = new StringBuilder("drop ").append(mac).append(" status=").append(status)
                    .append(" (").append(reason(status)).append(")").append(active ? " by the app" : "");
            Dev v;
            synchronized (BtBridge.class) {
                v = mac != null ? DEVS.get(mac) : null;
            }
            if (v != null) {
                long now = SystemClock.elapsedRealtime();
                synchronized (v) {
                    sb.append(" bodytech up=").append(v.linkedAt > 0 ? (now - v.linkedAt) / 1000 + "s" : "?")
                            .append(" lastAck=").append(v.lastAck > 0 ? (now - v.lastAck) + "ms" : "never")
                            .append(" lastSync=").append(v.lastSync > 0 ? (now - v.lastSync) + "ms" : "never")
                            .append(" beat=").append(v.started).append(" queue=").append(v.q.size())
                            .append(" busy=").append(v.busy).append(" outputs=").append(v.tr.armed())
                            .append(" writeFails=").append(v.writeFails);
                }
            } else {
                sb.append(isBodytechMac(mac) ? " bodytech (no link state)" : " xems");
            }
            WearableBleDiagLog.log("suit", sb.toString());
        } catch (Throwable t) {
            Log.e(TAG, "dropped: " + t);
        }
    }

    /** Android's GATT disconnect status in words. */
    static String reason(int status) {
        switch (status) {
            case 0: return "closed normally";
            case 8: return "signal lost: distance / interference";
            case 19: return "the suit closed it";
            case 22: return "the tablet closed it";
            case 34: return "link layer timeout";
            case 62: return "could not set up the link";
            case 133: return "GATT error 133";
            case 257: return "GATT failure";
            default: return "other";
        }
    }

    // ------------------------------------------------------------------ which suit

    /**
     * Bodytech: its advertisement lists service FE50 (an XEMS suit lists FFF0), else the vendor's names
     * (EMS08-…, TZLJ…, ADT…). A suit seen once as bodytech stays one (kept across runs).
     */
    public static synchronized boolean isBodytech(BleDevice d) {
        // a locked tablet (customer) knows no bodytech suit at all: no translation, no menus (owner, 1.1.422)
        if (!SuitStandard.bodytech()) return false;
        if (WiBridge.isWiems(d)) return false;              // WiEMS: its own driver
        String mac = d.getMac();
        if (mac == null) return false;
        Boolean k = KIND.get(mac);
        if (k != null) return k.booleanValue();
        boolean r = false;
        byte[] rec = d.getScanRecord();
        if (rec != null && BtProto.has16(rec, 0xFE50)) r = true;
        else if (rec != null && BtProto.has16(rec, 0xFFF0)) r = false;
        else r = BtProto.nameIsBodytech(d.getName()) || known(mac);
        if (r && !known(mac)) remember(mac);
        if (rec != null || r) KIND.put(mac, Boolean.valueOf(r));
        return r;
    }

    private static boolean known(String mac) {
        SharedPreferences p = prefs();
        return p != null && p.getBoolean("mac_" + mac, false);
    }

    private static void remember(String mac) {
        SharedPreferences p = prefs();
        if (p != null) p.edit().putBoolean("mac_" + mac, true).apply();
    }

    private static SharedPreferences prefs() {
        Context c = app();
        return c == null ? null : c.getSharedPreferences("xems_bodytech_suits", Context.MODE_PRIVATE);
    }

    static Context app() {
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Context c = (Context) at.getMethod("currentApplication").invoke(null);
            if (c != null) BtSettings.load(c);
            return c;
        } catch (Throwable t) {
            return null;
        }
    }

    // ------------------------------------------------------------------ one suit

    private static synchronized Dev dev(BleDevice d) {
        String mac = d.getMac();
        Dev v = DEVS.get(mac);
        if (v == null) {
            app();
            v = new Dev(d);
            DEVS.put(mac, v);
        }
        // a new GATT connection of the same suit (it dropped and came back): the suit lost its program and its
        // outputs — everything is learned again, nothing queued for the old link is sent
        Object g = gattOf(d);
        if (g != null) {
            if (v.gatt != null && v.gatt != g) v.relink();
            v.gatt = g;
        }
        v.d = d;
        return v;
    }

    private static Object gattOf(BleDevice d) {
        try {
            return BleManager.getInstance().getBluetoothGatt(d);
        } catch (Throwable t) {
            return null;
        }
    }

    /** A queued frame; cb (the XEMS command's callback) rides on the command's last frame. */
    static final class Item {
        final byte[] frame;
        final BleWriteCallback cb;
        final byte[] orig;
        /** The end of a program load (no frame): BtLoad's waiting start may go. */
        final boolean endLoad;
        /** A strength frame of a training command: the next phase may drop it (its channel, 0 = may not). */
        int dropCh;

        Item(byte[] frame, BleWriteCallback cb, byte[] orig) {
            this(frame, cb, orig, false);
        }

        Item(byte[] frame, BleWriteCallback cb, byte[] orig, boolean endLoad) {
            this.frame = frame;
            this.cb = cb;
            this.orig = orig;
            this.endLoad = endLoad;
        }
    }

    static final class Dev {
        BleDevice d;
        final BtTranslator tr = new BtTranslator();
        final ArrayDeque<Item> q = new ArrayDeque<Item>();
        boolean busy;
        Item inflight;
        boolean started;
        Object gatt;
        long lastSync;
        /** Diag: when the link came up, when the suit last ACKed a frame, writes refused on this link. */
        long linkedAt, lastAck;
        int writeFails;
        final Ack ack = new Ack(this);
        /** A program is being written: frames of it written / in all (BtLoad's percent). */
        boolean loading;
        int loadDone, loadTotal;
        /** The gated 2nd impulse's runner (generation it serves; 0 = none) and a burst still on the link. */
        int gateGen;
        boolean gateBusy;

        /** The translator gates the 2nd impulse (gen, hz): the burst clock runs (one runner per generation). */
        synchronized void gate(int gen, int hz) {
            if (gen == gateGen) return;
            gateGen = gen;
            gateBusy = false;
            main.post(new Gate(this, gen, 1000L / Math.max(1, hz)));
        }

        /** The phase of the last switch logged ({@link Timed}). */
        int loggedPhase = BtTranslator.MAIN;
        /** The command being added is a training command ({@link BtBridge#write}): its strength frames are droppable. */
        boolean soft;
        /** The phase the row queues its commands in now ({@link BtBridge#phase}); MAIN until the first one. */
        volatile int enqPhase = BtTranslator.MAIN;

        Dev(BleDevice d) {
            this.d = d;
        }

        /** The link is new: forget the old one's state and whatever waited for it. */
        synchronized void relink() {
            started = false;
            writeFails = 0;
            busy = false;
            inflight = null;
            q.clear();
            loading = false;
            tr.forget();
        }

        /** First command of this suit: ask for the fast link and start the keep-alive. */
        void begin() {
            if (started) return;
            started = true;
            lastSync = 0;
            try {
                BleManager.getInstance().requestConnectionPriority(d, 1);
            } catch (Throwable t) {
                Log.w(TAG, "priority: " + t);
            }
            startBeat();
        }

        /** As {@link #add(List, BleWriteCallback, byte[], boolean)}; load = these frames write the suit's program. */
        synchronized void add(List<byte[]> frames, BleWriteCallback cb, byte[] orig, boolean urgent, boolean load) {
            if (!load || frames.isEmpty()) {
                add(frames, cb, orig, urgent);
                return;
            }
            loading = true;
            loadDone = 0;
            loadTotal = frames.size();
            int n = frames.size();
            for (int i = 0; i < n; i++) q.addLast(new Item(frames.get(i), i == n - 1 ? cb : null, orig));
            q.addLast(new Item(null, null, null, true));
            pump();
        }

        synchronized void add(List<byte[]> frames, BleWriteCallback cb, byte[] orig, boolean urgent) {
            int n = frames.size();
            if (n == 0) {
                if (cb != null) q.addLast(new Item(null, cb, orig));
            } else if (urgent) {
                for (int i = n - 1; i >= 0; i--) q.addFirst(new Item(frames.get(i), null, null));
            } else {
                for (int i = 0; i < n; i++) {
                    Item it = new Item(frames.get(i), i == n - 1 ? cb : null, orig);
                    if (soft) it.dropCh = strengthCh(it.frame);
                    q.addLast(it);
                }
            }
            pump();
        }

        /**
         * The row queued the other impulse (1.1.460): the strength frames still waiting here (a ramp step of the phase
         * that ends — the tablet ramp keeps the link full, ≈ 8 frames per step) are dropped, their command answered
         * now, so the switch is written next instead of after them. The translator forgets those strengths: the
         * switch writes every channel's strength anew. Never during a program load; other frames (Hz, SEL) stay.
         */
        synchronized void preempt() {
            if (loading || q.isEmpty()) return;
            ArrayDeque<Item> keep = new ArrayDeque<Item>();
            int n = 0;
            Item it;
            while ((it = q.pollFirst()) != null) {
                if (it.frame != null && it.dropCh > 0) {
                    tr.lost(it.dropCh);
                    n++;
                    if (it.cb != null) keep.addLast(new Item(null, it.cb, it.orig));
                } else {
                    keep.addLast(it);
                }
            }
            q.addAll(keep);
            if (n > 0) pump();
        }

        /** Next item: a frame → written (one in flight); a bare callback → answered. */
        synchronized void pump() {
            while (!busy) {
                Item it = q.pollFirst();
                if (it == null) return;
                if (it.frame == null) {
                    if (it.endLoad) loading = false;
                    done(it);
                    continue;
                }
                busy = true;
                inflight = it;
                try {
                    BleDeviceManager.write(d, it.frame, ack);
                } catch (Throwable t) {
                    BtBeep.lost();
                    fail(null);
                }
                return;
            }
        }

        void done(Item it) {
            if (it.cb != null) it.cb.onWriteSuccess(1, 1, it.orig);
        }

        /** A write failed: everything queued is dropped (each waiting command hears of it); the suit is re-learned. */
        synchronized void fail(BleException e) {
            if (tr.armed()) BtBeep.lost();                  // the link gone mid-training
            busy = false;
            Item it = inflight;
            inflight = null;
            loading = false;
            tr.forget();
            if (it != null && it.cb != null) it.cb.onWriteFailure(e);
            while ((it = q.pollFirst()) != null) {
                if (it.cb != null) it.cb.onWriteFailure(e);
            }
        }

        /** The frame in flight was ACKed: its command (if it was the last frame) is answered, the next goes. */
        synchronized void acked() {
            Item it = inflight;
            inflight = null;
            busy = false;
            lastAck = SystemClock.elapsedRealtime();
            if (loading) loadDone++;
            if (it != null) done(it);
            pump();
        }
    }

    /** The channel (1..8) of a strength frame (36 | ch<<4 | 2 | value | C9), else 0. */
    static int strengthCh(byte[] f) {
        if (f == null || f.length != 8 || (f[0] & 0xFF) != BtProto.BEGIN) return 0;
        int r = ((f[1] & 0xFF) << 8) | (f[2] & 0xFF);
        int ch = r >> 4;
        return (r & 0xF) == BtProto.R_INTENSITY && ch >= 1 && ch <= BtSettings.CHANNELS ? ch : 0;
    }

    /** ACK of one frame. */
    static final class Ack extends BleWriteCallback {
        final Dev v;

        Ack(Dev v) {
            this.v = v;
        }

        @Override
        public void onWriteSuccess(int current, int total, byte[] justWrite) {
            v.acked();
        }

        @Override
        public void onWriteFailure(BleException e) {
            BtBeep.lost();                                  // a write refused: the link is in trouble
            v.writeFails++;
            WearableBleDiagLog.log("suit", "bodytech write failed " + v.d.getMac() + ": " + e);
            v.fail(e);
        }
    }

    /**
     * The gated 2nd impulse (1.1.463): every period one burst — SEL on, and at its ACK SEL off (≈ one ACK of carrier
     * pulses). On its own clock (start + k·period, no drift); a burst still on the link skips a tick, never queues up.
     */
    static final class Gate implements Runnable {
        final Dev v;
        final int gen;
        final long period;
        final long start = SystemClock.uptimeMillis();
        long k;

        Gate(Dev v, int gen, long period) {
            this.v = v;
            this.gen = gen;
            this.period = period;
        }

        @Override
        public void run() {
            try {
                int[] g = v.tr.gate();
                if (g == null || g[0] != gen) return;
                synchronized (v) {
                    if (v.gateGen != gen) return;
                    if (!v.gateBusy) {
                        List<byte[]> on = v.tr.gateOn(gen);
                        if (!on.isEmpty()) {
                            v.gateBusy = true;
                            v.add(on, new GateOff(v, gen), null, false);
                        }
                    }
                }
                k++;
                main.postAtTime(this, start + k * period);
            } catch (Throwable t) {
                Log.e(TAG, "gate: " + t);
            }
        }
    }

    /** The burst's SEL on is ACKed: SEL off goes next. */
    static final class GateOff extends BleWriteCallback {
        final Dev v;
        final int gen;

        GateOff(Dev v, int gen) {
            this.v = v;
            this.gen = gen;
        }

        @Override
        public void onWriteSuccess(int current, int total, byte[] justWrite) {
            synchronized (v) {
                v.add(v.tr.gateOff(gen), null, null, false);
                v.gateBusy = false;
            }
        }

        @Override
        public void onWriteFailure(BleException e) {
            synchronized (v) {
                v.gateBusy = false;
            }
        }
    }

    /** A switch between the impulses, answered: its frames and time to the last ACK go to wearable-ble.log. */
    static final class Timed extends BleWriteCallback {
        final BleWriteCallback cb;
        final String mac;
        final int from, to, frames;
        final long at;

        Timed(BleWriteCallback cb, String mac, int from, int to, int frames, long at) {
            this.cb = cb;
            this.mac = mac;
            this.from = from;
            this.to = to;
            this.frames = frames;
            this.at = at;
        }

        @Override
        public void onWriteSuccess(int current, int total, byte[] justWrite) {
            try {
                WearableBleDiagLog.log("suit", "bodytech switch " + mac + " " + name(from) + "→" + name(to) + " "
                        + frames + " frames " + (SystemClock.elapsedRealtime() - at) + " ms");
            } catch (Throwable t) {
                Log.w(TAG, "timed: " + t);
            }
            cb.onWriteSuccess(current, total, justWrite);
        }

        @Override
        public void onWriteFailure(BleException e) {
            cb.onWriteFailure(e);
        }

        static String name(int p) {
            return p == BtTranslator.MAIN ? "1" : (p == BtTranslator.SECOND ? "2" : "пауза");
        }
    }

    /** Pulse slots: answered when the slide's slow frames are ACKed — from then on the slide's time runs. */
    static final class SlideAnchor extends BleWriteCallback {
        final Dev v;
        final long gen, ms;

        SlideAnchor(Dev v, long gen, long ms) {
            this.v = v;
            this.gen = gen;
            this.ms = ms;
        }

        @Override
        public void onWriteSuccess(int current, int total, byte[] justWrite) {
            main.postDelayed(new SlideEnd(v, gen), ms);
        }

        @Override
        public void onWriteFailure(BleException e) {
        }
    }

    /** The slide's time is up: its slow channels go back on the plain period, ahead of anything queued. */
    static final class SlideEnd implements Runnable {
        final Dev v;
        final long gen;

        SlideEnd(Dev v, long gen) {
            this.v = v;
            this.gen = gen;
        }

        @Override
        public void run() {
            try {
                List<byte[]> f = v.tr.slideEnd(gen);
                if (!f.isEmpty()) v.add(f, null, null, true);
            } catch (Throwable t) {
                Log.e(TAG, "slide: " + t);
            }
        }
    }

    // ------------------------------------------------------------------ keep-alive

    private static synchronized void startBeat() {
        if (beating) return;
        beating = true;
        main.postDelayed(BEAT, TICK_MS);
    }

    static final class Beat implements Runnable {
        @Override
        public void run() {
            long now = SystemClock.elapsedRealtime();
            List<Dev> live = new ArrayList<Dev>();
            synchronized (BtBridge.class) {
                for (Dev v : DEVS.values()) live.add(v);
            }
            boolean any = false;
            for (Dev v : live) {
                boolean up;
                try {
                    up = BleManager.getInstance().isConnected(v.d);
                } catch (Throwable t) {
                    up = false;
                }
                if (!up) {
                    synchronized (v) {
                        v.started = false;
                        v.fail(null);
                    }
                    continue;
                }
                any = true;
                List<byte[]> urgent = new ArrayList<byte[]>(v.tr.heartbeat(now));
                if (now - v.lastSync >= SYNC_EVERY_MS) {
                    urgent.add(BtProto.sync(SYNC_S));
                    v.lastSync = now;
                }
                if (!urgent.isEmpty()) v.add(urgent, null, null, true);
            }
            synchronized (BtBridge.class) {
                if (any) main.postDelayed(this, TICK_MS);
                else beating = false;
            }
        }
    }
}
