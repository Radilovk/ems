package com.isaigu.gymapp.widget;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.isaigu.gymapp.train.model.TrainItem;
import com.isaigu.gymapp.train.TrainItemManager;

import java.util.List;

/**
 * The right control panel, redrawn:
 *   ■ Stop            — square, top
 *   ▶ Start / ❚❚      — tall
 *   +                 — tall
 *   −                 — tall
 *   ⚙ Master          — square, bottom
 * The three tall buttons share all the height between the two squares. Each new button clicks
 * the original (hidden) one, so the training logic is untouched.
 */
public final class XemsPanel {
    private static final int ID_RIGHT_LAYOUT = 0x7f090155;
    private static final int ID_ADD = 0x7f090039;
    private static final int ID_MASTER = 0x7f09003a;
    private static final int ID_START = 0x7f09003b;
    private static final int ID_STOP = 0x7f09003c;
    private static final int ID_MINUS = 0x7f09003d;
    private static final String TAG = "xems_panel";

    private static XemsIcon startIcon;
    private static TextView startLabel;
    private static View startButton;
    private static View stopButton;
    private static View nextButton;
    /** The Auto module's colour (its tile in the module bar). */
    private static final int AUTO_TEAL = 0xFF26A69A;
    private static boolean shownRunning;
    private static LinearLayout sidebarRef;
    private static View panelRootRef;

    public static final int PRESS_START = 0;
    public static final int PRESS_PLUS = 1;
    public static final int PRESS_MINUS = 2;
    public static final int PRESS_STOP = 3;

    /** Press a main-panel button from elsewhere (the band's music screen). */
    public static boolean press(int which) {
        View root = panelRootRef;
        if (root == null) {
            return false;
        }
        int id = which == PRESS_PLUS ? ID_ADD : which == PRESS_MINUS ? ID_MINUS
                : which == PRESS_STOP ? ID_STOP : ID_START;
        if ((id == ID_START || id == ID_STOP) && com.isaigu.gymapp.ai.AutoSession.mainKeysOwned()) {
            if (id == ID_START) {
                com.isaigu.gymapp.ai.AutoSession.mainStartPause();
            } else {
                com.isaigu.gymapp.ai.AutoSession.mainStop();
            }
            return true;
        }
        View target = root.findViewById(id);
        if (target == null) {
            return false;
        }
        target.performClick();
        if (which == PRESS_START && startButton != null) {
            startButton.postDelayed(new Refresh(), 250);
        }
        return true;
    }

    public static boolean isRunning() {
        return isTrainingRunning();
    }

    private XemsPanel() {}

    public static void attach(View panelRoot) {
        try {
            attachImpl(panelRoot);
        } catch (Throwable t) {
            XemsGuard.report("XemsPanel.attach", t);
        }
    }

    private static void attachImpl(View panelRoot) {
        View side = panelRoot != null ? panelRoot.findViewById(ID_RIGHT_LAYOUT) : null;
        if (!(side instanceof LinearLayout)) {
            return;
        }
        LinearLayout sidebar = (LinearLayout) side;
        sidebarRef = sidebar;
        try {
            // Training report: one sample per second of every slot (wearable/SessionRecorder).
            Class.forName("com.isaigu.gymapp.wearable.SessionRecorder")
                    .getMethod("ensure", android.content.Context.class)
                    .invoke(null, sidebar.getContext());
        } catch (Throwable t) {
            XemsGuard.report("SessionRecorder.ensure", t);
        }
        panelRootRef = panelRoot;
        Context c = sidebar.getContext();
        XemsUi.init(c);
        View old = sidebar.findViewWithTag(TAG);
        if (old != null) {
            sidebar.removeView(old);
        }
        // Originals stay in the tree (hidden) and keep their click handlers.
        for (int i = 0; i < sidebar.getChildCount(); i++) {
            sidebar.getChildAt(i).setVisibility(View.GONE);
        }
        sidebar.setBackgroundColor(XemsUi.BG);
        sidebar.setPadding(XemsUi.dp(c, 6), XemsUi.dp(c, 8), XemsUi.dp(c, 8), XemsUi.dp(c, 8));

        LinearLayout col = XemsUi.vertical(c);
        col.setTag(TAG);
        int gap = XemsUi.dp(c, 8);

        Square stop = new Square(c);
        stop.addView(icon(c, XemsIcon.STOP, XemsUi.ON_ACCENT, null), centered(c, 0.55f));
        style(stop, XemsUi.DANGER, true);
        stop.setOnClickListener(new Delegate(panelRoot, ID_STOP));
        stopButton = stop;
        col.addView(stop, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));

        FrameLayout start = tall(c);
        startIcon = new XemsIcon(XemsIcon.PLAY, XemsUi.ON_ACCENT);
        start.addView(icon(c, 0, 0, startIcon), centered(c, 0.5f));
        startLabel = XemsUi.text(c, "", 12, XemsUi.ON_ACCENT, true);
        FrameLayout.LayoutParams ll = new FrameLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        ll.bottomMargin = XemsUi.dp(c, 12);
        start.addView(startLabel, ll);
        start.setOnClickListener(new StartClick(panelRoot));
        startButton = start;
        col.addView(start, weighted(gap));

        // ⏭ — only while Auto runs (between ▶ and +): the set ends / the next exercise comes / the next phase
        FrameLayout next = tall(c);
        next.addView(icon(c, XemsIcon.NEXT, XemsUi.ON_ACCENT, null), centered(c, 0.46f));
        TextView nl = XemsUi.text(c, XemsLang.tr("Следващо", "Next"), 12, XemsUi.ON_ACCENT, true);
        FrameLayout.LayoutParams nlp = new FrameLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        nlp.bottomMargin = XemsUi.dp(c, 12);
        next.addView(nl, nlp);
        style(next, AUTO_TEAL, true);
        next.setOnClickListener(new NextClick());
        next.setContentDescription(XemsLang.tr("Следващо упражнение", "Next exercise"));
        next.setVisibility(View.GONE);
        nextButton = next;
        col.addView(next, weighted(gap));

        FrameLayout plus = tall(c);
        // the overall strength: the most used keys of the training (owner, 1.1.716 — must stand out at a glance):
        // + solid accent, − the same accent as a tinted key
        plus.addView(icon(c, XemsIcon.PLUS, XemsUi.KEY_INK, null), centered(c, 0.5f));
        flat(plus, XemsUi.KEY_ACC);
        plus.setOnClickListener(new Delegate(panelRoot, ID_ADD));
        col.addView(plus, weighted(gap));

        FrameLayout minus = tall(c);
        minus.addView(icon(c, XemsIcon.MINUS, XemsUi.mix(XemsUi.KEY_ACC, XemsUi.TEXT, 0.2f), null), centered(c, 0.5f));
        tinted(minus, XemsUi.KEY_ACC);
        minus.setOnClickListener(new Delegate(panelRoot, ID_MINUS));
        col.addView(minus, weighted(gap));

        Square master = new Square(c);
        master.addView(icon(c, XemsIcon.SLIDERS, XemsUi.TEXT, null), centered(c, 0.42f));
        View orig = panelRoot.findViewById(ID_MASTER);
        if (orig instanceof TextView && ((TextView) orig).getText() != null) {
            TextView ml = XemsUi.text(c, ((TextView) orig).getText().toString(), 11, XemsUi.MUTED, true);
            FrameLayout.LayoutParams mlp = new FrameLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
            mlp.bottomMargin = XemsUi.dp(c, 6);
            master.addView(ml, mlp);
        }
        style(master, XemsUi.SURFACE, false);
        master.setOnClickListener(new Delegate(panelRoot, ID_MASTER));
        LinearLayout.LayoutParams mp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        mp.topMargin = gap;
        col.addView(master, mp);

        sidebar.addView(col, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));
        shownRunning = !isTrainingRunning();
        refresh();
    }

    /** Called every second by XemsNav and right after a start/pause tap. */
    static void refresh() {
        if (startButton == null || startIcon == null) {
            return;
        }
        // Other add-ons may re-show or re-order the original buttons: keep them hidden.
        LinearLayout sb = sidebarRef;
        if (sb != null) {
            for (int i = 0; i < sb.getChildCount(); i++) {
                View ch = sb.getChildAt(i);
                if (!TAG.equals(ch.getTag()) && ch.getVisibility() != View.GONE) {
                    ch.setVisibility(View.GONE);
                }
            }
        }
        // ⏭ exists only while Auto runs; dimmed when there is nothing to skip to (the recovery)
        if (nextButton != null) {
            boolean owned = com.isaigu.gymapp.ai.AutoSession.mainKeysOwned();
            nextButton.setVisibility(owned ? View.VISIBLE : View.GONE);
            if (owned) {
                boolean can = com.isaigu.gymapp.ai.AutoSession.canNext();
                nextButton.setAlpha(can ? 1f : 0.4f);
                nextButton.setEnabled(can);
            }
        }
        // the focus board has its own ■ and ▶ / ❚❚, for the client(s) picked there: not twice on the screen
        // (owner, 1.1.522 / 1.1.523)
        boolean solo = com.isaigu.gymapp.ai.FocusBoard.isShowing()
                && !com.isaigu.gymapp.ai.AutoSession.mainKeysOwned();
        int vis = solo ? View.GONE : View.VISIBLE;
        if (startButton.getVisibility() != vis) {
            startButton.setVisibility(vis);
        }
        if (stopButton != null && stopButton.getVisibility() != vis) {
            stopButton.setVisibility(vis);
        }
        // during Auto the tile shows Auto's state (its pauses keep the device on, at 0)
        int auto = com.isaigu.gymapp.ai.AutoSession.mainKeyState();
        boolean running = auto >= 0 ? auto == 1 : isTrainingRunning();
        if (running == shownRunning) {
            return;
        }
        shownRunning = running;
        startIcon.setType(running ? XemsIcon.PAUSE : XemsIcon.PLAY);
        startLabel.setText(running ? XemsLang.tr("Пауза", "Pause") : XemsLang.tr("Старт", "Start"));
        style(startButton, running ? XemsUi.PAUSE : XemsUi.GO, true);   // ❚❚ its own colour (1.1.523)
    }

    static boolean isTrainingRunning() {
        try {
            TrainItemManager m = com.isaigu.gymapp.wearable.WearableSyncHelper.getItemManager();
            List<TrainItem> items = m != null ? m.getItemList() : null;
            if (items == null) {
                return false;
            }
            for (int i = 0; i < items.size(); i++) {
                TrainItem it = items.get(i);
                if (it != null && !it.isEmpty() && it.data != null && it.data.start) {
                    return true;
                }
            }
        } catch (Throwable ignored) {
        }
        return false;
    }

    // ================================================================ views

    private static FrameLayout tall(Context c) {
        FrameLayout f = new FrameLayout(c);
        f.setClickable(true);
        XemsUi.pressable(f);
        return f;
    }

    private static LinearLayout.LayoutParams weighted(int topMargin) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
        lp.topMargin = topMargin;
        return lp;
    }

    private static View icon(Context c, int type, int color, XemsIcon given) {
        View v = new View(c);
        v.setBackground(given != null ? given : new XemsIcon(type, color));
        v.setDuplicateParentStateEnabled(true);
        return v;
    }

    /** Square icon box centred in its parent, sized to a share of the parent's width. */
    private static FrameLayout.LayoutParams centered(Context c, float share) {
        int s = Math.round(XemsUi.dp(c, 56) * share);
        return new FrameLayout.LayoutParams(s, s, Gravity.CENTER);
    }

    private static void style(View v, int fill, boolean solid) {
        Context c = v.getContext();
        float r = XemsUi.dp(c, 16);
        GradientDrawable g;
        if (solid) {
            g = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM,
                    new int[] {XemsUi.mix(fill, 0xFFFFFFFF, 0.12f), fill});
            g.setCornerRadius(r);
        } else {
            g = XemsUi.rounded(fill, r, XemsUi.STROKE, XemsUi.dp(c, 1));
        }
        Drawable bg = XemsUi.ripple(g, solid ? XemsUi.ON_ACCENT : XemsUi.TEXT, r);
        v.setBackground(bg);
        v.setElevation(XemsUi.dp(c, solid ? 4 : 1));
    }

    /** A solid key of the training family: one flat colour, the panels' corner (no gradient, no shadow). */
    private static void flat(View v, int fill) {
        Context c = v.getContext();
        float r = XemsUi.dp(c, 16);
        v.setBackground(XemsUi.ripple(XemsUi.rounded(fill, r, 0, 0), XemsUi.KEY_INK, r));
        v.setElevation(0);
    }

    /** A tinted key: a faint fill and a clear edge in {@code tint} (the partner of a solid key). */
    private static void tinted(View v, int tint) {
        Context c = v.getContext();
        float r = XemsUi.dp(c, 16);
        GradientDrawable g = XemsUi.rounded(XemsUi.alpha(tint, 0x24), r, XemsUi.alpha(tint, 0xB0), XemsUi.dp(c, 2));
        v.setBackground(XemsUi.ripple(g, tint, r));
        v.setElevation(XemsUi.dp(c, 1));
    }

    /** FrameLayout whose height equals its width. */
    static final class Square extends FrameLayout {
        Square(Context c) {
            super(c);
            setClickable(true);
            XemsUi.pressable(this);
        }

        @Override
        protected void onMeasure(int widthSpec, int heightSpec) {
            super.onMeasure(widthSpec, widthSpec);
        }
    }

    // ================================================================ clicks

    static final class Delegate implements View.OnClickListener {
        private final View root;
        private final int id;

        Delegate(View root, int id) {
            this.root = root;
            this.id = id;
        }

        @Override
        public void onClick(View v) {
            try {
                XemsUi.haptic(v);
                // an automatic session owns ▶ and ■ (docs/xems-auto-mode-spec.md §12): they drive it, not the device
                if ((id == ID_START || id == ID_STOP) && com.isaigu.gymapp.ai.AutoSession.mainKeysOwned()) {
                    if (id == ID_START) {
                        com.isaigu.gymapp.ai.AutoSession.mainStartPause();
                    } else {
                        com.isaigu.gymapp.ai.AutoSession.mainStop();
                    }
                    refresh();
                    return;
                }
                // "Главен" during an automatic / AI training: the impulse settings, locked except the width (1.1.601)
                if (id == ID_MASTER && com.isaigu.gymapp.ai.AutoSession.canShowLive()
                        && com.isaigu.gymapp.ai.LiveParamSheet.open(root)) {
                    return;
                }
                View target = root.findViewById(id);
                if (target != null) {
                    target.performClick();
                }
            } catch (Throwable t) {
                XemsGuard.report("XemsPanel.click", t);
            }
        }
    }

    static final class StartClick implements View.OnClickListener {
        private final Delegate delegate;

        StartClick(View root) {
            delegate = new Delegate(root, ID_START);
        }

        @Override
        public void onClick(View v) {
            delegate.onClick(v);
            v.postDelayed(new Refresh(), 250);
        }
    }

    static final class NextClick implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            try {
                XemsUi.haptic(v);
                com.isaigu.gymapp.ai.AutoSession.nextFromPanel();
                refresh();
            } catch (Throwable t) {
                XemsGuard.report("XemsPanel.next", t);
            }
        }
    }

    static final class Refresh implements Runnable {
        @Override
        public void run() {
            try {
                refresh();
            } catch (Throwable t) {
                XemsGuard.report("XemsPanel.refresh", t);
            }
        }
    }
}
