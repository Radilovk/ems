package com.isaigu.gymapp.wearable.scale;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothGatt;
import android.bluetooth.BluetoothGattCallback;
import android.bluetooth.BluetoothGattCharacteristic;
import android.bluetooth.BluetoothGattDescriptor;
import android.bluetooth.BluetoothGattService;
import android.bluetooth.BluetoothProfile;
import android.content.Context;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;

import com.isaigu.gymapp.wearable.WearableBleDiagLog;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.TimeZone;

/**
 * The body-composition scale, straight over BLE (no Fitdays, no cloud), for as long as the page is open: find the
 * scale when someone steps on (it only advertises then), connect, subscribe, play the handshake of its generation
 * ({@link ScaleProtocol}), stream the live weight, deliver every result — and stay connected while the client
 * stands (a scale that measures again is heard; nobody has to step off). When the scale sleeps it drops the link;
 * the search starts again by itself, so the next step-on is found without a tap. Every callback runs on the main
 * thread. The suit's BLE is left alone: a scan and one GATT link run next to it.
 */
public final class ScaleLink {
    public interface Listener {
        void onState(int state);

        void onLive(double kg, boolean stable);

        /** A finished sweep (impedances in); more may follow while the client stands. */
        void onResult(ScaleProtocol.Reading r);
    }

    public static final int SEARCHING = 1, CONNECTING = 2, READY = 3, MEASURING = 4, DONE = 5, NO_BLUETOOTH = 6,
            NO_LOCATION = 7;

    /** The scale's own hello comes right after the CCCDs; if it was missed, start the handshake after this. */
    static final long HELLO_WAIT_MS = 500;
    static final long BEAT_MS = 400;
    static final long OP_TIMEOUT_MS = 1500;
    /** No link this long after connectGatt → give up and listen again (Android's own wait is ~30 s, scan stopped). */
    static final long CONNECT_TIMEOUT_MS = 10000;
    /** A device that did not answer a connect is skipped this long (a far scale must not block the client's). */
    static final long BACKOFF_MS = 120000;
    /** With a saved scale, another scale is taken only from this close (someone standing on it). */
    static final int OTHER_SCALE_RSSI = -70;
    /**
     * With known scales the page first listens for them alone (a hardware-filtered scan by address, 1.1.644-ai);
     * the wide search for any scale starts after this, or at once when the trainer asks for the list.
     */
    static final long KNOWN_ONLY_MS = 20000;

    final Context app;
    final Listener listener;
    final Handler main = new Handler(Looper.getMainLooper());
    final long clientId;
    final boolean male;
    final int age;
    final int heightCm;
    final double lastKg;

    BluetoothAdapter adapter;
    Scan scan;
    BluetoothGatt gatt;
    BluetoothGattCharacteristic write;
    final Set<String> notScales = new HashSet<String>();
    /** MAC → until when it is skipped (did not answer a connect). Written on main, read by the scan thread. */
    final java.util.Map<String, Long> backoff = java.util.Collections.synchronizedMap(new java.util.HashMap<String, Long>());
    /** The GATT link of the current attempt came up (onConnection CONNECTED). */
    boolean linked;
    int connectToken;
    boolean closed;
    /** Results delivered on this connection. */
    int results;
    /** This page: a connection was tried, a result came, a Lefu link was made (→ the log to the server on close). */
    boolean tried, gotResult, everLefu;
    /** The wide search (any scale) is on; false = only the known scales are listened for. */
    boolean wide;
    Object knownScan;
    int widenToken;
    /** Live frames on FFB2 that were not the 12-byte weight (logged once: an unknown scale variant). */
    boolean oddLive;
    int state;

    /**
     * 'A' (FFB4 present, framed messages) or 'B' (20-byte frames) — ICOMON; 'S' Senssun / MovingLife
     * ({@link ScaleSenssun}); 'X' a scale-named device that speaks neither: every service and frame is logged in full
     * (a capture to decode it from), nothing is measured.
     */
    char gen;
    int seq;
    boolean handshakeSent;
    boolean heard;
    // B
    final ScaleProtocol.AssemblerB asmLive = new ScaleProtocol.AssemblerB();
    final ScaleProtocol.AssemblerB asmFrames = new ScaleProtocol.AssemblerB();
    int replyIndex;
    boolean usersSent;
    double liveKg;
    boolean liveStable;
    int beatToken;
    // S / X
    final ScaleSenssun.Reader senssun = new ScaleSenssun.Reader();
    final ScaleSenssun.Assembler xsAsm = new ScaleSenssun.Assembler();
    /** XS identity seen in adverts (MAC → {version, model}); written by the scan thread. */
    final java.util.Map<String, int[]> xsSeen = java.util.Collections.synchronizedMap(
            new java.util.HashMap<String, int[]>());
    /** {version, model} of the connected scale when it advertised as XS; null = classic Senssun / unknown. */
    int[] xs;
    int xsSn;
    /** Raw frames logged on this connection (S: the first ones, to check the decode; X: up to the cap). */
    int rawLogged;

    /**
     * Every device heard while searching (MAC → what it said), for the "choose the scale" list when nothing is found
     * by itself — a model whose advert carries neither FFB0 nor a scale-like name. Written by the scan thread.
     */
    final java.util.Map<String, Seen> nearby = java.util.Collections.synchronizedMap(
            new java.util.LinkedHashMap<String, Seen>());
    /** Adverts heard since the page opened (0 after seconds of scanning = the radio sees nothing at all). */
    volatile int adverts;
    boolean locationOk = true;

    final List<Op> ops = new ArrayList<Op>();
    boolean busy;
    int opToken;

    public ScaleLink(Context c, long clientId, boolean male, int age, int heightCm, double lastKg, Listener l) {
        this.app = c.getApplicationContext();
        WearableBleDiagLog.init(app);     // the file log was opened only by the band: without one the scale wrote nothing
        this.clientId = clientId;
        this.male = male;
        this.age = age;
        this.heightCm = heightCm;
        this.lastKg = lastKg > 0 ? lastKg : 70;
        this.listener = l;
    }

    static void log(String s) {
        WearableBleDiagLog.log("scale", s);
    }

    // ------------------------------------------------------------------ search

    public void start() {
        closed = false;
        adapter = BluetoothAdapter.getDefaultAdapter();
        if (adapter == null || !adapter.isEnabled()) {
            setState(NO_BLUETOOTH);
            return;
        }
        log("start: saved " + ScaleStore.mac(app) + ", location " + locationState(app));
        startScan();
        main.postDelayed(new LocCheck(this), 1500);
    }

    /**
     * The app targets API 30: Android hands out BLE scan results only with the location permission granted and the
     * location switch on — otherwise the scan runs and hears nothing, and the scale is never found.
     */
    public static boolean locationOn(Context c) {
        return locationState(c).equals("ok");
    }

    /** "ok", "no permission" or "switched off". */
    public static String locationState(Context c) {
        try {
            if (Build.VERSION.SDK_INT >= 23 && c.checkSelfPermission(
                    android.Manifest.permission.ACCESS_FINE_LOCATION) != android.content.pm.PackageManager.PERMISSION_GRANTED
                    && c.checkSelfPermission(android.Manifest.permission.ACCESS_COARSE_LOCATION)
                    != android.content.pm.PackageManager.PERMISSION_GRANTED) {
                return "no permission";
            }
            android.location.LocationManager lm = (android.location.LocationManager) c.getSystemService(
                    Context.LOCATION_SERVICE);
            if (lm == null || Build.VERSION.SDK_INT < 23) {
                return "ok";
            }
            boolean on = Build.VERSION.SDK_INT >= 28 ? lm.isLocationEnabled()
                    : lm.isProviderEnabled(android.location.LocationManager.GPS_PROVIDER)
                    || lm.isProviderEnabled(android.location.LocationManager.NETWORK_PROVIDER);
            return on ? "ok" : "switched off";
        } catch (Throwable t) {
            return "ok";
        }
    }

    /** Every 2 s while searching: location state in, and a note in the log of how much the radio hears. */
    void locCheck() {
        if (closed) {
            return;
        }
        boolean ok = locationOn(app);
        if (ok != locationOk) {
            locationOk = ok;
            log("location " + locationState(app) + ", adverts so far " + adverts);
            if (ok) {
                startScan();          // switched on: scan afresh (some stacks keep a scan started without it deaf)
            }
        }
        if (gatt == null && (state == SEARCHING || state == NO_LOCATION)) {
            setState(ok ? SEARCHING : NO_LOCATION);
        }
        main.postDelayed(new LocCheck(this), 2000);
    }

    /** One device heard while searching. */
    public static final class Seen {
        public String mac;
        public String name;
        public int rssi;
        public boolean ffb0;
        public long t;
    }

    void saw(BluetoothDevice d, int rssi, byte[] adv) {
        adverts++;
        String mac = d.getAddress();
        if (mac == null) {
            return;
        }
        Seen s = nearby.get(mac);
        boolean fresh = s == null;
        if (fresh) {
            if (nearby.size() >= 120) {
                return;
            }
            s = new Seen();
            s.mac = mac;
            nearby.put(mac, s);
        }
        String name = null;
        try {
            name = d.getName();
        } catch (Throwable ignored) {
        }
        if (name == null || name.length() == 0) {
            name = advName(adv);
        }
        if (name != null && name.length() > 0) {
            s.name = name;
        }
        s.rssi = rssi;
        s.ffb0 = s.ffb0 || advertisesFfb0(adv);
        s.t = System.currentTimeMillis();
        if (fresh) {
            log("seen " + mac + " " + rssi + " dBm " + (s.name == null ? "-" : "\"" + s.name + "\"")
                    + (s.ffb0 ? " FFB0" : "") + " adv " + hexAll(trimAdv(adv)));
        }
    }

    static byte[] trimAdv(byte[] adv) {
        if (adv == null) {
            return new byte[0];
        }
        int n = 0;
        while (n < adv.length && (adv[n] & 0xFF) != 0) {
            n += (adv[n] & 0xFF) + 1;
        }
        return java.util.Arrays.copyOf(adv, Math.min(n, adv.length));
    }

    /** Devices heard in the last 20 s, strongest first (the scale under the client's feet is the closest). */
    public List<Seen> nearby() {
        List<Seen> out = new ArrayList<Seen>();
        long now = System.currentTimeMillis();
        synchronized (nearby) {
            for (Seen s : nearby.values()) {
                if (now - s.t < 20000) {
                    out.add(s);
                }
            }
        }
        java.util.Collections.sort(out, new ByRssi());
        return out;
    }

    static final class ByRssi implements java.util.Comparator<Seen> {
        @Override
        public int compare(Seen x, Seen y) {
            return y.rssi - x.rssi;
        }
    }

    /** The trainer chose this device as the scale: saved, and the next advert from it connects. */
    public void pick(String mac) {
        log("picked " + mac);
        notScales.remove(mac);
        ScaleStore.setMac(app, mac);
        if (gatt == null) {
            startScan();
        }
    }

    public int adverts() {
        return adverts;
    }

    /** A scale is saved but has not been heard on this page (asleep, or held by the phone's Fitdays). */
    public boolean savedSilent() {
        org.json.JSONArray k = ScaleStore.known(app);
        if (k.length() == 0) {
            return false;
        }
        for (int i = 0; i < k.length(); i++) {
            String m = k.optJSONObject(i) != null ? k.optJSONObject(i).optString("mac") : "";
            if (m.length() > 0 && (nearby.containsKey(m.toUpperCase(Locale.ROOT)) || nearby.containsKey(m))) {
                return false;
            }
        }
        return true;
    }

    /** A scale this tablet has measured with (ScaleStore.known). */
    boolean known(String mac) {
        return ScaleStore.knownOf(app, mac) != null;
    }

    boolean anyKnown() {
        return ScaleStore.known(app).length() > 0;
    }

    void startScan() {
        if (closed) {
            return;
        }
        setState(SEARCHING);
        if (!wide && Build.VERSION.SDK_INT >= 21 && anyKnown()) {
            stopScan();
            if (startKnownScan()) {
                main.postDelayed(new Widen(this, ++widenToken), KNOWN_ONLY_MS);
                return;
            }
            wide = true;
        }
        try {
            stopScan();
            scan = new Scan(this);
            if (!adapter.startLeScan(scan)) {
                log("startLeScan refused");
                main.postDelayed(new Retry(this), 2000);
            }
        } catch (Throwable t) {
            log("scan: " + t);
            main.postDelayed(new Retry(this), 2000);
        }
    }

    void stopScan() {
        try {
            if (scan != null && adapter != null) {
                adapter.stopLeScan(scan);
            }
        } catch (Throwable ignored) {
        }
        scan = null;
        try {
            if (knownScan != null && adapter != null && Build.VERSION.SDK_INT >= 21
                    && adapter.getBluetoothLeScanner() != null) {
                adapter.getBluetoothLeScanner().stopScan((android.bluetooth.le.ScanCallback) knownScan);
            }
        } catch (Throwable ignored) {
        }
        knownScan = null;
    }

    /** Only the known scales, by address, in hardware: the others are not even heard. False = could not start. */
    boolean startKnownScan() {
        try {
            android.bluetooth.le.BluetoothLeScanner sc = adapter.getBluetoothLeScanner();
            org.json.JSONArray k = ScaleStore.known(app);
            List<android.bluetooth.le.ScanFilter> f = new ArrayList<android.bluetooth.le.ScanFilter>();
            StringBuilder macs = new StringBuilder();
            for (int i = 0; i < k.length(); i++) {
                String m = k.optJSONObject(i) != null ? k.optJSONObject(i).optString("mac") : "";
                if (BluetoothAdapter.checkBluetoothAddress(m.toUpperCase(Locale.ROOT))) {
                    f.add(new android.bluetooth.le.ScanFilter.Builder().setDeviceAddress(m.toUpperCase(Locale.ROOT))
                            .build());
                    macs.append(' ').append(m);
                }
            }
            if (sc == null || f.isEmpty()) {
                return false;
            }
            KnownScan cb = new KnownScan(this);
            sc.startScan(f, new android.bluetooth.le.ScanSettings.Builder()
                    .setScanMode(android.bluetooth.le.ScanSettings.SCAN_MODE_LOW_LATENCY).build(), cb);
            knownScan = cb;
            log("listening for the known scale(s):" + macs);
            return true;
        } catch (Throwable t) {
            log("known scan: " + t);
            return false;
        }
    }

    /** The wide search for any scale (the trainer opened the list, or the known ones stayed silent). */
    public void widen() {
        if (wide || closed) {
            return;
        }
        wide = true;
        log("wide search");
        if (gatt == null) {
            startScan();
        }
    }

    /** The scale: the address it had last time, its FFB0 service in the advert, or a scale-like name (either family). */
    boolean isScale(BluetoothDevice d, byte[] adv, int rssi) {
        String mac = d.getAddress();
        if (mac == null || notScales.contains(mac)) {
            return false;
        }
        int lv = ScaleLefu.variant(adv);
        if (lv > 0) {
            lefuVariant.put(mac.toUpperCase(Locale.ROOT), lv);
        }
        int la = ScaleLefu.needsAuth(adv);
        if (la >= 0) {
            lefuAuthFlag.put(mac.toUpperCase(Locale.ROOT), la);
        }
        String saved = ScaleStore.mac(app);
        if (mac.equalsIgnoreCase(saved) || known(mac)) {
            // a known scale connects at once — still read a Senssun XS advert, so an unnamed Senssun stays Senssun
            int[] sx = ScaleSenssun.xsAdvert(adv, mac);
            if (sx != null) {
                xsSeen.put(mac.toUpperCase(Locale.ROOT), sx);
            }
            return true;
        }
        Long until = backoff.get(mac);
        if (until != null && System.currentTimeMillis() < until.longValue()) {
            return false;
        }
        if ((saved != null && saved.length() > 0 || anyKnown()) && rssi < OTHER_SCALE_RSSI) {
            return false;         // the client's scale is known: a far one (the neighbour's, another room) is not it
        }
        if (advertisesFfb0(adv)) {
            return true;
        }
        int[] x = ScaleSenssun.xsAdvert(adv, mac);
        if (x != null) {
            xsSeen.put(mac.toUpperCase(Locale.ROOT), x);
            return true;
        }
        String name = null;
        try {
            name = d.getName();
        } catch (Throwable ignored) {
        }
        if (name == null) {
            name = advName(adv);
        }
        return looksLikeScale(name) || ScaleSenssun.looksLike(name) || ScaleLefu.looksLike(name);
    }

    static boolean looksLikeScale(String name) {
        if (name == null) {
            return false;
        }
        String n = name.toLowerCase(Locale.ROOT).trim();
        return n.contains("lescale") || n.contains("lepulse") || n.startsWith("le-p") || n.contains("scale")
                || n.contains("fitdays") || n.contains("icomon") || n.contains("runstar") || n.contains("starfit")
                || n.startsWith("fg20") || n.startsWith("fi20")
                // iComon / Fitdays short model names: the owner's P1 (FG2001ULB) shows itself as "F8"; Lescale F4P
                || n.matches("f\\d{1,2}[a-z]{0,2}") || n.startsWith("e.volve") || n.contains("sacoma")
                || n.equals("p1") || n.startsWith("p1 ") || n.startsWith("p1-");
    }

    /** FFB0 in the advert: a 16-bit (AD 0x02 / 0x03) or 128-bit (0x06 / 0x07) service list, or service data (0x16). */
    static boolean advertisesFfb0(byte[] adv) {
        for (int i = 0; adv != null && i + 1 < adv.length; ) {
            int len = adv[i] & 0xFF;
            if (len == 0 || i + len >= adv.length + 1) {
                break;
            }
            int type = adv[i + 1] & 0xFF;
            if (type == 0x02 || type == 0x03) {
                for (int j = i + 2; j + 1 <= i + len; j += 2) {
                    if (j + 1 < adv.length && ((adv[j] & 0xFF) | (adv[j + 1] & 0xFF) << 8) == 0xFFB0) {
                        return true;
                    }
                }
            } else if (type == 0x06 || type == 0x07) {
                // base UUID little-endian: bytes 12..13 of each 16-byte entry are the 16-bit part
                for (int j = i + 2; j + 15 <= i + len; j += 16) {
                    if (j + 13 < adv.length && ((adv[j + 12] & 0xFF) | (adv[j + 13] & 0xFF) << 8) == 0xFFB0
                            && adv[j + 14] == 0 && adv[j + 15] == 0) {
                        return true;
                    }
                }
            } else if (type == 0x16 && len >= 3 && i + 3 < adv.length
                    && ((adv[i + 2] & 0xFF) | (adv[i + 3] & 0xFF) << 8) == 0xFFB0) {
                return true;
            }
            i += len + 1;
        }
        return false;
    }

    static String advName(byte[] adv) {
        for (int i = 0; adv != null && i + 1 < adv.length; ) {
            int len = adv[i] & 0xFF;
            if (len == 0) {
                break;
            }
            int type = adv[i + 1] & 0xFF;
            if ((type == 0x08 || type == 0x09) && i + 1 + len <= adv.length) {
                try {
                    return new String(adv, i + 2, len - 1, "UTF-8").replace("\u0000", "").trim();
                } catch (Throwable ignored) {
                    return null;
                }
            }
            i += len + 1;
        }
        return null;
    }

    void found(BluetoothDevice d) {
        if (closed || gatt != null) {
            return;
        }
        stopScan();
        tried = true;
        xs = xsSeen.get(String.valueOf(d.getAddress()).toUpperCase(Locale.ROOT));
        log("found " + d.getAddress() + (xs == null ? "" : String.format(Locale.US,
                " XS v%02X model %04X%s", xs[0], xs[1], ScaleSenssun.pro(xs[1]) ? " (8 electrodes)" : "")));
        setState(CONNECTING);
        resetSession();
        linked = false;
        main.postDelayed(new ConnectTimeout(this, ++connectToken, d.getAddress()), CONNECT_TIMEOUT_MS);
        try {
            if (Build.VERSION.SDK_INT >= 23) {
                gatt = d.connectGatt(app, false, new Gatt(this), BluetoothDevice.TRANSPORT_LE);
            } else {
                gatt = d.connectGatt(app, false, new Gatt(this));
            }
        } catch (Throwable t) {
            log("connect: " + t);
            gatt = null;
            main.postDelayed(new Retry(this), 1000);
        }
    }

    void resetSession() {
        gen = 0;
        seq = 0;
        handshakeSent = false;
        heard = false;
        replyIndex = 0;
        usersSent = false;
        liveKg = 0;
        liveStable = false;
        results = 0;
        senssun.reset();
        lefu.reset();
        lefuAuth = null;
        lefuF2 = null;
        lefuPull = null;
        pullToken++;
        lefuUserStep = 0;
        userToken++;
        authToken++;
        lefu.kg = 0;
        rawLogged = 0;
        xsSn = 0;
        xsHelloSent = false;
        ops.clear();
        busy = false;
        write = null;
    }

    // ------------------------------------------------------------------ GATT (posted to the main thread)

    void onConnection(BluetoothGatt g, int status, int newState) {
        if (g != gatt) {
            return;
        }
        if (newState == BluetoothProfile.STATE_CONNECTED) {
            linked = true;
            log("connected");
            try {
                g.requestConnectionPriority(BluetoothGatt.CONNECTION_PRIORITY_HIGH);   // short interval: discovery + CCCDs in ms
            } catch (Throwable ignored) {
            }
            try {
                g.discoverServices();
            } catch (Throwable t) {
                log("discover: " + t);
            }
        } else if (newState == BluetoothProfile.STATE_DISCONNECTED) {
            log("disconnected " + status);
            if (!linked) {
                skip(g.getDevice().getAddress(), "no link (" + status + ")");
            }
            closeGatt();
            if (!closed) {
                main.postDelayed(new Retry(this), 600);      // the scale sleeps between weigh-ins: listen again
            }
        }
    }

    void onServices(BluetoothGatt g) {
        if (g != gatt) {
            return;
        }
        String mac = g.getDevice().getAddress();
        BluetoothGattService s = g.getService(ScaleProtocol.SERVICE);
        if (s != null && s.getCharacteristic(ScaleProtocol.WRITE) != null) {
            ScaleStore.setMac(app, mac);
            write = s.getCharacteristic(ScaleProtocol.WRITE);
            gen = s.getCharacteristic(ScaleProtocol.NAME_IMAGE) != null ? 'A' : 'B';
            ScaleStore.setKind(app, gen, 0);
            log("gen " + gen);
            subscribe(g, s.getCharacteristic(ScaleProtocol.LIVE));
            subscribe(g, s.getCharacteristic(ScaleProtocol.FRAMES));
            ops.add(new Op(Op.READY, null, null));
            pump();
            return;
        }
        BluetoothGattCharacteristic note = null, wr = null;
        BluetoothGattService sa = g.getService(ScaleSenssun.SERVICE_A);
        if (sa != null && sa.getCharacteristic(ScaleSenssun.NOTIFY_A) != null
                && sa.getCharacteristic(ScaleSenssun.WRITE_A) != null) {
            note = sa.getCharacteristic(ScaleSenssun.NOTIFY_A);
            wr = sa.getCharacteristic(ScaleSenssun.WRITE_A);
        } else if (s != null && s.getCharacteristic(ScaleSenssun.CHAR_B) != null) {
            note = wr = s.getCharacteristic(ScaleSenssun.CHAR_B);
        }
        String name = null;
        try {
            name = g.getDevice().getName();
        } catch (Throwable ignored) {
        }
        if (name == null || name.length() == 0) {
            Seen seen = nearby.get(mac);
            name = seen != null ? seen.name : null;     // the advert's name: the GATT cache can be empty
        }
        boolean savedHere = mac.equalsIgnoreCase(ScaleStore.mac(app)) || known(mac);
        boolean named = looksLikeScale(name) || ScaleSenssun.looksLike(name) || ScaleLefu.looksLike(name)
                || savedHere;
        // Lefu Torre (Webber PS577 / CF577, Unique Health): FFF0 with FFF1 + FFF2 + FFF3 — before Senssun, whose layout
        // A is FFF0 / FFF1 / FFF2 too. Only on proof: a Lefu model name, or the saved scale already known as Lefu. Not
        // a generic "scale" name, and a Senssun name always stays Senssun. The xs advert does not decide here:
        // Lefu's advert carries the MAC at the same place as Senssun's XS one.
        BluetoothGattService lf = g.getService(ScaleLefu.SERVICE);
        boolean lefuGatt = lf != null && lf.getCharacteristic(ScaleLefu.F1) != null
                && lf.getCharacteristic(ScaleLefu.F2) != null && lf.getCharacteristic(ScaleLefu.F3) != null;
        // Lefu's own property layout: FFF1 and FFF2 both write + notify, FFF3 notify. Senssun's layout A has a
        // notify-only FFF1, so this tells them apart without a name (a scale picked by hand from the list).
        boolean lefuProps = lefuGatt && writable(lf.getCharacteristic(ScaleLefu.F1))
                && notifies(lf.getCharacteristic(ScaleLefu.F1)) && writable(lf.getCharacteristic(ScaleLefu.F2))
                && notifies(lf.getCharacteristic(ScaleLefu.F2)) && notifies(lf.getCharacteristic(ScaleLefu.F3));
        if (lefuGatt && !ScaleSenssun.looksLike(name) && (ScaleLefu.looksLike(name)
                || savedHere && (ScaleStore.knownKind(app, mac) == 'L'
                || mac.equalsIgnoreCase(ScaleStore.mac(app)) && ScaleStore.kind(app) == 'L') || lefuProps && named)) {
            Integer v = lefuVariant.get(mac.toUpperCase(Locale.ROOT));
            org.json.JSONObject kn = ScaleStore.knownOf(app, mac);
            lefu.product = v != null ? v.intValue() : kn != null ? kn.optInt("lfp", 1)
                    : savedHere ? ScaleStore.lefuProduct(app) : 1;
            xs = null;
            ScaleStore.setMac(app, mac);
            ScaleStore.setKind(app, 'L', lefu.product);
            write = lf.getCharacteristic(ScaleLefu.F1);
            gen = 'L';
            everLefu = true;
            log("gen L (Lefu Torre FFF1-3, calibration " + lefu.product + ") " + name);
            logServices(g);
            lefuF2 = lf.getCharacteristic(ScaleLefu.F2);
            subscribe(g, lf.getCharacteristic(ScaleLefu.F1));
            subscribe(g, lefuF2);
            subscribe(g, lf.getCharacteristic(ScaleLefu.F3));
            // MTU first (the handshake's packets are 21 bytes), then the handshake when the advert asks for it or
            // says nothing (a unit that does not want it ignores C0: the wait ends and the session goes on)
            // The SDK's order (TorreDelegate$targetF2$1): needAuth → C0 straight after the CCCDs and the MTU only
            // after the unit's verdict; no auth → MTU, then the commands.
            Integer au = lefuAuthFlag.get(mac.toUpperCase(Locale.ROOT));
            log("L advert: auth " + (au == null ? "unknown" : au.intValue() == 1 ? "required" : "not required"));
            if (au != null && au.intValue() == 0) {
                ops.add(new Op(Op.MTU, null, null));
                ops.add(new Op(Op.READY, null, null));
            } else {
                ops.add(new Op(Op.AUTH, null, null));
            }
            pump();
            return;
        }
        // FFF0 is common outside scales: Senssun layout A only on a scale-like name (or the saved scale)
        if (note != null && (sa == null || named || xs != null)) {
            ScaleStore.setMac(app, mac);
            write = wr;
            gen = 'S';
            ScaleStore.setKind(app, 'S', 0);
            log("gen S (Senssun/MovingLife " + (sa != null ? "FFF0" : "FFB0") + ") " + name);
            logServices(g);
            subscribe(g, note);
            ops.add(new Op(Op.READY, null, null));
            pump();
            return;
        }
        if (named) {
            // an unknown protocol is captured, not remembered: it must not take the known scale's place
            gen = 'X';
            log("gen X: unknown scale protocol, capturing " + name + " " + mac);
            logServices(g);
            for (BluetoothGattService sv : g.getServices()) {
                for (BluetoothGattCharacteristic ch : sv.getCharacteristics()) {
                    if ((ch.getProperties() & (BluetoothGattCharacteristic.PROPERTY_NOTIFY
                            | BluetoothGattCharacteristic.PROPERTY_INDICATE)) != 0) {
                        subscribe(g, ch);
                    }
                }
            }
            ops.add(new Op(Op.READY, null, null));
            pump();
            return;
        }
        log("not a scale: " + mac + " " + name);
        notScales.add(mac);
        closeGatt();
        main.postDelayed(new Retry(this), 300);
    }

    /** The GATT table in the diagnostics log: every service, characteristic and its properties. */
    void logServices(BluetoothGatt g) {
        try {
            for (BluetoothGattService sv : g.getServices()) {
                StringBuilder b = new StringBuilder("svc ").append(sv.getUuid());
                for (BluetoothGattCharacteristic ch : sv.getCharacteristics()) {
                    b.append("\n  chr ").append(ch.getUuid()).append(" props 0x")
                            .append(Integer.toHexString(ch.getProperties()));
                }
                log(b.toString());
            }
        } catch (Throwable t) {
            log("services: " + t);
        }
    }

    void subscribe(BluetoothGatt g, BluetoothGattCharacteristic ch) {
        if (ch == null) {
            return;
        }
        try {
            g.setCharacteristicNotification(ch, true);
        } catch (Throwable t) {
            log("notify: " + t);
        }
        BluetoothGattDescriptor d = ch.getDescriptor(ScaleProtocol.CCCD);
        if (d != null) {
            boolean indicate = (ch.getProperties() & BluetoothGattCharacteristic.PROPERTY_INDICATE) != 0
                    && (ch.getProperties() & BluetoothGattCharacteristic.PROPERTY_NOTIFY) == 0;
            ops.add(new Op(Op.DESC, d, indicate ? BluetoothGattDescriptor.ENABLE_INDICATION_VALUE
                    : BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE));
        }
    }

    void onChanged(java.util.UUID uuid, byte[] data) {
        if (data == null) {
            return;
        }
        if (gen == 'L') {
            onFrameL(uuid, data);
            return;
        }
        if (gen != 'S' && gen != 'X' && rawLogged < RAW_S) {
            rawLogged++;      // the first frames of every ICOMON connection: a real P1 capture to check the decode
            log("rx " + uuid.toString().substring(4, 8) + " " + hexAll(data));
        }
        if (gen == 'A' && !heard && ScaleProtocol.looksLikeB(data)) {
            gen = 'B';        // FFB4 is there but the scale speaks the 20-byte family (FG2001ULB / Lescale P1)
            log("gen A -> B by the first frame");
            main.postDelayed(new Beat(this, ++beatToken), BEAT_MS);
        }
        if (gen == 'A') {
            onFrameA(uuid, data);
        } else if (gen == 'S') {
            onFrameS(uuid, data);
        } else if (gen == 'X') {
            if (rawLogged < RAW_CAP) {
                rawLogged++;
                log("rx " + uuid.toString().substring(4, 8) + " " + hexAll(data));
            }
        } else {
            onFrameB(uuid, data);
        }
    }

    void onReady() {
        setState(READY);
        if (gen == 'A') {
            main.postDelayed(new Unprompted(this), HELLO_WAIT_MS);
        } else if (gen == 'S' && xs != null) {
            if (xs[0] == ScaleSenssun.XS_V30) {
                log("XS v30 (encrypted) — not supported, frames logged");
            } else {
                xsHello(xs[0], xs[0] >= 0x11);
            }
        } else if (gen == 'S') {
            java.util.Calendar c = java.util.Calendar.getInstance();
            send(ScaleSenssun.date(c.get(java.util.Calendar.YEAR), c.get(java.util.Calendar.DAY_OF_YEAR)), true);
            send(ScaleSenssun.time(c.get(java.util.Calendar.HOUR_OF_DAY), c.get(java.util.Calendar.MINUTE),
                    c.get(java.util.Calendar.SECOND)), true);
        } else if (gen == 'L') {
            send(ScaleLefu.time(System.currentTimeMillis(),
                    java.util.TimeZone.getDefault().getOffset(System.currentTimeMillis())), true);
            if (lefuF2 != null) {
                // who stands on it: the guest (Lefu's normalMemberId, all zeros), as the SDK's confirmCurrentUser —
                // without it the unit idled exactly 26 s between "settled" and "measuring" on every weigh-in
                lefuUserStep = 1;
                sendTo(lefuF2, ScaleLefu.userStart());
                main.postDelayed(new UserWait(this, ++userToken), USER_WAIT_MS);
            } else {
                lefuStart();
            }
        } else if (gen == 'X') {
            // nothing to say: listen and log
        } else {
            main.postDelayed(new Beat(this, ++beatToken), BEAT_MS);
        }
    }

    // ------------------------------------------------------------------ generation A

    long unixNow() {
        return System.currentTimeMillis() / 1000;
    }

    static int utcOffsetMin() {
        return TimeZone.getDefault().getOffset(System.currentTimeMillis()) / 60000;
    }

    void handshakeA() {
        if (handshakeSent) {
            return;
        }
        handshakeSent = true;
        List<byte[]> f = ScaleProtocol.handshakeA(seq, unixNow(), utcOffsetMin(), heightCm, lastKg, male, age,
                ScaleProtocol.uidBytes(clientId));
        seq += f.size();
        for (byte[] b : f) {
            send(b, true);
        }
    }

    void onFrameA(java.util.UUID uuid, byte[] data) {
        if (ScaleProtocol.LIVE.equals(uuid)) {
            double kg = ScaleProtocol.liveWeightA(data);
            if (kg > 0) {
                live(kg, false);
            } else if (Double.isNaN(kg) && !oddLive) {
                oddLive = true;
                log("live frame " + data.length + " B: " + hex(data));
            } else if (kg == 0 && liveKg > 5) {
                live(0, false);       // stepped off
            }
            return;
        }
        ScaleProtocol.FrameA f = ScaleProtocol.parseA(data);
        if (f == null) {
            return;
        }
        heard = true;
        if (f.type == ScaleProtocol.A_HELLO) {
            send(ScaleProtocol.ackA(seq++, f.seq), true);
            handshakeA();
        } else if (f.type == ScaleProtocol.A_RESULT || f.type == ScaleProtocol.A_STORED) {
            send(ScaleProtocol.ackA(seq++, f.seq), true);
            ScaleProtocol.Reading r = ScaleProtocol.decodeA(f);
            if (r != null && !r.stored) {
                finish(r);
            }
        }
    }

    // ------------------------------------------------------------------ generation B

    void onFrameB(java.util.UUID uuid, byte[] data) {
        boolean control = data.length == 20 && ((data[3] & 0xFF) == ScaleProtocol.B_COUNTER
                || (data[3] & 0xFF) == ScaleProtocol.B_RESULT) && data[2] == 0 && ScaleProtocol.validB(data);
        byte[] m = (ScaleProtocol.LIVE.equals(uuid) ? asmLive : asmFrames).add(data);
        if (control) {
            sendB(ScaleProtocol.ackB(replyIndex));
            replyIndex = (replyIndex + 1) & 0xFF;
        }
        ScaleProtocol.Reading r = ScaleProtocol.decodeB(m);
        if (r == null) {
            return;
        }
        heard = true;
        if (r.result) {
            finish(r);
        } else if (r.weightKg > 0 || liveKg > 5) {
            live(r.weightKg, r.stable);
        }
    }

    void sendB(byte[] payload) {
        for (byte[] f : ScaleProtocol.framesB(seq, payload)) {
            send(f, false);
        }
        seq = (seq + 1) & 0xFF;
    }

    /** The BA heartbeat that keeps the scale's composition screen unlocked; BB + BD once. */
    void beat(int token) {
        if (token != beatToken || closed || gatt == null || gen != 'B') {
            return;
        }
        double kg = liveKg > 0 ? liveKg : 0;
        if (kg > 0) {
            sendB(ScaleProtocol.syncB(unixNow(), ScaleProtocol.uidLong(clientId), heightCm, kg, male, age, false));
            if (!usersSent) {
                usersSent = true;
                sendB(ScaleProtocol.usersB(ScaleProtocol.uidLong(clientId), heightCm, kg, male, age));
                sendB(ScaleProtocol.otherB());
            }
        }
        main.postDelayed(new Beat(this, token), BEAT_MS);
    }

    // ------------------------------------------------------------------ Senssun / MovingLife

    static final int RAW_CAP = 400, RAW_S = 200;

    void onFrameS(java.util.UUID uuid, byte[] data) {
        if (rawLogged < RAW_S) {
            rawLogged++;
            log("rx S " + hexAll(data));
        }
        if (data.length >= 2 && (data[0] & 0xFF) == 0xFF && (data[1] & 0xFF) == 0xA5) {
            onClassicS(data);
            return;
        }
        byte[] f = xsAsm.add(data);
        if (f == null) {
            return;
        }
        ScaleSenssun.XsFrame x = ScaleSenssun.parseXs(f);
        if (!xsHelloSent) {
            // not advertised as XS: the first frame names the family — say hello in every variant of it
            xsHello(-1, (f[0] & 0xFF) == 0x33);
        }
        if (x.kind == ScaleSenssun.XsFrame.OTHER) {
            log("XS rx func " + Integer.toHexString(x.func) + ": " + hexAll(f));
        }
        if (x.ackWanted) {
            send(ScaleSenssun.ack(xsSn++, f), true);
        }
        if (x.kind == ScaleSenssun.XsFrame.LIVE) {
            heard = true;
            live(x.kg, x.stable);
        } else if (x.kind == ScaleSenssun.XsFrame.RESULT && ScaleSenssun.stored(x, unixNow())) {
            log("XS stored weigh-in skipped (" + x.time + ")");
        } else if (x.kind == ScaleSenssun.XsFrame.RESULT && !x.finished) {
            heard = true;
            log("XS result " + x.kg + " kg, error " + x.error + ", z20 " + java.util.Arrays.toString(x.z20)
                    + ", z100 " + java.util.Arrays.toString(x.z100));
            live(x.kg, true);
            finish(ScaleSenssun.reading(x));
        }
    }

    boolean xsHelloSent;

    // ------------------------------------------------------------------ Lefu Torre (ScaleLefu)

    final ScaleLefu.Reader lefu = new ScaleLefu.Reader();
    /** Lefu calibration product by MAC, from the adverts ({@link ScaleLefu#variant}). */
    final java.util.Map<String, Integer> lefuVariant = java.util.Collections.synchronizedMap(
            new java.util.HashMap<String, Integer>());

    void onFrameL(java.util.UUID uuid, byte[] data) {
        if (rawLogged < RAW_CAP) {
            rawLogged++;      // every frame of the first weigh-ins: the capture to confirm the decode on the PS577
            log("rx L " + uuid.toString().substring(4, 8) + " " + hexAll(data));
        }
        if (ScaleLefu.F2.equals(uuid) && lefuAuth != null && data.length > 0
                && ((data[0] & 0xFF) == 0xC1 || (data[0] & 0xFF) == 0xC3)) {
            int r = lefuAuth.add(data);
            if (r == ScaleLefu.Auth.SEND) {
                log("L auth: the unit answered (C1) → C2");
                for (byte[] p : lefuAuth.out) {
                    sendTo(lefuF2, p);
                }
            } else if (r == ScaleLefu.Auth.OK) {
                log("L auth: accepted (C3)");
                lefuAuthDone(true);
            } else if (r == ScaleLefu.Auth.REFUSED) {
                log("L auth: refused " + hexAll(data));
                lefuAuthDone(false);
            }
            return;
        }
        if (ScaleLefu.F2.equals(uuid) && lefuUserStep != 0 && data.length >= 4 && (data[0] & 0xFF) == 0x05) {
            int sub = data[2] & 0xFF, st = data[3] & 0xFF;
            if (sub == 0x06 && lefuUserStep == 1) {
                if (st == 0) {
                    lefuUserStep = 2;
                    sendTo(lefuF2, ScaleLefu.guestId());
                    sendTo(lefuF2, ScaleLefu.userEnd());
                } else {
                    log("L user: refused (" + st + ") — measuring without it");
                    lefuStart();
                }
            } else if (sub == 0x07 && lefuUserStep == 2) {
                log(st == 0 ? "L user: guest set" : "L user: guest not taken (" + st + ") — measuring anyway");
                lefuStart();
            }
            return;
        }
        if (ScaleLefu.F2.equals(uuid) && lefuPull != null && data.length > 0) {
            int r = lefuPull.add(data);
            for (byte[] p : lefuPull.out) {
                sendTo(lefuF2, p);
            }
            if (r == ScaleLefu.Pull.DONE) {
                pullDone(false);
            }
            return;
        }
        if (!ScaleLefu.F3.equals(uuid)) {
            return;           // FFF1 answers / other FFF2 bulk: logged only
        }
        int what = lefu.add(data);
        if (what == ScaleLefu.Reader.LIVE) {
            heard = true;
            live(lefu.kg, lefu.stable);
        } else if (what == ScaleLefu.Reader.FAILED) {
            log("L impedance failed, segments 0x" + Integer.toHexString(lefu.failMask));
        } else if (what == ScaleLefu.Reader.IMPEDANCE && lefu.fourElectrodes) {
            log("L 4-electrode impedance frame (not this scale's kind): weight only");
        } else if (what == ScaleLefu.Reader.DONE && lefu.anyNew && lefu.kg > 2 && lefuPull == null) {
            heard = true;
            log(String.format(Locale.US, "L result %.2f kg, hr %d, z20 %s, z100 %s (Ω×10)", lefu.kg, lefu.bpm,
                    java.util.Arrays.toString(lefu.z20), java.util.Arrays.toString(lefu.z100)));
            live(lefu.kg, true);
            boolean full = lefu.failMask == 0 && lefu.complete8();
            if (full && !lefu.signature().equals(lastSignature())) {
                keepSignature(lefu.signature());
                finish(lefu.reading());
                lefu.reset();     // the scale repeats "complete": only new frames make the next result
            } else {
                // the unit measured (state 15 → 25, "05 01 01" = a new stored record) but sent nothing live, or
                // replayed an older weigh-in to the 0.1 Ω: read this weigh-in back from its memory
                log(full ? "L the impedances repeat the previous weigh-in exactly (the unit replayed its memory)"
                        + " — reading this weigh-in from the unit's memory"
                        : "L no impedances live — reading this weigh-in from the unit's memory");
                startPull();
            }
        }
    }

    /** The online-user step before measuring: 0 none, 1 asked, 2 id sent. */
    int lefuUserStep;
    int userToken;
    static final long USER_WAIT_MS = 3000;

    void lefuStart() {
        lefuUserStep = 0;
        userToken++;
        send(ScaleLefu.startMeasure(), true);
        main.postDelayed(new KeepAlive(this, ++beatToken), ScaleLefu.KEEP_ALIVE_MS);
    }

    void userWait(int token) {
        if (token == userToken && lefuUserStep != 0) {
            log("L user: no answer in " + USER_WAIT_MS / 1000 + " s — measuring without it");
            lefuStart();
        }
    }

    static final class UserWait implements Runnable {
        final ScaleLink link;
        final int token;

        UserWait(ScaleLink link, int token) {
            this.link = link;
            this.token = token;
        }

        @Override
        public void run() {
            link.userWait(token);
        }
    }

    /** Reading the weigh-in back from the unit's memory (null = none). */
    ScaleLefu.Pull lefuPull;
    int pullToken;
    static final long PULL_WAIT_MS = 15000;

    void startPull() {
        lefuPull = new ScaleLefu.Pull(System.currentTimeMillis(),
                java.util.TimeZone.getDefault().getOffset(System.currentTimeMillis()), lefu.kg);
        for (byte[] p : lefuPull.start()) {
            sendTo(lefuF2, p);
        }
        main.postDelayed(new PullWait(this, ++pullToken), PULL_WAIT_MS);
    }

    void pullDone(boolean timedOut) {
        ScaleLefu.Pull p = lefuPull;
        if (p == null) {
            return;
        }
        lefuPull = null;
        pullToken++;
        if (timedOut) {
            sendTo(lefuF2, new byte[] {0x02, 0x02, 0x0A, 0x00});     // close a history read left open
        }
        ScaleLefu.Record r = p.best;
        log("L memory: " + p.users.size() + " user(s), " + p.records + " record(s)"
                + (timedOut ? ", no end in " + PULL_WAIT_MS / 1000 + " s" : "")
                + (r != null ? String.format(Locale.US, " → this weigh-in: %.2f kg, z20 %s, z100 %s (Ω×10)", r.kg,
                java.util.Arrays.toString(r.z20), java.util.Arrays.toString(r.z100))
                : " → none from this weigh-in: weight only"));
        if (r != null && !ScaleLefu.Reader.signatureOf(r).equals(lastSignature())) {
            lefu.take(r);
            keepSignature(lefu.signature());
        } else {
            lefu.reset();     // no stale segments on the page
        }
        finish(lefu.reading());
        lefu.reset();
    }

    void pullWait(int token) {
        if (token == pullToken && lefuPull != null) {
            pullDone(true);
        }
    }

    static final class PullWait implements Runnable {
        final ScaleLink link;
        final int token;

        PullWait(ScaleLink link, int token) {
            this.link = link;
            this.token = token;
        }

        @Override
        public void run() {
            link.pullWait(token);
        }
    }

    /** The last accepted impedances of this unit (a replay is never a new weigh-in). */
    String lastSignature() {
        try {
            return gatt == null ? "" : ScaleStore.prefs(app).getString("lz" + gatt.getDevice().getAddress(), "");
        } catch (Throwable t) {
            return "";
        }
    }

    void keepSignature(String s) {
        try {
            if (gatt != null) {
                ScaleStore.prefs(app).edit().putString("lz" + gatt.getDevice().getAddress(), s).apply();
            }
        } catch (Throwable t) {
            log("keep signature: " + t);
        }
    }

    /** FFF2 for the handshake; the handshake in progress (null = none). */
    BluetoothGattCharacteristic lefuF2;
    ScaleLefu.Auth lefuAuth;
    int authToken;
    final java.util.Map<String, Integer> lefuAuthFlag = java.util.Collections.synchronizedMap(
            new java.util.HashMap<String, Integer>());
    /** The unit's answer to the handshake: after this the session goes on without it (logged). */
    static final long AUTH_WAIT_MS = 6000;

    static boolean writable(BluetoothGattCharacteristic c) {
        return c != null && (c.getProperties() & (BluetoothGattCharacteristic.PROPERTY_WRITE
                | BluetoothGattCharacteristic.PROPERTY_WRITE_NO_RESPONSE)) != 0;
    }

    static boolean notifies(BluetoothGattCharacteristic c) {
        return c != null && (c.getProperties() & (BluetoothGattCharacteristic.PROPERTY_NOTIFY
                | BluetoothGattCharacteristic.PROPERTY_INDICATE)) != 0;
    }

    void sendTo(BluetoothGattCharacteristic ch, byte[] frame) {
        if (ch == null) {
            return;
        }
        Op op = new Op(Op.WRITE_ACKED, null, frame);
        op.ch = ch;
        ops.add(op);
        pump();
    }

    void lefuAuthStart() {
        if (gatt == null || lefuF2 == null) {
            return;
        }
        lefuAuth = new ScaleLefu.Auth(gatt.getDevice().getAddress(), ScaleLefu.token());
        java.util.List<byte[]> c0 = lefuAuth.start();
        log("L auth: C0 (" + c0.size() + " packets)");
        for (byte[] p : c0) {
            sendTo(lefuF2, p);
        }
        main.postDelayed(new AuthWait(this, ++authToken), AUTH_WAIT_MS);
    }

    void lefuAuthDone(boolean ok) {
        if (lefuAuth == null) {
            return;
        }
        lefuAuth = null;
        authToken++;
        if (!ok) {
            log("L auth failed — going on, the unit may still send");
        }
        ops.add(new Op(Op.MTU, null, null));     // the SDK asks for the MTU only after the handshake
        ops.add(new Op(Op.READY, null, null));
        pump();
    }

    void authWait(int token) {
        if (token != authToken || lefuAuth == null) {
            return;
        }
        log("L auth: no answer in " + AUTH_WAIT_MS / 1000 + " s — going on without it");
        lefuAuthDone(true);
    }

    static final class AuthWait implements Runnable {
        final ScaleLink link;
        final int token;

        AuthWait(ScaleLink link, int token) {
            this.link = link;
            this.token = token;
        }

        @Override
        public void run() {
            link.authWait(token);
        }
    }

    void keepAlive(int token) {
        if (token != beatToken || gatt == null || gen != 'L' || closed) {
            return;
        }
        send(ScaleLefu.keepAlive(), false);
        main.postDelayed(new KeepAlive(this, token), ScaleLefu.KEEP_ALIVE_MS);
    }

    static final class KeepAlive implements Runnable {
        final ScaleLink link;
        final int token;

        KeepAlive(ScaleLink link, int token) {
            this.link = link;
            this.token = token;
        }

        @Override
        public void run() {
            link.keepAlive(token);
        }
    }

    /** Time and the person on the scale (the SDK's workflow: sync time → set user → wait for data). */
    void xsHello(int ver, boolean v11Family) {
        xsHelloSent = true;
        java.util.List<byte[]> h = ScaleSenssun.hello(ver, v11Family, xsSn, utcOffsetMin(), unixNow(), male, heightCm,
                age, liveKg > 5 ? liveKg : lastKg);
        xsSn += h.size();
        log("XS hello v" + (ver < 0 ? (v11Family ? "11-family" : "1-family") : Integer.toHexString(ver)) + ": "
                + h.size() + " frames");
        for (byte[] b : h) {
            send(b, true);
        }
    }

    /** The classic Senssun frames (FF A5 …). */
    void onClassicS(byte[] data) {
        int k = senssun.add(data);
        if (k == ScaleSenssun.Reader.NONE) {
            return;
        }
        heard = true;
        if (k == ScaleSenssun.Reader.LIVE) {
            live(senssun.kg, false);
        } else if (k == ScaleSenssun.Reader.STABLE) {
            live(senssun.kg, true);
            send(ScaleSenssun.user(male, age, heightCm), true);
        } else {
            if (k == ScaleSenssun.Reader.ERROR) {
                log("S: fat test failed (contact) — weight only");
            }
            log("S result " + senssun.kg + " kg, fat " + senssun.fatPct + " %, water " + senssun.waterPct
                    + " %, muscle " + senssun.musclePct + " %, bone " + senssun.boneKg + " kg, kcal " + senssun.kcal);
            finish(senssun.reading());
        }
    }

    // ------------------------------------------------------------------ shared

    void live(double kg, boolean stable) {
        liveKg = kg;
        liveStable = stable;
        if (state != MEASURING && state != DONE && kg > 5) {
            setState(MEASURING);
        } else if (state == DONE && kg < 2) {
            setState(READY);          // stepped off after a result: the next one on is a new measurement
        }
        listener.onLive(kg, stable);
    }

    /** A result: delivered every time (the page drops a repeat); the link stays while the client stands. */
    void finish(ScaleProtocol.Reading r) {
        results++;
        gotResult = true;
        log("result " + results + ": " + r.weightKg + " kg, z20 " + java.util.Arrays.toString(r.z20));
        if (gatt != null && gen != 'X') {
            try {
                String mac = gatt.getDevice().getAddress();
                Seen seen = mac != null ? nearby.get(mac) : null;
                String name = seen != null ? seen.name : null;
                if (name == null) {
                    name = gatt.getDevice().getName();
                }
                ScaleStore.remember(app, mac, gen, gen == 'L' ? lefu.product : 0, name);
                wide = false;     // known now: the next listen on this page is for it first
            } catch (Throwable ignored) {
            }
        }
        setState(DONE);
        listener.onResult(r);
    }

    static String hex(byte[] d) {
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < d.length && i < 24; i++) {
            b.append(String.format(Locale.US, "%02x", d[i] & 0xFF));
        }
        return b.toString();
    }

    static String hexAll(byte[] d) {
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < d.length; i++) {
            b.append(String.format(Locale.US, i == 0 ? "%02x" : " %02x", d[i] & 0xFF));
        }
        return b.toString();
    }

    void setState(int s) {
        if (state != s) {
            state = s;
            listener.onState(s);
        }
    }

    /** Stop everything (the screen closed). */
    public void close() {
        if (!closed && tried && (!gotResult || everLefu)) {
            ScaleLogSend.send(app);       // a link without a result (or a Lefu one): its log to our server
        }
        closed = true;
        stopScan();
        closeGatt();
        main.removeCallbacksAndMessages(null);
    }

    void closeGatt() {
        BluetoothGatt g = gatt;
        gatt = null;
        write = null;
        ops.clear();
        busy = false;
        if (g != null) {
            try {
                g.disconnect();
            } catch (Throwable ignored) {
            }
            try {
                g.close();
            } catch (Throwable ignored) {
            }
        }
    }

    // ------------------------------------------------------------------ one GATT operation at a time

    void send(byte[] frame, boolean withResponse) {
        if (write == null) {
            return;
        }
        ops.add(new Op(withResponse ? Op.WRITE_ACKED : Op.WRITE_FAST, null, frame));
        pump();
    }

    void pump() {
        if (busy || gatt == null) {
            return;
        }
        // busy is re-checked each round: READY / AUTH run inline and queue writes (a nested pump starts the first
        // one) — without the check the outer loop pushed the second packet of C0 into a busy stack and lost it
        while (!busy && gatt != null && !ops.isEmpty()) {
            Op op = ops.remove(0);
            boolean started = false;
            try {
                if (op.kind == Op.READY) {
                    onReady();
                    continue;
                } else if (op.kind == Op.AUTH) {
                    lefuAuthStart();
                    continue;
                } else if (op.kind == Op.MTU) {
                    started = Build.VERSION.SDK_INT >= 21 && gatt.requestMtu(247);
                } else if (op.kind == Op.DESC) {
                    op.desc.setValue(op.data);
                    started = gatt.writeDescriptor(op.desc);
                } else {
                    BluetoothGattCharacteristic w = op.ch != null ? op.ch : write;
                    w.setWriteType(op.kind == Op.WRITE_ACKED
                            && (w.getProperties() & BluetoothGattCharacteristic.PROPERTY_WRITE) != 0
                            ? BluetoothGattCharacteristic.WRITE_TYPE_DEFAULT
                            : BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE);
                    w.setValue(op.data);
                    started = gatt.writeCharacteristic(w);
                }
            } catch (Throwable t) {
                log("op: " + t);
            }
            if (started) {
                busy = true;
                main.postDelayed(new OpTimeout(this, ++opToken), OP_TIMEOUT_MS);
                return;
            }
        }
    }

    void opDone() {
        busy = false;
        opToken++;
        pump();
    }

    static final class Op {
        static final int DESC = 1, WRITE_ACKED = 2, WRITE_FAST = 3, READY = 4, MTU = 5, AUTH = 6;
        final int kind;
        final BluetoothGattDescriptor desc;
        final byte[] data;
        /** The characteristic a write goes to; null = the link's write characteristic. */
        BluetoothGattCharacteristic ch;

        Op(int kind, BluetoothGattDescriptor desc, byte[] data) {
            this.kind = kind;
            this.desc = desc;
            this.data = data;
        }
    }

    // ------------------------------------------------------------------ named callbacks (dx: no anonymous classes)

    static final class Scan implements BluetoothAdapter.LeScanCallback {
        final ScaleLink link;

        Scan(ScaleLink link) {
            this.link = link;
        }

        @Override
        public void onLeScan(BluetoothDevice device, int rssi, byte[] scanRecord) {
            try {
                if (device != null) {
                    link.saw(device, rssi, scanRecord);
                }
                if (device != null && link.isScale(device, scanRecord, rssi)) {
                    link.main.post(new Found(link, device));
                }
            } catch (Throwable ignored) {
            }
        }
    }

    static final class KnownScan extends android.bluetooth.le.ScanCallback {
        final ScaleLink link;

        KnownScan(ScaleLink link) {
            this.link = link;
        }

        @Override
        public void onScanResult(int callbackType, android.bluetooth.le.ScanResult res) {
            try {
                BluetoothDevice device = res.getDevice();
                byte[] adv = res.getScanRecord() != null ? res.getScanRecord().getBytes() : new byte[0];
                if (device != null) {
                    link.saw(device, res.getRssi(), adv);
                }
                if (device != null && link.isScale(device, adv, res.getRssi())) {
                    link.main.post(new Found(link, device));
                }
            } catch (Throwable ignored) {
            }
        }

        @Override
        public void onScanFailed(int errorCode) {
            ScaleLink.log("known scan failed " + errorCode);
            link.main.post(new Widen(link, -1));
        }
    }

    /** The known-only window is over (or the filtered scan failed): search wide. */
    static final class Widen implements Runnable {
        final ScaleLink link;
        final int token;

        Widen(ScaleLink link, int token) {
            this.link = link;
            this.token = token;
        }

        @Override
        public void run() {
            if (token < 0 || token == link.widenToken) {
                link.widen();
            }
        }
    }

    static final class Found implements Runnable {
        final ScaleLink link;
        final BluetoothDevice device;

        Found(ScaleLink link, BluetoothDevice device) {
            this.link = link;
            this.device = device;
        }

        @Override
        public void run() {
            link.found(device);
        }
    }

    static final class Gatt extends BluetoothGattCallback {
        final ScaleLink link;

        Gatt(ScaleLink link) {
            this.link = link;
        }

        @Override
        public void onConnectionStateChange(BluetoothGatt g, int status, int newState) {
            link.main.post(new Event(link, Event.CONNECTION, g, status, newState, null, null));
        }

        @Override
        public void onServicesDiscovered(BluetoothGatt g, int status) {
            link.main.post(new Event(link, Event.SERVICES, g, status, 0, null, null));
        }

        @Override
        public void onCharacteristicChanged(BluetoothGatt g, BluetoothGattCharacteristic ch) {
            byte[] v = ch.getValue();
            link.main.post(new Event(link, Event.CHANGED, g, 0, 0, ch.getUuid(), v != null ? v.clone() : null));
        }

        @Override
        public void onCharacteristicWrite(BluetoothGatt g, BluetoothGattCharacteristic ch, int status) {
            link.main.post(new Event(link, Event.OP_DONE, g, status, 0, null, null));
        }

        @Override
        public void onDescriptorWrite(BluetoothGatt g, BluetoothGattDescriptor d, int status) {
            link.main.post(new Event(link, Event.OP_DONE, g, status, 0, null, null));
        }

        @Override
        public void onMtuChanged(BluetoothGatt g, int mtu, int status) {
            log("mtu " + mtu + " status " + status);
            link.main.post(new Event(link, Event.OP_DONE, g, status, 0, null, null));
        }
    }

    static final class Event implements Runnable {
        static final int CONNECTION = 1, SERVICES = 2, CHANGED = 3, OP_DONE = 4;
        final ScaleLink link;
        final int kind;
        final BluetoothGatt g;
        final int a;
        final int b;
        final java.util.UUID uuid;
        final byte[] data;

        Event(ScaleLink link, int kind, BluetoothGatt g, int a, int b, java.util.UUID uuid, byte[] data) {
            this.link = link;
            this.kind = kind;
            this.g = g;
            this.a = a;
            this.b = b;
            this.uuid = uuid;
            this.data = data;
        }

        @Override
        public void run() {
            try {
                if (link.closed) {
                    return;
                }
                if (kind == CONNECTION) {
                    link.onConnection(g, a, b);
                } else if (g != link.gatt) {
                    return;
                } else if (kind == SERVICES) {
                    link.onServices(g);
                } else if (kind == CHANGED) {
                    link.onChanged(uuid, data);
                } else {
                    if (a != 0) {
                        link.log("op status " + a);
                    }
                    link.opDone();
                }
            } catch (Throwable t) {
                com.isaigu.gymapp.widget.XemsGuard.report("ScaleLink.event", t);
            }
        }
    }

    static final class OpTimeout implements Runnable {
        final ScaleLink link;
        final int token;

        OpTimeout(ScaleLink link, int token) {
            this.link = link;
            this.token = token;
        }

        @Override
        public void run() {
            if (link.busy && link.opToken == token) {
                log("op timeout");
                link.opDone();
            }
        }
    }

    /** A device that did not let us connect: skipped for a while — unless it is the saved scale. */
    void skip(String mac, String why) {
        if (mac == null || mac.equalsIgnoreCase(ScaleStore.mac(app)) || known(mac)) {
            return;
        }
        backoff.put(mac, Long.valueOf(System.currentTimeMillis() + BACKOFF_MS));
        log("skip " + mac + " for " + BACKOFF_MS / 1000 + " s: " + why);
    }

    void connectTimeout(int token, String mac) {
        if (token != connectToken || closed || gatt == null || linked) {
            return;
        }
        log("connect timeout " + mac);
        skip(mac, "connect timeout");
        closeGatt();
        main.postDelayed(new Retry(this), 300);
    }

    static final class ConnectTimeout implements Runnable {
        final ScaleLink link;
        final int token;
        final String mac;

        ConnectTimeout(ScaleLink link, int token, String mac) {
            this.link = link;
            this.token = token;
            this.mac = mac;
        }

        @Override
        public void run() {
            link.connectTimeout(token, mac);
        }
    }

    static final class Retry implements Runnable {
        final ScaleLink link;

        Retry(ScaleLink link) {
            this.link = link;
        }

        @Override
        public void run() {
            if (link.gatt == null) {
                link.startScan();
            }
        }
    }

    static final class LocCheck implements Runnable {
        final ScaleLink link;

        LocCheck(ScaleLink link) {
            this.link = link;
        }

        @Override
        public void run() {
            link.locCheck();
        }
    }

    static final class Unprompted implements Runnable {
        final ScaleLink link;

        Unprompted(ScaleLink link) {
            this.link = link;
        }

        @Override
        public void run() {
            // the hello may have gone out before we subscribed: start the handshake ourselves
            if (!link.heard && link.gatt != null && link.results == 0) {
                link.handshakeA();
            }
        }
    }

    static final class Beat implements Runnable {
        final ScaleLink link;
        final int token;

        Beat(ScaleLink link, int token) {
            this.link = link;
            this.token = token;
        }

        @Override
        public void run() {
            link.beat(token);
        }
    }
}
