package com.isaigu.gymapp.wearable.bluetens;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.os.SystemClock;
import android.view.View;

import com.isaigu.gymapp.widget.XemsUi;

import java.util.List;

/**
 * The impulses as the pads fire them — not the sound (owner, 2026-12-02: "see, not only feel, whether there is a
 * delay"). Driven by the pad's own program clock ({@link #frame}), drawn at the screen's frame rate:
 * <ul>
 * <li><b>the orb</b> (left): flashes with every impulse the pads give now, in its kind's colour, as big as it is
 * strong, a ring per pulse train; its frequency in the middle ("50 Hz") and what it is ("бас");</li>
 * <li><b>the lane</b> (right): the coming impulses flow toward the "now" line (a third in) — one bar each, as long as
 * it lasts, as tall as it is strong, its Hz over it where there is room;</li>
 * <li><b>♪</b>: where the music is against the impulses — on the line = together; to the right = the sound is
 * ahead, to the left = behind, with the ms.</li>
 * </ul>
 */
public final class BluetensPulseView extends View {
    static final int BEFORE_MS = 1300, AFTER_MS = 2900;
    static final int GLOW_MS = 220;

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint text = new Paint(Paint.ANTI_ALIAS_FLAG);
    private BluetensMusic.Result result;
    /** Item ms of the pad's program at {@link #frameAt} (uptime ms); negative = not running. */
    private int padMs = -1;
    private long frameAt;
    private boolean live;
    /** The sound against the impulses, ms (> 0 ahead); {@link Integer#MIN_VALUE} = unknown. */
    private int soundMs = Integer.MIN_VALUE;
    private final float d;

    public BluetensPulseView(Context c) {
        super(c);
        d = getResources().getDisplayMetrics().density;
        text.setTextAlign(Paint.Align.CENTER);
        text.setFakeBoldText(true);
    }

    public void set(BluetensMusic.Result r) {
        if (r != null) {
            java.util.Collections.sort(r.hits, new BluetensMusic.ByStart());
        }
        result = r;
        invalidate();
    }

    /** The pad's program is at item ms {@code pad} now; running = it moves on by itself until the next frame. */
    public void frame(int pad, boolean running, int sound) {
        padMs = pad;
        live = running && pad >= 0;
        frameAt = SystemClock.uptimeMillis();
        soundMs = sound;
        invalidate();
    }

    int now() {
        if (padMs < 0) {
            return -1;
        }
        return live ? padMs + (int) Math.min(400, SystemClock.uptimeMillis() - frameAt) : padMs;
    }

    static String kindName(int kind) {
        switch (kind) {
            case BluetensMusic.KIND_BASS:
                return BluetensScreen.tr("бас · дълбоко", "bass · deep");
            case BluetensMusic.KIND_MID:
                return BluetensScreen.tr("удар", "punch");
            case BluetensMusic.KIND_HIGH:
                return BluetensScreen.tr("високи · леко", "highs · light");
            case BluetensMusic.KIND_MELODY:
                return BluetensScreen.tr("мелодия", "melody");
            default:
                return "";
        }
    }

    static String hz(int hz) {
        return hz >= 1000 ? (hz / 1000) + " kHz" : hz + " Hz";
    }

    @Override
    protected void onDraw(Canvas c) {
        int w = getWidth();
        int h = getHeight();
        paint.setShader(null);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(XemsUi.SURFACE);
        float rad = 14f * d;
        c.drawRoundRect(0, 0, w, h, rad, rad, paint);
        BluetensMusic.Result r = result;
        int now = now();
        float orb = Math.min(h, w * 0.32f);
        drawOrb(c, r, now, orb / 2f, h / 2f, orb * 0.42f);
        drawLane(c, r, now, orb + 6f * d, 8f * d, w - 10f * d, h - 8f * d);
        if (live && isShown()) {
            postInvalidateOnAnimation();
        }
    }

    /** The impulse sounding at {@code now} (the strongest, melody last), or the last before it. */
    private BluetensMusic.Hit at(List<BluetensMusic.Hit> hits, int now, boolean onlyActive) {
        BluetensMusic.Hit best = null;
        BluetensMusic.Hit last = null;
        int lo = 0, hi = hits.size() - 1;
        while (lo < hi) {                                     // the last hit starting at or before now
            int mid = (lo + hi + 1) >>> 1;
            if (hits.get(mid).startMs <= now) {
                lo = mid;
            } else {
                hi = mid - 1;
            }
        }
        for (int i = lo; i >= 0 && i >= lo - 12; i--) {
            BluetensMusic.Hit x = hits.get(i);
            if (x.kind == BluetensMusic.KIND_LEAD || x.startMs > now) {
                continue;
            }
            if (last == null) {
                last = x;                                     // the latest one before now
            }
            if (now - x.startMs <= x.ms() + GLOW_MS && (best == null || rank(x) > rank(best))) {
                best = x;
            }
        }
        return best != null || onlyActive ? best : last;
    }

    static float rank(BluetensMusic.Hit x) {
        return (x.kind == BluetensMusic.KIND_MELODY ? 0f : 1f) + x.level;
    }

    private void drawOrb(Canvas c, BluetensMusic.Result r, int now, float cx, float cy, float R) {
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(2f * d);
        paint.setColor(XemsUi.alpha(XemsUi.MUTED, 0x40));
        c.drawCircle(cx, cy, R, paint);
        BluetensMusic.Hit x = r != null && now >= 0 && !r.hits.isEmpty() ? at(r.hits, now, false) : null;
        if (x == null) {
            text.setColor(XemsUi.MUTED);
            text.setTextSize(R * 0.30f);
            c.drawText(BluetensScreen.tr("импулси", "impulses"), cx, cy + R * 0.1f, text);
            return;
        }
        int col = BluetensMusicStrip.color(x.kind);
        int since = now - x.startMs;
        int len = x.ms();
        boolean on = since <= len + GLOW_MS;
        float glow = !on ? 0f : since <= len ? 1f : 1f - (since - len) / (float) GLOW_MS;
        float lv = Math.max(0.25f, Math.min(1f, x.level));
        if (glow > 0f) {
            float rr = R * (0.55f + 0.45f * lv) * (0.92f + 0.08f * glow);
            int a = (int) (0xE0 * glow);
            paint.setStyle(Paint.Style.FILL);
            paint.setShader(new RadialGradient(cx, cy, rr * 1.25f, new int[] {XemsUi.alpha(col, a),
                    XemsUi.alpha(col, a / 3), XemsUi.alpha(col, 0)}, new float[] {0f, 0.7f, 1f}, Shader.TileMode.CLAMP));
            c.drawCircle(cx, cy, rr * 1.25f, paint);
            paint.setShader(null);
            // one ring per pulse of the train, spreading out while it fires
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(2.2f * d);
            int rings = Math.min(5, Math.max(1, x.pulses));
            for (int i = 0; i < rings; i++) {
                float f = (since / (float) Math.max(60, len + GLOW_MS) + i / (float) rings) % 1f;
                paint.setColor(XemsUi.alpha(col, (int) (0xC0 * glow * (1f - f))));
                c.drawCircle(cx, cy, R * (0.45f + 0.6f * f), paint);
            }
        }
        text.setColor(glow > 0f ? XemsUi.TEXT : XemsUi.MUTED);
        text.setTextSize(R * 0.40f);
        c.drawText(hz(x.hz), cx, cy + R * 0.10f, text);
        text.setTextSize(Math.max(10f * d, R * 0.17f));
        text.setColor(glow > 0f ? col : XemsUi.alpha(col, 0x99));
        c.drawText(kindName(x.kind), cx, cy + R * 0.42f, text);
    }

    private void drawLane(Canvas c, BluetensMusic.Result r, int now, float x0, float y0, float x1, float y1) {
        float w = x1 - x0;
        if (w <= 10 * d) {
            return;
        }
        float pxPerMs = w / (BEFORE_MS + AFTER_MS);
        float nowX = x0 + BEFORE_MS * pxPerMs;
        float label = 13f * d;
        float base = y1 - 2f * d;
        float top = y0 + label + 6f * d;
        float span = base - top;
        if (r != null && now >= 0) {
            int from = now - BEFORE_MS, to = now + AFTER_MS;
            float lastLabelX = -1e9f;
            text.setTextSize(10f * d);
            for (int pass = 0; pass < 2; pass++) {
                for (BluetensMusic.Hit x : r.hits) {
                    if (x.kind == BluetensMusic.KIND_LEAD || (x.kind == BluetensMusic.KIND_MELODY) != (pass == 0)) {
                        continue;
                    }
                    int t = x.startMs;
                    if (t + x.ms() < from || t > to) {
                        continue;
                    }
                    float px = x0 + (t - from) * pxPerMs;
                    float bw = Math.max(4f * d, x.ms() * pxPerMs);
                    float hgt = span * Math.max(0.12f, Math.min(1f, x.level));
                    int col = BluetensMusicStrip.color(x.kind);
                    boolean past = t + x.ms() < now;
                    boolean firing = t <= now && now - t <= x.ms() + GLOW_MS;
                    paint.setStyle(Paint.Style.FILL);
                    if (pass == 0) {
                        paint.setColor(XemsUi.alpha(col, 0x30));
                        c.drawRoundRect(px, base - hgt * 0.5f, px + bw, base, 2f * d, 2f * d, paint);
                        continue;
                    }
                    paint.setColor(XemsUi.alpha(col, past ? 0x50 : firing ? 0xFF : 0xD0));
                    float grow = firing ? 3f * d : 0f;
                    c.drawRoundRect(px - grow / 2, base - hgt - grow, px + bw + grow / 2, base, 3f * d, 3f * d, paint);
                    if (px - lastLabelX >= 20f * d && t >= now - 200) {
                        text.setColor(XemsUi.alpha(col, past ? 0x70 : 0xFF));
                        c.drawText(x.hz >= 1000 ? (x.hz / 1000) + "k" : String.valueOf(x.hz), px + bw / 2, base - hgt - 4f * d, text);
                        lastLabelX = px;
                    }
                }
            }
        }
        // the "now" line: the impulses the pads give now
        paint.setStyle(Paint.Style.FILL);
        paint.setShader(null);
        paint.setColor(XemsUi.TEXT);
        c.drawRect(nowX - 1.5f * d, y0, nowX + 1.5f * d, y1, paint);
        // ♪: where the sound is against them
        if (soundMs != Integer.MIN_VALUE) {
            float sx = Math.max(x0, Math.min(x1, nowX + soundMs * pxPerMs));
            boolean ok = Math.abs(soundMs) <= 40;
            int col = ok ? 0xFF22C55E : 0xFFF5B021;
            paint.setColor(col);
            android.graphics.Path p = new android.graphics.Path();
            p.moveTo(sx - 6f * d, y0);
            p.lineTo(sx + 6f * d, y0);
            p.lineTo(sx, y0 + 9f * d);
            p.close();
            c.drawPath(p, paint);
            text.setTextSize(11.5f * d);
            text.setColor(col);
            String s = "♪ " + (ok ? "✓ " : "") + (soundMs > 0 ? "+" : "") + soundMs + BluetensScreen.tr(" мс", " ms");
            float tx = Math.max(x0 + 40f * d, Math.min(x1 - 40f * d, sx + (sx > nowX ? 44f * d : -44f * d)));
            c.drawText(s, tx, y0 + 10f * d, text);
        }
    }
}
