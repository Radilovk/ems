package com.isaigu.gymapp.widget;

import android.app.Activity;
import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.isaigu.gymapp.ai.AiSession;
import com.isaigu.gymapp.dialog.IntervalTimerHelper;
import com.isaigu.gymapp.train.utils.MusicSync;
import com.isaigu.gymapp.wearable.NotifyWearableBridge;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * Main navigation (v1.1.64).
 * - The five page tabs (Тренировка, Потребител, Настройки, …) move into a ☰ drop-down menu
 *   at the top left of the page area.
 * - Their place at the bottom takes a module bar: Таймер, Музика, Пулс, AI — each with a live
 *   status line. The tiles click the original sidebar buttons, so every module keeps its own
 *   logic; the sidebar copies are hidden.
 * Hooks: MainFragment.onCreateView → attach(root); MainFragment.changePageFragment → onPage(id);
 * WearableSyncHelper.attachMasterPanel → onTrainingPanel(root).
 */
public final class XemsNav {
    private static final int ID_FL_FRAGMENT = 0x7f0900a3;
    private static final int ID_LINE = 0x7f0900de;
    private static final int ID_TAB_BAR = 0x7f0900ea;
    private static final int ID_TAB_FIRST = 0x7f0900ec;
    private static final int TAB_COUNT = 5;

    private static final int ID_RIGHT_LAYOUT = 0x7f090155;
    private static final int ID_MUSIC = 0x7f090226;
    private static final int ID_TIMER = 0x7f090230;
    private static final int ID_HEART = 0x7f090297;
    private static final String AI_TAG = "xems_ai_button";

    static final int M_TIMER = 0;
    static final int M_MUSIC = 1;
    static final int M_PULSE = 2;
    static final int M_AI = 3;
    static final int M_AUTO = 4;
    /** VR haptics (Quest 3, wearable/vr): no licence; on the bar by itself once a headset has linked. */
    static final int M_VR = 5;

    private static final Handler handler = new Handler(Looper.getMainLooper());
    private static final Runnable tick = new Tick();

    private static View mainRoot;
    private static TextView menuButton;
    /** The open menu: a layer in the activity's own window (not a popup), so a drag goes both ways with the bar. */
    private static MenuLayer menu;
    /** When the menu last closed: a tap on "Меню" that closed it (outside touch) must not reopen it. */
    private static long menuClosedAt;
    private static final Tile[] tiles = new Tile[6];
    private static int currentPage = ID_TAB_FIRST;
    private static boolean ticking;

    private XemsNav() {}

    static final class Tile {
        int module;
        int tint;
        String label;
        LinearLayout root;
        TextView icon;
        TextView status;
        int lastState = -1;
        String lastText;
    }

    // ================================================================ hooks

    public static void attach(View root) {
        try {
            attachImpl(root);
        } catch (Throwable t) {
            XemsGuard.report("XemsNav.attach", t);
        }
    }

    public static void onPage(int id) {
        try {
            if (id >= ID_TAB_FIRST && id < ID_TAB_FIRST + TAB_COUNT) {
                currentPage = id;
            }
            if (id == ID_TAB_FIRST + 1) {
                // the client list: bring in what clients changed in the booking app (event, no timer)
                try {
                    Class.forName("com.isaigu.gymapp.widget.XemsClientSync").getMethod("poke").invoke(null);
                } catch (Throwable ignored) {
                }
            }
            com.isaigu.gymapp.ai.FocusBoard.onPage(currentPage == ID_TAB_FIRST);
            if (menu != null && menu.isShowing()) {
                menu.dismiss();
            }
            // the menu button lives in the module bar now: nothing floats over the pages
        } catch (Throwable t) {
            XemsGuard.report("XemsNav.onPage", t);
        }
    }

    /**
     * Upright training board (FocusBoard, 1.1.420): the bar is too narrow for labels — every tile shows its icon only,
     * centred; across again, the labels and the "i" come back.
     */
    public static void compact(boolean on) {
        try {
            LinearLayout bar = barView;
            if (bar == null || (bar.getTag() instanceof Boolean && (Boolean) bar.getTag() == on)) {
                return;
            }
            bar.setTag(on);
            for (int i = 0; i < bar.getChildCount(); i++) {
                View t = bar.getChildAt(i);
                if (!(t instanceof LinearLayout)) {
                    continue;
                }
                LinearLayout tile = (LinearLayout) t;
                tile.setGravity(on ? Gravity.CENTER : Gravity.CENTER_VERTICAL);
                for (int k = 1; k < tile.getChildCount(); k++) {
                    tile.getChildAt(k).setVisibility(on ? View.GONE : View.VISIBLE);
                }
            }
        } catch (Throwable t) {
            XemsGuard.report("XemsNav.compact", t);
        }
    }

    public static void onTrainingPanel(View panelRoot) {
        try {
            hideSidebarModules(panelRoot);
            XemsPanel.attach(panelRoot);
            com.isaigu.gymapp.ai.FocusBoard.sync(panelRoot);
        } catch (Throwable t) {
            XemsGuard.report("XemsNav.onTrainingPanel", t);
        }
    }

    // ================================================================ build

    private static void attachImpl(View root) {
        if (root == null) {
            return;
        }
        View tabBar = root.findViewById(ID_TAB_BAR);
        if (tabBar == null || !(tabBar.getParent() instanceof LinearLayout)) {
            return;
        }
        Context c = root.getContext();
        XemsUi.init(c);
        XemsLang.init(c);
        XemsLicense.init(c);
        if (c instanceof android.app.Activity) {
            XemsFullscreen.apply((android.app.Activity) c);
            XemsLicenseClient.autoCheck((android.app.Activity) c);
        }
        mainRoot = root;
        currentPage = ID_TAB_FIRST;

        LinearLayout parent = (LinearLayout) tabBar.getParent();
        View line = root.findViewById(ID_LINE);
        if (line != null) {
            line.setVisibility(View.GONE);
        }
        tabBar.setVisibility(View.GONE);
        View bar = buildModuleBar(c);
        parent.addView(bar, parent.indexOfChild(tabBar), new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, XemsUi.dp(c, 68)));

        bar.addOnAttachStateChangeListener(new BarAttach());
        refreshTiles();
        XemsDwMode.onChange = new DwModeChanged();
        if (dwFixed() && c instanceof android.app.Activity) {
            // the app opens straight into Deep Wave; the studio's tablet once it is set up (owner, 1.1.687), else on Клиенти
            bar.postDelayed(new OpenDeepWave((android.app.Activity) c), 700);
        }
    }

    /** Deep Wave may be opened here (the admin: «В менюто» / «Само Deep Wave»). */
    static boolean dwVisible() {
        return mainRoot != null && XemsDwMode.visible(mainRoot.getContext());
    }

    /** The studio's Deep Wave tablet, not in the owner's service. */
    static boolean dwOnly() {
        return mainRoot != null && XemsDwMode.only(mainRoot.getContext());
    }

    /** The studio's tablet (studio code): Клиенти · Deep Wave · Настройки, not in the owner's service. */
    static boolean dwStudio() {
        return mainRoot != null && XemsDwMode.studio(mainRoot.getContext());
    }

    /** The studio's tablet is set up: the setup is over, or a Deep Wave device is approved on it already. */
    static boolean studioReady() {
        try {
            if (!XemsLicense.isSetupMode()) return true;
            return mainRoot != null && com.isaigu.gymapp.bodytech.BtBridge.hasApproved(mainRoot.getContext());
        } catch (Throwable t) {
            return true;
        }
    }

    /** The bar is fixed and holds only what the Deep Wave tablet needs («Само Deep Wave» or the studio's). */
    static boolean dwFixed() {
        return dwOnly() || dwStudio();
    }

    /** The admin changed this tablet's Deep Wave (refresh) or the owner opened the service: the bar again. */
    static final class DwModeChanged implements Runnable {
        @Override
        public void run() {
            try {
                if (menu != null && menu.isShowing()) {
                    menu.dismiss();
                }
                if (barView != null) {
                    fillBar(barView);
                    refreshTiles();
                }
                if (dwStudio() && !studioReady()) {
                    goClients();
                } else if (dwFixed() && mainRoot != null && mainRoot.getContext() instanceof android.app.Activity) {
                    if (dwStudio()) goClients();
                    com.isaigu.gymapp.bodytech.DwScreen.open((android.app.Activity) mainRoot.getContext());
                }
            } catch (Throwable t) {
                XemsGuard.report("XemsNav.dwMode", t);
            }
        }
    }

    static final class OpenDeepWave implements Runnable {
        final android.app.Activity a;

        OpenDeepWave(android.app.Activity a) {
            this.a = a;
        }

        @Override
        public void run() {
            if (a.isFinishing()) return;
            if (dwStudio()) goClients();                 // Клиенти behind Deep Wave
            if (dwOnly() || (dwStudio() && studioReady())) com.isaigu.gymapp.bodytech.DwScreen.open(a);
        }
    }

    private static View buildModuleBar(Context c) {
        LinearLayout bar = XemsUi.horizontal(c);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        int bg = XemsUi.color(c, "tab_bar_bg", XemsUi.CARD);
        GradientDrawable g = new GradientDrawable();
        g.setColor(bg);
        bar.setBackground(g);
        int pad = XemsUi.dp(c, 8);
        bar.setPadding(XemsUi.dp(c, 12), pad, XemsUi.dp(c, 12), pad);
        bar.setElevation(XemsUi.dp(c, 6));

        barView = bar;
        bar.setOnDragListener(new DropZone(true));
        fillBar(bar);
        return bar;
    }

    // ================================================================ order (menu ↔ bar, drag like phone icons)

    private static LinearLayout barView;
    private static LinearLayout menuBox;
    static final String K_PROGRAMS = "programs";
    /** Bluetens pads (wearable/bluetens): a page of its own, apart from the suit (owner, 2026-10-13). */
    static final String K_BLUETENS = "bluetens";
    static final int BLUETENS_TINT = 0xFF34D399;
    /** MASTOGO H-024B TENS / EMS unit (wearable/mastogo): a page of its own, apart from the suit (owner, 2026-10-27). */
    static final String K_MASTOGO = "mastogo";
    static final int MASTOGO_TINT = 0xFFA78BFA;
    /** Deep Wave (bodytech/DwScreen): the passive Aussie procedures of a bodytech suit, its own page. */
    static final String K_DEEPWAVE = "deepwave";
    static final int DEEPWAVE_TINT = 0xFF00AEEF;
    private static final String PREFS = "xems_nav";
    private static final int BAR_MAX = 7;
    private static final int[] MOD_ORDER = {M_TIMER, M_MUSIC, M_PULSE, M_AUTO, M_AI, M_VR};
    /** The bar of a fresh tablet: VR waits in the menu until a headset links ({@link #onVrLinked}). */
    private static final int[] BAR_DEFAULT = {M_TIMER, M_MUSIC, M_PULSE, M_AUTO, M_AI};

    static String modGlyph(int m) {
        switch (m) {
            case M_TIMER: return "⏱";
            case M_MUSIC: return "♫";
            case M_PULSE: return "♥";
            case M_AUTO: return "A";
            case M_VR: return "VR";
            default: return "AI";
        }
    }

    static String modLabel(int m) {
        switch (m) {
            case M_TIMER: return tr("Таймер", "Timer");
            case M_MUSIC: return tr("Музика", "Music");
            case M_PULSE: return tr("Пулс", "Heart rate");
            case M_AUTO: return tr("Авто", "Auto");
            case M_VR: return tr("VR", "VR");
            default: return tr("AI тренировка", "AI session");
        }
    }

    static int modTint(int m) {
        switch (m) {
            case M_TIMER: return XemsUi.AMBER;
            case M_MUSIC: return XemsUi.GO;
            case M_PULSE: return XemsUi.DANGER;
            case M_AUTO: return 0xFF26A69A;
            case M_VR: return com.isaigu.gymapp.wearable.vr.VrPanel.TINT;
            default: return XemsUi.ORANGE;
        }
    }

    /** Bluetens only on an unlocked (admin) tablet (owner, 2026-10-14): a locked one has no tile and no menu row. */
    static boolean bluetensAllowed() {
        return com.isaigu.gymapp.bodytech.SuitStandard.unlocked();
    }

    /** Every item once: the pages, "Програми", the modes. */
    static List<String> allKeys() {
        List<String> out = new ArrayList<String>();
        for (int i = 0; i < TAB_COUNT; i++) {
            out.add("page:" + i);
        }
        out.add(K_PROGRAMS);
        if (bluetensAllowed()) {
            out.add(K_BLUETENS);
            out.add(K_MASTOGO);
        }
        if (dwVisible()) {
            out.add(K_DEEPWAVE);               // only where the admin shows it (XemsDwMode, owner 1.1.681)
        }
        for (int m : MOD_ORDER) {
            out.add("mod:" + m);
        }
        return out;
    }

    private static android.content.SharedPreferences prefs(Context c) {
        return c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    private static List<String> read(Context c, String name, String def) {
        List<String> out = new ArrayList<String>();
        List<String> all = allKeys();
        for (String k : prefs(c).getString(name, def).split(",")) {
            if (all.contains(k) && !out.contains(k)) {
                out.add(k);
            }
        }
        return out;
    }

    /** The bar's items in order (the modes by default). */
    static List<String> barKeys(Context c) {
        if (dwOnly()) {
            // the studio's Deep Wave tablet: the bar holds Deep Wave alone (nothing saved — the arrangement stays)
            List<String> only = new ArrayList<String>();
            only.add(K_DEEPWAVE);
            return only;
        }
        if (dwStudio()) {
            // the studio's tablet: its clients (the scale, the body analysis), Deep Wave (its device connected there,
            // owner 1.1.687 — never the training page), the settings — fixed
            List<String> st = new ArrayList<String>();
            st.add("page:1");
            st.add(K_DEEPWAVE);
            st.add("page:2");
            return st;
        }
        StringBuilder def = new StringBuilder();
        for (int m : BAR_DEFAULT) {
            def.append(def.length() > 0 ? "," : "").append("mod:").append(m);
        }
        def.append(",").append(K_BLUETENS);
        List<String> bar = read(c, "bar", def.toString());
        // tablets set up before Bluetens: put it on the bar once, if there is room (the trainer can move it)
        android.content.SharedPreferences p = prefs(c);
        if (bluetensAllowed() && !p.getBoolean("bluetens_docked", false)) {
            p.edit().putBoolean("bluetens_docked", true).apply();
            if (!bar.contains(K_BLUETENS) && bar.size() < BAR_MAX && p.contains("bar")) {
                bar.add(K_BLUETENS);
                List<String> menu = new ArrayList<String>();
                for (String k : read(c, "menu", "")) {
                    if (!K_BLUETENS.equals(k)) {
                        menu.add(k);
                    }
                }
                save(c, bar, menu);
            }
        }
        return bar;
    }

    /** The menu's items in order: everything not on the bar (new items at the end). */
    static List<String> menuKeys(Context c) {
        List<String> bar = barKeys(c);
        List<String> out = new ArrayList<String>();
        if (dwFixed()) {
            return out;
        }
        for (String k : read(c, "menu", "")) {
            if (!bar.contains(k)) {
                out.add(k);
            }
        }
        for (String k : allKeys()) {
            if (!bar.contains(k) && !out.contains(k)) {
                out.add(k);
            }
        }
        return out;
    }

    private static void save(Context c, List<String> bar, List<String> menu) {
        prefs(c).edit().putString("bar", join(bar)).putString("menu", join(menu)).apply();
    }

    private static String join(List<String> l) {
        StringBuilder b = new StringBuilder();
        for (String k : l) {
            b.append(b.length() > 0 ? "," : "").append(k);
        }
        return b.toString();
    }

    private static void fillBar(LinearLayout bar) {
        Context c = bar.getContext();
        bar.removeAllViews();
        bar.setTag(null);                               // new tiles: compact() applies again
        java.util.Arrays.fill(tiles, null);
        if (!dwFixed()) {
            addMenuTile(bar);
        }
        for (String k : barKeys(c)) {
            if (k.startsWith("mod:")) {
                int m = Integer.parseInt(k.substring(4));
                addTile(bar, m, modGlyph(m), modLabel(m), modTint(m));
                tiles[m].root.setTag(k);
                tiles[m].root.setOnLongClickListener(new Lift(k));
            } else {
                View v = linkTile(c, k);
                if (v != null) {
                    LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f);
                    lp.leftMargin = XemsUi.dp(c, 5);
                    lp.rightMargin = XemsUi.dp(c, 5);
                    bar.addView(v, lp);
                }
            }
        }
    }

    /** A page or "Програми" on the bar: its glyph in a tinted disc and its name; a tap opens it. */
    private static View linkTile(Context c, String k) {
        int glyph;
        String label;
        int tint;
        View.OnClickListener click;
        if (K_PROGRAMS.equals(k)) {
            glyph = XemsIcon.DUMBBELL;
            label = tr("Програми", "Programs");
            tint = 0xFF22E3FF;
            click = new WorkoutsClick();
        } else if (K_BLUETENS.equals(k)) {
            glyph = XemsIcon.PADS;
            label = "Bluetens";
            tint = BLUETENS_TINT;
            click = new BluetensClick();
        } else if (K_MASTOGO.equals(k)) {
            glyph = XemsIcon.BOLT;
            label = "Mastogo";
            tint = MASTOGO_TINT;
            click = new MastogoClick();
        } else if (K_DEEPWAVE.equals(k)) {
            glyph = XemsIcon.WAVE;
            label = "Deep Wave";
            tint = DEEPWAVE_TINT;
            click = new DeepWaveClick();
        } else {
            int i = Integer.parseInt(k.substring(5));
            View tab = mainRoot != null ? mainRoot.findViewById(ID_TAB_FIRST + i) : null;
            if (!(tab instanceof ViewGroup)) {
                return null;
            }
            glyph = PAGE_ICONS[i];
            label = String.valueOf(tabLabel((ViewGroup) tab));
            tint = pageTint(i);
            click = new PageClick(ID_TAB_FIRST + i);
        }
        LinearLayout tile = XemsUi.horizontal(c);
        tile.setGravity(Gravity.CENTER_VERTICAL);
        tile.setPadding(XemsUi.dp(c, 10), 0, XemsUi.dp(c, 12), 0);
        tile.setBackground(frame(c, tint, false, 16));
        tile.setClickable(true);
        tile.setOnClickListener(click);
        tile.setOnLongClickListener(new Lift(k));
        tile.setTag(k);
        XemsUi.pressable(tile);
        tile.addView(glyphDisc(c, glyph, tint, false), new LinearLayout.LayoutParams(XemsUi.dp(c, 38), XemsUi.dp(c, 38)));
        TextView name = XemsUi.text(c, label, 14, XemsUi.TEXT, true);
        name.setSingleLine(true);
        name.setEllipsize(TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams np = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        np.leftMargin = XemsUi.dp(c, 10);
        tile.addView(name, np);
        return tile;
    }

    /**
     * One frame for every item of the bar and the menu (owner, 1.1.449: "some are in framed boxes, others are not — all
     * of them framed, with a background"): surface + thin stroke; the open page / an active item in its own colour.
     */
    static Drawable frame(Context c, int tint, boolean on, float radiusDp) {
        float r = XemsUi.dp(c, radiusDp);
        int fill = on ? XemsUi.mix(XemsUi.SURFACE, tint, 0.16f) : XemsUi.SURFACE;
        int stroke = on ? tint : XemsUi.STROKE;
        return XemsUi.ripple(XemsUi.rounded(fill, r, stroke, XemsUi.dp(c, on ? 2 : 1)), on ? tint : XemsUi.TEXT, r);
    }

    private static View glyphDisc(Context c, int glyphType, int tint, boolean solid) {
        View icon = new View(c);
        GradientDrawable disc = new GradientDrawable();
        disc.setShape(GradientDrawable.OVAL);
        disc.setColor(solid ? tint : XemsUi.alpha(tint, 0x2E));
        XemsIcon glyph = new XemsIcon(glyphType, solid ? XemsUi.ON_ACCENT : tint);
        android.graphics.drawable.LayerDrawable layers = new android.graphics.drawable.LayerDrawable(
                new Drawable[] {disc, glyph});
        int inset = XemsUi.dp(c, 8);
        layers.setLayerInset(1, inset, inset, inset, inset);
        icon.setBackground(layers);
        return icon;
    }

    private static CharSequence tabLabel(ViewGroup tab) {
        CharSequence label = "";
        for (int i = 0; i < tab.getChildCount(); i++) {
            View ch = tab.getChildAt(i);
            if (ch instanceof TextView && !(ch instanceof android.widget.Button)) {
                label = ((TextView) ch).getText();
            }
        }
        return label;
    }

    /** The menu's rows in the saved order, each one draggable. */
    private static void fillMenu(LinearLayout box) {
        Context c = box.getContext();
        box.removeAllViews();
        TextView head = XemsUi.label(c, "XEMS");
        head.setPadding(XemsUi.dp(c, 12), XemsUi.dp(c, 4), 0, XemsUi.dp(c, 6));
        box.addView(head);
        for (String k : menuKeys(c)) {
            View row = null;
            if (k.startsWith("page:")) {
                int i = Integer.parseInt(k.substring(5));
                View tab = mainRoot.findViewById(ID_TAB_FIRST + i);
                if (tab instanceof ViewGroup) {
                    row = menuRow(c, (ViewGroup) tab, ID_TAB_FIRST + i);
                }
            } else if (K_PROGRAMS.equals(k)) {
                row = extraRow(c, XemsIcon.DUMBBELL, tr("Програми", "Programs"), 0xFF22E3FF, new WorkoutsClick());
            } else if (K_BLUETENS.equals(k)) {
                row = extraRow(c, XemsIcon.PADS, "Bluetens", BLUETENS_TINT, new BluetensClick());
            } else if (K_MASTOGO.equals(k)) {
                row = extraRow(c, XemsIcon.BOLT, "Mastogo", MASTOGO_TINT, new MastogoClick());
            } else if (K_DEEPWAVE.equals(k)) {
                row = extraRow(c, XemsIcon.WAVE, "Deep Wave", DEEPWAVE_TINT, new DeepWaveClick());

            } else {
                row = moduleRow(c, Integer.parseInt(k.substring(4)));
            }
            if (row == null) {
                continue;
            }
            row.setTag(k);
            row.setOnLongClickListener(new Lift(k));
            LinearLayout.LayoutParams rl = new LinearLayout.LayoutParams(XemsUi.dp(c, 250), XemsUi.dp(c, 52));
            rl.bottomMargin = XemsUi.dp(c, 6);       // framed rows need a gap between them
            box.addView(row, rl);
        }
        if (menuKeys(c).isEmpty()) {
            TextView empty = XemsUi.text(c, tr("Всичко е в лентата — пусни тук, за да върнеш.",
                    "Everything is on the bar — drop here to bring it back."), 13, XemsUi.HINT, false);
            empty.setPadding(XemsUi.dp(c, 12), XemsUi.dp(c, 12), XemsUi.dp(c, 12), XemsUi.dp(c, 12));
            box.addView(empty, new LinearLayout.LayoutParams(XemsUi.dp(c, 250), ViewGroup.LayoutParams.WRAP_CONTENT));
        }
    }

    /** A long press lifts an item: it follows the finger (Android drag and drop, across the menu and the bar). */
    static final class Lift implements View.OnLongClickListener {
        private final String key;

        Lift(String key) {
            this.key = key;
        }

        @Override
        @SuppressWarnings("deprecation")
        public boolean onLongClick(View v) {
            if (dwFixed()) {
                return false;                    // the Deep Wave tablet's bar is fixed
            }
            try {
                v.performHapticFeedback(android.view.HapticFeedbackConstants.LONG_PRESS);
                android.content.ClipData data = android.content.ClipData.newPlainText("xems_nav", key);
                View.DragShadowBuilder shadow = new View.DragShadowBuilder(v);
                boolean ok = android.os.Build.VERSION.SDK_INT >= 24
                        ? v.startDragAndDrop(data, shadow, key, 0) : v.startDrag(data, shadow, key, 0);
                if (ok) {
                    v.setAlpha(0.3f);
                }
                return ok;
            } catch (Throwable t) {
                XemsGuard.report("XemsNav.lift", t);
                return false;
            }
        }
    }

    /** The bar or the menu as a drop target: a line shows where the item lands; on drop the order is saved. */
    static final class DropZone implements View.OnDragListener {
        private final boolean bar;
        private View marker;

        DropZone(boolean bar) {
            this.bar = bar;
        }

        @Override
        public boolean onDrag(View v, android.view.DragEvent e) {
            Object st = e.getLocalState();
            if (!(st instanceof String) || !(v instanceof LinearLayout)) {
                return false;
            }
            String key = (String) st;
            LinearLayout box = (LinearLayout) v;
            switch (e.getAction()) {
                case android.view.DragEvent.ACTION_DRAG_STARTED:
                    return true;
                case android.view.DragEvent.ACTION_DRAG_ENTERED:
                case android.view.DragEvent.ACTION_DRAG_LOCATION:
                    showMarker(box, slot(box, e.getX(), e.getY()));
                    return true;
                case android.view.DragEvent.ACTION_DRAG_EXITED:
                    hideMarker();
                    return true;
                case android.view.DragEvent.ACTION_DROP: {
                    int at = slot(box, e.getX(), e.getY());
                    hideMarker();
                    return drop(box.getContext(), key, bar, at);
                }
                case android.view.DragEvent.ACTION_DRAG_ENDED:
                    hideMarker();
                    restoreAlpha();
                    return true;
                default:
                    return true;
            }
        }

        /** Where among the items (tagged children) the point falls. */
        private int slot(LinearLayout box, float x, float y) {
            int n = 0;
            for (int i = 0; i < box.getChildCount(); i++) {
                View ch = box.getChildAt(i);
                if (!(ch.getTag() instanceof String) || ch == marker) {
                    continue;
                }
                float mid = bar ? ch.getLeft() + ch.getWidth() / 2f : ch.getTop() + ch.getHeight() / 2f;
                if ((bar ? x : y) < mid) {
                    return n;
                }
                n++;
            }
            return n;
        }

        private void showMarker(LinearLayout box, int slot) {
            Context c = box.getContext();
            if (marker == null) {
                marker = new View(c);
                marker.setBackground(XemsUi.rounded(XemsUi.GO, XemsUi.dp(c, 2), 0, 0));
            }
            if (marker.getParent() != null) {
                ((ViewGroup) marker.getParent()).removeView(marker);
            }
            int idx = box.getChildCount();
            int n = 0;
            for (int i = 0; i < box.getChildCount(); i++) {
                if (box.getChildAt(i).getTag() instanceof String) {
                    if (n == slot) {
                        idx = i;
                        break;
                    }
                    n++;
                }
            }
            LinearLayout.LayoutParams lp = bar
                    ? new LinearLayout.LayoutParams(XemsUi.dp(c, 4), XemsUi.dp(c, 44))
                    : new LinearLayout.LayoutParams(XemsUi.dp(c, 250), XemsUi.dp(c, 4));
            box.addView(marker, idx, lp);
        }

        private void hideMarker() {
            if (marker != null && marker.getParent() != null) {
                ((ViewGroup) marker.getParent()).removeView(marker);
            }
        }
    }

    /** "Меню" as a drop target: lights up under a dragged bar item; the drop puts it back at the menu's end. */
    static final class MenuDrop implements View.OnDragListener {
        @Override
        public boolean onDrag(View v, android.view.DragEvent e) {
            Object st = e.getLocalState();
            if (!(st instanceof String)) {
                return false;
            }
            switch (e.getAction()) {
                case android.view.DragEvent.ACTION_DRAG_STARTED:
                    return barKeys(v.getContext()).contains((String) st);
                case android.view.DragEvent.ACTION_DRAG_ENTERED:
                    v.setScaleX(1.08f);
                    v.setScaleY(1.08f);
                    return true;
                case android.view.DragEvent.ACTION_DRAG_EXITED:
                case android.view.DragEvent.ACTION_DRAG_ENDED:
                    v.setScaleX(1f);
                    v.setScaleY(1f);
                    if (e.getAction() == android.view.DragEvent.ACTION_DRAG_ENDED) {
                        restoreAlpha();
                    }
                    return true;
                case android.view.DragEvent.ACTION_DROP:
                    v.setScaleX(1f);
                    v.setScaleY(1f);
                    return drop(v.getContext(), (String) st, false, Integer.MAX_VALUE);
                default:
                    return true;
            }
        }
    }

    private static void restoreAlpha() {
        restoreAlpha(barView);
        restoreAlpha(menuBox);
    }

    private static void restoreAlpha(ViewGroup g) {
        if (g == null) {
            return;
        }
        for (int i = 0; i < g.getChildCount(); i++) {
            g.getChildAt(i).setAlpha(1f);
        }
    }

    /** Move an item into the bar or the menu at a place; the bar holds at most BAR_MAX. */
    static boolean drop(Context c, String key, boolean toBar, int at) {
        List<String> bar = barKeys(c);
        List<String> menu = menuKeys(c);
        boolean fromBar = bar.contains(key);
        if (toBar && !fromBar && bar.size() >= BAR_MAX) {
            android.widget.Toast.makeText(c, tr("Лентата е пълна — първо махни нещо от нея.",
                    "The bar is full — take something off first."), android.widget.Toast.LENGTH_SHORT).show();
            return false;
        }
        List<String> target = toBar ? bar : menu;
        int old = target.indexOf(key);
        bar.remove(key);
        menu.remove(key);
        if (old >= 0 && old < at) {
            at--;                                      // the item left a gap before its new place
        }
        target.add(Math.max(0, Math.min(target.size(), at)), key);
        save(c, bar, menu);
        if (barView != null) {
            fillBar(barView);
            refreshTiles();
        }
        if (menuBox != null) {
            fillMenu(menuBox);
        }
        return true;
    }

    private static void addTile(LinearLayout bar, int module, String glyph, String label, int tint) {
        Context c = bar.getContext();
        Tile t = new Tile();
        t.module = module;
        t.tint = tint;
        t.label = label;

        LinearLayout tile = XemsUi.horizontal(c);
        tile.setGravity(Gravity.CENTER_VERTICAL);
        tile.setPadding(XemsUi.dp(c, 10), 0, XemsUi.dp(c, 12), 0);
        tile.setClickable(true);
        tile.setFocusable(true);
        tile.setOnClickListener(new TileClick(module));
        XemsUi.pressable(tile);

        TextView icon = XemsUi.text(c, glyph, glyph.length() > 1 || "A".equals(glyph) ? 15 : 19, tint, true);
        icon.setGravity(Gravity.CENTER);
        int is = XemsUi.dp(c, 38);
        tile.addView(icon, new LinearLayout.LayoutParams(is, is));

        LinearLayout texts = XemsUi.vertical(c);
        TextView name = XemsUi.text(c, label, 14, XemsUi.TEXT, true);
        name.setSingleLine(true);
        name.setEllipsize(TextUtils.TruncateAt.END);
        TextView status = XemsUi.text(c, "", 11, XemsUi.MUTED, false);
        status.setSingleLine(true);
        status.setEllipsize(TextUtils.TruncateAt.END);
        texts.addView(name);
        LinearLayout.LayoutParams sp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        sp.topMargin = XemsUi.dp(c, 3);
        texts.addView(status, sp);
        LinearLayout.LayoutParams tp = new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        tp.leftMargin = XemsUi.dp(c, 10);
        tile.addView(texts, tp);

        // "i": what the module is, what it gives, how to work with it (XemsModuleInfo)
        // A real target (42 dp, was 26): a round badge in the module's colour, inside the tile.
        int infoDp = 42;
        TextView info = XemsUi.text(c, "i", 21, tint, true);
        info.setTypeface(Typeface.create(Typeface.SERIF, Typeface.BOLD));
        info.setGravity(Gravity.CENTER);
        info.setIncludeFontPadding(false);
        GradientDrawable ig = new GradientDrawable();
        ig.setShape(GradientDrawable.OVAL);
        ig.setColor(XemsUi.alpha(tint, 0x24));
        ig.setStroke(XemsUi.dp(c, 1.5f), XemsUi.alpha(tint, 0x99));
        info.setBackgroundDrawable(XemsUi.ripple(ig, tint, XemsUi.dp(c, infoDp)));
        info.setClickable(true);
        XemsUi.pressable(info);
        info.setOnClickListener(new InfoClick(module));
        info.setContentDescription(tr("Информация", "Info"));
        LinearLayout.LayoutParams ip = new LinearLayout.LayoutParams(XemsUi.dp(c, infoDp), XemsUi.dp(c, infoDp));
        ip.leftMargin = XemsUi.dp(c, 8);
        tile.addView(info, ip);

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.MATCH_PARENT, 1f);
        int m = XemsUi.dp(c, 5);
        lp.leftMargin = m;
        lp.rightMargin = m;
        bar.addView(tile, lp);

        t.root = tile;
        t.icon = icon;
        t.status = status;
        tiles[module] = t;
    }

    /**
     * "☰ Меню" — the first tile of the module bar (every page has the bar): big, labelled, and it never
     * covers a page's own header the way the old floating corner button did. The page menu opens above it.
     */
    private static void addMenuTile(LinearLayout bar) {
        Context c = bar.getContext();
        LinearLayout tile = XemsUi.horizontal(c);
        tile.setGravity(Gravity.CENTER_VERTICAL);
        tile.setPadding(XemsUi.dp(c, 10), 0, XemsUi.dp(c, 18), 0);
        float r = XemsUi.dp(c, 14);
        tile.setBackground(XemsUi.ripple(XemsUi.rounded(XemsUi.alpha(XemsUi.ACCENT, 0x22), r,
                XemsUi.alpha(XemsUi.ACCENT, 0x88), XemsUi.dp(c, 1)), XemsUi.TEXT, r));
        tile.setClickable(true);
        tile.setOnClickListener(new MenuClick());
        tile.setOnDragListener(new MenuDrop());        // a bar item dropped on "Меню" goes back to the menu
        tile.setContentDescription(tr("Меню", "Menu"));
        XemsUi.pressable(tile);

        TextView icon = XemsUi.text(c, "☰", 18, 0xFFFFFFFF, true);
        icon.setGravity(Gravity.CENTER);
        android.graphics.drawable.GradientDrawable disc = new android.graphics.drawable.GradientDrawable();
        disc.setShape(android.graphics.drawable.GradientDrawable.OVAL);
        disc.setColor(XemsUi.ACCENT);
        icon.setBackground(disc);
        int is = XemsUi.dp(c, 38);
        tile.addView(icon, new LinearLayout.LayoutParams(is, is));
        TextView name = XemsUi.text(c, tr("Меню", "Menu"), 16, XemsUi.TEXT, true);
        name.setPadding(XemsUi.dp(c, 10), 0, 0, 0);
        tile.addView(name);

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.MATCH_PARENT);
        lp.leftMargin = XemsUi.dp(c, 5);
        lp.rightMargin = XemsUi.dp(c, 5);
        bar.addView(tile, lp);
        menuButton = name;
    }

    // ================================================================ page menu

    private static void showMenu(View anchor) {
        if (mainRoot == null) {
            return;
        }
        if (menu != null && menu.isShowing()) {
            menu.dismiss();
            return;
        }
        if (android.os.SystemClock.uptimeMillis() - menuClosedAt < 400) {
            return;                                        // this tap already closed it
        }
        Context c = anchor.getContext();
        LinearLayout box = XemsUi.vertical(c);
        int p = XemsUi.dp(c, 8);
        box.setPadding(p, p, p, p);

        menuBox = box;
        box.setOnDragListener(new DropZone(false));
        fillMenu(box);

        // Scrolls when the screen is short: the list keeps its order, the card its frame.
        android.widget.ScrollView scroll = new android.widget.ScrollView(c);
        scroll.setVerticalScrollBarEnabled(true);
        scroll.setFillViewport(false);
        scroll.addView(box);
        android.widget.FrameLayout frame = new android.widget.FrameLayout(c);
        frame.setBackground(XemsUi.rounded(XemsUi.CARD, XemsUi.dp(c, 18), XemsUi.STROKE, XemsUi.dp(c, 1)));
        frame.setClipToOutline(true);
        box.measure(View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED),
                View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
        android.graphics.Rect vis = new android.graphics.Rect();
        anchor.getWindowVisibleDisplayFrame(vis);
        int[] at = new int[2];
        anchor.getLocationInWindow(at);
        int room = Math.max(XemsUi.dp(c, 160), at[1] - vis.top - XemsUi.dp(c, 16));
        int h = Math.min(box.getMeasuredHeight(), room);
        frame.addView(scroll, new android.widget.FrameLayout.LayoutParams(box.getMeasuredWidth(), h));

        // A layer in the activity's window, above the pages but not over the bar: a tap above closes it, the bar
        // stays live — a bar item dragged onto the open menu goes back into it (one window, one drag).
        ViewGroup host = anchor.getRootView().findViewById(android.R.id.content) instanceof ViewGroup
                ? (ViewGroup) anchor.getRootView().findViewById(android.R.id.content) : null;
        if (host == null) {
            return;
        }
        int[] hostAt = new int[2];
        host.getLocationInWindow(hostAt);
        int barTop = (barView != null ? locY(barView) : at[1]) - hostAt[1];
        android.widget.FrameLayout layer = new android.widget.FrameLayout(c);
        View backdrop = new View(c);
        backdrop.setClickable(true);
        backdrop.setOnClickListener(new CloseMenu());
        layer.addView(backdrop, new android.widget.FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                Math.max(0, barTop)));
        frame.setElevation(XemsUi.dp(c, 16));
        android.widget.FrameLayout.LayoutParams fp = new android.widget.FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.TOP | Gravity.LEFT);
        fp.leftMargin = Math.max(XemsUi.dp(c, 8), at[0] - hostAt[0]);
        fp.topMargin = Math.max(XemsUi.dp(c, 8), barTop - h - XemsUi.dp(c, 8));
        layer.addView(frame, fp);
        host.addView(layer, new ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, Math.max(0, barTop)));
        menu = new MenuLayer(host, layer);
        XemsUi.enter(frame);
    }

    private static int locY(View v) {
        int[] p = new int[2];
        v.getLocationInWindow(p);
        return p[1];
    }

    /** The open menu as a layer of the activity: shown until a tap above, a choice or "Меню" again. */
    static final class MenuLayer {
        private final ViewGroup host;
        private final View layer;
        private boolean showing = true;

        MenuLayer(ViewGroup host, View layer) {
            this.host = host;
            this.layer = layer;
        }

        boolean isShowing() {
            return showing && layer.getParent() != null;
        }

        void dismiss() {
            if (!showing) {
                return;
            }
            showing = false;
            try {
                host.removeView(layer);
            } catch (Throwable ignored) {
            }
            menuBox = null;
            menuClosedAt = android.os.SystemClock.uptimeMillis();
        }
    }

    static final class CloseMenu implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            if (menu != null) {
                menu.dismiss();
            }
        }
    }

    private static final int[] PAGE_ICONS = {XemsIcon.BOLT, XemsIcon.PERSON, XemsIcon.GEAR, XemsIcon.GUIDE,
            XemsIcon.PLAN};

    private static int pageTint(int index) {
        switch (index) {
            case 0: return XemsUi.ACCENT;
            case 1: return XemsUi.GO_TEXT;
            case 2: return XemsUi.MUTED;
            case 3: return XemsUi.AMBER;
            default: return XemsUi.ORANGE;
        }
    }

    private static View menuRow(Context c, ViewGroup tab, int id) {
        boolean selected = id == currentPage;
        int index = Math.max(0, Math.min(TAB_COUNT - 1, id - ID_TAB_FIRST));
        CharSequence label = "";
        for (int i = 0; i < tab.getChildCount(); i++) {
            View ch = tab.getChildAt(i);
            if (ch instanceof TextView && !(ch instanceof android.widget.Button)) {
                label = ((TextView) ch).getText();
            }
        }
        int tint = pageTint(index);
        LinearLayout row = XemsUi.horizontal(c);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(XemsUi.dp(c, 10), 0, XemsUi.dp(c, 12), 0);
        row.setBackground(frame(c, tint, selected, 12));
        row.setClickable(true);
        row.setOnClickListener(new PageClick(id));

        // Same look as the module tiles: glyph in a tinted disc, solid when active.
        View icon = new View(c);
        GradientDrawable disc = new GradientDrawable();
        disc.setShape(GradientDrawable.OVAL);
        disc.setColor(selected ? tint : XemsUi.alpha(tint, 0x2E));
        XemsIcon glyph = new XemsIcon(PAGE_ICONS[index], selected ? XemsUi.ON_ACCENT : tint);
        android.graphics.drawable.LayerDrawable layers = new android.graphics.drawable.LayerDrawable(
                new Drawable[] {disc, glyph});
        int inset = XemsUi.dp(c, 8);
        layers.setLayerInset(1, inset, inset, inset, inset);
        icon.setBackground(layers);
        row.addView(icon, new LinearLayout.LayoutParams(XemsUi.dp(c, 36), XemsUi.dp(c, 36)));

        TextView t = XemsUi.text(c, String.valueOf(label), 15,
                selected ? XemsUi.TEXT : XemsUi.MUTED, selected);
        LinearLayout.LayoutParams tp = new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        tp.leftMargin = XemsUi.dp(c, 14);
        row.addView(t, tp);
        return row;
    }

    /** A menu row for a section of ours (not a vendor tab): same look as the page rows. */
    private static View extraRow(Context c, int glyphType, String label, int tint, View.OnClickListener click) {
        LinearLayout row = XemsUi.horizontal(c);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(XemsUi.dp(c, 10), 0, XemsUi.dp(c, 12), 0);
        row.setBackground(frame(c, tint, false, 12));
        row.setClickable(true);
        row.setOnClickListener(click);
        View icon = new View(c);
        GradientDrawable disc = new GradientDrawable();
        disc.setShape(GradientDrawable.OVAL);
        disc.setColor(XemsUi.alpha(tint, 0x2E));
        XemsIcon glyph = new XemsIcon(glyphType, tint);
        android.graphics.drawable.LayerDrawable layers = new android.graphics.drawable.LayerDrawable(
                new Drawable[] {disc, glyph});
        int inset = XemsUi.dp(c, 8);
        layers.setLayerInset(1, inset, inset, inset, inset);
        icon.setBackground(layers);
        row.addView(icon, new LinearLayout.LayoutParams(XemsUi.dp(c, 36), XemsUi.dp(c, 36)));
        TextView t = XemsUi.text(c, label, 15, XemsUi.MUTED, false);
        LinearLayout.LayoutParams tp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        tp.leftMargin = XemsUi.dp(c, 14);
        row.addView(t, tp);
        return row;
    }

    /** A mode of the bar as a menu row: its glyph in a tinted disc, its name, its live status. */
    private static View moduleRow(Context c, int module) {
        Tile t = tiles[module];
        LinearLayout row = XemsUi.horizontal(c);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(XemsUi.dp(c, 10), 0, XemsUi.dp(c, 12), 0);
        int tint = modTint(module);
        row.setBackground(frame(c, tint, false, 12));
        row.setClickable(true);
        row.setOnClickListener(new ModuleClick(module));
        TextView icon = XemsUi.text(c, modGlyph(module), 13, tint, true);
        icon.setGravity(Gravity.CENTER);
        GradientDrawable disc = new GradientDrawable();
        disc.setShape(GradientDrawable.OVAL);
        disc.setColor(XemsUi.alpha(tint, 0x2E));
        icon.setBackground(disc);
        row.addView(icon, new LinearLayout.LayoutParams(XemsUi.dp(c, 36), XemsUi.dp(c, 36)));
        LinearLayout texts = XemsUi.vertical(c);
        TextView name = XemsUi.text(c, modLabel(module), 15, XemsUi.MUTED, false);
        name.setSingleLine(true);
        texts.addView(name);
        CharSequence st = t != null ? t.status.getText() : null;
        if (st != null && st.length() > 0) {
            TextView s2 = XemsUi.text(c, String.valueOf(st), 11, XemsUi.HINT, false);
            s2.setSingleLine(true);
            s2.setEllipsize(TextUtils.TruncateAt.END);
            texts.addView(s2);
        }
        LinearLayout.LayoutParams tp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        tp.leftMargin = XemsUi.dp(c, 14);
        row.addView(texts, tp);
        return row;
    }

    static final class ModuleClick implements View.OnClickListener {
        private final int module;

        ModuleClick(int module) {
            this.module = module;
        }

        @Override
        public void onClick(View v) {
            if (menu != null) {
                menu.dismiss();
            }
            openModule(v, module);
        }
    }

    static final class WorkoutsClick implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            if (menu != null) {
                menu.dismiss();
            }
            Activity a = com.isaigu.gymapp.ai.AiSession.activityOf(v);
            if (a != null) {
                com.isaigu.gymapp.ai.WorkoutsUi.open(a);
            }
        }
    }

    static final class BluetensClick implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            if (menu != null) {
                menu.dismiss();
            }
            Activity a = com.isaigu.gymapp.ai.AiSession.activityOf(v);
            if (a != null) {
                com.isaigu.gymapp.wearable.bluetens.BluetensScreen.open(a);
            }
        }
    }

    static final class MastogoClick implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            if (menu != null) {
                menu.dismiss();
            }
            Activity a = com.isaigu.gymapp.ai.AiSession.activityOf(v);
            if (a != null) {
                com.isaigu.gymapp.wearable.mastogo.MastogoScreen.open(a);
            }
        }
    }

    static final class DeepWaveClick implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            if (menu != null) {
                menu.dismiss();
            }
            Activity a = com.isaigu.gymapp.ai.AiSession.activityOf(v);
            if (a != null) {
                com.isaigu.gymapp.bodytech.DwScreen.open(a);
            }
        }
    }

    /** Opens the training page (client list → quick start). */
    public static void goTraining() {
        try {
            goPage(ID_TAB_FIRST);
        } catch (Throwable t) {
            XemsGuard.report("XemsNav.goTraining", t);
        }
    }

    /** Opens the client list (the scale, the body analysis) — the studio's tablet behind Deep Wave. */
    public static void goClients() {
        try {
            goPage(ID_TAB_FIRST + 1);
        } catch (Throwable t) {
            XemsGuard.report("XemsNav.goClients", t);
        }
    }

    private static void goPage(int id) {
        if (menu != null) {
            menu.dismiss();
        }
        View tab = mainRoot != null ? mainRoot.findViewById(id) : null;
        if (tab != null) {
            tab.performClick();
        }
    }

    // ================================================================ modules

    private static void openModule(View from, int module) {
        if (mainRoot == null) {
            return;
        }
        XemsUi.haptic(from);
        if (!unlocked(module)) {
            // locked: what it is and what it gives, with "Абонирай се"
            showInfo(module);
            return;
        }
        if (module == M_VR) {
            clickModule(module);                       // a settings sheet: opens over any page
            return;
        }
        if (currentPage != ID_TAB_FIRST) {
            // Modules live on the training page: switch there first, then open.
            goPage(ID_TAB_FIRST);
            handler.postDelayed(new OpenLater(module), 350);
            return;
        }
        clickModule(module);
    }

    /** The module's info sheet; when unlocked, its "Отвори" opens the module. */
    static void showInfo(int module) {
        if (mainRoot == null) {
            return;
        }
        android.app.Activity a = AiSession.activityOf(mainRoot);
        String id = module == M_VR ? XemsModuleInfo.VR : licenseId(module);
        XemsModuleInfo.show(a, id, unlocked(module) ? new OpenFromInfo(module) : null);
    }

    /** The training page is on screen (the automatic mode's hint card shows only there). */
    public static boolean isTrainingPage() {
        return currentPage == ID_TAB_FIRST;
    }

    static void clickModule(int module) {
        if (module == M_VR) {
            com.isaigu.gymapp.wearable.vr.VrPanel.open(AiSession.activityOf(mainRoot));
            refreshTiles();
            return;
        }
        if (module == M_AUTO) {
            android.app.Activity a = AiSession.activityOf(mainRoot);
            if (a != null) {
                com.isaigu.gymapp.ai.AutoUi.open(a);
            }
            refreshTiles();
            return;
        }
        View target = findModuleButton(module);
        if (target != null) {
            target.performClick();
        }
        refreshTiles();
    }

    private static View findModuleButton(int module) {
        if (mainRoot == null) {
            return null;
        }
        switch (module) {
            case M_TIMER:
                return mainRoot.findViewById(ID_TIMER);
            case M_MUSIC:
                return mainRoot.findViewById(ID_MUSIC);
            case M_PULSE:
                return mainRoot.findViewById(ID_HEART);
            default:
                return mainRoot.findViewWithTag(AI_TAG);
        }
    }

    /** Hide the module buttons in the right sidebar and collapse the spacers around them. */
    private static void hideSidebarModules(View panelRoot) {
        View root = panelRoot != null ? panelRoot : mainRoot;
        if (root == null) {
            return;
        }
        View side = root.findViewById(ID_RIGHT_LAYOUT);
        if (!(side instanceof ViewGroup)) {
            return;
        }
        ViewGroup sb = (ViewGroup) side;
        hide(sb.findViewById(ID_TIMER));
        hide(sb.findViewById(ID_MUSIC));
        hide(sb.findViewById(ID_HEART));
        hide(sb.findViewWithTag(AI_TAG));
        // Keep one spacer between visible buttons; drop the extra ones left by the modules.
        boolean prevSpacer = false;
        for (int i = 0; i < sb.getChildCount(); i++) {
            View ch = sb.getChildAt(i);
            if (ch.getVisibility() == View.GONE) {
                continue;
            }
            boolean spacer = ch.getClass() == View.class;
            if (spacer && prevSpacer) {
                ch.setVisibility(View.GONE);
                continue;
            }
            prevSpacer = spacer;
        }
    }

    private static void hide(View v) {
        if (v != null && v.getVisibility() != View.GONE) {
            v.setVisibility(View.GONE);
        }
    }

    // ================================================================ live status

    private static void refreshTiles() {
        for (Tile t : tiles) {
            if (t != null) {
                refreshTile(t);
            }
        }
    }

    /** A tile's module may be used: VR has no licence, the rest need theirs. */
    static boolean unlocked(int module) {
        return module == M_VR || XemsLicense.has(licenseId(module));
    }

    /**
     * A Quest headset linked (VrDrive): the first time ever, the "VR" tile moves from the menu to the bar
     * (derive, don't ask) — if the bar has room and the trainer has not placed it themselves.
     */
    public static void onVrLinked() {
        try {
            if (mainRoot == null) {
                return;
            }
            Context c = mainRoot.getContext();
            android.content.SharedPreferences p = prefs(c);
            if (p.getBoolean("vr_auto", false)) {
                return;
            }
            p.edit().putBoolean("vr_auto", true).apply();
            List<String> bar = barKeys(c);
            String k = "mod:" + M_VR;
            if (!bar.contains(k) && bar.size() < BAR_MAX) {
                drop(c, k, true, bar.size());
            }
        } catch (Throwable t) {
            XemsGuard.report("XemsNav.vr", t);
        }
    }

    /** Licence module id of a tile. */
    static String licenseId(int module) {
        switch (module) {
            case M_TIMER:
                return XemsLicense.TIMER;
            case M_MUSIC:
                return XemsLicense.MUSIC;
            case M_PULSE:
                return XemsLicense.PULSE;
            case M_AUTO:
                return XemsLicense.AUTO;
            default:
                return XemsLicense.AI;
        }
    }

    /** Licence changed (Settings): redraw the tiles. */
    public static void onLicenseChanged() {
        try {
            for (Tile t : tiles) {
                if (t != null) {
                    t.lastState = -1;
                    t.lastText = null;
                }
            }
            refreshTiles();
        } catch (Throwable t) {
            XemsGuard.report("XemsNav.license", t);
        }
    }

    /** state: 0 off, 1 active, 2 paused / preparing, 3 locked (no licence). */
    private static void refreshTile(Tile t) {
        int state = 0;
        String text = tr("Изключен", "Off");
        if (!unlocked(t.module)) {
            state = 3;
            text = tr("🔒 Няма достъп", "🔒 No access");
        } else switch (t.module) {
            case M_TIMER:
                if (IntervalTimerHelper.isCounting()) {
                    state = 1;
                    text = tr("● Отброява", "● Counting");
                } else if (IntervalTimerHelper.isArmed()) {
                    state = 2;
                    text = tr("Готов", "Ready");
                } else {
                    text = tr("Натисни за настройка", "Tap to set up");
                }
                break;
            case M_MUSIC:
                if (MusicSync.isRunning() && MusicSync.isPlayerMode()) {
                    if (MusicSync.isPlaybackPaused()) {
                        state = 2;
                        text = tr("Пауза", "Paused");
                    } else {
                        state = 1;
                        text = tr("▶ Свири", "▶ Playing");
                    }
                } else {
                    text = tr("Спряна", "Stopped");
                }
                break;
            case M_PULSE:
                if (NotifyWearableBridge.isListeningActive()) {
                    int hr = NotifyWearableBridge.getLastHeartRate();
                    if (hr > 0) {
                        state = 1;
                        text = "♥ " + hr + " bpm";
                    } else {
                        state = 2;
                        text = tr("Свързване…", "Connecting…");
                    }
                } else {
                    text = tr("Гривната не слуша", "Band idle");
                }
                break;
            case M_VR:
                state = com.isaigu.gymapp.wearable.vr.VrPanel.tileState();
                text = com.isaigu.gymapp.wearable.vr.VrPanel.status();
                break;
            case M_AUTO:
                if (com.isaigu.gymapp.ai.MapRunner.isRunning() && !com.isaigu.gymapp.ai.MapRunner.isAi()) {
                    state = 1;                         // a program from "Програми" runs in the automatic mode
                    text = com.isaigu.gymapp.ai.MapRunner.name();
                    break;
                }
                if (com.isaigu.gymapp.ai.AutoSession.aiMode || com.isaigu.gymapp.ai.MapRunner.isAi()) {
                    state = 0;                         // the AI training runs on Auto's engine: its own tile lights
                    text = tr("Готови програми", "Ready programs");
                    break;
                }
                com.isaigu.gymapp.ai.AutoSession.Stage as = com.isaigu.gymapp.ai.AutoSession.getStage();
                state = as == com.isaigu.gymapp.ai.AutoSession.Stage.RUNNING ? 1
                        : as == com.isaigu.gymapp.ai.AutoSession.Stage.IDLE ? 0 : 2;
                text = com.isaigu.gymapp.ai.AutoUi.status();
                break;
            default:
                if (com.isaigu.gymapp.ai.MapRunner.isAi()) {
                    state = 1;                         // the AI's own workout: the AI tab, not Auto (1.1.547)
                    text = "✦ " + com.isaigu.gymapp.ai.MapRunner.name();
                    break;
                }
                if (com.isaigu.gymapp.ai.AutoSession.aiMode) {
                    com.isaigu.gymapp.ai.AutoSession.Stage ai = com.isaigu.gymapp.ai.AutoSession.getStage();
                    state = ai == com.isaigu.gymapp.ai.AutoSession.Stage.RUNNING ? 1 : 2;
                    text = ai == com.isaigu.gymapp.ai.AutoSession.Stage.RUNNING ? com.isaigu.gymapp.ai.AutoUi.status()
                            : tr("Подготовка", "Setting up");
                    break;
                }
                AiSession.Stage st = AiSession.getStage();
                if (st == AiSession.Stage.RUNNING) {
                    state = 1;
                    text = String.format(Locale.US, "● %.0f kcal", AiSession.getKcal());
                } else if (st != null && st != AiSession.Stage.IDLE) {
                    state = 2;
                    text = tr("Подготовка", "Setting up");
                } else {
                    text = tr("AI тренировка", "AI training");
                }
                break;
        }
        if (state != t.lastState) {
            t.lastState = state;
            styleTile(t, state);
        }
        if (!text.equals(t.lastText)) {
            t.lastText = text;
            t.status.setText(text);
        }
    }

    private static void styleTile(Tile t, int state) {
        Context c = t.root.getContext();
        t.root.setAlpha(state == 3 ? 0.5f : 1f);
        if (state == 3) {
            state = 0;
        }
        float r = XemsUi.dp(c, 16);
        int accent = state == 2 ? XemsUi.AMBER : t.tint;
        int fill = state == 0 ? XemsUi.SURFACE : XemsUi.mix(XemsUi.SURFACE, accent, 0.16f);
        int stroke = state == 0 ? XemsUi.STROKE : accent;
        t.root.setBackground(XemsUi.ripple(XemsUi.rounded(fill, r, stroke,
                XemsUi.dp(c, state == 0 ? 1 : 2)), accent, r));

        GradientDrawable disc = new GradientDrawable();
        disc.setShape(GradientDrawable.OVAL);
        disc.setColor(state == 1 ? t.tint : XemsUi.alpha(t.tint, 0x33));
        t.icon.setBackground(disc);
        t.icon.setTextColor(state == 1 ? XemsUi.ON_ACCENT : t.tint);
        t.status.setTextColor(state == 0 ? XemsUi.MUTED : accent);
        t.status.setTypeface(Typeface.DEFAULT, state == 0 ? Typeface.NORMAL : Typeface.BOLD);
    }

    private static void startTicking() {
        if (!ticking) {
            ticking = true;
            handler.post(tick);
        }
    }

    private static void stopTicking() {
        ticking = false;
        handler.removeCallbacks(tick);
    }

    static String tr(String bg, String en) {
        try {
            return XemsLang.tr(bg, en);
        } catch (Throwable t) {
            return bg;
        }
    }

    // ================================================================ listeners

    static final class Tick implements Runnable {
        @Override
        public void run() {
            if (!ticking) {
                return;
            }
            try {
                refreshTiles();
                if (currentPage == ID_TAB_FIRST) {
                    hideSidebarModules(null);
                    XemsPanel.refresh();
                    com.isaigu.gymapp.ai.FocusBoard.tick();
                }
            } catch (Throwable t) {
                XemsGuard.report("XemsNav.tick", t);
            }
            handler.postDelayed(this, 1000);
        }
    }

    static final class BarAttach implements View.OnAttachStateChangeListener {
        @Override
        public void onViewAttachedToWindow(View v) {
            startTicking();
        }

        @Override
        public void onViewDetachedFromWindow(View v) {
            stopTicking();
            if (menu != null && menu.isShowing()) {
                try {
                    menu.dismiss();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    static final class TileClick implements View.OnClickListener {
        private final int module;

        TileClick(int module) {
            this.module = module;
        }

        @Override
        public void onClick(View v) {
            try {
                openModule(v, module);
            } catch (Throwable t) {
                XemsGuard.report("XemsNav.module", t);
            }
        }
    }

    static final class InfoClick implements View.OnClickListener {
        private final int module;

        InfoClick(int module) {
            this.module = module;
        }

        @Override
        public void onClick(View v) {
            try {
                XemsUi.haptic(v);
                showInfo(module);
            } catch (Throwable t) {
                XemsGuard.report("XemsNav.info", t);
            }
        }
    }

    static final class OpenFromInfo implements Runnable {
        private final int module;

        OpenFromInfo(int module) {
            this.module = module;
        }

        @Override
        public void run() {
            Tile t = tiles[module];
            View from = t != null ? t.root : mainRoot;    // the mode may live in the menu, not on the bar
            if (from != null) {
                openModule(from, module);
            }
        }
    }

    static final class OpenLater implements Runnable {
        private final int module;

        OpenLater(int module) {
            this.module = module;
        }

        @Override
        public void run() {
            try {
                clickModule(module);
            } catch (Throwable t) {
                XemsGuard.report("XemsNav.openLater", t);
            }
        }
    }

    static final class MenuClick implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            try {
                XemsUi.haptic(v);
                showMenu(v);
            } catch (Throwable t) {
                XemsGuard.report("XemsNav.menu", t);
            }
        }
    }

    static final class PageClick implements View.OnClickListener {
        private final int id;

        PageClick(int id) {
            this.id = id;
        }

        @Override
        public void onClick(View v) {
            try {
                goPage(id);
            } catch (Throwable t) {
                XemsGuard.report("XemsNav.page", t);
            }
        }
    }
}
