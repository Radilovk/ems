package com.isaigu.gymapp.wearable.bluetens;

import android.app.Activity;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.ViewGroup;
import android.webkit.CookieManager;
import android.webkit.JavascriptInterface;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;

import com.isaigu.gymapp.train.utils.MusicPlayerEngine;
import com.isaigu.gymapp.widget.XemsGuard;

import java.io.InputStream;
import java.util.Arrays;
import java.util.Locale;

/**
 * YouTube in the Bluetens music tab (owner, 2026-12-01: "a YouTube link — synchronised, nothing of the video kept on
 * the tablet, only the impulse file"; "YouTube first, our own clips as an option"). docs/xems-bluetens.md § YouTube.
 * <ul>
 * <li>one WebView with m.youtube.com and the injected {@code assets/xems/yt-xems.js} — YT Контрол's data layer
 * (Radilovk/Game) cuts ads out of YouTube's data before the player sees them, so nothing interrupts the session;</li>
 * <li>the clip's own clock: the video's currentTime every 40 ms, smoothed into a steady position ({@link #position});
 * play / pause / seek / speed from XEMS, YouTube's autoplay held;</li>
 * <li>learning: the clip's sound through WebAudio, as 20 ms bands by the clip's time (2× and silent) → the music
 * engine's curves ({@link MusicPlayerEngine#fromBuckets}) → a map (BluetensMaps). The sound is never kept.</li>
 * </ul>
 */
final class BluetensTube {
    interface Listener {
        void onTube(BluetensTube t);

        /** Learning ended: the curves (null when it failed) and why. */
        void onLearned(BluetensTube t, String id, MusicPlayerEngine.Envelope env, String why);
    }

    static final int S_NONE = 0, S_LOADING = 1, S_READY = 2, S_PLAYING = 3, S_BUFFERING = 4, S_AD = 5, S_ENDED = 6,
            S_ERROR = 7;
    final Activity a;
    final Listener l;
    final SharedPreferences prefs;
    final Handler main = new Handler(Looper.getMainLooper());
    WebView web;
    boolean docStart;
    String script = "";
    String loaded = "";
    /** What the page reports. */
    int state;
    String videoId = "";
    String title = "";
    double durMs;
    double rate = 1;
    boolean consent;
    String url = "";
    String info = "";
    /** The page's audio output latency (WebAudio baseLatency + outputLatency), ms; 0 = not known yet. */
    int outLatencyMs;
    long lastReport;
    /** Wall time of the last play(): YouTube's own start-up buffering is not a stall. */
    long playAsked;
    // the smoothed clock
    double anchorMs;
    long anchorWall;
    long startAsked;
    double startFrom;
    int latencyMs;
    // learning
    boolean learning;
    String learnId = "";
    float[] lLoud = new float[0], lBass = new float[0], lMid = new float[0], lTreble = new float[0];
    boolean[] lSet = new boolean[0];
    int lCount;
    long heard;

    BluetensTube(Activity a, Listener l, SharedPreferences prefs) {
        this.a = a;
        this.l = l;
        this.prefs = prefs;
        latencyMs = prefs.getInt("yt_latency", 150);
    }

    static String idOf(String text) {
        return BluetensMaps.youtubeId(text);
    }

    WebView web() {
        if (web != null) {
            return web;
        }
        try {
            InputStream in = a.getAssets().open("xems/yt-xems.js");
            byte[] b = new byte[in.available()];
            int n = 0;
            while (n < b.length) {
                int r = in.read(b, n, b.length - n);
                if (r < 0) {
                    break;
                }
                n += r;
            }
            in.close();
            script = new String(b, 0, n, "UTF-8");
        } catch (Throwable t) {
            XemsGuard.report("BluetensTube.script", t);
        }
        WebView w = new WebView(a);
        WebSettings s = w.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setMediaPlaybackRequiresUserGesture(false);
        // as Chrome (not "wv"): YouTube serves its full, fast mobile site (as YT Контрол does)
        s.setUserAgentString(s.getUserAgentString().replace("; wv)", ")").replace(" Version/4.0", ""));
        CookieManager.getInstance().setAcceptCookie(true);
        CookieManager.getInstance().setAcceptThirdPartyCookies(w, true);
        w.setBackgroundColor(0xFF000000);
        w.addJavascriptInterface(new Bridge(this), "XemsTube");
        w.setWebViewClient(new Client(this));
        w.setWebChromeClient(new Chrome());
        docStart = BluetensDocStart.add(w, script, "https://m.youtube.com");
        web = w;
        return w;
    }

    /** Put the picture into {@code host} (one WebView, moved between the page and full screen). */
    void attach(ViewGroup host, ViewGroup.LayoutParams lp) {
        WebView w = web();
        if (w.getParent() == host) {
            return;
        }
        if (w.getParent() instanceof ViewGroup) {
            ((ViewGroup) w.getParent()).removeView(w);
        }
        host.addView(w, lp);
    }

    void load(String id) {
        if (id.equals(loaded) && state != S_ERROR) {
            return;
        }
        loaded = id;
        state = S_LOADING;
        videoId = "";
        anchorMs = 0;
        web().loadUrl("https://m.youtube.com/watch?v=" + id);
    }

    boolean ready(String id) {
        return id.equals(videoId) && id.equals(loaded) && (state == S_READY || state == S_PLAYING);
    }

    void play() {
        startAsked = SystemClock.elapsedRealtime();
        playAsked = startAsked;
        startFrom = anchorMs;
        js("XEMSYT.play()");
    }

    void pause() {
        js("XEMSYT.pause()");
    }

    void seek(int ms) {
        anchorMs = ms;
        anchorWall = SystemClock.elapsedRealtime();
        js("XEMSYT.seek(" + ms + ")");
    }

    void speed(double r) {
        js(String.format(Locale.ROOT, "XEMSYT.rate(%.4f)", r));
    }

    /** The clip's time now, ms — smoothed between the page's 40 ms reports. */
    int position() {
        if (state == S_PLAYING) {
            return (int) (anchorMs + (SystemClock.elapsedRealtime() - anchorWall) * rate);
        }
        return (int) anchorMs;
    }

    int durationMs() {
        return (int) durMs;
    }

    void js(String code) {
        if (web != null) {
            web.evaluateJavascript("window.XEMSYT && " + code, null);
        }
    }

    // ------------------------------------------------------------------ learning

    /** Learning speed: 3× (tested: 10 ms on a 140 BPM clip); 2× when the sound came with gaps at 3×. */
    int learnRate = 3;
    /** Samples' speed / the video's speed at the end of learning (1 = no sound lost). */
    double quality = 1;

    void learn(String id, boolean silent) {
        learn(id, silent, 3);
    }

    void learn(String id, boolean silent, int rate) {
        learnRate = rate;
        quality = 1;
        learning = true;
        learnId = id;
        lCount = 0;
        heard = 0;
        lLoud = new float[4096];
        lBass = new float[4096];
        lMid = new float[4096];
        lTreble = new float[4096];
        lSet = new boolean[4096];
        js("XEMSYT.learn(" + rate + "," + silent + ")");                 // 1×: the tablet's clock of a 2× video was too coarse (owner, 1.1.614: 140 BPM read as 93)
    }

    /** Where the page's live sound goes while a clip plays (null: not listening). */
    BluetensSyncCheck hear;

    /** Listen to the clip as it plays, for the automatic check of the map against the real sound. */
    void listen(BluetensSyncCheck to) {
        hear = to;
        js("XEMSYT.listen(" + (to != null) + ")");
    }

    void stopLearning() {
        if (learning) {
            learning = false;
            js("XEMSYT.unlearn()");
        }
    }

    void rows(String text, long heardNow) {
        if (!learning) {
            return;
        }
        heard = Math.max(heard, heardNow);
        for (String row : text.split(";")) {
            String[] f = row.split(",");
            if (f.length < 5) {
                continue;
            }
            try {
                int k = Integer.parseInt(f[0]);
                if (k < 0 || k > 2000000) {
                    continue;
                }
                grow(k + 1);
                float loud = Float.parseFloat(f[1]);
                if (lSet[k] && loud <= lLoud[k]) {
                    continue;                                  // a bucket seen twice: the stronger
                }
                lLoud[k] = loud;
                lBass[k] = Float.parseFloat(f[2]);
                lMid[k] = Float.parseFloat(f[3]);
                lTreble[k] = Float.parseFloat(f[4]);
                lSet[k] = true;
                lCount = Math.max(lCount, k + 1);
            } catch (NumberFormatException ignored) {
            }
        }
    }

    void grow(int size) {
        if (size <= lLoud.length) {
            return;
        }
        int n = Math.max(size, lLoud.length * 2);
        lLoud = Arrays.copyOf(lLoud, n);
        lBass = Arrays.copyOf(lBass, n);
        lMid = Arrays.copyOf(lMid, n);
        lTreble = Arrays.copyOf(lTreble, n);
        lSet = Arrays.copyOf(lSet, n);
    }

    void learnEnd() {
        if (!learning) {
            return;
        }
        learning = false;
        String id = learnId;
        if (heard == 0 || lCount < 50) {
            l.onLearned(this, id, null, heard == 0 ? "silent" : "short");
            return;
        }
        if (Math.abs(quality - 1) > 0.02 && learnRate > 2) {
            l.onLearned(this, id, null, "redo");              // sound lost on the way: once more, slower
            return;
        }
        // a bucket the page missed (a dropped audio block) takes the one before
        for (int i = 0; i < lCount; i++) {
            if (!lSet[i] && i > 0) {
                lLoud[i] = lLoud[i - 1];
                lBass[i] = lBass[i - 1];
                lMid[i] = lMid[i - 1];
                lTreble[i] = lTreble[i - 1];
            }
        }
        MusicPlayerEngine.Envelope env = null;
        try {
            env = MusicPlayerEngine.fromBuckets(lLoud, lBass, lMid, lTreble, lCount);
        } catch (Throwable t) {
            XemsGuard.report("BluetensTube.learnEnd", t);
        }
        l.onLearned(this, id, env, env == null ? "engine" : "");
    }

    /** Learning progress 0..1. */
    float learnShare() {
        return durMs > 0 ? (float) Math.min(1.0, lCount * 20.0 / durMs) : 0f;
    }

    // ------------------------------------------------------------------ the page's reports (main thread)

    /** One line for the log: where the page is and what it says. */
    String diag() {
        long ago = lastReport == 0 ? -1 : (SystemClock.elapsedRealtime() - lastReport) / 1000;
        return "== YouTube: " + (web == null ? "няма страница" : url) + " · заредено " + loaded + " · видео " + videoId
                + " · състояние " + state + " · " + Math.round(position() / 100) / 10.0 + "/" + Math.round(durMs / 100) / 10.0
                + " s · преди " + ago + " s · document-start " + docStart + (consent ? " · СЪГЛАСИЕ" : "")
                + (info.length() > 0 ? "\n   страницата: " + info : "");
    }

    void report(double sec, double dur, int st, double r, String vid, String ttl) {
        long now = SystemClock.elapsedRealtime();
        lastReport = now;
        int was = state;
        if (sec < 0) {
            state = S_LOADING;
            l.onTube(this);
            return;
        }
        state = st;
        durMs = dur * 1000;
        rate = r > 0 ? r : 1;
        videoId = vid != null ? vid : "";
        if (ttl != null && ttl.length() > 0) {
            title = ttl.replaceAll("\\s*[-–]\\s*YouTube\\s*$", "").trim();
        }
        double t = sec * 1000;
        if (st == S_PLAYING) {
            double pred = anchorMs + (now - anchorWall) * rate;
            if (was != S_PLAYING || Math.abs(t - pred) > 120) {
                if (was != S_PLAYING && startAsked > 0) {     // how long YouTube took to really start
                    long started = now - (long) ((t - startFrom) / rate);
                    int lat = (int) Math.max(0, Math.min(1500, started - startAsked));
                    latencyMs = (latencyMs * 3 + lat) / 4;
                    prefs.edit().putInt("yt_latency", latencyMs).apply();
                    startAsked = 0;
                }
                anchorMs = t;
            } else {
                anchorMs = pred + 0.15 * (t - pred);
            }
        } else {
            anchorMs = t;
        }
        anchorWall = now;
        l.onTube(this);
        if (st == S_ENDED && learning) {
            learnEnd();
        }
    }

    void destroy() {
        learning = false;
        if (web != null) {
            try {
                if (web.getParent() instanceof ViewGroup) {
                    ((ViewGroup) web.getParent()).removeView(web);
                }
                web.loadUrl("about:blank");
                web.destroy();
            } catch (Throwable ignored) {
            }
        }
        web = null;
        loaded = "";
        state = S_NONE;
    }

    // ------------------------------------------------------------------ named classes (dx: no anonymous classes)

    /** Called by the page (a WebView thread) — everything goes to the main thread. */
    static final class Bridge {
        final BluetensTube t;

        Bridge(BluetensTube t) {
            this.t = t;
        }

        @JavascriptInterface
        public void t(double sec, double dur, int st, double rate, String vid, String title) {
            t.main.post(new Report(t, sec, dur, st, rate, vid, title));
        }

        @JavascriptInterface
        public void hear(String rows) {
            t.main.post(new Heard(t, rows));
        }

        @JavascriptInterface
        public void learn(String rows, double heard) {
            t.main.post(new Rows(t, rows, (long) heard));
        }

        @JavascriptInterface
        public void lat(double ms) {
            if (ms > 5 && ms < 1000) {
                t.outLatencyMs = (int) Math.round(ms);
            }
        }

        @JavascriptInterface
        public void info(String s) {
            t.main.post(new Info(t, s));
        }

        @JavascriptInterface
        public void learnQ(double q) {
            t.quality = q;
        }

        @JavascriptInterface
        public void learnEnd() {
            t.main.post(new End(t));
        }
    }

    static final class Report implements Runnable {
        final BluetensTube t;
        final double sec, dur, rate;
        final int st;
        final String vid, title;

        Report(BluetensTube t, double sec, double dur, int st, double rate, String vid, String title) {
            this.t = t;
            this.sec = sec;
            this.dur = dur;
            this.st = st;
            this.rate = rate;
            this.vid = vid;
            this.title = title;
        }

        @Override
        public void run() {
            t.report(sec, dur, st, rate, vid, title);
        }
    }

    static final class Rows implements Runnable {
        final BluetensTube t;
        final String rows;
        final long heard;

        Rows(BluetensTube t, String rows, long heard) {
            this.t = t;
            this.rows = rows;
            this.heard = heard;
        }

        @Override
        public void run() {
            t.rows(rows, heard);
        }
    }

    static final class Heard implements Runnable {
        final BluetensTube t;
        final String rows;

        Heard(BluetensTube t, String rows) {
            this.t = t;
            this.rows = rows;
        }

        @Override
        public void run() {
            if (t.hear != null && rows != null) {
                t.hear.rows(rows);
            }
        }
    }

    static final class Info implements Runnable {
        final BluetensTube t;
        final String s;

        Info(BluetensTube t, String s) {
            this.t = t;
            this.s = s;
        }

        @Override
        public void run() {
            t.info = s != null ? s : "";
        }
    }

    static final class End implements Runnable {
        final BluetensTube t;

        End(BluetensTube t) {
            this.t = t;
        }

        @Override
        public void run() {
            t.learnEnd();
        }
    }

    /** Only YouTube (and its consent page) inside; no YouTube app, no other site. */
    static final class Client extends WebViewClient {
        final BluetensTube t;

        Client(BluetensTube t) {
            this.t = t;
        }

        @Override
        public boolean shouldOverrideUrlLoading(WebView view, WebResourceRequest req) {
            return blocked(req.getUrl());
        }

        @Override
        @SuppressWarnings("deprecation")
        public boolean shouldOverrideUrlLoading(WebView view, String url) {
            return blocked(Uri.parse(url));
        }

        static boolean blocked(Uri u) {
            String h = u.getHost() != null ? u.getHost() : "";
            if (!"https".equals(u.getScheme())) {
                return true;                                   // intent://, vnd.youtube: … stay out
            }
            return !(h.equals("m.youtube.com") || h.equals("www.youtube.com") || h.equals("youtube.com")
                    || h.endsWith(".youtube.com") || h.endsWith("consent.google.com") || h.equals("accounts.google.com"));
        }

        @Override
        public void onPageStarted(WebView view, String url, Bitmap favicon) {
            Uri u = Uri.parse(url);
            t.url = url;
            t.consent = u.getHost() != null && u.getHost().startsWith("consent.");
            if (!t.docStart && t.script.length() > 0 && "m.youtube.com".equals(u.getHost())) {
                view.evaluateJavascript(t.script, null);       // as early as it gets without document-start
            }
            t.l.onTube(t);
        }

        @Override
        public void onPageFinished(WebView view, String url) {
            Uri u = Uri.parse(url);
            if (!t.docStart && t.script.length() > 0 && "m.youtube.com".equals(u.getHost())) {
                view.evaluateJavascript(t.script, null);       // guarded inside: once per page
            }
        }
    }

    /** No grey play icon before the picture. */
    static final class Chrome extends WebChromeClient {
        @Override
        public Bitmap getDefaultVideoPoster() {
            return Bitmap.createBitmap(1, 1, Bitmap.Config.ARGB_8888);
        }
    }
}
