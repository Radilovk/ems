package com.isaigu.gymapp.wearable.vr;

import android.app.Activity;
import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;

import com.isaigu.gymapp.ai.AiEngine;
import com.isaigu.gymapp.ai.AiSession;
import com.isaigu.gymapp.train.utils.MasterStrengthControl;
import com.isaigu.gymapp.wearable.WearableBleDiagLog;
import com.isaigu.gymapp.widget.XemsGuard;
import com.isaigu.gymapp.widget.XemsPanel;

import java.lang.ref.WeakReference;
import java.net.InetAddress;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.Charset;

/**
 * The trainer's line to the client in VR (owner, 2026-12: "the trainer sees all the time what the client does and
 * guides them from the tablet — orientation, settings, practical use"). XEMS Studio sends a VIEW 15× a second
 * (vr-workout/scripts/game/coach.gd); this keeps the newest one for {@link VrTwinView} and sends the trainer's
 * commands back (T_CMD), each repeated until a VIEW carries its id (UDP may drop one; the game does each once).
 * <p>
 * Also the EMS side of the pult, the same paths the band remote uses: ▶ / ❚❚ of the training (the AI session when
 * it runs, else the main panel's start / pause) and the trainer's strength ceiling while the game drives.
 * The owner's absolute limits stay on every send (SafeGuard.enforce) — nothing here goes around them.
 * No lambdas / anonymous classes (dx).
 */
public final class VrCoach implements VrViewSink, VrPoseSink {
    static final long STALE_MS = 2000L;
    private static final long RESEND_MS = 150L;
    private static final int RESEND_MAX = 6;
    private static final Charset UTF8 = Charset.forName("UTF-8");
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static volatile VrView last;
    private static volatile InetAddress gameAddr;
    private static volatile int gamePort;
    private static volatile VrTelemetryReceiver receiver;
    private static WeakReference<Activity> activity = new WeakReference<Activity>(null);
    /** The pult opened by itself for this game link; again only after the game was gone a minute. */
    private static volatile boolean openedThisLink;
    private static final long NEW_LINK_MS = 60000L;
    private static Handler tx;
    /** Any patched game (boxing): the layer's pose → a VIEW around the tablet's own middle; where to send a cue. */
    private static final VrPoseTwin TWIN = new VrPoseTwin();
    private static volatile InetAddress layerAddr;
    private static volatile int layerPort;
    private static int nextId = 1 + (int) (System.nanoTime() & 0x3FFFFFFF);

    // The one command still waiting for its ack (the receiver thread resends it).
    private static byte[] pending;
    private static long pendingId;
    private static long pendingAt;
    private static int pendingTries;

    /** VrBridge.attach: the receiver to send through, and the screen the pult opens over. */
    static synchronized void bind(VrTelemetryReceiver r, Context c) {
        receiver = r;
        if (c instanceof Activity) {
            activity = new WeakReference<Activity>((Activity) c);
        }
    }

    static synchronized void unbind() {
        receiver = null;
        last = null;
    }

    // ================================================================ state

    /** The newest VIEW, or null when the game has not sent one for {@link #STALE_MS}. */
    public static VrView view() {
        VrView v = last;
        return v != null && nowMs() - v.atMs < STALE_MS ? v : null;
    }

    public static boolean linked() {
        return view() != null;
    }

    static long nowMs() {
        return System.nanoTime() / 1000000L;
    }

    // ================================================================ VIEWs (receiver thread)

    @Override
    public void onVrView(VrView v, InetAddress from, int port) {
        VrMotion.onView(v);                             // the client's movement → the session's energy
        boolean wasLinked = linked();
        VrView prev = last;
        if (prev == null || v.atMs - prev.atMs > NEW_LINK_MS) {
            openedThisLink = false;
        }
        last = v;
        gameAddr = from;
        gamePort = port;
        byte[] again = null;
        synchronized (VrCoach.class) {
            if (pending != null) {
                if (v.ack == pendingId) {
                    pending = null;
                } else if (v.atMs - pendingAt >= RESEND_MS) {
                    if (++pendingTries > RESEND_MAX) {
                        WearableBleDiagLog.log("vr", "coach cmd " + pendingId + " not acked");
                        pending = null;
                    } else {
                        pendingAt = v.atMs;
                        again = pending;
                    }
                }
            }
        }
        if (again != null) {
            VrTelemetryReceiver r = receiver;
            if (r != null) r.sendRaw(again, from, port);
        }
        if (!wasLinked) {
            MAIN.post(new OnLink());
        }
    }

    // ================================================================ poses (receiver thread) — any patched game

    @Override
    public void onVrPose(VrPose p, InetAddress from, int port) {
        layerAddr = from;
        layerPort = port;
        VrView g = last;
        if (g != null && !g.layer && p.atMs - g.atMs < STALE_MS) {
            return;                                     // our own game sends a richer VIEW — that one wins
        }
        VrView v = TWIN.toView(p);
        if (v == null) {
            return;
        }
        boolean wasLinked = linked();
        VrView prev = last;
        if (prev == null || v.atMs - prev.atMs > NEW_LINK_MS) {
            openedThisLink = false;
        }
        last = v;
        VrBox.onPose(v);
        VrMotion.onView(v);
        if (!wasLinked) {
            MAIN.post(new OnLink());
        }
    }

    /** The picture follows a game without commands (boxing): only the layer's pose. */
    public static boolean layerOnly() {
        VrView v = view();
        return v != null && v.layer;
    }

    /** ⌖ for a layer game: the tablet's middle + ahead = where the client stands and looks now. */
    public static boolean centreTwin() {
        if (!layerOnly()) {
            return false;
        }
        TWIN.recentre();
        return true;
    }

    /**
     * The trainer's cue in the client's hand: the controller vibrates (hand 1 left, 2 right, 3 both), {@code count}
     * short pulses. Goes to the layer; it uses the game's own vibration (works once the game has vibrated that hand).
     */
    public static boolean buzz(int hand, int count) {
        InetAddress to = layerAddr;
        VrTelemetryReceiver r = receiver;
        if (to == null || r == null || !VrDrive.isLinked()) {
            return false;
        }
        txHandler().post(new Send(VrPose.buzzPacket(hand, count, 160, 140, 1f), to, layerPort));
        WearableBleDiagLog.log("vr", "coach buzz hand " + hand + " ×" + count);
        return true;
    }

    // ================================================================ commands

    /** One command to the game (main thread). False = no game sends a view now. */
    public static boolean send(int op, int arg, int value, String text) {
        VrView v = view();
        InetAddress to = gameAddr;
        if (v == null || v.layer || to == null || receiver == null) {
            return false;
        }
        byte[] t = text == null ? new byte[0] : text.getBytes(UTF8);
        int n = Math.min(t.length, 63);
        while (n > 0 && n < t.length && (t[n] & 0xC0) == 0x80) n--;      // never cut a letter in half
        byte[] p = new byte[VrWire.LEN_CMD];
        ByteBuffer b = ByteBuffer.wrap(p).order(ByteOrder.LITTLE_ENDIAN);
        long id;
        synchronized (VrCoach.class) {
            id = nextId++ & 0xFFFFFFFFL;
            if (id == 0) id = nextId++ & 0xFFFFFFFFL;
        }
        b.putInt(0, VrWire.MAGIC);
        p[4] = (byte) VrWire.VERSION;
        p[5] = (byte) VrWire.T_CMD;
        b.putInt(8, 0);
        b.putInt(12, (int) id);
        b.putLong(16, System.nanoTime());
        p[24] = (byte) op;
        p[25] = (byte) arg;
        b.putInt(28, (int) id);
        b.putInt(32, value);
        p[36] = (byte) n;
        System.arraycopy(t, 0, p, 37, n);
        synchronized (VrCoach.class) {
            pending = p;
            pendingId = id;
            pendingAt = nowMs();
            pendingTries = 0;
        }
        txHandler().post(new Send(p, to, gamePort));
        WearableBleDiagLog.log("vr", "coach cmd " + op + " " + arg + " " + value + (n > 0 ? " «" + text + "»" : ""));
        return true;
    }

    public static boolean say(String text) {
        return send(VrWire.CMD_SAY, 0, 0, text);
    }

    /** "Come here": a spot on the floor in the game's frame, centimetres. */
    public static boolean mark(int xCm, int zCm) {
        int v = (xCm & 0xFFFF) | ((zCm & 0xFFFF) << 16);
        return send(VrWire.CMD_MARK, 0, v, null);
    }

    private static synchronized Handler txHandler() {
        if (tx == null) {
            HandlerThread t = new HandlerThread("xems-vr-coach-tx");
            t.start();
            tx = new Handler(t.getLooper());
        }
        return tx;
    }

    // ================================================================ EMS (the suit) — main thread

    /** The training runs (the AI session, or the main panel). */
    public static boolean emsRunning() {
        AiEngine e = AiSession.getEngine();
        if (AiSession.getStage() == AiSession.Stage.RUNNING && e != null) {
            return e.getState() == AiEngine.State.RUN || e.getState() == AiEngine.State.STIM_PAUSE;
        }
        return XemsPanel.isRunning();
    }

    /** ▶ / ❚❚ of the training, as the band's play / pause. */
    public static void emsPlayPause() {
        try {
            AiEngine e = AiSession.getEngine();
            if (AiSession.getStage() == AiSession.Stage.RUNNING && e != null) {
                if (e.getState() == AiEngine.State.REST && e.isRestReady()) {
                    AiSession.continueBlock();
                } else {
                    AiSession.togglePause();
                }
            } else {
                XemsPanel.press(XemsPanel.PRESS_START);
            }
            WearableBleDiagLog.log("vr", "coach ems play/pause");
        } catch (Throwable t) {
            XemsGuard.report("VrCoach.ems", t);
        }
    }

    /** The trainer's strength ceiling while the game drives (as MA +/−); the absolute limits stay. */
    public static void strength(int step) {
        VrControl.apply(VrWire.CTRL_STRENGTH, 0, step);
    }

    public static int ceiling() {
        return VrDrive.isDriving() ? MasterStrengthControl.getCeiling() : -1;
    }

    // ================================================================ the pult opens by itself

    /** First VIEW of a link: the pult opens over the training screen if nothing else is open on it. */
    static void onLink() {
        if (openedThisLink || VrCoachOverlay.isShown() || VrCoachScreen.isShown()) {
            return;
        }
        Activity a = activity.get();
        if (a == null || a.isFinishing() || !a.hasWindowFocus()) {
            return;
        }
        openedThisLink = true;
        VrCoachScreen.open(a);
    }

    static final class OnLink implements Runnable {
        @Override
        public void run() {
            try {
                onLink();
            } catch (Throwable t) {
                XemsGuard.report("VrCoach.link", t);
            }
        }
    }

    static final class Send implements Runnable {
        private final byte[] data;
        private final InetAddress to;
        private final int port;

        Send(byte[] data, InetAddress to, int port) {
            this.data = data;
            this.to = to;
            this.port = port;
        }

        @Override
        public void run() {
            VrTelemetryReceiver r = receiver;
            if (r != null) r.sendRaw(data, to, port);
        }
    }
}
