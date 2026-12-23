package com.isaigu.gymapp.bodytech;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.os.SystemClock;
import android.view.HapticFeedbackConstants;
import android.view.View;
import android.widget.Toast;

/**
 * The material of the body figures (owner, 1.1.651): the report's anthracite or Deep Wave's fine glass, one choice
 * for the tablet, shared by the focus board (ai/AutoViews.BodyHeat) and Deep Wave (DwArt.Body). Switched by holding a
 * finger on a figure's head for {@link #HOLD_MS} — a ring fills around the head while it is held (no menu: a test
 * switch for the owner). Prefs "xems_figure", key "look"; anthracite by default (owner, 1.1.678: the black figures
 * with the bluish light under them, as on the focus board — the reference look).
 */
public final class FigureLook {
    public static final int CLASSIC = 0, GLASS = 1;
    /** How long the head is held to switch (owner: 3–5 s). */
    public static final long HOLD_MS = 3000L;
    /** The ring shows only after this, so a tap on the head never flashes it. */
    static final long SHOW_MS = 350L;
    private static final String PREFS = "xems_figure";
    private static int cached = -1;

    private FigureLook() {}

    public static int get(Context c) {
        if (cached < 0) {
            try {
                cached = c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE).getInt("look", CLASSIC);
            } catch (Throwable t) {
                cached = CLASSIC;
            }
        }
        return cached;
    }

    public static boolean glass(Context c) {
        return get(c) == GLASS;
    }

    /** The other material; saved. */
    public static int toggle(Context c) {
        int n = get(c) == GLASS ? CLASSIC : GLASS;
        cached = n;
        try {
            c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putInt("look", n).apply();
        } catch (Throwable ignored) {
        }
        return n;
    }

    public static String name(int look) {
        return look == GLASS ? "Стъкло" : "Антрацит";
    }

    /** Is (x, y) on the head of a figure drawn in {@code fig} (view px)? The head: the top ~12 % around the middle. */
    public static boolean onHead(RectF fig, float x, float y) {
        float h = fig.height();
        float cx = fig.centerX(), cy = fig.top + h * 0.07f;
        float rx = Math.max(fig.width() * 0.16f, h * 0.06f), ry = h * 0.075f;
        float dx = (x - cx) / rx, dy = (y - cy) / ry;
        return dx * dx + dy * dy <= 1f;
    }

    /** Called when the material changed (the view reloads its figures). */
    public interface OnLook {
        void onLook(int look);
    }

    /**
     * A hold on a head: {@link #down} starts it, {@link #cancel} (finger up / moved) stops it, after HOLD_MS the
     * material switches. The view calls {@link #draw} in onDraw for the ring.
     */
    public static final class Hold implements Runnable {
        private final View v;
        private final OnLook cb;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();
        private long t0;
        private boolean on;
        private float hx, hy, hr;
        private float x0, y0;

        public Hold(View v, OnLook cb) {
            this.v = v;
            this.cb = cb;
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeCap(Paint.Cap.ROUND);
        }

        /** The finger came down on a head drawn in {@code fig}. */
        public void down(RectF fig, float x, float y) {
            cancel();
            on = true;
            t0 = SystemClock.uptimeMillis();
            x0 = x;
            y0 = y;
            hx = fig.centerX();
            hy = fig.top + fig.height() * 0.07f;
            hr = fig.height() * 0.085f;
            v.postDelayed(this, HOLD_MS);
            v.postInvalidateDelayed(SHOW_MS);
        }

        /** The finger moved: a slide is no hold. */
        public void move(float x, float y) {
            float slop = 14 * v.getResources().getDisplayMetrics().density;
            if (on && (Math.abs(x - x0) > slop || Math.abs(y - y0) > slop)) cancel();
        }

        public void cancel() {
            if (!on) return;
            on = false;
            v.removeCallbacks(this);
            v.invalidate();
        }

        public boolean active() {
            return on;
        }

        @Override
        public void run() {
            if (!on) return;
            on = false;
            int look = toggle(v.getContext());
            try {
                v.performHapticFeedback(HapticFeedbackConstants.LONG_PRESS);
                Toast.makeText(v.getContext(), "Фигура: " + name(look), Toast.LENGTH_SHORT).show();
            } catch (Throwable ignored) {
            }
            if (cb != null) cb.onLook(look);
            v.invalidate();
        }

        /** The ring around the held head, filling over HOLD_MS. */
        public void draw(Canvas c) {
            if (!on) return;
            long dt = SystemClock.uptimeMillis() - t0;
            if (dt < SHOW_MS) {
                v.postInvalidateDelayed(SHOW_MS - dt);
                return;
            }
            float k = Math.min(1f, dt / (float) HOLD_MS);
            float d = v.getResources().getDisplayMetrics().density;
            r.set(hx - hr, hy - hr, hx + hr, hy + hr);
            p.setStrokeWidth(3 * d);
            p.setColor(0x33FFFFFF);
            c.drawOval(r, p);
            p.setColor(0xFF00AEEF);
            c.drawArc(r, -90f, 360f * k, false, p);
            v.postInvalidateOnAnimation();
        }
    }

    /** The ground under the figures, the same on the focus board and on Deep Wave (owner, 1.1.666). */
    public static final int SPOT_GLASS = 0xB8000000, SPOT_CLASSIC = 0x584D86C8;

    public static int spotColor(boolean glass) {
        return glass ? SPOT_GLASS : SPOT_CLASSIC;
    }

    /**
     * One soft spot for the figures' area, drawn stretched over it: a superellipse (p = 2.6, between an oval and the
     * area's rectangle, no corners), radii 50 % × 52 %, one smoothstep fall from the centre to zero at the sides —
     * never a line. Rendered at ¼ size; draw it with bitmap filtering + dither.
     */
    public static Bitmap spot(int w, int h, int col) {
        int sw = Math.max(16, w / 4), sh = Math.max(16, h / 4);
        int a0 = col >>> 24, rgb = col & 0xFFFFFF;
        float rx = sw * 0.5f, ry = sh * 0.52f, cx = sw / 2f, cy = sh * 0.5f;
        double pw = 2.6;
        int[] px = new int[sw * sh];
        for (int y = 0; y < sh; y++) {
            double py = Math.pow(Math.abs((y + 0.5f - cy) / ry), pw);
            for (int x = 0; x < sw; x++) {
                double nx = Math.abs((x + 0.5f - cx) / rx);
                double d = Math.pow(Math.pow(nx, pw) + py, 1.0 / pw);
                double t = Math.max(0, Math.min(1, d));
                double k = 1 - t * t * (3 - 2 * t);
                px[y * sw + x] = ((int) Math.round(a0 * k) << 24) | rgb;
            }
        }
        return Bitmap.createBitmap(px, sw, sh, Bitmap.Config.ARGB_8888);
    }

    /** Deep Wave's wider spot (owner, 1.1.667): a little stronger, it spreads further. */
    public static int spotWideColor(boolean glass) {
        return glass ? 0xD8000000 : 0x684D86C8;
    }

    /**
     * The wide spot: the same superellipse, but a very slow fall — a gaussian (e^(−2.4·d²)) eased to exactly zero
     * over the last 40 % (smoothstep), so the light or shade melts into the ground with no visible rim.
     */
    public static Bitmap spotWide(int w, int h, int col) {
        int sw = Math.max(16, w / 4), sh = Math.max(16, h / 4);
        int a0 = col >>> 24, rgb = col & 0xFFFFFF;
        float rx = sw * 0.5f, ry = sh * 0.5f, cx = sw / 2f, cy = sh * 0.5f;
        double pw = 2.4;
        int[] px = new int[sw * sh];
        for (int y = 0; y < sh; y++) {
            double py = Math.pow(Math.abs((y + 0.5f - cy) / ry), pw);
            for (int x = 0; x < sw; x++) {
                double nx = Math.abs((x + 0.5f - cx) / rx);
                double d = Math.min(1, Math.pow(Math.pow(nx, pw) + py, 1.0 / pw));
                double e = Math.max(0, Math.min(1, (d - 0.6) / 0.4));
                double k = Math.exp(-2.4 * d * d) * (1 - e * e * (3 - 2 * e));
                px[y * sw + x] = ((int) Math.round(a0 * k) << 24) | rgb;
            }
        }
        return Bitmap.createBitmap(px, sw, sh, Bitmap.Config.ARGB_8888);
    }

    /**
     * A smooth downscale by s (owner, 1.1.668: full-size figures drawn straight onto a ~3× smaller rect aliased —
     * sharp, grainy): halve with filtering (a 2×2 average each time) while still over twice the target, then one
     * filtered step to the exact size. s ≥ 0.95 → the bitmap itself.
     */
    public static Bitmap fit(Bitmap b, float s) {
        if (b == null || s >= 0.95f) return b;
        int tw = Math.max(1, Math.round(b.getWidth() * s)), th = Math.max(1, Math.round(b.getHeight() * s));
        Bitmap cur = b;
        while (cur.getWidth() / 2 >= tw && cur.getHeight() / 2 >= th) {
            Bitmap n = Bitmap.createScaledBitmap(cur, cur.getWidth() / 2, cur.getHeight() / 2, true);
            if (cur != b) cur.recycle();
            cur = n;
        }
        if (cur.getWidth() == tw && cur.getHeight() == th) return cur;
        Bitmap out = Bitmap.createScaledBitmap(cur, tw, th, true);
        if (cur != b && cur != out) cur.recycle();
        return out;
    }
}
