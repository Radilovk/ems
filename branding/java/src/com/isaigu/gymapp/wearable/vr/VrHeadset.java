package com.isaigu.gymapp.wearable.vr;

import java.net.InetSocketAddress;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/**
 * The trainer's hands on the headset (docs/xems-vr-cheer.md) through the bHaptics listener 1.5: the games installed
 * there, start one / back to the start screen, which app is in front, and the encouraging notes (VrCheer) shown as
 * system notifications over any game. Works beside any game, patched or from the Meta Store.
 */
public final class VrHeadset implements VrHeadsetSink {
    public static final VrHeadset INSTANCE = new VrHeadset();
    static final Charset UTF8 = Charset.forName("UTF-8");
    /** A command / note is sent this many times (UDP), the listener does it once (same id). */
    static final int REPEAT = 3;
    static final long REPEAT_GAP_MS = 250L;
    static final long NOW_STALE_MS = 6000L;

    /** One game on the headset. */
    public static final class Game {
        public final String pkg;
        public final String label;
        public final boolean vr;

        Game(String pkg, String label, boolean vr) {
            this.pkg = pkg;
            this.label = label;
            this.vr = vr;
        }
    }

    private volatile List<Game> games = Collections.emptyList();
    private String[] parts = new String[0];
    private volatile int flags;
    private volatile String nowPkg = "";
    private volatile String nowLabel = "";
    private volatile long nowAtMs;
    /** The game the trainer started from the tablet (and when), until another one or the start screen. */
    private volatile String startedPkg = "";
    private volatile long startedAtMs;
    private int nextId = (int) (System.currentTimeMillis() & 0x7FFFFFF);

    private VrHeadset() {}

    // ------------------------------------------------------------------ from the listener (receiver thread)

    @Override
    public synchronized void onHeadsetApps(int part, int count, String body) {
        if (count <= 0 || part >= count) return;
        if (parts.length != count) parts = new String[count];
        parts[part] = body;
        for (String p : parts) {
            if (p == null) return;
        }
        StringBuilder all = new StringBuilder();
        for (String p : parts) all.append(p);
        parts = new String[0];
        games = parseGames(all.toString());
    }

    /** "pkg\tlabel\tvr\n"… → games, in the listener's order. Pure. */
    static List<Game> parseGames(String body) {
        List<Game> out = new ArrayList<Game>();
        for (String line : body.split("\n")) {
            String[] f = line.split("\t");
            if (f.length < 2 || f[0].isEmpty()) continue;
            out.add(new Game(f[0], f[1].isEmpty() ? f[0] : f[1], f.length > 2 && "1".equals(f[2])));
        }
        return Collections.unmodifiableList(out);
    }

    @Override
    public void onHeadsetNow(int f, String now) {
        flags = f;
        int t = now.indexOf('\t');
        nowPkg = t < 0 ? now : now.substring(0, t);
        nowLabel = t < 0 ? now : now.substring(t + 1);
        nowAtMs = System.currentTimeMillis();
    }

    // ------------------------------------------------------------------ state (any thread)

    /** The listener answers now (it sends what is in front every 2 s). */
    public boolean linked() {
        return System.currentTimeMillis() - nowAtMs < NOW_STALE_MS && target() != null;
    }

    public List<Game> games() {
        return games;
    }

    public boolean canLaunch() {
        return (flags & VrWire.HS_LAUNCH) != 0;
    }

    public boolean seesFront() {
        return (flags & VrWire.HS_USAGE) != 0;
    }

    /** Package of the game in front: what the headset reports, else the one the trainer started; "" = none. */
    public String playing() {
        if (!linked()) return "";
        if (seesFront()) return nowPkg;
        return startedPkg;
    }

    /** Its name for the screen. */
    public String playingLabel() {
        String p = playing();
        if (p.isEmpty()) return "";
        if (p.equals(nowPkg) && !nowLabel.isEmpty()) return nowLabel;
        for (Game g : games) {
            if (g.pkg.equals(p)) return g.label;
        }
        return p;
    }

    long startedAtMs() {
        return startedAtMs;
    }

    // ------------------------------------------------------------------ to the listener

    private static InetSocketAddress target() {
        VrTelemetryReceiver r = VrBridge.receiver();
        return r == null ? null : r.listener();
    }

    public void launch(String pkg) {
        startedPkg = pkg == null ? "" : pkg;
        startedAtMs = System.currentTimeMillis();
        send(appCmd(VrWire.APP_LAUNCH, id(), pkg));
    }

    public void home() {
        startedPkg = "";
        send(appCmd(VrWire.APP_HOME, id(), ""));
    }

    public void refresh() {
        send(appCmd(VrWire.APP_LIST, id(), ""));
    }

    /** An encouraging note → a notification in the headset. */
    public void note(String text) {
        send(notePacket(id(), 0, text));
    }

    private synchronized int id() {
        return ++nextId;
    }

    private static void send(byte[] d) {
        new Thread(new Sender(d), "xems-vr-headset").start();     // never on the main thread
    }

    static final class Sender implements Runnable {
        private final byte[] d;

        Sender(byte[] d) {
            this.d = d;
        }

        @Override
        public void run() {
            for (int i = 0; i < REPEAT; i++) {
                InetSocketAddress to = target();
                VrTelemetryReceiver r = VrBridge.receiver();
                if (to == null || r == null) return;
                r.sendRaw(d, to.getAddress(), to.getPort());
                try {
                    Thread.sleep(REPEAT_GAP_MS);
                } catch (InterruptedException e) {
                    return;
                }
            }
        }
    }

    /** UTF-8 of {@code s}, at most {@code max} bytes, never a split character. Pure. */
    static byte[] utf8(String s, int max) {
        byte[] b = (s == null ? "" : s).getBytes(UTF8);
        if (b.length <= max) return b;
        int n = max;
        while (n > 0 && (b[n] & 0xC0) == 0x80) n--;
        byte[] o = new byte[n];
        System.arraycopy(b, 0, o, 0, n);
        return o;
    }

    private static ByteBuffer header(int len, int type) {
        ByteBuffer b = ByteBuffer.allocate(len).order(ByteOrder.LITTLE_ENDIAN);
        b.putInt(0, VrWire.MAGIC);
        b.put(4, (byte) VrWire.VERSION);
        b.put(5, (byte) type);
        b.putLong(16, System.nanoTime());
        return b;
    }

    /** <pre>24 id u32 · 28 kind u8 · 29 len u8 · 32 text</pre> Pure. */
    static byte[] notePacket(int id, int kind, String text) {
        ByteBuffer b = header(VrWire.LEN_NOTE, VrWire.T_NOTE);
        byte[] t = utf8(text, VrWire.TEXT_MAX);
        b.putInt(24, id);
        b.put(28, (byte) kind);
        b.put(29, (byte) t.length);
        for (int i = 0; i < t.length; i++) b.put(32 + i, t[i]);
        return b.array();
    }

    /** <pre>24 op u8 · 25 len u8 · 28 id u32 · 32 package</pre> Pure. */
    static byte[] appCmd(int op, int id, String pkg) {
        ByteBuffer b = header(VrWire.LEN_APPCMD, VrWire.T_APPCMD);
        byte[] t = utf8(pkg, VrWire.TEXT_MAX);
        b.put(24, (byte) op);
        b.put(25, (byte) t.length);
        b.putInt(28, id);
        for (int i = 0; i < t.length; i++) b.put(32 + i, t[i]);
        return b.array();
    }
}
