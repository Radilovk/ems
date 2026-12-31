package com.isaigu.gymapp.bodytech;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;

/**
 * Deep Wave's drawn parts (docs/xems-deep-wave.md §UI), all native, no bitmaps of text:
 * <ul>
 * <li>{@link Theme} — the brand: navy #0B2348, cyan #00AEEF, magenta #D61F8C; dark (navy glass) and light (ice).</li>
 * <li>{@link Logo} — the owner's vector logo from assets/xems/deepwave/logo.txt: letters in the theme's colour, the
 * magenta arcs, the cyan waves with a light running through them.</li>
 * <li>{@link Body} — the hips band of the body figures, front | back; each zone glows in the colour of the phase,
 * a band of light rises through it with the rhythm, the level on a pill; a tap on a zone toggles it.</li>
 * <li>{@link Ring} — time left on the program's phases (each its colour), the head of the arc glowing.</li>
 * <li>{@link Backdrop} — the page's ground: a deep gradient with slow waves.</li>
 * <li>{@link Glyph} — the programs' line icons; {@link Meter} — a zone's live strength.</li>
 * </ul>
 */
final class DwArt {
    /**
     * Frame time of the moving parts (owner, 2026-12: lighter on an 8" Lenovo Tab M8): 40 ms (25 fps) normally,
     * 66 ms (15 fps) on a tablet with ≤ 3 GB RAM or a low-RAM flag. The wave moves slowly; it looks the same.
     */
    private static long frameMs;

    static long frameMs(Context c) {
        if (frameMs == 0) {
            long ms = 40L;
            try {
                android.app.ActivityManager am = (android.app.ActivityManager) c.getSystemService(Context.ACTIVITY_SERVICE);
                android.app.ActivityManager.MemoryInfo mi = new android.app.ActivityManager.MemoryInfo();
                am.getMemoryInfo(mi);
                if (am.isLowRamDevice() || mi.totalMem <= 3L * 1024L * 1024L * 1024L) ms = 66L;
            } catch (Throwable ignored) {
            }
            frameMs = ms;
        }
        return frameMs;
    }

    private DwArt() {}

    static final int NAVY = 0xFF0B2348, CYAN = 0xFF00AEEF, MAGENTA = 0xFFD61F8C;
    /** The page's second hue (the background's glow and ribbon): a quiet violet, not the brand magenta. */
    static final int VIOLET = 0xFF7C5CFF;

    static int alpha(int c, int a) {
        return (c & 0x00FFFFFF) | ((a & 0xFF) << 24);
    }

    static int mix(int a, int b, float t) {
        t = t < 0 ? 0 : (t > 1 ? 1 : t);
        int ar = (a >> 16) & 0xFF, ag = (a >> 8) & 0xFF, ab = a & 0xFF, aa = (a >>> 24);
        int br = (b >> 16) & 0xFF, bg = (b >> 8) & 0xFF, bb = b & 0xFF, ba = (b >>> 24);
        return ((int) (aa + (ba - aa) * t) << 24) | ((int) (ar + (br - ar) * t) << 16)
                | ((int) (ag + (bg - ag) * t) << 8) | (int) (ab + (bb - ab) * t);
    }

    // ================================================================ theme

    /** The page's colours, dark or light (the app's theme decides). */
    static final class Theme {
        final boolean dark;
        final int bgTop, bgMid, bgBottom, card, cardHi, stroke, text, muted, hint, letters, accent, accent2, go, amber,
                danger, onAccent;

        Theme(boolean dark) {
            this.dark = dark;
            if (dark) {
                bgTop = 0xFF030A1A;
                bgMid = 0xFF0A1F42;
                bgBottom = 0xFF071430;
                card = 0x14FFFFFF;
                cardHi = 0x24FFFFFF;
                stroke = 0x26FFFFFF;
                text = 0xFFF2F7FF;
                muted = 0xFFA7BBDA;
                hint = 0xFF6F86AA;
                letters = 0xFFFFFFFF;
                accent = CYAN;
                accent2 = 0xFFFF4FB0;
                go = 0xFF22C55E;
                amber = 0xFFF5B021;
                danger = 0xFFEF4444;
                onAccent = 0xFFFFFFFF;
            } else {
                bgTop = 0xFFF7FBFF;
                bgMid = 0xFFEAF3FC;
                bgBottom = 0xFFF2F6FB;
                card = 0xCCFFFFFF;
                cardHi = 0xFFFFFFFF;
                stroke = 0x1F0B2348;
                text = NAVY;
                muted = 0xFF4E6587;
                hint = 0xFF8193AE;
                letters = NAVY;
                accent = 0xFF0096D1;
                accent2 = MAGENTA;
                go = 0xFF16A34A;
                amber = 0xFFD97706;
                danger = 0xFFDC2626;
                onAccent = 0xFFFFFFFF;
            }
        }
    }

    // ================================================================ logo

    private static Path[] logoPaths;
    private static char[] logoRoles;
    private static RectF logoBox;

    /** The logo's paths (loaded once from the assets). */
    static synchronized boolean loadLogo(Context c) {
        if (logoPaths != null) return true;
        try {
            InputStream in = c.getAssets().open("xems/deepwave/logo.txt");
            BufferedReader r = new BufferedReader(new InputStreamReader(in, "UTF-8"));
            java.util.List<Path> ps = new java.util.ArrayList<Path>();
            StringBuilder roles = new StringBuilder();
            RectF box = null;
            String line;
            while ((line = r.readLine()) != null) {
                if (line.startsWith("vb ")) {
                    String[] f = line.substring(3).trim().split("\\s+");
                    float x = Float.parseFloat(f[0]), y = Float.parseFloat(f[1]);
                    box = new RectF(x, y, x + Float.parseFloat(f[2]), y + Float.parseFloat(f[3]));
                } else if (line.length() > 2) {
                    roles.append(line.charAt(0));
                    ps.add(parse(line.substring(2)));
                }
            }
            r.close();
            if (box == null || ps.isEmpty()) return false;
            logoPaths = ps.toArray(new Path[0]);
            logoRoles = roles.toString().toCharArray();
            logoBox = box;
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    /** SVG path data with absolute M / L / C / Q / Z (what gen-deepwave-assets.py writes). */
    static Path parse(String d) {
        Path p = new Path();
        float[] a = new float[6];
        int i = 0, n = d.length();
        char cmd = 'M';
        while (i < n) {
            char ch = d.charAt(i);
            if (ch == 'Z' || ch == 'z') {
                p.close();
                i++;
                continue;
            }
            if (Character.isLetter(ch)) {
                cmd = ch;
                i++;
                continue;
            }
            if (ch == ' ' || ch == ',' || ch == '\n' || ch == '\t') {
                i++;
                continue;
            }
            int need = cmd == 'C' ? 6 : (cmd == 'Q' ? 4 : 2);
            for (int k = 0; k < need; k++) {
                while (i < n && (d.charAt(i) == ' ' || d.charAt(i) == ',')) i++;
                int j = i;
                if (j < n && (d.charAt(j) == '-' || d.charAt(j) == '+')) j++;
                while (j < n && (Character.isDigit(d.charAt(j)) || d.charAt(j) == '.')) j++;
                a[k] = j > i ? Float.parseFloat(d.substring(i, j)) : 0f;
                i = j;
            }
            switch (cmd) {
                case 'M':
                    p.moveTo(a[0], a[1]);
                    cmd = 'L';
                    break;
                case 'C':
                    p.cubicTo(a[0], a[1], a[2], a[3], a[4], a[5]);
                    break;
                case 'Q':
                    p.quadTo(a[0], a[1], a[2], a[3]);
                    break;
                default:
                    p.lineTo(a[0], a[1]);
                    break;
            }
        }
        return p;
    }

    /**
     * The Deep Wave logo, fitted into the view (left-aligned or centred). {@code mark} = only the D with its arcs (an
     * icon). The waves carry a running light while {@link #animate} is on.
     */
    static final class Logo extends View {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint shine = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Matrix m = new Matrix();
        private final Matrix sm = new Matrix();
        private int letters = 0xFFFFFFFF;
        private boolean mark;
        private boolean centre;
        boolean animate = true;
        private LinearGradient grad;

        Logo(Context c, int letters, boolean mark, boolean centre) {
            super(c);
            this.letters = letters;
            this.mark = mark;
            this.centre = centre;
            loadLogo(c);
        }

        void setLetters(int c) {
            letters = c;
            invalidate();
        }

        @Override
        protected void onDraw(Canvas c) {
            if (logoPaths == null) return;
            RectF b = new RectF(logoBox);
            if (mark) b.right = b.left + 1890;
            float s = Math.min(getWidth() / b.width(), getHeight() / b.height());
            float dx = centre ? (getWidth() - b.width() * s) / 2f : 0f;
            float dy = (getHeight() - b.height() * s) / 2f;
            c.save();
            c.translate(dx, dy);
            c.scale(s, s);
            c.translate(-b.left, -b.top);
            if (mark) c.clipRect(b);
            long now = SystemClock.uptimeMillis();
            for (int i = 0; i < logoPaths.length; i++) {
                char r = logoRoles[i];
                paint.setShader(null);
                if (r == 'L') {
                    paint.setColor(letters);
                    c.drawPath(logoPaths[i], paint);
                } else if (r == 'A') {
                    paint.setColor(MAGENTA);
                    c.drawPath(logoPaths[i], paint);
                } else {
                    paint.setColor(CYAN);
                    c.drawPath(logoPaths[i], paint);
                    if (animate) {
                        // a soft light runs along the waves every 4.5 s
                        if (grad == null) {
                            grad = new LinearGradient(0, 0, 900, 0, new int[]{0x0000AEEF, 0xCCFFFFFF, 0x0000AEEF},
                                    new float[]{0f, 0.5f, 1f}, Shader.TileMode.CLAMP);
                        }
                        float ph = (now % 4500L) / 4500f;
                        float x = b.left - 900 + ph * (b.width() + 1800);
                        sm.reset();
                        sm.setTranslate(x, 0);
                        grad.setLocalMatrix(sm);
                        shine.setShader(grad);
                        c.drawPath(logoPaths[i], shine);
                    }
                }
            }
            c.restore();
            if (animate && isShown()) postInvalidateDelayed(frameMs(getContext()));
        }
    }

    // ================================================================ backdrop

    /** The page's ground: a deep vertical gradient and three slow ribbons (cyan, magenta, cyan). */
    static final class Backdrop extends View {
        private final Theme th;
        private final Paint fill = new Paint();
        private final Paint line = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        private LinearGradient bg;
        private int bgH;
        boolean animate = true;

        Backdrop(Context c, Theme th) {
            super(c);
            this.th = th;
            line.setStyle(Paint.Style.STROKE);
            line.setStrokeCap(Paint.Cap.ROUND);
        }

        /**
         * The page's ground follows the figures' material (owner, 1.1.652): a light figure wants a dark, neutral
         * ground, a dark figure the blue one. Glass → obsidian (near black, a faint cool light behind the figures);
         * anthracite → the brand's navy.
         */
        private int bgLook = -1;
        static Backdrop live;
        private final int[] winXY = new int[2];
        private final RectF spotDst = new RectF();
        private final Paint spotPaint = new Paint(Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
        private Bitmap spot;
        private int spotLook = -1, spotW, spotH;

        @Override
        protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            live = this;
        }

        @Override
        protected void onDetachedFromWindow() {
            super.onDetachedFromWindow();
            if (live == this) live = null;
        }

        @Override
        protected void onDraw(Canvas c) {
            int w = getWidth(), h = getHeight();
            boolean glass = FigureLook.glass(getContext());
            int lk = glass ? 1 : 0;
            if (bg == null || bgH != h || bgLook != lk) {
                // one navy ground for both materials (owner, 1.1.666): only the spot under the figures differs
                int[] cols = new int[]{th.bgTop, th.bgMid, th.bgBottom};
                bg = new LinearGradient(0, 0, 0, h, cols, new float[]{0f, 0.55f, 1f}, Shader.TileMode.CLAMP);
                bgH = h;
                bgLook = lk;
            }
            fill.setShader(bg);
            c.drawRect(0, 0, w, h, fill);
            // the figures' ground (owner, 1.1.667): the focus board's spot, wider here — it reaches past the figures'
            // view (35 % of its width each side, 22 % of its height) and falls very slowly (FigureLook.spotWide)
            if (Body.figShown && Body.FIG.width() > 0) {
                getLocationInWindow(winXY);
                float ex = Body.FIG.width() * 0.35f, ey = Body.FIG.height() * 0.22f;
                spotDst.set(Body.FIG.left - winXY[0] - ex, Body.FIG.top - winXY[1] - ey,
                        Body.FIG.right - winXY[0] + ex, Body.FIG.bottom - winXY[1] + ey);
                int sw = Math.round(spotDst.width()), sh = Math.round(spotDst.height());
                if (spot == null || spotLook != lk || spotW != sw || spotH != sh) {
                    spot = FigureLook.spotWide(sw, sh, FigureLook.spotWideColor(glass));
                    spotLook = lk;
                    spotW = sw;
                    spotH = sh;
                }
                c.drawBitmap(spot, null, spotDst, spotPaint);
            }
            RadialGradient glow2 = new RadialGradient(w * 0.86f, h * 0.18f, Math.max(w, h) * 0.38f,
                    alpha(VIOLET, glass ? 0x10 : 0x1A), 0x007C5CFF, Shader.TileMode.CLAMP);
            fill.setShader(glow2);
            c.drawRect(0, 0, w, h, fill);
            fill.setShader(null);
            float t = (SystemClock.uptimeMillis() % 60000L) / 60000f;
            int ra = glass ? 2 : 3;     // the ribbons quieter on obsidian
            ribbon(c, w, h, h * 0.80f, h * 0.05f, 1.3f, t, alpha(CYAN, 0x0E * ra), 2.2f);
            ribbon(c, w, h, h * 0.86f, h * 0.04f, 1.8f, -t * 1.4f, alpha(VIOLET, 0x0B * ra), 1.6f);
            ribbon(c, w, h, h * 0.90f, h * 0.03f, 2.4f, t * 2f, alpha(CYAN, 0x09 * ra), 1.2f);
            if (animate && isShown()) postInvalidateDelayed(66);
        }

        private void ribbon(Canvas c, int w, int h, float y0, float amp, float waves, float phase, int color, float sw) {
            path.reset();
            int steps = 48;
            for (int i = 0; i <= steps; i++) {
                float x = w * i / (float) steps;
                float y = y0 + amp * (float) Math.sin((i / (float) steps * waves + phase) * Math.PI * 2);
                if (i == 0) path.moveTo(x, y);
                else path.lineTo(x, y);
            }
            line.setColor(color);
            line.setStrokeWidth(sw * getResources().getDisplayMetrics().density);
            c.drawPath(path, line);
        }
    }

    // ================================================================ body

    /** What the figure shows for each zone now. */
    interface Source {
        /** Fill the zone state: on (chosen), live 0..1 (the envelope now), level % (−1 = no pill), colour. */
        void fill(Body.State s, long now);
    }

    /**
     * The whole figures (owner, 1.1.649), front | back, each zone lit by its own state in the client's own gamut —
     * the one the focus board, the report and the card use (AutoViews.bodyHeat): a woman's violet → magenta pink, a
     * man's blue → cyan; brighter while the zone works.
     */
    static final class Body extends View {
        /** AutoViews.GAMUT_F / GAMUT_M, low end … the optimum (the colour of a zone at full work). */
        // Deep Wave's own (owner, 1.1.696: the hot pink was the loudest thing on a calm blue page): soft lavender at
        // rest → violet at full work, the same family as the page's blues
        // 1.1.697 (owner: balance, not calm): colour as the signal of work — a quiet violet at rest, a rich magenta
        // only while the zone contracts, so the pink means "now" and is never wallpaper
        // 1.1.719: the top a step toward magenta-violet (the pink sat candy-like on the violet page)
        static final int[] GAMUT_F = {0xFF8A7BFF, 0xFFD64AD6};
        static final int[] GAMUT_M = {0xFF7D96FF, 0xFF22E3FF};

        /** A zone's colour on this figure at envelope lv (0 resting … 1 full), like AutoViews.bodyHeat(p ≤ 1). */
        static int zoneColor(boolean female, float lv) {
            int[] g = female ? GAMUT_F : GAMUT_M;
            float x = Math.max(0f, Math.min(1f, lv));
            return mix(g[0], g[1], (float) Math.pow(x, 1.3));
        }

        static final class State {
            final boolean[] on = new boolean[DwModel.ZONES];
            final boolean[] locked = new boolean[DwModel.ZONES];
            final float[] live = new float[DwModel.ZONES];
            final int[] level = new int[DwModel.ZONES];
            int color = CYAN;
            /** The band of light rises through the zones (a running phase / its preview). */
            boolean flow;
            /** Speed of the rising light, cycles a second. */
            float speed = 0.6f;
            /** How the movement inside a zone looks ({@link #flow}). */
            static final int FLOW = 0, CONTRACT = 1, RIPPLE = 2, SETTLE = 3;
            int mode = FLOW;
        }

        static final class Fig {
            Bitmap art;
            /**
             * Per zone: the mask (alpha = coverage) and its soft glow, cut to the zone's box (image px, the glow's
             * box {@code gbox} padded by its blur); null = the zone is not on this side.
             */
            final Bitmap[] mask = new Bitmap[DwModel.ZONES];
            final Bitmap[] glow = new Bitmap[DwModel.ZONES];
            final Rect[] box = new Rect[DwModel.ZONES];
            /**
             * Per zone, in its box: the glass's own light as grey (× the zone colour at draw time — the hue exact,
             * the relief kept) and its sheen (white), alpha = the zone's coverage (owner, 1.1.650).
             */
            final Bitmap[] shade = new Bitmap[DwModel.ZONES];
            final Bitmap[] sheen = new Bitmap[DwModel.ZONES];
            final Rect[] gbox = new Rect[DwModel.ZONES];
            /** Zone + 1 of each idx pixel (hit test), the map's width. */
            byte[] map;
            int mw, mh;
            /**
             * The same pictures pre-shrunk to the size they are drawn at (owner, 1.1.668: the full-size art drawn
             * straight onto a ~3× smaller rect aliased — sharp, grainy, "pixelated"); remade when the scale changes.
             */
            int sk = -1;
            Bitmap artS;
            final Bitmap[] maskS = new Bitmap[DwModel.ZONES], glowS = new Bitmap[DwModel.ZONES];
            final Bitmap[] shadeS = new Bitmap[DwModel.ZONES], sheenS = new Bitmap[DwModel.ZONES];
            final float[] cx = new float[DwModel.ZONES];
            final float[] cy = new float[DwModel.ZONES];
        }

        private final Theme th;
        private final Fig[] figs = new Fig[2];
        private final State st = new State();
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        private final Paint pill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint txt = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF dst = new RectF();
        private final RectF zd = new RectF();
        private final RectF r = new RectF();
        private final Matrix sm = new Matrix();
        private final float[] fx = new float[2], fy = new float[2], fs = new float[2];
        private String sexKey;
        private boolean female = true;
        /** The figures' material when they were loaded (FigureLook). */
        private int look = -1;
        private final FigureLook.Hold hold = new FigureLook.Hold(this, new Relook(this));
        private Source source;
        private ZoneTap tap;
        /** Name / level pills on the zones: off (owner, 1.1.656 — the colour shows the zone, the cards name it). */
        boolean pills = false;

        interface ZoneTap {
            void onZone(int z);
        }

        static final class Relook implements FigureLook.OnLook {
            private final Body b;

            Relook(Body b) {
                this.b = b;
            }

            @Override
            public void onLook(int look) {
                b.relook();
            }
        }

        Body(Context c, Theme th) {
            super(c);
            this.th = th;
            txt.setTextAlign(Paint.Align.CENTER);
            txt.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
        }

        void setSex(boolean female) {
            String key = female ? "female" : "male";
            int lk = FigureLook.get(getContext());
            if (key.equals(sexKey) && lk == look) return;
            sexKey = key;
            look = lk;
            this.female = female;
            figs[0] = cached(getContext(), key + "_front", lk == FigureLook.GLASS);
            figs[1] = cached(getContext(), key + "_back", lk == FigureLook.GLASS);
            invalidate();
        }

        /** The material changed (a hold on the head): the figures again. */
        /** The material's version the figures were made with (Settings → "Вид на фигурите", 1.1.720). */
        int matVer = FigureMaterial.version();

        void relook() {
            matVer = FigureMaterial.version();
            boolean f = female;
            sexKey = null;
            setSex(f);
        }

        /** The figures are big (head to toe): decoded once per side and shared by every screen. */
        private static final java.util.HashMap<String, Fig> CACHE = new java.util.HashMap<String, Fig>();

        static synchronized Fig cached(Context c, String key, boolean glass) {
            String k = key + (glass ? "/glass" : "/classic") + "/" + FigureMaterial.version();
            Fig f = CACHE.get(k);
            if (f == null || f.art == null) {
                // one material in memory at a time: the other one's figures go
                java.util.Iterator<String> it = CACHE.keySet().iterator();
                while (it.hasNext()) if (!it.next().endsWith((glass ? "/glass" : "/classic") + "/" + FigureMaterial.version())) it.remove();
                f = load(c, key, glass);
                if (f.art != null) CACHE.put(k, f);
            }
            return f;
        }

        void setSource(Source s) {
            source = s;
            invalidate();
        }

        void setOnZone(ZoneTap t) {
            tap = t;
        }

        static Fig load(Context c, String key, boolean glass) {
            Fig f = new Fig();
            try {
                // the owner's own material from Settings → "Вид на фигурите" (1.1.720), else the shipped factory art
                f.art = glass ? null : FigureMaterial.art(c, key);
                if (f.art == null) f.art = decode(c, "xems/deepwave/" + key + (glass ? "-art.webp" : "-classic.webp"), true);
                Bitmap ix = decode(c, "xems/deepwave/" + key + "-idx.webp", false);
                if (f.art == null || ix == null) return f;
                int w = ix.getWidth(), h = ix.getHeight();
                int[] px = new int[w * h];
                ix.getPixels(px, 0, w, 0, 0, w, h);
                ix.recycle();
                f.mw = w;
                f.mh = h;
                f.map = new byte[w * h];
                byte[][] cov = new byte[DwModel.ZONES][];
                byte[] gsh = new byte[w * h];      // the report's muscle shading (idx G), the focus board's relief
                double[] sx = new double[DwModel.ZONES], sy = new double[DwModel.ZONES];
                int[] sn = new int[DwModel.ZONES];
                int[] x0 = new int[DwModel.ZONES], y0 = new int[DwModel.ZONES], x1 = new int[DwModel.ZONES], y1 = new int[DwModel.ZONES];
                java.util.Arrays.fill(x0, Integer.MAX_VALUE);
                java.util.Arrays.fill(y0, Integer.MAX_VALUE);
                java.util.Arrays.fill(x1, -1);
                java.util.Arrays.fill(y1, -1);
                // left / right (owner, 1.1.682: each leg and each calf its own zone): the figure's axis = the middle
                // of its zone pixels; on the front view the client's left is the picture's right
                double ax = 0;
                int an = 0;
                for (int i = 0; i < px.length; i++) {
                    if ((px[i] & 0xFF) > 8 && ((px[i] >> 16) & 0xFF) != 0) {
                        ax += i % w;
                        an++;
                    }
                }
                float axis = an > 0 ? (float) (ax / an) : w / 2f;
                boolean front = key.endsWith("front");
                for (int i = 0; i < px.length; i++) {
                    int p = px[i];
                    int b = p & 0xFF;
                    if (b <= 8) continue;
                    boolean picLeft = i % w < axis;
                    int z = zoneOfIdx((p >> 16) & 0xFF, front ? !picLeft : picLeft);
                    if (z < 0) continue;
                    if (cov[z] == null) cov[z] = new byte[w * h];
                    cov[z][i] = (byte) b;
                    gsh[i] = (byte) ((p >> 8) & 0xFF);
                    f.map[i] = (byte) (z + 1);
                    int x = i % w, y = i / w;
                    sx[z] += x;
                    sy[z] += y;
                    sn[z]++;
                    if (x < x0[z]) x0[z] = x;
                    if (x > x1[z]) x1[z] = x;
                    if (y < y0[z]) y0[z] = y;
                    if (y > y1[z]) y1[z] = y;
                }
                for (int z = 0; z < DwModel.ZONES; z++) {
                    if (cov[z] == null || sn[z] < 50) continue;
                    cov[z] = blur(cov[z], w, h, 1);     // a feathered edge, no cut-out rim (owner, 1.1.668)
                    f.cx[z] = (float) (sx[z] / sn[z]);
                    f.cy[z] = (float) (sy[z] / sn[z]);
                    int rad = Math.max(4, w / 60);
                    Rect b = new Rect(x0[z], y0[z], x1[z] + 1, y1[z] + 1);
                    Rect g = new Rect(Math.max(0, b.left - 2 * rad), Math.max(0, b.top - 2 * rad),
                            Math.min(w, b.right + 2 * rad), Math.min(h, b.bottom + 2 * rad));
                    f.box[z] = b;
                    f.gbox[z] = g;
                    f.mask[z] = alphaBitmap(cut(cov[z], w, b), b.width(), b.height());
                    byte[] gc = cut(cov[z], w, g);
                    byte[] gl = blur(gc, g.width(), g.height(), rad);
                    // the glow stays on the body: no coloured haze on the background around the legs (owner, 1.1.702)
                    if (f.art.getWidth() == w && f.art.getHeight() == h) {
                        int[] ap = new int[g.width() * g.height()];
                        f.art.getPixels(ap, 0, g.width(), g.left, g.top, g.width(), g.height());
                        for (int i = 0; i < gl.length; i++) gl[i] = (byte) (((gl[i] & 0xFF) * (ap[i] >>> 24)) / 255);
                    }
                    f.glow[z] = alphaBitmap(gl, g.width(), g.height());
                    light(f, z, cov[z], gsh, w, glass);
                }
            } catch (Throwable t) {
                com.isaigu.gymapp.widget.XemsGuard.report("DwArt.body", t);
            }
            return f;
        }

        /** idx R (suit channel + 1) and the client's side → Deep Wave zone: a leg = thigh (front, back) + glute. */
        static int zoneOfIdx(int r, boolean left) {
            if (r == 2) return DwModel.ABS;
            if (r == 9 || r == 3 || r == 10) return left ? DwModel.LEG_L : DwModel.LEG_R;
            if (r == 4) return left ? DwModel.CALF_L : DwModel.CALF_R;
            return -1;
        }

        /** The glass's light under zone z (art and idx have one size): its grey shade and its sheen. */
        static void light(Fig f, int z, byte[] cov, byte[] gsh, int w, boolean glass) {
            float s0 = glass ? SHADE_0 : 0.20f, sk = glass ? SHADE_K : 1.35f;
            float sf = glass ? SHEEN_FROM : 0.42f, sk2 = glass ? SHEEN_K : 0.6f;
            Rect b = f.box[z];
            if (f.art.getWidth() != w) return;
            int bw = b.width(), bh = b.height();
            // anthracite: the focus board's colouring (owner, 1.1.680 — AutoViews.BodyHeat.shadeOf): the report's own
            // muscle shading l (idx G, 0.5 neutral) — below 0.5 the colour darkened (× 2l), above it lifted toward
            // white ((2l − 1) × 0.55): round volumes, darker edges, a light on top. Older maps (no G): the art's light.
            boolean report = false;
            if (!glass && gsh != null) {
                for (int y = b.top; y < b.bottom && !report; y++) {
                    for (int x = b.left; x < b.right; x++) {
                        if ((gsh[y * w + x] & 0xFF) > 16) { report = true; break; }
                    }
                }
            }
            int[] px = new int[bw * bh];
            f.art.getPixels(px, 0, bw, b.left, b.top, bw, bh);
            int[] sh = new int[bw * bh];
            int[] sn = new int[bw * bh];
            for (int y = 0; y < bh; y++) {
                for (int x = 0; x < bw; x++) {
                    int i = y * bw + x;
                    int c = cov[(b.top + y) * w + b.left + x] & 0xFF;
                    if (report) {
                        float l = (gsh[(b.top + y) * w + b.left + x] & 0xFF) / 255f;
                        // 1.1.699 (owner's photo: a flat pink sticker at full work): a wider ramp, so the light half
                        // of the muscle keeps its gradation instead of clipping to one flat colour
                        // 1.1.720: the owner's own zone colour from the figure tuner (FigureMaterial)
                        float lr = FigureMaterial.relief(l);
                        int g = (int) (255 * Math.min(1f, FigureMaterial.k(lr)));
                        float k2 = FigureMaterial.sheen(lr);
                        sh[i] = c << 24 | g << 16 | g << 8 | g;
                        sn[i] = ((int) (c * k2)) << 24 | 0xFFFFFF;
                        continue;
                    }
                    int p = px[i];
                    float lum = Math.max((p >> 16) & 0xFF, Math.max((p >> 8) & 0xFF, p & 0xFF)) / 255f;
                    // glass: lum^1.5 keeps the gradation in the bright glass (1.1.668: the linear map clipped to a flat fill)
                    float lg = glass ? (float) Math.pow(lum, 1.5) : lum;
                    int g = (int) (255 * Math.max(0f, Math.min(1f, s0 + sk * lg)));
                    float s = Math.max(0f, lum - sf) * sk2;
                    sh[i] = c << 24 | g << 16 | g << 8 | g;
                    sn[i] = ((int) (c * Math.min(1f, s))) << 24 | 0xFFFFFF;
                }
            }
            f.shade[z] = Bitmap.createBitmap(bw, bh, Bitmap.Config.ARGB_8888);
            f.shade[z].setPixels(sh, 0, bw, 0, 0, bw, bh);
            f.sheen[z] = Bitmap.createBitmap(bw, bh, Bitmap.Config.ARGB_8888);
            f.sheen[z].setPixels(sn, 0, bw, 0, 0, bw, bh);
        }

        /**
         * Grey of a zone pixel = SHADE_0 + SHADE_K × the glass's brightness; the sheen starts at SHEEN_FROM. The
         * anthracite (darker art) uses 0.28 + 1.75 × brightness, sheen from 0.42 (owner, 1.1.652: relief on both).
         */
        static final float SHADE_0 = 0.06f, SHADE_K = 0.98f, SHEEN_FROM = 0.62f, SHEEN_K = 0.55f;

        /** The part {@code b} of a w-wide coverage map. */
        static byte[] cut(byte[] a, int w, Rect b) {
            byte[] o = new byte[b.width() * b.height()];
            for (int y = 0; y < b.height(); y++) {
                System.arraycopy(a, (b.top + y) * w + b.left, o, y * b.width(), b.width());
            }
            return o;
        }

        /** Where the figures stand, in window px (for the Backdrop's spot); figShown = a Body is on screen. */
        static final RectF FIG = new RectF();
        static boolean figShown;
        private final int[] winXY = new int[2];

        @Override
        protected void onDetachedFromWindow() {
            super.onDetachedFromWindow();
            figShown = false;
        }

        /** Publish the figures' place at layout, before any drawing (the Backdrop draws first). */
        @Override
        protected void onLayout(boolean changed, int l, int t, int r, int b) {
            super.onLayout(changed, l, t, r, b);
            getLocationInWindow(winXY);
            FIG.set(winXY[0], winXY[1], winXY[0] + (r - l), winXY[1] + (b - t));
            figShown = true;
            if (Backdrop.live != null) Backdrop.live.invalidate();
        }

        private final Paint haloPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final android.graphics.Matrix haloM = new android.graphics.Matrix();
        private android.graphics.RadialGradient haloG;
        private int haloCol;

        /** An elliptic soft light (colour → clear) centred at cx, cy with radii rx, ry. */
        private void halo(Canvas c, float cx, float cy, float rx, float ry, int col) {
            // fades out inside the view: a light cut by its edge would draw a hard line
            rx = Math.min(rx, Math.min(cx, getWidth() - cx));
            ry = Math.min(ry, Math.min(cy, getHeight() - cy));
            if (rx <= 0 || ry <= 0 || (col >>> 24) == 0) return;
            if (haloG == null || haloCol != col) {
                haloG = new android.graphics.RadialGradient(0, 0, 1f, new int[]{col, alpha(col, (col >>> 24) / 2), 0},
                        new float[]{0f, 0.45f, 1f}, android.graphics.Shader.TileMode.CLAMP);
                haloCol = col;
            }
            haloM.setScale(rx, ry);
            haloM.postTranslate(cx, cy);
            haloG.setLocalMatrix(haloM);
            haloPaint.setShader(haloG);
            r.set(cx - rx, cy - ry, cx + rx, cy + ry);
            c.drawOval(r, haloPaint);
            haloPaint.setShader(null);
        }

        /** Where the image-px box {@code b} lands in the view, the figure drawn at {@code d} with scale {@code s}. */
        private RectF at(RectF d, float s, Rect b) {
            zd.set(d.left + b.left * s, d.top + b.top * s, d.left + b.right * s, d.top + b.bottom * s);
            return zd;
        }

        static Bitmap alphaBitmap(byte[] a, int w, int h) {
            int[] px = new int[w * h];
            for (int i = 0; i < px.length; i++) px[i] = (a[i] & 0xFF) << 24 | 0xFFFFFF;
            Bitmap b = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
            b.setPixels(px, 0, w, 0, 0, w, h);
            return b;
        }

        /** Box blur, two passes (horizontal, vertical) of radius r — the glow around a zone. */
        static byte[] blur(byte[] a, int w, int h, int r) {
            int[] tmp = new int[w * h];
            for (int y = 0; y < h; y++) {
                int sum = 0;
                int row = y * w;
                for (int x = -r; x <= r; x++) sum += a[row + Math.min(w - 1, Math.max(0, x))] & 0xFF;
                for (int x = 0; x < w; x++) {
                    tmp[row + x] = sum / (2 * r + 1);
                    int out = x - r, in = x + r + 1;
                    sum += (a[row + Math.min(w - 1, in)] & 0xFF) - (a[row + Math.max(0, out)] & 0xFF);
                }
            }
            byte[] o = new byte[w * h];
            for (int x = 0; x < w; x++) {
                int sum = 0;
                for (int y = -r; y <= r; y++) sum += tmp[Math.min(h - 1, Math.max(0, y)) * w + x];
                for (int y = 0; y < h; y++) {
                    int v = sum / (2 * r + 1);
                    o[y * w + x] = (byte) Math.min(255, v * 3 / 2);
                    int out = y - r, in = y + r + 1;
                    sum += tmp[Math.min(h - 1, in) * w + x] - tmp[Math.max(0, out) * w + x];
                }
            }
            return o;
        }

        private static Bitmap decode(Context c, String asset, boolean premultiplied) throws java.io.IOException {
            InputStream in = c.getAssets().open(asset);
            try {
                BitmapFactory.Options o = new BitmapFactory.Options();
                o.inScaled = false;
                o.inPreferredConfig = Bitmap.Config.ARGB_8888;
                o.inPremultiplied = premultiplied;
                return BitmapFactory.decodeStream(in, null, o);
            } finally {
                in.close();
            }
        }

        @Override
        protected void onDraw(Canvas c) {
            if (figs[0] == null) setSex(true);
            else if (look != FigureLook.get(getContext())) relook();   // switched on another screen
            else if (matVer != FigureMaterial.version()) relook();      // the material set in Settings (1.1.720)
            long now = SystemClock.uptimeMillis();
            for (int z = 0; z < DwModel.ZONES; z++) {
                st.on[z] = false;
                st.locked[z] = false;
                st.live[z] = 0f;
                st.level[z] = -1;
            }
            st.flow = false;
            st.mode = State.FLOW;
            if (source != null) source.fill(st, now);
            int w = getWidth(), h = getHeight();
            float gap = w * 0.02f;
            float cellW = (w - gap) / 2f;
            boolean anim = false;
            // the figures' ground is drawn by the Backdrop (wider than this view can hold): tell it where we are
            getLocationInWindow(winXY);
            if (FIG.left != winXY[0] || FIG.top != winXY[1] || FIG.width() != w || FIG.height() != h || !figShown) {
                FIG.set(winXY[0], winXY[1], winXY[0] + w, winXY[1] + h);
                figShown = true;
                if (Backdrop.live != null) Backdrop.live.invalidate();
            }
            for (int i = 0; i < 2; i++) {
                Fig f = figs[i];
                if (f == null || f.art == null) continue;
                float s = Math.min(cellW / f.art.getWidth(), h / (float) f.art.getHeight());
                float dw = f.art.getWidth() * s, dh = f.art.getHeight() * s;
                float x0 = i * (cellW + gap) + (cellW - dw) / 2f;
                float y0 = (h - dh) / 2f;
                fx[i] = x0;
                fy[i] = y0;
                fs[i] = s;
                dst.set(x0, y0, x0 + dw, y0 + dh);
                shrink(f, s);
                // the ground under the figure is not flat (owner, 1.1.657): a soft lift of light around the body and,
                // behind a chosen zone, a faint breath of its colour — drawn first, the figure lies on it
                boolean glassLook = look == FigureLook.GLASS;
                for (int z = 0; z < DwModel.ZONES; z++) {
                    if (f.box[z] == null || !st.on[z] || st.locked[z]) continue;
                    RectF zb = at(dst, s, f.box[z]);
                    float rz = Math.max(zb.width(), zb.height()) * 0.95f;
                    int a8 = (int) ((glassLook ? 0x22 : 0x2A) * (0.65f + 0.35f * st.live[z]));
                    halo(c, zb.centerX(), zb.centerY(), rz * 1.15f, rz, alpha(zoneColor(female, st.live[z]), a8));
                }
                paint.setXfermode(null);
                paint.setShader(null);
                paint.setColorFilter(null);
                paint.setAlpha(255);
                c.drawBitmap(f.artS, null, dst, paint);
                for (int z = 0; z < DwModel.ZONES; z++) {
                    if (f.mask[z] == null) continue;
                    if (st.locked[z]) {
                        tint(c, f.maskS[z], at(dst, s, f.box[z]), alpha(th.dark ? 0xFF000000 : 0xFFFFFFFF, 0x70), PorterDuff.Mode.SRC_ATOP);
                        continue;
                    }
                    if (!st.on[z]) continue;
                    float lv = st.live[z];
                    int col = zoneColor(female, lv);
                    // the zone itself (owner, 1.1.650): the glass's own light × the colour — the hue exact, every
                    // muscle line and sheen kept — over the glass, stronger with the envelope
                    // anthracite: the zone's own shading carries the relief, so it may cover more (focus: full at the target)
                    // never the full cover: the figure's own relief shows through even at the peak (1.1.699)
                    int k = (int) (255 * (glassLook ? 0.50f + 0.28f * lv : 0.56f + 0.30f * lv));
                    RectF zr = at(dst, s, f.box[z]);
                    if (f.shade[z] != null) {
                        paint.setColorFilter(new android.graphics.PorterDuffColorFilter(col | 0xFF000000, PorterDuff.Mode.MULTIPLY));
                        paint.setAlpha(k);
                        c.drawBitmap(f.shadeS[z], null, zr, paint);
                        paint.setColorFilter(null);
                        c.drawBitmap(f.sheenS[z], null, zr, paint);
                        paint.setAlpha(255);
                    } else {
                        tint(c, f.maskS[z], zr, alpha(col, (int) (90 + 140 * lv)), PorterDuff.Mode.SCREEN);
                    }
                    // a faint glow just around it, by the level (owner, 1.1.668: the old strong glow spilled past the
                    // muscle and read as a sticker, not as part of the figure)
                    tint(c, f.glowS[z], at(dst, s, f.gbox[z]), alpha(col, (int) (10 + 38 * lv)), PorterDuff.Mode.SCREEN);
                    // the movement inside the zone, by what the current does now (st.mode)
                    if (st.flow) {
                        flow(c, f.maskS[z], at(dst, s, f.box[z]), dst, col, now, lv);
                        anim = true;
                    }
                }
            }
            paint.setXfermode(null);
            paint.setShader(null);
            if (pills) drawPills(c);
            hold.draw(c);
            if (source != null && isShown()) postInvalidateDelayed(anim ? frameMs(getContext()) : 120);
        }

        /** Pre-shrinks the figure's pictures to scale s (once per scale). */
        private static void shrink(Fig f, float s) {
            int key = Math.round(s * 2000);
            if (f.sk == key && f.artS != null) return;
            f.sk = key;
            f.artS = fit(f.art, s);
            for (int z = 0; z < DwModel.ZONES; z++) {
                f.maskS[z] = fit(f.mask[z], s);
                f.glowS[z] = fit(f.glow[z], s);
                f.shadeS[z] = fit(f.shade[z], s);
                f.sheenS[z] = fit(f.sheen[z], s);
            }
        }

        /**
         * A smooth downscale: halve with filtering (a 2×2 average each time) while still over twice the target,
         * then one filtered step to the exact size — what a good image viewer does; no grain, no stair-steps.
         */
        static Bitmap fit(Bitmap b, float s) {
            return FigureLook.fit(b, s);
        }

        private void tint(Canvas c, Bitmap mask, RectF d, int color, PorterDuff.Mode mode) {
            paint.setShader(null);
            paint.setColorFilter(new android.graphics.PorterDuffColorFilter(color | 0xFF000000, PorterDuff.Mode.SRC_IN));
            paint.setAlpha((color >>> 24) & 0xFF);
            paint.setXfermode(new PorterDuffXfermode(mode));
            c.drawBitmap(mask, null, d, paint);
            paint.setColorFilter(null);
            paint.setXfermode(null);
            paint.setAlpha(255);
        }

        /**
         * The movement inside a working zone, by what the current does (owner, 1.1.668 — one rising band for
         * everything said nothing and its bright edge looked cut out):
         * CONTRACT (motor phases) — no travelling band: the muscle itself brightens softly with the envelope;
         * FLOW (wave / pump, drainage) — one wide, soft band rising slowly toward the heart;
         * RIPPLE (micro-massage) — fine, faint ripples, quick;
         * SETTLE (release, done) — one very wide, very faint band sinking slowly.
         * Always inside the muscle (SRC_IN on its mask), never a hard edge (the bands fade to clear at both sides).
         */
        private void flow(Canvas c, Bitmap mask, RectF d, RectF fig, int col, long now, float lv) {
            int mode = st.mode;
            float band;
            int a8;
            float dir, speed;
            float soft = 0.35f;     // how much white is mixed into the zone colour
            switch (mode) {
                case State.CONTRACT:
                    band = 0;
                    a8 = (int) (60 * lv);
                    dir = 0;
                    speed = 0;
                    break;
                case State.RIPPLE:
                    band = fig.height() * 0.035f;
                    a8 = (int) (26 + 40 * lv);
                    dir = 1;
                    speed = Math.max(1.2f, st.speed);
                    break;
                case State.SETTLE:
                    band = fig.height() * 0.30f;
                    a8 = (int) (18 + 30 * lv);
                    dir = -1;
                    speed = 0.12f;
                    break;
                default:
                    band = fig.height() * 0.20f;
                    a8 = (int) (30 + 70 * lv);
                    dir = 1;
                    speed = Math.min(0.5f, st.speed);
                    break;
            }
            if (a8 <= 2) return;
            int save = c.saveLayer(d, null);
            paint.setColorFilter(null);
            paint.setAlpha(255);
            c.drawBitmap(mask, null, d, paint);
            int lit = alpha(mix(col, 0xFFFFFFFF, soft), Math.min(255, a8));
            if (band <= 0) {
                paint.setColor(lit);
            } else {
                LinearGradient g = new LinearGradient(0, 0, 0, band,
                        new int[]{0x00FFFFFF & lit, alpha(lit, a8 / 3), lit, alpha(lit, a8 / 3), 0x00FFFFFF & lit},
                        new float[]{0f, 0.25f, 0.5f, 0.75f, 1f}, Shader.TileMode.MIRROR);
                float ph = ((now % 1000000L) / 1000f * speed) % 2f;
                sm.reset();
                sm.setTranslate(0, fig.top - dir * ph * band);
                g.setLocalMatrix(sm);
                paint.setShader(g);
            }
            paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
            c.drawRect(d, paint);
            paint.setShader(null);
            paint.setXfermode(null);
            paint.setColor(0xFFFFFFFF);
            c.restoreToCount(save);
        }

        private void drawPills(Canvas c) {
            float dens = getResources().getDisplayMetrics().density;
            txt.setTextSize(13 * dens);
            // one pill per zone: abdomen on the front, glutes on the back, thighs on the front, calves on the back
            int[][] at = {{0, DwModel.ABS}, {1, DwModel.LEG_L}, {1, DwModel.LEG_R}, {1, DwModel.CALF_L}, {1, DwModel.CALF_R}};
            for (int[] a : at) {
                Fig f = figs[a[0]];
                int z = a[1];
                if (f == null || f.mask[z] == null) continue;
                if (!st.on[z] && !st.locked[z]) continue;
                float x = fx[a[0]] + f.cx[z] * fs[a[0]];
                float y = fy[a[0]] + f.cy[z] * fs[a[0]];
                String s = st.locked[z] ? "⊘ " + DwModel.ZONE[z]
                        : (st.level[z] >= 0 ? DwModel.ZONE[z] + "  " + st.level[z] + "%" : DwModel.ZONE[z]);
                float tw = txt.measureText(s);
                float ph = 26 * dens, pw = tw + 22 * dens;
                r.set(x - pw / 2, y - ph / 2, x + pw / 2, y + ph / 2);
                pill.setStyle(Paint.Style.FILL);
                pill.setColor(th.dark ? 0xCC061229 : 0xE6FFFFFF);
                c.drawRoundRect(r, ph / 2, ph / 2, pill);
                pill.setStyle(Paint.Style.STROKE);
                pill.setStrokeWidth(1.2f * dens);
                pill.setColor(st.locked[z] ? th.hint : alpha(zoneColor(female, 0.35f), 0xCC));
                c.drawRoundRect(r, ph / 2, ph / 2, pill);
                txt.setColor(st.locked[z] ? th.hint : th.text);
                c.drawText(s, x, y + 4.5f * dens, txt);
            }
        }

        /** The zone under a point of the view (−1 = none). */
        int zoneAt(float x, float y) {
            for (int i = 0; i < 2; i++) {
                Fig f = figs[i];
                if (f == null || f.map == null || fs[i] <= 0) continue;
                int px = (int) ((x - fx[i]) / fs[i]), py = (int) ((y - fy[i]) / fs[i]);
                // a finger is wide: look around the point
                int best = -1;
                for (int dy = -12; dy <= 12 && best < 0; dy += 6) {
                    for (int dx = -12; dx <= 12 && best < 0; dx += 6) {
                        int qx = px + dx, qy = py + dy;
                        if (qx < 0 || qy < 0 || qx >= f.mw || qy >= f.mh) continue;
                        int v = f.map[qy * f.mw + qx];
                        if (v > 0) best = v - 1;
                    }
                }
                if (best >= 0) return best;
            }
            return -1;
        }

        /** The figure i's rect in the view (as drawn last). */
        boolean figRect(int i, RectF out) {
            Fig f = figs[i];
            if (f == null || f.art == null || fs[i] <= 0) return false;
            out.set(fx[i], fy[i], fx[i] + f.art.getWidth() * fs[i], fy[i] + f.art.getHeight() * fs[i]);
            return true;
        }

        @Override
        public boolean onTouchEvent(MotionEvent e) {
            int act = e.getActionMasked();
            if (act == MotionEvent.ACTION_DOWN) {
                // a hold on a head switches the figures' material (FigureLook)
                for (int i = 0; i < 2; i++) {
                    if (figRect(i, r) && FigureLook.onHead(r, e.getX(), e.getY())) {
                        hold.down(r, e.getX(), e.getY());
                        return true;
                    }
                }
                return tap != null;
            }
            if (act == MotionEvent.ACTION_MOVE) {
                hold.move(e.getX(), e.getY());
                return true;
            }
            if (act == MotionEvent.ACTION_CANCEL) {
                hold.cancel();
                return true;
            }
            if (act == MotionEvent.ACTION_UP && hold.active()) {
                hold.cancel();
                return true;
            }
            if (tap == null) return false;
            if (act == MotionEvent.ACTION_UP) {
                int z = zoneAt(e.getX(), e.getY());
                if (z >= 0) {
                    performClick();
                    tap.onZone(z);
                }
                return true;
            }
            return true;
        }

        @Override
        public boolean performClick() {
            return super.performClick();
        }
    }

    // ================================================================ ring

    /** Time left on the program: one arc per phase in its colour, done bright, to come dim; a glowing head. */
    static final class Ring extends View {
        private final Theme th;
        private final Paint arc = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint head = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF box = new RectF();
        int[] minutes = new int[0];
        int[] colors = new int[0];
        double elapsed;
        /** 0..1: the envelope now (the inner arc breathes with it). */
        float live;
        int liveColor = CYAN;

        Ring(Context c, Theme th) {
            super(c);
            this.th = th;
            arc.setStyle(Paint.Style.STROKE);
            arc.setStrokeCap(Paint.Cap.BUTT);
            head.setStyle(Paint.Style.FILL);
        }

        @Override
        protected void onDraw(Canvas c) {
            float dens = getResources().getDisplayMetrics().density;
            float size = Math.min(getWidth(), getHeight());
            float sw = Math.max(10 * dens, size * 0.055f);
            float cx = getWidth() / 2f, cy = getHeight() / 2f;
            float rad = size / 2f - sw;
            box.set(cx - rad, cy - rad, cx + rad, cy + rad);
            double total = 0;
            for (int m : minutes) total += m * 60.0;
            if (total <= 0) return;
            float gapDeg = minutes.length > 1 ? 2.2f : 0f;
            float start = -90f;
            double done = Math.min(elapsed, total);
            float headAng = -90f + (float) (done / total * 360.0);
            arc.setStrokeWidth(sw);
            double acc = 0;
            for (int i = 0; i < minutes.length; i++) {
                double len = minutes[i] * 60.0;
                float sweep = (float) (len / total * 360.0) - gapDeg;
                if (sweep <= 0) {
                    acc += len;
                    start += (float) (len / total * 360.0);
                    continue;
                }
                int col = colors[i];
                arc.setColor(alpha(col, th.dark ? 0x38 : 0x40));
                c.drawArc(box, start, sweep, false, arc);
                double inThis = Math.max(0, Math.min(len, done - acc));
                if (inThis > 0) {
                    arc.setColor(col);
                    c.drawArc(box, start, (float) (inThis / len) * sweep, false, arc);
                }
                acc += len;
                start += (float) (len / total * 360.0);
            }
            // the head: where we are, glowing
            double a = Math.toRadians(headAng);
            float hx = cx + rad * (float) Math.cos(a), hy = cy + rad * (float) Math.sin(a);
            head.setShader(new RadialGradient(hx, hy, sw * 1.6f, new int[]{0xFFFFFFFF, alpha(liveColor, 0x99),
                    alpha(liveColor, 0)}, new float[]{0f, 0.4f, 1f}, Shader.TileMode.CLAMP));
            c.drawCircle(hx, hy, sw * 1.6f, head);
            head.setShader(null);
            // the inner breath: the envelope of the zones now
            float inner = rad - sw * 1.4f;
            arc.setStrokeWidth(sw * 0.35f);
            arc.setColor(alpha(liveColor, th.dark ? 0x24 : 0x2A));
            c.drawCircle(cx, cy, inner, arc);
            if (live > 0.01f) {
                arc.setColor(alpha(liveColor, (int) (90 + 160 * live)));
                arc.setStrokeCap(Paint.Cap.ROUND);
                c.drawArc(new RectF(cx - inner, cy - inner, cx + inner, cy + inner), -90f, 360f * live, false, arc);
                arc.setStrokeCap(Paint.Cap.BUTT);
            }
        }
    }

    // ================================================================ meter

    /** A zone's strength now: the track, the level's share of 99 and, inside it, the envelope (live). */
    /**
     * "Ритъм сега" (owner, 1.1.653): the run's live rhythm — one lane per zone that is on (abdomen, glutes, thighs,
     * top-down), each the zone's envelope over one rotation of the zones (3 s past, the rest ahead; 10–45 s) in the
     * client's colour, a "now" line with a dot on each curve; the line above names the zone working now and the next
     * one ("следва Седалище след 3 с"). Ahead of the phase's end the curve fades. Fed every runner tick by DwScreen,
     * moves smoothly between ticks while the run runs.
     */
    static final class Rhythm extends View {
        static final float PAST_S = 3f;
        private final android.graphics.RectF chip = new android.graphics.RectF();
        private final Theme th;
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint line = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint txt = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        int kind = -1;
        final boolean[] on = new boolean[DwModel.ZONES];
        boolean smooth = true, running, female = true;
        /** The pause twitches are on (DwStore.pauseMassage): drawn as small teeth in the rest (1.1.691). */
        boolean pause = true;
        /** The 2nd impulse's share (0..1): the ripples' height. */
        float share = DwModel.PAUSE_PCT / 100f;
        /** A control sits at the right of the title line: the caption goes under the title. */
        boolean headTaken;
        /** Seconds into the phase at {@link #setAt}; seconds left in it. */
        double t, left = 1e9;
        long setAt;

        Rhythm(Context c, Theme th) {
            super(c);
            this.th = th;
            line.setStyle(Paint.Style.STROKE);
            line.setStrokeCap(Paint.Cap.ROUND);
            line.setStrokeJoin(Paint.Join.ROUND);
            txt.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
        }

        void set(int kind, boolean[] zoneOn, boolean smooth, double t, double left, boolean running, boolean female,
                boolean pause, float share) {
            this.pause = pause;
            this.share = share;
            this.kind = kind;
            System.arraycopy(zoneOn, 0, on, 0, on.length);
            this.smooth = smooth;
            this.t = t;
            this.left = left;
            this.running = running;
            this.female = female;
            setAt = SystemClock.uptimeMillis();
            invalidate();
        }

        private float f(int z, double tt) {
            if (tt < 0) return 0f;
            return DwModel.zoneFactor(kind, z, on, tt, smooth);
        }

        /** The pause twitch share of zone z at tt (0 = none). */
        private float tw(int z, double tt) {
            if (!pause || tt < 0) return 0f;
            return DwModel.pauseFactor(kind, z, on, tt, smooth) * share;
        }

        /** Seconds per drawn ripple of the pause twitches (a fixed width on the screen, set per frame). */
        private double rippleS = 0.1;

        /**
         * The drawn curve: the contraction, or in the rest the twitches as low, close, round ripples on the same line
         * (owner, 1.1.692: no second line, no sharp edges) — anchored to time, so they glide with the curve.
         */
        private float g(int z, double tt) {
            float v = f(z, tt), a = tw(z, tt);
            if (a <= 0f) return v;
            double ph = 2 * Math.PI * tt / rippleS;
            // a low, gently undulating swell: lifted off the floor, small round ripples on top
            return Math.max(v, a * (0.32f + 0.22f * (float) (0.5 - 0.5 * Math.cos(ph))));
        }

        // both blue (owner, 1.1.694: the pink was loud, not serious): the contraction the brand cyan, the 2nd
        // impulse's ripples a softer, cooler blue — the shape tells them apart, the tone only helps
        static final int WORK = CYAN, RIPPLE = 0xFF7C9CFF;
        static final int STOPS = 72;

        /** The lane's colours along the window ({@link #STOPS} even stops): cyan ↔ magenta, softly blended. */
        private int[] laneColours(int z, double now, float win, int alphaV) {
            int fine = STOPS * 4;
            float[] m = new float[fine + 1];
            for (int i = 0; i <= fine; i++) {
                double tt = now - PAST_S + win * i / (double) fine;
                float a = tw(z, tt), v = f(z, tt);
                m[i] = a > 0.01f && v < 0.05f ? 1f : (v > 0.01f ? 0f : -1f);   // −1: the floor between, takes the neighbours'
            }
            // the floor between takes the nearer side; then a box blur of ~0.8 s for the soft change
            float last = 0f;
            for (int i = 0; i <= fine; i++) if (m[i] >= 0) last = m[i]; else m[i] = -2 - last;
            float next = 0f;
            for (int i = fine; i >= 0; i--) {
                if (m[i] >= 0) next = m[i];
                else {
                    float prev = -2 - m[i];
                    m[i] = prev == next ? next : 0.5f * (prev + next);
                }
            }
            int r = Math.max(1, Math.round(fine * 0.4f / win));
            int[] out = new int[STOPS];
            for (int k = 0; k < STOPS; k++) {
                int c0 = k * fine / (STOPS - 1);
                float sum = 0;
                int cnt = 0;
                for (int i = Math.max(0, c0 - r); i <= Math.min(fine, c0 + r); i++) {
                    sum += m[i];
                    cnt++;
                }
                out[k] = alpha(mix(WORK, RIPPLE, sum / cnt), alphaV);
            }
            return out;
        }

        /** The words for the middle of the screen: who works now and what comes next (the time moves smoothly). */
        String captionNow() {
            if (kind < 0) return "";
            double now = t + (running ? (SystemClock.uptimeMillis() - setAt) / 1000.0 : 0);
            return caption(now);
        }

        private boolean twitching(double tt) {
            for (int z = 0; z < DwModel.ZONES; z++) if (on[z] && tw(z, tt) > 0.02f) return true;
            return false;
        }

        static String num(double v) {
            double r = Math.round(v * 10) / 10.0;
            return r == Math.floor(r) ? String.valueOf((long) r) : String.valueOf(r).replace('.', ',');
        }

        /** The zone working at tt (−1 = none). */
        private int working(double tt) {
            int best = -1;
            float bv = 0.05f;
            for (int z = 0; z < DwModel.ZONES; z++) {
                if (!on[z]) continue;
                float v = f(z, tt);
                if (v > bv) {
                    bv = v;
                    best = z;
                }
            }
            return best;
        }

        /** The line above the lanes: now and next. */
        private String caption(double now) {
            int cur = working(now);
            int n = DwModel.turns(on);             // both calves are one turn
            double lim = Math.min(left, 60);
            for (double d = 0.1; d < lim; d += 0.1) {
                int w = working(now + d);
                if (w != cur) {
                    int s = (int) Math.ceil(d);
                    if (w < 0) return cur >= 0 ? DwModel.turnName(cur) + " стяга · още " + s + " с" : "";
                    if (n == 1 || cur < 0) return (cur < 0 ? (twitching(now) ? "втори импулс · " : "почивка · ") : "")
                            + "следващо стягане след " + s + " с";
                    return DwModel.turnName(cur) + " · следва " + DwModel.turnName(w).toLowerCase() + " след " + s + " с";
                }
            }
            return cur >= 0 ? DwModel.turnName(cur) + " работи" : (twitching(now) ? "втори импулс" : "почивка");
        }

        @Override
        protected void onDraw(Canvas c) {
            if (kind < 0) return;
            float d = getResources().getDisplayMetrics().density;
            int w = getWidth(), h = getHeight();
            double now = t + (running ? (SystemClock.uptimeMillis() - setAt) / 1000.0 : 0);
            double leftNow = left - (now - t);
            int n = 0;
            for (boolean b : on) if (b) n++;
            // the window: one whole rotation of the zones and a bit, 10–45 s
            double cyc = n > 0 ? DwModel.cycle(kind, n, smooth) : 12;
            final float WINDOW_S = (float) Math.max(10, Math.min(45, cyc * 1.15 + PAST_S));
            // the graph only (owner, 1.1.693): the words — now / next — are in the phase's text in the middle
            if (n == 0) return;
            float top = 4 * d, labelW = 0;
            txt.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            txt.setTextSize(11 * d);
            for (int z = 0; z < DwModel.ZONES; z++) if (on[z]) labelW = Math.max(labelW, txt.measureText(DwModel.ZONE[z]));
            float x0 = labelW + 10 * d, x1 = w;
            float legendH = 0;
            boolean legend = false;
            float laneH = Math.min((h - top - (legend ? legendH : 0)) / n, (n == 1 ? 220 : 120) * d);
            float gap = 8 * d;
            float nowX = x0 + (x1 - x0) * (PAST_S / WINDOW_S);
            float endX = (float) (nowX + (x1 - x0) * (leftNow / WINDOW_S));
            int col = Body.zoneColor(female, 1f);
            int lane = 0;
            rippleS = WINDOW_S * (6 * d) / Math.max(1f, x1 - x0);   // one ripple every 6 dp
            int steps = Math.max(140, (int) ((x1 - x0) / d));          // ≥ 8 points per ripple: round, never jagged
            for (int z = 0; z < DwModel.ZONES; z++) {
                if (!on[z]) continue;
                float ly = top + lane * laneH, base = ly + laneH - gap / 2, peak = ly + gap / 2 + 2 * d;
                // the lane's floor
                line.setStrokeWidth(1 * d);
                line.setColor(th.stroke);
                c.drawLine(x0, base, x1, base, line);
                txt.setTextAlign(Paint.Align.LEFT);
                txt.setColor(th.muted);
                c.drawText(DwModel.ZONE[z], 0, base - 3 * d, txt);
                // the envelope over the window
                path.reset();
                path.moveTo(x0, base);
                float nowY = base;
                for (int i = 0; i <= steps; i++) {
                    float x = x0 + (x1 - x0) * i / steps;
                    double tt = now - PAST_S + WINDOW_S * i / (double) steps;
                    float y = base - (base - peak) * g(z, tt);
                    path.lineTo(x, y);
                }
                float v0 = g(z, now);
                nowY = base - (base - peak) * v0;
                path.lineTo(x1, base);
                path.close();
                // the colour along the time: cyan where the zone contracts, magenta where it gets the pause ripples,
                // blended over ~0.8 s (owner, 1.1.693: a soft change, not a cut)
                int[] cols = laneColours(z, now, WINDOW_S, 0xFF);
                int[] soft = laneColours(z, now, WINDOW_S, 0x70);
                // opaque paint under the shader: the paint's alpha multiplies the gradient, and the last frame left it at
                // the dim rectangles' 0x40 / 0x80 — the first lane came out paler than the others (owner, 1.1.691)
                fill.setColor(0xFFFFFFFF);
                fill.setShader(new android.graphics.ComposeShader(
                        new LinearGradient(0, peak, 0, base, 0xFF000000, 0x14000000, Shader.TileMode.CLAMP),
                        new LinearGradient(x0, 0, x1, 0, soft, null, Shader.TileMode.CLAMP), PorterDuff.Mode.SRC_IN));
                c.drawPath(path, fill);
                fill.setShader(null);
                // the outline (the path without its closing edges)
                path.reset();
                for (int i = 0; i <= steps; i++) {
                    float x = x0 + (x1 - x0) * i / steps;
                    double tt = now - PAST_S + WINDOW_S * i / (double) steps;
                    float y = base - (base - peak) * g(z, tt);
                    if (i == 0) path.moveTo(x, y);
                    else path.lineTo(x, y);
                }
                // the outline with the same soft glow on every lane (owner, 1.1.691: the lanes looked different)
                int[] glow = laneColours(z, now, WINDOW_S, 0x30);
                line.setColor(0xFFFFFFFF);
                line.setStrokeWidth(7 * d);
                line.setShader(new LinearGradient(x0, 0, x1, 0, glow, null, Shader.TileMode.CLAMP));
                c.drawPath(path, line);
                line.setStrokeWidth(2 * d);
                line.setShader(new LinearGradient(x0, 0, x1, 0, cols, null, Shader.TileMode.CLAMP));
                c.drawPath(path, line);
                line.setShader(null);
                // the dot at "now", in the colour of the moment
                int nowCol = cols[Math.round((cols.length - 1) * PAST_S / WINDOW_S)];
                fill.setColor(alpha(nowCol, 0x55));
                c.drawCircle(nowX, nowY, 7 * d * (0.6f + 0.4f * v0), fill);
                fill.setColor(0xFFFFFFFF);
                c.drawCircle(nowX, nowY, 3 * d, fill);
                lane++;
            }
            // past: dimmed; after the phase's end: faded
            fill.setColor(alpha(0xFF000000, 0x40));
            c.drawRect(x0, top, nowX, top + laneH * n, fill);
            if (endX < x1) {
                fill.setColor(alpha(0xFF000000, 0x80));
                c.drawRect(Math.max(nowX, endX), top, x1, top + laneH * n, fill);
            }
            line.setStrokeWidth(1.5f * d);
            line.setColor(alpha(th.text, 0x99));
            c.drawLine(nowX, top - 4 * d, nowX, top + laneH * n, line);
            if (legend) {
                float[] e = DwModel.env(kind, smooth);
                double rest = Math.max(0, cyc - DwModel.on(e));
                boolean massage = pause && DwModel.pauseSeconds(kind, on, smooth) > 0;
                String[] parts = {"↑ " + num(e[0]) + " с", "задържане " + num(e[1]) + " с", "↓ " + num(e[2]) + " с",
                        (massage ? "почивка с масаж " : "почивка ") + num(rest) + " с"};
                txt.setTextSize(12 * d);
                txt.setTypeface(Typeface.DEFAULT);
                float tw = 0;
                for (String p : parts) tw += txt.measureText(p) + 20 * d + 8 * d;
                float sc = Math.min(1f, (w + 8 * d) / tw);
                txt.setTextSize(12 * d * sc);
                float x = 0, cy = top + laneH * n + legendH / 2 + 4 * d;
                for (int i = 0; i < parts.length; i++) {
                    float pw = txt.measureText(parts[i]) + 20 * d * sc;
                    chip.set(x, cy - 13 * d, x + pw, cy + 13 * d);
                    fill.setColor(i == 3 ? alpha(th.text, 0x10) : alpha(col, 0x22));
                    c.drawRoundRect(chip, 13 * d, 13 * d, fill);
                    txt.setTextAlign(Paint.Align.CENTER);
                    txt.setColor(i == 3 ? th.muted : th.text);
                    c.drawText(parts[i], chip.centerX(), cy + 4 * d * sc, txt);
                    x += pw + 8 * d * sc;
                }
                txt.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            }
            if (running && isShown()) postInvalidateDelayed(frameMs(getContext()));
        }
    }

    static final class Meter extends View {
        private final Theme th;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();
        int color = CYAN;
        float level;   // 0..1 of the level scale shown
        float live;    // 0..1 envelope

        Meter(Context c, Theme th) {
            super(c);
            this.th = th;
        }

        @Override
        protected void onDraw(Canvas c) {
            float h = getHeight(), w = getWidth(), rad = h / 2f;
            r.set(0, 0, w, h);
            p.setShader(null);
            p.setColor(th.dark ? 0x1AFFFFFF : 0x140B2348);
            c.drawRoundRect(r, rad, rad, p);
            float lw = Math.max(h, w * Math.min(1f, level));
            r.set(0, 0, lw, h);
            p.setColor(alpha(color, 0x55));
            c.drawRoundRect(r, rad, rad, p);
            float vw = lw * Math.min(1f, live);
            if (vw > h * 0.5f) {
                r.set(0, 0, vw, h);
                p.setColor(0xFFFFFFFF);                     // opaque under the shader (it kept the track's 0x55)
                p.setShader(new LinearGradient(0, 0, vw, 0, mix(color, 0xFFFFFFFF, 0.1f), mix(color, 0xFFFFFFFF, 0.45f),
                        Shader.TileMode.CLAMP));
                c.drawRoundRect(r, rad, rad, p);
                p.setShader(null);
            }
        }
    }

    // ================================================================ glyphs

    /** The programs' line icons (DwModel.G_*), drawn in a 24-unit box. */
    static final class Glyph extends View {
        private final Paint s = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint disc = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path p = new Path();
        private final RectF r = new RectF();
        int type;
        int color;
        boolean solid;

        Glyph(Context c, int type, int color) {
            super(c);
            this.type = type;
            this.color = color;
            s.setStyle(Paint.Style.STROKE);
            s.setStrokeCap(Paint.Cap.ROUND);
            s.setStrokeJoin(Paint.Join.ROUND);
        }

        @Override
        protected void onDraw(Canvas c) {
            float size = Math.min(getWidth(), getHeight());
            float cx = getWidth() / 2f, cy = getHeight() / 2f;
            disc.setShader(new RadialGradient(cx, cy * 0.8f, size * 0.62f, alpha(color, solid ? 0xFF : 0x55),
                    alpha(color, solid ? 0xB0 : 0x14), Shader.TileMode.CLAMP));
            c.drawCircle(cx, cy, size / 2f, disc);
            disc.setShader(null);
            disc.setStyle(Paint.Style.STROKE);
            disc.setStrokeWidth(size * 0.03f);
            disc.setColor(alpha(color, 0x99));
            c.drawCircle(cx, cy, size / 2f - size * 0.02f, disc);
            disc.setStyle(Paint.Style.FILL);
            float k = size * 0.62f / 24f;
            c.save();
            c.translate(cx - 12 * k, cy - 12 * k);
            c.scale(k, k);
            s.setStrokeWidth(1.8f);
            s.setColor(solid ? 0xFFFFFFFF : mix(color, 0xFFFFFFFF, 0.35f));
            glyph(c);
            c.restore();
        }

        private void glyph(Canvas c) {
            p.reset();
            switch (type) {
                case DwModel.G_LIFT:      // the curve of the glutes with an arrow up
                    p.moveTo(3, 15);
                    p.cubicTo(3, 9, 11, 9, 12, 15);
                    p.cubicTo(13, 9, 21, 9, 21, 15);
                    p.cubicTo(21, 19, 16, 21, 12, 19);
                    p.cubicTo(8, 21, 3, 19, 3, 15);
                    c.drawPath(p, s);
                    c.drawLine(12, 8, 12, 2.5f, s);
                    c.drawLine(9.5f, 5, 12, 2.5f, s);
                    c.drawLine(14.5f, 5, 12, 2.5f, s);
                    break;
                case DwModel.G_SHAPE:     // an hourglass silhouette
                    p.moveTo(7, 2.5f);
                    p.cubicTo(7, 8, 10, 10, 10, 12);
                    p.cubicTo(10, 14, 5, 16, 5, 21.5f);
                    p.moveTo(17, 2.5f);
                    p.cubicTo(17, 8, 14, 10, 14, 12);
                    p.cubicTo(14, 14, 19, 16, 19, 21.5f);
                    c.drawPath(p, s);
                    break;
                case DwModel.G_DRAIN:     // a drop over waves
                    p.moveTo(12, 2.5f);
                    p.cubicTo(8, 8, 7.5f, 10, 7.5f, 11.5f);
                    p.cubicTo(7.5f, 14, 9.5f, 15.5f, 12, 15.5f);
                    p.cubicTo(14.5f, 15.5f, 16.5f, 14, 16.5f, 11.5f);
                    p.cubicTo(16.5f, 10, 16, 8, 12, 2.5f);
                    c.drawPath(p, s);
                    wave(c, 19f, 2.2f);
                    break;
                case DwModel.G_SMOOTH:    // smooth skin: three parallel waves and sparkles
                    wave(c, 9f, 1.6f);
                    wave(c, 14f, 1.6f);
                    wave(c, 19f, 1.6f);
                    c.drawLine(18.5f, 2.5f, 18.5f, 6.5f, s);
                    c.drawLine(16.5f, 4.5f, 20.5f, 4.5f, s);
                    break;
                case DwModel.G_RENEW:     // a circle arrow with a spark
                    r.set(4, 4, 20, 20);
                    c.drawArc(r, -60, 290, false, s);
                    c.drawLine(18.8f, 5.5f, 19.5f, 10, s);
                    c.drawLine(18.8f, 5.5f, 14.6f, 6.6f, s);
                    c.drawLine(12, 9, 12, 15, s);
                    c.drawLine(9, 12, 15, 12, s);
                    break;
                case DwModel.G_MAMA:      // a heart with a small heart
                    p.moveTo(12, 20.5f);
                    p.cubicTo(5, 15.5f, 2.5f, 12, 2.5f, 8.5f);
                    p.cubicTo(2.5f, 5.5f, 5, 3.5f, 7.5f, 3.5f);
                    p.cubicTo(9.5f, 3.5f, 11, 4.5f, 12, 6.5f);
                    p.cubicTo(13, 4.5f, 14.5f, 3.5f, 16.5f, 3.5f);
                    p.cubicTo(19, 3.5f, 21.5f, 5.5f, 21.5f, 8.5f);
                    p.cubicTo(21.5f, 12, 19, 15.5f, 12, 20.5f);
                    c.drawPath(p, s);
                    p.reset();
                    p.moveTo(12, 14);
                    p.cubicTo(9.5f, 12.2f, 8.8f, 11, 8.8f, 9.8f);
                    p.cubicTo(8.8f, 8.6f, 10.6f, 8, 12, 9.6f);
                    p.cubicTo(13.4f, 8, 15.2f, 8.6f, 15.2f, 9.8f);
                    p.cubicTo(15.2f, 11, 14.5f, 12.2f, 12, 14);
                    c.drawPath(p, s);
                    break;
                case DwModel.G_CORE:      // the pelvic bowl with an arrow up inside
                    p.moveTo(3, 6);
                    p.cubicTo(3, 15, 7, 20, 12, 20);
                    p.cubicTo(17, 20, 21, 15, 21, 6);
                    c.drawPath(p, s);
                    c.drawLine(12, 16, 12, 7, s);
                    c.drawLine(9.5f, 9.5f, 12, 7, s);
                    c.drawLine(14.5f, 9.5f, 12, 7, s);
                    break;
                default:                  // flat: the waist with arrows in
                    p.moveTo(8, 2.5f);
                    p.cubicTo(8, 8, 9.5f, 9, 9.5f, 12);
                    p.cubicTo(9.5f, 15, 8, 16, 8, 21.5f);
                    p.moveTo(16, 2.5f);
                    p.cubicTo(16, 8, 14.5f, 9, 14.5f, 12);
                    p.cubicTo(14.5f, 15, 16, 16, 16, 21.5f);
                    c.drawPath(p, s);
                    c.drawLine(2.5f, 12, 6.5f, 12, s);
                    c.drawLine(4.5f, 10, 6.5f, 12, s);
                    c.drawLine(4.5f, 14, 6.5f, 12, s);
                    c.drawLine(21.5f, 12, 17.5f, 12, s);
                    c.drawLine(19.5f, 10, 17.5f, 12, s);
                    c.drawLine(19.5f, 14, 17.5f, 12, s);
                    break;
            }
        }

        private void wave(Canvas c, float y, float amp) {
            p.reset();
            p.moveTo(2.5f, y);
            p.cubicTo(5.5f, y - amp * 2, 8.5f, y - amp * 2, 12, y);
            p.cubicTo(15.5f, y + amp * 2, 18.5f, y + amp * 2, 21.5f, y);
            c.drawPath(p, s);
        }
    }

    // ================================================================ strip

    /** The program's phases in a row, each its colour and length; done bright, a marker at now; names under. */
    static final class Strip extends View {
        private final Theme th;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint txt = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();
        int[] minutes = new int[0];
        int[] colors = new int[0];
        String[] names = new String[0];
        /** Seconds done (−1 = a plan, no progress); the phase lit in a preview (−1 = none). */
        double elapsed = -1;
        int lit = -1;

        Strip(Context c, Theme th) {
            super(c);
            this.th = th;
            txt.setTextAlign(Paint.Align.CENTER);
        }

        @Override
        protected void onDraw(Canvas c) {
            float dens = getResources().getDisplayMetrics().density;
            double total = 0;
            for (int m : minutes) total += m;
            if (total <= 0) return;
            float w = getWidth();
            float barH = 10 * dens, gap = 4 * dens;
            float usable = w - gap * (minutes.length - 1);
            float x = 0;
            double acc = 0;
            txt.setTextSize(12 * dens);
            for (int i = 0; i < minutes.length; i++) {
                float sw = (float) (usable * minutes[i] / total);
                r.set(x, 0, x + sw, barH);
                boolean dim = elapsed >= 0 ? false : (lit >= 0 && lit != i);
                p.setColor(alpha(colors[i], dim ? 0x55 : (elapsed >= 0 ? (th.dark ? 0x40 : 0x48) : 0xE6)));
                c.drawRoundRect(r, barH / 2, barH / 2, p);
                if (elapsed >= 0) {
                    double from = acc * 60.0, len = minutes[i] * 60.0;
                    double in = Math.max(0, Math.min(len, elapsed - from));
                    if (in > 0) {
                        r.set(x, 0, x + (float) (sw * in / len), barH);
                        p.setColor(colors[i]);
                        c.drawRoundRect(r, barH / 2, barH / 2, p);
                    }
                }
                boolean now = elapsed >= 0 ? (elapsed >= acc * 60 && elapsed < (acc + minutes[i]) * 60) : lit == i;
                String label = names[i] + " · " + minutes[i];
                txt.setFakeBoldText(now);
                txt.setColor(now ? th.text : th.muted);
                if (txt.measureText(label) > sw - 4 * dens) label = String.valueOf(minutes[i]);
                c.drawText(label, x + sw / 2, barH + 18 * dens, txt);
                acc += minutes[i];
                x += sw + gap;
            }
            if (elapsed >= 0) {
                float mx = (float) (Math.min(elapsed, total * 60) / (total * 60)) * w;
                p.setColor(th.text);
                c.drawCircle(Math.max(5 * dens, Math.min(w - 5 * dens, mx)), barH / 2, 6.5f * dens, p);
                p.setColor(th.dark ? NAVY : 0xFFFFFFFF);
                c.drawCircle(Math.max(5 * dens, Math.min(w - 5 * dens, mx)), barH / 2, 3f * dens, p);
            }
        }
    }

    /** A colour as an opaque int with this luminance check (text on it): white or navy. */
    static int onColor(int c) {
        double l = (0.299 * Color.red(c) + 0.587 * Color.green(c) + 0.114 * Color.blue(c)) / 255.0;
        return l > 0.62 ? NAVY : 0xFFFFFFFF;
    }
}
