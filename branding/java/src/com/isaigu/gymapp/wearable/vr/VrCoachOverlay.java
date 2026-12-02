package com.isaigu.gymapp.wearable.vr;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.PixelFormat;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import com.isaigu.gymapp.wearable.WearableBleDiagLog;
import com.isaigu.gymapp.widget.XemsGuard;
import com.isaigu.gymapp.widget.XemsLang;
import com.isaigu.gymapp.widget.XemsUi;

/**
 * "Картина от очите" (owner, 2026-12: "the simplest way, over Wi-Fi, no cable"): Meta's own cast to the Meta Horizon
 * app shows what the client sees; Android lets no app show another app's picture inside its own window, so the
 * pult comes to the picture instead — a small floating card over the Horizon app, drawn by XEMS: the client from
 * above ({@link VrTwinView}, compact), ❚❚ / ▶ EMS, ❚❚ / ▶ the game, ⌖ centre, ◎ back to the middle, 👍 praise,
 * ↩ back to XEMS. Drag it by its top bar, fold it to a bubble with "–". Needs "display over other apps" (asked once,
 * with one sentence why). No lambdas / anonymous classes (dx).
 */
public final class VrCoachOverlay {
    static final String HORIZON = "com.oculus.twilight";
    private static final long REFRESH_MS = 250L;
    private static final int CARD_DP = 272;
    private static final int BUBBLE_DP = 56;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static WindowManager wm;
    private static WindowManager.LayoutParams lp;
    private static FrameLayout root;
    private static LinearLayout card;
    private static TextView bubble;
    private static TextView emsStop;
    private static TextView emsStart;
    private static TextView gPause;
    private static TextView gResume;
    private static TextView cueBoth;
    private static TextView cueL;
    private static TextView cueR;
    private static TextView middle;
    private static TextView sayPraise;
    private static Context app;
    private static Refresh refresh;

    private VrCoachOverlay() {}

    public static boolean isShown() {
        return root != null;
    }

    /** The footer button of the pult: the floating card, then Meta Horizon (where the trainer taps "Cast"). */
    public static void startCast(Activity a) {
        if (a == null) {
            return;
        }
        try {
            if (Build.VERSION.SDK_INT >= 23 && !Settings.canDrawOverlays(a)) {
                Toast.makeText(a, tr("Разреши „Показване върху други приложения“ — така пултът стои върху картината",
                        "Allow \"Display over other apps\" — so the pult stays over the picture"), Toast.LENGTH_LONG).show();
                a.startActivity(new Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                        Uri.parse("package:" + a.getPackageName())));
                return;
            }
            Intent horizon = a.getPackageManager().getLaunchIntentForPackage(HORIZON);
            if (horizon == null) {
                Toast.makeText(a, tr("Инсталирай Meta Horizon на таблета — с него очилата пращат картината",
                        "Install Meta Horizon on the tablet — the headset casts to it"), Toast.LENGTH_LONG).show();
                try {
                    a.startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse("market://details?id=" + HORIZON)));
                } catch (Throwable ignored) {
                }
                return;
            }
            show(a.getApplicationContext());
            horizon.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            a.startActivity(horizon);
            Toast.makeText(a, tr("В очилата: Камера → Cast → Meta Horizon app", "On the headset: Camera → Cast → Meta Horizon app"),
                    Toast.LENGTH_LONG).show();
            WearableBleDiagLog.log("vr", "coach cast: overlay + Horizon");
        } catch (Throwable t) {
            XemsGuard.report("VrCoachOverlay.startCast", t);
        }
    }

    static void show(Context c) {
        if (root != null) {
            return;
        }
        app = c;
        wm = (WindowManager) c.getSystemService(Context.WINDOW_SERVICE);
        int type = Build.VERSION.SDK_INT >= 26 ? WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
                : WindowManager.LayoutParams.TYPE_PHONE;
        lp = new WindowManager.LayoutParams(XemsUi.dp(c, CARD_DP), ViewGroup.LayoutParams.WRAP_CONTENT,
                type, WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE, PixelFormat.TRANSLUCENT);
        lp.gravity = Gravity.TOP | Gravity.END;
        lp.x = XemsUi.dp(c, 12);
        lp.y = XemsUi.dp(c, 60);

        root = new FrameLayout(c);
        card = XemsUi.vertical(c);
        card.setBackgroundDrawable(XemsUi.rounded(XemsUi.alpha(XemsUi.CARD, 0xF0), XemsUi.dp(c, 18), XemsUi.STROKE,
                XemsUi.dp(c, 1)));
        card.setPadding(XemsUi.dp(c, 10), XemsUi.dp(c, 6), XemsUi.dp(c, 10), XemsUi.dp(c, 10));

        LinearLayout bar = XemsUi.horizontal(c);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        TextView title = XemsUi.text(c, "⋮⋮  " + tr("Пулт VR", "VR coach"), 14, XemsUi.TEXT, true);
        bar.addView(title, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        TextView fold = XemsUi.iconButton(c, "–", XemsUi.SURFACE, XemsUi.TEXT, 32);
        fold.setOnClickListener(new Click(Click.FOLD));
        bar.addView(fold, new LinearLayout.LayoutParams(XemsUi.dp(c, 32), XemsUi.dp(c, 32)));
        TextView close = XemsUi.iconButton(c, "✕", XemsUi.SURFACE, XemsUi.TEXT, 32);
        close.setOnClickListener(new Click(Click.CLOSE));
        LinearLayout.LayoutParams cl = new LinearLayout.LayoutParams(XemsUi.dp(c, 32), XemsUi.dp(c, 32));
        cl.leftMargin = XemsUi.dp(c, 6);
        bar.addView(close, cl);
        bar.setOnTouchListener(new Drag());
        card.addView(bar);

        VrTwinView twin = new VrTwinView(c, true);
        LinearLayout.LayoutParams tp = new LinearLayout.LayoutParams(XemsUi.dp(c, 250), XemsUi.dp(c, 190));
        tp.topMargin = XemsUi.dp(c, 6);
        card.addView(twin, tp);

        LinearLayout r1 = XemsUi.horizontal(c);
        FrameLayout ems = new FrameLayout(c);
        emsStop = btn(c, tr("❚❚ ЕМС", "❚❚ EMS"), XemsUi.DANGER_BTN, Click.EMS);
        emsStart = btn(c, tr("▶ ЕМС", "▶ EMS"), XemsUi.PRIMARY, Click.EMS);
        ems.addView(emsStop);
        ems.addView(emsStart);
        r1.addView(ems, XemsUi.weight(1f, 0, c));
        FrameLayout game = new FrameLayout(c);
        gPause = btn(c, tr("❚❚ Игра", "❚❚ Game"), XemsUi.SECONDARY, Click.PAUSE);
        gResume = btn(c, tr("▶ Игра", "▶ Game"), XemsUi.PRIMARY, Click.RESUME);
        game.addView(gPause);
        game.addView(gResume);
        game.addView(cueBoth = btn(c, tr("📳 Двете", "📳 Both"), XemsUi.SECONDARY, Click.CUE));
        r1.addView(game, XemsUi.weight(1f, 6, c));
        card.addView(r1, XemsUi.matchWrap(c, 8));
        LinearLayout r2 = XemsUi.horizontal(c);
        r2.addView(btn(c, tr("⌖ Центрирай", "⌖ Centre"), XemsUi.SECONDARY, Click.RECENTER), XemsUi.weight(1f, 0, c));
        FrameLayout mid = new FrameLayout(c);
        mid.addView(middle = btn(c, tr("◎ Средата", "◎ Middle"), XemsUi.SECONDARY, Click.MIDDLE));
        mid.addView(cueL = btn(c, tr("📳 Лява", "📳 Left"), XemsUi.SECONDARY, Click.CUE_L));
        r2.addView(mid, XemsUi.weight(1f, 6, c));
        card.addView(r2, XemsUi.matchWrap(c, 6));
        LinearLayout r3 = XemsUi.horizontal(c);
        FrameLayout praise = new FrameLayout(c);
        praise.addView(sayPraise = btn(c, tr("👍 Браво!", "👍 Great!"), XemsUi.SECONDARY, Click.PRAISE));
        praise.addView(cueR = btn(c, tr("📳 Дясна", "📳 Right"), XemsUi.SECONDARY, Click.CUE_R));
        r3.addView(praise, XemsUi.weight(1f, 0, c));
        r3.addView(btn(c, tr("↩ XEMS", "↩ XEMS"), XemsUi.GHOST, Click.BACK), XemsUi.weight(1f, 6, c));
        card.addView(r3, XemsUi.matchWrap(c, 6));
        root.addView(card);

        bubble = XemsUi.iconButton(c, "VR", VrPanel.TINT, XemsUi.ON_ACCENT, BUBBLE_DP);
        bubble.setOnClickListener(new Click(Click.UNFOLD));
        bubble.setOnTouchListener(new Drag());
        bubble.setVisibility(View.GONE);
        root.addView(bubble, new FrameLayout.LayoutParams(XemsUi.dp(c, BUBBLE_DP), XemsUi.dp(c, BUBBLE_DP)));

        wm.addView(root, lp);
        refreshNow();
        refresh = new Refresh();
        MAIN.postDelayed(refresh, REFRESH_MS);
    }

    public static void hide() {
        FrameLayout r = root;
        root = null;
        refresh = null;
        if (r != null && wm != null) {
            try {
                wm.removeView(r);
            } catch (Throwable ignored) {
            }
        }
    }

    private static TextView btn(Context c, String label, int style, int what) {
        TextView b = XemsUi.button(c, label, style);
        b.setTextSize(android.util.TypedValue.COMPLEX_UNIT_SP, 13);
        b.setOnClickListener(new Click(what));
        return b;
    }

    private static void refreshNow() {
        if (root == null) {
            return;
        }
        boolean running = VrCoach.emsRunning();
        emsStop.setVisibility(running ? View.VISIBLE : View.INVISIBLE);
        emsStart.setVisibility(running ? View.INVISIBLE : View.VISIBLE);
        VrView v = VrCoach.view();
        boolean paused = v != null && v.paused();
        boolean box = v != null && v.layer;
        gPause.setVisibility(!box && !paused ? View.VISIBLE : View.INVISIBLE);
        gResume.setVisibility(!box && paused ? View.VISIBLE : View.INVISIBLE);
        cueBoth.setVisibility(box ? View.VISIBLE : View.INVISIBLE);
        middle.setVisibility(box ? View.INVISIBLE : View.VISIBLE);
        cueL.setVisibility(box ? View.VISIBLE : View.INVISIBLE);
        sayPraise.setVisibility(box ? View.INVISIBLE : View.VISIBLE);
        cueR.setVisibility(box ? View.VISIBLE : View.INVISIBLE);
        String a = VrTwinView.alert(v, true);
        bubble.setBackgroundDrawable(XemsUi.rounded(a != null ? XemsUi.AMBER : v != null ? XemsUi.GO : VrPanel.TINT,
                XemsUi.dp(app, 28), 0, 0));
    }

    private static String tr(String bg, String en) {
        return XemsLang.tr(bg, en);
    }

    private static void resize(int dp) {
        if (lp == null || root == null) {
            return;
        }
        lp.width = XemsUi.dp(app, dp);
        try {
            wm.updateViewLayout(root, lp);
        } catch (Throwable ignored) {
        }
    }

    private static void toBack() {
        Context c = app;
        hide();
        if (c == null) {
            return;
        }
        Intent i = c.getPackageManager().getLaunchIntentForPackage(c.getPackageName());
        if (i != null) {
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_REORDER_TO_FRONT);
            c.startActivity(i);
        }
    }

    // ================================================================ handlers (named, dx-safe)

    static final class Click implements View.OnClickListener {
        static final int FOLD = 0, UNFOLD = 1, CLOSE = 2, EMS = 3, PAUSE = 4, RESUME = 5, RECENTER = 6, MIDDLE = 7,
                PRAISE = 8, BACK = 9, CUE = 10, CUE_L = 11, CUE_R = 12;
        private final int what;

        Click(int what) {
            this.what = what;
        }

        @Override
        public void onClick(View v) {
            try {
                XemsUi.haptic(v);
                boolean ok = true;
                switch (what) {
                    case FOLD:
                        card.setVisibility(View.GONE);
                        bubble.setVisibility(View.VISIBLE);
                        resize(BUBBLE_DP);
                        break;
                    case UNFOLD:
                        bubble.setVisibility(View.GONE);
                        card.setVisibility(View.VISIBLE);
                        resize(CARD_DP);
                        break;
                    case CLOSE:
                        hide();
                        return;
                    case EMS:
                        VrCoach.emsPlayPause();
                        break;
                    case PAUSE:
                        ok = VrCoach.send(VrWire.CMD_PAUSE, 1, 0, null);
                        break;
                    case RESUME:
                        ok = VrCoach.send(VrWire.CMD_PAUSE, 0, 0, null);
                        break;
                    case RECENTER:
                        ok = VrCoach.centreTwin() || VrCoach.send(VrWire.CMD_RECENTER, 0, 0, null);
                        break;
                    case CUE:
                        ok = VrCoach.buzz(VrWire.HAND_BOTH, 2);
                        break;
                    case CUE_L:
                        ok = VrCoach.buzz(VrWire.HAND_LEFT, 1);
                        break;
                    case CUE_R:
                        ok = VrCoach.buzz(VrWire.HAND_RIGHT, 1);
                        break;
                    case MIDDLE:
                        ok = VrCoach.send(VrWire.CMD_MARK, 1, 0, null);
                        break;
                    case PRAISE:
                        ok = VrCoach.say(tr(VrCoachScreen.SAY[0][0], VrCoachScreen.SAY[0][1]));
                        break;
                    case BACK:
                        toBack();
                        return;
                    default:
                }
                if (!ok) {
                    VrCoachScreen.notLinked(app);
                }
                refreshNow();
            } catch (Throwable t) {
                XemsGuard.report("VrCoachOverlay.click", t);
            }
        }
    }

    /** Drag the card (its top bar) or the bubble around the screen; a short touch stays a tap. */
    static final class Drag implements View.OnTouchListener {
        private float x0;
        private float y0;
        private int lx0;
        private int ly0;
        private boolean moved;

        @Override
        public boolean onTouch(View v, MotionEvent e) {
            if (lp == null || root == null) {
                return false;
            }
            switch (e.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    x0 = e.getRawX();
                    y0 = e.getRawY();
                    lx0 = lp.x;
                    ly0 = lp.y;
                    moved = false;
                    return v instanceof TextView ? false : true;    // the bubble keeps its click
                case MotionEvent.ACTION_MOVE:
                    float dx = e.getRawX() - x0;
                    float dy = e.getRawY() - y0;
                    if (Math.abs(dx) + Math.abs(dy) > XemsUi.dp(v.getContext(), 6)) {
                        moved = true;
                    }
                    if (moved) {
                        lp.x = lx0 - (int) dx;                       // gravity END: x grows to the left
                        lp.y = ly0 + (int) dy;
                        try {
                            wm.updateViewLayout(root, lp);
                        } catch (Throwable ignored) {
                        }
                        return true;
                    }
                    return false;
                default:
                    return moved;
            }
        }
    }

    static final class Refresh implements Runnable {
        @Override
        public void run() {
            if (refresh != this || root == null) {
                return;
            }
            try {
                refreshNow();
            } catch (Throwable t) {
                XemsGuard.report("VrCoachOverlay.refresh", t);
            }
            MAIN.postDelayed(this, REFRESH_MS);
        }
    }
}
