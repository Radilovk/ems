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
    }

    private Seek seek;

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
            seek.onSeek(Math.max(0f, Math.min(1f, e.getX() / getWidth())));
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
        float rad = h * 0.12f;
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
        // melody first (soft, underneath), the hits over it
        for (int pass = 0; pass < 2; pass++) {
            for (BluetensMusic.Hit x : hits) {
                if (x.kind == BluetensMusic.KIND_LEAD || (x.kind == BluetensMusic.KIND_MELODY) != (pass == 0)) {
                    continue;
                }
                float f = (x.startMs - r.songStartMs) / (float) r.musicMs;
                float px = f * w;
                float top = base - span * Math.max(0.08f, Math.min(1f, x.level));
                int col = color(x.kind);
                paint.setColor(pass == 0 ? XemsUi.alpha(col, 0x55) : XemsUi.alpha(col, 0xE6));
                c.drawRect(px, top, px + bw, base, paint);
            }
        }
        if (head >= 0f) {
            float px = Math.min(1f, head) * w;
            paint.setColor(XemsUi.alpha(XemsUi.BG, 0x88));
            c.drawRect(0, 0, px, h, paint);
            paint.setColor(XemsUi.TEXT);
            c.drawRect(px - 1.5f, 0, px + 1.5f, h, paint);
        }
    }
}
