package com.isaigu.gymapp.ai;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.support.v7.widget.RecyclerView;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.isaigu.gymapp.bean.ProgramDataBean;
import com.isaigu.gymapp.bean.TrainProgram;
import com.isaigu.gymapp.train.TrainItemManager;
import com.isaigu.gymapp.train.model.TrainItem;
import com.isaigu.gymapp.train.utils.MusicSyncBridge;
import com.isaigu.gymapp.train.utils.PartStrength;
import com.isaigu.gymapp.wearable.PartPick;
import com.isaigu.gymapp.widget.XemsGuard;
import com.isaigu.gymapp.widget.XemsIcon;
import com.isaigu.gymapp.widget.XemsUi;

import java.util.ArrayList;
import java.util.List;

/**
 * Training screen, focus layout (owner, 1.1.412 — the BodyTech mock-ups): one client fills the place of the rows.
 * <pre>
 *  [client chips · +]          [Основен | Мускули | Кардио | Масаж]           time  battery  ⚙  ☰ Редове
 *  ┌ Гърди ┐                                   ┌ Трапец ┐   │ ( Интензитет 1 )  ( Интензитет 2 ) │
 *  │ Ръце  │      body, front | back           │ Гръб   │   │   −  +               −  +          │
 *  │ Корем │      (each zone lit by its        │ Кръст  │   │ Импулс 1  4 s ±   Импулс 2  4 s ±  │
 *  │ Бедро │       channel's real output)      │ Глутеус│   │   40 Hz ±           7 Hz ±         │
 *  └Прасец ┘                                   └З.бедро ┘   │  [∿]     [ ▶ Старт ]     [■]       │
 * </pre>
 * Nothing here holds training logic: every control presses the client's own row (still laid out under the board)
 * or calls the same TrainItem step the + / − of the right panel calls, so every hook — selected muscles
 * (PartStrength / PartPick), the double impulse, music sync, the safety guard at send time — stays in force.
 * The chips at the top switch the client on the board (more clients = more chips); "☰ Редове" gives back the
 * classic rows, the "◎ Фокус" pill over them brings the board back. Engines that own the rows (Auto, AI, a map)
 * get the classic rows.
 */
public final class FocusBoard {
    private static final String PREFS = "xems_focus";
    private static final String K_ROWS = "rows";
    private static final String K_LOCK = "lock";
    private static final String K_UPRIGHT = "upright";
    private static final long REFRESH_MS = 300L;
    private static final Handler H = new Handler(Looper.getMainLooper());
    private static final Refresh REFRESH = new Refresh();

    /** The mock-up's order: front muscles left, back muscles right (indices = PartStrenthBean.buwei). */
    private static final int[] LEFT = {AutoModel.CHEST, AutoModel.ARMS, AutoModel.ABS, AutoModel.FRONT_THIGH, AutoModel.CALF};
    private static final int[] RIGHT = {AutoModel.TRAPS, AutoModel.BACK, AutoModel.LOWER_BACK, AutoModel.GLUTES,
            AutoModel.BACK_THIGH};
    /** The factory muscle icons (header of the rows), buwei1 … buwei10. */
    private static final String[] ICONS = {"xiong", "fubu", "xiazhi", "xiaotui", "shoubi", "houxie", "bei", "yao",
            "bibu", "tui"};
    private static final String[] MODE_IDS = {"mainModeBtn", "strenthExist", "youyangyundong", "anmo"};

    static final int INT1 = 0;
    static final int INT2 = 1;
    static final int HZ1 = 2;
    static final int HZ2 = 3;
    static final int T1 = 4;
    static final int T2 = 5;
    /** A chip slide edge to edge = this much real strength (owner, 1.1.440). */
    static final int SLIDE = 20;

    private static View root;
    private static View left;
    private static FrameLayout frame;
    private static View board;
    private static TextView pill;
    private static TrainItem focus;
    private static boolean looping;

    private static LinearLayout clientRow;
    private static String clientsKey = "";
    /** The mode: one key ▾ in place of the four tabs (owner, 1.1.521); its menu while open. */
    private static LinearLayout modeKey;
    private static TextView modeName;
    private static View modeDot;
    private static android.widget.PopupWindow modePop;
    /** The tablet's clock (owner, 1.1.521: the time of day up there; the training's time is on its own bar). */
    private static TextView timeText;
    private static final java.text.SimpleDateFormat CLOCK =
            new java.text.SimpleDateFormat("HH:mm", java.util.Locale.US);
    private static SessionBar sessionBar;
    private static TextView timeMinus;
    private static TextView timePlus;
    private static TextView battText;
    private static LinearLayout linkKey;
    private static XemsIcon linkIcon;
    private static TextView linkText;
    private static AutoViews.BodyHeat body;
    private static Leaders leaders;
    private static Timeline timeline;
    private static ImageView lockKey;
    private static TextView syncKey;
    /** The impulse the controls touched last (1 / 2): what the muscles show while the client stands still. */
    private static int pick = 1;
    /** The 1 : 2 ratio lock and each client's ratio taken when it closed. */
    private static boolean locked;
    private static final java.util.WeakHashMap<TrainItem, Float> RATIO = new java.util.WeakHashMap<TrainItem, Float>();
    /** Colour of the impulse the muscles show (cyan 1, yellow 2, grey pause). */
    static int shownTint = 0xFF37D0EB;
    private static final Chip[] chips = new Chip[AutoModel.CHANNELS];
    private static Ring ring1;
    private static Ring ring2;
    private static TextView ring1Label;
    private static TextView imp1Val;
    private static TextView hz1Val;
    private static TextView imp2Title;
    private static TextView imp2Val;
    private static TextView hz2Val;
    private static View hz2Row;
    private static View ring2Steps;
    private static TextView waveKey;
    private static LinearLayout startKey;
    private static ImageView startIcon;
    private static TextView startLabel;
    private static int shownStart = -1;
    private static AiModel.Sex sex = AiModel.Sex.MALE;
    private static TrainItem sexOf;

    private FocusBoard() {}

    // ================================================================ attach

    // ================================================================ who ▶ / ❚❚ / ■ act on (owner, 1.1.523)

    private static java.lang.reflect.Method pickedOf;
    private static java.lang.reflect.Method pickOnlyOf;

    /** The client is picked for the master keys (widget/XemsLocalAvatar — another compile unit, by name). */
    static boolean picked(TrainItem it) {
        try {
            if (pickedOf == null) {
                pickedOf = Class.forName("com.isaigu.gymapp.widget.XemsLocalAvatar").getMethod("picked", TrainItem.class);
            }
            return Boolean.TRUE.equals(pickedOf.invoke(null, it));
        } catch (Throwable t) {
            return false;
        }
    }

    /** Only {@code it} picked (null = nobody: the keys act on everyone); the rows' photos follow. */
    static void pickOnly(TrainItem it) {
        try {
            if (pickOnlyOf == null) {
                pickOnlyOf = Class.forName("com.isaigu.gymapp.widget.XemsLocalAvatar")
                        .getMethod("pickOnly", TrainItem.class);
            }
            pickOnlyOf.invoke(null, it);
        } catch (Throwable t) {
            XemsGuard.report("FocusBoard.pickOnly", t);
        }
        rowsChanged();
    }

    /**
     * The clients ▶ / ❚❚ / ■ of the board act on: one client on the board → it; more → the ones picked (a client's
     * chip picks it alone), none picked (or "Всички") → all of them — the master panel's own rule.
     */
    static List<TrainItem> targets() {
        List<TrainItem> all = clients();
        if (all.size() <= 1) {
            return all;
        }
        List<TrainItem> out = new ArrayList<TrainItem>();
        for (int i = 0; i < all.size(); i++) {
            if (picked(all.get(i))) {
                out.add(all.get(i));
            }
        }
        return out.isEmpty() ? all : out;
    }

    /** More than one client and nobody picked: the keys act on all. */
    static boolean allTargeted() {
        List<TrainItem> all = clients();
        return all.size() > 1 && targets().size() == all.size();
    }

    private static boolean anyRunning(List<TrainItem> list) {
        for (int i = 0; i < list.size(); i++) {
            if (running(list.get(i))) {
                return true;
            }
        }
        return false;
    }

    /** ▶ / ❚❚ of the board: one client → its row's key; more → the targets pause if one runs, else start. */
    static final class StartClick implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            List<TrainItem> all = clients();
            if (all.size() <= 1 || com.isaigu.gymapp.ai.AutoSession.mainKeysOwned()) {
                press("startpaulse");
                return;
            }
            List<TrainItem> t = targets();
            boolean run = anyRunning(t);
            for (int i = 0; i < t.size(); i++) {
                try {
                    TrainItem it = t.get(i);
                    if (run && running(it)) {
                        it.stop();
                    } else if (!run && !running(it)) {
                        it.start();
                    }
                } catch (Throwable e) {
                    XemsGuard.report("FocusBoard.start", e);
                }
            }
            later();
        }
    }

    /** ■ of the board: one client → its row's ■; more → the master ■ (the picked ones, or the end for all). */
    static final class StopClick implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            if (clients().size() <= 1 || !com.isaigu.gymapp.widget.XemsPanel.press(
                    com.isaigu.gymapp.widget.XemsPanel.PRESS_STOP)) {
                press("stop");
            }
            later();
        }
    }

    /** "Всички": nobody picked — the keys act on every client on the board. */
    static final class AllClick implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            pickOnly(null);
            clientsKey = "";
            refresh();
        }
    }

    public static boolean isShowing() {
        return board != null && board.getVisibility() == View.VISIBLE && board.isAttachedToWindow();
    }

    /** XemsNav: the training panel was (re)built. */
    public static void sync(View any) {
        if (any != null) {
            root = any.getRootView();
        }
        tick();
    }

    /** Every second (XemsNav tick) and after every action: builds, shows or hides the board. */
    public static void tick() {
        try {
            View r = root;
            if (r == null) {
                return;
            }
            Context c = r.getContext();
            View l = find(r, "leftLayout");
            if (l == null || !com.isaigu.gymapp.widget.XemsNav.isTrainingPage()) {
                return;
            }
            if (l != left || frame == null || l.getParent() != frame) {
                wrap(c, l);
            }
            int n = clients().size();
            boolean free = engineFree();
            boolean showBoard = free && n > 0 && !rowsMode(c);
            orient(showBoard && wantUpright(c));
            if (showBoard) {
                if (board == null) {
                    board = build(c);
                    frame.addView(board, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                            ViewGroup.LayoutParams.MATCH_PARENT));
                    board.setAlpha(0f);
                    board.animate().alpha(1f).setDuration(220).start();
                }
                board.setVisibility(View.VISIBLE);
                startLoop();
            } else if (board != null) {
                board.setVisibility(View.GONE);
            }
            if (pill != null) {
                pill.setVisibility(!showBoard && free && n > 0 ? View.VISIBLE : View.GONE);
                pill.bringToFront();
            }
        } catch (Throwable t) {
            XemsGuard.report("FocusBoard.tick", t);
        }
    }

    /** The rows' column goes into a frame of the same size; the board and the pill lie over it. */
    private static void wrap(Context c, View l) {
        closeModeMenu();
        board = null;
        clientRow = null;
        clientsKey = "";
        frame = null;
        left = l;
        if (!(l.getParent() instanceof ViewGroup)) {
            return;
        }
        ViewGroup parent = (ViewGroup) l.getParent();
        if (parent instanceof FrameLayout && "xems_focus_frame".equals(parent.getTag())) {
            frame = (FrameLayout) parent;
            frame.removeAllViews();
            frame.addView(l, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT));
        } else {
            int at = parent.indexOfChild(l);
            ViewGroup.LayoutParams lp = l.getLayoutParams();
            parent.removeViewAt(at);
            FrameLayout f = new FrameLayout(c);
            f.setTag("xems_focus_frame");
            f.addView(l, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT));
            parent.addView(f, at, lp);
            frame = f;
        }
        frame.addOnLayoutChangeListener(new Shape());
        pill = XemsUi.text(c, "◎  " + AiText.t("Фокус", "Focus"), 14, XemsUi.TEXT, true);
        pill.setGravity(Gravity.CENTER);
        pill.setPadding(XemsUi.dp(c, 16), XemsUi.dp(c, 8), XemsUi.dp(c, 16), XemsUi.dp(c, 8));
        float r = XemsUi.dp(c, 18);
        pill.setBackgroundDrawable(XemsUi.ripple(XemsUi.glow(c, XemsUi.ACCENT, r), XemsUi.TEXT, r));
        XemsUi.pressable(pill);
        pill.setOnClickListener(new RowsClick(false));
        FrameLayout.LayoutParams plp = new FrameLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.TOP | Gravity.RIGHT);
        plp.topMargin = XemsUi.dp(c, 6);
        plp.rightMargin = XemsUi.dp(c, 6);
        pill.setVisibility(View.GONE);
        frame.addView(pill, plp);
    }

    /**
     * Auto, AI and the map own the rows (their own boards / looks) while they are on screen or run; music sync only
     * holds the ceiling. Not an Auto / AI card left in its setup or report stage, nor an Auto board left behind in a
     * training screen that was rebuilt (1.1.508: the board and its ◎ pill were gone for good after those).
     */
    private static boolean engineFree() {
        try {
            if (AutoBoard.onScreen() || AutoSession.ownsOutput() || MapRunner.isRunning()) {
                return false;
            }
            AutoSession.Stage as = AutoSession.getStage();
            if (as == AutoSession.Stage.CALIB || as == AutoSession.Stage.RUNNING) {
                return false;
            }
            AiSession.Stage s = AiSession.getStage();
            return s == AiSession.Stage.IDLE || s == AiSession.Stage.SETUP || s == AiSession.Stage.REPORT;
        } catch (Throwable t) {
            return true;
        }
    }

    private static boolean rowsMode(Context c) {
        try {
            return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getBoolean(K_ROWS, false);
        } catch (Throwable t) {
            return false;
        }
    }

    static final class RowsClick implements View.OnClickListener {
        private final boolean rows;

        RowsClick(boolean rows) {
            this.rows = rows;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            try {
                SharedPreferences.Editor e = v.getContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit();
                e.putBoolean(K_ROWS, rows).apply();
            } catch (Throwable ignored) {
            }
            tick();
        }
    }

    // ================================================================ clients / rows

    private static List<TrainItem> clients() {
        List<TrainItem> out = new ArrayList<TrainItem>();
        try {
            TrainItemManager m = com.isaigu.gymapp.wearable.WearableSyncHelper.getItemManager();
            List<TrainItem> all = m != null ? m.getItemList() : null;
            if (all != null) {
                for (int i = 0; i < all.size(); i++) {
                    TrainItem it = all.get(i);
                    if (it != null && !it.isEmpty()) {
                        out.add(it);
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        return out;
    }

    private static int position(TrainItem it) {
        try {
            TrainItemManager m = com.isaigu.gymapp.wearable.WearableSyncHelper.getItemManager();
            List<TrainItem> all = m != null ? m.getItemList() : null;
            return all != null ? all.indexOf(it) : -1;
        } catch (Throwable t) {
            return -1;
        }
    }

    /** The client on the board: the chosen one while it is in a slot, else the first. */
    static TrainItem current() {
        List<TrainItem> list = clients();
        if (focus != null && list.contains(focus)) {
            return focus;
        }
        focus = list.isEmpty() ? null : list.get(0);
        return focus;
    }

    /** The row of a slot, when the list has it laid out; else the list is moved to it (next refresh finds it). */
    private static View rowAt(int pos, boolean bring) {
        if (pos < 0 || root == null) {
            return null;
        }
        View rv = find(root, "recyclerView");
        if (!(rv instanceof RecyclerView)) {
            return null;
        }
        RecyclerView list = (RecyclerView) rv;
        for (int i = 0; i < list.getChildCount(); i++) {
            View ch = list.getChildAt(i);
            if (list.getChildAdapterPosition(ch) == pos) {
                return ch;
            }
        }
        if (bring) {
            list.scrollToPosition(pos);
        }
        return null;
    }

    private static View row() {
        TrainItem it = current();
        return it != null ? rowAt(position(it), true) : null;
    }

    private static View inRow(String name) {
        View row = row();
        return row != null ? find(row, name) : null;
    }

    /**
     * Presses a control of the client's own row. A row out of the list's view has no views: the list is moved to it
     * (rowAt) and the press is done once it is laid out, instead of being lost.
     */
    static boolean press(String name) {
        View v = inRow(name);
        if (v == null) {
            H.postDelayed(new PressLater(name), 150);
            return false;
        }
        v.performClick();
        later();
        return true;
    }

    /** The press of a row that was not laid out yet (see {@link #press}). */
    static final class PressLater implements Runnable {
        private final String id;

        PressLater(String id) {
            this.id = id;
        }

        @Override
        public void run() {
            View v = inRow(id);
            if (v == null) {
                hint(AiText.t("Редът на клиента още се зарежда — опитай пак.", "The client's row is loading — try again."));
                return;
            }
            v.performClick();
            later();
        }
    }

    /** − / + of the row's own impulse / pause time (its AmountView buttons). */
    static void time(boolean pause, int dir) {
        View av = inRow(pause ? "paulsestop" : "paulsecontinue");
        View b = av != null ? find(av, dir > 0 ? "btnIncrease" : "btnDecrease") : null;
        if (b != null) {
            b.performClick();
        }
        later();
    }

    /** The + / − of the right panel, for the client on the board only. */
    static void step(int what, int d) {
        TrainItem it = current();
        ProgramDataBean b = bean(it);
        if (b == null || d == 0) {
            return;
        }
        pick = what == INT2 || what == HZ2 || what == T2 ? 2 : 1;
        try {
            switch (what) {
                case INT1:
                    if (PartStrength.boardSelected(it, d, false)) {   // marked: as their chips (1.1.445)
                        break;
                    }
                    main(it, b, d);
                    break;
                case INT2:
                    if (!second(it, b)) {
                        hint(AiText.t("Включи втория импулс с ∿.", "Turn the second impulse on with ∿."));
                        return;
                    }
                    if (PartStrength.boardSelected(it, d, true)) {
                        break;                      // marked muscles: their second impulse (owner, 1.1.444)
                    }
                    pause(it, b, d);
                    break;
                case HZ1:
                    it.addHz(d);
                    break;
                case HZ2:
                    if (!second(it, b)) {
                        hint(AiText.t("Включи втория импулс с ∿.", "Turn the second impulse on with ∿."));
                        return;
                    }
                    it.addPauseHz(d);
                    break;
                case T1:
                    time(false, d);
                    return;
                case T2:
                    time(true, d);
                    return;
                default:
                    return;
            }
        } catch (Throwable t) {
            XemsGuard.report("FocusBoard.step", t);
        }
        refresh();
    }

    /** A ring released at {@code target} (0–100): the same path as that many steps of its + / −. */
    static void setTo(int what, int target) {
        TrainItem it = current();
        ProgramDataBean b = bean(it);
        if (b == null) {
            return;
        }
        int now = what == INT2 ? ring2Level(it, b) : ringLevel(it, b);
        step(what, target - now);
    }

    /** Main strength by d; with the ratio locked the second impulse follows (same ratio). */
    private static void main(TrainItem it, ProgramDataBean b, int d) {
        int m0 = b.strenth;
        int p0 = b.pauseStrenthPercent;
        if (!MusicSyncBridge.onMaStrengthDelta(it, d)) {
            it.addStrenth(d);
        }
        int m1 = b.strenth;
        if (locked && second(it, b) && m1 != m0) {
            float r = ratio(it, m0, p0);
            int p1 = Math.max(0, Math.min(PartStrength.secondCap(it, b), Math.round(m1 * r)));
            if (p1 != b.pauseStrenthPercent) {
                it.addPauseStrenth(p1 - b.pauseStrenthPercent);
            }
        }
        // the main went down: the second comes down with it to its top (1.5 × the main) — no message, the ring follows
        int cap = PartStrength.secondCap(it, b);
        if (second(it, b) && b.pauseStrenthPercent > cap) {
            it.addPauseStrenth(cap - b.pauseStrenthPercent);
        }
    }

    /** Second impulse's strength by d; with the ratio locked the main follows (same ratio). */
    private static void pause(TrainItem it, ProgramDataBean b, int d) {
        int m0 = b.strenth;
        int p0 = b.pauseStrenthPercent;
        // a hard top (owner, 2026-11-25): the ring never goes past 1.5 × the main; the message only when pushed there
        int cap = locked ? 100 : PartStrength.secondCap(it, b);
        if (d > 0 && p0 + d > cap) {
            d = Math.max(0, cap - p0);
            hint(AiText.t("Вторият импулс е най-много 1,5 пъти основния (" + cap + ")",
                    "The second impulse is at most 1.5 times the main one (" + cap + ")"));
            if (d == 0) {
                return;
            }
        }
        it.addPauseStrenth(d);
        int p1 = b.pauseStrenthPercent;
        if (locked && p1 != p0) {
            float r = ratio(it, m0, p0);
            if (r > 0.001f) {
                int m1 = Math.max(0, Math.min(100, Math.round(p1 / r)));
                if (m1 != b.strenth && !MusicSyncBridge.onMaStrengthDelta(it, m1 - b.strenth)) {
                    it.addStrenth(m1 - b.strenth);
                }
            }
        }
    }

    /** Impulse 2 ÷ impulse 1, taken when the lock closed (kept exact while both move), else from now. */
    private static float ratio(TrainItem it, int m0, int p0) {
        Float r = RATIO.get(it);
        if (r == null) {
            r = m0 > 0 ? p0 / (float) m0 : 1f;
            RATIO.put(it, r);
        }
        return r;
    }

    /** What ring 2 stands for: the marked muscles' second impulse, or the second impulse's strength. */
    private static int ring2Level(TrainItem it, ProgramDataBean b) {
        int lv = PartStrength.selectedSecond(it);
        return lv >= 0 ? lv : b.pauseStrenthPercent;
    }

    /** What ring 1 stands for: the marked muscles' level, or the main strength. */
    private static int ringLevel(TrainItem it, ProgramDataBean b) {
        int[] lv = PartStrength.levels(it, b, false);
        int max = -1;
        for (int k = 0; lv != null && k < lv.length; k++) {
            if (marked(it, k)) {
                max = Math.max(max, lv[k]);
            }
        }
        return max >= 0 ? max : b.strenth;
    }

    static final class LockClick implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            locked = !locked;
            RATIO.clear();
            TrainItem it = current();
            ProgramDataBean b = bean(it);
            if (locked && b != null) {
                ratio(it, b.strenth, b.pauseStrenthPercent);
                hint(AiText.t("Съотношението е заключено: 1 и 2 се движат заедно — един допир на мускул мени и двата.",
                        "Ratio locked: 1 and 2 move together — one tap on a muscle changes both."));
            }
            if (locked) {
                PartPick.allGreen();                // no muscle stays on the second impulse alone
                pick = 1;
                refresh();
            }
            try {
                v.getContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putBoolean(K_LOCK, locked)
                        .apply();
            } catch (Throwable ignored) {
            }
            paintLock(v.getContext());
        }
    }

    /** ∿: the second impulse on / off (wearable/DoubleImpulse.toggle) — straight on the client, not via its row. */
    static final class WaveClick implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            TrainItem it = current();
            if (it == null) {
                return;
            }
            com.isaigu.gymapp.wearable.DoubleImpulse.toggle(it, v);
            later();
            refresh();
        }
    }

    static final class SyncClick implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            TrainItem it = current();
            if (it == null) {
                return;
            }
            if (!com.isaigu.gymapp.wearable.DoubleImpulse.syncSecond(it, v)) {
                hint(AiText.t("Включи втория импулс с ∿ (не и в Мускули).",
                        "Turn the second impulse on with ∿ (not in Muscle)."));
                return;
            }
            RATIO.remove(it);
            pick = 2;
            later();
            refresh();
        }
    }

    private static void paintLock(Context c) {
        if (lockKey == null) {
            return;
        }
        float r = XemsUi.dp(c, 23);
        lockKey.setImageDrawable(new Padlock(locked ? XemsUi.TEXT : XemsUi.MUTED, locked));
        lockKey.setBackgroundDrawable(XemsUi.ripple(locked ? XemsUi.glow(c, XemsUi.mix(XemsUi.ACCENT, XemsUi.AMBER,
                0.5f), r) : XemsUi.rounded(XemsUi.SURFACE, r, XemsUi.STROKE, XemsUi.dp(c, 1)), XemsUi.TEXT, r));
        lockKey.setContentDescription(locked ? AiText.t("Съотношението е заключено", "Ratio locked")
                : AiText.t("Заключи съотношението 1 : 2", "Lock the 1 : 2 ratio"));
    }

    static ProgramDataBean bean(TrainItem it) {
        try {
            TrainProgram p = it != null ? it.getTrainProgram() : null;
            return p != null ? p.matchProgram() : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static int mode(TrainItem it) {
        TrainProgram p = it != null ? it.getTrainProgram() : null;
        return p != null ? p.useType : 0;
    }

    /** The second impulse runs (never in Мускули). */
    private static boolean second(TrainItem it, ProgramDataBean b) {
        return b != null && com.isaigu.gymapp.wearable.DoubleImpulse.shown(b) && mode(it) != 1;   // steady while a session leads
    }

    private static boolean marked(TrainItem it, int k) {
        return it != null && it.partsControl != null && k < it.partsControl.length && it.partsControl[k]
                && !off(it, k);
    }

    private static boolean off(TrainItem it, int k) {
        return it != null && it.partsDisabled != null && k < it.partsDisabled.length && it.partsDisabled[k];
    }

    // ================================================================ build

    private static View build(Context c) {
        XemsUi.init(c);
        builtPortrait = framePortrait();
        LinearLayout page = XemsUi.vertical(c);
        page.setBackgroundColor(XemsUi.BG);
        page.setClickable(true);
        int pad = XemsUi.dp(c, 6);
        page.setPadding(pad, pad, pad, pad);

        if (builtPortrait) {
            // upright (owner, 1.1.419): top bar on two lines, the cycle, the figures across the whole width, the ten
            // muscles in two rows of five under them, the controls at the bottom
            page.addView(topBar(c, true), new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
            LinearLayout.LayoutParams fl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1.2f);
            fl.topMargin = XemsUi.dp(c, 6);
            page.addView(figurePane(c), fl);
            LinearLayout.LayoutParams cl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
            cl.topMargin = XemsUi.dp(c, 8);
            page.addView(controlPane(c), cl);
        } else {
            page.addView(topBar(c, false), new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                    XemsUi.dp(c, 54)));
            LinearLayout main = XemsUi.horizontal(c);
            main.setGravity(Gravity.FILL_VERTICAL);
            LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
            mlp.topMargin = XemsUi.dp(c, 6);
            page.addView(main, mlp);
            main.addView(bodyPane(c), new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f));
            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(XemsUi.dp(c, 372),
                    ViewGroup.LayoutParams.MATCH_PARENT);
            rlp.leftMargin = XemsUi.dp(c, 8);
            main.addView(controlPane(c), rlp);
        }
        shownStart = -1;
        return page;
    }

    private static View topBar(Context c, boolean upright) {
        LinearLayout bar = XemsUi.horizontal(c);
        bar.setBackgroundDrawable(XemsUi.glass(c, XemsUi.dp(c, 14)));
        bar.setPadding(XemsUi.dp(c, 6), 0, XemsUi.dp(c, 6), 0);

        HorizontalScrollView hs = new HorizontalScrollView(c);
        hs.setHorizontalScrollBarEnabled(false);
        hs.setOverScrollMode(View.OVER_SCROLL_NEVER);
        clientRow = XemsUi.horizontal(c);
        hs.addView(clientRow);
        bar.addView(hs, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        modeKey = modeKey(c);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                XemsUi.dp(c, 42));
        tlp.leftMargin = XemsUi.dp(c, 8);
        tlp.rightMargin = XemsUi.dp(c, 10);
        bar.addView(modeKey, tlp);

        timeText = XemsUi.text(c, CLOCK.format(new java.util.Date()), upright ? 20 : 22, XemsUi.TEXT, true);
        timeText.setPadding(XemsUi.dp(c, 6), 0, XemsUi.dp(c, 8), 0);
        timeText.setContentDescription(AiText.t("Часът сега", "The time now"));
        bar.addView(timeText);
        battText = XemsUi.text(c, "", 13, XemsUi.GO_TEXT, true);
        battText.setPadding(0, 0, XemsUi.dp(c, 8), 0);
        bar.addView(battText);
        // the suit's Bluetooth link (owner, 1.1.449: no link sign on this screen): green on, amber reconnecting with its
        // clock (tap = try now), red none
        linkKey = XemsUi.horizontal(c);
        linkKey.setGravity(Gravity.CENTER_VERTICAL);
        linkKey.setPadding(XemsUi.dp(c, 8), 0, XemsUi.dp(c, 10), 0);
        ImageView li = new ImageView(c);
        linkIcon = new XemsIcon(XemsIcon.BLUETOOTH, XemsUi.GO_TEXT);
        li.setImageDrawable(linkIcon);
        linkKey.addView(li, new LinearLayout.LayoutParams(XemsUi.dp(c, 20), XemsUi.dp(c, 20)));
        linkText = XemsUi.text(c, "", 12.5f, XemsUi.GO_TEXT, true);
        linkText.setSingleLine(true);
        linkText.setPadding(XemsUi.dp(c, 4), 0, 0, 0);
        linkKey.addView(linkText);
        linkKey.setClickable(true);
        linkKey.setOnClickListener(new LinkClick());
        XemsUi.pressable(linkKey);
        LinearLayout.LayoutParams klp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                XemsUi.dp(c, 40));
        klp.rightMargin = XemsUi.dp(c, 6);
        bar.addView(linkKey, klp);

        TextView gear = XemsUi.iconButton(c, "⚙", XemsUi.SURFACE, XemsUi.TEXT, 40);
        gear.setOnClickListener(new PressRow("setting"));
        gear.setContentDescription(AiText.t("Параметри на клиента", "Client parameters"));
        bar.addView(gear);

        ImageView turn = new ImageView(c);
        int ip = XemsUi.dp(c, 9);
        turn.setPadding(ip, ip, ip, ip);
        turn.setImageDrawable(new Turn(XemsUi.TEXT, !upright));
        float tr = XemsUi.dp(c, 20);
        turn.setBackgroundDrawable(XemsUi.ripple(upright ? XemsUi.glow(c, XemsUi.ACCENT, tr)
                : XemsUi.rounded(XemsUi.SURFACE, tr, XemsUi.STROKE, XemsUi.dp(c, 1)), XemsUi.TEXT, tr));
        turn.setClickable(true);
        turn.setOnClickListener(new TurnClick());
        turn.setContentDescription(upright ? AiText.t("Хоризонтално", "Landscape") : AiText.t("Изправено", "Upright"));
        XemsUi.pressable(turn);
        LinearLayout.LayoutParams ulp = new LinearLayout.LayoutParams(XemsUi.dp(c, 40), XemsUi.dp(c, 40));
        ulp.leftMargin = XemsUi.dp(c, 6);
        bar.addView(turn, ulp);

        TextView rows = XemsUi.text(c, upright ? "☰" : "☰  " + AiText.t("Редове", "Rows"), 13.5f, XemsUi.MUTED, true);
        rows.setGravity(Gravity.CENTER);
        rows.setPadding(XemsUi.dp(c, 12), XemsUi.dp(c, 9), XemsUi.dp(c, 12), XemsUi.dp(c, 9));
        rows.setContentDescription(AiText.t("Редове", "Rows"));
        float r = XemsUi.dp(c, 12);
        rows.setBackgroundDrawable(XemsUi.ripple(XemsUi.rounded(XemsUi.SURFACE, r, XemsUi.STROKE, XemsUi.dp(c, 1)),
                XemsUi.TEXT, r));
        XemsUi.pressable(rows);
        rows.setOnClickListener(new RowsClick(true));
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        rlp.leftMargin = XemsUi.dp(c, 6);
        bar.addView(rows, rlp);
        if (upright) {
            bar.setMinimumHeight(XemsUi.dp(c, 52));
        }
        return bar;
    }

    private static final String[] MODE_NAMES_BG = {"Основен", "Мускули", "Кардио", "Масаж"};
    private static final String[] MODE_NAMES_EN = {"Main", "Muscle", "Cardio", "Massage"};
    private static final String[] MODE_HINTS_BG = {"сила и издръжливост", "максимално натоварване", "пулс и изгаряне",
            "възстановяване"};
    private static final String[] MODE_HINTS_EN = {"strength and endurance", "maximal load", "heart rate and burn",
            "recovery"};

    static String modeLabel(int i) {
        return AiText.t(MODE_NAMES_BG[i], MODE_NAMES_EN[i]);
    }

    /** The mode of the client on the board: one key — a dot, the mode's name and ▾; a tap opens the four modes. */
    private static LinearLayout modeKey(Context c) {
        LinearLayout k = XemsUi.horizontal(c);
        k.setGravity(Gravity.CENTER_VERTICAL);
        k.setPadding(XemsUi.dp(c, 14), 0, XemsUi.dp(c, 12), 0);
        float r = XemsUi.dp(c, 12);
        k.setBackgroundDrawable(XemsUi.ripple(XemsUi.glow(c, XemsUi.ACCENT, r), XemsUi.TEXT, r));
        modeDot = new View(c);
        // light theme: the key is solid accent, so its dot, name and ▾ are on-accent (white)
        int on = XemsUi.dark ? XemsUi.TEXT : XemsUi.ON_ACCENT;
        modeDot.setBackgroundDrawable(XemsUi.rounded(XemsUi.dark ? XemsUi.ACCENT : on, XemsUi.dp(c, 4), 0, 0));
        k.addView(modeDot, new LinearLayout.LayoutParams(XemsUi.dp(c, 8), XemsUi.dp(c, 8)));
        modeName = XemsUi.text(c, modeLabel(0).toUpperCase(), 14, on, true);
        modeName.setLetterSpacing(0.06f);
        modeName.setSingleLine(true);
        modeName.setPadding(XemsUi.dp(c, 10), 0, XemsUi.dp(c, 10), 0);
        modeName.setMinWidth(XemsUi.dp(c, 88));
        k.addView(modeName);
        ImageView chev = new ImageView(c);
        chev.setImageDrawable(new Chevron(on));
        k.addView(chev, new LinearLayout.LayoutParams(XemsUi.dp(c, 14), XemsUi.dp(c, 14)));
        k.setClickable(true);
        k.setOnClickListener(new ModeMenuClick());
        k.setContentDescription(AiText.t("Режим — избери", "Mode — choose"));
        XemsUi.pressable(k);
        return k;
    }

    /** The mode key: opens (or closes) the menu of the four modes under it. */
    static final class ModeMenuClick implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            if (modePop != null && modePop.isShowing()) {
                closeModeMenu();
                return;
            }
            openModeMenu(v);
        }
    }

    /** A row of the mode menu: the mode, as its tab did (the row's own mode button), then the menu closes. */
    static final class ModePick implements View.OnClickListener {
        private final int mode;

        ModePick(int mode) {
            this.mode = mode;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            closeModeMenu();
            TrainItem it = current();
            if (it != null && mode(it) == mode) {
                return;                                     // the mode already on: nothing to change
            }
            press(MODE_IDS[mode]);
            later();
        }
    }

    static void closeModeMenu() {
        try {
            if (modePop != null) {
                modePop.dismiss();
            }
        } catch (Throwable ignored) {
        }
        modePop = null;
    }

    /**
     * The four modes under the key: each its name, what it is for and its time; the one on now marked (accent, ✓).
     * Not focusable (UI-PITFALLS 2.4: a focusable popup brings the navigation bar back); a tap outside closes it.
     */
    private static void openModeMenu(View anchor) {
        try {
            Context c = anchor.getContext();
            TrainItem it = current();
            int now = it != null ? mode(it) : 0;
            TrainProgram p = it != null ? it.getTrainProgram() : null;
            LinearLayout list = XemsUi.vertical(c);
            int pad = XemsUi.dp(c, 6);
            list.setPadding(pad, pad, pad, pad);
            GradientDrawable bg = XemsUi.rounded(XemsUi.mix(XemsUi.BG, XemsUi.SURFACE, 0.6f), XemsUi.dp(c, 16),
                    XemsUi.STROKE, XemsUi.dp(c, 1));
            list.setBackgroundDrawable(bg);
            for (int i = 0; i < 4; i++) {
                boolean sel = i == now;
                LinearLayout row = XemsUi.horizontal(c);
                row.setGravity(Gravity.CENTER_VERTICAL);
                row.setPadding(XemsUi.dp(c, 14), XemsUi.dp(c, 10), XemsUi.dp(c, 14), XemsUi.dp(c, 10));
                float r = XemsUi.dp(c, 11);
                row.setBackgroundDrawable(XemsUi.ripple(sel ? XemsUi.glow(c, XemsUi.ACCENT, r)
                        : XemsUi.rounded(0x00000000, r, 0, 0), XemsUi.TEXT, r));
                boolean solid = sel && !XemsUi.dark;            // light theme: the chosen row is solid accent
                View dot = new View(c);
                dot.setBackgroundDrawable(XemsUi.rounded(solid ? XemsUi.ON_ACCENT : sel ? XemsUi.ACCENT
                        : XemsUi.alpha(XemsUi.MUTED, 0x80),
                        XemsUi.dp(c, 4), 0, 0));
                row.addView(dot, new LinearLayout.LayoutParams(XemsUi.dp(c, 8), XemsUi.dp(c, 8)));
                LinearLayout words = XemsUi.vertical(c);
                words.setPadding(XemsUi.dp(c, 12), 0, XemsUi.dp(c, 12), 0);
                TextView name = XemsUi.text(c, modeLabel(i), 15.5f, solid ? XemsUi.ON_ACCENT : XemsUi.TEXT, true);
                words.addView(name);
                TextView hint = XemsUi.text(c, AiText.t(MODE_HINTS_BG[i], MODE_HINTS_EN[i]), 12,
                        solid ? XemsUi.alpha(XemsUi.ON_ACCENT, 0xD0) : XemsUi.MUTED, false);
                words.addView(hint);
                row.addView(words, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
                int mins = minutes(p, i);
                TextView len = XemsUi.text(c, mins > 0 ? mins + " " + AiText.t("мин", "min") : "", 13,
                        solid ? XemsUi.ON_ACCENT : sel ? XemsUi.ACCENT : XemsUi.MUTED, true);
                row.addView(len);
                TextView tick = XemsUi.text(c, sel ? "✓" : "", 15, solid ? XemsUi.ON_ACCENT : XemsUi.ACCENT, true);
                tick.setGravity(Gravity.CENTER);
                row.addView(tick, new LinearLayout.LayoutParams(XemsUi.dp(c, 26), ViewGroup.LayoutParams.WRAP_CONTENT));
                row.setClickable(true);
                row.setOnClickListener(new ModePick(i));
                XemsUi.pressable(row);
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.WRAP_CONTENT);
                lp.topMargin = i == 0 ? 0 : XemsUi.dp(c, 2);
                list.addView(row, lp);
            }
            android.widget.PopupWindow pw = new android.widget.PopupWindow(list, XemsUi.dp(c, 300),
                    ViewGroup.LayoutParams.WRAP_CONTENT, false);
            pw.setOutsideTouchable(true);
            pw.setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(0x00000000));
            pw.setElevation(XemsUi.dp(c, 10));
            pw.setAnimationStyle(android.R.style.Animation_Dialog);
            modePop = pw;
            pw.showAsDropDown(anchor, 0, XemsUi.dp(c, 6));
        } catch (Throwable t) {
            XemsGuard.report("FocusBoard.modeMenu", t);
        }
    }

    /** The whole time of mode {@code i} of the program, in minutes (0 = unknown). */
    private static int minutes(TrainProgram p, int i) {
        if (p == null) {
            return 0;
        }
        ProgramDataBean b = i == 1 ? p.muscleTrainingProgramDataBean : i == 2 ? p.aerobicTrainingProgramDataBean
                : i == 3 ? p.massageModeProgramDataBean : p.programDataBean;
        return b != null && b.workLength > 0 ? (b.workLength + 30) / 60 : 0;
    }

    /** Upright: the cycle over the figures (whole width), the ten muscles in two rows of five under them. */
    private static View figurePane(Context c) {
        LinearLayout pane = XemsUi.vertical(c);
        pane.setBackgroundDrawable(new android.graphics.drawable.LayerDrawable(new android.graphics.drawable.Drawable[]{
                XemsUi.glass(c, XemsUi.dp(c, 18)), new AutoViews.Ground(c)}));
        int p = XemsUi.dp(c, 8);
        pane.setPadding(p, XemsUi.dp(c, 4), p, p);
        pane.addView(sessionRow(c), new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                XemsUi.dp(c, SESSION_H)));
        body = new AutoViews.BodyHeat(c);
        body.setOnTouchListener(new BodyTap());
        body.ground = pane;
        body.setContentDescription(AiText.t("Докосни мускул, за да го избереш", "Tap a muscle to pick it"));
        FrameLayout figs = new FrameLayout(c);
        figs.addView(body, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));
        leaders = new Leaders(c);
        figs.addView(leaders, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));
        LinearLayout.LayoutParams flp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
        flp.topMargin = XemsUi.dp(c, 2);
        pane.addView(figs, flp);
        timeline = new Timeline(c);
        LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                XemsUi.dp(c, 46));
        tl.topMargin = XemsUi.dp(c, 4);
        tl.leftMargin = XemsUi.dp(c, 18);
        tl.rightMargin = XemsUi.dp(c, 18);
        pane.addView(timeline, tl);
        for (int r = 0; r < 2; r++) {
            int[] ks = r == 0 ? LEFT : RIGHT;
            LinearLayout line = XemsUi.horizontal(c);
            for (int i = 0; i < ks.length; i++) {
                Chip ch = new Chip(c, ks[i], true);
                chips[ks[i]] = ch;
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f);
                lp.leftMargin = i == 0 ? 0 : XemsUi.dp(c, 5);
                line.addView(ch.view, lp);
            }
            LinearLayout.LayoutParams llp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                    XemsUi.dp(c, 58));
            llp.topMargin = XemsUi.dp(c, 6);
            pane.addView(line, llp);
        }
        return pane;
    }

    /** Height of the training bar (dp): the big time centred over the bar, the state pill centred under it. */
    static final int SESSION_H = 90;
    /** Centre line of the big time and of the − / + keys beside it (dp from the top). */
    static final int SESSION_TIME_CY = 19;
    /** Top of the bar (dp from the top). */
    static final int SESSION_BAR_Y = 42;

    /**
     * The training bar (1.1.531, owner): the time centred over the bar, − and + right beside it, on the time's line —
     * never on the bar's line; the bar runs the full width; the state under the bar, in the middle.
     */
    private static View sessionRow(Context c) {
        FrameLayout row = new FrameLayout(c);
        sessionBar = new SessionBar(c);
        row.addView(sessionBar, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));
        int k = 30;
        int top = SESSION_TIME_CY - k / 2;
        // the widest time ("00:00") + a gap: the keys keep still while the digits change
        float half = SessionBar.timeHalfWidth(c) + XemsUi.dp(c, 14) + XemsUi.dp(c, k) / 2f;
        timeMinus = timeKey(c, "−", -1);
        FrameLayout.LayoutParams ml = new FrameLayout.LayoutParams(XemsUi.dp(c, k), XemsUi.dp(c, k),
                Gravity.CENTER_HORIZONTAL | Gravity.TOP);
        ml.topMargin = XemsUi.dp(c, top);
        row.addView(timeMinus, ml);
        timeMinus.setTranslationX(-half);
        timePlus = timeKey(c, "+", +1);
        FrameLayout.LayoutParams pl = new FrameLayout.LayoutParams(XemsUi.dp(c, k), XemsUi.dp(c, k),
                Gravity.CENTER_HORIZONTAL | Gravity.TOP);
        pl.topMargin = XemsUi.dp(c, top);
        row.addView(timePlus, pl);
        timePlus.setTranslationX(half);
        return row;
    }

    private static TextView timeKey(Context c, String glyph, int dir) {
        TextView t = XemsUi.iconButton(c, glyph, XemsUi.SURFACE, XemsUi.TEXT, 30);
        t.setContentDescription(dir < 0 ? AiText.t("Минута по-малко", "A minute less")
                : AiText.t("Минута повече", "A minute more"));
        XemsUi.repeatOnHold(t, new AddTime(), dir);
        return t;
    }

    /** − / + of the training bar: the procedure's length a minute a step (hold = repeat). */
    static final class AddTime implements XemsUi.OnStep {
        @Override
        public void onStep(int direction) {
            TrainItem it = current();
            if (!com.isaigu.gymapp.train.utils.ProgramLive.canAddTime(it)) {
                hint(AiText.t("Времето на Авто / AI се води от плана им.", "Auto / AI keep their own plan's time."));
                return;
            }
            try {
                it.xemsAddTime(direction * 60);
            } catch (Throwable t) {
                XemsGuard.report("FocusBoard.addTime", t);
            }
            later();
        }
    }

    private static View bodyPane(Context c) {
        LinearLayout pane = XemsUi.horizontal(c);
        pane.setGravity(Gravity.FILL_VERTICAL);
        pane.setBackgroundDrawable(new android.graphics.drawable.LayerDrawable(new android.graphics.drawable.Drawable[]{
                XemsUi.glass(c, XemsUi.dp(c, 18)), new AutoViews.Ground(c)}));
        int p = XemsUi.dp(c, 8);
        pane.setPadding(p, p, p, p);
        pane.addView(chipColumn(c, LEFT), new LinearLayout.LayoutParams(XemsUi.dp(c, 168),
                ViewGroup.LayoutParams.MATCH_PARENT));
        LinearLayout mid = XemsUi.vertical(c);
        mid.addView(sessionRow(c), new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                XemsUi.dp(c, SESSION_H)));
        body = new AutoViews.BodyHeat(c);
        body.setOnTouchListener(new BodyTap());
        body.ground = pane;
        body.setContentDescription(AiText.t("Докосни мускул, за да го избереш", "Tap a muscle to pick it"));
        LinearLayout.LayoutParams bodyLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
        bodyLp.topMargin = XemsUi.dp(c, 4);
        mid.addView(body, bodyLp);
        // the impulse cycle under the feet (owner, 1.1.521), well inside the frame
        timeline = new Timeline(c);
        LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                XemsUi.dp(c, 46));
        tl.topMargin = XemsUi.dp(c, 6);
        tl.bottomMargin = XemsUi.dp(c, 8);
        tl.leftMargin = XemsUi.dp(c, 18);
        tl.rightMargin = XemsUi.dp(c, 18);
        mid.addView(timeline, tl);
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f);
        blp.leftMargin = p;
        blp.rightMargin = p;
        pane.addView(mid, blp);
        pane.addView(chipColumn(c, RIGHT), new LinearLayout.LayoutParams(XemsUi.dp(c, 168),
                ViewGroup.LayoutParams.MATCH_PARENT));
        FrameLayout holder = new FrameLayout(c);
        holder.addView(pane, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));
        leaders = new Leaders(c);
        holder.addView(leaders, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));
        return holder;
    }

    private static View chipColumn(Context c, int[] ks) {
        LinearLayout col = XemsUi.vertical(c);
        for (int i = 0; i < ks.length; i++) {
            Chip ch = new Chip(c, ks[i], false);
            chips[ks[i]] = ch;
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
            lp.topMargin = i == 0 ? 0 : XemsUi.dp(c, 6);
            col.addView(ch.view, lp);
        }
        return col;
    }

    // ================================================================ upright (button)

    /** The board as it is laid out now is upright (the rows' frame is taller than wide). */
    private static boolean framePortrait() {
        FrameLayout f = frame;
        if (f != null && f.getWidth() > 0 && f.getHeight() > 0) {
            return f.getHeight() > f.getWidth();
        }
        try {
            return f != null && f.getResources().getConfiguration().orientation
                    == android.content.res.Configuration.ORIENTATION_PORTRAIT;
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean wantUpright(Context c) {
        try {
            return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getBoolean(K_UPRIGHT, false);
        } catch (Throwable t) {
            return false;
        }
    }

    static final class TurnClick implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            boolean up = !wantUpright(v.getContext());
            try {
                v.getContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putBoolean(K_UPRIGHT, up).apply();
            } catch (Throwable ignored) {
            }
            tick();
        }
    }

    private static android.app.Activity activity(Context c) {
        while (c instanceof android.content.ContextWrapper) {
            if (c instanceof android.app.Activity) {
                return (android.app.Activity) c;
            }
            c = ((android.content.ContextWrapper) c).getBaseContext();
        }
        return null;
    }

    /**
     * Upright only while the board shows and the trainer asked for it; across again everywhere else. The app sizes dp
     * by the screen's width (AutoSize), so upright the kit (XemsUi: this board, the module bar, the modules' windows)
     * is held at the landscape density; the module bar shows icons only. Back across, the rows' list makes its rows
     * afresh — rows made upright had the upright size (the 1.1.310 lesson: rows of mixed sizes after a turn).
     */
    static void orient(boolean upright) {
        try {
            View r = root;
            android.app.Activity a = r != null ? activity(r.getContext()) : null;
            if (a == null) {
                return;
            }
            android.util.DisplayMetrics dm = a.getResources().getDisplayMetrics();
            if (!turned && dm.widthPixels > dm.heightPixels) {
                landDensity = dm.density;                    // across: the size every screen is made for
                landScaled = dm.scaledDensity;
            }
            if (upright) {
                if (!turned) {
                    turned = true;
                    hostOrientation = a.getRequestedOrientation();
                }
                if (landDensity > 0) {
                    XemsUi.forcedDensity = landDensity;
                    XemsUi.forcedScaled = landScaled;
                }
                if (a.getRequestedOrientation() != android.content.pm.ActivityInfo.SCREEN_ORIENTATION_SENSOR_PORTRAIT) {
                    a.setRequestedOrientation(android.content.pm.ActivityInfo.SCREEN_ORIENTATION_SENSOR_PORTRAIT);
                }
            } else if (turned) {
                turned = false;
                XemsUi.forcedDensity = 0;
                XemsUi.forcedScaled = 0;
                a.setRequestedOrientation(hostOrientation);
                H.postDelayed(new RowsAfresh(), 700);
            }
            com.isaigu.gymapp.widget.XemsNav.compact(turned);
            View side = r != null ? find(r, "rightLayout") : null;
            if (side != null) {
                side.setVisibility(turned ? View.GONE : View.VISIBLE);   // the global panel: across only
            }
        } catch (Throwable t) {
            XemsGuard.report("FocusBoard.orient", t);
        }
    }

    /** Back across: the list drops its rows and makes them again at the landscape size. */
    static final class RowsAfresh implements Runnable {
        @Override
        public void run() {
            try {
                View rv = root != null ? find(root, "recyclerView") : null;
                if (rv == null || turned) {
                    return;
                }
                Object adapter = rowsAdapter(rv);
                Object pool = rv.getClass().getMethod("getRecycledViewPool").invoke(rv);
                if (pool != null) {
                    pool.getClass().getMethod("clear").invoke(pool);
                }
                if (adapter != null) {
                    Class<?> ad = Class.forName("android.support.v7.widget.RecyclerView$Adapter");
                    rv.getClass().getMethod("setAdapter", ad).invoke(rv, adapter);
                }
            } catch (Throwable t) {
                XemsGuard.report("FocusBoard.rowsAfresh", t);
            }
        }
    }

    /**
     * The rows' own adapter (TrainAdapter). The list is a SwipeMenuRecyclerView: getAdapter() is its swipe wrapper,
     * and set again it wrapped the wrapper and dropped the observer on TrainAdapter — after a turn the rows no longer
     * followed a client added or removed (the board, which reads the manager, did: board and rows out of step).
     */
    static Object rowsAdapter(View rv) throws Exception {
        try {
            Object origin = rv.getClass().getMethod("getOriginAdapter").invoke(rv);
            if (origin != null) {
                return origin;
            }
        } catch (NoSuchMethodException ignored) {
        }
        return rv.getClass().getMethod("getAdapter").invoke(rv);
    }

    /** The rows redraw now (a client added or removed from the board). */
    static void rowsChanged() {
        try {
            View rv = root != null ? find(root, "recyclerView") : null;
            Object adapter = rv != null ? rowsAdapter(rv) : null;
            if (adapter != null) {
                adapter.getClass().getMethod("notifyDataSetChanged").invoke(adapter);
            }
        } catch (Throwable t) {
            XemsGuard.report("FocusBoard.rowsChanged", t);
        }
    }

    /** XemsNav: a page was opened — anything but training goes across again. */
    public static void onPage(boolean training) {
        if (!training) {
            FocusClients.close();
        }
        if (!training && turned) {
            orient(false);
        }
    }

    private static boolean turned;
    private static float landDensity;
    private static float landScaled;
    private static int hostOrientation = android.content.pm.ActivityInfo.SCREEN_ORIENTATION_LANDSCAPE;
    private static boolean builtPortrait;

    /** The frame changed shape (a turn): rebuild the board for the new shape. */
    static final class Shape implements View.OnLayoutChangeListener, Runnable {
        @Override
        public void onLayoutChange(View v, int l, int t, int r, int b, int ol, int ot, int or, int ob) {
            if (board != null && r - l > 0 && (b - t > r - l) != builtPortrait) {
                v.post(this);
            }
        }

        @Override
        public void run() {
            try {
                if (board != null && framePortrait() != builtPortrait && frame != null) {
                    closeModeMenu();
                    frame.removeView(board);
                    board = null;
                    clientsKey = "";
                    tick();
                }
            } catch (Throwable t) {
                XemsGuard.report("FocusBoard.shape", t);
            }
        }
    }

    /** A screen with a turn arrow: to upright ({@code toUpright}) or back across. */
    static final class Turn extends Drawable {
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final boolean toUpright;

        Turn(int color, boolean toUpright) {
            this.toUpright = toUpright;
            p.setColor(color);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeCap(Paint.Cap.ROUND);
            p.setStrokeJoin(Paint.Join.ROUND);
        }

        @Override
        public void draw(Canvas c) {
            android.graphics.Rect b = getBounds();
            float w = b.width();
            float h = b.height();
            p.setStrokeWidth(w * 0.09f);
            // the device in the shape it turns to
            float dw = toUpright ? w * 0.42f : w * 0.7f;
            float dh = toUpright ? h * 0.7f : h * 0.42f;
            float dx = b.left + (w - dw) / 2f + (toUpright ? w * 0.12f : 0f);
            float dy = b.top + (h - dh) / 2f + (toUpright ? 0f : h * 0.12f);
            c.drawRoundRect(new RectF(dx, dy, dx + dw, dy + dh), w * 0.08f, w * 0.08f, p);
            // the turn arrow in the free corner
            RectF arc = new RectF(b.left + w * 0.04f, b.top + h * 0.04f, b.left + w * 0.5f, b.top + h * 0.5f);
            c.drawArc(arc, 180, 90, false, p);
            float ax = arc.centerX();
            float ay = arc.top;
            c.drawLine(ax, ay, ax - w * 0.1f, ay - h * 0.07f, p);
            c.drawLine(ax, ay, ax - w * 0.1f, ay + h * 0.07f, p);
        }

        @Override
        public void setAlpha(int a) {
            p.setAlpha(a);
        }

        @Override
        public void setColorFilter(android.graphics.ColorFilter cf) {
            p.setColorFilter(cf);
        }

        @Override
        public int getOpacity() {
            return android.graphics.PixelFormat.TRANSLUCENT;
        }
    }

    private static View controlPane(Context c) {
        LinearLayout col = XemsUi.vertical(c);
        locked = c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getBoolean(K_LOCK, false);

        // the two intensities, the lock between them on top, "2 = 1" between them at the bottom
        LinearLayout rings = XemsUi.horizontal(c);
        rings.setGravity(Gravity.FILL_VERTICAL);
        rings.setBackgroundDrawable(XemsUi.glass(c, XemsUi.dp(c, 18)));
        rings.setPadding(XemsUi.dp(c, 6), XemsUi.dp(c, 8), XemsUi.dp(c, 6), XemsUi.dp(c, 8));
        ring1 = new Ring(c, XemsUi.ACCENT, INT1);
        ring2 = new Ring(c, XemsUi.AMBER, INT2);
        ring1Label = XemsUi.text(c, AiText.t("Интензитет 1", "Intensity 1"), 13, XemsUi.ACCENT, true);
        TextView ring2Label = XemsUi.text(c, AiText.t("Интензитет 2", "Intensity 2"), 13, XemsUi.AMBER, true);
        rings.addView(ringColumn(c, ring1, ring1Label, INT1, null),
                new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f));

        LinearLayout mid = XemsUi.vertical(c);
        mid.setGravity(Gravity.CENTER_HORIZONTAL);
        lockKey = new ImageView(c);
        int ip = XemsUi.dp(c, 11);
        lockKey.setPadding(ip, ip, ip, ip);
        lockKey.setClickable(true);
        lockKey.setOnClickListener(new LockClick());
        XemsUi.pressable(lockKey);
        mid.addView(lockKey, new LinearLayout.LayoutParams(XemsUi.dp(c, KEY), XemsUi.dp(c, KEY)));
        paintLock(c);
        View link = new View(c);
        link.setBackgroundDrawable(XemsUi.rounded(XemsUi.alpha(XemsUi.STROKE, 0xCC), XemsUi.dp(c, 1), 0, 0));
        LinearLayout.LayoutParams llp = new LinearLayout.LayoutParams(XemsUi.dp(c, 2), 0, 1f);
        llp.topMargin = XemsUi.dp(c, 6);
        llp.bottomMargin = XemsUi.dp(c, 6);
        mid.addView(link, llp);
        syncKey = XemsUi.text(c, "2=1", 13, XemsUi.AMBER, true);
        syncKey.setGravity(Gravity.CENTER);
        float kr = XemsUi.dp(c, KEY / 2f);
        syncKey.setBackgroundDrawable(XemsUi.ripple(XemsUi.rounded(XemsUi.SURFACE, kr,
                XemsUi.alpha(XemsUi.AMBER, 0x99), XemsUi.dp(c, 1)), XemsUi.AMBER, kr));
        syncKey.setContentDescription(AiText.t("Импулс 2 = импулс 1", "Impulse 2 = impulse 1"));
        syncKey.setOnClickListener(new SyncClick());
        XemsUi.pressable(syncKey);
        mid.addView(syncKey, new LinearLayout.LayoutParams(XemsUi.dp(c, KEY), XemsUi.dp(c, KEY)));
        rings.addView(mid, new LinearLayout.LayoutParams(XemsUi.dp(c, KEY), ViewGroup.LayoutParams.MATCH_PARENT));

        View[] steps2 = new View[1];
        rings.addView(ringColumn(c, ring2, ring2Label, INT2, steps2),
                new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f));
        ring2Steps = steps2[0];
        col.addView(rings, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1.25f));

        // impulse 1 | impulse 2 (pause without it)
        LinearLayout imps = XemsUi.horizontal(c);
        TextView[] v1 = new TextView[3];
        TextView[] v2 = new TextView[3];
        View[] hzRow2 = new View[1];
        imps.setGravity(Gravity.FILL_VERTICAL);
        imps.addView(impulseCard(c, AiText.t("Импулс 1", "Impulse 1"), XemsUi.ACCENT, T1, HZ1, v1, null),
                new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f));
        LinearLayout.LayoutParams i2 = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f);
        i2.leftMargin = XemsUi.dp(c, 8);
        imps.addView(impulseCard(c, AiText.t("Импулс 2", "Impulse 2"), XemsUi.AMBER, T2, HZ2, v2, hzRow2), i2);
        imp1Val = v1[1];
        hz1Val = v1[2];
        imp2Title = v2[0];
        imp2Val = v2[1];
        hz2Val = v2[2];
        hz2Row = hzRow2[0];
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
        ilp.topMargin = XemsUi.dp(c, 8);
        col.addView(imps, ilp);

        // ∿ · ▶ · ■
        LinearLayout keys = XemsUi.horizontal(c);
        keys.setGravity(Gravity.FILL_VERTICAL);
        float r = XemsUi.dp(c, 16);
        waveKey = XemsUi.text(c, "∿", 34, XemsUi.KEY_AMBER, true);
        waveKey.setGravity(Gravity.CENTER);
        waveKey.setOnClickListener(new WaveClick());
        waveKey.setContentDescription(AiText.t("Втори импулс", "Second impulse"));
        XemsUi.pressable(waveKey);
        keys.addView(waveKey, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f));

        startKey = XemsUi.horizontal(c);
        startKey.setGravity(Gravity.CENTER);
        startIcon = new ImageView(c);
        startKey.addView(startIcon, new LinearLayout.LayoutParams(XemsUi.dp(c, 30), XemsUi.dp(c, 30)));
        // the skin's own voice (as ОСНОВЕН / АКТИВЕН / ТРЕНИРОВКА): bold capitals, spaced (owner, 1.1.717)
        startLabel = XemsUi.text(c, "", 17, 0xFFFFFFFF, true);
        startLabel.setLetterSpacing(0.1f);
        startLabel.setAllCaps(true);
        startLabel.setPadding(XemsUi.dp(c, 12), 0, 0, 0);
        startKey.addView(startLabel);
        startKey.setClickable(true);
        startKey.setOnClickListener(new StartClick());
        XemsUi.pressable(startKey);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1.7f);
        slp.leftMargin = XemsUi.dp(c, 8);
        keys.addView(startKey, slp);

        FrameLayout stop = new FrameLayout(c);
        // the one solid key: a deep wine red that sits on the navy (owner, 1.1.698 — as in Deep Wave: the bright red
        // shouted louder than the client's numbers)
        GradientDrawable sg = new GradientDrawable();
        sg.setColor(XemsUi.KEY_WINE);
        sg.setCornerRadius(r);
        stop.setBackgroundDrawable(XemsUi.ripple(sg, 0xFFFFFFFF, r));
        ImageView si = new ImageView(c);
        si.setImageDrawable(new XemsIcon(XemsIcon.STOP, 0xFFFFFFFF));
        stop.addView(si, new FrameLayout.LayoutParams(XemsUi.dp(c, 26), XemsUi.dp(c, 26), Gravity.CENTER));
        stop.setClickable(true);
        stop.setOnClickListener(new StopClick());
        stop.setContentDescription(AiText.t("Стоп", "Stop"));
        XemsUi.pressable(stop);
        LinearLayout.LayoutParams stl = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f);
        stl.leftMargin = XemsUi.dp(c, 8);
        keys.addView(stop, stl);

        LinearLayout.LayoutParams klp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                XemsUi.dp(c, 78));
        klp.topMargin = XemsUi.dp(c, 8);
        col.addView(keys, klp);
        return col;
    }

    /** One size for every − / + of the panel (owner, 1.1.415: the intensity ones). */
    static final int KEY = 46;

    private static View ringColumn(Context c, Ring ring, TextView label, int what, View[] stepsOut) {
        LinearLayout col = XemsUi.vertical(c);
        col.setGravity(Gravity.CENTER_HORIZONTAL);
        label.setGravity(Gravity.CENTER);
        col.addView(label, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
        rlp.topMargin = XemsUi.dp(c, 2);
        col.addView(ring, rlp);
        View steps = stepper(c, what);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = XemsUi.dp(c, 2);
        col.addView(steps, slp);
        if (stepsOut != null) {
            stepsOut[0] = steps;
        }
        return col;
    }

    /** Round − and + (hold = repeat, faster the longer), the one size of the panel. */
    private static LinearLayout stepper(Context c, int what) {
        LinearLayout row = XemsUi.horizontal(c);
        // the strength keys are the second most used on the board (owner, 1.1.716: everything looked one wash):
        // tonal in the channel's colour, + a shade fuller; the impulse keys below stay plain and quieter
        int tint = what == INT1 ? XemsUi.KEY_ACC : XemsUi.KEY_AMBER;
        row.addView(strengthKey(c, "−", what, -1, tint));
        View gap = new View(c);
        row.addView(gap, new LinearLayout.LayoutParams(XemsUi.dp(c, 22), 1));
        row.addView(strengthKey(c, "+", what, +1, tint));
        return row;
    }

    /** A strength − / +: a tinted disc with a clear edge and the glyph in the channel's colour. */
    private static TextView strengthKey(Context c, String glyph, int what, int dir, int tint) {
        TextView k = XemsUi.iconButton(c, glyph, XemsUi.SURFACE, XemsUi.mix(tint, XemsUi.TEXT, 0.15f), KEY);
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        g.setColor(XemsUi.alpha(tint, dir > 0 ? 0x3A : 0x22));
        g.setStroke(XemsUi.dp(c, 1.5f), XemsUi.alpha(tint, dir > 0 ? 0xD0 : 0x90));
        k.setBackgroundDrawable(XemsUi.ripple(g, tint, XemsUi.dp(c, KEY)));
        XemsUi.repeatOnHold(k, new Step(what), dir);
        return k;
    }

    private static TextView key(Context c, String glyph, int what, int dir) {
        // impulse time / Hz: set once per program — plain and a step quieter than the strength keys (1.1.716)
        TextView k = XemsUi.iconButton(c, glyph, XemsUi.SURFACE, XemsUi.mix(XemsUi.TEXT, XemsUi.MUTED, 0.45f), KEY);
        XemsUi.repeatOnHold(k, new Step(what), dir);
        return k;
    }

    /** out = {title, time value, Hz value}; hzOut = the Hz line (hidden without a second impulse). */
    private static View impulseCard(Context c, String title, int tint, int timeWhat, int hzWhat, TextView[] out,
            View[] hzOut) {
        LinearLayout card = XemsUi.vertical(c);
        card.setGravity(Gravity.CENTER_HORIZONTAL);
        card.setBackgroundDrawable(XemsUi.glass(c, XemsUi.dp(c, 16)));
        card.setGravity(Gravity.CENTER);
        card.setPadding(XemsUi.dp(c, 8), XemsUi.dp(c, 7), XemsUi.dp(c, 8), XemsUi.dp(c, 8));
        TextView t = XemsUi.text(c, title, 13.5f, tint, true);
        t.setGravity(Gravity.CENTER);                       // centred over its values (the card's width)
        t.setLetterSpacing(0.04f);
        card.addView(t);

        LinearLayout tr = XemsUi.horizontal(c);
        tr.setGravity(Gravity.CENTER);
        TextView v = XemsUi.text(c, "—", 28, tint, true);
        v.setGravity(Gravity.CENTER);
        tr.addView(key(c, "−", timeWhat, -1));
        tr.addView(v, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        tr.addView(key(c, "+", timeWhat, +1));
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        tlp.topMargin = XemsUi.dp(c, 10);
        card.addView(tr, tlp);

        LinearLayout hr = XemsUi.horizontal(c);
        hr.setGravity(Gravity.CENTER);
        TextView hz = XemsUi.text(c, "—", 21, XemsUi.TEXT, true);
        hz.setGravity(Gravity.CENTER);
        hr.addView(key(c, "−", hzWhat, -1));
        hr.addView(hz, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        hr.addView(key(c, "+", hzWhat, +1));
        LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        hlp.topMargin = XemsUi.dp(c, 10);
        card.addView(hr, hlp);
        out[0] = t;
        out[1] = v;
        out[2] = hz;
        if (hzOut != null) {
            hzOut[0] = hr;
        }
        return card;
    }

    // ================================================================ refresh

    private static void startLoop() {
        if (!looping) {
            looping = true;
            H.post(REFRESH);
        }
    }

    static final class Refresh implements Runnable {
        @Override
        public void run() {
            if (!isShowing()) {
                looping = false;
                return;
            }
            refresh();
            H.postDelayed(this, REFRESH_MS);
        }
    }

    static final class Later implements Runnable {
        @Override
        public void run() {
            refresh();
        }
    }

    private static void later() {
        H.postDelayed(new Later(), 120);
        H.postDelayed(new Later(), 450);
    }

    static void refresh() {
        try {
            if (board == null) {
                return;
            }
            Context c = board.getContext();
            List<TrainItem> list = clients();
            TrainItem it = current();
            fillClients(c, list, it);
            ProgramDataBean b = bean(it);
            if (it == null || b == null) {
                return;
            }
            View row = rowAt(position(it), true);
            int mode = mode(it);
            if (modeName != null) {
                String mn = modeLabel(mode).toUpperCase();
                if (!mn.contentEquals(modeName.getText())) {
                    modeName.setText(mn);
                }
            }
            String clock = CLOCK.format(new java.util.Date());
            if (!clock.contentEquals(timeText.getText())) {
                timeText.setText(clock);
            }
            String batt = textOf(row, "batteryValueTextView", "");
            boolean linked = it.data != null && it.data.connected;
            battText.setText(linked && batt.length() > 0 ? "▮ " + batt : "");
            battText.setTextColor(XemsUi.GO_TEXT);
            paintLink(c, it);

            boolean two = second(it, b);
            boolean run = running(it);
            long[] clk = run ? com.isaigu.gymapp.train.model.SoftRamp.clock(it) : null;
            // which impulse the muscles show: the live phase while running, else the ring last touched
            int shown;
            if (clk != null) {
                shown = clk[0] == 1L ? 1 : two ? 2 : 0;
            } else {
                shown = pick == 2 && two ? 2 : 1;
            }
            shownTint = shown == 2 ? XemsUi.AMBER : shown == 1 ? XemsUi.ACCENT : XemsUi.MUTED;
            if (timeline != null) {
                timeline.set(run, clk, b.pulseContinue, b.pulsePause, two);
            }
            if (sessionBar != null) {
                int done = com.isaigu.gymapp.train.utils.ProgramLive.shownTime(it);
                // the procedure's own length: fixed (only ⚙ or another mode changes it), never done + left —
                // that sum wobbled by a second (14:59 / 15:00) as the two clocks round apart (owner, 1.1.525)
                int left = Math.max(0, it.workLength);
                int full = Math.max(b.workLength, left);
                sessionBar.set(run, done, left, full, modeLabel(mode));
                // − / + only where the time is the trainer's (a manual training); AI / Auto keep their plan's
                float ka = com.isaigu.gymapp.train.utils.ProgramLive.canAddTime(it) ? 1f : 0.3f;
                if (timeMinus != null && timeMinus.getAlpha() != ka) {
                    timeMinus.setAlpha(ka);
                    timePlus.setAlpha(ka);
                }
            }

            int[] main = PartStrength.levels(it, b, false);
            int[] sec = two ? PartStrength.levels(it, b, true) : null;
            int[] lv = shown == 2 && sec != null ? sec : main;
            boolean anyMark = false;
            int markLevel = 0;
            double[] prog = new double[AutoModel.CHANNELS];
            boolean[] dis = new boolean[AutoModel.CHANNELS];
            boolean bt = bodytech(it);
            for (int k = 0; k < AutoModel.CHANNELS; k++) {
                if (chips[k] != null) {
                    chips[k].show(!bt || zone(it, k) == k, bt ? com.isaigu.gymapp.bodytech.BtSettings.rowName(k) : null);
                }
                int level = lv != null && k < lv.length ? lv[k] : 0;
                boolean m = marked(it, k);
                if (m) {
                    anyMark = true;
                    markLevel = Math.max(markLevel, main != null && k < main.length ? main[k] : 0);
                }
                dis[k] = off(it, k);
                prog[k] = Math.min(1.25, level / 60.0);
                if (chips[k] != null) {
                    // marked: 1st tap the theme colour (as the main impulse running, owner 1.1.520) = the main impulse under control, 2nd tap yellow = the second one;
                    // unmarked: the impulse on the screen (cyan / yellow)
                    boolean yel = m && PartPick.isYellow(k);
                    int cl = level;
                    int ct = shownTint;
                    if (yel) {
                        cl = sec != null && k < sec.length ? sec[k] : 0;
                        ct = XemsUi.AMBER;
                    } else if (m) {
                        cl = main != null && k < main.length ? main[k] : 0;
                        ct = XemsUi.ACCENT;
                    }
                    chips[k].set(cl, ct, m, yel, dis[k]);
                }
            }
            if (body != null) {
                if (sexOf != it) {
                    sexOf = it;
                    try {
                        AiProfile p = AiProfile.of(it);
                        sex = p != null && p.sex != null ? p.sex : AiModel.Sex.MALE;
                    } catch (Throwable t) {
                        sex = AiModel.Sex.MALE;
                    }
                }
                if (bt) {
                    // bodytech: a muscle without a channel is faint; the thighs' one channel lights both thighs
                    for (int k = 0; k < AutoModel.CHANNELS; k++) {
                        int z = zone(it, k);
                        if (z != k) {
                            prog[k] = z >= 0 ? prog[z] : 0;
                            dis[k] = z < 0 || dis[z];
                        }
                    }
                }
                body.set(sex, prog, null, dis, null);
                if (leaders != null) {
                    leaders.invalidate();
                }
            }

            ring1Label.setText(anyMark ? AiText.t("Избрани мускули", "Selected muscles")
                    : AiText.t("Интензитет 1", "Intensity 1"));
            ring1.set(anyMark ? markLevel : b.strenth, true, run && shown == 1);
            ring2.set(anyMark && two ? ring2Level(it, b) : b.pauseStrenthPercent, two, run && shown == 2);
            ring2Steps.setAlpha(two ? 1f : 0.35f);
            lockKey.setAlpha(two ? 1f : 0.35f);
            syncKey.setAlpha(two ? 1f : 0.35f);
            imp1Val.setText(b.pulseContinue + " s");
            hz1Val.setText(b.hz + " Hz");
            imp2Title.setText(two ? AiText.t("Импулс 2", "Impulse 2") : AiText.t("Пауза", "Pause"));
            imp2Title.setTextColor(two ? XemsUi.AMBER : XemsUi.MUTED);
            imp2Val.setText(b.pulsePause + " s");
            imp2Val.setTextColor(two ? XemsUi.AMBER : XemsUi.MUTED);
            hz2Val.setText(b.pauseHz + " Hz");
            hz2Row.setVisibility(two ? View.VISIBLE : View.INVISIBLE);

            float r = XemsUi.dp(c, 16);
            boolean musc = mode == 1;
            Object wt = waveKey.getTag();
            String wkey = (two ? "on" : "off") + (musc ? "m" : "");
            if (!wkey.equals(wt)) {
                waveKey.setTag(wkey);
                // the same glass family as ▶ / ❚❚ (owner, 1.1.698): on = an amber edge and a faint amber fill
                waveKey.setTextColor(two ? XemsUi.mix(XemsUi.KEY_AMBER, XemsUi.TEXT, 0.2f) : XemsUi.KEY_AMBER);
                GradientDrawable wg = new GradientDrawable();
                wg.setCornerRadius(r);
                wg.setColor(two ? XemsUi.alpha(XemsUi.KEY_AMBER, 0x1E) : 0);
                wg.setStroke(XemsUi.dp(c, 1.5f), two ? XemsUi.alpha(XemsUi.KEY_AMBER, 0xB0) : XemsUi.alpha(XemsUi.TEXT, 0x26));
                waveKey.setBackgroundDrawable(XemsUi.ripple(two ? wg : XemsUi.glass(c, r), XemsUi.TEXT, r));
                waveKey.setAlpha(musc ? 0.35f : 1f);
            }
            List<TrainItem> tg = targets();
            boolean many = tg.size() > 1;
            int st = (anyRunning(tg) ? 1 : 0) + (many ? 2 : 0);
            if (st != shownStart) {
                shownStart = st;
                boolean on = (st & 1) == 1;
                int col = on ? XemsUi.KEY_AMBER : XemsUi.KEY_GO;   // ❚❚ its own colour: accent = impulse 1, amber = 2 (1.1.523)
                // the board's main key (owner, 1.1.716 — the glass keys of 1.1.698 looked washed out on the tablet, the
                // main key did not stand out): solid in the colour of its meaning, a dark icon and word; ■ stays the
                // deep wine beside it, ∿ the glass key
                GradientDrawable g = new GradientDrawable();
                g.setColor(col);
                g.setCornerRadius(r);
                int fg = XemsUi.KEY_INK;
                startKey.setBackgroundDrawable(XemsUi.ripple(g, fg, r));
                startIcon.setImageDrawable(new XemsIcon(on ? XemsIcon.PAUSE : XemsIcon.PLAY, fg));
                startLabel.setTextColor(fg);
                String word = on ? AiText.t("Пауза", "Pause") : AiText.t("Старт", "Start");
                if (many) {
                    // for everyone: a small second line says so
                    String sub = AiText.t("за всички", "for all");
                    android.text.SpannableString sp = new android.text.SpannableString(word + "\n" + sub);
                    sp.setSpan(new android.text.style.RelativeSizeSpan(0.62f), word.length() + 1, sp.length(), 0);
                    sp.setSpan(new android.text.style.ForegroundColorSpan(XemsUi.alpha(fg, 0xDD)), word.length() + 1,
                            sp.length(), 0);
                    startLabel.setText(sp);
                } else {
                    startLabel.setText(word);
                }
            }
        } catch (Throwable t) {
            XemsGuard.report("FocusBoard.refresh", t);
        }
    }

    /** The link key's look: connected / reconnecting m:ss / back (press ▶) / none. */
    private static void paintLink(Context c, TrainItem it) {
        if (linkKey == null) {
            return;
        }
        int st = com.isaigu.gymapp.wearable.SuitReconnect.state(it);
        int col;
        String txt;
        if (st == 0) {
            col = XemsUi.GO_TEXT;
            txt = "";
        } else if (st == 1) {
            int w = com.isaigu.gymapp.wearable.SuitReconnect.waitingSeconds(it);
            col = XemsUi.AMBER;
            txt = AiText.t("Свързвам… ", "Reconnecting… ") + (w / 60) + ":" + (w % 60 < 10 ? "0" : "") + (w % 60);
        } else if (st == 2) {
            col = XemsUi.GO_TEXT;
            txt = AiText.t("✓ Пак е свързан · ▶", "✓ Back · ▶");
        } else {
            col = XemsUi.DANGER;
            txt = AiText.t("Няма връзка", "No link");
        }
        String key = st + "|" + txt;
        if (key.equals(linkKey.getTag())) {
            return;
        }
        linkKey.setTag(key);
        linkIcon.setColor(col);
        linkText.setText(txt);
        linkText.setTextColor(col);
        linkText.setVisibility(txt.length() > 0 ? View.VISIBLE : View.GONE);
        float r = XemsUi.dp(c, 12);
        linkKey.setBackgroundDrawable(XemsUi.ripple(XemsUi.rounded(st == 0 ? XemsUi.SURFACE : (col & 0x00FFFFFF) | 0x22000000,
                r, (col & 0x00FFFFFF) | 0x66000000, XemsUi.dp(c, 1)), XemsUi.TEXT, r));
        linkKey.setContentDescription(st == 0 ? AiText.t("Костюмът е свързан", "Suit connected")
                : txt);
    }

    /** The link key: while the suit is away — a connect attempt now (and the wait starts again). */
    static final class LinkClick implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            TrainItem it = current();
            int st = com.isaigu.gymapp.wearable.SuitReconnect.state(it);
            if (st == 1) {
                com.isaigu.gymapp.wearable.SuitReconnect.retryNow(it);
                hint(AiText.t("Опитвам да свържа костюма сега — остани на този екран.",
                        "Trying the suit now — stay on this screen."));
            } else if (st == 0) {
                hint(AiText.t("Костюмът е свързан.", "The suit is connected."));
            } else if (st == 2) {
                hint(AiText.t("Костюмът е свързан отново — натисни ▶ и продължава от там, където спря.",
                        "The suit is back — tap ▶ to go on from where it stopped."));
            } else {
                hint(AiText.t("Няма връзка с костюма. Включи го — таблетът ще го свърже сам.",
                        "No suit link. Turn the suit on — the tablet links it by itself."));
            }
        }
    }

    private static boolean running(TrainItem it) {
        return it != null && it.data != null && it.data.start;
    }

    private static void fillClients(Context c, List<TrainItem> list, TrainItem cur) {
        if (clientRow == null) {
            return;
        }
        StringBuilder key = new StringBuilder();
        for (int i = 0; i < list.size(); i++) {
            TrainItem it = list.get(i);
            key.append(System.identityHashCode(it)).append(':').append(name(it)).append(':')
                    .append(it == cur).append(':').append(running(it)).append(':')
                    .append(it.data != null && it.data.connected).append(':').append(picked(it))
                    .append(':').append(com.isaigu.gymapp.wearable.DayScreen.color(c, it)).append(';');
        }
        boolean all = list.size() > 1 && allTargeted();
        key.append(all);
        String k = key.toString();
        if (k.equals(clientsKey)) {
            return;
        }
        clientsKey = k;
        clientRow.removeAllViews();
        if (list.size() > 1) {
            // "Всички": the keys act on everyone (nobody picked) — lit while so
            TextView a = XemsUi.text(c, AiText.t("Всички", "All"), 14, all ? XemsUi.dark ? XemsUi.TEXT
                    : XemsUi.ON_ACCENT : XemsUi.MUTED, true);
            a.setGravity(Gravity.CENTER);
            a.setPadding(XemsUi.dp(c, 14), 0, XemsUi.dp(c, 14), 0);
            float ar = XemsUi.dp(c, 21);
            a.setBackgroundDrawable(XemsUi.ripple(all ? XemsUi.glow(c, XemsUi.ACCENT, ar)
                    : XemsUi.rounded(XemsUi.SURFACE, ar, XemsUi.STROKE, XemsUi.dp(c, 1)), XemsUi.TEXT, ar));
            a.setContentDescription(AiText.t("Бутоните за всички клиенти", "The keys for every client"));
            a.setOnClickListener(new AllClick());
            XemsUi.pressable(a);
            LinearLayout.LayoutParams al = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                    XemsUi.dp(c, 42));
            al.rightMargin = XemsUi.dp(c, 6);
            clientRow.addView(a, al);
        }
        for (int i = 0; i < list.size(); i++) {
            TrainItem it = list.get(i);
            clientRow.addView(clientChip(c, it, it == cur, list.size() > 1 && !all && picked(it)));
        }
        TextView add = XemsUi.iconButton(c, "+", XemsUi.SURFACE, XemsUi.ACCENT, 40);
        add.setContentDescription(AiText.t("Добави клиент", "Add client"));
        add.setOnClickListener(new AddClick());
        LinearLayout.LayoutParams alp = new LinearLayout.LayoutParams(XemsUi.dp(c, 40), XemsUi.dp(c, 40));
        alp.leftMargin = XemsUi.dp(c, 4);
        clientRow.addView(add, alp);
    }

    /**
     * sel = on the board (its body and controls); lit = the keys act on it. One client: lit when on the board. More:
     * lit when picked; on the board but not picked ("Всички") = an accent rim only.
     */
    private static View clientChip(Context c, TrainItem it, boolean sel, boolean picked) {
        LinearLayout chip = XemsUi.horizontal(c);
        chip.setPadding(XemsUi.dp(c, 5), XemsUi.dp(c, 4), XemsUi.dp(c, 14), XemsUi.dp(c, 4));
        float r = XemsUi.dp(c, 22);
        boolean lit = picked || sel && clients().size() <= 1;
        chip.setBackgroundDrawable(XemsUi.ripple(lit ? XemsUi.glow(c, XemsUi.ACCENT, r)
                : XemsUi.rounded(XemsUi.SURFACE, r, sel ? XemsUi.ACCENT : XemsUi.STROKE,
                XemsUi.dp(c, sel ? 1.5f : 1)), XemsUi.TEXT, r));
        String n = name(it);
        View photo = photo(c, it, n);
        chip.addView(photo, new LinearLayout.LayoutParams(XemsUi.dp(c, 34), XemsUi.dp(c, 34)));
        TextView t = XemsUi.text(c, n, 15, lit && !XemsUi.dark ? XemsUi.ON_ACCENT : sel || lit ? XemsUi.TEXT
                : XemsUi.MUTED, sel || lit);
        t.setPadding(XemsUi.dp(c, 8), 0, XemsUi.dp(c, 6), 0);
        t.setSingleLine(true);
        chip.addView(t);
        View dot = new View(c);
        GradientDrawable d = new GradientDrawable();
        d.setShape(GradientDrawable.OVAL);
        boolean conn = it.data != null && it.data.connected;
        d.setColor(!conn ? XemsUi.DANGER : running(it) ? XemsUi.GO_TEXT : XemsUi.HINT);
        dot.setBackgroundDrawable(d);
        chip.addView(dot, new LinearLayout.LayoutParams(XemsUi.dp(c, 8), XemsUi.dp(c, 8)));
        if (sel) {
            // ▾ another client on this suit (owner, 1.1.636): the menu — Demo, today's bookings, everyone, search
            TextView more = XemsUi.text(c, "▾", 17, lit && !XemsUi.dark ? XemsUi.ON_ACCENT : XemsUi.TEXT, true);
            more.setGravity(Gravity.CENTER);
            more.setContentDescription(AiText.t("Друг клиент", "Another client"));
            more.setOnClickListener(new ClientMenuClick(chip));
            XemsUi.pressable(more);
            LinearLayout.LayoutParams ml = new LinearLayout.LayoutParams(XemsUi.dp(c, 30), XemsUi.dp(c, 34));
            ml.leftMargin = XemsUi.dp(c, 4);
            chip.addView(more, ml);
            // the last 48 hours of the client: how rested, and the impulse eased for the day (DayScreen)
            TextView day = XemsUi.text(c, "", 14, XemsUi.TEXT, true);
            int dc = com.isaigu.gymapp.wearable.DayScreen.color(c, it);
            com.isaigu.gymapp.widget.XemsIcon di = new com.isaigu.gymapp.widget.XemsIcon(
                    com.isaigu.gymapp.widget.XemsIcon.DAY, dc != 0 ? dc : lit && !XemsUi.dark ? XemsUi.ON_ACCENT : XemsUi.MUTED);
            android.graphics.drawable.InsetDrawable dd = new android.graphics.drawable.InsetDrawable(di,
                    XemsUi.dp(c, 7), XemsUi.dp(c, 6), XemsUi.dp(c, 7), XemsUi.dp(c, 6));
            GradientDrawable disc = XemsUi.rounded(dc != 0 ? XemsUi.CARD : 0, XemsUi.dp(c, 17), 0, 0);
            day.setBackgroundDrawable(new android.graphics.drawable.LayerDrawable(new Drawable[] {disc, dd}));
            day.setAlpha(dc != 0 ? 1f : 0.6f);
            day.setContentDescription(AiText.t("Последните 48 часа", "The last 48 hours"));
            day.setOnClickListener(new DayClick(it));
            XemsUi.pressable(day);
            LinearLayout.LayoutParams dl = new LinearLayout.LayoutParams(XemsUi.dp(c, 36), XemsUi.dp(c, 34));
            dl.leftMargin = XemsUi.dp(c, 4);
            chip.addView(day, dl);
            // the client on the board can leave the training from here (the rows' swipe menu "delete")
            TextView x = XemsUi.text(c, "✕", 14, XemsUi.MUTED, true);
            x.setGravity(Gravity.CENTER);
            x.setContentDescription(AiText.t("Махни клиента", "Remove the client"));
            x.setOnClickListener(new RemoveClick(it));
            XemsUi.pressable(x);
            LinearLayout.LayoutParams xl = new LinearLayout.LayoutParams(XemsUi.dp(c, 30), XemsUi.dp(c, 34));
            xl.leftMargin = XemsUi.dp(c, 6);
            chip.addView(x, xl);
            chip.setPadding(XemsUi.dp(c, 5), XemsUi.dp(c, 4), XemsUi.dp(c, 4), XemsUi.dp(c, 4));
        }
        chip.setClickable(true);
        // one client: the chip itself opens the menu (focusing it does nothing more)
        chip.setOnClickListener(sel && clients().size() <= 1 ? (View.OnClickListener) new ClientMenuClick(chip)
                : new FocusClick(it));
        XemsUi.pressable(chip);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                XemsUi.dp(c, 42));
        lp.rightMargin = XemsUi.dp(c, 6);
        chip.setLayoutParams(lp);
        return chip;
    }

    static final class DayClick implements View.OnClickListener {
        private final TrainItem it;

        DayClick(TrainItem it) {
            this.it = it;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            com.isaigu.gymapp.wearable.DayScreen.open(v.getContext(), it);
        }
    }

    /** The photo the row shows (when the row is laid out), else the initial in a disc. */
    private static View photo(Context c, TrainItem it, String n) {
        try {
            View row = rowAt(position(it), false);
            View icon = row != null ? find(row, "userIcon") : null;
            Drawable src = icon instanceof ImageView ? ((ImageView) icon).getDrawable() : null;
            Drawable.ConstantState cs = src != null ? src.getConstantState() : null;
            if (cs != null) {
                ImageView iv = new ImageView(c);
                iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
                iv.setImageDrawable(cs.newDrawable(c.getResources()));
                iv.setClipToOutline(true);
                GradientDrawable mask = new GradientDrawable();
                mask.setShape(GradientDrawable.OVAL);
                mask.setColor(XemsUi.CARD);
                iv.setBackgroundDrawable(mask);
                return iv;
            }
        } catch (Throwable ignored) {
        }
        TextView t = XemsUi.text(c, n.length() > 0 ? n.substring(0, 1).toUpperCase() : "?", 15, XemsUi.TEXT, true);
        t.setGravity(Gravity.CENTER);
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        g.setColor(XemsUi.alpha(XemsUi.ACCENT, 0x40));
        g.setStroke(XemsUi.dp(c, 1), XemsUi.ACCENT);
        t.setBackgroundDrawable(g);
        return t;
    }

    private static String name(TrainItem it) {
        try {
            String n = it.data != null && it.data.trainUser != null ? it.data.trainUser.name : null;
            if (n == null || n.trim().length() == 0) {
                n = it.data != null ? it.data.deviceName : null;
            }
            return n != null ? n.trim() : "";
        } catch (Throwable t) {
            return "";
        }
    }

    private static String textOf(View row, String id, String def) {
        View v = row != null ? find(row, id) : null;
        if (v instanceof TextView) {
            CharSequence s = ((TextView) v).getText();
            return s != null ? s.toString() : def;
        }
        return def;
    }

    // ================================================================ listeners

    static final class PressRow implements View.OnClickListener {
        private final String id;

        PressRow(String id) {
            this.id = id;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            press(id);
        }
    }

    static final class Step implements XemsUi.OnStep {
        private final int what;

        Step(int what) {
            this.what = what;
        }

        @Override
        public void onStep(int direction) {
            step(what, direction);
        }
    }

    /** ▾ on the client's chip: the client menu under it (FocusClients). */
    static final class ClientMenuClick implements View.OnClickListener {
        private final View anchor;

        ClientMenuClick(View anchor) {
            this.anchor = anchor;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            FocusClients.open(anchor, current());
        }
    }

    /** The client menu took another client on the board's suit: everything of the board is read anew. */
    static void clientSwapped() {
        clientsKey = "";
        sexOf = null;
        RATIO.clear();
        later();
        refresh();
    }

    static void say(String s) {
        hint(s);
    }

    static final class FocusClick implements View.OnClickListener {
        private final TrainItem item;

        FocusClick(TrainItem item) {
            this.item = item;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            focus = item;
            sexOf = null;
            if (clients().size() > 1) {
                pickOnly(item);                             // its chip picks it: ▶ / ❚❚ / ■ act on it alone
                clientsKey = "";
            }
            rowAt(position(item), true);
            later();
            refresh();
        }
    }

    /** "+": the list's own empty slot ("Добави") — brought into view, then pressed. */
    static final class AddClick implements View.OnClickListener, Runnable {
        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            try {
                TrainItemManager m = com.isaigu.gymapp.wearable.WearableSyncHelper.getItemManager();
                List<TrainItem> all = m != null ? m.getItemList() : null;
                if (all == null) {
                    return;
                }
                for (int i = all.size() - 1; i >= 0; i--) {
                    TrainItem it = all.get(i);
                    if (it == null || it.isEmpty()) {
                        rowAt(i, true);
                        addPos = i;
                        tries = 0;
                        H.removeCallbacks(this);
                        H.postDelayed(this, 160);
                        return;
                    }
                }
                hint(AiText.t("Няма свободно място за клиент.", "No free slot for a client."));
            } catch (Throwable t) {
                XemsGuard.report("FocusBoard.add", t);
            }
        }

        private int addPos = -1;
        private int tries;

        @Override
        public void run() {
            View row = rowAt(addPos, tries % 2 == 0);
            View b = row != null ? find(row, "typeButton") : null;
            if (b != null) {
                b.performClick();
            } else if (row != null) {
                row.performClick();
            } else if (++tries < 8) {
                H.postDelayed(this, 160);   // the list is still laying the slot out (after a turn / an add)
            } else {
                hint(AiText.t("Мястото за клиент още се зарежда — опитай пак.", "The client slot is loading — try again."));
            }
        }
    }

    /** ✕ on the board's client: asks, then takes the client out of the training (the rows' swipe "delete"). */
    static final class RemoveClick implements View.OnClickListener {
        private final TrainItem item;

        RemoveClick(TrainItem item) {
            this.item = item;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            android.app.Activity a = activity(v.getContext());
            if (a == null) {
                return;
            }
            String n = name(item);
            XemsUi.Shell q = XemsUi.shell(a, AiText.t("Да махна ли ", "Remove ") + (n.length() > 0 ? n : AiText.t("клиента",
                    "the client")) + AiText.t(" от тренировката?", " from the training?"),
                    running(item) ? AiText.t("Тренировката му спира и костюмът се изключва.",
                            "Their training stops and the suit disconnects.")
                            : AiText.t("Костюмът се изключва; клиентът остава в списъка с клиенти.",
                            "The suit disconnects; the client stays in the client list."), 560);
            TextView no = XemsUi.button(a, AiText.t("Остави", "Keep"), XemsUi.SECONDARY);
            no.setOnClickListener(new RemoveAnswer(q, null));
            q.footer.addView(no, new LinearLayout.LayoutParams(0, XemsUi.dp(a, 56), 1f));
            TextView yes = XemsUi.button(a, AiText.t("Махни", "Remove"), XemsUi.DANGER_BTN);
            yes.setOnClickListener(new RemoveAnswer(q, item));
            LinearLayout.LayoutParams yl = new LinearLayout.LayoutParams(0, XemsUi.dp(a, 56), 1f);
            yl.leftMargin = XemsUi.dp(a, 12);
            q.footer.addView(yes, yl);
            q.dialog.show();
        }
    }

    static final class RemoveAnswer implements View.OnClickListener {
        private final XemsUi.Shell q;
        private final TrainItem item;

        RemoveAnswer(XemsUi.Shell q, TrainItem item) {
            this.q = q;
            this.item = item;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            try {
                q.dialog.dismiss();
            } catch (Throwable ignored) {
            }
            if (item != null) {
                remove(item);
            }
        }
    }

    /** As the rows' swipe menu "delete" (NewTrainFragment$4): out of the manager, the rows redraw, out of DataMgr. */
    static void remove(TrainItem it) {
        try {
            TrainItemManager m = com.isaigu.gymapp.wearable.WearableSyncHelper.getItemManager();
            if (m == null || it == null || it.isEmpty() || m.getItemList() == null || !m.getItemList().contains(it)) {
                return;
            }
            String mac = it.data != null ? it.data.macAddress : null;
            m.removeTrainItem(it);
            rowsChanged();
            if (mac != null) {
                com.isaigu.gymapp.mgr.DataMgr.getInstance().removeTrainingUser(mac);
            }
            if (focus == it) {
                focus = null;
                sexOf = null;
            }
            clientsKey = "";
            tick();
            refresh();
        } catch (Throwable t) {
            XemsGuard.report("FocusBoard.remove", t);
        }
    }

    /** The client's row runs a bodytech suit. */
    private static boolean bodytech(TrainItem it) {
        return it != null && it.data != null
                && com.isaigu.gymapp.bodytech.BtBridge.isBodytechMac(it.data.macAddress);
    }

    /**
     * The muscle k of the board on the client's suit (owner, 1.1.456): k itself on an XEMS suit; on a bodytech one
     * the channel it answers to — a thigh (front or back) = the thighs' one channel "Бедра", a muscle the suit has no
     * channel for = −1 (its chip is hidden, its zone of the figure faint and not tappable).
     */
    static int zone(TrainItem it, int k) {
        if (!bodytech(it)) {
            return k;
        }
        int t = com.isaigu.gymapp.bodytech.BtSettings.thighSlider();
        if (t >= 0 && (k == AutoModel.FRONT_THIGH || k == AutoModel.BACK_THIGH)) {
            return t;
        }
        return com.isaigu.gymapp.bodytech.BtSettings.hasChannel(k) ? k : -1;
    }

    static void chipClick(int k) {
        View h = root != null ? find(root, "buwei" + (k + 1)) : null;
        if (h != null) {
            // 1 and 2 locked (owner, 1.1.636): one tap marks the muscle for both impulses, a 2nd tap unmarks it —
            // no separate pick of the second impulse
            PartPick.single = locked;
            try {
                h.performClick();
            } finally {
                PartPick.single = false;
            }
        }
        later();
    }

    static final class ChipClick implements View.OnClickListener {
        private final int k;

        ChipClick(int k) {
            this.k = k;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            chipClick(k);
        }
    }

    /**
     * A muscle chip under the finger: a tap marks it (the header's icon, PartPick); a sideways slide marks an unmarked
     * one first (as its 1st tap) and is then that muscle's ± — relative to where the finger went down (no jump), right
     * = more, chip width = 20, sent on release (PartStrength.channelBy: both impulses keep their ratio, yellow = the
     * second alone).
     */
    static final class ChipTouch implements View.OnTouchListener {
        private final Chip chip;
        private float x0;
        private float y0;
        private int start;
        private boolean sliding;
        private boolean refused;

        ChipTouch(Chip chip) {
            this.chip = chip;
        }

        @Override
        public boolean onTouch(View v, android.view.MotionEvent e) {
            float slop = XemsUi.dp(v.getContext(), 10);
            switch (e.getActionMasked()) {
                case android.view.MotionEvent.ACTION_DOWN:
                    x0 = e.getRawX();
                    y0 = e.getRawY();
                    start = chip.level;
                    sliding = false;
                    refused = false;
                    v.animate().scaleX(0.97f).scaleY(0.97f).setDuration(70).start();
                    return true;
                case android.view.MotionEvent.ACTION_MOVE: {
                    float dx = e.getRawX() - x0;
                    float dy = e.getRawY() - y0;
                    if (!sliding && !refused && Math.abs(dx) > slop && Math.abs(dx) > Math.abs(dy)) {
                        if (chip.off || MusicSyncBridge.shouldBlockManualControls()) {
                            refused = true;
                            hint(chip.off ? AiText.t("Мускулът е изключен.", "The muscle is off.")
                                    : AiText.t("Музиката държи силата сега.", "Music holds the strength now."));
                        } else {
                            sliding = true;
                            x0 = e.getRawX();
                            if (!chip.sel) {
                                // a slide on an unmarked muscle marks it first, as its 1st tap (owner, 1.1.442):
                                // theme colour, both impulses; the slide goes from its main impulse's level
                                chipClick(chip.k);
                                TrainItem it = current();
                                int[] lv = PartStrength.levels(it, bean(it), false);
                                start = lv != null && chip.k < lv.length ? lv[chip.k] : start;
                                chip.sel = true;
                                chip.tint = XemsUi.ACCENT;
                            }
                            if (v.getParent() != null) {
                                v.getParent().requestDisallowInterceptTouchEvent(true);
                            }
                            XemsUi.haptic(v);
                        }
                    }
                    if (sliding) {
                        // edge to edge of the chip = 20 of strength, ≤ +20 per slide (owner, 1.1.441)
                        float span = Math.max(1f, v.getWidth());
                        int d = Math.min(SLIDE, Math.round((e.getRawX() - x0) / span * SLIDE));
                        int val = Math.max(0, Math.min(chip.cap, start + d));
                        if (val != chip.dragValue) {
                            if (val % 10 == 0) {
                                XemsUi.haptic(v);
                            }
                            chip.dragValue = val;
                            chip.repaint();
                            if (leaders != null) {
                                leaders.invalidate();
                            }
                        }
                    }
                    return true;
                }
                case android.view.MotionEvent.ACTION_UP: {
                    v.animate().scaleX(1f).scaleY(1f).setDuration(120).start();
                    if (sliding) {
                        int val = chip.dragValue;
                        sliding = false;
                        if (val >= 0 && val != start) {
                            channel(chip.k, val - start);
                        }
                        chip.dragValue = -1;
                        refresh();
                    } else if (!refused && Math.abs(e.getRawX() - x0) <= slop && Math.abs(e.getRawY() - y0) <= slop) {
                        XemsUi.haptic(v);
                        chipClick(chip.k);
                    }
                    return true;
                }
                case android.view.MotionEvent.ACTION_CANCEL:
                    v.animate().scaleX(1f).scaleY(1f).setDuration(120).start();
                    chip.dragValue = -1;
                    sliding = false;
                    refresh();
                    return true;
                default:
                    return true;
            }
        }
    }

    /**
     * Channel {@code k} by {@code delta} of real strength — the same as that many + / − on the muscle picked alone
     * ({@code PartStrength.channelBy}, owner 1.1.441): both impulses together unless it is marked for the second
     * alone; above Интензитет 1 the strength goes up and the other muscles keep theirs.
     */
    static void channel(int k, int delta) {
        TrainItem it = current();
        if (bean(it) == null) {
            return;
        }
        try {
            PartStrength.channelBy(it, k, delta);
            it.addAllPartValue(0, true);            // nothing added: just send and refresh the row
        } catch (Throwable t) {
            XemsGuard.report("FocusBoard.channel", t);
        }
        refresh();
    }

    /** A tap on a muscle of the figures marks it, like its chip (a slide there does nothing). */
    static final class BodyTap implements View.OnTouchListener {
        private float x0;
        private float y0;

        @Override
        public boolean onTouch(View v, android.view.MotionEvent e) {
            // a hold on a head switches the figures' material (owner, 1.1.651 — bodytech/FigureLook)
            if (body != null && body.headTouch(e)) {
                return true;
            }
            int a = e.getActionMasked();
            if (a == android.view.MotionEvent.ACTION_DOWN) {
                x0 = e.getX();
                y0 = e.getY();
                return true;
            }
            if (a == android.view.MotionEvent.ACTION_UP) {
                float slop = XemsUi.dp(v.getContext(), 12);
                if (Math.abs(e.getX() - x0) > slop || Math.abs(e.getY() - y0) > slop || body == null) {
                    return true;
                }
                int z = body.zoneAt(e.getX(), e.getY(), XemsUi.dp(v.getContext(), 16));
                if (z >= 0 && z < AutoModel.CHANNELS) {
                    z = zone(current(), z);
                }
                if (z >= 0 && z < AutoModel.CHANNELS) {
                    XemsUi.haptic(v);
                    Chip ch = chips[z];
                    if (ch != null) {
                        ch.view.animate().scaleX(1.06f).scaleY(1.06f).setDuration(90).withEndAction(new Unpop(ch.view))
                                .start();
                    }
                    chipClick(z);
                }
                return true;
            }
            return true;
        }
    }

    static final class Unpop implements Runnable {
        private final View v;

        Unpop(View v) {
            this.v = v;
        }

        @Override
        public void run() {
            v.animate().scaleX(1f).scaleY(1f).setDuration(140).start();
        }
    }

    // ================================================================ views

    /**
     * A muscle on the side of the figures: icon, name, the channel's real strength in the impulse shown (number and
     * bar in that impulse's colour: cyan = 1, yellow = 2); marked = 1st tap the theme colour (the main impulse, its level), 2nd tap yellow (the second impulse, its level).
     */
    static final class Chip {
        final LinearLayout view;
        final TextView value;
        final TextView name;
        final View bar;
        final View barFill;
        private String shown = "";
        boolean sel;
        boolean yellow;
        boolean off;
        final int k;
        /** While the finger slides the chip: the value under it (−1 = not sliding). */
        int dragValue = -1;
        int level;
        int tint = XemsUi.ACCENT;
        /** The most the slide reaches: 100 (the impulse goes up with it; the second impulse's limit at send). */
        int cap = 100;

        Chip(Context c, int k, boolean compact) {
            view = XemsUi.horizontal(c);
            view.setPadding(XemsUi.dp(c, compact ? 7 : 8), XemsUi.dp(c, 4), XemsUi.dp(c, compact ? 7 : 10),
                    XemsUi.dp(c, 4));
            this.k = k;
            view.setClickable(true);
            view.setOnTouchListener(new ChipTouch(this));
            view.setOnClickListener(new ChipClick(k));      // accessibility "click"; touches go through ChipTouch

            FrameLayout disc = new FrameLayout(c);
            GradientDrawable dg = new GradientDrawable();
            dg.setShape(GradientDrawable.OVAL);
            dg.setColor(XemsUi.SURFACE);
            dg.setStroke(XemsUi.dp(c, 1), XemsUi.mix(XemsUi.STROKE, XemsUi.ACCENT, 0.35f));
            disc.setBackgroundDrawable(dg);
            int ic = compact ? 0 : c.getResources().getIdentifier(ICONS[k], "mipmap", c.getPackageName());
            if (ic != 0) {
                ImageView iv = new ImageView(c);
                iv.setImageResource(ic);
                iv.setScaleType(ImageView.ScaleType.FIT_CENTER);
                int p = XemsUi.dp(c, 6);
                iv.setPadding(p, p, p, p);
                disc.addView(iv, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.MATCH_PARENT));
            }
            if (!compact) {                    // upright: two rows of five, name and value only
                view.addView(disc, new LinearLayout.LayoutParams(XemsUi.dp(c, 44), XemsUi.dp(c, 44)));
            }

            LinearLayout col = XemsUi.vertical(c);
            col.setPadding(XemsUi.dp(c, compact ? 0 : 10), 0, 0, 0);
            name = XemsUi.text(c, AutoUi.zoneNames()[k], compact ? 13 : 13.5f, XemsUi.MUTED, true);
            name.setSingleLine(true);
            col.addView(name);
            value = XemsUi.text(c, "", compact ? 16 : 22, XemsUi.ACCENT, true);   // the number first (1.1.522)
            value.setPadding(0, 0, 0, XemsUi.dp(c, 5));
            col.addView(value);
            FrameLayout track = new FrameLayout(c);
            track.setBackgroundDrawable(XemsUi.rounded(XemsUi.alpha(XemsUi.STROKE, 0xAA), XemsUi.dp(c, 2), 0, 0));
            barFill = new View(c);
            bar = track;
            track.addView(barFill, new FrameLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT));
            col.addView(track, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, XemsUi.dp(c, 5)));
            view.addView(col, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            view.setGravity(Gravity.CENTER_VERTICAL);
        }

        /** Shown or gone (a bodytech suit has no channel here), and its name (null = the muscle's own). */
        void show(boolean on, String label) {
            int vis = on ? View.VISIBLE : View.GONE;
            if (view.getVisibility() != vis) {
                view.setVisibility(vis);
            }
            String want = label != null ? label : AutoUi.zoneNames()[k];
            if (!want.equals(String.valueOf(name.getText()))) {
                name.setText(want);
            }
        }

        void set(int level, int tint, boolean sel, boolean yellow, boolean off) {
            this.level = level;
            this.tint = tint;
            this.sel = sel;
            this.yellow = yellow;
            this.off = off;
            cap = 100;
            repaint();
        }

        void repaint() {
            boolean sliding = dragValue >= 0;
            int lv = sliding ? dragValue : level;
            String key = lv + ":" + tint + ":" + sel + ":" + yellow + ":" + off + ":" + sliding;
            if (key.equals(shown)) {
                return;
            }
            shown = key;
            Context c = view.getContext();
            float r = XemsUi.dp(c, 14);
            int mark = tint;
            view.setBackgroundDrawable(XemsUi.ripple(sel || sliding ? XemsUi.glow(c, mark, r)
                    : XemsUi.rounded(XemsUi.alpha(XemsUi.SURFACE, 0xCC), r, XemsUi.alpha(XemsUi.STROKE, 0xCC),
                    XemsUi.dp(c, 1)), XemsUi.TEXT, r));
            view.setAlpha(off ? 0.4f : 1f);
            value.setText(off ? AiText.t("изкл.", "off") : lv + " %");
            // light theme: a marked chip is solid in its colour — its text and bar go on-accent (white) to be read
            boolean solid = (sel || sliding) && !XemsUi.dark;
            value.setTextColor(solid ? XemsUi.ON_ACCENT : tint);
            name.setTextColor(solid ? XemsUi.ON_ACCENT : XemsUi.MUTED);
            barFill.setBackgroundDrawable(XemsUi.rounded(solid ? XemsUi.ON_ACCENT : tint, XemsUi.dp(c, 2), 0, 0));
            int w = bar.getWidth();
            ViewGroup.LayoutParams lp = barFill.getLayoutParams();
            lp.width = w > 0 ? Math.round(w * Math.max(0, Math.min(100, lv)) / 100f) : 0;
            barFill.setLayoutParams(lp);
            if (w <= 0) {
                shown = "";                     // not laid out yet: once more on the next refresh
            }
        }
    }

    /**
     * Leader lines (the mock-up): from each muscle chip's inner edge, a short level run, then straight to the
     * muscle on the figure — front muscles to the front figure (its outer half on the chips' side), back muscles to
     * the back one — ending in a dot. A marked muscle's line is lit in its colour (green / yellow); an off one is faint.
     * Draws only; touches go through to the chips.
     */
    static final class Leaders extends View {
        private final Paint line = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint halo = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint dot = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final android.graphics.Path path = new android.graphics.Path();
        private final int[] me = new int[2];
        private final int[] at = new int[2];
        private final float[] pt = new float[2];

        Leaders(Context c) {
            super(c);
            line.setStyle(Paint.Style.STROKE);
            line.setStrokeJoin(Paint.Join.ROUND);
            line.setStrokeCap(Paint.Cap.ROUND);
            halo.setStyle(Paint.Style.STROKE);
            halo.setStrokeJoin(Paint.Join.ROUND);
            halo.setStrokeCap(Paint.Cap.ROUND);
            dot.setStyle(Paint.Style.FILL);
            setClickable(false);
            setFocusable(false);
        }

        @Override
        protected void onDraw(Canvas c) {
            AutoViews.BodyHeat b = body;
            if (b == null || b.getWidth() <= 0) {
                return;
            }
            getLocationInWindow(me);
            b.getLocationInWindow(at);
            float bx = at[0] - me[0];
            float by = at[1] - me[1];
            float knee = XemsUi.dp(getContext(), 18);
            boolean pulsing = false;
            float w1 = XemsUi.dp(getContext(), 1.4f);
            for (int side = 0; side < 2; side++) {
                int[] ks = side == 0 ? LEFT : RIGHT;
                for (int k : ks) {
                    Chip ch = chips[k];
                    if (ch == null || ch.view.getVisibility() != View.VISIBLE || ch.view.getWidth() <= 0
                            || !b.anchor(side, k, side, pt)) {
                        continue;
                    }
                    ch.view.getLocationInWindow(at);
                    float y0 = at[1] - me[1] + ch.view.getHeight() / 2f;
                    float x0 = side == 0 ? at[0] - me[0] + ch.view.getWidth() : at[0] - me[0];
                    float x1 = side == 0 ? x0 + knee : x0 - knee;
                    boolean noLine = builtPortrait;          // upright the chips are under the figures: points only
                    float ex = bx + pt[0];
                    float ey = by + pt[1];
                    int col = ch.tint;
                    int a = ch.off ? 0x30 : ch.sel ? 0xF0 : 0x8C;
                    path.reset();
                    path.moveTo(x0, y0);
                    path.lineTo(x1, y0);
                    path.lineTo(ex, ey);
                    if (!noLine) {
                        halo.setStrokeWidth(w1 * (ch.sel ? 5f : 3.5f));
                        halo.setColor(XemsUi.alpha(col, ch.off ? 0x08 : ch.sel ? 0x40 : 0x1C));
                        c.drawPath(path, halo);
                        line.setStrokeWidth(ch.sel ? w1 * 1.6f : w1);
                        line.setColor(XemsUi.alpha(col, a));
                        c.drawPath(path, line);
                    }
                    float rr = XemsUi.dp(getContext(), ch.sel ? 5 : 3.5f);
                    dot.setColor(XemsUi.alpha(col, ch.off ? 0x40 : 0x50));
                    c.drawCircle(ex, ey, rr * 2.1f, dot);
                    dot.setColor(XemsUi.alpha(ch.off ? col : 0xFFFFFFFF, ch.off ? 0x60 : 0xFF));
                    c.drawCircle(ex, ey, rr, dot);
                    dot.setColor(XemsUi.alpha(col, a));
                    if (!noLine) {
                        c.drawCircle(x0, y0, w1 * 1.8f, dot);
                    }
                    if (ch.sel && !ch.off) {
                        // marked = picked for control: a ring breathes out of the point
                        double ph = (android.os.SystemClock.uptimeMillis() % 1400L) / 1400.0;
                        halo.setStrokeWidth(w1 * 1.4f);
                        halo.setColor(XemsUi.alpha(col, (int) (0xC0 * (1 - ph))));
                        c.drawCircle(ex, ey, rr * (2.2f + 2.4f * (float) ph), halo);
                        pulsing = true;
                    }
                }
            }
            if (pulsing) {
                postInvalidateOnAnimation();
            }
        }
    }

    /**
     * Intensity ring: 270° arc, glowing progress, the value in the middle. A finger sliding around it is the slider:
     * relative to where it went down (no jump), clockwise = more, at most +20 in one slide (the master slider's
     * safety); the value is shown live and sent on release — the same path as that many − / + steps.
     */
    static final class Ring extends View {
        private final Paint track = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint arc = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint glowP = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint num = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint unit = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint knob = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF box = new RectF();
        private final int color;
        private final int what;
        private int value;
        private float shown = -1f;
        private boolean enabled = true;
        private boolean live;
        /** Slide: the value it started from, the value under the finger now, the last arc position. */
        private int dragFrom = -1;
        private float dragValue;
        private float lastT;

        Ring(Context c, int color, int what) {
            super(c);
            this.color = color;
            this.what = what;
            float w = XemsUi.dp(c, 9);
            track.setStyle(Paint.Style.STROKE);
            track.setStrokeWidth(w);
            track.setStrokeCap(Paint.Cap.ROUND);
            track.setColor(XemsUi.alpha(XemsUi.STROKE, 0xDD));
            arc.setStyle(Paint.Style.STROKE);
            arc.setStrokeWidth(w);
            arc.setStrokeCap(Paint.Cap.ROUND);
            arc.setColor(color);
            glowP.setStyle(Paint.Style.STROKE);
            glowP.setStrokeWidth(w * 2.4f);
            glowP.setStrokeCap(Paint.Cap.ROUND);
            glowP.setColor(XemsUi.alpha(color, 0x30));
            knob.setStyle(Paint.Style.FILL);
            num.setColor(XemsUi.TEXT);
            num.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            num.setTextAlign(Paint.Align.CENTER);
            unit.setColor(XemsUi.MUTED);
            unit.setTextAlign(Paint.Align.CENTER);
            unit.setTextSize(XemsUi.sp(c, 13));
            setContentDescription(what == INT2 ? AiText.t("Интензитет 2 — плъзни по кръга", "Intensity 2 — slide around")
                    : AiText.t("Интензитет 1 — плъзни по кръга", "Intensity 1 — slide around"));
        }

        void set(int v, boolean on, boolean running) {
            if (v != value || on != enabled || running != live) {
                value = v;
                enabled = on;
                live = running;
                invalidate();
            }
        }

        /** Position on the arc, 0 (start, lower left) … 1 (end, lower right); outside the arc → the nearer end. */
        private float arcPos(float x, float y) {
            double deg = Math.toDegrees(Math.atan2(y - getHeight() / 2f, x - getWidth() / 2f));
            double rel = ((deg - 135) % 360 + 360) % 360;
            if (rel > 270) {
                return rel > 315 ? 0f : 1f;
            }
            return (float) (rel / 270.0);
        }

        @Override
        public boolean onTouchEvent(android.view.MotionEvent e) {
            switch (e.getActionMasked()) {
                case android.view.MotionEvent.ACTION_DOWN:
                    if (!enabled) {
                        hint(AiText.t("Включи втория импулс с ∿.", "Turn the second impulse on with ∿."));
                        return false;
                    }
                    if (what == INT1 && MusicSyncBridge.shouldBlockManualControls()) {
                        hint(AiText.t("Музиката държи силата сега — ползвай − / +.",
                                "Music holds the strength now — use − / +."));
                        return false;
                    }
                    dragFrom = value;
                    dragValue = value;
                    lastT = arcPos(e.getX(), e.getY());
                    if (getParent() != null) {
                        getParent().requestDisallowInterceptTouchEvent(true);
                    }
                    XemsUi.haptic(this);
                    invalidate();
                    return true;
                case android.view.MotionEvent.ACTION_MOVE: {
                    if (dragFrom < 0) {
                        return false;
                    }
                    float t = arcPos(e.getX(), e.getY());
                    float dt = t - lastT;
                    lastT = t;
                    if (Math.abs(dt) > 0.5f) {
                        return true;                            // across the gap at the bottom: no jump
                    }
                    int before = Math.round(dragValue);
                    dragValue = Math.max(0f, Math.min(Math.min(100f, dragFrom + 20f), dragValue + dt * 100f));
                    int after = Math.round(dragValue);
                    if (after != before) {
                        if (after % 5 == 0) {
                            XemsUi.haptic(this);
                        }
                        invalidate();
                    }
                    return true;
                }
                case android.view.MotionEvent.ACTION_UP:
                case android.view.MotionEvent.ACTION_CANCEL: {
                    if (dragFrom < 0) {
                        return false;
                    }
                    int target = Math.round(dragValue);
                    int from = dragFrom;
                    dragFrom = -1;
                    if (e.getActionMasked() == android.view.MotionEvent.ACTION_UP && target != from) {
                        value = target;                         // shown at once; the refresh confirms it
                        shown = target;
                        setTo(what, target);
                    }
                    invalidate();
                    return true;
                }
                default:
                    return true;
            }
        }

        @Override
        protected void onDraw(Canvas c) {
            float w = getWidth();
            float h = getHeight();
            float s = Math.min(w, h) - glowP.getStrokeWidth();
            if (s <= 0) {
                return;
            }
            float cx = w / 2f;
            float cy = h / 2f + s * 0.04f;
            box.set(cx - s / 2f, cy - s / 2f, cx + s / 2f, cy + s / 2f);
            c.drawArc(box, 135, 270, false, track);
            boolean dragging = dragFrom >= 0;
            if (shown < 0) {
                shown = value;
            }
            float target = dragging ? dragValue : Math.max(0, Math.min(100, value));
            if (dragging) {
                shown = target;
            } else {
                shown += (target - shown) * 0.25f;
                if (Math.abs(target - shown) < 0.3f) {
                    shown = target;
                } else {
                    postInvalidateOnAnimation();
                }
            }
            float sweep = 270f * shown / 100f;
            if (enabled && sweep > 0.5f) {
                if (live && !dragging) {
                    double ph = (android.os.SystemClock.uptimeMillis() % 1600L) / 1600.0;
                    glowP.setAlpha((int) (0x20 + 0x50 * (0.5 - 0.5 * Math.cos(2 * Math.PI * ph))));
                    postInvalidateOnAnimation();
                } else {
                    glowP.setAlpha(dragging ? 0x60 : 0x30);
                }
                c.drawArc(box, 135, sweep, false, glowP);
                c.drawArc(box, 135, sweep, false, arc);
            }
            if (enabled) {
                // the knob at the end of the arc: where the finger takes it
                double a = Math.toRadians(135 + sweep);
                float kx = cx + (float) Math.cos(a) * s / 2f;
                float ky = cy + (float) Math.sin(a) * s / 2f;
                float kr = arc.getStrokeWidth() * (dragging ? 1.05f : 0.8f);
                knob.setColor(XemsUi.alpha(color, 0x55));
                c.drawCircle(kx, ky, kr * 1.7f, knob);
                knob.setColor(0xFFFFFFFF);
                c.drawCircle(kx, ky, kr, knob);
            }
            num.setTextSize(s * 0.24f);
            num.setColor(enabled ? (dragging ? color : XemsUi.TEXT) : XemsUi.HINT);
            String t = enabled ? Math.round(shown) + "%" : "—";
            c.drawText(t, cx, cy + num.getTextSize() * 0.35f, num);
            if (!enabled) {
                c.drawText(AiText.t("изкл.", "off"), cx, cy + num.getTextSize() * 0.35f + unit.getTextSize() * 1.6f, unit);
            } else if (dragging && Math.round(dragValue) >= Math.min(100, dragFrom + 20)) {
                c.drawText(AiText.t("+20 наведнъж", "+20 at once"), cx,
                        cy + num.getTextSize() * 0.35f + unit.getTextSize() * 1.6f, unit);
            }
        }
    }

    /**
     * The phase timeline over the figures (owner, 1.1.415): the cycle as one thin bar — impulse 1 (cyan) then
     * impulse 2 (yellow) or the pause (grey), each as long as its time — with a mark per second; the phase that runs
     * fills with a glowing head, and its name and the seconds left stand above it. Stopped: the cycle at rest.
     */
    static final class Timeline extends View {
        private final Paint bar = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint tick = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint big = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint small = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();
        private boolean run;
        private long[] clk;
        private int t1;
        private int t2;
        private boolean two;

        Timeline(Context c) {
            super(c);
            tick.setStrokeWidth(XemsUi.dp(c, 1));
            big.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            big.setTextSize(XemsUi.sp(c, 19));
            small.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            small.setTextSize(XemsUi.sp(c, 12));
            small.setLetterSpacing(0.08f);
        }

        void set(boolean run, long[] clk, int t1, int t2, boolean two) {
            this.run = run;
            this.clk = clk;
            this.t1 = Math.max(0, t1);
            this.t2 = Math.max(0, t2);
            this.two = two;
            invalidate();
        }

        @Override
        protected void onDraw(Canvas c) {
            float w = getWidth();
            float h = getHeight();
            float pad = XemsUi.dp(getContext(), 6);
            float th = XemsUi.dp(getContext(), 6);
            float gap = XemsUi.dp(getContext(), 5);
            float y = h - th - XemsUi.dp(getContext(), 4);
            int total = t1 + t2;
            if (total <= 0 || w <= 0) {
                return;
            }
            int c2 = two ? XemsUi.AMBER : XemsUi.MUTED;
            boolean hasPause = t2 > 0;
            float usable = w - 2 * pad - (hasPause ? gap : 0);
            float w1 = usable * t1 / total;
            float x1 = pad;
            float x2 = x1 + w1 + gap;
            float w2 = usable - w1;

            // which phase, how far
            int phase = -1;                                   // 0 = impulse 1, 1 = impulse 2 / pause
            float p = 0f;
            long left = 0;
            if (run && clk != null && clk[2] > 0) {
                phase = clk[0] == 1L ? 0 : 1;
                long el = System.currentTimeMillis() - clk[1];
                p = Math.max(0f, Math.min(1f, el / (float) clk[2]));
                left = Math.max(0L, (clk[2] - el + 999L) / 1000L);
            }

            seg(c, x1, y, w1, th, XemsUi.ACCENT, t1, phase == 0 ? p : -1f);
            if (hasPause) {
                seg(c, x2, y, w2, th, c2, t2, phase == 1 ? p : -1f);
            }

            // above the bar: the phase running and its seconds left (or the cycle at rest)
            float ty = y - XemsUi.dp(getContext(), 8);
            int col = phase == 0 ? XemsUi.ACCENT : phase == 1 ? c2 : XemsUi.MUTED;
            String name;
            if (phase == 0) {
                name = AiText.t("ИМПУЛС 1", "IMPULSE 1");
            } else if (phase == 1) {
                name = two ? AiText.t("ИМПУЛС 2", "IMPULSE 2") : AiText.t("ПАУЗА", "PAUSE");
            } else {
                name = run ? AiText.t("ТРЕНИРОВКА", "TRAINING") : AiText.t("ЦИКЪЛ", "CYCLE");
            }
            small.setColor(col);
            small.setTextAlign(Paint.Align.LEFT);
            float ax = phase == 1 ? x2 : x1;
            c.drawText("●  " + name, ax, ty, small);
            big.setColor(col);
            String sec = phase >= 0 ? left + " s" : t1 + " s" + (hasPause ? "  +  " + t2 + " s" : "");
            if (phase >= 0) {
                big.setTextAlign(Paint.Align.RIGHT);
                c.drawText(sec, phase == 1 ? x2 + w2 : x1 + w1, ty + XemsUi.dp(getContext(), 1), big);
                postInvalidateOnAnimation();
            } else {
                small.setTextAlign(Paint.Align.RIGHT);
                small.setColor(XemsUi.MUTED);
                c.drawText(sec, w - pad, ty, small);
            }
        }

        /** One phase: track, a mark per second, the fill to {@code p} (−1 = not running) with a glowing head. */
        private void seg(Canvas c, float x, float y, float w, float th, int col, int secs, float p) {
            float rr = th / 2f;
            r.set(x, y, x + w, y + th);
            bar.setColor(XemsUi.alpha(col, p >= 0 ? 0x38 : 0x26));
            c.drawRoundRect(r, rr, rr, bar);
            if (secs > 1 && secs <= 120) {
                tick.setColor(XemsUi.alpha(XemsUi.BG, 0xB0));
                for (int i = 1; i < secs; i++) {
                    float tx = x + w * i / secs;
                    c.drawLine(tx, y, tx, y + th, tick);
                }
            }
            if (p >= 0f) {
                float fx = x + w * p;
                if (fx > x + 0.5f) {
                    r.set(x, y, fx, y + th);
                    fill.setColor(col);
                    c.drawRoundRect(r, rr, rr, fill);
                }
                fill.setColor(XemsUi.alpha(col, 0x45));
                c.drawCircle(fx, y + th / 2f, th * 1.6f, fill);
                fill.setColor(0xFFFFFFFF);
                c.drawCircle(fx, y + th / 2f, th * 0.75f, fill);
            }
        }
    }

    /**
     * The training's own timeline (owner, 1.1.521), over the figures: the whole time of the training or procedure as
     * one bar — the part done filled in the theme colour with a glowing head, a mark per minute (longer every five,
     * numbered under the bar) — the time so far big, centred over the bar (the only number that moves); the state
     * centred under it (1.1.531). The length is the procedure's set time, fixed (owner, 1.1.525): only ⚙ or another mode changes it.
     */
    static final class SessionBar extends View {
        private final Paint bar = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint tick = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint big = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint small = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint num = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();
        private boolean run;
        private int done;
        private int left;
        private String mode = "";

        SessionBar(Context c) {
            super(c);
            tick.setStrokeWidth(XemsUi.dp(c, 1));
            big.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            big.setTextSize(XemsUi.sp(c, 28));
            small.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            small.setTextSize(XemsUi.sp(c, 12));
            small.setLetterSpacing(0.08f);
            num.setTextSize(XemsUi.sp(c, 10));
            num.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            num.setTextAlign(Paint.Align.CENTER);
            setContentDescription(AiText.t("Времето на тренировката", "The training's time"));
        }

        private int full;
        void set(boolean run, int done, int left, int full, String mode) {
            if (run == this.run && done == this.done && left == this.left && full == this.full
                    && mode.equals(this.mode)) {
                return;
            }
            this.run = run;
            this.done = Math.max(0, done);
            this.left = Math.max(0, left);
            this.full = Math.max(0, full);
            this.mode = mode;
            invalidate();
        }

        static String mmss(int s) {
            int m = s / 60;
            int x = s % 60;
            return m + ":" + (x < 10 ? "0" : "") + x;
        }

        /** Half the width of the widest time the bar shows ("00:00"), for the − / + keys beside it. */
        static float timeHalfWidth(Context c) {
            Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            p.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            p.setTextSize(XemsUi.sp(c, 28));
            return p.measureText("00:00") / 2f;
        }

        @Override
        protected void onDraw(Canvas c) {
            Context cx = getContext();
            float w = getWidth();
            float h = getHeight();
            if (w <= 0) {
                return;
            }
            float pad = XemsUi.dp(cx, 12);
            float th = XemsUi.dp(cx, 10);
            float y = XemsUi.dp(cx, SESSION_BAR_Y);
            int total = full;                               // fixed: the procedure's set length
            float p = total > 0 ? Math.max(0f, Math.min(1f, (total - left) / (float) total)) : 0f;
            boolean paused = !run && left > 0 && left < total;
            int col = run ? XemsUi.ACCENT : paused ? XemsUi.mix(XemsUi.ACCENT, XemsUi.MUTED, 0.45f) : XemsUi.MUTED;
            float cxm = w / 2f;

            // over the bar, in the middle: the time so far, big (the only number that moves)
            big.setTextAlign(Paint.Align.CENTER);
            big.setColor(run ? XemsUi.TEXT : XemsUi.mix(XemsUi.TEXT, XemsUi.MUTED, 0.4f));
            float tcy = XemsUi.dp(cx, SESSION_TIME_CY);
            Paint.FontMetrics fm = big.getFontMetrics();
            c.drawText(mmss(done), cxm, tcy - (fm.ascent + fm.descent) / 2f, big);

            // under the bar, in the middle: the state as a pill (● training / ❚❚ pause / ready / done)
            String state = run ? AiText.t("АКТИВЕН", "ACTIVE") : paused ? AiText.t("ПАУЗА", "PAUSED")
                    : total > 0 && left == 0 ? AiText.t("КРАЙ", "DONE") : AiText.t("ГОТОВ", "READY");
            int sc = run ? XemsUi.ACCENT : XemsUi.MUTED;
            small.setTextAlign(Paint.Align.LEFT);
            float sw = small.measureText(state) + XemsUi.dp(cx, 30);
            float ph = XemsUi.dp(cx, 22);
            float py = y + th + XemsUi.dp(cx, 8);
            float px = cxm - sw / 2f;
            r.set(px, py, px + sw, py + ph);
            bar.setColor(XemsUi.alpha(sc, 0x29));
            c.drawRoundRect(r, ph / 2f, ph / 2f, bar);
            fill.setShader(null);
            fill.setColor(sc);
            float mx = px + XemsUi.dp(cx, 12);
            float my = py + ph / 2f;
            if (paused) {
                float bw2 = XemsUi.dp(cx, 2.5f);
                float bh = XemsUi.dp(cx, 8);
                c.drawRect(mx - XemsUi.dp(cx, 4), my - bh / 2f, mx - XemsUi.dp(cx, 4) + bw2, my + bh / 2f, fill);
                c.drawRect(mx + XemsUi.dp(cx, 1), my - bh / 2f, mx + XemsUi.dp(cx, 1) + bw2, my + bh / 2f, fill);
            } else {
                c.drawCircle(mx, my, XemsUi.dp(cx, 3.5f), fill);
            }
            small.setColor(sc);
            c.drawText(state, px + XemsUi.dp(cx, 22), my + small.getTextSize() * 0.36f, small);
            float pillL = px - XemsUi.dp(cx, 10);           // minute numbers keep clear of the pill
            float pillR = px + sw + XemsUi.dp(cx, 10);

            // the bar: track, the part done (gradient), a mark per minute, numbered every 5 (′), 0 and the end
            float bpad = pad;                                // the bar runs the full width (keys sit over it)
            float bw = w - 2 * bpad;
            float rr = th / 2f;
            r.set(bpad, y, bpad + bw, y + th);
            bar.setColor(XemsUi.alpha(XemsUi.ACCENT, 0x21));
            c.drawRoundRect(r, rr, rr, bar);
            float fx = bpad + bw * p;
            if (p > 0f) {
                r.set(bpad, y, Math.max(fx, bpad + th), y + th);
                fill.setShader(new android.graphics.LinearGradient(bpad, 0, Math.max(fx, bpad + th), 0,
                        XemsUi.alpha(col, 0x73), col, android.graphics.Shader.TileMode.CLAMP));
                c.drawRoundRect(r, rr, rr, fill);
                fill.setShader(null);
            }
            num.setTextSize(XemsUi.sp(cx, 10));
            float ly = y + th + XemsUi.dp(cx, 13);
            int mins = total / 60;
            if (mins >= 2 && mins <= 120) {
                int every = mins > 60 ? 10 : 5;
                num.setTextAlign(Paint.Align.CENTER);
                for (int i = 1; i < mins; i++) {
                    float tx = bpad + bw * (i * 60f) / total;
                    boolean major = i % every == 0;
                    tick.setColor(XemsUi.alpha(XemsUi.BG, major ? 0xD8 : 0x80));
                    c.drawLine(tx, y + XemsUi.dp(cx, 2), tx, y + th - XemsUi.dp(cx, 2), tick);
                    if (major && tx < bpad + bw - XemsUi.dp(cx, 22) && (tx < pillL || tx > pillR)) {
                        num.setColor(tx <= fx ? XemsUi.ACCENT : XemsUi.MUTED);
                        c.drawText(i + "′", tx, ly, num);
                    }
                }
            }
            if (total > 0) {
                num.setColor(XemsUi.MUTED);
                num.setTextAlign(Paint.Align.LEFT);
                c.drawText("0", bpad, ly, num);
                num.setTextAlign(Paint.Align.RIGHT);
                c.drawText((total + 30) / 60 + "′", bpad + bw, ly, num);
                // the head: a soft breathing halo while running, a white knob
                if (run) {
                    double ph2 = (android.os.SystemClock.uptimeMillis() % 1600L) / 1600.0;
                    float glow = (float) (0.5 + 0.5 * Math.sin(ph2 * 2 * Math.PI));
                    fill.setColor(XemsUi.alpha(col, (int) (0x30 + 0x28 * glow)));
                    c.drawCircle(fx, y + rr, th * (1.1f + 0.3f * glow), fill);
                    postInvalidateOnAnimation();
                }
                fill.setColor(0xFFFFFFFF);
                c.drawCircle(fx, y + rr, th * 0.55f, fill);
            }
        }
    }

    /** ▾ of the mode key. */
    static final class Chevron extends Drawable {
        private final Paint pen = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final android.graphics.Path path = new android.graphics.Path();

        Chevron(int color) {
            pen.setColor(color);
            pen.setStyle(Paint.Style.STROKE);
            pen.setStrokeCap(Paint.Cap.ROUND);
            pen.setStrokeJoin(Paint.Join.ROUND);
        }

        @Override
        public void draw(Canvas c) {
            android.graphics.Rect b = getBounds();
            float w = b.width();
            float h = b.height();
            pen.setStrokeWidth(Math.max(2f, w * 0.14f));
            path.reset();
            path.moveTo(b.left + w * 0.2f, b.top + h * 0.38f);
            path.lineTo(b.left + w * 0.5f, b.top + h * 0.66f);
            path.lineTo(b.left + w * 0.8f, b.top + h * 0.38f);
            c.drawPath(path, pen);
        }

        @Override
        public void setAlpha(int a) {
            pen.setAlpha(a);
        }

        @Override
        public void setColorFilter(android.graphics.ColorFilter cf) {
            pen.setColorFilter(cf);
        }

        @Override
        public int getOpacity() {
            return android.graphics.PixelFormat.TRANSLUCENT;
        }
    }

    /** A padlock, shut or open (the 1 : 2 ratio lock). */
    static final class Padlock extends Drawable {
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final boolean shut;
        private final int color;

        Padlock(int color, boolean shut) {
            this.shut = shut;
            this.color = color;
            p.setColor(color);
        }

        @Override
        public void draw(Canvas c) {
            android.graphics.Rect b = getBounds();
            float w = b.width();
            float h = b.height();
            float bx = b.left + w * 0.18f;
            float by = b.top + h * 0.46f;
            float bw = w * 0.64f;
            float bh = h * 0.46f;
            p.setStyle(Paint.Style.FILL);
            c.drawRoundRect(new RectF(bx, by, bx + bw, by + bh), w * 0.08f, w * 0.08f, p);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(w * 0.11f);
            p.setStrokeCap(Paint.Cap.ROUND);
            float sw = bw * 0.62f;
            float sx = bx + (bw - sw) / 2f;
            float lift = shut ? 0f : h * 0.14f;
            RectF arcBox = new RectF(sx, b.top + h * 0.08f - lift, sx + sw, by + h * 0.1f - lift);
            float cy = arcBox.centerY();
            c.drawArc(arcBox, 180, 180, false, p);
            c.drawLine(sx + sw, cy, sx + sw, by, p);                       // the leg that stays in the body
            c.drawLine(sx, cy, sx, shut ? by : cy + h * 0.05f, p);         // open: the free leg is out
            p.setStyle(Paint.Style.FILL);
            p.setColor(XemsUi.BG);
            c.drawCircle(bx + bw / 2f, by + bh * 0.45f, w * 0.06f, p);
            p.setColor(color);
        }

        @Override
        public void setAlpha(int a) {
            p.setAlpha(a);
        }

        @Override
        public void setColorFilter(android.graphics.ColorFilter cf) {
            p.setColorFilter(cf);
        }

        @Override
        public int getOpacity() {
            return android.graphics.PixelFormat.TRANSLUCENT;
        }
    }

    // ================================================================ util

    private static View find(View in, String name) {
        try {
            Context c = in.getContext();
            int id = c.getResources().getIdentifier(name, "id", c.getPackageName());
            return id != 0 ? in.findViewById(id) : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static void hint(String s) {
        try {
            if (board != null) {
                android.widget.Toast.makeText(board.getContext(), s, android.widget.Toast.LENGTH_SHORT).show();
            }
        } catch (Throwable ignored) {
        }
    }
}
