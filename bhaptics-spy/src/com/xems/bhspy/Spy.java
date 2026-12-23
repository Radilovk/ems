package com.xems.bhspy;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;

import java.io.File;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * The recording session of this process: the log file, its code, the Responder, and the automatic upload — after
 * 45 s without a call, when the game lets go of the service, and (for a recording the process left behind) the next
 * time the app starts. The owner does nothing but play.
 */
final class Spy {
    static final long IDLE_UPLOAD_MS = 45_000;

    private static Spy inst;
    private final Context ctx;
    private final SharedPreferences prefs;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Responder responder = new Responder();
    private final AtomicBoolean busy = new AtomicBoolean(false);
    private CallLog log;
    private TabletLink tablet;
    private String code;
    private volatile boolean dirty;
    private volatile String status = "ждам играта";
    private final Runnable idle = new IdleUpload();
    private final Runnable linkLog = new LinkLog();
    private String lastDiag = "";
    private long lastDiagMs;

    private Spy(Context c) {
        ctx = c.getApplicationContext();
        prefs = ctx.getSharedPreferences("spy", Context.MODE_PRIVATE);
        agentRef = new Agent(ctx);
        leftover();
        newSession();
        try {
            tablet = new TabletLink(java.net.InetAddress.getByName("255.255.255.255"), TabletLink.PORT);
            tablet.setManualIp(prefs.getString("tablet_ip", ""));
            tablet.setCommands(new FromTablet());
            tablet.start();
            main.postDelayed(linkLog, 5000);
            main.postDelayed(nowTick, 2000);
        } catch (IOException e) {
            tablet = null;
        }
    }

    static synchronized Spy get(Context c) {
        if (inst == null) inst = new Spy(c);
        return inst;
    }

    private File dir() {
        File d = new File(ctx.getFilesDir(), "rec");
        d.mkdirs();
        return d;
    }

    /** A recording the last process did not manage to upload: upload it now, under its own code. */
    private void leftover() {
        String oldCode = prefs.getString("code", null);
        if (oldCode == null || prefs.getBoolean("uploaded", true)) return;
        File f = new File(dir(), oldCode + ".jsonl");
        if (f.exists() && f.length() > 0) upload(oldCode, f, "(остатък от миналия път) ");
    }

    private void newSession() {
        code = Uploader.newCode();
        File f = new File(dir(), code + ".jsonl");
        try {
            log = new CallLog(f);
        } catch (IOException e) {
            status = "няма къде да пиша: " + e.getMessage();
            return;
        }
        log.header("{\"kind\":\"bhaptics-spy\",\"ver\":1,\"code\":\"" + code + "\",\"device\":\"" + Build.MODEL
            + "\",\"sdk\":" + Build.VERSION.SDK_INT + ",\"wall\":" + System.currentTimeMillis() + "}");
        prefs.edit().putString("code", code).putBoolean("uploaded", false).apply();
        status = "ждам играта";
    }

    synchronized Object onCall(String who, int index, Object[] args) {
        Object ret = responder.answer(index, args);
        if (log != null) {
            log.record(SystemClock.elapsedRealtimeNanos(), who, index, args, Responder.show(ret));
        }
        forward(index, args);
        dirty = true;
        status = "записвам · " + (log == null ? 0 : log.calls) + " обаждания";
        main.removeCallbacks(idle);
        main.postDelayed(idle, IDLE_UPLOAD_MS);
        return ret;
    }

    /** A call that carries a hit on a body region goes to the tablet too. */
    private void forward(int index, Object[] args) {
        TabletLink t = tablet;
        if (t == null) return;
        Object[] z = Regions.fromCall(Sig.name(index), args);
        if (z != null) {
            t.hit(((Integer) z[0]).intValue(), ((Integer) z[1]).intValue(), (int[]) z[2]);
        }
    }

    /** The link's own account of itself (looking for the tablet that never ends): into the log and the screen. */
    String tabletDiag() {
        TabletLink t = tablet;
        return t == null ? "no link" : t.diag();
    }

    void setTabletIp(String ip) {
        prefs.edit().putString("tablet_ip", ip == null ? "" : ip.trim()).apply();
        if (tablet != null) tablet.setManualIp(ip);
    }

    String tabletIp() {
        return prefs.getString("tablet_ip", "");
    }

    String tabletStatus() {
        TabletLink t = tablet;
        if (t == null) return "няма мрежа";
        return (t.linked() ? "свързан" : "търся таблета…") + " · изпратени удари: " + t.sent();
    }

    // ---------------------------------------------------------------- the sound (SoundService)

    private SoundTap sound;
    private android.media.projection.MediaProjection projection;

    synchronized void startSound(android.media.projection.MediaProjection p) {
        stopSound();
        TabletLink t = tablet;
        if (t == null) return;
        projection = p;
        sound = new SoundTap(t, p);
        sound.start();
    }

    synchronized void stopSound() {
        SoundTap s = sound;
        sound = null;
        if (s != null) s.stop();
        android.media.projection.MediaProjection p = projection;
        projection = null;
        if (p != null) {
            try {
                p.stop();
            } catch (Throwable ignored) {
            }
        }
    }

    boolean soundOn() {
        return sound != null;
    }

    String soundStatus() {
        SoundTap s = sound;
        if (s == null) return "спрян";
        TabletLink t = tablet;
        String src = s.source == SoundTap.SRC_PLAYBACK ? "звукът на играта" : s.source == SoundTap.SRC_MIC
            ? "микрофонът (играта не даде звука си)" : "пускам…";
        double db = s.level > 0 ? 10 * Math.log10(s.level) : -99;
        return src + " · " + Math.round(db) + " dB · към таблета: " + (t == null ? 0 : t.audioSent)
            + (s.error.isEmpty() ? "" : " · " + s.error);
    }

    String code() {
        return code;
    }

    String status() {
        return status;
    }

    int calls() {
        return log == null ? 0 : log.calls;
    }

    String callers() {
        return log == null ? "" : log.callers.toString();
    }

    /** Upload the current recording (if it has anything new). */
    synchronized void uploadNow() {
        if (log == null || !dirty) return;
        log.flush();
        dirty = false;
        upload(code, log.file(), "");
    }

    /** "Нов запис": forget the current one (after it was sent) and start another under a new code. */
    synchronized void restart() {
        uploadNow();
        if (log != null) log.close();
        newSession();
    }

    private void upload(String c, File f, String note) {
        if (!busy.compareAndSet(false, true)) {
            dirty = true;
            return;
        }
        status = note + "качвам…";
        new Thread(new Job(c, f, note), "spy-upload").start();
    }

    private final class Job implements Runnable {
        private final String c;
        private final File f;
        private final String note;

        Job(String c, File f, String note) {
            this.c = c;
            this.f = f;
            this.note = note;
        }

        @Override
        public void run() {
            String r;
            try {
                String summary = (c.equals(code) && log != null) ? log.summary() : "{\"summary\":{\"note\":\"old\"}}";
                r = Uploader.upload(Uploader.BASE, c, Uploader.pack(summary, f));
            } catch (IOException e) {
                r = "грешка: " + e.getMessage();
            }
            if (r.equals("OK")) {
                if (c.equals(code)) prefs.edit().putBoolean("uploaded", true).apply();
                status = note + "изпратено " + new SimpleDateFormat("HH:mm:ss", Locale.US).format(new Date())
                    + " · код " + c;
            } else {
                if (c.equals(code)) dirty = true;
                status = note + "не стана: " + r + " (ще опитам пак)";
            }
            busy.set(false);
        }
    }

    /** Every 5 s: if the link's account changed (or 30 s passed), one line into the recording. */
    private final class LinkLog implements Runnable {
        @Override
        public void run() {
            String d = tabletDiag();
            long now = SystemClock.elapsedRealtime();
            CallLog l = log;
            if (l != null && (!d.equals(lastDiag) || now - lastDiagMs > 30000)) {
                StringBuilder b = new StringBuilder("{\"link\":");
                CallLog.str(b, d + (tablet != null && tablet.linked() ? " · LINKED" : " · not linked"));
                l.header(b.append('}').toString());
                lastDiag = d;
                lastDiagMs = now;
                dirty = true;
            }
            main.postDelayed(this, 5000);
        }
    }

    // ---------------------------------------------------------------- the trainer's hands (1.5, Agent)

    private final Runnable nowTick = new NowTick();
    private boolean wasLinked;

    Agent agent() {
        return agentRef;
    }

    private Agent agentRef;

    /** Every 2 s while linked: what is in front and what the listener may do; the games once on each new link. */
    private final class NowTick implements Runnable {
        @Override
        public void run() {
            TabletLink t = tablet;
            Agent a = agentRef;
            if (t != null && a != null) {
                boolean l = t.linked();
                if (l) {
                    t.now(a.flags(), a.foreground());
                    if (!wasLinked) new Thread(new SendGames(), "spy-games").start();
                }
                wasLinked = l;
            }
            main.postDelayed(this, 2000);
        }
    }

    private final class SendGames implements Runnable {
        @Override
        public void run() {
            TabletLink t = tablet;
            Agent a = agentRef;
            if (t != null && a != null) t.apps(a.games());
        }
    }

    private final class FromTablet implements TabletLink.Commands {
        @Override
        public void onNote(int id, int kind, String text) {
            Agent a = agentRef;
            if (a != null) a.note(id, text);
        }

        @Override
        public void onAppCmd(int op, int id, String arg) {
            Agent a = agentRef;
            if (a == null || id == lastCmd) return;            // the tablet repeats a command: do it once
            lastCmd = id;
            if (op == TabletLink.APP_LAUNCH) a.launch(arg);
            else if (op == TabletLink.APP_HOME) a.home();
            else if (op == TabletLink.APP_LIST) new SendGames().run();
        }
    }

    private volatile int lastCmd = -1;

    private final class IdleUpload implements Runnable {
        @Override
        public void run() {
            uploadNow();
        }
    }
}
