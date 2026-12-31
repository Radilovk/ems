package com.isaigu.gymapp.bodytech;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;

import java.io.InputStream;

/**
 * The figures' material as the owner sets it (owner, 1.1.720 — "I set the material myself, with sliders, in the
 * settings"): the same steps as the figure tuner page and scripts/figure_material.py. The factory look ({@link #DEF})
 * is baked into the shipped art; a tablet whose owner moved a slider in Settings → "Вид на фигурите"
 * ({@link FigureTuner}) renders its own art from the sources in assets/xems/figmat/ (the drawing's lightness, its two
 * blurs, alpha, the zones' cover, the rim and the edge band) — the focus board (ai/AutoViews.BodyHeat) and Deep Wave
 * (DwArt.Body) take it from {@link #art}. The working zones' colour ({@link #shade}) follows the zone values on every
 * tablet. Prefs "xems_figure_mat", one float per key.
 */
public final class FigureMaterial {
    public static final String[] KEYS = {
            "exposure", "contrast", "shadows", "highlights", "temp", "gloss", "broad", "zSmooth",
            "pivot", "gamma", "blacks", "whites", "fine", "tint", "toneHue", "toneAmt",
            "glossFrom", "glossSharp", "rim", "rimHue", "opacity", "edgeOpacity", "glassDark",
            "zBright", "zContrast", "zDepth", "zRelief", "zSheen", "zSheenSharp", "zOpacity"};
    static final int EXPOSURE = 0, CONTRAST = 1, SHADOWS = 2, HIGHLIGHTS = 3, TEMP = 4, GLOSS = 5, BROAD = 6,
            ZSMOOTH = 7, PIVOT = 8, GAMMA = 9, BLACKS = 10, WHITES = 11, FINE = 12, TINT = 13, TONE_HUE = 14,
            TONE_AMT = 15, GLOSS_FROM = 16, GLOSS_SHARP = 17, RIM = 18, RIM_HUE = 19, OPACITY = 20, EDGE_OPACITY = 21,
            GLASS_DARK = 22, ZBRIGHT = 23, ZCONTRAST = 24, ZDEPTH = 25, ZRELIEF = 26, ZSHEEN = 27, ZSHEEN_SHARP = 28,
            ZOPACITY = 29;
    /** The factory look: the owner's own values from the tuner (keep in step with figure_material.DEFAULT). */
    static final float[] DEF = {
            -0.02f, 1.15f, 0.12f, -1f, -1f, 0f, 1.29f, 0.39f,
            0.215f, 1.1f, 0f, 0.925f, 1.25f, 0.39f, 360f, 0f,
            0.26f, 0.65f, 0.14f, 195f, 0.9f, 0.91f, 0.12f,
            0f, 1f, 0.5f, 1.39f, 0.34f, 1.45f, 0.98f};
    /** The drawing untouched (the tuner's start). */
    static final float[] RAW = {
            0f, 1f, 0f, 0f, 0f, 0f, 1f, 0f,
            0.2f, 1f, 0f, 1f, 1f, 0f, 215f, 0f,
            0.45f, 2f, 0f, 195f, 1f, 0f, 0f,
            0f, 1f, 0.3f, 1f, 0.26f, 1.4f, 1f};
    static final float[] MIN = {
            -0.3f, 0.2f, -1f, -1f, -1f, 0f, 0f, 0f,
            0.05f, 0.4f, 0f, 0.15f, 0f, -1f, 0f, 0f,
            0.05f, 0.5f, 0f, 0f, 0f, 0f, 0f,
            -0.2f, 0.1f, 0f, 0f, 0f, 0.5f, 0f};
    static final float[] MAX = {
            0.3f, 2.5f, 1f, 1f, 1f, 1f, 2.5f, 1f,
            0.6f, 2.5f, 0.35f, 1f, 2.5f, 1f, 360f, 1f,
            0.9f, 6f, 1f, 360f, 1f, 1f, 1f,
            0.2f, 2.5f, 1f, 2.5f, 1f, 5f, 1f};

    private static final String PREFS = "xems_figure_mat";
    static final float[] P = DEF.clone();
    private static boolean loaded;
    private static int version;

    private FigureMaterial() {}

    static synchronized void ensure(Context c) {
        if (loaded || c == null) return;
        loaded = true;
        try {
            SharedPreferences sp = c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            for (int i = 0; i < KEYS.length; i++) P[i] = sp.getFloat(KEYS[i], DEF[i]);
        } catch (Throwable ignored) {
        }
    }

    /** Bumped on every change: the figures on screen re-render when it moves. */
    public static int version() {
        return version;
    }

    public static float get(Context c, int i) {
        ensure(c);
        return P[i];
    }

    /** A value while a slider moves (not saved yet). */
    static void setLive(int i, float v) {
        P[i] = Math.max(MIN[i], Math.min(MAX[i], v));
    }

    /** Save every value (a slider let go, a look picked); the figures on screen follow. */
    static void save(Context c) {
        try {
            SharedPreferences.Editor e = c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                    .edit();
            for (int i = 0; i < KEYS.length; i++) e.putFloat(KEYS[i], P[i]);
            e.apply();
        } catch (Throwable ignored) {
        }
        version++;
    }

    static void use(Context c, float[] vals) {
        System.arraycopy(vals, 0, P, 0, P.length);
        save(c);
    }

    /** Did the owner move anything away from the factory look? */
    public static boolean custom(Context c) {
        ensure(c);
        for (int i = 0; i < P.length; i++) if (Math.abs(P[i] - DEF[i]) > 1e-4f) return true;
        return false;
    }

    // ---------------------------------------------------------------- the working zones' colour

    /** The zone's shade l (0…1, 0.5 = the colour) with the relief applied. */
    public static float relief(float l) {
        return Math.max(0f, Math.min(1f, 0.5f + (l - 0.5f) * P[ZRELIEF]));
    }

    /** How much of the colour shows at relief-applied shade l (zDepth at 0, 1 from mid up). */
    public static float k(float l) {
        return P[ZDEPTH] + (1f - P[ZDEPTH]) * 2f * Math.min(l, 0.5f);
    }

    /** The white sheen at relief-applied shade l. */
    public static float sheen(float l) {
        return l > 0.5f ? P[ZSHEEN] * (float) Math.pow((l - 0.5f) / 0.5f, P[ZSHEEN_SHARP]) : 0f;
    }

    /** Colour c (ARGB) at the map's shade l (0…1) with the given alpha (× the colour's density). */
    public static int shade(int c, float l0, int alpha) {
        float l = relief(l0);
        float k = k(l), w = sheen(l);
        int r = (int) (((c >> 16) & 0xFF) * k * (1 - w) + 255 * w);
        int g = (int) (((c >> 8) & 0xFF) * k * (1 - w) + 255 * w);
        int b = (int) ((c & 0xFF) * k * (1 - w) + 255 * w);
        int a = Math.max(0, Math.min(255, (int) (alpha * P[ZOPACITY] + 0.5f)));
        return (a << 24) | (Math.min(255, r) << 16) | (Math.min(255, g) << 8) | Math.min(255, b);
    }

    // ---------------------------------------------------------------- the body's own material

    /** One view's sources (bytes 0…255): the drawing's lightness, its blurs, alpha, zone cover, rim, edge band. */
    static final class Src {
        int w, h;
        byte[] l, b1, b2, a, zc, rim, fr;
    }

    private static final java.util.HashMap<String, Src> SRC = new java.util.HashMap<String, Src>();

    static synchronized Src src(Context c, String key) {
        Src s = SRC.get(key);
        if (s != null) return s;
        try {
            Bitmap m = decode(c, "xems/figmat/" + key + "-mat.webp");
            Bitmap e = decode(c, "xems/figmat/" + key + "-edge.webp");
            if (m == null || e == null) return null;
            s = new Src();
            s.w = m.getWidth();
            s.h = m.getHeight();
            int n = s.w * s.h;
            int[] px = new int[n];
            m.getPixels(px, 0, s.w, 0, 0, s.w, s.h);
            s.l = new byte[n];
            s.b1 = new byte[n];
            s.b2 = new byte[n];
            s.a = new byte[n];
            for (int i = 0; i < n; i++) {
                int p = px[i];
                s.a[i] = (byte) (p >>> 24);
                s.l[i] = (byte) (p >> 16);
                s.b1[i] = (byte) (p >> 8);
                s.b2[i] = (byte) p;
            }
            m.recycle();
            s.zc = new byte[n];
            s.rim = new byte[n];
            s.fr = new byte[n];
            if (e.getWidth() == s.w && e.getHeight() == s.h) {
                e.getPixels(px, 0, s.w, 0, 0, s.w, s.h);
                for (int i = 0; i < n; i++) {
                    int p = px[i];
                    s.zc[i] = (byte) (p >> 16);
                    s.rim[i] = (byte) (p >> 8);
                    s.fr[i] = (byte) p;
                }
            }
            e.recycle();
            if (SRC.size() >= 4) SRC.clear();
            SRC.put(key, s);
        } catch (Throwable t) {
            com.isaigu.gymapp.widget.XemsGuard.report("FigureMaterial.src", t);
            return null;
        }
        return s;
    }

    private static Bitmap decode(Context c, String asset) throws java.io.IOException {
        InputStream in = c.getAssets().open(asset);
        try {
            BitmapFactory.Options o = new BitmapFactory.Options();
            o.inScaled = false;
            o.inPreferredConfig = Bitmap.Config.ARGB_8888;
            o.inPremultiplied = false;
            return BitmapFactory.decodeStream(in, null, o);
        } finally {
            in.close();
        }
    }

    /**
     * The owner's own art of one view, full size — or null when the factory look is on (the shipped art is that look)
     * or the sources are missing.
     */
    public static Bitmap art(Context c, String key) {
        try {
            if (!custom(c)) return null;
            Src s = src(c, key);
            if (s == null) return null;
            int[] px = new int[s.w * s.h];
            render(s, P, 1, px);
            return Bitmap.createBitmap(px, s.w, s.h, Bitmap.Config.ARGB_8888);
        } catch (Throwable t) {
            com.isaigu.gymapp.widget.XemsGuard.report("FigureMaterial.art", t);
            return null;
        }
    }

    static float[] hsl(float h, float s, float l) {
        float[] o = new float[3];
        int[] n = {0, 8, 4};
        float a = s * Math.min(l, 1 - l);
        for (int j = 0; j < 3; j++) {
            float k = (n[j] + h / 30f) % 12f;
            o[j] = l - a * Math.max(-1f, Math.min(Math.min(k - 3f, 9f - k), 1f));
        }
        return o;
    }

    private static float sm(float e0, float e1, float x) {
        float t = Math.max(0f, Math.min(1f, (x - e0) / (e1 - e0)));
        return t * t * (3 - 2 * t);
    }

    /**
     * The material into {@code out} (ARGB, unpremultiplied), every {@code step}-th pixel of the sources in both
     * directions (2 = a half-size preview): out is (w / step) × (h / step).
     */
    static void render(Src s, float[] Q, int step, int[] out) {
        int ow = s.w / step, oh = s.h / step;
        float[] tone = hsl(Q[TONE_HUE], 0.55f, 0.5f), rimc = hsl(Q[RIM_HUE], 0.8f, 0.65f);
        float rT = 1 + Q[TEMP] * 0.16f + Q[TINT] * 0.05f, gT = 1 - Q[TINT] * 0.09f,
                bT = 1 - Q[TEMP] * 0.16f + Q[TINT] * 0.05f;
        double ig = 1.0 / Q[GAMMA];
        float dk = 1 - Q[GLASS_DARK] * 0.85f;
        // the gamma as a table (one pow per level, not per pixel)
        float[] gam = new float[1025];
        for (int i = 0; i <= 1024; i++) gam[i] = (float) Math.pow(i / 1024.0, ig);
        for (int y = 0; y < oh; y++) {
            for (int x = 0; x < ow; x++) {
                int i = (y * step) * s.w + x * step;
                float al = (s.a[i] & 0xFF) / 255f;
                if (al <= 0f) {
                    out[y * ow + x] = 0;
                    continue;
                }
                float L = (s.l[i] & 0xFF) / 255f, b1 = (s.b1[i] & 0xFF) / 255f, b2 = (s.b2[i] & 0xFF) / 255f;
                float v = b2 + (b1 - b2) * Q[BROAD] + (L - b1) * Q[FINE];
                float zc = (s.zc[i] & 0xFF) / 255f;
                if (zc > 0f) {
                    float xz = v + (b1 - v) * Q[ZSMOOTH];
                    xz = b2 + (xz - b2) * Q[ZCONTRAST] + Q[ZBRIGHT];
                    v = v * (1 - zc) + xz * zc;
                }
                v += Q[EXPOSURE];
                v = Q[PIVOT] + (v - Q[PIVOT]) * Q[CONTRAST];
                v = Math.max(0f, Math.min(1f, v));
                v = gam[(int) (v * 1024 + 0.5f)];
                v += Q[SHADOWS] * 0.22f * (1 - sm(0f, 0.45f, v));
                v += Q[HIGHLIGHTS] * 0.35f * sm(0.25f, 1f, v) * v;
                v = Math.max(0f, Math.min(1f, v));
                v = Q[BLACKS] + v * (Q[WHITES] - Q[BLACKS]);
                float r = v * rT * dk, g = v * gT * dk, b = v * bT * dk, gs = 0f;
                if (Q[TONE_AMT] > 0f) {
                    float k = Q[TONE_AMT];
                    r += (v * tone[0] * 2 - r) * k;
                    g += (v * tone[1] * 2 - g) * k;
                    b += (v * tone[2] * 2 - b) * k;
                }
                if (Q[GLOSS] > 0f) {
                    float t = Math.max(0f, (v - Q[GLOSS_FROM]) / (1 - Q[GLOSS_FROM]));
                    gs = (float) Math.pow(t, Q[GLOSS_SHARP]) * Q[GLOSS];
                    r += gs;
                    g += gs;
                    b += gs;
                }
                float rs = (s.rim[i] & 0xFF) / 255f * Q[RIM] * 0.6f;
                r += rimc[0] * rs;
                g += rimc[1] * rs;
                b += rimc[2] * rs;
                float fr = (s.fr[i] & 0xFF) / 255f;
                float A = Math.min(1f, Q[OPACITY] + (1 - Q[OPACITY]) * Q[EDGE_OPACITY] * fr + gs + rs);
                int ai = (int) (al * A * 255 + 0.5f);
                out[y * ow + x] = (ai << 24) | (c255(r) << 16) | (c255(g) << 8) | c255(b);
            }
        }
    }

    private static int c255(float v) {
        return Math.max(0, Math.min(255, (int) (v * 255 + 0.5f)));
    }
}
