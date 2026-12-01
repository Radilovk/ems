package com.isaigu.gymapp.wearable.bluetens;

import android.content.Context;
import android.content.SharedPreferences;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.isaigu.gymapp.dialog.MusicPlaylistEntry;
import com.isaigu.gymapp.dialog.MusicPlaylistStorage;
import com.isaigu.gymapp.train.utils.MusicPlayerEngine;
import com.isaigu.gymapp.widget.XemsGuard;
import com.isaigu.gymapp.widget.XemsUi;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * The "Музика" tab of the Bluetens page (owner, 2026-12-01: "the music felt in the muscles — hearing it with the
 * body"; "a playlist, each song straight after the other, no pause; several pads, one per person"). docs/xems-bluetens.md.
 * <ul>
 * <li><b>Playlist:</b> tap songs of the player's library in the order to play (numbers 1, 2, 3 …; tap again to take
 * one out). Each song is read by the music engine ({@code MusicPlayerEngine}) and turned into its own program by
 * {@link BluetensMusic} (file {@code XM00} … — the first with the lead-in, the rest with {@link #PRE_MS} before and a
 * tail after, so a pad never stops between songs).</li>
 * <li><b>Ready before ▶:</b> as soon as the songs are read and the pads linked, every program goes to every pad
 * (only what a pad does not have — md5); ▶ waits for that.</li>
 * <li><b>Gapless:</b> the audio is the clock. Songs follow each other without a gap ({@code setNextMediaPlayer});
 * the next song's program is started on every pad ({@code >ssta} + the strength back) so that it lands where the
 * audio lands, every song — so pad and sound never drift apart for longer than one song.</li>
 * </ul>
 */
final class BluetensMusicTab {
    static final int MAX_SONGS = 10;
    /** Tablet audio output is about this late after start() (speaker, mixer). */
    static final int AUDIO_LATENCY_MS = 120;
    /** From {@code >ssta} sent to the pad's program running. */
    static final int BLE_MS = 40;
    /** Silence before a later song in its file: the strength comes back before the music does. */
    static final int PRE_MS = 300;
    /** After a song: the pad keeps going until the next one replaces it (and ends the session on the last one). */
    static final int TAIL_MS = 3000;
    static final int SYNC_STEP_MS = 20, SYNC_MAX_MS = 600;
    /** Strength comes back to this share of the last music session's on that pad (from 1, during the lead-in). */
    static final float RAMP_SHARE = 0.7f;
    static final int UPLOAD_BPS = 700;

    /** One song read by the music engine. */
    static final class Track {
        Uri uri;
        String name = "";
        float[] db, rhythm, tone;
        int n;
        boolean failed;
    }

    final BluetensScreen.Page v;
    final Context app;
    final SharedPreferences prefs;
    final Handler main = new Handler(Looper.getMainLooper());
    List<MusicPlaylistEntry> library = new ArrayList<MusicPlaylistEntry>();
    final List<Uri> list = new ArrayList<Uri>();
    final Map<String, Track> tracks = new HashMap<String, Track>();
    /** The programs of the playlist, in order (null until every song is read). */
    List<BluetensMusic.Result> programs;
    final List<byte[]> bytes = new ArrayList<byte[]>();
    String signature = "";
    /** Pad mac → the playlist signature it has. */
    final Map<String, String> padHas = new HashMap<String, String>();
    int feel;
    int syncMs;
    Uri reading;
    int token;
    // ---- playing
    MediaPlayer player, nextPlayer;
    int song;
    int padSong;
    boolean playing;
    long padStartAt;
    final Map<String, Integer> strongest = new HashMap<String, Integer>();
    // ---- views
    BluetensMusicStrip strip;
    TextView status;
    TextView prep;
    XemsUi.Stepper sync;

    BluetensMusicTab(BluetensScreen.Page v) {
        this.v = v;
        app = v.a.getApplicationContext();
        prefs = v.prefs;
        feel = prefs.getInt("music_feel", BluetensMusic.FEEL_FULL);
        syncMs = prefs.getInt("music_sync", 0);
        for (String s : prefs.getString("music_list", "").split("\n")) {
            if (s.length() > 0 && list.size() < MAX_SONGS) {
                list.add(Uri.parse(s));
            }
        }
    }

    static String tr(String bg, String en) {
        return BluetensScreen.tr(bg, en);
    }

    int dp(float x) {
        return XemsUi.dp(v.a, x);
    }

    static String file(int i) {
        return String.format(Locale.ROOT, "XM%02d", i);
    }

    // ------------------------------------------------------------------ what the page asks

    /** The first song's program (what ▶ needs to exist), null until the playlist is read. */
    BluetensLok lok() {
        readNext();
        return programs != null && !programs.isEmpty() ? programs.get(0).lok : null;
    }

    /** Every pad that is linked has every song. */
    boolean ready() {
        if (programs == null || programs.isEmpty()) {
            return false;
        }
        int linked = 0;
        for (BluetensScreen.Pad p : v.pads) {
            if (p.link.state != BluetensLink.READY) {
                continue;
            }
            linked++;
            if (!signature.equals(padHas.get(p.link.mac)) || p.link.shell.filesDone < bytes.size()) {
                return false;
            }
        }
        return linked > 0;
    }

    String name() {
        if (list.isEmpty()) {
            return tr("Музика", "Music");
        }
        int i = v.running ? Math.min(song, list.size() - 1) : 0;
        Track t = tracks.get(list.get(i).toString());
        String n = t != null && t.name.length() > 0 ? t.name : tr("Музика", "Music");
        return list.size() > 1 ? (i + 1) + "/" + list.size() + " · " + n : n;
    }

    /** Whole playlist on the pads, ms. */
    long totalMs() {
        long s = 0;
        if (programs != null) {
            for (BluetensMusic.Result r : programs) {
                s += r.songStartMs + r.musicMs;
            }
            s += TAIL_MS;
        }
        return s;
    }

    String hint(boolean running) {
        if (running) {
            return v.pads.size() > 1
                    ? tr("„Всички“ вдига всеки до неговия таван. Свалиш ли някого с −, това става неговият таван.",
                    "“All” raises everyone up to their own limit. Lower someone with − and that becomes their limit.")
                    : tr("Музиката е в мускулите. Свалиш ли силата с −, това става таванът.",
                    "The music is in the muscles. Lower the strength with − and that becomes the limit.");
        }
        if (list.isEmpty()) {
            return tr("Докосни песните отляво в реда, в който да вървят.", "Tap the songs on the left in the order to play.");
        }
        if (reading != null) {
            return tr("Слушам песните…", "Listening to the songs…");
        }
        if (programs != null && !ready() && !v.pads.isEmpty()) {
            return tr("Слагам песните в устройствата — около ", "Putting the songs on the pads — about ")
                    + Math.max(1, uploadLeft() / UPLOAD_BPS) + " s";
        }
        return null;
    }

    /** Bytes still to send to the slowest pad (as far as known). */
    int uploadLeft() {
        int all = 0;
        for (byte[] b : bytes) {
            all += b.length;
        }
        int left = 0;
        for (BluetensScreen.Pad p : v.pads) {
            int done = 0;
            for (int i = 0; i < Math.min(p.link.shell.filesDone, bytes.size()); i++) {
                done += bytes.get(i).length;
            }
            left = Math.max(left, all - done);
        }
        return left;
    }

    // ------------------------------------------------------------------ layout (inside the page's left card)

    void fill(LinearLayout col) {
        boolean running = v.running;
        library = MusicPlaylistStorage.load(v.a);
        LinearLayout head = XemsUi.horizontal(v.a);
        head.setGravity(Gravity.CENTER_VERTICAL);
        long ms = 0;
        for (Uri u : list) {
            Track t = tracks.get(u.toString());
            ms += t != null ? t.n * BluetensMusic.WINDOW_MS : 0;
        }
        String title = list.isEmpty() ? tr("Песни", "Songs") : tr("Плейлист · ", "Playlist · ") + list.size()
                + (ms > 0 ? String.format(Locale.ROOT, " · %d:%02d", ms / 60000, ms / 1000 % 60) : "");
        head.addView(XemsUi.label(v.a, title), new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        if (!list.isEmpty()) {
            TextView clear = XemsUi.chip(v.a, tr("Изчисти", "Clear"), false, XemsUi.MUTED);
            clear.setOnClickListener(new Clear(this));
            clear.setAlpha(running ? 0.4f : 1f);
            LinearLayout.LayoutParams cl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            cl.rightMargin = dp(6);
            head.addView(clear, cl);
        }
        TextView add = XemsUi.chip(v.a, tr("＋ Песни", "＋ Songs"), false, XemsUi.ACCENT);
        add.setOnClickListener(new Add(this));
        add.setAlpha(running ? 0.4f : 1f);
        head.addView(add);
        col.addView(head, XemsUi.matchWrap(v.a, 8));

        if (library.isEmpty()) {
            col.addView(XemsUi.text(v.a, tr("Добави песни от таблета с „＋ Песни“ — същият списък като в плейъра.",
                    "Add songs from the tablet with “＋ Songs” — the same list as the player's."),
                    13, XemsUi.MUTED, false), XemsUi.matchWrap(v.a, 6));
        }
        for (MusicPlaylistEntry e : library) {
            col.addView(songRow(e, running), XemsUi.matchWrap(v.a, 3));
        }

        LinearLayout kind = XemsUi.segmented(v.a, new String[] {tr("Само ударите", "Beats only"),
                tr("Цялата музика", "The whole music")}, feel, new Feel(this));
        kind.setAlpha(running ? 0.4f : 1f);
        col.addView(kind, XemsUi.matchWrap(v.a, 12));

        strip = new BluetensMusicStrip(v.a);
        strip.set(shown());
        LinearLayout.LayoutParams sl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(62));
        sl.topMargin = dp(10);
        col.addView(strip, sl);
        status = XemsUi.text(v.a, "", 12.5f, XemsUi.MUTED, false);
        col.addView(status, XemsUi.matchWrap(v.a, 6));
        prep = XemsUi.text(v.a, "", 12.5f, XemsUi.GO_TEXT, true);
        col.addView(prep, XemsUi.matchWrap(v.a, 4));

        col.addView(XemsUi.text(v.a, tr("Звук спрямо тялото", "Sound against the body"), 12.5f, XemsUi.MUTED, true),
                XemsUi.matchWrap(v.a, 12));
        sync = XemsUi.stepper(v.a, "", "", 18, new Sync(this));
        col.addView(sync.view, XemsUi.matchWrap(v.a, 4));
        renderInfo();
    }

    View songRow(MusicPlaylistEntry e, boolean running) {
        int at = list.indexOf(e.uri);
        boolean in = at >= 0;
        boolean now = running && in && at == song;
        int tint = BluetensMusicStrip.C_BASS;
        LinearLayout r = XemsUi.horizontal(v.a);
        r.setGravity(Gravity.CENTER_VERTICAL);
        r.setPadding(dp(10), dp(7), dp(10), dp(7));
        float rad = dp(12);
        r.setBackground(XemsUi.ripple(now ? XemsUi.rounded(XemsUi.alpha(tint, 0x40), rad, tint, dp(2))
                : in ? XemsUi.rounded(XemsUi.alpha(tint, 0x1E), rad, XemsUi.alpha(tint, 0x99), dp(1.5f))
                : XemsUi.rounded(0x00000000, rad, 0, 0), tint, rad));
        r.setClickable(true);
        r.setOnClickListener(new Toggle(this, e));
        XemsUi.pressable(r);
        TextView dot = XemsUi.text(v.a, in ? String.valueOf(at + 1) : "♪", 13, XemsUi.ON_ACCENT, true);
        dot.setGravity(Gravity.CENTER);
        dot.setBackground(XemsUi.rounded(in ? tint : XemsUi.alpha(tint, 0x44), dp(12), 0, 0));
        r.addView(dot, new LinearLayout.LayoutParams(dp(24), dp(24)));
        TextView t = XemsUi.text(v.a, e.name, 15, in ? XemsUi.TEXT : XemsUi.MUTED, in);
        t.setSingleLine(true);
        t.setEllipsize(android.text.TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams tp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        tp.leftMargin = dp(10);
        r.addView(t, tp);
        Track tr = tracks.get(e.uri.toString());
        String right = !in ? "" : tr == null || e.uri.equals(reading) ? "…" : tr.failed ? "✗"
                : String.format(Locale.ROOT, "%d:%02d", tr.n / 3000, tr.n / 50 % 60);
        r.addView(XemsUi.text(v.a, right, 12.5f, tr != null && tr.failed ? XemsUi.DANGER : XemsUi.MUTED, false));
        r.setAlpha(running && !in ? 0.4f : 1f);
        return r;
    }

    /** The song the strip shows: the one playing, or the first. */
    BluetensMusic.Result shown() {
        if (programs == null || programs.isEmpty()) {
            return null;
        }
        return programs.get(v.running ? Math.min(song, programs.size() - 1) : 0);
    }

    void renderInfo() {
        if (status == null) {
            return;
        }
        if (sync != null) {
            sync.set((syncMs > 0 ? "+" : "") + syncMs + tr(" мс", " ms"), syncMs == 0 ? tr("заедно", "together")
                    : syncMs > 0 ? tr("звукът по-късно", "sound later") : tr("звукът по-рано", "sound earlier"));
        }
        BluetensMusic.Result r = shown();
        String s;
        if (reading != null && programs == null) {
            s = tr("Слушам песните и ги превръщам в импулси…", "Listening and turning the songs into impulses…");
        } else if (r == null) {
            s = "";
        } else {
            s = String.format(Locale.ROOT, tr("● бас %d   ● удари %d   ● високи %d   · %d в минута",
                    "● bass %d   ● hits %d   ● highs %d   · %d a minute"), r.bass, r.mid, r.high, r.perMinute);
            if (r.coarse > 0) {
                s += tr(" · опростена, за да се побере", " · simplified to fit the pad");
            }
        }
        status.setText(s);
        if (prep != null) {
            String p = "";
            if (programs != null && !v.pads.isEmpty() && !v.running) {
                int done = 0;
                int all = 0;
                for (BluetensScreen.Pad pad : v.pads) {
                    if (pad.link.state == BluetensLink.READY) {
                        all += bytes.size();
                        done += signature.equals(padHas.get(pad.link.mac))
                                ? Math.min(pad.link.shell.filesDone, bytes.size()) : 0;
                    }
                }
                p = all == 0 ? "" : done >= all ? tr("✓ Песните са във всички устройства", "✓ The songs are on every pad")
                        : tr("Слагам песните в устройствата · ", "Putting the songs on the pads · ") + done + "/" + all;
            }
            prep.setText(p);
            prep.setTextColor(p.startsWith("✓") ? XemsUi.GO_TEXT : XemsUi.MUTED);
            prep.setVisibility(p.length() > 0 ? View.VISIBLE : View.GONE);
        }
    }

    // ------------------------------------------------------------------ the playlist

    void toggle(MusicPlaylistEntry e) {
        if (v.running) {
            return;
        }
        if (!list.remove(e.uri)) {
            if (list.size() >= MAX_SONGS) {
                v.hintText = tr("До " + MAX_SONGS + " песни в плейлиста.", "Up to " + MAX_SONGS + " songs.");
                v.render();
                return;
            }
            list.add(e.uri);
        }
        Track t = tracks.get(e.uri.toString());
        if (t != null) {
            t.name = e.name;
        }
        changed();
    }

    void clear() {
        if (v.running) {
            return;
        }
        list.clear();
        changed();
    }

    void changed() {
        StringBuilder s = new StringBuilder();
        for (Uri u : list) {
            s.append(u).append('\n');
        }
        prefs.edit().putString("music_list", s.toString()).apply();
        rebuild();
        readNext();
        v.finished = false;
        v.fillPrograms();
        v.render();
    }

    /** Read the first song of the list not read yet (one at a time, in the background). */
    void readNext() {
        if (reading != null) {
            return;
        }
        for (Uri u : list) {
            if (!tracks.containsKey(u.toString())) {
                reading = u;
                Thread t = new Thread(new Analyse(this, u, token), "xems-bluetens-music");
                t.setDaemon(true);
                t.start();
                return;
            }
        }
    }

    /** Background: the music engine's analysis of one song. */
    static void work(BluetensMusicTab m, Uri u, int tok) {
        Track t = new Track();
        t.uri = u;
        try {
            MusicPlayerEngine.Envelope env = MusicPlayerEngine.buildEnvelope(m.app, u);
            if (env != null && env.length > 1) {
                t.n = env.length;
                t.db = new float[t.n];
                t.rhythm = new float[t.n];
                t.tone = new float[t.n];
                for (int i = 0; i < t.n; i++) {
                    double rms = env.loudRms[i];
                    t.db[i] = rms > 0 ? (float) (20 * Math.log10(rms)) : -100f;
                    t.rhythm[i] = env.rhythm[i];
                    t.tone[i] = env.tone != null ? env.tone[i] : 0.5f;
                }
            } else {
                t.failed = true;
            }
        } catch (Throwable e) {
            XemsGuard.report("BluetensMusic.analyse", e);
            t.failed = true;
        }
        m.main.post(new Analysed(m, tok, t));
    }

    void analysed(int tok, Track t) {
        if (v.closed) {
            return;
        }
        reading = null;
        for (MusicPlaylistEntry e : library) {
            if (e.uri.equals(t.uri)) {
                t.name = e.name;
            }
        }
        tracks.put(t.uri.toString(), t);
        rebuild();
        readNext();
        if (!v.running) {
            v.fillPrograms();
        }
        v.render();
    }

    /** Every song read → the programs (the first with the lead-in, the rest framed for a gapless follow-on). */
    void rebuild() {
        programs = null;
        bytes.clear();
        signature = "";
        List<BluetensMusic.Result> out = new ArrayList<BluetensMusic.Result>();
        StringBuilder sig = new StringBuilder();
        for (int i = 0; i < list.size(); i++) {
            Track t = tracks.get(list.get(i).toString());
            if (t == null) {
                return;
            }
            if (t.failed) {
                continue;
            }
            BluetensMusic.Frame f = out.isEmpty() ? new BluetensMusic.Frame(BluetensMusic.LEAD_MS, 0, TAIL_MS)
                    : new BluetensMusic.Frame(0, PRE_MS, TAIL_MS);
            BluetensMusic.Result r = BluetensMusic.build(t.db, t.rhythm, t.tone, t.n, feel, f);
            byte[] b = BluetensShell.ascii(r.text);
            out.add(r);
            bytes.add(b);
            sig.append(BluetensShell.md5(b));
        }
        if (out.isEmpty()) {
            return;
        }
        programs = out;
        signature = sig.toString();
        if (strip != null) {
            strip.set(shown());
        }
    }

    /** The playable songs (failed ones left out), in order — the programs follow the same order. */
    List<Track> playable() {
        List<Track> o = new ArrayList<Track>();
        for (Uri u : list) {
            Track t = tracks.get(u.toString());
            if (t != null && !t.failed) {
                o.add(t);
            }
        }
        return o;
    }

    /** Not running: every linked pad gets the programs it does not have (called on every page render). */
    void prepare() {
        if (v.running || programs == null) {
            return;
        }
        for (BluetensScreen.Pad p : v.pads) {
            BluetensShell sh = p.link.shell;
            if (signature.equals(padHas.get(p.link.mac)) && sh.idle() && sh.filesDone < bytes.size()) {
                padHas.remove(p.link.mac);                    // an upload failed on the way: again (md5 skips the rest)
            }
            if (p.link.state != BluetensLink.READY || signature.equals(padHas.get(p.link.mac)) || !sh.idle()) {
                continue;
            }
            padHas.put(p.link.mac, signature);
            sh.filesDone = 0;
            for (int i = 0; i < bytes.size(); i++) {
                sh.upload(file(i), bytes.get(i));
            }
        }
        renderInfo();
    }

    /** A pad's link was lost: whatever it had is checked again (md5) when it is back. */
    void padLost(String mac) {
        padHas.remove(mac);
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
        library = MusicPlaylistStorage.load(v.a);
        if (last != null && !list.contains(last) && list.size() < MAX_SONGS) {
            list.add(last);
            changed();
            return;
        }
        v.fillPrograms();
        v.render();
    }

    // ------------------------------------------------------------------ run

    /** ▶: the first song on every ready pad (it is already there), the clock for the whole playlist. */
    void go() {
        if (!ready()) {
            return;
        }
        v.hintText = null;
        v.lengthMs = totalMs();
        v.finished = false;
        for (BluetensScreen.Pad p : v.pads) {
            if (p.link.state == BluetensLink.READY) {
                p.link.shell.start(file(0), bytes.get(0));
            }
        }
        v.render();
    }

    /** The pads started: the strength comes up during the lead-in, the first song plays after it. */
    void started() {
        padStartAt = SystemClock.elapsedRealtime();
        song = 0;
        padSong = 0;
        playing = false;
        strongest.clear();
        int tok = ++token;
        boolean ramp = false;
        for (BluetensScreen.Pad p : v.pads) {
            int last = prefs.getInt("music_str_" + p.link.mac, 0);
            int target = last > 1 ? Math.max(1, Math.round(last * RAMP_SHARE)) : 0;
            if (p.ceiling > 0) {
                target = Math.min(target, p.ceiling);
            }
            p.rampTo = target;
            ramp |= target > 1;
        }
        if (ramp) {
            main.postDelayed(new Ramp(this, tok), 250);
        }
        List<Track> ts = playable();
        if (ts.isEmpty()) {
            return;
        }
        player = open(ts.get(0).uri);
        int delay = BluetensMusic.LEAD_MS - AUDIO_LATENCY_MS + syncMs;
        main.postDelayed(new StartAudio(this, tok, delay), Math.max(0, delay));
        main.postDelayed(new Watch(this, tok), 200);
        if (strip != null) {
            strip.set(shown());
        }
    }

    MediaPlayer open(Uri u) {
        try {
            MediaPlayer mp = new MediaPlayer();
            mp.setAudioStreamType(AudioManager.STREAM_MUSIC);
            mp.setDataSource(app, u);
            mp.prepare();
            mp.setOnCompletionListener(new Done(this));
            return mp;
        } catch (Throwable t) {
            XemsGuard.report("BluetensMusic.open", t);
            return null;
        }
    }

    void startAudio(int delay) {
        if (player == null || !v.running) {
            return;
        }
        try {
            player.seekTo(Math.max(0, -delay));
            player.start();
            playing = true;
            queueNext();
        } catch (Throwable t) {
            XemsGuard.report("BluetensMusic.start", t);
        }
    }

    /** The song after this one, prepared and chained for a gapless follow-on. */
    void queueNext() {
        List<Track> ts = playable();
        if (song + 1 >= ts.size() || player == null) {
            return;
        }
        nextPlayer = open(ts.get(song + 1).uri);
        if (nextPlayer != null) {
            try {
                player.setNextMediaPlayer(nextPlayer);
            } catch (Throwable t) {
                XemsGuard.report("BluetensMusic.next", t);
            }
        }
    }

    /** A song finished: the chained one is already sounding. */
    void completed(MediaPlayer mp) {
        if (mp != player) {
            return;
        }
        try {
            mp.release();
        } catch (Throwable ignored) {
        }
        player = nextPlayer;
        nextPlayer = null;
        song++;
        if (player == null) {
            playing = false;
            return;
        }
        queueNext();
        if (strip != null) {
            strip.set(shown());
        }
        v.fillPrograms();
        v.render();
    }

    /**
     * Every 40 ms: where the audio is. Near the end of a song, the next song's program is started on the pads so that
     * its music (after {@link #PRE_MS}) begins when the next song is heard (+ "Звук спрямо тялото").
     */
    void watch() {
        if (!v.running) {
            return;
        }
        int tok = token;
        long now = SystemClock.elapsedRealtime();
        for (BluetensScreen.Pad p : v.pads) {
            if (p.link.shell.running) {
                Integer was = strongest.get(p.link.mac);
                strongest.put(p.link.mac, Math.max(was != null ? was : 0, p.link.shell.strength));
            }
        }
        if (playing && player != null && padSong == song && padSong + 1 < playable().size()) {
            try {
                long left = player.getDuration() - player.getCurrentPosition();
                long heard = now + left + AUDIO_LATENCY_MS;            // the next song reaches the ears
                long send = heard - syncMs - PRE_MS - BLE_MS;
                if (send - now <= 80) {
                    padSong++;
                    main.postDelayed(new NextOnPads(this, tok, padSong), Math.max(0, send - now));
                }
            } catch (Throwable ignored) {
            }
        }
        if (strip != null) {
            float f = 0f;
            try {
                if (playing && player != null && player.getDuration() > 0) {
                    f = player.getCurrentPosition() / (float) player.getDuration();
                }
            } catch (Throwable ignored) {
            }
            strip.head(f);
        }
        main.postDelayed(new Watch(this, tok), 40);
    }

    void nextOnPads(int i) {
        for (BluetensScreen.Pad p : v.pads) {
            BluetensShell sh = p.link.shell;
            if (sh.running && p.link.state == BluetensLink.READY) {
                sh.play(file(i), sh.strength);
            }
        }
    }

    void stopped() {
        token++;                                              // the waiting ramp / audio / watch runs go away
        for (Map.Entry<String, Integer> e : strongest.entrySet()) {
            if (e.getValue() > 1) {
                prefs.edit().putInt("music_str_" + e.getKey(), e.getValue()).apply();
            }
        }
        strongest.clear();
        releasePlayers();
        song = 0;
        padSong = 0;
        if (strip != null) {
            strip.set(shown());
        }
    }

    void ramp() {
        if (!v.running) {
            return;
        }
        boolean more = false;
        for (BluetensScreen.Pad p : v.pads) {
            BluetensShell sh = p.link.shell;
            if (!sh.running || p.rampTo <= 0 || sh.strength >= p.rampTo) {
                continue;
            }
            int s = Math.min(p.rampTo, sh.strength + 2);
            sh.strength = s;
            sh.strength(s);
            p.value.setText(String.valueOf(s));
            more |= s < p.rampTo;
        }
        if (more && SystemClock.elapsedRealtime() - padStartAt < BluetensMusic.LEAD_MS) {
            main.postDelayed(new Ramp(this, token), 150);
        } else {
            for (BluetensScreen.Pad p : v.pads) {
                p.rampTo = 0;
            }
        }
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

    void releasePlayers() {
        MediaPlayer[] all = {player, nextPlayer};
        for (MediaPlayer mp : all) {
            if (mp != null) {
                try {
                    mp.release();
                } catch (Throwable ignored) {
                }
            }
        }
        player = null;
        nextPlayer = null;
        playing = false;
    }

    void close() {
        stopped();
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

    static final class Clear implements View.OnClickListener {
        final BluetensMusicTab m;

        Clear(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onClick(View view) {
            m.clear();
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

    static final class Toggle implements View.OnClickListener {
        final BluetensMusicTab m;
        final MusicPlaylistEntry e;

        Toggle(BluetensMusicTab m, MusicPlaylistEntry e) {
            this.m = m;
            this.e = e;
        }

        @Override
        public void onClick(View view) {
            m.toggle(e);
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
        final Track t;

        Analysed(BluetensMusicTab m, int tok, Track t) {
            this.m = m;
            this.tok = tok;
            this.t = t;
        }

        @Override
        public void run() {
            m.analysed(tok, t);
        }
    }

    static final class Done implements MediaPlayer.OnCompletionListener {
        final BluetensMusicTab m;

        Done(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onCompletion(MediaPlayer mp) {
            m.completed(mp);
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

    static final class Watch implements Runnable {
        final BluetensMusicTab m;
        final int tok;

        Watch(BluetensMusicTab m, int tok) {
            this.m = m;
            this.tok = tok;
        }

        @Override
        public void run() {
            if (tok == m.token) {
                m.watch();
            }
        }
    }

    static final class NextOnPads implements Runnable {
        final BluetensMusicTab m;
        final int tok;
        final int i;

        NextOnPads(BluetensMusicTab m, int tok, int i) {
            this.m = m;
            this.tok = tok;
            this.i = i;
        }

        @Override
        public void run() {
            if (tok == m.token) {
                m.nextOnPads(i);
            }
        }
    }
}
