package com.isaigu.gymapp.wearable.bluetens;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.view.View;

import com.isaigu.gymapp.widget.XemsUi;

import java.util.List;

/**
 * The song as the muscles will get it: one bar per hit across the whole track (bass / mid / high / melody, height =
 * how strong), and a play head while it runs. Shows at a glance where the song hits hard and where it is calm.
 * While paused, a touch moves the play head there ({@link Seek}).
 */
public final class BluetensMusicStrip extends View {
    public interface Seek {
        void onSeek(float fraction);

        /** The finger lifted there. */
        void onSeekEnd(float fraction);
    }

    private Seek seek;
    /** > 0: show only this many ms around the play head (it sits at a third), every hit its own bar — "now". */
    private int windowMs;

    public void window(int ms) {
        windowMs = ms;
        invalidate();
    }

    public void seekable(Seek s) {
        seek = s;
    }

    @Override
    public boolean onTouchEvent(android.view.MotionEvent e) {
        if (seek == null || getWidth() <= 0) {
            return false;
        }
        int a = e.getActionMasked();
        if (a == android.view.MotionEvent.ACTION_DOWN || a == android.view.MotionEvent.ACTION_MOVE
                || a == android.view.MotionEvent.ACTION_UP) {
            float f = Math.max(0f, Math.min(1f, e.getX() / getWidth()));
            if (a == android.view.MotionEvent.ACTION_UP) {
                seek.onSeekEnd(f);
            } else {
                seek.onSeek(f);
            }
            return true;
        }
        return a == android.view.MotionEvent.ACTION_DOWN;
    }

    public static final int C_BASS = 0xFFE04BD0, C_MID = 0xFF37D0EB, C_HIGH = 0xFFF5B021;

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private BluetensMusic.Result result;
    /** 0..1 where the song is now; negative = not playing. */
    private float head = -1f;

    public BluetensMusicStrip(Context c) {
        super(c);
    }

    public void set(BluetensMusic.Result r) {
        result = r;
        head = -1f;
        invalidate();
    }

    public void head(float f) {
        head = f;
        invalidate();
    }

    /** A person's colour (badge on their row): distinct, readable on dark and light. */
    public static int personColor(int i) {
        int[] c = {0xFF37D0EB, 0xFFE04BD0, 0xFFF5B021, 0xFF22C55E, 0xFFA78BFA, 0xFFFB7185};
        return c[Math.abs(i) % c.length];
    }

    /** The ms around the play head, the head at a third: bars as wide as the hits really are. */
    private void drawWindow(Canvas c, BluetensMusic.Result r, int w, float base, float span) {
        float now = Math.max(0f, head) * r.musicMs;
        float from = now - windowMs / 3f;
        float pxPerMs = w / (float) windowMs;
        float d = getResources().getDisplayMetrics().density;
        for (int pass = 0; pass < 2; pass++) {
            for (BluetensMusic.Hit x : r.hits) {
                if (x.kind == BluetensMusic.KIND_LEAD || (x.kind == BluetensMusic.KIND_MELODY) != (pass == 0)) {
                    continue;
                }
                float t = x.startMs - r.songStartMs;
                if (t < from - 200 || t > from + windowMs) {
                    continue;
                }
                float px = (t - from) * pxPerMs;
                float bw = Math.max(3f * d, x.pulses * 1000f / x.hz * pxPerMs);
                float top = base - span * Math.max(0.08f, Math.min(1f, x.level));
                boolean past = t < now;
                int col = color(x.kind);
                paint.setColor(pass == 0 ? XemsUi.alpha(XemsUi.MUTED, 0x40) : XemsUi.alpha(col, past ? 0x55 : 0xF0));
                c.drawRoundRect(px, top, px + bw, base, 2f * d, 2f * d, paint);
            }
        }
        float hx = w / 3f;
        paint.setColor(XemsUi.TEXT);
        c.drawRect(hx - 1.5f * d, 0, hx + 1.5f * d, getHeight(), paint);
    }

    public static int color(int kind) {
        return kind == BluetensMusic.KIND_BASS ? C_BASS : kind == BluetensMusic.KIND_MID ? C_MID
                : kind == BluetensMusic.KIND_HIGH ? C_HIGH : XemsUi.MUTED;
    }

    @Override
    protected void onDraw(Canvas c) {
        int w = getWidth();
        int h = getHeight();
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(XemsUi.SURFACE);
        float rad = Math.min(h * 0.12f, getResources().getDisplayMetrics().density * 12f);
        c.drawRoundRect(0, 0, w, h, rad, rad, paint);
        BluetensMusic.Result r = result;
        if (r == null || r.musicMs <= 0) {
            return;
        }
        float pad = h * 0.08f;
        float base = h - pad;
        float span = h - 2 * pad;
        float bw = Math.max(1.5f, w / 600f);
        List<BluetensMusic.Hit> hits = r.hits;
        if (windowMs > 0) {
            drawWindow(c, r, w, base, span);
            return;
        }
        // one column per pixel: the strongest hit there, in its kind's colour; the melody's level softly under it —
        // a 30-minute clip reads as its shape (loud / calm, bass / highs), not as a block
        int cols = Math.max(1, w);
        float[] hit = new float[cols];
        int[] kind = new int[cols];
        float[] mel = new float[cols];
        for (BluetensMusic.Hit x : hits) {
            if (x.kind == BluetensMusic.KIND_LEAD) {
                continue;
            }
            int col = (int) ((x.startMs - r.songStartMs) / (float) r.musicMs * cols);
            if (col < 0 || col >= cols) {
                continue;
            }
            float lv = Math.max(0.08f, Math.min(1f, x.level));
            if (x.kind == BluetensMusic.KIND_MELODY) {
                mel[col] = Math.max(mel[col], lv);
            } else if (lv > hit[col] || (lv > hit[col] - 0.05f && x.kind < kind[col])) {
                hit[col] = lv;
                kind[col] = x.kind;
            }
        }
        float step = Math.max(1f, bw);
        for (int col = 0; col < cols; col += (int) step) {
            float m = mel[col];
            if (m > 0f) {
                paint.setColor(XemsUi.alpha(XemsUi.MUTED, 0x44));
                c.drawRect(col, base - span * m, col + step, base, paint);
            }
            if (hit[col] > 0f) {
                paint.setColor(XemsUi.alpha(color(kind[col]), 0xE6));
                c.drawRect(col, base - span * hit[col], col + Math.max(1f, step - (hits.size() < cols / 3 ? 0 : 0.4f)), base, paint);
            }
        }
        if (head >= 0f && windowMs <= 0) {
            float px = Math.min(1f, head) * w;
            paint.setColor(XemsUi.alpha(XemsUi.BG, 0x88));
            c.drawRect(0, 0, px, h, paint);
            paint.setColor(XemsUi.TEXT);
            c.drawRect(px - 1.5f, 0, px + 1.5f, h, paint);
        }
    }
}
