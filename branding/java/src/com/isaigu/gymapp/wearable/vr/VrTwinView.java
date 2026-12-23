package com.isaigu.gymapp.wearable.vr;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.View;

import com.isaigu.gymapp.widget.XemsLang;
import com.isaigu.gymapp.widget.XemsUi;

/**
 * The client in VR from above, live (owner, 2026-12: "I want to see all the time what the client does"): drawn from
 * the game's VIEW ({@link VrCoach#view()}), not a video — no delay, nothing for the headset to encode. Ahead (the
 * game's −Z) is up. The middle = where the client was centred (rings at 0.5 / 1 / 1.5 m); the head with the way it
 * looks (a wedge), the two hands (Л / Д), the next things flying at them (coloured as in the game, red = dodge), a
 * gauge of the head's height (a squat), and the one thing to fix now, big, at the bottom. A tap on the floor puts a
 * gold "come here" ring there in the headset ({@link VrCoach#mark}). Redraws itself 15× a second while shown.
 * No lambdas / anonymous classes (dx).
 */
public final class VrTwinView extends View {
    private static final long FRAME_MS = 66L;
    private static final long MARK_MS = 12000L;
    private static final float AHEAD_M = 5.0f;     // metres ahead the picture shows
    private static final float BEHIND_M = 1.4f;
    private static final float SIDE_M = 2.4f;
    private static final float BOX_AHEAD_M = 2.2f;
    private static final float BOX_BEHIND_M = 1.3f;
    private static final float BOX_SIDE_M = 1.8f;
    private static final int GOLD = 0xFFFFC94D;
    private static final int RED = 0xFFFF4D4D;
    private static final int HAND_L = 0xFF37D0EB;
    private static final int HAND_R = 0xFFFF7AC6;

    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint line = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint text = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF rect = new RectF();
    private final Path path = new Path();
    private final boolean compact;
    private final Tick tick = new Tick();
    private boolean attached;
    private float scale;
    private float cx;
    private float cy;
    private int markX;
    private int markZ;
    private long markAt;
    private float downX;
    private float downY;

    /** @param compact the small one of the floating pult: no ahead label, no tap-to-mark, shorter alerts. */
    public VrTwinView(Context c, boolean compact) {
        super(c);
        this.compact = compact;
        line.setStyle(Paint.Style.STROKE);
        text.setTextAlign(Paint.Align.CENTER);
        text.setFakeBoldText(true);
        setClickable(!compact);
    }

    // ================================================================ what to say now

    /** The one thing the trainer should act on now, or null. */
    public static String alert(VrView v, boolean shortText) {
        if (v == null) {
            return tr("Няма картина — пусни играта в очилата (XEMS Studio или пачната игра)",
                    "No picture — start the game on the headset (XEMS Studio or a patched game)");
        }
        if (v.srcL == VrView.SRC_NONE && v.srcR == VrView.SRC_NONE) {
            return shortText ? tr("Не вижда ръцете", "Hands not seen")
                    : v.layer ? tr("Не вижда контролерите — да ги хване и вдигне", "Controllers not seen — pick them up")
                    : tr("Не вижда ръцете — нека ги вдигне пред очилата", "Hands not seen — raise them in front of the headset");
        }
        if (v.srcL == VrView.SRC_NONE || v.srcR == VrView.SRC_NONE) {
            String side = v.srcL == VrView.SRC_NONE ? tr("лявата", "the left") : tr("дясната", "the right");
            return tr("Не вижда " + side + " ръка", "Can't see " + side + " hand");
        }
        if (v.layer && VrBox.guardDown()) {
            return shortText ? tr("Гардът е долу", "Guard down")
                    : tr("Гардът е долу — ръцете пред лицето (📳 сигнал)", "Guard down — hands up to the face (📳 cue)");
        }
        int off = v.offCentreCm();
        if (off > (v.layer ? 90 : 60)) {
            return shortText ? tr("Извън средата " + metres(off), "Off the middle " + metres(off))
                    : v.layer ? tr("Отиде " + metres(off) + " от средата — да се върне", "Moved " + metres(off)
                    + " off the middle — bring them back")
                    : tr("Излезе от средата с " + metres(off) + " — „Върни в средата“", "Off the middle by " + metres(off)
                    + " — \"Back to the middle\"");
        }
        int yaw = v.yawDeg();
        if (!v.layer && v.playing() && !v.paused() && Math.abs(yaw) > 60) {
            String way = yaw > 0 ? tr("вдясно", "right") : tr("вляво", "left");
            return shortText ? tr("Гледа " + way, "Looks " + way)
                    : tr("Гледа " + Math.abs(yaw) + "° " + way + " — ако напред е там: „Центрирай“", "Looks " + Math.abs(yaw)
                    + "° " + way + " — if ahead is there: \"Centre\"");
        }
        return null;
    }

    static String metres(int cm) {
        return String.format(java.util.Locale.US, "%.1f м", cm / 100f).replace('.', ',');
    }

    private static String tr(String bg, String en) {
        return XemsLang.tr(bg, en);
    }

    // ================================================================ drawing

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        attached = true;
        removeCallbacks(tick);
        post(tick);
    }

    @Override
    protected void onDetachedFromWindow() {
        attached = false;
        removeCallbacks(tick);
        super.onDetachedFromWindow();
    }

    private float sx(float xCm) {
        return cx + xCm / 100f * scale;
    }

    private float sy(float zCm) {
        return cy + zCm / 100f * scale;
    }

    @Override
    protected void onDraw(Canvas c) {
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) {
            return;
        }
        float d = getResources().getDisplayMetrics().density;
        float gauge = compact ? 0 : 34 * d;
        float pw = w - gauge;
        VrView v = VrCoach.view();
        boolean box = v != null && v.layer;            // boxing: nothing flies in, the hands matter — closer
        float ahead = box ? BOX_AHEAD_M : AHEAD_M;
        float behind = box ? BOX_BEHIND_M : BEHIND_M;
        float side = box ? BOX_SIDE_M : SIDE_M;
        scale = Math.min(pw / (2 * side), h / (ahead + behind));
        cx = pw / 2f;
        cy = h - behind * scale;

        fill.setStyle(Paint.Style.FILL);
        fill.setColor(XemsUi.dark ? 0xFF07111C : 0xFFEAF1F7);
        rect.set(0, 0, w, h);
        c.drawRoundRect(rect, 18 * d, 18 * d, fill);

        // The floor: rings around the middle, the way ahead.
        line.setStrokeWidth(1.2f * d);
        line.setColor(XemsUi.alpha(XemsUi.MUTED, 0x40));
        for (int r = 50; r <= 150; r += 50) {
            c.drawCircle(cx, cy, r / 100f * scale, line);
        }
        line.setColor(XemsUi.alpha(XemsUi.MUTED, 0x28));
        c.drawLine(cx, cy - ahead * scale, cx, cy + behind * scale, line);
        c.drawLine(cx - side * scale, cy, cx + side * scale, cy, line);
        if (!compact) {
            text.setTextSize(13 * d);
            text.setColor(XemsUi.MUTED);
            c.drawText(tr("▲ НАПРЕД", "▲ AHEAD"), cx, 22 * d, text);
        }

        if (v == null) {
            drawAlert(c, alert(null, compact), XemsUi.HINT, pw, h, d);
            return;
        }

        // The next things flying at the client.
        for (int i = v.n - 1; i >= 0; i--) {
            int[] e = v.elem[i];
            float x = sx(e[0]);
            float y = Math.max(8 * d, sy(e[2]));
            int k = v.kind[i];
            int col = kindColor(k);
            float r = Math.max(4 * d, 0.13f * scale);
            fill.setColor(col);
            if (k >= 5 && k <= 9) {                         // dodge: a red bar
                rect.set(x - r * 1.6f, y - r * 0.5f, x + r * 1.6f, y + r * 0.5f);
                c.drawRoundRect(rect, r * 0.3f, r * 0.3f, fill);
            } else {
                c.drawCircle(x, y, r, fill);
            }
            if ((v.eflags[i] & 1) != 0) {                   // golden bonus
                line.setColor(GOLD);
                line.setStrokeWidth(2.5f * d);
                c.drawCircle(x, y, r + 3 * d, line);
            }
        }

        // The gold "come here" ring the trainer put down.
        long age = VrCoach.nowMs() - markAt;
        if (markAt > 0 && age < MARK_MS) {
            line.setColor(XemsUi.alpha(GOLD, (int) (255 * (1f - age / (float) MARK_MS))));
            line.setStrokeWidth(3 * d);
            c.drawCircle(sx(markX), sy(markZ), 0.3f * scale, line);
        }

        // The client: off-centre line, the look, the head, the hands.
        int off = v.offCentreCm();
        int headCol = off <= 35 ? XemsUi.GO_TEXT : off <= 60 ? XemsUi.AMBER : RED;
        float hx = sx(v.head[0]);
        float hy = sy(v.head[2]);
        if (off > 35) {
            line.setColor(XemsUi.alpha(headCol, 0x90));
            line.setStrokeWidth(2 * d);
            c.drawLine(cx, cy, hx, hy, line);
        }
        float yaw = (float) Math.toRadians(v.yawDeci / 10f);
        float reach = 1.3f * scale;
        path.reset();
        path.moveTo(hx, hy);
        for (int a = -45; a <= 45; a += 15) {
            double t = yaw + Math.toRadians(a);
            path.lineTo(hx + (float) Math.sin(t) * reach, hy - (float) Math.cos(t) * reach);
        }
        path.close();
        fill.setColor(XemsUi.alpha(XemsUi.ACCENT, 0x30));
        c.drawPath(path, fill);
        hand(c, v.handL, v.srcL, HAND_L, tr("Л", "L"), d);
        hand(c, v.handR, v.srcR, HAND_R, tr("Д", "R"), d);
        float hr = Math.max(9 * d, 0.17f * scale);
        if (v.layer) {
            boxFlashes(c, v, hx, hy, hr, d);
        }
        fill.setColor(headCol);
        c.drawCircle(hx, hy, hr, fill);
        fill.setColor(0xFF06121C);
        c.drawCircle(hx + (float) Math.sin(yaw) * hr * 0.55f, hy - (float) Math.cos(yaw) * hr * 0.55f, hr * 0.28f, fill);

        if (!compact) {
            drawGauge(c, v, pw, h, gauge, d);
        }
        String a = alert(v, compact);
        if (a != null) {
            boolean lost = v.srcL == VrView.SRC_NONE || v.srcR == VrView.SRC_NONE;
            drawAlert(c, a, lost ? RED : XemsUi.AMBER, pw, h, d);
        } else if (v.paused()) {
            drawAlert(c, tr("❚❚ Играта чака", "❚❚ The game waits"), XemsUi.PAUSE, pw, h, d);
        }
    }

    /** Boxing: a white burst on the hand that just punched, a coloured ring on the head for a hit taken. */
    private void boxFlashes(Canvas c, VrView v, float hx, float hy, float hr, float d) {
        long now = VrCoach.nowMs();
        long[] at = {VrBox.punchLAt, VrBox.punchRAt};
        int[][] p = {v.handL, v.handR};
        for (int i = 0; i < 2; i++) {
            long age = now - at[i];
            if (at[i] > 0 && age < 350) {
                line.setColor(XemsUi.alpha(0xFFFFFFFF, (int) (230 * (1f - age / 350f))));
                line.setStrokeWidth(3 * d);
                c.drawCircle(sx(p[i][0]), sy(p[i][2]), 10 * d + age / 350f * 14 * d, line);
            }
        }
        long age = now - VrBox.takenAt;
        if (VrBox.takenAt > 0 && age < 500) {
            int r = VrBox.takenRegion;
            int col = r == VrWire.ZR_HEAD ? RED : r == VrWire.ZR_FOREARM_L || r == VrWire.ZR_FOREARM_R ? 0xFF4DA3FF : XemsUi.AMBER;
            line.setColor(XemsUi.alpha(col, (int) (255 * (1f - age / 500f))));
            line.setStrokeWidth(4 * d);
            c.drawCircle(hx, hy, hr + 4 * d + age / 500f * 18 * d, line);
        }
    }

    private void hand(Canvas c, int[] p, int src, int col, String label, float d) {
        if (src == VrView.SRC_NONE) {
            return;
        }
        float x = sx(p[0]);
        float y = sy(p[2]);
        float r = Math.max(8 * d, 0.09f * scale);
        fill.setColor(col);
        c.drawCircle(x, y, r, fill);
        text.setColor(0xFF06121C);
        text.setTextSize(r * 1.1f);
        c.drawText(label, x, y + r * 0.38f, text);
    }

    /** Head height against standing: a squat shows as the bar going down. */
    private void drawGauge(Canvas c, VrView v, float x0, int h, float gw, float d) {
        int pct = v.heightPct();
        float top = 40 * d;
        float bottom = h - 56 * d;
        float x = x0 + gw / 2f;
        line.setStrokeWidth(10 * d);
        line.setStrokeCap(Paint.Cap.ROUND);
        line.setColor(XemsUi.alpha(XemsUi.MUTED, 0x30));
        c.drawLine(x, top, x, bottom, line);
        if (pct > 0) {
            float k = Math.max(0f, Math.min(1.1f, pct / 100f));
            float y = bottom - (bottom - top) * k / 1.1f;
            line.setColor(pct < 85 ? XemsUi.GO_TEXT : XemsUi.ACCENT);
            c.drawLine(x, bottom, x, y, line);
            text.setTextSize(11 * d);
            text.setColor(XemsUi.MUTED);
            c.drawText(pct < 85 ? tr("клек", "squat") : tr("ръст", "tall"), x, bottom + 18 * d, text);
        }
        line.setStrokeCap(Paint.Cap.BUTT);
    }

    private void drawAlert(Canvas c, String s, int col, float w, int h, float d) {
        text.setTextSize((compact ? 12 : 17) * d);
        float tw = text.measureText(s);
        float pad = 12 * d;
        float bh = (compact ? 24 : 38) * d;
        float y = h - bh - 10 * d;
        float x = Math.max(6 * d, w / 2f - tw / 2f - pad);
        rect.set(x, y, Math.min(w - 6 * d, w / 2f + tw / 2f + pad), y + bh);
        fill.setColor(XemsUi.alpha(col, 0xE6));
        c.drawRoundRect(rect, bh / 2f, bh / 2f, fill);
        text.setColor(0xFF06121C);
        c.drawText(s, w / 2f, y + bh / 2f + text.getTextSize() * 0.36f, text);
    }

    static int kindColor(int k) {
        switch (k) {
            case VrView.K_HAND:
                return 0xFF26D9FF;
            case VrView.K_KNEE:
                return 0xFFB84DFF;
            case VrView.K_FOOT:
            case VrView.K_FOOD:
                return 0xFFFF9E33;
            case VrView.K_LOW:
            case VrView.K_APPLE:
                return 0xFF40FF73;
            case VrView.K_BLOCK:
                return 0xFFFF66BF;
            default:
                return RED;
        }
    }

    // ================================================================ tap = "come here"

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        if (compact || scale <= 0 || VrCoach.layerOnly()) {
            return false;
        }
        if (e.getAction() == MotionEvent.ACTION_DOWN) {
            downX = e.getX();
            downY = e.getY();
            return true;
        }
        if (e.getAction() == MotionEvent.ACTION_UP) {
            float slop = 12 * getResources().getDisplayMetrics().density;
            if (Math.abs(e.getX() - downX) < slop && Math.abs(e.getY() - downY) < slop) {
                int x = Math.round((e.getX() - cx) / scale * 100f);
                int z = Math.round((e.getY() - cy) / scale * 100f);
                if (VrCoach.mark(x, z)) {
                    markX = x;
                    markZ = z;
                    markAt = VrCoach.nowMs();
                    XemsUi.haptic(this);
                    performClick();
                    invalidate();
                }
            }
            return true;
        }
        return true;
    }

    @Override
    public boolean performClick() {
        return super.performClick();
    }

    /** The gold ring for "back to the middle" (the pult's button). */
    void markMiddle() {
        markX = 0;
        markZ = 0;
        markAt = VrCoach.nowMs();
        invalidate();
    }

    final class Tick implements Runnable {
        @Override
        public void run() {
            if (!attached) {
                return;
            }
            invalidate();
            postDelayed(this, FRAME_MS);
        }
    }
}
