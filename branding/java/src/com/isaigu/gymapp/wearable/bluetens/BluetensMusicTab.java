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
import android.widget.HorizontalScrollView;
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
    /** Parts of a playlist (≈ 30 s each — about 5 hours). */
    static final int MAX_FILES = 600;
    /**
     * A part: 30 s, ≈ 2–3 KB. The pad holds only two at a time — files {@code XMA} / {@code XMB} — and the next part is
     * sent while the one before plays (owner, Duo 3.0.12: a small memory, "1028: failure" when full; "a long training
     * cannot sit in the pad — small pieces, one after the other, during the training itself").
     */
    static final int PART_MS = 30000;
    /** A segment of the pad's own program: 2 minutes of an item, ≈ 10 KB at full detail. */
    static final int SEG_MS = 120000;
    /** After a segment: the pad goes on (faint) until the next one is started. */
    static final int TAIL_SEG_MS = 20000;
    /** Parts on every pad before ▶. */
    static final int PREFETCH = 2;
    /** After a part inside an item: the pad keeps going until the next part replaces it. */
    static final int TAIL_PART_MS = 8000;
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
        /** Learning heard nothing (or broke): not tried again by itself. */
        boolean learnFail;
        /** Its map came from the shared library (another tablet learned it). */
        boolean fromLibrary;
        /** Level and sensation per 20 ms ({@link BluetensLive#drive}) — what the pads get while it plays. */
        BluetensLive.Drive drive;
        /** Its groove (one bar looped by the pad) and the 8 loop files: variant × 4 + starting beat. */
        BluetensGroove groove;
        byte[][] gBytes;
        BluetensMusic.Result gView;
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
    /** Pad mac → failed uploads of this playlist; from 2 it waits for "Опитай пак" (no endless retries). */
    final Map<String, Integer> padFail = new HashMap<String, Integer>();
    final Map<String, Integer> tries = new HashMap<String, Integer>();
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
    TextView clockText;
    BluetensMusicStrip now;
    /** The impulses as the pads fire them, by the pad's clock (not the sound). */
    BluetensPulseView pulse;
    /** The trainer's own correction for the speaker (Bluetooth adds its delay), ms — on top of the measured one. */
    int speakerMs;
    TextView speakerText;
    /** The music's position a tick ago (a jump the watch did not make = the trainer moved it in YouTube). */
    int lastHeard = -1;
    long lastHeardAt, ourSeekAt;
    int tubeStopTicks;
    boolean correcting;
    long mediaStartedAt;

    // ---- the groove run: the pads loop the bar; XEMS only starts it on the music's beat
    boolean grooveOn, groovePending;
    int grooveGen, grooveBeat, grooveVar;
    long grooveStartNs, grooveStartAt;
    /** Each pad's strength over a stop of ours (pause, a move): it comes back with the next start. */
    final HashMap<String, Integer> keepStr = new HashMap<String, Integer>();
    LinearLayout readyRow;
    /** The playlist card the strip shows (preparing). */
    int selected;
    android.app.Dialog settingsDialog;
    final Map<String, android.graphics.Bitmap> thumbs = new HashMap<String, android.graphics.Bitmap>();
    XemsUi.Stepper sync;

    BluetensMusicTab(BluetensScreen.Page v) {
        this.v = v;
        app = v.a.getApplicationContext();
        prefs = v.prefs;
        speakerMs = prefs.getInt("bt_speaker_ms", 0);
        maps = new File(app.getFilesDir(), "xems_bluetens_maps");
        video = new BluetensVideo(this);
        feel = prefs.getInt("music_feel", BluetensMusic.FEEL_FULL);
        syncMs = 0;                                           // no manual sync: measured all the time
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

    /** Two slots on the pad, taking turns: part i plays from one while i + 1 goes into the other. */
    static String file(int i) {
        return i % 2 == 0 ? "XSA" : "XSB";
    }

    /** Part {@code i} (this content) is on that pad. */
    boolean onPad(BluetensShell sh, int i) {
        Part p = parts.get(i);
        return sh.has(p.file, p.bytes);
    }

    /** Send part {@code i} to a pad unless it is there or on its way; three tries, then ✗ and the log. */
    void sendPart(BluetensScreen.Pad pad, int i) {
        BluetensShell sh = pad.link.shell;
        if (i >= parts.size() || pad.link.state != BluetensLink.READY || onPad(sh, i) || sh.sending(parts.get(i).file)) {
            return;
        }
        Integer f = padFail.get(pad.link.mac);
        if (f != null && f >= 2) {
            return;
        }
        String key = pad.link.mac + "#" + i + "#" + BluetensShell.md5(parts.get(i).bytes);
        Integer n = tries.get(key);
        if (n != null && n >= 3) {
            padFail.put(pad.link.mac, 2);
            return;
        }
        tries.put(key, n != null ? n + 1 : 1);
        sh.upload(parts.get(i).file, parts.get(i).bytes);
    }

    // ------------------------------------------------------------------ the groove: one bar, looped by the pad itself

    /** Every item has a groove: the pads loop its bar; only a start goes to them while it plays. */
    boolean grooveMode() {
        if (order == null || order.isEmpty() || parts == null) {
            return false;
        }
        for (Track t : order) {
            if (t.groove == null || t.gBytes == null) {
                return false;
            }
        }
        return true;
    }

    static String gFile(int track, int variant, int rot) {
        return BluetensGroove.file(track % 2, variant, rot);
    }

    boolean grooveOnPad(BluetensShell sh, int track) {
        Track t = track < order.size() ? order.get(track) : null;
        if (t == null || t.gBytes == null) {
            return false;
        }
        for (int i = 0; i < 8; i++) {
            if (!sh.has(gFile(track, i / 4, i % 4), t.gBytes[i])) {
                return false;
            }
        }
        return true;
    }

    /** An item's 8 loop files (≈ 2 KB together) to a pad — before the session, or while the one before plays. */
    void sendGroove(BluetensScreen.Pad pad, int track) {
        Track t = track < order.size() ? order.get(track) : null;
        if (t == null || t.gBytes == null || pad.link.state != BluetensLink.READY) {
            return;
        }
        BluetensShell sh = pad.link.shell;
        for (int i = 0; i < 8; i++) {
            String f = gFile(track, i / 4, i % 4);
            if (!sh.has(f, t.gBytes[i]) && !sh.sending(f)) {
                sh.upload(f, t.gBytes[i]);
            }
        }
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
        if (parts == null || parts.isEmpty()) {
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
            if (grooveMode() ? !grooveOnPad(p.link.shell, 0) : !onPad(p.link.shell, 0)) {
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
                s += p.r.musicMs;
            }
            s += BluetensMusic.LEAD_MS;
        }
        return s;
    }


    String hint(boolean running) {
        if (learnTrack != null) {
            return tr("Уча клипа на тихо — междувременно сложи електродите на хората.",
                    "Learning the clip, silently — place the electrodes meanwhile.");
        }
        if (tube != null && tube.consent) {
            return tr("YouTube иска съгласие веднъж — приеми го в картината.", "YouTube asks for consent once — accept it in the picture.");
        }
        if (resuming) {
            return tr("Подготвям продължението…", "Preparing to go on…");
        }
        if (paused) {
            return tr("Пауза. Докосни лентата, за да превъртиш; ▶ Продължи — веднага оттам.",
                    "Paused. Touch the strip to move; ▶ Resume goes on from there at once.");
        }
        if (running) {
            if (aligning || mediaDue) {
                return tr("Пускам — музиката тръгва заедно с програмата на устройството…",
                        "Starting — the music starts with the pad's program…");
            }
            return tr("Синхронът се пази сам. Свалиш ли някого с −, това става неговият таван.",
                    "Sync keeps itself. Lower someone with − and that becomes their limit.");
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
        if (grooveMode()) {
            int n = 0;
            for (byte[] b : order.get(0).gBytes) {
                n += b.length;
            }
            return n;
        }
        return parts != null && !parts.isEmpty() ? parts.get(0).bytes.length : 0;
    }

    // ------------------------------------------------------------------ layout (inside the page's left card)

    // ------------------------------------------------------------------ the page (landscape: side by side, never a tall stack)

    /** The "Ритъм" page body: preparing (sources | playlist) or the session (stage | people). */
    void fillPage(LinearLayout body) {
        if (body == null) {
            return;                                           // not shown yet (show() fills it)
        }
        body.removeAllViews();
        status = null;
        prep = null;
        sync = null;
        learnText = null;
        clockText = null;
        syncBadge = null;
        strip = null;
        now = null;
        pulse = null;
        speakerText = null;
        library = MusicPlaylistStorage.load(v.a);
        if (v.running) {
            runLayout(body);
        } else {
            prepLayout(body);
        }
        renderInfo();
        headNow();
    }

    /** The page's own layout pieces: a card of a given width share. */
    LinearLayout pane(LinearLayout row, float weight, boolean first) {
        LinearLayout c = XemsUi.card(v.a);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, weight);
        if (!first) {
            lp.leftMargin = dp(16);
        }
        row.addView(c, lp);
        return c;
    }

    // ---- preparing: where the music comes from | what will play, and is everything ready

    void prepLayout(LinearLayout body) {
        LinearLayout row = XemsUi.horizontal(v.a);
        row.setGravity(Gravity.TOP);
        body.addView(row, XemsUi.matchWrap(v.a, 4));
        LinearLayout left = pane(row, 1f, true);
        LinearLayout right = pane(row, 1.3f, false);

        // LEFT — sources: YouTube first, the tablet second
        int src = prefs.getInt("music_src", 0);
        left.addView(XemsUi.segmented(v.a, new String[] {"▶  YouTube", tr("♪  От таблета", "♪  On the tablet")}, src,
                new Source(this)));
        if (learnTrack != null || (tube != null && tube.consent)) {
            left.addView(learnPanel(), XemsUi.matchWrap(v.a, 12));
        }
        if (src == 0) {
            TextView add = XemsUi.button(v.a, tr("＋  Постави линк от YouTube", "＋  Paste a YouTube link"), XemsUi.SECONDARY);
            add.setOnClickListener(new YtAdd(this));
            left.addView(add, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(52)));
            ((LinearLayout.LayoutParams) add.getLayoutParams()).topMargin = dp(12);
            if (ytItems.isEmpty()) {
                left.addView(XemsUi.text(v.a, tr("Копирай линка на клипа в YouTube и докосни бутона — останалото става само.",
                        "Copy the clip's link in YouTube and tap the button — the rest happens by itself."), 13,
                        XemsUi.MUTED, false), XemsUi.matchWrap(v.a, 10));
            }
            for (String[] it : ytItems) {
                left.addView(sourceRow(ytUri(it[0]), it[1].length() > 0 ? it[1] : "YouTube · " + it[0], it[0]),
                        XemsUi.matchWrap(v.a, 6));
            }
        } else {
            TextView add = XemsUi.button(v.a, tr("＋  Песен или клип от таблета", "＋  A song or clip from the tablet"),
                    XemsUi.SECONDARY);
            add.setOnClickListener(new Add(this));
            left.addView(add, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(52)));
            ((LinearLayout.LayoutParams) add.getLayoutParams()).topMargin = dp(12);
            for (MusicPlaylistEntry e : library) {
                left.addView(sourceRow(e.uri, e.name, ""), XemsUi.matchWrap(v.a, 6));
            }
        }
        if (tube != null && learnTrack == null && !tube.consent) {
            left.addView(tubeHost(false), new LinearLayout.LayoutParams(1, 1));   // the YouTube page stays alive
        }

        // RIGHT — the playlist, and is everything ready
        LinearLayout head = XemsUi.horizontal(v.a);
        head.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout ht = XemsUi.vertical(v.a);
        ht.addView(XemsUi.text(v.a, tr("Плейлист", "Playlist"), 20, XemsUi.TEXT, true));
        long ms = 0;
        for (Track t : order) {
            ms += t.song != null ? t.song.ms() : 0;
        }
        ht.addView(XemsUi.text(v.a, list.isEmpty() ? tr("докосни ＋ на записите отляво", "tap ＋ on the items on the left")
                : list.size() + tr(" записа", " items") + (ms > 0 ? String.format(Locale.ROOT, " · %d:%02d", ms / 60000,
                ms / 1000 % 60) : ""), 13, XemsUi.MUTED, false));
        head.addView(ht, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        TextView gear = XemsUi.iconButton(v.a, "⚙", XemsUi.SURFACE, XemsUi.TEXT, 48);
        gear.setOnClickListener(new Settings(this));
        head.addView(gear);
        right.addView(head);
        readyRow = XemsUi.horizontal(v.a);
        HorizontalScrollView rs = new HorizontalScrollView(v.a);
        rs.setHorizontalScrollBarEnabled(false);
        rs.addView(readyRow);
        right.addView(rs, XemsUi.matchWrap(v.a, 10));

        LinearLayout cards = XemsUi.horizontal(v.a);
        HorizontalScrollView cs = new HorizontalScrollView(v.a);
        cs.setHorizontalScrollBarEnabled(false);
        cs.addView(cards);
        right.addView(cs, XemsUi.matchWrap(v.a, 12));
        if (list.isEmpty()) {
            TextView empty = XemsUi.text(v.a, tr("Тук ще се подредят клиповете и песните — в реда, в който ще вървят.",
                    "Clips and songs line up here — in the order they will play."), 14, XemsUi.MUTED, false);
            empty.setGravity(Gravity.CENTER);
            empty.setPadding(dp(16), dp(16), dp(16), dp(16));
            empty.setBackground(XemsUi.rounded(XemsUi.SURFACE, dp(16), XemsUi.STROKE, dp(1)));
            cards.addView(empty, new LinearLayout.LayoutParams(dp(420), dp(170)));
        }
        for (int i = 0; i < list.size(); i++) {
            cards.addView(playCard(i), cardLp(i));
        }
        selected = Math.max(0, Math.min(selected, order.size() - 1));
        Track sel = order.isEmpty() ? null : order.get(selected);
        strip = new BluetensMusicStrip(v.a);
        strip.set(view(sel));
        LinearLayout.LayoutParams sl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(76));
        sl.topMargin = dp(14);
        right.addView(strip, sl);
        status = XemsUi.text(v.a, "", 12.5f, XemsUi.MUTED, false);
        right.addView(status, XemsUi.matchWrap(v.a, 6));
    }

    LinearLayout.LayoutParams cardLp(int i) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(184), ViewGroup.LayoutParams.WRAP_CONTENT);
        if (i > 0) {
            lp.leftMargin = dp(12);
        }
        return lp;
    }

    /** A source: picture, title, its state in one line, one big ＋ / ✓ (and ⋯ for YouTube). */
    View sourceRow(Uri uri, String name, String yt) {
        boolean in = list.contains(uri);
        Track t = tracks.get(uri.toString());
        int tint = yt.length() > 0 ? 0xFFEF4444 : BluetensMusicStrip.C_BASS;
        LinearLayout r = XemsUi.horizontal(v.a);
        r.setGravity(Gravity.CENTER_VERTICAL);
        r.setPadding(dp(8), dp(8), dp(8), dp(8));
        float rad = dp(14);
        r.setBackground(XemsUi.ripple(in ? XemsUi.rounded(XemsUi.alpha(tint, 0x1C), rad, XemsUi.alpha(tint, 0x99), dp(1.5f))
                : XemsUi.rounded(XemsUi.SURFACE, rad, 0, 0), tint, rad));
        r.setClickable(true);
        r.setOnClickListener(new Toggle(this, uri, name));
        XemsUi.pressable(r);
        r.addView(thumb(yt, t, dp(112), dp(63)), new LinearLayout.LayoutParams(dp(112), dp(63)));
        LinearLayout texts = XemsUi.vertical(v.a);
        TextView title = XemsUi.text(v.a, name, 15, XemsUi.TEXT, true);
        title.setMaxLines(2);
        title.setEllipsize(android.text.TextUtils.TruncateAt.END);
        texts.addView(title);
        String[] st = stateOf(uri, t, yt.length() > 0);
        TextView state = XemsUi.text(v.a, st[0], 12.5f, Integer.parseInt(st[1]), false);
        state.setSingleLine(true);
        texts.addView(state);
        LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        tl.leftMargin = dp(12);
        tl.rightMargin = dp(8);
        r.addView(texts, tl);
        TextView act = XemsUi.iconButton(v.a, in ? "✓" : "＋", in ? XemsUi.GO : XemsUi.CARD, in ? XemsUi.ON_ACCENT : XemsUi.TEXT, 48);
        act.setOnClickListener(new Toggle(this, uri, name));
        r.addView(act);
        if (yt.length() > 0) {
            TextView more = XemsUi.iconButton(v.a, "⋯", XemsUi.CARD, XemsUi.TEXT, 48);
            more.setOnClickListener(new More(this, yt));
            LinearLayout.LayoutParams ml = new LinearLayout.LayoutParams(dp(48), dp(48));
            ml.leftMargin = dp(8);
            r.addView(more, ml);
        }
        return r;
    }

    /** {text, colour} of an item's state: learning, ready (BPM · time), no map, unreadable. */
    String[] stateOf(Uri uri, Track t, boolean yt) {
        if (uri.equals(reading) || t == null) {
            return new String[] {tr("подготвям…", "preparing…"), String.valueOf(XemsUi.MUTED)};
        }
        if (learnTrack == t) {
            return new String[] {learnWaiting ? tr("зареждам за учене…", "loading to learn…")
                    : tr("уча · ", "learning · ") + Math.round(tube().learnShare() * 100) + " %", String.valueOf(XemsUi.ACCENT)};
        }
        if (t.failed) {
            return new String[] {tr("не се чете", "cannot be read"), String.valueOf(XemsUi.DANGER)};
        }
        if (t.song == null) {
            return new String[] {t.learnFail ? tr("не се чу — ⋯ → „Карта от файл“", "not heard — ⋯ → “Map from a file”")
                    : tr("ще го науча", "will be learned"), String.valueOf(XemsUi.AMBER)};
        }
        int s = t.song.ms() / 1000;
        String bpm = t.song.beat != null && t.song.beat.steady() ? Math.round(t.song.beat.bpm) + " BPM · " : "";
        return new String[] {"✓ " + bpm + String.format(Locale.ROOT, "%d:%02d", s / 60, s % 60)
                + (t.fromLibrary ? tr(" · от библиотеката", " · from the library") : ""), String.valueOf(XemsUi.GO_TEXT)};
    }

    /** A playlist card: picture with its number, title, BPM · time, state, ◀ ✕ ▶. */
    View playCard(int i) {
        Uri uri = list.get(i);
        Track t = tracks.get(uri.toString());
        boolean yt = "yt".equals(uri.getScheme());
        String name = t != null && t.name.length() > 0 ? t.name : yt ? ytName(uri.getSchemeSpecificPart()) : nameOf(uri);
        boolean sel = t != null && order.indexOf(t) == selected;
        LinearLayout c = XemsUi.vertical(v.a);
        c.setPadding(dp(8), dp(8), dp(8), dp(8));
        float rad = dp(16);
        c.setBackground(XemsUi.ripple(XemsUi.rounded(XemsUi.SURFACE, rad, sel ? XemsUi.ACCENT : XemsUi.STROKE,
                dp(sel ? 2 : 1)), XemsUi.ACCENT, rad));
        c.setClickable(true);
        c.setOnClickListener(new Select(this, t));
        XemsUi.pressable(c);
        FrameLayout pic = new FrameLayout(v.a);
        pic.addView(thumb(yt ? uri.getSchemeSpecificPart() : "", t, dp(168), dp(94)), new FrameLayout.LayoutParams(dp(168), dp(94)));
        TextView n = XemsUi.text(v.a, String.valueOf(i + 1), 14, XemsUi.ON_ACCENT, true);
        n.setGravity(Gravity.CENTER);
        n.setBackground(XemsUi.rounded(BluetensMusicStrip.C_BASS, dp(13), 0, 0));
        FrameLayout.LayoutParams nl = new FrameLayout.LayoutParams(dp(26), dp(26), Gravity.TOP | Gravity.START);
        nl.topMargin = dp(6);
        nl.leftMargin = dp(6);
        pic.addView(n, nl);
        c.addView(pic);
        TextView title = XemsUi.text(v.a, name, 14, XemsUi.TEXT, true);
        title.setMaxLines(2);
        title.setEllipsize(android.text.TextUtils.TruncateAt.END);
        c.addView(title, XemsUi.matchWrap(v.a, 8));
        String[] st = stateOf(uri, t, yt);
        TextView state = XemsUi.text(v.a, st[0], 12, Integer.parseInt(st[1]), true);
        state.setSingleLine(true);
        c.addView(state, XemsUi.matchWrap(v.a, 2));
        LinearLayout ctl = XemsUi.horizontal(v.a);
        ctl.setGravity(Gravity.CENTER);
        TextView l = XemsUi.iconButton(v.a, "◀", XemsUi.CARD, XemsUi.TEXT, 48);
        TextView x = XemsUi.iconButton(v.a, "✕", XemsUi.CARD, XemsUi.MUTED, 48);
        TextView r = XemsUi.iconButton(v.a, "▶", XemsUi.CARD, XemsUi.TEXT, 48);
        l.setOnClickListener(new Move(this, i, -1));
        r.setOnClickListener(new Move(this, i, +1));
        x.setOnClickListener(new Move(this, i, 0));
        l.setAlpha(i > 0 ? 1f : 0.3f);
        r.setAlpha(i + 1 < list.size() ? 1f : 0.3f);
        ctl.addView(l);
        LinearLayout.LayoutParams gap = new LinearLayout.LayoutParams(dp(48), dp(48));
        gap.leftMargin = dp(8);
        gap.rightMargin = dp(8);
        ctl.addView(x, gap);
        ctl.addView(r);
        c.addView(ctl, XemsUi.matchWrap(v.a, 8));
        return c;
    }

    /** The learning / consent panel: the YouTube picture with what happens over it. */
    View learnPanel() {
        LinearLayout box = XemsUi.vertical(v.a);
        box.addView(tubeHost(false), new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(190)));
        if (learnTrack == null) {
            box.addView(XemsUi.text(v.a, tr("YouTube иска съгласие веднъж — приеми го в картината.",
                    "YouTube asks for consent once — accept it in the picture."), 13.5f, XemsUi.AMBER, true),
                    XemsUi.matchWrap(v.a, 8));
            return box;
        }
        LinearLayout row = XemsUi.horizontal(v.a);
        row.setGravity(Gravity.CENTER_VERTICAL);
        learnText = XemsUi.text(v.a, "", 14, XemsUi.TEXT, true);
        row.addView(learnText, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        TextView snd = XemsUi.iconButton(v.a, learnSilent ? "🔇" : "🔈", XemsUi.SURFACE, XemsUi.TEXT, 48);
        snd.setOnClickListener(new LearnSound(this));
        row.addView(snd);
        TextView stop = XemsUi.iconButton(v.a, "✕", XemsUi.SURFACE, XemsUi.TEXT, 48);
        stop.setOnClickListener(new LearnStop(this));
        LinearLayout.LayoutParams sl = new LinearLayout.LayoutParams(dp(48), dp(48));
        sl.leftMargin = dp(8);
        row.addView(stop, sl);
        box.addView(row, XemsUi.matchWrap(v.a, 8));
        renderLearn();
        return box;
    }

    // ---- the session: the stage (what plays, big) | the people (everyone in sight)

    void runLayout(LinearLayout body) {
        LinearLayout row = XemsUi.horizontal(v.a);
        row.setGravity(Gravity.TOP);
        body.addView(row, XemsUi.matchWrap(v.a, 4));
        LinearLayout stage = pane(row, 1.65f, true);
        LinearLayout people = pane(row, 1f, false);
        Track cur = current();

        LinearLayout head = XemsUi.horizontal(v.a);
        head.setGravity(Gravity.CENTER_VERTICAL);
        TextView title = XemsUi.text(v.a, name(), 17, XemsUi.TEXT, true);
        title.setSingleLine(true);
        title.setEllipsize(android.text.TextUtils.TruncateAt.END);
        head.addView(title, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        syncBadge = XemsUi.text(v.a, "", 13, XemsUi.MUTED, true);
        syncBadge.setOnClickListener(new BluetensScreen.ShowLog(v));
        LinearLayout.LayoutParams bl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        bl.rightMargin = dp(12);
        head.addView(syncBadge, bl);
        clockText = XemsUi.text(v.a, "", 26, XemsUi.TEXT, true);
        head.addView(clockText);
        stage.addView(head);
        int h = dp(390);
        int pic = dp(282);                                    // a picture leaves room for the impulses under it
        if (cur != null && cur.yt.length() > 0) {
            stage.addView(tubeHost(true), new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, pic));
        } else if (cur != null && cur.video) {
            stage.addView(picture(), new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, pic));
        }
        if (tube != null && (cur == null || cur.yt.length() == 0)) {
            stage.addView(tubeHost(false), new LinearLayout.LayoutParams(1, 1));
        }
        boolean sound = cur == null || (!cur.video && cur.yt.length() == 0);
        // the impulses, by the pad's clock: a song gets them big (they are its picture), a clip under its picture
        pulse = new BluetensPulseView(v.a);
        pulse.set(view(cur));
        LinearLayout.LayoutParams nl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                sound ? h - dp(70) : h - pic - dp(12));
        nl.topMargin = dp(12);
        stage.addView(pulse, nl);
        strip = new BluetensMusicStrip(v.a);
        strip.set(view(cur));
        strip.seekable(new Seek(this));
        LinearLayout.LayoutParams sl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(58));
        sl.topMargin = dp(12);
        stage.addView(strip, sl);
        status = XemsUi.text(v.a, "", 12.5f, XemsUi.MUTED, false);
        stage.addView(status, XemsUi.matchWrap(v.a, 6));

        LinearLayout all = XemsUi.horizontal(v.a);
        all.setGravity(Gravity.CENTER_VERTICAL);
        all.setPadding(dp(12), dp(10), dp(10), dp(10));
        all.setBackground(XemsUi.rounded(XemsUi.alpha(XemsUi.ACCENT, 0x1A), dp(16), XemsUi.alpha(XemsUi.ACCENT, 0x66), dp(1)));
        LinearLayout at = XemsUi.vertical(v.a);
        at.addView(XemsUi.text(v.a, tr("Всички заедно", "Everyone"), 18, XemsUi.TEXT, true));
        at.addView(XemsUi.text(v.a, tr("всеки до своя 🔒", "each up to their 🔒"), 12, XemsUi.MUTED, false));
        all.addView(at, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        TextView minus = XemsUi.iconButton(v.a, "−", XemsUi.CARD, XemsUi.TEXT, 56);
        TextView plus = XemsUi.iconButton(v.a, "+", XemsUi.CARD, XemsUi.TEXT, 56);
        XemsUi.repeatOnHold(minus, new BluetensScreen.StepAll(v), -1);
        XemsUi.repeatOnHold(plus, new BluetensScreen.StepAll(v), +1);
        all.addView(minus);
        LinearLayout.LayoutParams pl = new LinearLayout.LayoutParams(dp(56), dp(56));
        pl.leftMargin = dp(10);
        all.addView(plus, pl);
        people.addView(all);
        if (v.pads.isEmpty()) {
            people.addView(XemsUi.text(v.a, tr("Няма свързани устройства.", "No pads linked."), 14, XemsUi.MUTED, false),
                    XemsUi.matchWrap(v.a, 12));
        }
        for (int i = 0; i < v.pads.size(); i++) {
            BluetensScreen.Pad p = v.pads.get(i);
            if (p.prow == null) {
                continue;
            }
            if (p.prow.getParent() instanceof ViewGroup) {
                ((ViewGroup) p.prow.getParent()).removeView(p.prow);
            }
            people.addView(p.prow, XemsUi.matchWrap(v.a, 10));
            v.renderPad(p, i);
        }
        people.addView(speakerRow(), XemsUi.matchWrap(v.a, 14));
    }

    /** The speaker's delay, by ear while it plays: − the sound comes earlier, + later; the pads never stop for it. */
    View speakerRow() {
        LinearLayout row = XemsUi.horizontal(v.a);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(12), dp(8), dp(10), dp(8));
        row.setBackground(XemsUi.rounded(XemsUi.SURFACE, dp(16), XemsUi.STROKE, dp(1)));
        LinearLayout col = XemsUi.vertical(v.a);
        col.addView(XemsUi.text(v.a, tr("🔈 Колонка", "🔈 Speaker"), 15, XemsUi.TEXT, true));
        speakerText = XemsUi.text(v.a, "", 12, XemsUi.MUTED, false);
        col.addView(speakerText);
        row.addView(col, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        TextView minus = XemsUi.iconButton(v.a, "−", XemsUi.CARD, XemsUi.TEXT, 48);
        TextView plus = XemsUi.iconButton(v.a, "+", XemsUi.CARD, XemsUi.TEXT, 48);
        XemsUi.repeatOnHold(minus, new Speaker(this), -1);
        XemsUi.repeatOnHold(plus, new Speaker(this), +1);
        row.addView(minus, new LinearLayout.LayoutParams(dp(48), dp(48)));
        LinearLayout.LayoutParams pl = new LinearLayout.LayoutParams(dp(48), dp(48));
        pl.leftMargin = dp(8);
        row.addView(plus, pl);
        renderSpeaker();
        return row;
    }

    void renderSpeaker() {
        if (speakerText == null) {
            return;
        }
        speakerText.setText(speakerMs == 0
                ? tr("0 мс · по слуха, без спиране", "0 ms · by ear, no stopping")
                : String.format(Locale.ROOT, tr("закъснение %+d мс · общо %d мс", "delay %+d ms · total %d ms"), speakerMs, audioLatency()));
    }

    /** ± 10 ms: the sound's delay; the watch moves the music to it smoothly (a little faster / slower). */
    void speakerStep(int dir) {
        speakerMs = Math.max(-300, Math.min(600, speakerMs + dir * 10));
        prefs.edit().putInt("bt_speaker_ms", speakerMs).apply();
        renderSpeaker();
        note(String.format(Locale.ROOT, "🔈 колонка %+d ms (общо %d ms)", speakerMs, audioLatency()));
    }

    /** The readiness line: every pad, the maps, the uploads — each a chip that says ✓ or what it waits for. */
    void renderReady() {
        if (readyRow == null || v.running) {
            return;
        }
        readyRow.removeAllViews();
        if (v.pads.isEmpty()) {
            readyChip(tr("Търся Bluetens…", "Looking for Bluetens…"), XemsUi.AMBER, null);
        }
        boolean failed = false;
        int up = 0, upAll = 0;
        for (int i = 0; i < v.pads.size(); i++) {
            BluetensScreen.Pad p = v.pads.get(i);
            boolean ok = p.link.state == BluetensLink.READY;
            Integer f = padFail.get(p.link.mac);
            boolean bad = f != null && f >= 2;
            failed |= bad;
            readyChip((i + 1) + " · " + p.name.getText() + (bad ? tr(" ✗ · дневник", " ✗ · log") : ok ? " ✓"
                    : tr(" · свързвам", " · linking")), bad ? XemsUi.DANGER : ok ? XemsUi.GO_TEXT : XemsUi.AMBER,
                    new Log(this));
            if (ok && parts != null) {
                upAll++;
                up += (grooveMode() ? grooveOnPad(p.link.shell, 0) : onPad(p.link.shell, 0)) ? 1 : 0;
            }
        }
        int maps = 0;
        for (Uri u : list) {
            Track t = tracks.get(u.toString());
            maps += t != null && t.song != null ? 1 : 0;
        }
        if (!list.isEmpty()) {
            readyChip(tr("Карти ", "Maps ") + maps + "/" + list.size() + (maps == list.size() ? " ✓" : ""),
                    maps == list.size() ? XemsUi.GO_TEXT : XemsUi.AMBER, null);
        }
        if (upAll > 0) {
            readyChip(up >= upAll ? tr("В устройствата ✓", "On the pads ✓") : (failed ? tr("В устройствата ✗ ", "On the pads ✗ ")
                    : tr("В устройствата ", "On the pads ")) + up + "/" + upAll, up >= upAll ? XemsUi.GO_TEXT
                    : failed ? XemsUi.DANGER : XemsUi.AMBER, new Log(this));
        }
        Track first = order.isEmpty() ? null : order.get(0);
        if (first != null && first.yt.length() > 0) {
            boolean r = tube().ready(first.yt);
            readyChip(r ? tr("YouTube ✓", "YouTube ✓") : tr("YouTube зарежда · виж", "YouTube loading · look"),
                    r ? XemsUi.GO_TEXT : XemsUi.AMBER, new ShowTube(this));
        }
    }

    void readyChip(String text, int color, View.OnClickListener click) {
        TextView c = XemsUi.text(v.a, text, 13, color, true);
        if (click != null) {
            c.setOnClickListener(click);
            XemsUi.pressable(c);
        }
        c.setPadding(dp(12), dp(6), dp(12), dp(6));
        c.setBackground(XemsUi.rounded(XemsUi.alpha(color, 0x1F), dp(14), XemsUi.alpha(color, 0x66), dp(1)));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        if (readyRow.getChildCount() > 0) {
            lp.leftMargin = dp(8);
        }
        readyRow.addView(c, lp);
    }

    /** The picture of a YouTube item, or the page kept alive (1 px); ⛶ on the big one. */
    View tubeHost(boolean big) {
        FrameLayout f = new FrameLayout(v.a);
        f.setBackground(XemsUi.rounded(0xFF000000, dp(14), 0, 0));
        tube().attach(f, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));
        if (big) {
            TextView full = XemsUi.iconButton(v.a, "⛶", 0x99000000, XemsUi.TEXT, 48);
            full.setOnClickListener(new Full(this));
            FrameLayout.LayoutParams bl = new FrameLayout.LayoutParams(dp(48), dp(48), Gravity.TOP | Gravity.END);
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
        TextView big = XemsUi.iconButton(v.a, "⛶", 0x99000000, XemsUi.TEXT, 48);
        big.setOnClickListener(new Full(this));
        FrameLayout.LayoutParams bl = new FrameLayout.LayoutParams(dp(48), dp(48), Gravity.TOP | Gravity.END);
        bl.topMargin = dp(8);
        bl.rightMargin = dp(8);
        f.addView(big, bl);
        return f;
    }

    /** A picture for an item: YouTube's own thumbnail (kept on the tablet), else a tinted ♪ / ▶ tile. */
    View thumb(String yt, Track t, int w, int h) {
        android.widget.ImageView iv = new android.widget.ImageView(v.a);
        iv.setScaleType(android.widget.ImageView.ScaleType.CENTER_CROP);
        iv.setBackground(XemsUi.rounded(yt.length() > 0 ? 0xFF1A1A1A : XemsUi.alpha(BluetensMusicStrip.C_BASS, 0x33), dp(10), 0, 0));
        iv.setClipToOutline(true);
        if (yt.length() > 0) {
            android.graphics.Bitmap b = thumbs.get(yt);
            if (b != null) {
                iv.setImageBitmap(b);
            } else {
                iv.setTag(yt);
                Thread th = new Thread(new Thumb(this, yt, iv), "xems-yt-thumb");
                th.setDaemon(true);
                th.start();
            }
            return iv;
        }
        FrameLayout f = new FrameLayout(v.a);
        f.setBackground(XemsUi.rounded(XemsUi.alpha(BluetensMusicStrip.C_BASS, 0x33), dp(10), 0, 0));
        TextView g = XemsUi.text(v.a, t != null && t.video ? "▶" : "♪", Math.max(18, h / 3f / v.a.getResources().getDisplayMetrics().density),
                BluetensMusicStrip.C_BASS, true);
        g.setGravity(Gravity.CENTER);
        f.addView(g, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        return f;
    }

    /** Background: the thumbnail from the tablet, or from YouTube's image server (then kept). */
    static void loadThumb(BluetensMusicTab m, String id, android.widget.ImageView iv) {
        android.graphics.Bitmap b = null;
        File f = new File(m.maps, "thumb_" + id + ".jpg");
        try {
            if (!f.isFile()) {
                HttpURLConnection c = (HttpURLConnection) new URL("https://i.ytimg.com/vi/" + id + "/mqdefault.jpg").openConnection();
                c.setConnectTimeout(6000);
                c.setReadTimeout(6000);
                InputStream in = c.getInputStream();
                m.maps.mkdirs();
                java.io.FileOutputStream o = new java.io.FileOutputStream(f);
                byte[] buf = new byte[8192];
                int n;
                while ((n = in.read(buf)) > 0) {
                    o.write(buf, 0, n);
                }
                o.close();
                in.close();
            }
            b = android.graphics.BitmapFactory.decodeFile(f.getPath());
        } catch (Throwable ignored) {
        }
        m.main.post(new Thumbed(m, id, iv, b));
    }

    void thumbed(String id, android.widget.ImageView iv, android.graphics.Bitmap b) {
        if (b == null) {
            return;
        }
        thumbs.put(id, b);
        if (id.equals(iv.getTag())) {
            iv.setImageBitmap(b);
        }
    }

    // ---- what the pads said, and the YouTube page itself — for when something does not go

    /** Every pad's conversation (→ sent, ← heard, ⌛ no answer), copyable; "Опитай пак" clears the failures. */
    void logDialog() {
        android.app.Dialog d = new android.app.Dialog(v.a);
        d.requestWindowFeature(android.view.Window.FEATURE_NO_TITLE);
        LinearLayout c = XemsUi.card(v.a);
        c.setPadding(dp(20), dp(18), dp(20), dp(18));
        c.addView(XemsUi.text(v.a, tr("Какво казват устройствата", "What the pads say"), 18, XemsUi.TEXT, true));
        StringBuilder s = new StringBuilder();
        for (int i = 0; i < v.pads.size(); i++) {
            BluetensScreen.Pad p = v.pads.get(i);
            BluetensShell sh = p.link.shell;
            s.append("== ").append(i + 1).append(" · ").append(p.name.getText()).append(" · ").append(p.link.mac)
                    .append(" · v").append(sh.version).append(sh.v2 ? " (v2)" : "").append(" · файлове ")
                    .append(sh.filesDone).append('/').append(parts != null ? parts.size() : 0).append('\n');
            for (String l : sh.log) {
                s.append(l).append('\n');
            }
            s.append('\n');
        }
        if (parts != null) {
            s.append("== части: ");
            for (Part p : parts) {
                s.append(p.file).append(' ').append(p.bytes.length).append(" B  ");
            }
            s.append('\n');
        }
        String text = s.toString();
        TextView log = XemsUi.text(v.a, text, 11.5f, XemsUi.MUTED, false);
        log.setTypeface(android.graphics.Typeface.MONOSPACE);
        log.setTextIsSelectable(true);
        android.widget.ScrollView sv = new android.widget.ScrollView(v.a);
        sv.addView(log);
        c.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                (int) (v.a.getResources().getDisplayMetrics().heightPixels * 0.55f)));
        LinearLayout row = XemsUi.horizontal(v.a);
        TextView copy = XemsUi.button(v.a, tr("Копирай", "Copy"), XemsUi.SECONDARY);
        copy.setOnClickListener(new CopyLog(this, text));
        TextView again = XemsUi.button(v.a, tr("Опитай пак", "Try again"), XemsUi.PRIMARY);
        again.setOnClickListener(new Retry(this, d));
        row.addView(copy, new LinearLayout.LayoutParams(0, dp(52), 1f));
        LinearLayout.LayoutParams al = new LinearLayout.LayoutParams(0, dp(52), 1f);
        al.leftMargin = dp(12);
        row.addView(again, al);
        c.addView(row, XemsUi.matchWrap(v.a, 14));
        d.setContentView(c);
        android.view.Window w = d.getWindow();
        if (w != null) {
            w.setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(0));
            w.setLayout((int) (v.a.getResources().getDisplayMetrics().widthPixels * 0.8f), ViewGroup.LayoutParams.WRAP_CONTENT);
        }
        d.show();
    }

    String partsInfo() {
        StringBuilder s = new StringBuilder();
        if (parts != null) {
            s.append("== части: ");
            for (Part p : parts) {
                s.append(p.file).append(' ').append(p.bytes.length).append(" B  ");
            }
            s.append('\n');
        }
        if (tube != null) {
            s.append(tube.diag()).append('\n');
        }
        return s.toString();
    }

    void copyLog(String text) {
        try {
            ClipboardManager cm = (ClipboardManager) v.a.getSystemService(Context.CLIPBOARD_SERVICE);
            cm.setPrimaryClip(ClipData.newPlainText("XEMS Bluetens", text));
            v.hintText = tr("✓ Копирано — изпрати го.", "✓ Copied — send it.");
            v.render();
        } catch (Throwable ignored) {
        }
    }

    void retry() {
        padFail.clear();
        tries.clear();
        padHas.clear();
        v.hintText = null;
        v.render();
    }

    /** The YouTube page as it is now (consent, an error, the clip), full screen; back puts it away. */
    void showTube() {
        if (tube == null) {
            return;
        }
        android.app.Dialog d = new android.app.Dialog(v.a, android.R.style.Theme_Black_NoTitleBar_Fullscreen);
        FrameLayout root = new FrameLayout(v.a);
        tube.attach(root, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        TextView x = XemsUi.iconButton(v.a, "✕", 0x99000000, XemsUi.TEXT, 52);
        x.setOnClickListener(new Close(d));
        FrameLayout.LayoutParams xl = new FrameLayout.LayoutParams(dp(52), dp(52), Gravity.TOP | Gravity.END);
        xl.topMargin = dp(12);
        xl.rightMargin = dp(12);
        root.addView(x, xl);
        d.setContentView(root);
        d.setOnDismissListener(new TubeBack(this));
        d.show();
    }

    // ---- ⚙: the rare settings (how it feels, sound against the body), each with a word why

    void settings() {
        android.app.Dialog d = new android.app.Dialog(v.a);
        settingsDialog = d;
        d.requestWindowFeature(android.view.Window.FEATURE_NO_TITLE);
        LinearLayout c = XemsUi.card(v.a);
        c.setPadding(dp(22), dp(20), dp(22), dp(20));
        c.addView(XemsUi.text(v.a, tr("Усещане", "Feel"), 18, XemsUi.TEXT, true));
        c.addView(XemsUi.segmented(v.a, new String[] {tr("Само ударите", "Beats only"), tr("Цялата музика", "The whole music")},
                feel, new Feel(this)), XemsUi.matchWrap(v.a, 10));
        c.addView(XemsUi.text(v.a, tr("„Цялата музика“ добавя и мелодията между ударите — по-бързо и по-леко при светъл звук, "
                + "по-бавно и по-дълбоко при тъмен.", "“The whole music” adds the melody between the hits."), 12.5f, XemsUi.MUTED,
                false), XemsUi.matchWrap(v.a, 6));
        c.addView(XemsUi.text(v.a, tr("Синхронът се нагласява сам през цялото време: мери колко бързо отговаря всяко "
                + "устройство и колко закъснява звукът на таблета или колоната.", "Sync adjusts itself all the time: each "
                + "pad's answer time and the sound's delay are measured."), 12.5f, XemsUi.MUTED, false),
                XemsUi.matchWrap(v.a, 16));
        TextView ok = XemsUi.button(v.a, tr("Готово", "Done"), XemsUi.PRIMARY);
        ok.setOnClickListener(new Close(d));
        c.addView(ok, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(52)));
        ((LinearLayout.LayoutParams) ok.getLayoutParams()).topMargin = dp(18);
        d.setContentView(c);
        android.view.Window w = d.getWindow();
        if (w != null) {
            w.setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(0));
            w.setLayout(Math.min(dp(560), (int) (v.a.getResources().getDisplayMetrics().widthPixels * 0.9f)),
                    ViewGroup.LayoutParams.WRAP_CONTENT);
        }
        renderInfo();
        d.show();
    }

    void more(String id, View anchor) {
        android.widget.PopupMenu pm = new android.widget.PopupMenu(v.a, anchor);
        pm.getMenu().add(0, 1, 0, tr("🎧  Научи отново", "🎧  Learn again"));
        pm.getMenu().add(0, 2, 1, tr("📁  Карта от файл", "📁  Map from a file"));
        pm.getMenu().add(0, 3, 2, tr("✕  Махни от списъка", "✕  Remove from the list"));
        pm.setOnMenuItemClickListener(new MoreItem(this, id));
        pm.show();
    }

    void moreItem(String id, int item) {
        if (item == 1) {
            Track t = tracks.get(ytUri(id).toString());
            if (t != null) {
                t.learnFail = false;
            }
            learn(id);
        } else if (item == 2) {
            fromFile(id);
        } else if (item == 3) {
            ytForget(id);
        }
    }

    void move(int i, int dir) {
        if (v.running || i < 0 || i >= list.size()) {
            return;
        }
        if (dir == 0) {
            list.remove(i);
        } else {
            int j = i + dir;
            if (j < 0 || j >= list.size()) {
                return;
            }
            Uri u = list.remove(i);
            list.add(j, u);
        }
        changed();
    }

    void select(Track t) {
        if (t == null) {
            return;
        }
        int i = order.indexOf(t);
        if (i >= 0) {
            selected = i;
            v.fillPrograms();
        }
    }

    void source(int i) {
        prefs.edit().putInt("music_src", i).apply();
        v.fillPrograms();
    }

    /** Learn the first YouTube item that has no map yet, by itself (nothing to ask: it is needed). */
    void autoLearn() {
        if (v.running || learnTrack != null || v.closed || (tube != null && tube.consent)) {
            return;
        }
        for (Uri u : list) {
            Track t = tracks.get(u.toString());
            if (t != null && t.yt.length() > 0 && t.song == null && !t.failed && !t.learnFail) {
                learn(t.yt);
                return;
            }
        }
    }

    void renderInfo() {
        renderReady();
        if (sync != null) {
            sync.set((syncMs > 0 ? "+" : "") + syncMs + tr(" мс", " ms"), syncMs == 0 ? tr("заедно", "together")
                    : syncMs > 0 ? tr("звукът по-късно", "sound later") : tr("звукът по-рано", "sound earlier"));
        }
        if (status == null) {
            return;
        }
        Track t = v.running ? current() : order.isEmpty() ? null : order.get(Math.max(0, Math.min(selected, order.size() - 1)));
        BluetensMusic.Result r = view(t);
        String s;
        if ((reading != null || building) && parts == null) {
            s = tr("Превръщам записите в импулси…", "Turning the items into impulses…");
        } else if (r == null) {
            s = "";
        } else {
            s = (t.song.beat != null && t.song.beat.steady() ? String.format(Locale.ROOT, tr("Ритъм %d BPM · ",
                    "Beat %d BPM · "), Math.round(t.song.beat.bpm)) : "") + r.perMinute + tr(" удара в минута", " hits a minute");
        }
        status.setText(s.length() == 0 ? s : legend(s));
    }

    /** The strip's colours as a key (bass / punch / tingle) after the line. */
    CharSequence legend(String s) {
        android.text.SpannableStringBuilder b = new android.text.SpannableStringBuilder(s + "     ");
        String[] w = {tr("● бас 50 Hz (дълбоко)", "● bass 50 Hz (deep)"), tr("● удари 100 Hz", "● punch 100 Hz"),
                tr("● високи 1 kHz (леко)", "● highs 1 kHz (light)")};
        int[] c = {BluetensMusicStrip.C_BASS, BluetensMusicStrip.C_MID, BluetensMusicStrip.C_HIGH};
        for (int i = 0; i < 3; i++) {
            int at = b.length();
            b.append(w[i]).append("   ");
            b.setSpan(new android.text.style.ForegroundColorSpan(c[i]), at, at + 1, 0);
        }
        return b;
    }

    /** The session clock on the stage (time left of the whole playlist). */
    void renderClock() {
        if (clockText == null) {
            return;
        }
        if (paused) {
            return;                                           // the clock stands while paused
        }
        long left = Math.max(0, Math.min(v.lengthMs, v.lengthMs - (System.currentTimeMillis() - v.startedAt)));
        long s = (left + 999) / 1000;
        String t = String.format(Locale.ROOT, "%d:%02d", s / 60, s % 60);
        if (!t.contentEquals(clockText.getText())) {
            clockText.setText(t);
        }
    }

    BluetensMusic.Result view(Track t) {
        if (t == null || parts == null || t.song == null) {
            return null;
        }
        if (grooveMode() && t.gView != null) {
            return t.gView;                                   // the impulses as the pads' loop gives them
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
            s = tr("Уча клипа · ", "Learning · ") + pct + " % · " + tube().learnRate + "×" + (learnSilent ? tr(" без звук", " silent") : "");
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
        if ("redo".equals(why) && learnTrack != null && tube != null) {
            learnWaiting = false;
            tube.load(id);
            tube.seek(0);
            tube.learn(id, learnSilent, 2);                    // the tablet lost sound at 3×: 2× is safe
            v.fillPrograms();
            return;
        }
        Track t = learnTrack;
        learnTrack = null;
        learnWaiting = false;
        if (env == null || t == null) {
            if (t != null) {
                t.learnFail = true;
            }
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
        autoLearn();                                          // the next one without a map, if any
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
            if (t.yt.length() > 0) {                          // for every tablet: the next one gets it at once
                Thread th = new Thread(new ShareMap(t.yt, maps, BluetensMaps.key(t.uri.toString())), "xems-map-share");
                th.setDaemon(true);
                th.start();
            }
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
            if (map == null && yt && BluetensMapShare.fetch(t.yt, m.maps, key)) {
                map = BluetensMaps.load(m.maps, key);         // another tablet learned it: here in a second
                t.fromLibrary = true;
            }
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
        } catch (java.io.IOException e) {
            t.failed = !yt;                                   // a file Android cannot read: "не се чете" on its row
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
        if (reading == null) {
            autoLearn();
        }
        if (!v.running) {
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

    /**
     * Each item rendered into the pad's own program — its hits, frequencies and widths inside, to the millisecond —
     * in segments of ≤ {@link #SEG_MS} (≈ 10 KB). The first segment of the playlist opens with the lead-in, every
     * other with {@link #PRE_MS}; each ends in a tail so the pad keeps going until the next one starts.
     */
    static void build(BluetensMusicTab m, int tok, List<Track> ts, int feel) {
        List<Part> out = new ArrayList<Part>();
        boolean cut = false;
        try {
            for (int ti = 0; ti < ts.size() && !cut; ti++) {
                BluetensMusic.Song s = ts.get(ti).song;
                int ms = s.ms();
                for (int from = 0; from < ms; ) {
                    if (out.size() >= MAX_FILES) {
                        cut = true;
                        break;
                    }
                    int to = from + SEG_MS >= ms - SEG_MS / 4 ? ms : from + SEG_MS;      // no tiny last segment
                    BluetensMusic.Frame f = out.isEmpty() ? new BluetensMusic.Frame(BluetensMusic.LEAD_MS, 0, TAIL_SEG_MS)
                            : new BluetensMusic.Frame(0, PRE_MS, TAIL_SEG_MS);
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
        for (Track t : ts) {
            try {
                BluetensGroove g = BluetensGroove.of(t.song, feel);
                if (g != null) {
                    byte[][] b = new byte[8][];
                    for (int v = 0; v < 2; v++) {
                        for (int rot = 0; rot < 4; rot++) {
                            b[v * 4 + rot] = BluetensShell.ascii(g.lok(v, rot).build());
                        }
                    }
                    t.gBytes = b;
                    t.gView = g.view(t.song.ms());
                }
                t.groove = g;
            } catch (Throwable e) {
                t.groove = null;
                XemsGuard.report("BluetensGroove", e);
            }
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
            sig.append(p.r.text.hashCode()).append(',');
        }
        padFail.clear();
        tries.clear();
        parts = out;
        signature = sig.toString();
        if (!v.running) {
            v.fillPrograms();
        }
        v.render();
    }

    /** Not running: the first segment goes to every linked pad; a YouTube first item is loaded (called on render). */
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
            if (grooveMode()) {
                sendGroove(p, 0);
            } else {
                sendPart(p, 0);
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

    // ------------------------------------------------------------------ run — the pad is the clock, the music follows it

    /**
     * Owner, 2026-12-02 (log of 1.1.614): every hit came after a {@code >ssta} — the pad restarted its program 1–2× a
     * second — and the live strength could not carry the frequencies. Now each item is the pad's own program
     * (frequencies and hits inside, to the millisecond), started once per 2-minute segment. The pad is the clock:
     * every {@link #WATCH_MS} the heard music is compared with where the pad's program is, and the music is
     * nudged — speed ±4 % for small drifts, a jump for a stutter, a fresh start from there for a seek or a long stall.
     * Nothing to set by hand.
     */
    static final int WATCH_MS = 50;
    /** Within this the music only changes speed; beyond it jumps; beyond {@link #RESYNC_MS} the pad starts again there. */
    static final int NUDGE_MS = 300, RESYNC_MS = 1500;
    static final String RESYNC_FILE = "XSR";

    /** The segment the pads play, and how its program maps onto the item: song ms at program ms {@code songStart}. */
    int seg;
    int segFrom;
    int segSongStart;
    /** The pad's program time 0 (System.nanoTime), from the first pad's confirmed start minus half a round trip. */
    long padNs;
    int seenStarts = -1;
    /** What the next confirmed start means: item ms {@code alignFrom} at program ms {@code alignSongStart}. */
    int alignFrom, alignSongStart;
    boolean aligning;
    /** The media starts when the pad's program reaches the song: once per start. */
    boolean mediaDue;
    boolean resyncing;
    int switchedTo = -1;
    float rateNow = 1f;
    long lastNote;
    static int localLatency = -1;

    // ---- the automatic check (BluetensSyncCheck): the pad's own clock, and the map against the real sound
    final BluetensSyncCheck heardCheck = new BluetensSyncCheck();
    final BluetensSyncCheck.Clock padClock = new BluetensSyncCheck.Clock();
    int clockSeq = -1;
    long nextStatAt, nextHearAt;
    boolean clockWarned;
    int clockFixMs;                                           // the last correction from the pad's clock
    /** Map time − clip time, ms (from the live sound; 0 until measured), and its recent estimates. */
    int mapDelta;
    final ArrayList<Float> lags = new ArrayList<Float>();
    /** The verdict on the stage: 0 checking · 1 in sync · 2 correcting; and how close, ms. */
    int syncState;
    int syncErr;
    TextView syncBadge;

    void note(String s) {
        for (BluetensScreen.Pad p : v.pads) {
            if (p.link.shell.running) {
                p.link.shell.note(s);
            }
        }
    }

    BluetensShell primary() {
        for (BluetensScreen.Pad p : v.pads) {
            if (p.link.state == BluetensLink.READY && p.link.shell.running) {
                return p.link.shell;
            }
        }
        return null;
    }

    int rtt() {
        int rtt = 0, n = 0;
        for (BluetensScreen.Pad p : v.pads) {
            if (p.link.shell.running) {
                rtt += p.link.shell.rttMs;
                n++;
            }
        }
        return n > 0 ? rtt / n : 80;
    }

    /** ▶: the first segment (on every pad already) starts; the music follows the pad's start. */
    void go() {
        if (!ready()) {
            return;
        }
        v.hintText = null;
        v.lengthMs = totalMs();
        v.finished = false;
        if (grooveMode()) {
            v.beginMusic();                                    // the music starts now; the pads join on its beat
            return;
        }
        seg = 0;
        expect(0, parts.get(0).r.songStartMs);
        for (BluetensScreen.Pad p : v.pads) {
            if (p.link.state == BluetensLink.READY) {
                p.link.shell.quietStr = false;
                p.link.shell.start(parts.get(0).file, parts.get(0).bytes);
            }
        }
        v.render();
    }

    /** The next confirmed program start means: item ms {@code from} at program ms {@code songStart}. */
    void expect(int from, int songStart) {
        alignFrom = from;
        alignSongStart = songStart;
        aligning = true;
        mediaDue = true;
        BluetensShell sh = primary();
        seenStarts = sh != null ? sh.starts : -1;
    }

    void started() {
        padStartAt = SystemClock.elapsedRealtime();
        song = 0;
        playing = false;
        paused = false;
        resyncing = false;
        strongest.clear();
        int tok = ++token;
        for (BluetensScreen.Pad p : v.pads) {
            int last = prefs.getInt("music_str_" + p.link.mac, 0);
            int target = last > 1 ? Math.max(1, Math.round(last * RAMP_SHARE)) : 0;
            if (p.ceiling > 0) {
                target = Math.min(target, p.ceiling);
            }
            p.rampTo = target;
        }
        main.postDelayed(new Ramp(this, tok), 250);
        if (order.isEmpty()) {
            return;
        }
        player = BluetensMedia.open(this, order.get(0));
        surfaceChanged();
        if (grooveMode()) {
            mediaDue = true;
            grooveOn = false;
            groovePending = false;
            grooveGen++;
            keepStr.clear();
            for (BluetensScreen.Pad p : v.pads) {
                if (p.rampTo > 1) {
                    keepStr.put(p.link.mac, p.rampTo);         // the first start brings them to their usual share
                }
            }
            Track t0 = order.get(0);
            note("🥁 такт: " + t0.groove.describe());
            for (BluetensScreen.Pad p : v.pads) {
                if (order.size() > 1) {
                    sendGroove(p, 1);
                }
            }
        }
        seenStarts = -1;                                     // this very start counts
        main.postDelayed(new Watch(this, tok), 20);
        v.fillPrograms();
    }

    void surfaceChanged() {
        if (player != null) {
            player.surface(video.current());
            video.fitAll();
        }
    }

    /** Where the pad's program is in the item now, ms (−1 before a confirmed start). */
    int padSongMs() {
        if (padNs == 0) {
            return -1;
        }
        return segFrom + (int) ((System.nanoTime() - padNs) / 1000000L) - segSongStart;
    }

    /** What the ears hear of the item now, ms. */
    int heardMs() {
        return player.position() - audioLatency();
    }

    void watch() {
        if (!v.running) {
            return;
        }
        if (grooveMode()) {
            grooveWatch();
            return;
        }
        int tok = token;
        BluetensShell sh = primary();
        // a confirmed start: the pad's clock is set from it
        if (sh != null && aligning && sh.starts != seenStarts && sh.startedNs != 0) {
            seenStarts = sh.starts;
            aligning = false;
            padNs = sh.startedNs - rtt() / 2 * 1000000L;
            segFrom = alignFrom;
            segSongStart = alignSongStart;
            padClock.reset();
            clockSeq = sh.statSeq;
            clockWarned = false;
            note(String.format(Locale.ROOT, "⏱ програмата тръгна: %.2f s от записа при %d ms в нея (rtt %d)",
                    segFrom / 1000.0, segSongStart, rtt()));
        }
        if (player != null && !aligning && mediaDue && !resyncing) {
            // the music begins where the pad's program reaches it
            int until = segSongStart - (int) ((System.nanoTime() - padNs) / 1000000L) - audioLatency() - player.startLatency();
            if (until <= WATCH_MS / 2 && player.ready()) {
                mediaDue = false;
                try {
                    if (Math.abs(player.position() - segFrom) > 60) {
                        player.seekTo(segFrom);
                    }
                    player.start();
                    mediaStartedAt = SystemClock.elapsedRealtime();
                    playing = true;
                } catch (Throwable e) {
                    XemsGuard.report("BluetensMusic.start", e);
                }
            }
        }
        // the trainer in YouTube itself: paused there → the pads pause; played there while paused → on from there
        if (player instanceof BluetensMedia.Tube && tube != null && !resyncing) {
            boolean ownStart = SystemClock.elapsedRealtime() - tube.playAsked < 1500;
            if (paused && tube.state == BluetensTube.S_PLAYING && !ownStart) {
                note("▶ пуснато в YouTube — програмата продължава оттам");
                resume();
            } else if (playing && !paused && !mediaDue && !ownStart && tube.state == BluetensTube.S_READY) {
                if (++tubeStopTicks >= 3) {
                    tubeStopTicks = 0;
                    note("⏸ пауза в YouTube — падовете спират");
                    pause();
                }
            } else {
                tubeStopTicks = 0;
            }
        }
        boolean on = player != null && playing && !paused && !resyncing && !mediaDue && player.playing();
        if (!on) {
            lastHeard = -1;
        }
        if (on) {
            int pad = padSongMs();
            int heard = heardMs();
            long nowJ = SystemClock.elapsedRealtime();
            if (lastHeard >= 0 && nowJ - ourSeekAt > 800 && nowJ - mediaStartedAt > 1500) {
                float expect = lastHeard + (nowJ - lastHeardAt) * rateNow;
                if (Math.abs(heard - expect) > 450) {           // moved by hand (YouTube's bar, a double tap)
                    note(String.format(Locale.ROOT, "⇆ преместено на %.2f s — програмата оттам", heard / 1000.0));
                    lastHeard = -1;
                    resync(Math.max(0, heard));                // its own watch starts when the program is on the pads
                    return;
                }
            }
            lastHeard = heard;
            lastHeardAt = nowJ;
            checkClock(sh, pad);
            checkSound(heard);
            int e = heard + mapDelta - pad;                   // > 0: the music is ahead of the pad
            syncErr = e;
            syncState = Math.abs(e) <= 40 && padClock.samples >= 6 ? 1 : Math.abs(e) > 40 ? 2 : 0;
            if (Math.abs(e) > RESYNC_MS) {
                note(String.format(Locale.ROOT, "↻ разлика %d ms (превъртане / засичане) — програмата отново от %.2f s", e,
                        heard / 1000.0));
                resync(Math.max(0, heard));
            } else if (Math.abs(e) > NUDGE_MS) {
                try {
                    ourSeekAt = SystemClock.elapsedRealtime();
                    player.seekTo(player.position() - e);     // a stutter: the music jumps to the pad
                } catch (Throwable ignored) {
                }
                note(String.format(Locale.ROOT, "⇥ разлика %d ms — музиката скача при програмата", e));
            } else {
                correcting = correcting ? Math.abs(e) > 6 : Math.abs(e) > 15;
                float r = !correcting ? 1f : 1f - Math.max(-0.04f, Math.min(0.04f, e / 2500f));
                if (Math.abs(r - rateNow) > 0.004f) {
                    rateNow = r;
                    player.rate(r);
                }
            }
            long nowW = SystemClock.elapsedRealtime();
            if (nowW - lastNote >= 2000) {
                lastNote = nowW;
                note(String.format(Locale.ROOT, "♪ звук %.2f s · програма %.2f s · разлика %+d ms · скорост %.3f · rtt %d · звук %d"
                        + " · часовник на пада ±%d ms (%d отг.) · карта %+d ms",
                        heard / 1000.0, pad / 1000.0, e, rateNow, rtt(), audioLatency(),
                        padClock.samples > 0 ? padClock.widthMs() / 2 : -1, padClock.samples, mapDelta));
            }
            // the next segment: on every pad while this one plays, started where its music begins
            Part cur = seg < parts.size() ? parts.get(seg) : null;
            int nx = seg + 1;
            if (cur != null && nx < parts.size()) {
                for (BluetensScreen.Pad p : v.pads) {
                    if (p.link.shell.running) {
                        sendPart(p, nx);
                    }
                }
                Part np = parts.get(nx);
                if (np.track == cur.track && switchedTo != nx && nextReady(nx)
                        && pad >= cur.toMs - np.r.songStartMs - rtt() / 2) {
                    switchedTo = nx;
                    seg = nx;
                    expect(np.fromMs, np.r.songStartMs);
                    mediaDue = false;                         // the music goes on: only the pad's program changes
                    for (BluetensScreen.Pad p : v.pads) {
                        if (p.link.shell.running && p.link.state == BluetensLink.READY) {
                            p.link.shell.play(np.file, p.link.shell.strength);
                        }
                    }
                }
            }
        }
        for (BluetensScreen.Pad p : v.pads) {
            if (p.link.shell.running) {
                Integer was = strongest.get(p.link.mac);
                strongest.put(p.link.mac, Math.max(was != null ? was : 0, p.link.shell.strength));
            }
        }
        if (pulse != null) {
            if (paused) {
                pulse.frame(pausedPos, false, Integer.MIN_VALUE);
            } else if (resyncing || aligning || padNs == 0) {
                pulse.frame(pulse.now(), false, Integer.MIN_VALUE);   // the program is on its way: the picture waits
            } else {
                pulse.frame(padSongMs(), true, on ? heardMs() + mapDelta - padSongMs() : Integer.MIN_VALUE);
            }
        }
        headNow();
        renderClock();
        renderSync();
        video.renderFull();
        main.postDelayed(new Watch(this, tok), WATCH_MS);
    }

    /**
     * The pad's own clock: a quiet {@code >stat} ~4 times a second (never while a segment goes up, never just before
     * the next one starts); the window of its answers closes on the program's true start, and the assumed start
     * ({@link #padNs}) moves to it.
     */
    void checkClock(BluetensShell sh, int pad) {
        if (sh == null) {
            return;
        }
        if (sh.statSeq != clockSeq) {
            clockSeq = sh.statSeq;
            if (sh.statSentNs > sh.startedNs && sh.statGotNs > sh.statSentNs) {
                padClock.sample(sh.statSentNs, sh.statGotNs, sh.tickS);
            }
        }
        long now = SystemClock.elapsedRealtime();
        Part cur = seg < parts.size() ? parts.get(seg) : null;
        boolean nearSwitch = cur != null && seg + 1 < parts.size()
                && pad >= cur.toMs - parts.get(seg + 1).r.songStartMs - rtt() / 2 - 1500;
        if (now >= nextStatAt && !nearSwitch && !sh.uploading && sh.queue.isEmpty()) {
            sh.quietStat = true;
            sh.statQuery();
            nextStatAt = now + 230 + (now % 41);              // shifting phases: the bounds close from both sides
        }
        int width = padClock.widthMs();
        if (padClock.samples >= 6 && width <= Math.max(70, rtt() + 30)) {
            int diff = (int) ((padClock.centreNs() - padNs) / 1000000L);
            if (Math.abs(diff) > 400) {
                if (!clockWarned) {
                    clockWarned = true;
                    note(String.format(Locale.ROOT, "⏱ часовникът на пада казва старт с %+d ms — твърде далеч, не пипам", diff));
                }
            } else if (Math.abs(diff) > 15) {
                padNs += diff * 1000000L;
                clockFixMs = diff;
                note(String.format(Locale.ROOT, "⏱ часовникът на пада: програмата е тръгнала с %+d ms спрямо „ok“ → поправено"
                        + " (прозорец %d ms, %d отговора)", diff, width, padClock.samples));
            }
        }
    }

    /**
     * The map against the real sound: the page listens to the YouTube clip while it plays; every 4 s its onsets are
     * matched with the map's (±400 ms). Three agreeing answers move {@link #mapDelta}.
     */
    void checkSound(int heard) {
        Track t = current();
        if (t == null || t.song == null || t.yt.length() == 0 || tube == null) {
            return;
        }
        if (tube.hear != heardCheck) {
            heardCheck.clear();
            lags.clear();
            tube.listen(heardCheck);
            nextHearAt = SystemClock.elapsedRealtime() + 4000;
            return;
        }
        long now = SystemClock.elapsedRealtime();
        if (now < nextHearAt) {
            return;
        }
        nextHearAt = now + 4000;
        float lag = heardCheck.offset(t.song.felt, t.song.rhythm, t.song.n);
        if (Float.isNaN(lag)) {
            note(String.format(Locale.ROOT, "👂 звукът срещу картата: още няма ясен отговор (съвпадение %.2f, %d отчета)",
                    heardCheck.quality, heardCheck.count));
            return;
        }
        lags.add(lag);
        while (lags.size() > 5) {
            lags.remove(0);
        }
        if (lags.size() >= 3) {
            ArrayList<Float> s = new ArrayList<Float>(lags);
            java.util.Collections.sort(s);
            float med = s.get(s.size() / 2);
            float spread = s.get(s.size() - 1) - s.get(0);
            int d = Math.round(med);
            if (spread <= 60 && Math.abs(d - mapDelta) > 15) {
                note(String.format(Locale.ROOT, "👂 звукът срещу картата: картата е с %+d ms → поправено", d));
                mapDelta = d;
            }
        }
        note(String.format(Locale.ROOT, "👂 звукът срещу картата: %+.0f ms (съвпадение %.2f) · в сила %+d ms", lag,
                heardCheck.quality, mapDelta));
    }

    /** The groove's watch: the music plays on its own clock; the pads join on a beat and are checked against it. */
    void grooveWatch() {
        int tok = token;
        Track t = current();
        BluetensGroove g = t != null ? t.groove : null;
        long nowR = SystemClock.elapsedRealtime();
        if (g == null || player == null) {
            main.postDelayed(new Watch(this, tok), WATCH_MS);
            return;
        }
        // the music first: as soon as it can
        if (mediaDue && !paused && player.ready()) {
            try {
                player.start();
                playing = true;
                mediaDue = false;
                mediaStartedAt = nowR;
                lastHeard = -1;
            } catch (Throwable e) {
                XemsGuard.report("BluetensGroove.start", e);
            }
        }
        // the trainer in YouTube itself
        if (player instanceof BluetensMedia.Tube && tube != null) {
            boolean ownStart = nowR - tube.playAsked < 1500;
            if (paused && tube.state == BluetensTube.S_PLAYING && !ownStart) {
                note("▶ пуснато в YouTube — падовете влизат на удара");
                pausedPos = player.position();
                resume();
            } else if (playing && !paused && !mediaDue && !ownStart && tube.state == BluetensTube.S_READY) {
                if (++tubeStopTicks >= 3) {
                    tubeStopTicks = 0;
                    note("⏸ пауза в YouTube — падовете спират");
                    pause();
                }
            } else {
                tubeStopTicks = 0;
            }
        }
        boolean on = playing && !paused && !mediaDue && player.playing();
        if (!on) {
            lastHeard = -1;
            if (grooveOn && !paused && playing && player.stalled()) {
                note("⌛ клипът спря да зарежда — падовете чакат");
                padsOff();
            }
        }
        float padSound = Float.NaN;
        int e = 0;
        if (on) {
            int heard = heardMs();
            if (lastHeard >= 0 && nowR - mediaStartedAt > 1500) {
                float expect = lastHeard + (nowR - lastHeardAt) * rateNow;
                if (Math.abs(heard - expect) > 450) {           // moved by hand: the pads off, on again on the beat
                    note(String.format(Locale.ROOT, "⇆ преместено на %.2f s — падовете влизат на удара", heard / 1000.0));
                    padsOff();
                    mediaStartedAt = nowR;
                }
            }
            lastHeard = heard;
            lastHeardAt = nowR;
            float sound = heard + mapDelta;                   // the map's time of what is heard now
            if (!grooveOn && !groovePending && nowR - mediaStartedAt > 250) {
                grooveSchedule(g, sound, -1, -1);
            }
            if (grooveOn) {
                BluetensShell sh = primary();
                grooveClock(sh);
                padSound = g.soundAt(grooveBeat, (System.nanoTime() - grooveStartNs) / 1e6f);
                e = Math.round(sound - padSound);
                syncErr = e;
                syncState = Math.abs(e) <= 40 ? 1 : 2;
                float k = ((System.nanoTime() - grooveStartNs) / 1e6f - BluetensGroove.LEAD_MS - BluetensGroove.EARLY_MS)
                        / g.beatMs;
                int padBeat = grooveBeat + (int) Math.floor(k);
                int nextBar = Math.max(0, padBeat) / 4 + 1;
                if (!groovePending && Math.abs(e) > 35 && nowR - grooveStartAt > 6000) {
                    note(String.format(Locale.ROOT, "↻ разлика %+d ms — падът влиза отново на следващия удар", e));
                    grooveSchedule(g, sound, grooveVar, -1);
                } else if (!groovePending && g.variant(nextBar) != grooveVar) {
                    grooveSchedule(g, sound, g.variant(nextBar), nextBar * 4);   // a break / the drop: on the bar
                }
                if (nowR - lastNote >= 2000) {
                    lastNote = nowR;
                    note(String.format(Locale.ROOT, "♪ звук %.2f s · падът %.2f s · разлика %+d ms · rtt %d · звук %d"
                            + " · часовник ±%d ms (%d) · карта %+d ms", sound / 1000.0, padSound / 1000.0, e, rtt(),
                            audioLatency(), padClock.samples > 0 ? padClock.widthMs() / 2 : -1, padClock.samples, mapDelta));
                }
            }
            checkSound(heard);
        } else {
            syncState = 0;
        }
        for (BluetensScreen.Pad p : v.pads) {
            if (p.link.shell.running) {
                Integer was = strongest.get(p.link.mac);
                strongest.put(p.link.mac, Math.max(was != null ? was : 0, p.link.shell.strength));
            }
        }
        if (pulse != null) {
            if (grooveOn && !Float.isNaN(padSound)) {
                pulse.frame(Math.round(padSound), true, e);
            } else if (paused) {
                pulse.frame(pausedPos, false, Integer.MIN_VALUE);
            } else {
                pulse.frame(on ? heardMs() : pulse.now(), false, Integer.MIN_VALUE);
            }
        }
        headNow();
        renderClock();
        renderSync();
        video.renderFull();
        main.postDelayed(new Watch(this, tok), WATCH_MS);
    }

    /**
     * The pads join the music on beat {@code at} (or the first one they can still make): the start goes out one-way
     * trip before that beat's file time 0 is heard — timed by the handler to the ms, checked again when it fires.
     */
    void grooveSchedule(BluetensGroove g, float sound, int variant, int at) {
        int oneWay = rtt() / 2;
        float earliest = sound + oneWay + 90;                 // room for the handler and the queue
        int b = at >= 0 && at < g.count && g.beats[at] - BluetensGroove.LEAD_MS - BluetensGroove.EARLY_MS >= earliest
                ? at : g.beatAfter(earliest);
        if (b < 0 || (at >= 0 && b != at && variant != grooveVar && grooveOn)) {
            return;                                           // too late for that bar: the next tick tries the next one
        }
        int var = variant >= 0 ? variant : g.variant(b / 4);
        float sendAt = g.beats[b] - BluetensGroove.LEAD_MS - BluetensGroove.EARLY_MS - oneWay;
        groovePending = true;
        int gen = ++grooveGen;
        main.postDelayed(new GrooveGo(this, gen, b, var, sendAt), Math.max(0, (long) (sendAt - sound - 40)));
    }

    void grooveGo(int gen, int b, int var, float sendAt) {
        if (gen != grooveGen || !v.running || paused || player == null || !player.playing()) {
            if (gen == grooveGen) {
                groovePending = false;
            }
            return;
        }
        float sound = heardMs() + mapDelta;
        float left = sendAt - sound;
        if (left > 6) {
            main.postDelayed(new GrooveGo(this, gen, b, var, sendAt), (long) left);   // to the ms
            return;
        }
        if (left < -40) {
            groovePending = false;                            // missed: the watch picks the next beat
            return;
        }
        Track t = current();
        int ti = Math.max(0, Math.min(order.size() - 1, song));
        String file = gFile(ti, var, b % 4);
        for (BluetensScreen.Pad p : v.pads) {
            BluetensShell sh = p.link.shell;
            if (p.link.state != BluetensLink.READY || t == null || !sh.has(file, t.gBytes[var * 4 + b % 4])) {
                continue;
            }
            Integer k = keepStr.get(p.link.mac);
            int keep = k != null ? k : Math.max(1, sh.strength);
            if (p.ceiling > 0) {
                keep = Math.min(keep, p.ceiling);
            }
            sh.quietStr = true;
            sh.play(file, keep);
        }
        keepStr.clear();
        grooveStartNs = System.nanoTime() + rtt() / 2 * 1000000L;
        grooveStartAt = SystemClock.elapsedRealtime();
        grooveBeat = b;
        grooveVar = var;
        grooveOn = true;
        groovePending = false;
        padClock.reset();
        BluetensShell sh = primary();
        clockSeq = sh != null ? sh.statSeq : -1;
        nextStatAt = grooveStartAt + 1200;
        note(String.format(Locale.ROOT, "▶ %s от удар %d (%.2f s) · %s · rtt %d", file, b, g(t).beats[b] / 1000.0,
                var == BluetensGroove.FULL ? "цял такт" : "тих такт", rtt()));
    }

    static BluetensGroove g(Track t) {
        return t.groove;
    }

    /** The pad's own clock from {@code >stat}: its start, as {@link #checkClock} — for the groove's start. */
    void grooveClock(BluetensShell sh) {
        if (sh == null) {
            return;
        }
        if (sh.statSeq != clockSeq) {
            clockSeq = sh.statSeq;
            if (sh.statSentNs > sh.startedNs && sh.statGotNs > sh.statSentNs) {
                padClock.sample(sh.statSentNs, sh.statGotNs, sh.tickS);
            }
        }
        long now = SystemClock.elapsedRealtime();
        if (now >= nextStatAt && !groovePending && !sh.uploading && sh.queue.isEmpty()) {
            sh.quietStat = true;
            sh.statQuery();
            nextStatAt = now + 230 + (now % 41);
        }
        int width = padClock.widthMs();
        if (padClock.samples >= 6 && width <= Math.max(70, rtt() + 30)) {
            int diff = (int) ((padClock.centreNs() - grooveStartNs) / 1000000L);
            if (Math.abs(diff) > 15 && Math.abs(diff) <= 400) {
                grooveStartNs += diff * 1000000L;
                note(String.format(Locale.ROOT, "⏱ часовникът на пада: тръгнал с %+d ms → поправено (прозорец %d ms)", diff, width));
            }
        }
    }

    /** The pads stop at once (a move, a stall); they come back on a beat with the same strength. */
    void padsOff() {
        grooveGen++;
        groovePending = false;
        grooveOn = false;
        for (BluetensScreen.Pad p : v.pads) {
            BluetensShell sh = p.link.shell;
            if (sh.running) {
                keepStr.put(p.link.mac, sh.strength);
                sh.stop();
            }
        }
    }

    /** An item ended: the next one's music starts; its loop files are on the pads already (sent while this one played). */
    void grooveNext(BluetensMedia media) {
        if (!(media instanceof BluetensMedia.Tube)) {
            media.release();
        }
        padsOff();
        song++;
        playing = false;
        if (song >= order.size()) {
            player = null;
            v.running = false;
            v.finished = true;
            stopped();
            v.fillPrograms();
            v.fillMinutes();
            v.render();
            return;
        }
        player = BluetensMedia.open(this, order.get(song));
        surfaceChanged();
        mediaDue = true;
        for (BluetensScreen.Pad p : v.pads) {
            sendGroove(p, song);                              // in case it did not make it
            if (song + 1 < order.size()) {
                sendGroove(p, song + 1);
            }
        }
        if (pulse != null) {
            pulse.set(view(current()));
        }
        if (strip != null) {
            strip.set(view(current()));
        }
        note("🥁 такт: " + order.get(song).groove.describe());
        v.fillPrograms();
        v.render();
    }

    /** The badge by the clock: checking · in sync ±n ms · correcting. */
    void renderSync() {
        if (syncBadge == null) {
            return;
        }
        String s;
        int c;
        if (paused || resyncing || !playing) {
            s = "";
            c = XemsUi.MUTED;
        } else if (syncState == 1) {
            s = tr("Синхрон ✓ ", "In sync ✓ ") + "±" + Math.max(Math.abs(syncErr), padClock.widthMs() / 2) + tr(" мс", " ms");
            c = XemsUi.ACCENT;
        } else if (syncState == 2) {
            s = tr("Изравнявам ", "Aligning ") + (syncErr > 0 ? "+" : "") + syncErr + tr(" мс", " ms");
            c = 0xFFE0A030;
        } else {
            s = tr("Проверявам синхрона…", "Checking sync…");
            c = XemsUi.MUTED;
        }
        if (!s.contentEquals(syncBadge.getText())) {
            syncBadge.setText(s);
            syncBadge.setTextColor(c);
            syncBadge.setVisibility(s.length() > 0 ? View.VISIBLE : View.GONE);
        }
    }

    boolean nextReady(int i) {
        for (BluetensScreen.Pad pad : v.pads) {
            if (pad.link.shell.running && pad.link.state == BluetensLink.READY && !onPad(pad.link.shell, i)) {
                return false;
            }
        }
        return true;
    }

    /**
     * The pad's program again from item ms {@code from} (a seek, a long stall, ▶ after a pause): the rest of the
     * segment rendered (in the background), sent, started; the music waits at {@code from} and follows the start.
     */
    void resync(int from) {
        if (resyncing || player == null) {
            return;
        }
        resyncing = true;
        rateNow = 1f;
        try {
            player.pause();
            player.rate(1f);
            player.seekTo(from);
        } catch (Throwable ignored) {
        }
        playing = false;
        int s = 0;
        for (int i = 0; i < parts.size(); i++) {
            if (parts.get(i).track == song && parts.get(i).fromMs <= from) {
                s = i;
            }
        }
        seg = s;
        switchedTo = s;
        Track t = current();
        Thread th = new Thread(new Render(this, ++token, t, from, parts.get(s).toMs), "xems-bluetens-resync");
        th.setDaemon(true);
        th.start();
        v.hintText = tr("Подготвям програмата оттук…", "Preparing the program from here…");
        v.render();
    }

    static void render(BluetensMusicTab m, int tok, Track t, int from, int to) {
        byte[] b = null;
        try {
            b = BluetensShell.ascii(BluetensMusic.part(t.song, from, Math.max(from + 2000, to), m.feel,
                    new BluetensMusic.Frame(0, PRE_MS, TAIL_SEG_MS)).text);
        } catch (Throwable e) {
            XemsGuard.report("BluetensMusic.resync", e);
        }
        m.main.post(new Rendered(m, tok, from, b));
    }

    void rendered(int tok, int from, byte[] b) {
        if (tok != token || !v.running || b == null) {
            resyncing = false;
            return;
        }
        expect(from, PRE_MS);
        for (BluetensScreen.Pad p : v.pads) {
            BluetensShell sh = p.link.shell;
            if (p.link.state != BluetensLink.READY) {
                continue;
            }
            Integer keep = pauseStr.get(p.link.mac);
            int k = keep != null ? keep : Math.max(1, sh.strength);
            sh.upload(RESYNC_FILE, b);
            if (sh.running) {
                sh.play(RESYNC_FILE, k);
            } else {
                sh.start(RESYNC_FILE, b);
                sh.strength(k);
            }
        }
        resyncing = false;
        paused = false;
        main.postDelayed(new Watch(this, token), WATCH_MS);
        v.hintText = null;
        v.fillPrograms();
        v.render();
    }

    /** An item ended: the next one's first segment (on the pads already) starts; its music follows the start. */
    void completed(BluetensMedia media) {
        if (media != player) {
            return;
        }
        if (grooveMode()) {
            grooveNext(media);
            return;
        }
        if (!(media instanceof BluetensMedia.Tube)) {
            media.release();
        }
        song++;
        playing = false;
        if (song >= order.size()) {                         // the end: the pads stop with the music
            player = null;
            for (BluetensScreen.Pad p : v.pads) {
                if (p.link.shell.running) {
                    p.link.shell.stop();
                }
            }
            return;
        }
        player = BluetensMedia.open(this, order.get(song));
        surfaceChanged();
        int first = firstPart(song);
        if (first < 0) {
            return;
        }
        seg = first;
        switchedTo = first;
        Part np = parts.get(first);
        expect(np.fromMs, np.r.songStartMs);
        for (BluetensScreen.Pad p : v.pads) {
            if (p.link.shell.running && p.link.state == BluetensLink.READY) {
                if (onPad(p.link.shell, first)) {
                    p.link.shell.play(np.file, p.link.shell.strength);
                } else {
                    sendPart(p, first);
                    p.link.shell.play(np.file, p.link.shell.strength);   // queued behind the upload
                }
            }
        }
        v.fillPrograms();
        v.render();
    }

    int firstPart(int track) {
        for (int i = 0; parts != null && i < parts.size(); i++) {
            if (parts.get(i).track == track) {
                return i;
            }
        }
        return -1;
    }

    void queueNext() {
    }

    /**
     * How late the sound reaches the ears after the media's clock — measured: YouTube's page reports its audio output
     * latency, a file uses Android's figure for the music stream; 120 ms if neither is known.
     */
    int audioLatency() {
        return measuredLatency() + speakerMs;
    }

    int measuredLatency() {
        if (player instanceof BluetensMedia.Tube && tube != null && tube.outLatencyMs > 0) {
            return tube.outLatencyMs;
        }
        if (localLatency < 0) {
            localLatency = 120;
            try {
                android.media.AudioManager am = (android.media.AudioManager) app.getSystemService(Context.AUDIO_SERVICE);
                Object o = android.media.AudioManager.class.getMethod("getOutputLatency", int.class)
                        .invoke(am, android.media.AudioManager.STREAM_MUSIC);
                if (o instanceof Integer && (Integer) o > 0 && (Integer) o < 800) {
                    localLatency = (Integer) o;
                }
            } catch (Throwable ignored) {
            }
        }
        return localLatency;
    }

    void headNow() {
        if (strip == null) {
            return;
        }
        float f = -1f;
        try {
            int d = player != null ? player.duration() : 0;
            if (d > 0 && (playing || paused)) {
                f = player.position() / (float) d;
            } else if (v.running) {
                f = 0f;
            }
        } catch (Throwable ignored) {
        }
        strip.head(f);
        if (now != null) {
            now.head(Math.max(0f, f));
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

    // ------------------------------------------------------------------ pause / move / go on

    boolean canPause() {
        return v.running && player != null && !resyncing && (playing || paused);
    }

    void pauseOrResume() {
        if (paused) {
            resume();
        } else {
            pause();
        }
    }

    void pause() {
        if (!canPause() || paused) {
            return;
        }
        paused = true;
        pausedAt = SystemClock.elapsedRealtime();
        if (grooveMode()) {
            grooveGen++;
            groovePending = false;
            grooveOn = false;
        }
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
        v.fillPrograms();
        v.render();
        video.renderFull();
    }

    /** A finger on the strip: while paused it moves the head; let go while playing → the program and music go there. */
    void seekEnd(float f) {
        if (paused || player == null || resyncing || !playing) {
            seek(f);
            return;
        }
        if (grooveMode()) {
            try {
                int to = (int) (f * player.duration());
                note(String.format(Locale.ROOT, "⇆ лентата: %.2f s — падовете влизат на следващия удар", to / 1000.0));
                padsOff();
                player.seekTo(to);
                mediaStartedAt = SystemClock.elapsedRealtime();
                lastHeard = -1;
            } catch (Throwable ignored) {
            }
            return;
        }
        try {
            int to = (int) (f * player.duration());
            note(String.format(Locale.ROOT, "⇆ лентата: %.2f s — програмата оттам", to / 1000.0));
            lastHeard = -1;
            resync(Math.max(0, to));
        } catch (Throwable ignored) {
        }
    }

    void seek(float f) {
        if (!paused || player == null) {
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
        if (!paused || player == null) {
            return;
        }
        if (player instanceof BluetensMedia.Tube) {
            try {
                pausedPos = player.position();               // moved in YouTube while paused: from there
            } catch (Throwable ignored) {
            }
        }
        v.startedAt += SystemClock.elapsedRealtime() - pausedAt;
        if (grooveMode()) {
            // the music on at once; the pads join on its next beat (no file goes to them)
            paused = false;
            keepStr.putAll(pauseStr);
            try {
                if (Math.abs(player.position() - pausedPos) > 80) {
                    player.seekTo(Math.max(0, pausedPos));
                }
                player.start();
                playing = true;
                mediaDue = false;
            } catch (Throwable e) {
                mediaDue = true;
            }
            mediaStartedAt = SystemClock.elapsedRealtime();
            lastHeard = -1;
            v.fillPrograms();
            v.render();
            return;
        }
        resync(Math.max(0, pausedPos));
    }

    /** While paused or starting the program again, a pad's stop / start is ours — not the session's end. */
    boolean padRunning(BluetensShell sh, boolean on) {
        if (grooveMode() && v.running) {
            return true;                                      // the pads go on / off on the music's beat: ours
        }
        return paused || resyncing || (aligning && !on);
    }

    void finishPaused() {
        paused = false;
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
        seg = 0;
        switchedTo = -1;
        padNs = 0;
        aligning = false;
        mediaDue = false;
        mapDelta = 0;
        lags.clear();
        syncState = 0;
        grooveOn = false;
        groovePending = false;
        grooveGen++;
        keepStr.clear();
        if (tube != null && tube.hear != null) {
            tube.listen(null);
        }
        for (BluetensScreen.Pad p : v.pads) {
            p.link.shell.quietStat = false;
        }
        resyncing = false;
        paused = false;
        playing = false;
        rateNow = 1f;
    }

    void syncChange(int dir) {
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

    static final class Render implements Runnable {
        final BluetensMusicTab m;
        final int tok;
        final Track t;
        final int from, to;

        Render(BluetensMusicTab m, int tok, Track t, int from, int to) {
            this.m = m;
            this.tok = tok;
            this.t = t;
            this.from = from;
            this.to = to;
        }

        @Override
        public void run() {
            render(m, tok, t, from, to);
        }
    }

    static final class Rendered implements Runnable {
        final BluetensMusicTab m;
        final int tok;
        final int from;
        final byte[] b;

        Rendered(BluetensMusicTab m, int tok, int from, byte[] b) {
            this.m = m;
            this.tok = tok;
            this.from = from;
            this.b = b;
        }

        @Override
        public void run() {
            m.rendered(tok, from, b);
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

    // ------------------------------------------------------------------ named callbacks (dx: no anonymous classes)

    static final class ShareMap implements Runnable {
        final String id;
        final File dir;
        final String key;

        ShareMap(String id, File dir, String key) {
            this.id = id;
            this.dir = dir;
            this.key = key;
        }

        @Override
        public void run() {
            BluetensMapShare.send(id, dir, key);
        }
    }

    static final class Log implements View.OnClickListener {
        final BluetensMusicTab m;

        Log(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onClick(View view) {
            m.v.logDialog(m.partsInfo());
        }
    }

    static final class CopyLog implements View.OnClickListener {
        final BluetensMusicTab m;
        final String text;

        CopyLog(BluetensMusicTab m, String text) {
            this.m = m;
            this.text = text;
        }

        @Override
        public void onClick(View view) {
            m.copyLog(text);
        }
    }

    static final class Retry implements View.OnClickListener {
        final BluetensMusicTab m;
        final android.app.Dialog d;

        Retry(BluetensMusicTab m, android.app.Dialog d) {
            this.m = m;
            this.d = d;
        }

        @Override
        public void onClick(View view) {
            d.dismiss();
            m.retry();
        }
    }

    static final class ShowTube implements View.OnClickListener {
        final BluetensMusicTab m;

        ShowTube(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onClick(View view) {
            m.showTube();
        }
    }

    static final class TubeBack implements DialogInterface.OnDismissListener {
        final BluetensMusicTab m;

        TubeBack(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onDismiss(DialogInterface d) {
            m.v.fillPrograms();
        }
    }

    static final class Source implements XemsUi.OnIndex {
        final BluetensMusicTab m;

        Source(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onIndex(int index) {
            m.source(index);
        }
    }

    static final class Settings implements View.OnClickListener {
        final BluetensMusicTab m;

        Settings(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onClick(View view) {
            m.settings();
        }
    }

    static final class Close implements View.OnClickListener {
        final android.app.Dialog d;

        Close(android.app.Dialog d) {
            this.d = d;
        }

        @Override
        public void onClick(View view) {
            d.dismiss();
        }
    }

    static final class More implements View.OnClickListener {
        final BluetensMusicTab m;
        final String id;

        More(BluetensMusicTab m, String id) {
            this.m = m;
            this.id = id;
        }

        @Override
        public void onClick(View view) {
            m.more(id, view);
        }
    }

    static final class MoreItem implements android.widget.PopupMenu.OnMenuItemClickListener {
        final BluetensMusicTab m;
        final String id;

        MoreItem(BluetensMusicTab m, String id) {
            this.m = m;
            this.id = id;
        }

        @Override
        public boolean onMenuItemClick(android.view.MenuItem item) {
            m.moreItem(id, item.getItemId());
            return true;
        }
    }

    static final class Move implements View.OnClickListener {
        final BluetensMusicTab m;
        final int i;
        final int dir;

        Move(BluetensMusicTab m, int i, int dir) {
            this.m = m;
            this.i = i;
            this.dir = dir;
        }

        @Override
        public void onClick(View view) {
            m.move(i, dir);
        }
    }

    static final class Select implements View.OnClickListener {
        final BluetensMusicTab m;
        final Track t;

        Select(BluetensMusicTab m, Track t) {
            this.m = m;
            this.t = t;
        }

        @Override
        public void onClick(View view) {
            m.select(t);
        }
    }

    static final class Thumb implements Runnable {
        final BluetensMusicTab m;
        final String id;
        final android.widget.ImageView iv;

        Thumb(BluetensMusicTab m, String id, android.widget.ImageView iv) {
            this.m = m;
            this.id = id;
            this.iv = iv;
        }

        @Override
        public void run() {
            loadThumb(m, id, iv);
        }
    }

    static final class Thumbed implements Runnable {
        final BluetensMusicTab m;
        final String id;
        final android.widget.ImageView iv;
        final android.graphics.Bitmap b;

        Thumbed(BluetensMusicTab m, String id, android.widget.ImageView iv, android.graphics.Bitmap b) {
            this.m = m;
            this.id = id;
            this.iv = iv;
            this.b = b;
        }

        @Override
        public void run() {
            m.thumbed(id, iv, b);
        }
    }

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

    static final class GrooveGo implements Runnable {
        final BluetensMusicTab m;
        final int gen, b, var;
        final float sendAt;

        GrooveGo(BluetensMusicTab m, int gen, int b, int var, float sendAt) {
            this.m = m;
            this.gen = gen;
            this.b = b;
            this.var = var;
            this.sendAt = sendAt;
        }

        @Override
        public void run() {
            m.grooveGo(gen, b, var, sendAt);
        }
    }

    static final class Speaker implements XemsUi.OnStep {
        final BluetensMusicTab m;

        Speaker(BluetensMusicTab m) {
            this.m = m;
        }

        @Override
        public void onStep(int direction) {
            m.speakerStep(direction);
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

        @Override
        public void onSeekEnd(float fraction) {
            m.seekEnd(fraction);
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

}
