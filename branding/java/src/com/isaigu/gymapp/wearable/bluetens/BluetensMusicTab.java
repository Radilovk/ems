package com.isaigu.gymapp.wearable.bluetens;

import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.media.MediaExtractor;
import android.media.MediaFormat;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.isaigu.gymapp.dialog.MusicPlaylistEntry;
import com.isaigu.gymapp.dialog.MusicPlaylistStorage;
import com.isaigu.gymapp.train.utils.MusicPlayerEngine;
import com.isaigu.gymapp.widget.XemsGuard;
import com.isaigu.gymapp.widget.XemsUi;

import java.io.File;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * The "Музика" tab of the Bluetens page — YouTube clips, songs and workout clips felt in the muscles (owner,
 * 2026-12-01; docs/xems-bluetens.md § Music, § YouTube).
 * <ul>
 * <li><b>YouTube first:</b> "＋ YouTube" takes a link (straight from the clipboard when one is there). The clip plays
 * in the page from YouTube itself ({@link BluetensTube}); the tablet keeps only its impulse map
 * ({@link BluetensMaps}). A map comes from 🎧 "Научи" (the clip played once in the page at 2×, silent, its sound
 * read by WebAudio) or 📁 "От файл" (the same clip from a file, read and not kept).</li>
 * <li><b>Files</b> of the player's library (songs, clips) as before — their maps are kept too (no second read).</li>
 * <li><b>Playlist:</b> tap items in the order to play. Each is cut into parts of ≤ {@link #PART_MS} (files
 * {@code XM00 …} on the pads, the first with the lead-in); all of them go to every pad before ▶.</li>
 * <li><b>The media is the clock</b> ({@link BluetensMedia}): songs chain with no gap; every 40 ms the position is
 * read and the next part is started on the pads where its music is heard. A clip / YouTube item starts after the
 * one before once it is ready (YouTube buffers), with its pads. YouTube buffering = an automatic pause and go on.</li>
 * <li><b>Pause / move:</b> ⏸ stops sound and pads; the strip moves the play head; ▶ renders the rest of that part
 * from there ({@link #RESUME}) and goes on in step.</li>
 * </ul>
 */
final class BluetensMusicTab {
    static final int MAX_SONGS = 10;
    static final int MAX_FILES = 30;
    static final int PART_MS = 120000;
    static final String RESUME = "XMRS";
    static final int AUDIO_LATENCY_MS = 120;
    static final int BLE_MS = 40;
    static final int PRE_MS = 300;
    /** After the last part of the last item. */
    static final int TAIL_MS = 3000;
    /** After an item's last part when another follows: the pads keep going while the next one loads (YouTube). */
    static final int TAIL_NEXT_MS = 20000;
    static final int SYNC_STEP_MS = 20, SYNC_MAX_MS = 600;
    static final float RAMP_SHARE = 0.7f;
    static final int UPLOAD_BPS = 700;

    /** One song / clip / YouTube item and what the music engine heard in it. */
    static final class Track {
        Uri uri;
        String yt = "";
        String name = "";
        BluetensMusic.Song song;
        boolean video;
        boolean failed;
    }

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
    final File maps;
    BluetensTube tube;
    List<MusicPlaylistEntry> library = new ArrayList<MusicPlaylistEntry>();
    /** YouTube items: id → title. */
    final List<String[]> ytItems = new ArrayList<String[]>();
    final List<Uri> list = new ArrayList<Uri>();
    final Map<String, Track> tracks = new HashMap<String, Track>();
    List<Track> order = new ArrayList<Track>();
    List<Part> parts;
    boolean building;
    int buildToken;
    boolean cut;
    String signature = "";
    final Map<String, String> padHas = new HashMap<String, String>();
    int feel;
    int syncMs;
    Uri reading;
    int token;
    // ---- playing
    BluetensMedia player, nextPlayer;
    boolean chained;
    int song;
    int padPart;
    boolean playing;
    long padStartAt;
    /** A clip waits to be ready before its part starts on the pads (−1 = none). */
    int pendingPart = -1;
    final Map<String, Integer> strongest = new HashMap<String, Integer>();
    // ---- pause
    boolean paused;
    boolean autoPaused;
    boolean resuming;
    boolean resumeArmed;
    int pausedPos;
    long pausedAt;
    final Map<String, Integer> pauseStr = new HashMap<String, Integer>();
    // ---- learning a YouTube clip
    Track learnTrack;
    boolean learnWaiting;
    boolean learnSilent = true;
    // ---- views
    BluetensMusicStrip strip;
    TextView status;
    TextView prep;
    TextView learnText;
    XemsUi.Stepper sync;

    BluetensMusicTab(BluetensScreen.Page v) {
        this.v = v;
        app = v.a.getApplicationContext();
        prefs = v.prefs;
        maps = new File(app.getFilesDir(), "xems_bluetens_maps");
        video = new BluetensVideo(this);
        feel = prefs.getInt("music_feel", BluetensMusic.FEEL_FULL);
        syncMs = prefs.getInt("music_sync", 0);
        for (String s : prefs.getString("music_list", "").split("\n")) {
            if (s.length() > 0 && list.size() < MAX_SONGS) {
                list.add(Uri.parse(s));
            }
        }
        for (String s : prefs.getString("yt_items", "").split("\n")) {
            String[] f = s.split("\t", 2);
            if (f[0].length() == 11) {
                ytItems.add(new String[] {f[0], f.length > 1 ? f[1] : ""});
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

    static Uri ytUri(String id) {
        return Uri.parse("yt:" + id);
    }

    BluetensTube tube() {
        if (tube == null) {
            tube = new BluetensTube(v.a, new TubeEvents(this), prefs);
        }
        return tube;
    }

    // ------------------------------------------------------------------ what the page asks

    BluetensLok lok() {
        readNext();
        return parts != null && !parts.isEmpty() ? parts.get(0).r.lok : null;
    }

    /** Every linked pad has every part, and a YouTube first item is loaded. */
    boolean ready() {
        if (parts == null || parts.isEmpty() || learnTrack != null) {
            return false;
        }
        Track first = order.get(0);
        if (first.yt.length() > 0 && !tube().ready(first.yt)) {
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
        return v.running && !resuming && pendingPart < 0 && (playing || paused);
    }

    String hint(boolean running) {
        if (learnTrack != null) {
            return tr("Уча клипа — пусни го и гледай, или остави таблета. Импулсите са след това.",
                    "Learning the clip — the impulses come after it.");
        }
        if (tube != null && tube.consent) {
            return tr("YouTube иска съгласие веднъж — приеми го в картината.", "YouTube asks for consent once — accept it in the picture.");
        }
        if (resuming) {
            return tr("Подготвям продължението…", "Preparing to go on…");
        }
        if (paused) {
            return autoPaused ? tr("YouTube зарежда — продължавам сам.", "YouTube is loading — going on by itself.")
                    : tr("Пауза. Докосни лентата, за да превъртиш; ▶ Продължи — оттам.",
                    "Paused. Touch the strip to move; ▶ Resume goes on from there.");
        }
        if (running) {
            if (pendingPart >= 0) {
                return tr("Зареждам следващия клип…", "Loading the next clip…");
            }
            return v.pads.size() > 1
                    ? tr("„Всички“ вдига всеки до неговия таван. Свалиш ли някого с −, това става неговият таван.",
                    "“All” raises everyone up to their own limit. Lower someone with − and that becomes their limit.")
                    : tr("Музиката е в мускулите. Свалиш ли силата с −, това става таванът.",
                    "The music is in the muscles. Lower the strength with − and that becomes the limit.");
        }
        if (list.isEmpty()) {
            return tr("Добави YouTube линк или избери записи отляво — в реда, в който да вървят.",
                    "Add a YouTube link or pick items on the left — in the order to play.");
        }
        if (reading != null || building) {
            return tr("Подготвям записите…", "Preparing the items…");
        }
        for (Uri u : list) {
            Track t = tracks.get(u.toString());
            if (t != null && t.yt.length() > 0 && t.song == null) {
                return tr("Научи клипа (🎧) или дай файла му (📁), за да влезе в плейлиста.",
                        "Learn the clip (🎧) or give its file (📁) to put it in the playlist.");
            }
        }
        if (cut) {
            return tr("Плейлистът е по-дълъг, отколкото събират устройствата — последните записи са извън него.",
                    "The playlist is longer than the pads hold — the last items are left out.");
        }
        if (parts != null && !ready() && !v.pads.isEmpty()) {
            Track first = order.get(0);
            if (first.yt.length() > 0 && !tube().ready(first.yt)) {
                return tr("Зареждам клипа от YouTube…", "Loading the clip from YouTube…");
            }
            return tr("Слагам записите в устройствата — около ", "Putting the items on the pads — about ")
                    + Math.max(1, uploadLeft() / UPLOAD_BPS) + " s";
        }
        return null;
    }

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
        boolean showTube = learnTrack != null || (tube != null && tube.consent)
                || (running && cur != null && cur.yt.length() > 0);
        if (learnTrack != null) {
            col.addView(tubeHost(true), new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(270)));
            learnText = XemsUi.text(v.a, "", 14, XemsUi.TEXT, true);
            col.addView(learnText, XemsUi.matchWrap(v.a, 8));
            LinearLayout row = XemsUi.horizontal(v.a);
            TextView snd = XemsUi.chip(v.a, learnSilent ? tr("🔈 Със звук", "🔈 With sound") : tr("🔇 Без звук", "🔇 Silent"),
                    false, XemsUi.ACCENT);
            snd.setOnClickListener(new LearnSound(this));
            row.addView(snd);
            TextView stop = XemsUi.chip(v.a, tr("✕ Спри ученето", "✕ Stop learning"), false, XemsUi.DANGER);
            stop.setOnClickListener(new LearnStop(this));
            LinearLayout.LayoutParams sp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            sp.leftMargin = dp(8);
            row.addView(stop, sp);
            col.addView(row, XemsUi.matchWrap(v.a, 8));
            renderLearn();
            return;
        }
        if (showTube) {
            col.addView(tubeHost(true), new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(270)));
        } else if (running && cur != null && cur.video) {
            col.addView(picture(), new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(270)));
        }
        if (!running) {
            // ---- YouTube first
            LinearLayout yh = XemsUi.horizontal(v.a);
            yh.setGravity(Gravity.CENTER_VERTICAL);
            yh.addView(XemsUi.label(v.a, "YouTube"), new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            TextView yadd = XemsUi.chip(v.a, tr("＋ Линк", "＋ Link"), true, XemsUi.DANGER);
            yadd.setOnClickListener(new YtAdd(this));
            yh.addView(yadd);
            col.addView(yh, XemsUi.matchWrap(v.a, 6));
            if (ytItems.isEmpty()) {
                col.addView(XemsUi.text(v.a, tr("Копирай линк на клип от YouTube и докосни „＋ Линк“.",
                        "Copy a YouTube link and tap “＋ Link”."), 13, XemsUi.MUTED, false), XemsUi.matchWrap(v.a, 4));
            }
            for (String[] it : ytItems) {
                col.addView(ytRow(it), XemsUi.matchWrap(v.a, 3));
            }
            // ---- files of the tablet
            LinearLayout head = XemsUi.horizontal(v.a);
            head.setGravity(Gravity.CENTER_VERTICAL);
            head.addView(XemsUi.label(v.a, tr("От таблета", "On the tablet")), new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            TextView add = XemsUi.chip(v.a, tr("＋ Песен / клип", "＋ Song / clip"), false, XemsUi.ACCENT);
            add.setOnClickListener(new Add(this));
            head.addView(add);
            col.addView(head, XemsUi.matchWrap(v.a, 14));
            for (MusicPlaylistEntry e : library) {
                col.addView(row(e.uri, e.name, false), XemsUi.matchWrap(v.a, 3));
            }
            LinearLayout bottom = XemsUi.horizontal(v.a);
            bottom.setGravity(Gravity.CENTER_VERTICAL);
            long ms = 0;
            for (Track t : order) {
                ms += t.song != null ? t.song.ms() : 0;
            }
            String title = list.isEmpty() ? "" : tr("Плейлист · ", "Playlist · ") + list.size()
                    + (ms > 0 ? String.format(Locale.ROOT, " · %d:%02d", ms / 60000, ms / 1000 % 60) : "");
            bottom.addView(XemsUi.text(v.a, title, 13, XemsUi.MUTED, true), new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            if (!list.isEmpty()) {
                TextView clear = XemsUi.chip(v.a, tr("Изчисти", "Clear"), false, XemsUi.MUTED);
                clear.setOnClickListener(new Clear(this));
                bottom.addView(clear);
            }
            col.addView(bottom, XemsUi.matchWrap(v.a, 10));
            LinearLayout kind = XemsUi.segmented(v.a, new String[] {tr("Само ударите", "Beats only"),
                    tr("Цялата музика", "The whole music")}, feel, new Feel(this));
            col.addView(kind, XemsUi.matchWrap(v.a, 10));
        }
        if (!showTube && tube != null) {
            col.addView(tubeHost(false), new LinearLayout.LayoutParams(1, 1));   // the page stays alive, out of sight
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

    /** The YouTube page in the card (big) or kept alive (1 px); ⛶ on the big one. */
    View tubeHost(boolean big) {
        FrameLayout f = new FrameLayout(v.a);
        f.setBackground(XemsUi.rounded(0xFF000000, dp(14), 0, 0));
        tube().attach(f, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));
        if (big && learnTrack == null && !tube().consent) {
            TextView full = XemsUi.iconButton(v.a, "⛶", 0x99000000, XemsUi.TEXT, 44);
            full.setOnClickListener(new Full(this));
            FrameLayout.LayoutParams bl = new FrameLayout.LayoutParams(dp(44), dp(44), Gravity.TOP | Gravity.END);
            bl.topMargin = dp(8);
            bl.rightMargin = dp(8);
            f.addView(full, bl);
        }
        return f;
    }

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

    /** A YouTube item: tap = in / out of the playlist; 🎧 / 📁 while it has no map; ✕ forgets it. */
    View ytRow(String[] it) {
        Uri u = ytUri(it[0]);
        LinearLayout r = (LinearLayout) row(u, it[1].length() > 0 ? it[1] : "YouTube · " + it[0], true);
        Track t = tracks.get(u.toString());
        if (t != null && t.song == null && !t.failed) {
            TextView learn = XemsUi.chip(v.a, "🎧", false, XemsUi.ACCENT);
            learn.setOnClickListener(new Learn(this, it[0]));
            TextView file = XemsUi.chip(v.a, "📁", false, XemsUi.ACCENT);
            file.setOnClickListener(new FromFile(this, it[0]));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.leftMargin = dp(6);
            r.addView(learn, lp);
            r.addView(file, new LinearLayout.LayoutParams(lp));
            ((LinearLayout.LayoutParams) file.getLayoutParams()).leftMargin = dp(6);
        }
        TextView del = XemsUi.chip(v.a, "✕", false, XemsUi.MUTED);
        del.setOnClickListener(new YtForget(this, it[0]));
        LinearLayout.LayoutParams dl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        dl.leftMargin = dp(6);
        r.addView(del, dl);
        return r;
    }

    View row(Uri uri, String name, boolean yt) {
        int at = list.indexOf(uri);
        boolean in = at >= 0;
        Track tr = tracks.get(uri.toString());
        int tint = yt ? XemsUi.DANGER : BluetensMusicStrip.C_BASS;
        LinearLayout r = XemsUi.horizontal(v.a);
        r.setGravity(Gravity.CENTER_VERTICAL);
        r.setPadding(dp(10), dp(7), dp(10), dp(7));
        float rad = dp(12);
        r.setBackground(XemsUi.ripple(in ? XemsUi.rounded(XemsUi.alpha(tint, 0x1E), rad, XemsUi.alpha(tint, 0x99), dp(1.5f))
                : XemsUi.rounded(0x00000000, rad, 0, 0), tint, rad));
        r.setClickable(true);
        r.setOnClickListener(new Toggle(this, uri, name));
        XemsUi.pressable(r);
        TextView dot = XemsUi.text(v.a, in ? String.valueOf(at + 1) : yt ? "▶" : tr != null && tr.video ? "▶" : "♪", 13,
                XemsUi.ON_ACCENT, true);
        dot.setGravity(Gravity.CENTER);
        dot.setBackground(XemsUi.rounded(in ? tint : XemsUi.alpha(tint, 0x44), dp(12), 0, 0));
        r.addView(dot, new LinearLayout.LayoutParams(dp(24), dp(24)));
        TextView t = XemsUi.text(v.a, name, 15, in ? XemsUi.TEXT : XemsUi.MUTED, in);
        t.setSingleLine(true);
        t.setEllipsize(android.text.TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams tp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        tp.leftMargin = dp(10);
        r.addView(t, tp);
        String right = "";
        if (uri.equals(reading)) {
            right = "…";
        } else if (tr != null && tr.failed) {
            right = "✗";
        } else if (tr != null && tr.song != null) {
            int s = tr.song.ms() / 1000;
            right = (tr.song.beat != null && tr.song.beat.steady() ? Math.round(tr.song.beat.bpm) + " BPM · " : "")
                    + String.format(Locale.ROOT, "%d:%02d", s / 60, s % 60);
        } else if (tr != null && yt) {
            right = tr("без карта", "no map");
        }
        r.addView(XemsUi.text(v.a, right, 12.5f, tr != null && tr.failed ? XemsUi.DANGER : XemsUi.MUTED, false));
        return r;
    }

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
            s = tr("Подготвям записите и ги превръщам в импулси…", "Turning the items into impulses…");
        } else if (r == null) {
            s = "";
        } else {
            s = String.format(Locale.ROOT, tr("● бас %d   ● удари %d   ● високи %d   · %d в минута",
                    "● bass %d   ● hits %d   ● highs %d   · %d a minute"), r.bass, r.mid, r.high, r.perMinute);
            if (t.song.beat != null && t.song.beat.steady()) {
                s += String.format(Locale.ROOT, tr(" · ритъм %d BPM", " · beat %d BPM"), Math.round(t.song.beat.bpm));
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
                        : tr("Слагам записите в устройствата · ", "Putting the items on the pads · ") + done + "/" + all;
            }
            prep.setText(p);
            prep.setTextColor(p.startsWith("✓") ? XemsUi.GO_TEXT : XemsUi.MUTED);
            prep.setVisibility(p.length() > 0 ? View.VISIBLE : View.GONE);
        }
    }

    // ------------------------------------------------------------------ YouTube items

    void ytAdd() {
        if (v.running || learnTrack != null) {
            return;
        }
        String clip = "";
        try {
            ClipboardManager cm = (ClipboardManager) v.a.getSystemService(Context.CLIPBOARD_SERVICE);
            ClipData d = cm != null ? cm.getPrimaryClip() : null;
            if (d != null && d.getItemCount() > 0 && d.getItemAt(0).coerceToText(v.a) != null) {
                clip = d.getItemAt(0).coerceToText(v.a).toString();
            }
        } catch (Throwable ignored) {
        }
        String id = BluetensTube.idOf(clip);
        if (id.length() > 0 && !hasYt(id)) {
            ytAdded(id);                                       // derived from the clipboard: no question
            return;
        }
        EditText in = new EditText(v.a);
        in.setHint("https://youtu.be/…");
        in.setSingleLine(true);
        new AlertDialog.Builder(v.a).setTitle(tr("Линк към клип в YouTube", "A YouTube link")).setView(in)
                .setPositiveButton(tr("Добави", "Add"), new YtTyped(this, in))
                .setNegativeButton(tr("Отказ", "Cancel"), null).show();
    }

    boolean hasYt(String id) {
        for (String[] it : ytItems) {
            if (it[0].equals(id)) {
                return true;
            }
        }
        return false;
    }

    void ytAdded(String id) {
        if (id.length() != 11) {
            v.hintText = tr("Това не е линк към клип в YouTube.", "That is not a YouTube clip link.");
            v.render();
            return;
        }
        if (!hasYt(id)) {
            ytItems.add(0, new String[] {id, ""});
            saveYt();
            Thread th = new Thread(new Title(this, id), "xems-yt-title");
            th.setDaemon(true);
            th.start();
        }
        Uri u = ytUri(id);
        if (!list.contains(u) && list.size() < MAX_SONGS) {
            list.add(u);
        }
        v.hintText = null;
        changed();
    }

    void saveYt() {
        StringBuilder s = new StringBuilder();
        for (String[] it : ytItems) {
            s.append(it[0]).append('\t').append(it[1].replace('\n', ' ').replace('\t', ' ')).append('\n');
        }
        prefs.edit().putString("yt_items", s.toString()).apply();
    }

    void ytForget(String id) {
        if (v.running || learnTrack != null) {
            return;
        }
        for (int i = ytItems.size() - 1; i >= 0; i--) {
            if (ytItems.get(i)[0].equals(id)) {
                ytItems.remove(i);
            }
        }
        saveYt();
        list.remove(ytUri(id));
        changed();
    }

    /** Background: the clip's title from YouTube's public oEmbed (no account, nothing of ours sent). */
    static void title(BluetensMusicTab m, String id) {
        String t = "";
        try {
            HttpURLConnection c = (HttpURLConnection) new URL("https://www.youtube.com/oembed?format=json&url="
                    + "https%3A%2F%2Fwww.youtube.com%2Fwatch%3Fv%3D" + id).openConnection();
            c.setConnectTimeout(6000);
            c.setReadTimeout(6000);
            InputStream in = c.getInputStream();
            java.io.ByteArrayOutputStream o = new java.io.ByteArrayOutputStream();
            byte[] b = new byte[4096];
            int n;
            while ((n = in.read(b)) > 0) {
                o.write(b, 0, n);
            }
            in.close();
            t = new org.json.JSONObject(o.toString("UTF-8")).optString("title", "");
        } catch (Throwable ignored) {
        }
        m.main.post(new Titled(m, id, t));
    }

    void titled(String id, String title) {
        if (title.length() == 0) {
            return;
        }
        for (String[] it : ytItems) {
            if (it[0].equals(id)) {
                it[1] = title;
            }
        }
        Track t = tracks.get(ytUri(id).toString());
        if (t != null) {
            t.name = title;
        }
        saveYt();
        if (!v.running && learnTrack == null && !v.closed) {
            v.fillPrograms();
        }
    }

    String ytName(String id) {
        for (String[] it : ytItems) {
            if (it[0].equals(id) && it[1].length() > 0) {
                return it[1];
            }
        }
        return "YouTube · " + id;
    }

    // ------------------------------------------------------------------ learning a YouTube clip

    void learn(String id) {
        if (v.running || learnTrack != null) {
            return;
        }
        Track t = tracks.get(ytUri(id).toString());
        if (t == null) {
            return;
        }
        learnTrack = t;
        learnWaiting = true;
        tube().load(id);
        v.fillPrograms();
        v.render();
    }

    /** While learning: hear the clip or not (it reads the same either way). */
    void learnSound() {
        learnSilent = !learnSilent;
        if (tube != null && tube.learning) {
            tube.js("XEMSYT.gain(" + (learnSilent ? 0 : 1) + ")");
        }
        v.fillPrograms();
    }

    void learnStop() {
        if (tube != null) {
            tube.stopLearning();
        }
        learnTrack = null;
        learnWaiting = false;
        v.fillPrograms();
        v.render();
    }

    void renderLearn() {
        if (learnText == null || learnTrack == null) {
            return;
        }
        String s;
        if (learnWaiting) {
            s = tr("Зареждам клипа…", "Loading the clip…");
        } else {
            int pct = Math.round(tube().learnShare() * 100);
            s = tr("Уча клипа · ", "Learning · ") + pct + " % · 2×" + (learnSilent ? tr(" без звук", " silent") : "");
        }
        learnText.setText(s);
    }

    void onTube(BluetensTube t) {
        if (learnTrack != null && learnWaiting && t.ready(learnTrack.yt)) {
            learnWaiting = false;
            t.learn(learnTrack.yt, learnSilent);
        }
        if (learnTrack != null) {
            renderLearn();
            return;
        }
        if (t.title.length() > 0 && t.videoId.length() == 11) {
            for (String[] it : ytItems) {
                if (it[0].equals(t.videoId) && it[1].length() == 0) {
                    titled(t.videoId, t.title);
                }
            }
        }
        if (player instanceof BluetensMedia.Tube && t.state == BluetensTube.S_ENDED && playing) {
            completed(player);
        }
        if (!v.running) {
            v.render();
        }
    }

    void learned(String id, MusicPlayerEngine.Envelope env, String why) {
        Track t = learnTrack;
        learnTrack = null;
        learnWaiting = false;
        if (env == null || t == null) {
            v.hintText = "silent".equals(why)
                    ? tr("Не чувам звука на клипа — дай файла му с 📁.", "The clip's sound cannot be heard — give its file with 📁.")
                    : tr("Ученето не стигна до края — опитай пак.", "Learning did not finish — try again.");
            v.fillPrograms();
            v.render();
            return;
        }
        store(t, env, ytName(id));
        v.hintText = tr("✓ Клипът е научен — картата е на таблета.", "✓ Learned — the map is on the tablet.");
        rebuild();
        v.fillPrograms();
        v.render();
    }

    /** Curves → map on the tablet → the track's song. */
    void store(Track t, MusicPlayerEngine.Envelope env, String name) {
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
        try {
            BluetensMaps.save(maps, BluetensMaps.key(t.uri.toString()), name, db, rh, tn, n);
        } catch (Throwable e) {
            XemsGuard.report("BluetensMusic.store", e);
        }
        t.song = BluetensMusic.analyse(db, rh, tn, n);
        t.failed = false;
    }

    /** 📁 for a YouTube item: the same clip from a file, read once (not kept, not added to the library). */
    void fromFile(String id) {
        if (v.running || learnTrack != null) {
            return;
        }
        BluetensMusicPick.pickOne(v.a, new FileFor(this, id));
    }

    void fileFor(String id, Uri file) {
        if (file == null || v.closed) {
            return;
        }
        Track t = tracks.get(ytUri(id).toString());
        if (t == null) {
            return;
        }
        reading = t.uri;
        v.hintText = tr("Чета файла на клипа…", "Reading the clip's file…");
        v.fillPrograms();
        Thread th = new Thread(new ReadFile(this, t, file), "xems-bluetens-file");
        th.setDaemon(true);
        th.start();
    }

    static void readFile(BluetensMusicTab m, Track t, Uri file) {
        MusicPlayerEngine.Envelope env = null;
        try {
            env = MusicPlayerEngine.buildEnvelope(m.app, file);
        } catch (Throwable e) {
            XemsGuard.report("BluetensMusic.readFile", e);
        }
        m.main.post(new FileRead(m, t, env));
    }

    void fileRead(Track t, MusicPlayerEngine.Envelope env) {
        reading = null;
        if (env == null || env.length < 50) {
            v.hintText = tr("Файлът не се чете — избери друг.", "That file cannot be read.");
        } else {
            store(t, env, ytName(t.yt));
            v.hintText = tr("✓ Картата е готова — клипът ще върви от YouTube.", "✓ The map is ready — the clip plays from YouTube.");
            rebuild();
        }
        readNext();
        v.fillPrograms();
        v.render();
    }

    // ------------------------------------------------------------------ the playlist

    void toggle(Uri uri, String name) {
        if (v.running || learnTrack != null) {
            return;
        }
        if (!list.remove(uri)) {
            if (list.size() >= MAX_SONGS) {
                v.hintText = tr("До " + MAX_SONGS + " записа в плейлиста.", "Up to " + MAX_SONGS + " items.");
                v.render();
                return;
            }
            list.add(uri);
        }
        Track t = tracks.get(uri.toString());
        if (t != null) {
            t.name = name;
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

    /** Every item of the list and every YouTube item gets its track (a map read, a file read, or "learn me"). */
    void readNext() {
        if (reading != null) {
            return;
        }
        List<Uri> want = new ArrayList<Uri>(list);
        for (String[] it : ytItems) {
            want.add(ytUri(it[0]));
        }
        for (Uri u : want) {
            if (!tracks.containsKey(u.toString())) {
                reading = u;
                String name = "yt".equals(u.getScheme()) ? ytName(u.getSchemeSpecificPart()) : nameOf(u);
                Thread t = new Thread(new Analyse(this, u, name), "xems-bluetens-music");
                t.setDaemon(true);
                t.start();
                return;
            }
        }
    }

    String nameOf(Uri u) {
        for (MusicPlaylistEntry e : library) {
            if (e.uri.equals(u)) {
                return e.name;
            }
        }
        return "";
    }

    /** Background: the map if there is one; a file is read by the music engine (and its map kept). */
    static void work(BluetensMusicTab m, Uri u, String name) {
        Track t = new Track();
        t.uri = u;
        t.name = name;
        boolean yt = "yt".equals(u.getScheme());
        if (yt) {
            t.yt = u.getSchemeSpecificPart();
        }
        try {
            String key = BluetensMaps.key(u.toString());
            BluetensMaps.Map map = BluetensMaps.load(m.maps, key);
            if (!yt) {
                t.video = hasVideo(m.app, u);
            }
            if (map != null) {
                t.song = BluetensMusic.analyse(map.db, map.rhythm, map.tone, map.n);
            } else if (!yt) {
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
                    BluetensMaps.save(m.maps, key, name, db, rh, tn, n);
                    t.song = BluetensMusic.analyse(db, rh, tn, n);
                } else {
                    t.failed = true;
                }
            }
        } catch (Throwable e) {
            XemsGuard.report("BluetensMusic.analyse", e);
            t.failed = !yt;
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
        if (t.name.length() == 0) {
            t.name = t.yt.length() > 0 ? ytName(t.yt) : nameOf(t.uri);
        }
        tracks.put(t.uri.toString(), t);
        rebuild();
        readNext();
        if (!v.running && learnTrack == null) {
            v.fillPrograms();
        }
        v.render();
    }

    /** The items with a map → their parts, rendered in the background. */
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
            if (!t.failed && t.song != null) {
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
                    int tail = to < ms ? TAIL_MS : ti + 1 < ts.size() ? TAIL_NEXT_MS : TAIL_MS;
                    BluetensMusic.Frame f = out.isEmpty() ? new BluetensMusic.Frame(BluetensMusic.LEAD_MS, 0, tail)
                            : new BluetensMusic.Frame(0, PRE_MS, tail);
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
        if (!v.running && learnTrack == null) {
            v.fillPrograms();
        }
        v.render();
    }

    /** Not running: every linked pad gets the parts it lacks; a YouTube first item is loaded (called on render). */
    void prepare() {
        if (v.running || parts == null || learnTrack != null) {
            return;
        }
        Track first = order.get(0);
        if (first.yt.length() > 0) {
            tube().load(first.yt);
            if (!(tube.web.getParent() instanceof ViewGroup)) {
                v.fillPrograms();                              // the page needs a window to load
            }
        }
        for (BluetensScreen.Pad p : v.pads) {
            BluetensShell sh = p.link.shell;
            if (signature.equals(padHas.get(p.link.mac)) && sh.idle() && sh.filesDone < parts.size()) {
                padHas.remove(p.link.mac);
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

    void started() {
        padStartAt = SystemClock.elapsedRealtime();
        song = 0;
        padPart = 0;
        pendingPart = -1;
        playing = false;
        paused = false;
        autoPaused = false;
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
        player = BluetensMedia.open(this, order.get(0));
        surfaceChanged();
        int lat = player != null ? player.startLatency() : 0;
        int delay = BluetensMusic.LEAD_MS - AUDIO_LATENCY_MS + syncMs - lat;
        main.postDelayed(new StartAudio(this, tok, delay), Math.max(0, delay));
        main.postDelayed(new Watch(this, tok), 200);
        v.fillPrograms();
    }

    void surfaceChanged() {
        if (player != null) {
            player.surface(video.current());
            video.fitAll();
        }
    }

    void startAudio(int delay) {
        if (player == null || !v.running) {
            return;
        }
        try {
            if (delay < 0) {
                player.seekTo(-delay);
            }
            player.start();
            playing = true;
            video.fitAll();
            queueNext();
        } catch (Throwable e) {
            XemsGuard.report("BluetensMusic.start", e);
        }
    }

    /** The item after this one: a file is prepared (and chained with no gap when both are sound); YouTube waits. */
    void queueNext() {
        chained = false;
        if (song + 1 >= order.size() || player == null || nextPlayer != null) {
            return;
        }
        Track b = order.get(song + 1);
        if (b.yt.length() > 0) {
            if (!(player instanceof BluetensMedia.Tube)) {
                tube().load(b.yt);                             // the one page is free: load it ahead
            }
            return;
        }
        nextPlayer = BluetensMedia.open(this, b);
        if (nextPlayer != null) {
            chained = player.chain(nextPlayer);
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

    /** An item finished: the chained one already sounds; otherwise the next one starts once it is ready. */
    void completed(BluetensMedia media) {
        if (media != player) {
            return;
        }
        boolean wasChained = chained;
        if (!(media instanceof BluetensMedia.Tube) || song + 1 >= order.size() || order.get(song + 1).yt.length() == 0) {
            media.release();
        }
        song++;
        if (song >= order.size()) {
            player = null;
            playing = false;
            return;
        }
        BluetensMedia next = nextPlayer != null ? nextPlayer : BluetensMedia.open(this, order.get(song));
        nextPlayer = null;
        chained = false;
        player = next;
        if (player == null) {
            playing = false;
            return;
        }
        if (wasChained) {
            queueNext();
        } else {
            playing = false;
            surfaceChanged();
            int np = firstPart(song);
            pendingPart = np > padPart ? np : -1;
            if (pendingPart < 0) {
                main.postDelayed(new StartAudio(this, token, 0), 0);
            }
        }
        v.fillPrograms();
        v.render();
    }

    /** The waiting item is ready: its part on the pads now, its media where that part's music begins. */
    void startPending() {
        int np = pendingPart;
        pendingPart = -1;
        padPart = np;
        nextOnPads(np);
        int delay = BLE_MS + PRE_MS + syncMs - AUDIO_LATENCY_MS - player.startLatency();
        main.postDelayed(new StartAudio(this, token, delay), Math.max(0, delay));
        v.render();
    }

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
        if (paused) {
            if (autoPaused && !resuming && player != null && player.ready()) {
                resume();                                     // YouTube has the data again
            }
            main.postDelayed(new Watch(this, tok), 100);
            return;
        }
        if (pendingPart >= 0 && player != null && player.ready()) {
            startPending();
        }
        if (playing && player != null && player.stalled()) {
            pause();
            autoPaused = true;
            return;
        }
        int next = padPart + 1;
        if (playing && player != null && parts != null && next < parts.size() && pendingPart < 0) {
            try {
                Part np = parts.get(next);
                long left = -1;
                if (np.track == song) {
                    left = np.fromMs - player.position();
                } else if (np.track == song + 1 && chained) {
                    left = player.duration() - player.position();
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
            int d = player != null ? player.duration() : 0;
            if (paused && d > 0) {
                f = pausedPos / (float) d;
            } else if (playing && d > 0) {
                f = player.position() / (float) d;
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
            autoPaused = false;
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
        autoPaused = false;
        pausedAt = SystemClock.elapsedRealtime();
        token++;
        try {
            pausedPos = player.position();
            player.pause();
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
        main.postDelayed(new Watch(this, token), 100);
        v.fillPrograms();
        v.render();
        video.renderFull();
    }

    void seek(float f) {
        if (!paused || resuming || player == null) {
            return;
        }
        try {
            pausedPos = (int) (f * player.duration());
            player.seekTo(pausedPos);
        } catch (Throwable ignored) {
        }
        headNow();
    }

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
                new BluetensMusic.Frame(0, PRE_MS, part.toMs < t.song.ms() ? TAIL_MS : TAIL_NEXT_MS));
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

    boolean padRunning(BluetensShell sh, boolean on) {
        if (resuming && on) {
            if (!resumeArmed) {
                resumeArmed = true;
                int lat = player != null ? player.startLatency() : 0;
                int delay = PRE_MS - 20 + syncMs - AUDIO_LATENCY_MS - lat;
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
                resuming = false;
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
        autoPaused = false;
        resuming = false;
        playing = true;
        v.hintText = null;
        main.postDelayed(new Watch(this, token), 40);
        v.fillPrograms();
        v.render();
        video.renderFull();
    }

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
        token++;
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
        pendingPart = -1;
        paused = false;
        autoPaused = false;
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
            try {
                player.seekTo(Math.max(0, player.position() - (syncMs - was)));
            } catch (Throwable ignored) {
            }
        }
        renderInfo();
    }

    void releasePlayers() {
        if (player != null) {
            player.release();
        }
        if (nextPlayer != null) {
            nextPlayer.release();
        }
        player = null;
        nextPlayer = null;
        playing = false;
        chained = false;
    }

    void close() {
        stopped();
        if (tube != null) {
            tube.destroy();
            tube = null;
        }
    }

    // ------------------------------------------------------------------ named callbacks (dx: no anonymous classes)

    static final class TubeEvents implements BluetensTube.Listener {
        final BluetensMusicTab m;

        TubeEvents(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onTube(BluetensTube t) {
            m.onTube(t);
        }

        @Override
        public void onLearned(BluetensTube t, String id, MusicPlayerEngine.Envelope env, String why) {
            m.learned(id, env, why);
        }
    }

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

    static final class YtAdd implements View.OnClickListener {
        final BluetensMusicTab m;

        YtAdd(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onClick(View view) {
            m.ytAdd();
        }
    }

    static final class YtTyped implements DialogInterface.OnClickListener {
        final BluetensMusicTab m;
        final EditText in;

        YtTyped(BluetensMusicTab m, EditText in) {
            this.m = m;
            this.in = in;
        }

        @Override
        public void onClick(DialogInterface d, int which) {
            m.ytAdded(BluetensTube.idOf(in.getText().toString()));
        }
    }

    static final class YtForget implements View.OnClickListener {
        final BluetensMusicTab m;
        final String id;

        YtForget(BluetensMusicTab m, String id) {
            this.m = m;
            this.id = id;
        }

        @Override
        public void onClick(View view) {
            m.ytForget(id);
        }
    }

    static final class Learn implements View.OnClickListener {
        final BluetensMusicTab m;
        final String id;

        Learn(BluetensMusicTab m, String id) {
            this.m = m;
            this.id = id;
        }

        @Override
        public void onClick(View view) {
            m.learn(id);
        }
    }

    static final class LearnSound implements View.OnClickListener {
        final BluetensMusicTab m;

        LearnSound(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onClick(View view) {
            m.learnSound();
        }
    }

    static final class LearnStop implements View.OnClickListener {
        final BluetensMusicTab m;

        LearnStop(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onClick(View view) {
            m.learnStop();
        }
    }

    static final class FromFile implements View.OnClickListener {
        final BluetensMusicTab m;
        final String id;

        FromFile(BluetensMusicTab m, String id) {
            this.m = m;
            this.id = id;
        }

        @Override
        public void onClick(View view) {
            m.fromFile(id);
        }
    }

    static final class FileFor implements BluetensMusicPick.Done {
        final BluetensMusicTab m;
        final String id;

        FileFor(BluetensMusicTab m, String id) {
            this.m = m;
            this.id = id;
        }

        @Override
        public void onAdded(Uri last) {
            m.fileFor(id, last);
        }
    }

    static final class ReadFile implements Runnable {
        final BluetensMusicTab m;
        final Track t;
        final Uri file;

        ReadFile(BluetensMusicTab m, Track t, Uri file) {
            this.m = m;
            this.t = t;
            this.file = file;
        }

        @Override
        public void run() {
            readFile(m, t, file);
        }
    }

    static final class FileRead implements Runnable {
        final BluetensMusicTab m;
        final Track t;
        final MusicPlayerEngine.Envelope env;

        FileRead(BluetensMusicTab m, Track t, MusicPlayerEngine.Envelope env) {
            this.m = m;
            this.t = t;
            this.env = env;
        }

        @Override
        public void run() {
            m.fileRead(t, env);
        }
    }

    static final class Title implements Runnable {
        final BluetensMusicTab m;
        final String id;

        Title(BluetensMusicTab m, String id) {
            this.m = m;
            this.id = id;
        }

        @Override
        public void run() {
            title(m, id);
        }
    }

    static final class Titled implements Runnable {
        final BluetensMusicTab m;
        final String id;
        final String title;

        Titled(BluetensMusicTab m, String id, String title) {
            this.m = m;
            this.id = id;
            this.title = title;
        }

        @Override
        public void run() {
            m.titled(id, title);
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
        final Uri uri;
        final String name;

        Toggle(BluetensMusicTab m, Uri uri, String name) {
            this.m = m;
            this.uri = uri;
            this.name = name;
        }

        @Override
        public void onClick(View view) {
            m.toggle(uri, name);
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
        final String name;

        Analyse(BluetensMusicTab m, Uri u, String name) {
            this.m = m;
            this.u = u;
            this.name = name;
        }

        @Override
        public void run() {
            work(m, u, name);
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
