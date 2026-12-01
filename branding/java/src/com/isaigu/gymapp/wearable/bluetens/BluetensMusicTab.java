package com.isaigu.gymapp.wearable.bluetens;

import android.content.Context;
import android.content.SharedPreferences;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.isaigu.gymapp.dialog.MusicPlaylistEntry;
import com.isaigu.gymapp.dialog.MusicPlaylistStorage;
import com.isaigu.gymapp.train.utils.MusicPlayerEngine;
import com.isaigu.gymapp.train.utils.SoundEnvelopeMapper;
import com.isaigu.gymapp.widget.XemsGuard;
import com.isaigu.gymapp.widget.XemsUi;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * The "Музика" tab of the Bluetens page (owner, 2026-12-01: "the music felt in the muscles — hearing it with the
 * body"). A song from the music player's playlist is read by the music engine ({@code MusicPlayerEngine}: loudness,
 * rhythm, tone per 20 ms), turned into a program by {@link BluetensMusic}, sent to the pads, and the song plays on
 * the tablet in step with them: the pads run the hits on their own clock, the audio starts after the lead-in.
 * "Звук спрямо тялото" moves the sound against the pads (a Bluetooth speaker is later than the tablet's own).
 */
final class BluetensMusicTab {
    static final String FILE = "XMUS";
    /** Tablet audio output is about this late after start() (speaker, mixer). */
    static final int AUDIO_LATENCY_MS = 120;
    static final int SYNC_STEP_MS = 20, SYNC_MAX_MS = 600;
    /** Strength comes back to this share of the last music session's (from 1, during the lead-in). */
    static final float RAMP_SHARE = 0.7f;

    final BluetensScreen.Page v;
    final Context app;
    final SharedPreferences prefs;
    final Handler main = new Handler(Looper.getMainLooper());
    List<MusicPlaylistEntry> songs = new ArrayList<MusicPlaylistEntry>();
    Uri uri;
    String name = "";
    int feel;
    int syncMs;
    /** Analysed song (loudness mapped 0..1, rhythm, tone) and what it became. */
    float[] loud, rhythm, tone;
    int n;
    BluetensMusic.Result result;
    boolean analysing;
    boolean failed;
    int token;
    MediaPlayer player;
    boolean playing;
    long padStartAt;
    int rampTarget;
    int strongest;
    BluetensMusicStrip strip;
    TextView status;
    XemsUi.Stepper sync;

    BluetensMusicTab(BluetensScreen.Page v) {
        this.v = v;
        app = v.a.getApplicationContext();
        prefs = v.prefs;
        feel = prefs.getInt("music_feel", BluetensMusic.FEEL_FULL);
        syncMs = prefs.getInt("music_sync", 0);
        String u = prefs.getString("music_uri", "");
        if (u.length() > 0) {
            uri = Uri.parse(u);
            name = prefs.getString("music_name", "");
        }
    }

    static String tr(String bg, String en) {
        return BluetensScreen.tr(bg, en);
    }

    int dp(float x) {
        return XemsUi.dp(v.a, x);
    }

    // ------------------------------------------------------------------ what the page asks

    BluetensLok lok() {
        if (result == null && uri != null && !analysing && !failed) {
            analyse();
        }
        return result != null ? result.lok : null;
    }

    String name() {
        return name.length() > 0 ? name : tr("Музика", "Music");
    }

    String hint(boolean running) {
        if (running) {
            return tr("Музиката е в мускулите. Силата е с − / + на всяко устройство.",
                    "The music is in the muscles. Strength: − / + on each pad.");
        }
        if (analysing) {
            return tr("Слушам песента…", "Listening to the song…");
        }
        if (uri == null) {
            return tr("Избери песен отляво.", "Pick a song on the left.");
        }
        return null;
    }

    /** Seconds the upload of this song takes (~700 B/s over the pad's serial link). */
    int uploadSeconds() {
        return result != null ? Math.max(1, result.text.length() / 700) : 0;
    }

    // ------------------------------------------------------------------ layout (inside the page's left card)

    void fill(LinearLayout col) {
        boolean running = v.running;
        songs = MusicPlaylistStorage.load(v.a);
        LinearLayout head = XemsUi.horizontal(v.a);
        head.setGravity(Gravity.CENTER_VERTICAL);
        head.addView(XemsUi.label(v.a, tr("Песни", "Songs")), new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        TextView add = XemsUi.chip(v.a, tr("＋ Песни", "＋ Songs"), false, XemsUi.ACCENT);
        add.setOnClickListener(new Add(this));
        add.setAlpha(running ? 0.4f : 1f);
        head.addView(add);
        col.addView(head, XemsUi.matchWrap(v.a, 8));

        if (songs.isEmpty()) {
            col.addView(XemsUi.text(v.a, tr("Добави песни от таблета с „＋ Песни“ — същият списък като в плейъра.",
                    "Add songs from the tablet with “＋ Songs” — the same list as the player's."),
                    13, XemsUi.MUTED, false), XemsUi.matchWrap(v.a, 6));
        }
        for (MusicPlaylistEntry e : songs) {
            boolean sel = e.uri.equals(uri);
            int tint = BluetensMusicStrip.C_BASS;
            LinearLayout r = XemsUi.horizontal(v.a);
            r.setGravity(Gravity.CENTER_VERTICAL);
            r.setPadding(dp(10), dp(7), dp(10), dp(7));
            float rad = dp(12);
            r.setBackground(XemsUi.ripple(sel ? XemsUi.rounded(XemsUi.alpha(tint, 0x26), rad, XemsUi.alpha(tint, 0xCC), dp(1.5f))
                    : XemsUi.rounded(0x00000000, rad, 0, 0), tint, rad));
            r.setClickable(true);
            r.setOnClickListener(new Pick(this, e));
            XemsUi.pressable(r);
            TextView dot = XemsUi.text(v.a, sel ? "✓" : "♪", 13, XemsUi.ON_ACCENT, true);
            dot.setGravity(Gravity.CENTER);
            dot.setBackground(XemsUi.rounded(sel ? tint : XemsUi.alpha(tint, 0x55), dp(12), 0, 0));
            r.addView(dot, new LinearLayout.LayoutParams(dp(24), dp(24)));
            TextView t = XemsUi.text(v.a, e.name, 15, sel ? XemsUi.TEXT : XemsUi.MUTED, sel);
            t.setSingleLine(true);
            t.setEllipsize(android.text.TextUtils.TruncateAt.END);
            LinearLayout.LayoutParams tp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            tp.leftMargin = dp(10);
            r.addView(t, tp);
            r.setAlpha(running && !sel ? 0.4f : 1f);
            col.addView(r, XemsUi.matchWrap(v.a, 3));
        }

        LinearLayout kind = XemsUi.segmented(v.a, new String[] {tr("Само ударите", "Beats only"),
                tr("Цялата музика", "The whole music")}, feel, new Feel(this));
        kind.setAlpha(running ? 0.4f : 1f);
        col.addView(kind, XemsUi.matchWrap(v.a, 12));

        strip = new BluetensMusicStrip(v.a);
        strip.set(result);
        col.addView(strip, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(62)));
        ((LinearLayout.LayoutParams) strip.getLayoutParams()).topMargin = dp(10);
        status = XemsUi.text(v.a, "", 12.5f, XemsUi.MUTED, false);
        col.addView(status, XemsUi.matchWrap(v.a, 6));

        col.addView(XemsUi.text(v.a, tr("Звук спрямо тялото", "Sound against the body"), 12.5f, XemsUi.MUTED, true),
                XemsUi.matchWrap(v.a, 12));
        sync = XemsUi.stepper(v.a, "", "", 18, new Sync(this));
        col.addView(sync.view, XemsUi.matchWrap(v.a, 4));
        renderInfo();
    }

    void renderInfo() {
        if (status == null) {
            return;
        }
        if (sync != null) {
            sync.set((syncMs > 0 ? "+" : "") + syncMs + tr(" мс", " ms"), syncMs == 0 ? tr("заедно", "together")
                    : syncMs > 0 ? tr("звукът по-късно", "sound later") : tr("звукът по-рано", "sound earlier"));
        }
        String s;
        if (analysing) {
            s = tr("Слушам песента и я превръщам в импулси…", "Listening and turning the song into impulses…");
        } else if (failed) {
            s = tr("Тази песен не се чете — избери друга.", "This song cannot be read — pick another.");
        } else if (result == null) {
            s = "";
        } else {
            s = String.format(Locale.ROOT, tr("● бас %d   ● удари %d   ● високи %d   · %d в минута · %d:%02d",
                    "● bass %d   ● hits %d   ● highs %d   · %d a minute · %d:%02d"), result.bass, result.mid,
                    result.high, result.perMinute, result.musicMs / 60000, result.musicMs / 1000 % 60);
            if (result.coarse > 0) {
                s += tr(" · опростена, за да се побере", " · simplified to fit the pad");
            }
        }
        status.setText(s);
    }

    // ------------------------------------------------------------------ choose / analyse

    void pick(MusicPlaylistEntry e) {
        if (v.running || e.uri.equals(uri)) {
            return;
        }
        uri = e.uri;
        name = e.name;
        prefs.edit().putString("music_uri", uri.toString()).putString("music_name", name).apply();
        drop();
        analyse();
        v.finished = false;
        v.fillPrograms();
        v.render();
    }

    void drop() {
        token++;
        result = null;
        loud = null;
        failed = false;
        analysing = false;
        releasePlayer();
    }

    void analyse() {
        if (uri == null) {
            return;
        }
        analysing = true;
        failed = false;
        Thread t = new Thread(new Analyse(this, uri, ++token), "xems-bluetens-music");
        t.setDaemon(true);
        t.start();
        renderInfo();
    }

    /** Background: the music engine's analysis + a prepared player. */
    static void work(BluetensMusicTab m, Uri u, int tok) {
        float[] lo = null, rh = null, tn = null;
        int count = 0;
        MediaPlayer mp = null;
        try {
            MusicPlayerEngine.Envelope env = MusicPlayerEngine.buildEnvelope(m.app, u);
            if (env != null && env.length > 1) {
                count = env.length;
                lo = new float[count];
                rh = new float[count];
                tn = new float[count];
                for (int i = 0; i < count; i++) {
                    lo[i] = SoundEnvelopeMapper.rmsToPercent(env.loudRms[i], env.peakRms, 20) / 100f;
                    rh[i] = env.rhythm[i];
                    tn[i] = env.tone != null ? env.tone[i] : 0.5f;
                }
                mp = new MediaPlayer();
                mp.setAudioStreamType(AudioManager.STREAM_MUSIC);
                mp.setDataSource(m.app, u);
                mp.prepare();
            }
        } catch (Throwable t) {
            XemsGuard.report("BluetensMusic.analyse", t);
            if (mp != null) {
                try {
                    mp.release();
                } catch (Throwable ignored) {
                }
            }
            mp = null;
            lo = null;
        }
        m.main.post(new Analysed(m, tok, lo, rh, tn, count, mp));
    }

    void analysed(int tok, float[] lo, float[] rh, float[] tn, int count, MediaPlayer mp) {
        if (tok != token || v.closed) {
            if (mp != null) {
                mp.release();
            }
            return;
        }
        analysing = false;
        if (lo == null || mp == null) {
            failed = true;
        } else {
            loud = lo;
            rhythm = rh;
            tone = tn;
            n = count;
            player = mp;
            rebuild();
        }
        renderInfo();
        v.render();
    }

    void rebuild() {
        if (loud == null) {
            return;
        }
        result = BluetensMusic.build(loud, rhythm, tone, n, feel);
        if (strip != null) {
            strip.set(result);
        }
    }

    void feel(int f) {
        if (v.running || f == feel) {
            return;
        }
        feel = f;
        prefs.edit().putInt("music_feel", f).apply();
        rebuild();
        v.fillPrograms();
        v.render();
    }

    void add() {
        if (v.running) {
            return;
        }
        BluetensMusicPick.pick(v.a, new Added(this));
    }

    void added(Uri last) {
        if (v.closed) {
            return;
        }
        songs = MusicPlaylistStorage.load(v.a);
        if (last != null && uri == null) {
            for (MusicPlaylistEntry e : songs) {
                if (e.uri.equals(last)) {
                    pick(e);
                    return;
                }
            }
        }
        v.fillPrograms();
        v.render();
    }

    // ------------------------------------------------------------------ run: the pads started → sound after the lead-in

    void started() {
        padStartAt = System.currentTimeMillis();
        strongest = 0;
        playing = false;
        int last = prefs.getInt("music_str", 0);
        rampTarget = last > 1 ? Math.max(1, Math.round(last * RAMP_SHARE)) : 0;
        main.postDelayed(new Ramp(this, token), 250);
        int delay = BluetensMusic.LEAD_MS - AUDIO_LATENCY_MS + syncMs;
        main.postDelayed(new StartAudio(this, token, delay), Math.max(0, delay));
        main.postDelayed(new Head(this, token), 200);
    }

    void startAudio(int delay) {
        if (player == null || !v.running) {
            return;
        }
        try {
            player.seekTo(Math.max(0, -delay));
            player.start();
            playing = true;
        } catch (Throwable t) {
            XemsGuard.report("BluetensMusic.start", t);
        }
    }

    void stopped() {
        rampTarget = 0;
        if (strongest > 1) {
            prefs.edit().putInt("music_str", strongest).apply();
        }
        token++;                                              // the waiting ramp / audio / head runs go away
        if (player != null) {
            try {
                if (playing) {
                    player.pause();
                }
                player.seekTo(0);
            } catch (Throwable ignored) {
            }
        }
        playing = false;
        if (strip != null) {
            strip.head(-1f);
        }
    }

    /** The trainer's own − / + takes over from the lead-in ramp. */
    void manual() {
        rampTarget = 0;
    }

    void ramp() {
        if (rampTarget <= 0 || !v.running) {
            return;
        }
        boolean more = false;
        for (BluetensScreen.Pad p : v.pads) {
            BluetensShell sh = p.link.shell;
            if (!sh.running || sh.strength >= rampTarget) {
                continue;
            }
            int s = Math.min(rampTarget, sh.strength + 2);
            sh.strength = s;
            sh.strength(s);
            p.value.setText(String.valueOf(s));
            more |= s < rampTarget;
        }
        if (more && System.currentTimeMillis() - padStartAt < BluetensMusic.LEAD_MS) {
            main.postDelayed(new Ramp(this, token), 150);
        } else {
            rampTarget = 0;
        }
    }

    void head() {
        if (!v.running || result == null) {
            return;
        }
        for (BluetensScreen.Pad p : v.pads) {
            if (p.link.shell.running) {
                strongest = Math.max(strongest, p.link.shell.strength);
            }
        }
        long t = System.currentTimeMillis() - padStartAt - BluetensMusic.LEAD_MS;
        if (strip != null) {
            strip.head(t < 0 ? 0f : t / (float) result.musicMs);
        }
        main.postDelayed(new Head(this, token), 200);
    }

    void syncChange(int dir) {
        int was = syncMs;
        syncMs = Math.max(-SYNC_MAX_MS, Math.min(SYNC_MAX_MS, syncMs + dir * SYNC_STEP_MS));
        if (syncMs == was) {
            return;
        }
        prefs.edit().putInt("music_sync", syncMs).apply();
        if (playing && player != null) {
            try {                                             // later sound = the song a step back
                player.seekTo(Math.max(0, player.getCurrentPosition() - (syncMs - was)));
            } catch (Throwable ignored) {
            }
        }
        renderInfo();
    }

    void releasePlayer() {
        if (player != null) {
            try {
                player.release();
            } catch (Throwable ignored) {
            }
        }
        player = null;
        playing = false;
    }

    void close() {
        stopped();
        token++;
        releasePlayer();
    }

    // ------------------------------------------------------------------ named callbacks (dx: no anonymous classes)

    static final class Add implements View.OnClickListener {
        final BluetensMusicTab m;

        Add(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onClick(View view) {
            m.add();
        }
    }

    static final class Added implements BluetensMusicPick.Done {
        final BluetensMusicTab m;

        Added(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onAdded(Uri last) {
            m.added(last);
        }
    }

    static final class Pick implements View.OnClickListener {
        final BluetensMusicTab m;
        final MusicPlaylistEntry e;

        Pick(BluetensMusicTab m, MusicPlaylistEntry e) {
            this.m = m;
            this.e = e;
        }

        @Override
        public void onClick(View view) {
            m.pick(e);
        }
    }

    static final class Feel implements XemsUi.OnIndex {
        final BluetensMusicTab m;

        Feel(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onIndex(int index) {
            m.feel(index);
        }
    }

    static final class Sync implements XemsUi.OnStep {
        final BluetensMusicTab m;

        Sync(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onStep(int direction) {
            m.syncChange(direction);
        }
    }

    static final class Analyse implements Runnable {
        final BluetensMusicTab m;
        final Uri u;
        final int tok;

        Analyse(BluetensMusicTab m, Uri u, int tok) {
            this.m = m;
            this.u = u;
            this.tok = tok;
        }

        @Override
        public void run() {
            work(m, u, tok);
        }
    }

    static final class Analysed implements Runnable {
        final BluetensMusicTab m;
        final int tok;
        final float[] lo, rh, tn;
        final int count;
        final MediaPlayer mp;

        Analysed(BluetensMusicTab m, int tok, float[] lo, float[] rh, float[] tn, int count, MediaPlayer mp) {
            this.m = m;
            this.tok = tok;
            this.lo = lo;
            this.rh = rh;
            this.tn = tn;
            this.count = count;
            this.mp = mp;
        }

        @Override
        public void run() {
            m.analysed(tok, lo, rh, tn, count, mp);
        }
    }

    static final class StartAudio implements Runnable {
        final BluetensMusicTab m;
        final int tok;
        final int delay;

        StartAudio(BluetensMusicTab m, int tok, int delay) {
            this.m = m;
            this.tok = tok;
            this.delay = delay;
        }

        @Override
        public void run() {
            if (tok == m.token) {
                m.startAudio(delay);
            }
        }
    }

    static final class Ramp implements Runnable {
        final BluetensMusicTab m;
        final int tok;

        Ramp(BluetensMusicTab m, int tok) {
            this.m = m;
            this.tok = tok;
        }

        @Override
        public void run() {
            if (tok == m.token) {
                m.ramp();
            }
        }
    }

    static final class Head implements Runnable {
        final BluetensMusicTab m;
        final int tok;

        Head(BluetensMusicTab m, int tok) {
            this.m = m;
            this.tok = tok;
        }

        @Override
        public void run() {
            if (tok == m.token) {
                m.head();
            }
        }
    }
}
