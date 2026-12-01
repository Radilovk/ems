package com.isaigu.gymapp.wearable.bluetens;

import android.content.Context;
import android.content.SharedPreferences;
import android.media.AudioManager;
import android.media.MediaExtractor;
import android.media.MediaFormat;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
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
 * The "Музика" tab of the Bluetens page — songs and workout clips felt in the muscles (owner, 2026-12-01; docs/
 * xems-bluetens.md § Music).
 * <ul>
 * <li><b>Playlist:</b> tap songs / clips of the player's library in the order to play (numbers; tap again = out).
 * Each is read once by the music engine ({@code MusicPlayerEngine} — a clip's sound track the same way), its felt
 * level and beat worked out ({@link BluetensMusic#analyse}), then cut into parts of ≤ {@link #PART_MS} (a 40-minute
 * clip fits the pad too) — files {@code XM00 …}: the first with the lead-in, the rest with {@link #PRE_MS} before and
 * a tail after, so a pad never stops between them.</li>
 * <li><b>Ready before ▶:</b> every part goes to every linked pad (only what it does not have — md5); ▶ waits.</li>
 * <li><b>The sound is the clock:</b> songs chain with no gap ({@code setNextMediaPlayer}); every 40 ms the position
 * is read and the next part is started on every pad ({@code >ssta} + the strength back) where its music will be
 * heard. A clip plays its picture in the page or ⛶ full screen; after a clip the next item starts 220 ms later
 * (pictures do not chain), with the pads.</li>
 * <li><b>Pause / move:</b> ⏸ stops the pads and the sound; while paused the strip moves the play head; ▶ renders the
 * rest of that part from there ({@link #RESUME}), sends it (a few seconds) and goes on in step.</li>
 * </ul>
 */
final class BluetensMusicTab {
    static final int MAX_SONGS = 10;
    /** At most this many part files on a pad (~12 KB each at most). */
    static final int MAX_FILES = 30;
    /** A part: 2 minutes keep full detail (≈ 10 KB) and make a resume quick (≤ 2 min to send again). */
    static final int PART_MS = 120000;
    static final String RESUME = "XMRS";
    /** Tablet audio output is about this late after start() (speaker, mixer). */
    static final int AUDIO_LATENCY_MS = 120;
    /** From {@code >ssta} sent to the pad's program running. */
    static final int BLE_MS = 40;
    /** Silence before a later part in its file: the strength comes back before the music does. */
    static final int PRE_MS = 300;
    /** After a part: the pad keeps going until the next one replaces it (and ends the session on the last one). */
    static final int TAIL_MS = 3000;
    static final int SYNC_STEP_MS = 20, SYNC_MAX_MS = 600;
    /** Strength comes back to this share of the last music session's on that pad (from 1, during the lead-in). */
    static final float RAMP_SHARE = 0.7f;
    static final int UPLOAD_BPS = 700;

    /** One song / clip read by the music engine. */
    static final class Track {
        Uri uri;
        String name = "";
        BluetensMusic.Song song;
        boolean video;
        boolean failed;
    }

    /** One file on the pads: a stretch of one track. */
    static final class Part {
        int track;
        int fromMs;
        int toMs;
        BluetensMusic.Result r;
        byte[] bytes;
        String file;
    }

    final BluetensScreen.Page v;
    final Context app;
    final SharedPreferences prefs;
    final Handler main = new Handler(Looper.getMainLooper());
    final BluetensVideo video;
    List<MusicPlaylistEntry> library = new ArrayList<MusicPlaylistEntry>();
    final List<Uri> list = new ArrayList<Uri>();
    final Map<String, Track> tracks = new HashMap<String, Track>();
    /** The playlist's tracks that play (read, not failed), in order; {@link Part#track} points here. */
    List<Track> order = new ArrayList<Track>();
    /** All parts in order (null until every track is read and rendered). */
    List<Part> parts;
    boolean building;
    int buildToken;
    boolean cut;
    String signature = "";
    /** Pad mac → the playlist signature it has. */
    final Map<String, String> padHas = new HashMap<String, String>();
    int feel;
    int syncMs;
    Uri reading;
    int token;
    // ---- playing
    MediaPlayer player, nextPlayer;
    /** {@code player} and {@code nextPlayer} are chained without a gap (both sound only). */
    boolean chained;
    int song;
    int padPart;
    boolean playing;
    long padStartAt;
    final Map<String, Integer> strongest = new HashMap<String, Integer>();
    // ---- pause
    boolean paused;
    boolean resuming;
    boolean resumeArmed;
    int pausedPos;
    long pausedAt;
    final Map<String, Integer> pauseStr = new HashMap<String, Integer>();
    // ---- views
    BluetensMusicStrip strip;
    TextView status;
    TextView prep;
    XemsUi.Stepper sync;

    BluetensMusicTab(BluetensScreen.Page v) {
        this.v = v;
        app = v.a.getApplicationContext();
        prefs = v.prefs;
        video = new BluetensVideo(this);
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

    /** The first part's program (what ▶ needs to exist), null until the playlist is read. */
    BluetensLok lok() {
        readNext();
        return parts != null && !parts.isEmpty() ? parts.get(0).r.lok : null;
    }

    /** Every linked pad has every part. */
    boolean ready() {
        if (parts == null || parts.isEmpty()) {
            return false;
        }
        int linked = 0;
        for (BluetensScreen.Pad p : v.pads) {
            if (p.link.state != BluetensLink.READY) {
                continue;
            }
            linked++;
            if (!signature.equals(padHas.get(p.link.mac)) || p.link.shell.filesDone < parts.size()) {
                return false;
            }
        }
        return linked > 0;
    }

    Track current() {
        return order.isEmpty() ? null : order.get(Math.max(0, Math.min(order.size() - 1, v.running ? song : 0)));
    }

    String name() {
        Track t = current();
        if (t == null) {
            return tr("Музика", "Music");
        }
        String n = t.name.length() > 0 ? t.name : tr("Музика", "Music");
        return order.size() > 1 ? (Math.min(song, order.size() - 1) + 1) + "/" + order.size() + " · " + n : n;
    }

    /** The whole playlist on the pads, ms. */
    long totalMs() {
        long s = 0;
        if (parts != null) {
            for (Part p : parts) {
                s += p.r.songStartMs + p.r.musicMs;
            }
            s += TAIL_MS;
        }
        return s;
    }

    boolean canPause() {
        return v.running && !resuming && (playing || paused);
    }

    String hint(boolean running) {
        if (resuming) {
            return tr("Подготвям продължението…", "Preparing to go on…");
        }
        if (paused) {
            return tr("Пауза. Докосни лентата, за да превъртиш; ▶ Продължи — оттам.",
                    "Paused. Touch the strip to move; ▶ Resume goes on from there.");
        }
        if (running) {
            return v.pads.size() > 1
                    ? tr("„Всички“ вдига всеки до неговия таван. Свалиш ли някого с −, това става неговият таван.",
                    "“All” raises everyone up to their own limit. Lower someone with − and that becomes their limit.")
                    : tr("Музиката е в мускулите. Свалиш ли силата с −, това става таванът.",
                    "The music is in the muscles. Lower the strength with − and that becomes the limit.");
        }
        if (list.isEmpty()) {
            return tr("Докосни песните или клиповете отляво в реда, в който да вървят.",
                    "Tap the songs or clips on the left in the order to play.");
        }
        if (reading != null || building) {
            return tr("Слушам записите…", "Listening to the recordings…");
        }
        if (cut) {
            return tr("Плейлистът е по-дълъг, отколкото събират устройствата — последните записи са извън него.",
                    "The playlist is longer than the pads hold — the last items are left out.");
        }
        if (parts != null && !ready() && !v.pads.isEmpty()) {
            return tr("Слагам записите в устройствата — около ", "Putting the recordings on the pads — about ")
                    + Math.max(1, uploadLeft() / UPLOAD_BPS) + " s";
        }
        return null;
    }

    /** Bytes still to send to the slowest pad (as far as known). */
    int uploadLeft() {
        int all = 0;
        for (Part p : parts) {
            all += p.bytes.length;
        }
        int left = 0;
        for (BluetensScreen.Pad pad : v.pads) {
            int done = 0;
            for (int i = 0; i < Math.min(pad.link.shell.filesDone, parts.size()); i++) {
                done += parts.get(i).bytes.length;
            }
            left = Math.max(left, all - done);
        }
        return left;
    }

    // ------------------------------------------------------------------ layout (inside the page's left card)

    void fill(LinearLayout col) {
        boolean running = v.running;
        library = MusicPlaylistStorage.load(v.a);
        Track cur = current();
        if (running && cur != null && cur.video) {
            col.addView(picture(), new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(270)));
        } else {
            LinearLayout head = XemsUi.horizontal(v.a);
            head.setGravity(Gravity.CENTER_VERTICAL);
            long ms = 0;
            for (Uri u : list) {
                Track t = tracks.get(u.toString());
                ms += t != null && t.song != null ? t.song.ms() : 0;
            }
            String title = list.isEmpty() ? tr("Песни и клипове", "Songs and clips") : tr("Плейлист · ", "Playlist · ")
                    + list.size() + (ms > 0 ? String.format(Locale.ROOT, " · %d:%02d", ms / 60000, ms / 1000 % 60) : "");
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
            TextView add = XemsUi.chip(v.a, tr("＋ Песен / клип", "＋ Song / clip"), false, XemsUi.ACCENT);
            add.setOnClickListener(new Add(this));
            add.setAlpha(running ? 0.4f : 1f);
            head.addView(add);
            col.addView(head, XemsUi.matchWrap(v.a, 8));
            if (library.isEmpty()) {
                col.addView(XemsUi.text(v.a, tr("Добави песни или клипове от таблета с „＋“ — същият списък като в плейъра.",
                        "Add songs or clips from the tablet with “＋” — the same list as the player's."),
                        13, XemsUi.MUTED, false), XemsUi.matchWrap(v.a, 6));
            }
            for (MusicPlaylistEntry e : library) {
                col.addView(songRow(e, running), XemsUi.matchWrap(v.a, 3));
            }
            LinearLayout kind = XemsUi.segmented(v.a, new String[] {tr("Само ударите", "Beats only"),
                    tr("Цялата музика", "The whole music")}, feel, new Feel(this));
            kind.setAlpha(running ? 0.4f : 1f);
            col.addView(kind, XemsUi.matchWrap(v.a, 12));
        }

        strip = new BluetensMusicStrip(v.a);
        strip.set(view(cur));
        strip.seekable(new Seek(this));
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
        headNow();
    }

    /** The clip's picture in the page, ⛶ for full screen. */
    View picture() {
        FrameLayout f = new FrameLayout(v.a);
        f.setBackground(XemsUi.rounded(0xFF000000, dp(14), 0, 0));
        f.addView(video.view(), new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));
        TextView big = XemsUi.iconButton(v.a, "⛶", 0x99000000, XemsUi.TEXT, 44);
        big.setOnClickListener(new Full(this));
        FrameLayout.LayoutParams bl = new FrameLayout.LayoutParams(dp(44), dp(44), Gravity.TOP | Gravity.END);
        bl.topMargin = dp(8);
        bl.rightMargin = dp(8);
        f.addView(big, bl);
        return f;
    }

    View songRow(MusicPlaylistEntry e, boolean running) {
        int at = list.indexOf(e.uri);
        boolean in = at >= 0;
        Track tr = tracks.get(e.uri.toString());
        boolean now = running && in && current() == tr;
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
        TextView dot = XemsUi.text(v.a, in ? String.valueOf(at + 1) : tr != null && tr.video ? "▶" : "♪", 13,
                XemsUi.ON_ACCENT, true);
        dot.setGravity(Gravity.CENTER);
        dot.setBackground(XemsUi.rounded(in ? tint : XemsUi.alpha(tint, 0x44), dp(12), 0, 0));
        r.addView(dot, new LinearLayout.LayoutParams(dp(24), dp(24)));
        TextView t = XemsUi.text(v.a, e.name, 15, in ? XemsUi.TEXT : XemsUi.MUTED, in);
        t.setSingleLine(true);
        t.setEllipsize(android.text.TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams tp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        tp.leftMargin = dp(10);
        r.addView(t, tp);
        String right = "";
        if (in) {
            if (tr == null || e.uri.equals(reading)) {
                right = "…";
            } else if (tr.failed) {
                right = "✗";
            } else {
                int s = tr.song.ms() / 1000;
                right = (tr.video ? "▶ " : "") + (tr.song.beat != null && tr.song.beat.steady()
                        ? Math.round(tr.song.beat.bpm) + " BPM · " : "") + String.format(Locale.ROOT, "%d:%02d", s / 60, s % 60);
            }
        }
        r.addView(XemsUi.text(v.a, right, 12.5f, tr != null && tr.failed ? XemsUi.DANGER : XemsUi.MUTED, false));
        r.setAlpha(running && !in ? 0.4f : 1f);
        return r;
    }

    /** A whole track as one strip (all its parts), or null. */
    BluetensMusic.Result view(Track t) {
        if (t == null || parts == null || t.song == null) {
            return null;
        }
        int ti = order.indexOf(t);
        BluetensMusic.Result all = new BluetensMusic.Result();
        all.musicMs = t.song.ms();
        for (Part p : parts) {
            if (p.track != ti) {
                continue;
            }
            for (BluetensMusic.Hit h : p.r.hits) {
                if (h.kind == BluetensMusic.KIND_LEAD) {
                    continue;
                }
                BluetensMusic.Hit c = new BluetensMusic.Hit();
                c.startMs = p.fromMs + h.startMs - p.r.songStartMs;
                c.kind = h.kind;
                c.level = h.level;
                c.hz = h.hz;
                c.pulses = h.pulses;
                all.hits.add(c);
            }
            all.bass += p.r.bass;
            all.mid += p.r.mid;
            all.high += p.r.high;
            all.coarse = Math.max(all.coarse, p.r.coarse);
        }
        all.perMinute = all.musicMs > 0 ? (int) ((all.bass + all.mid + all.high) * 60000L / all.musicMs) : 0;
        return all;
    }

    void renderInfo() {
        if (status == null) {
            return;
        }
        if (sync != null) {
            sync.set((syncMs > 0 ? "+" : "") + syncMs + tr(" мс", " ms"), syncMs == 0 ? tr("заедно", "together")
                    : syncMs > 0 ? tr("звукът по-късно", "sound later") : tr("звукът по-рано", "sound earlier"));
        }
        Track t = current();
        BluetensMusic.Result r = view(t);
        String s;
        if ((reading != null || building) && parts == null) {
            s = tr("Слушам записите и ги превръщам в импулси…", "Listening and turning the recordings into impulses…");
        } else if (r == null) {
            s = "";
        } else {
            s = String.format(Locale.ROOT, tr("● бас %d   ● удари %d   ● високи %d   · %d в минута",
                    "● bass %d   ● hits %d   ● highs %d   · %d a minute"), r.bass, r.mid, r.high, r.perMinute);
            if (t.song.beat != null && t.song.beat.steady()) {
                s += String.format(Locale.ROOT, tr(" · ритъм %d BPM", " · beat %d BPM"), Math.round(t.song.beat.bpm));
            }
            if (r.coarse > 0) {
                s += tr(" · опростено, за да се побере", " · simplified to fit the pad");
            }
        }
        status.setText(s);
        if (prep != null) {
            String p = "";
            if (parts != null && !v.pads.isEmpty() && !v.running) {
                int done = 0;
                int all = 0;
                for (BluetensScreen.Pad pad : v.pads) {
                    if (pad.link.state == BluetensLink.READY) {
                        all += parts.size();
                        done += signature.equals(padHas.get(pad.link.mac))
                                ? Math.min(pad.link.shell.filesDone, parts.size()) : 0;
                    }
                }
                p = all == 0 ? "" : done >= all ? tr("✓ Записите са във всички устройства", "✓ On every pad")
                        : tr("Слагам записите в устройствата · ", "Putting the recordings on the pads · ") + done + "/" + all;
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
                v.hintText = tr("До " + MAX_SONGS + " записа в плейлиста.", "Up to " + MAX_SONGS + " items.");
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

    /** Read the first item of the list not read yet (one at a time, in the background). */
    void readNext() {
        if (reading != null) {
            return;
        }
        for (Uri u : list) {
            if (!tracks.containsKey(u.toString())) {
                reading = u;
                Thread t = new Thread(new Analyse(this, u), "xems-bluetens-music");
                t.setDaemon(true);
                t.start();
                return;
            }
        }
    }

    /** Background: the music engine's analysis of one song / clip (its sound track), its felt level and beat. */
    static void work(BluetensMusicTab m, Uri u) {
        Track t = new Track();
        t.uri = u;
        try {
            t.video = hasVideo(m.app, u);
            MusicPlayerEngine.Envelope env = MusicPlayerEngine.buildEnvelope(m.app, u);
            if (env != null && env.length > 1) {
                int n = env.length;
                float[] db = new float[n];
                float[] rh = new float[n];
                float[] tn = new float[n];
                for (int i = 0; i < n; i++) {
                    double rms = env.loudRms[i];
                    db[i] = rms > 0 ? (float) (20 * Math.log10(rms)) : -100f;
                    rh[i] = env.rhythm[i];
                    tn[i] = env.tone != null ? env.tone[i] : 0.5f;
                }
                t.song = BluetensMusic.analyse(db, rh, tn, n);
            } else {
                t.failed = true;
            }
        } catch (Throwable e) {
            XemsGuard.report("BluetensMusic.analyse", e);
            t.failed = true;
        }
        m.main.post(new Analysed(m, t));
    }

    static boolean hasVideo(Context c, Uri u) {
        MediaExtractor x = new MediaExtractor();
        try {
            x.setDataSource(c, u, null);
            for (int i = 0; i < x.getTrackCount(); i++) {
                String mime = x.getTrackFormat(i).getString(MediaFormat.KEY_MIME);
                if (mime != null && mime.startsWith("video/")) {
                    return true;
                }
            }
        } catch (Throwable ignored) {
        } finally {
            x.release();
        }
        return false;
    }

    void analysed(Track t) {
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

    /** Every item read → its parts, rendered in the background (a long clip takes a moment). */
    void rebuild() {
        parts = null;
        signature = "";
        cut = false;
        List<Track> ts = new ArrayList<Track>();
        for (Uri u : list) {
            Track t = tracks.get(u.toString());
            if (t == null) {
                building = false;
                buildToken++;
                return;                                       // still reading
            }
            if (!t.failed) {
                ts.add(t);
            }
        }
        order = ts;
        building = !ts.isEmpty();
        int tok = ++buildToken;
        if (building) {
            Thread th = new Thread(new Build(this, tok, ts, feel), "xems-bluetens-parts");
            th.setDaemon(true);
            th.start();
        }
    }

    static void build(BluetensMusicTab m, int tok, List<Track> ts, int feel) {
        List<Part> out = new ArrayList<Part>();
        boolean cut = false;
        try {
            for (int ti = 0; ti < ts.size() && !cut; ti++) {
                BluetensMusic.Song s = ts.get(ti).song;
                int ms = s.ms();
                int from = 0;
                while (from < ms) {
                    if (out.size() >= MAX_FILES) {
                        cut = true;
                        break;
                    }
                    int to = from + PART_MS >= ms - PART_MS / 6 ? ms : from + PART_MS;   // no tiny last part
                    BluetensMusic.Frame f = out.isEmpty() ? new BluetensMusic.Frame(BluetensMusic.LEAD_MS, 0, TAIL_MS)
                            : new BluetensMusic.Frame(0, PRE_MS, TAIL_MS);
                    Part p = new Part();
                    p.track = ti;
                    p.fromMs = from;
                    p.toMs = to;
                    p.r = BluetensMusic.part(s, from, to, feel, f);
                    p.bytes = BluetensShell.ascii(p.r.text);
                    p.file = file(out.size());
                    out.add(p);
                    from = to;
                }
            }
        } catch (Throwable t) {
            XemsGuard.report("BluetensMusic.build", t);
        }
        m.main.post(new Built(m, tok, out, cut));
    }

    void built(int tok, List<Part> out, boolean wasCut) {
        if (tok != buildToken || v.closed) {
            return;
        }
        building = false;
        cut = wasCut;
        if (out.isEmpty()) {
            return;
        }
        StringBuilder sig = new StringBuilder();
        for (Part p : out) {
            sig.append(BluetensShell.md5(p.bytes));
        }
        parts = out;
        signature = sig.toString();
        if (!v.running) {
            v.fillPrograms();
        }
        v.render();
    }

    /** Not running: every linked pad gets the parts it does not have (called on every page render). */
    void prepare() {
        if (v.running || parts == null) {
            return;
        }
        for (BluetensScreen.Pad p : v.pads) {
            BluetensShell sh = p.link.shell;
            if (signature.equals(padHas.get(p.link.mac)) && sh.idle() && sh.filesDone < parts.size()) {
                padHas.remove(p.link.mac);                    // an upload failed on the way: again (md5 skips the rest)
            }
            if (p.link.state != BluetensLink.READY || signature.equals(padHas.get(p.link.mac)) || !sh.idle()) {
                continue;
            }
            padHas.put(p.link.mac, signature);
            sh.filesDone = 0;
            for (Part part : parts) {
                sh.upload(part.file, part.bytes);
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

    /** ▶: the first part on every ready pad (it is already there), the clock for the whole playlist. */
    void go() {
        if (!ready()) {
            return;
        }
        v.hintText = null;
        v.lengthMs = totalMs();
        v.finished = false;
        for (BluetensScreen.Pad p : v.pads) {
            if (p.link.state == BluetensLink.READY) {
                p.link.shell.start(parts.get(0).file, parts.get(0).bytes);
            }
        }
        v.render();
    }

    /** The pads started: the strength comes up during the lead-in, the first item plays after it. */
    void started() {
        padStartAt = SystemClock.elapsedRealtime();
        song = 0;
        padPart = 0;
        playing = false;
        paused = false;
        resuming = false;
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
        if (order.isEmpty()) {
            return;
        }
        player = open(order.get(0));
        surfaceChanged();
        int delay = BluetensMusic.LEAD_MS - AUDIO_LATENCY_MS + syncMs;
        main.postDelayed(new StartAudio(this, tok, delay), Math.max(0, delay));
        main.postDelayed(new Watch(this, tok), 200);
        v.fillPrograms();
    }

    MediaPlayer open(Track t) {
        try {
            MediaPlayer mp = new MediaPlayer();
            mp.setAudioStreamType(AudioManager.STREAM_MUSIC);
            mp.setDataSource(app, t.uri);
            mp.prepare();                                     // the picture: surfaceChanged() once it is the one playing
            mp.setOnCompletionListener(new Done(this));
            return mp;
        } catch (Throwable e) {
            XemsGuard.report("BluetensMusic.open", e);
            return null;
        }
    }

    /** The picture moves to the newest live surface (or the sound plays alone). */
    void surfaceChanged() {
        Track t = current();
        if (player != null && t != null && t.video) {
            try {
                player.setSurface(video.current());
            } catch (Throwable ignored) {
            }
            video.fitAll();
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
            video.fitAll();
            queueNext();
        } catch (Throwable e) {
            XemsGuard.report("BluetensMusic.start", e);
        }
    }

    /** The item after this one, prepared; chained with no gap when both are sound only. */
    void queueNext() {
        chained = false;
        if (song + 1 >= order.size() || player == null || nextPlayer != null) {
            return;
        }
        Track a = order.get(song);
        Track b = order.get(song + 1);
        nextPlayer = open(b);
        if (nextPlayer != null && !a.video && !b.video) {
            try {
                player.setNextMediaPlayer(nextPlayer);
                chained = true;
            } catch (Throwable e) {
                XemsGuard.report("BluetensMusic.next", e);
            }
        }
    }

    int firstPart(int track) {
        for (int i = 0; parts != null && i < parts.size(); i++) {
            if (parts.get(i).track == track) {
                return i;
            }
        }
        return -1;
    }

    /** An item finished: the chained one is already sounding, or (a clip) the next one starts now with the pads. */
    void completed(MediaPlayer mp) {
        if (mp != player) {
            return;
        }
        boolean wasChained = chained;
        try {
            mp.release();
        } catch (Throwable ignored) {
        }
        player = nextPlayer;
        nextPlayer = null;
        chained = false;
        song++;
        if (player == null) {
            playing = false;
            return;
        }
        if (!wasChained) {
            int np = firstPart(song);
            if (np >= 0 && np > padPart) {
                padPart = np;
                nextOnPads(np);
            }
            playing = false;
            surfaceChanged();
            int delay = BLE_MS + PRE_MS + syncMs - AUDIO_LATENCY_MS;
            main.postDelayed(new StartAudio(this, token, delay), Math.max(0, delay));
        } else {
            queueNext();
        }
        v.fillPrograms();
        v.render();
    }

    /**
     * Every 40 ms: where the sound is. Before the next part is heard (inside this item, or the chained next song),
     * it is started on every pad so that its music (after {@link #PRE_MS}) begins when it is heard (+ sync).
     */
    void watch() {
        if (!v.running || paused) {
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
        int next = padPart + 1;
        if (playing && player != null && parts != null && next < parts.size()) {
            try {
                Part np = parts.get(next);
                long left = -1;
                if (np.track == song) {
                    left = np.fromMs - player.getCurrentPosition();
                } else if (np.track == song + 1 && chained) {
                    left = player.getDuration() - player.getCurrentPosition();
                }
                if (left >= 0 || np.track == song) {
                    long heard = now + Math.max(0, left) + AUDIO_LATENCY_MS;
                    long send = heard - syncMs - PRE_MS - BLE_MS;
                    if (send - now <= 80) {
                        padPart = next;
                        main.postDelayed(new NextOnPads(this, tok, next), Math.max(0, send - now));
                    }
                }
            } catch (Throwable ignored) {
            }
        }
        headNow();
        video.renderFull();
        main.postDelayed(new Watch(this, tok), 40);
    }

    void headNow() {
        if (strip == null) {
            return;
        }
        float f = -1f;
        try {
            if (paused && player != null && player.getDuration() > 0) {
                f = pausedPos / (float) player.getDuration();
            } else if (playing && player != null && player.getDuration() > 0) {
                f = player.getCurrentPosition() / (float) player.getDuration();
            } else if (v.running) {
                f = 0f;
            }
        } catch (Throwable ignored) {
        }
        strip.head(f);
    }

    void nextOnPads(int i) {
        Part p = parts.get(i);
        for (BluetensScreen.Pad pad : v.pads) {
            BluetensShell sh = pad.link.shell;
            if (sh.running && pad.link.state == BluetensLink.READY) {
                sh.play(p.file, sh.strength);
            }
        }
        Track t = current();
        if (strip != null && t != null) {
            strip.set(view(t));
        }
    }

    // ------------------------------------------------------------------ pause / move / go on

    void pauseOrResume() {
        if (paused) {
            resume();
        } else {
            pause();
        }
    }

    void pause() {
        if (!canPause() || paused || player == null) {
            return;
        }
        paused = true;
        pausedAt = SystemClock.elapsedRealtime();
        token++;                                              // the watch and any part switch on the way stop
        try {
            player.pause();
            pausedPos = player.getCurrentPosition();
        } catch (Throwable ignored) {
        }
        playing = false;
        pauseStr.clear();
        for (BluetensScreen.Pad p : v.pads) {
            BluetensShell sh = p.link.shell;
            if (sh.running) {
                pauseStr.put(p.link.mac, sh.strength);
                sh.stop();
            }
        }
        v.fillPrograms();
        v.render();
        video.renderFull();
    }

    void seek(float f) {
        if (!paused || resuming || player == null) {
            return;
        }
        try {
            pausedPos = (int) (f * player.getDuration());
            player.seekTo(pausedPos);
        } catch (Throwable ignored) {
        }
        headNow();
    }

    /** The rest of the part from the pause point, to every pad, then on in step. */
    void resume() {
        if (!paused || resuming || parts == null) {
            return;
        }
        Track t = current();
        int pos = pausedPos / BluetensMusic.WINDOW_MS * BluetensMusic.WINDOW_MS;
        int p = -1;
        for (int i = 0; i < parts.size(); i++) {
            Part x = parts.get(i);
            if (x.track == song && (p < 0 || x.fromMs <= pos)) {
                p = i;
            }
        }
        if (p < 0 || t == null) {
            return;
        }
        Part part = parts.get(p);
        BluetensMusic.Result r = BluetensMusic.part(t.song, pos, part.toMs, feel,
                new BluetensMusic.Frame(0, PRE_MS, TAIL_MS));
        byte[] b = BluetensShell.ascii(r.text);
        padPart = p;
        resuming = true;
        resumeArmed = false;
        token++;
        for (BluetensScreen.Pad pad : v.pads) {
            BluetensShell sh = pad.link.shell;
            if (pad.link.state != BluetensLink.READY) {
                continue;
            }
            Integer keep = pauseStr.get(pad.link.mac);
            sh.upload(RESUME, b);
            sh.play(RESUME, keep != null ? keep : 1);
        }
        v.hintText = tr("Подготвям продължението · около ", "Preparing to go on · about ")
                + Math.max(1, b.length / UPLOAD_BPS) + " s";
        v.render();
        video.renderFull();
    }

    /**
     * A pad's running state, before the page reads it: while paused its stop is ours (not the end); while resuming
     * the first pad that runs again starts the sound. True = handled here.
     */
    boolean padRunning(BluetensShell sh, boolean on) {
        if (resuming && on) {
            if (!resumeArmed) {
                resumeArmed = true;
                int delay = PRE_MS - 20 + syncMs - AUDIO_LATENCY_MS;     // the ack is ~20 ms after the pad started
                main.postDelayed(new Resumed(this, token, delay), Math.max(0, delay));
            }
            return true;
        }
        if (resuming && !on) {
            boolean any = false;
            for (BluetensScreen.Pad p : v.pads) {
                any |= p.link.shell.running;
            }
            if (!any && !resumeArmed) {
                resuming = false;                            // the pads did not take it: still paused
                v.hintText = tr("Устройствата не продължиха — опитай пак.", "The pads did not go on — try again.");
            }
            return true;
        }
        return paused && !on;
    }

    void resumed(int delay) {
        if (player == null || !v.running) {
            return;
        }
        try {
            if (delay < 0) {
                player.seekTo(pausedPos - delay);
            }
            player.start();
        } catch (Throwable e) {
            XemsGuard.report("BluetensMusic.resume", e);
        }
        v.startedAt += SystemClock.elapsedRealtime() - pausedAt;
        paused = false;
        resuming = false;
        playing = true;
        v.hintText = null;
        main.postDelayed(new Watch(this, token), 40);
        v.fillPrograms();
        v.render();
        video.renderFull();
    }

    /** ■ while paused: the session ends (the pads are stopped already). */
    void finishPaused() {
        paused = false;
        resuming = false;
        v.running = false;
        v.finished = false;
        stopped();
        v.fillPrograms();
        v.fillMinutes();
        v.render();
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
        video.closeFull();
        song = 0;
        padPart = 0;
        paused = false;
        resuming = false;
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
        chained = false;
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

    static final class Full implements View.OnClickListener {
        final BluetensMusicTab m;

        Full(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onClick(View view) {
            m.video.openFull();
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

    static final class Seek implements BluetensMusicStrip.Seek {
        final BluetensMusicTab m;

        Seek(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onSeek(float fraction) {
            m.seek(fraction);
        }
    }

    static final class Analyse implements Runnable {
        final BluetensMusicTab m;
        final Uri u;

        Analyse(BluetensMusicTab m, Uri u) {
            this.m = m;
            this.u = u;
        }

        @Override
        public void run() {
            work(m, u);
        }
    }

    static final class Analysed implements Runnable {
        final BluetensMusicTab m;
        final Track t;

        Analysed(BluetensMusicTab m, Track t) {
            this.m = m;
            this.t = t;
        }

        @Override
        public void run() {
            m.analysed(t);
        }
    }

    static final class Build implements Runnable {
        final BluetensMusicTab m;
        final int tok;
        final List<Track> ts;
        final int feel;

        Build(BluetensMusicTab m, int tok, List<Track> ts, int feel) {
            this.m = m;
            this.tok = tok;
            this.ts = ts;
            this.feel = feel;
        }

        @Override
        public void run() {
            build(m, tok, ts, feel);
        }
    }

    static final class Built implements Runnable {
        final BluetensMusicTab m;
        final int tok;
        final List<Part> out;
        final boolean cut;

        Built(BluetensMusicTab m, int tok, List<Part> out, boolean cut) {
            this.m = m;
            this.tok = tok;
            this.out = out;
            this.cut = cut;
        }

        @Override
        public void run() {
            m.built(tok, out, cut);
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

    static final class Resumed implements Runnable {
        final BluetensMusicTab m;
        final int tok;
        final int delay;

        Resumed(BluetensMusicTab m, int tok, int delay) {
            this.m = m;
            this.tok = tok;
            this.delay = delay;
        }

        @Override
        public void run() {
            if (tok == m.token) {
                m.resumed(delay);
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
