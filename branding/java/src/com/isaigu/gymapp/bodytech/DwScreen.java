package com.isaigu.gymapp.bodytech;

import android.app.Activity;
import android.app.Dialog;
import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.isaigu.gymapp.bean.Gender;
import com.isaigu.gymapp.bean.TrainUser;
import com.isaigu.gymapp.mgr.DataMgr;
import com.isaigu.gymapp.widget.XemsFullscreen;
import com.isaigu.gymapp.widget.XemsGuard;
import com.isaigu.gymapp.widget.XemsUi;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/**
 * Deep Wave (owner, 2026-12-15 — docs/xems-deep-wave.md): its own full-screen page, menu ☰ → "Deep Wave", for the
 * passive Aussie procedures of a bodytech suit on the abdomen, glutes and thighs. One thing at a time, landscape:
 * <ol>
 * <li><b>Клиент</b> — the client tiles (those in a course first, with where they are), one-tap letters, a guest;</li>
 * <li><b>Цел</b> — eight programs as cards (the result first), the figure previews the chosen one's rhythm and the
 * strip shows its phases; ⓘ = how it works and what is proven;</li>
 * <li><b>Зони и старт</b> — the zones on the figure / three cards, the one safety question merged into the start
 * ("✓ Няма противопоказания · Старт"), after a birth when and how;</li>
 * <li><b>Работа</b> — the figure lit live, the ring with the time left over the phases, each zone's level with
 * − / + (remembered for the client per phase kind), the pelvic cue СТЕГНИ / ОТПУСНИ;</li>
 * <li><b>Готово</b> — the session in the course, the next good time, the levels reached.</li>
 * </ol>
 * The brand: navy, cyan, magenta (DwArt.Theme), the owner's vector logo. ✕ while it runs only hides the page (the
 * menu brings it back); otherwise it stops.
 */
public final class DwScreen {
    static final int CLIENT = 0, GOAL = 1, ZONES = 2, RUN = 3, DONE = 4;
    static final long TICK_MS = 500L;
    private static DwScreen current;

    /** Menu → "Deep Wave". A running session's page is brought back. */
    public static void open(Activity a) {
        try {
            DwScreen c = current;
            if (c != null && !c.closed) {
                c.reshow(a);
                return;
            }
            BtSettings.load(a);
            current = new DwScreen(a);
            current.show();
            if (com.isaigu.gymapp.widget.XemsDwMode.focused(a)) {
                // the studio's Deep Wave tablet: bring in the studio's clients here: bring in the studio's clients here
                try {
                    Class.forName("com.isaigu.gymapp.widget.XemsClientSync").getMethod("poke").invoke(null);
                } catch (Throwable ignored) {
                }
            }
        } catch (Throwable t) {
            XemsGuard.report("DwScreen.open", t);
        }
    }

    /** The studio's Deep Wave tablet (admin: «Само Deep Wave»), not in the owner's service. */
    boolean kiosk() {
        return com.isaigu.gymapp.widget.XemsDwMode.only(a);
    }

    /** The Deep Wave tablet of a studio, kiosk or the studio's (Клиенти · Deep Wave · Настройки). */
    boolean focused() {
        return com.isaigu.gymapp.widget.XemsDwMode.focused(a);
    }

    /** A Deep Wave session runs (or is paused) — the menu row says so. */
    public static boolean running() {
        DwScreen c = current;
        return c != null && !c.closed && (c.run.state == DwRun.RUN || c.run.state == DwRun.PAUSE);
    }

    Activity a;
    final DwArt.Theme th;
    final DwStore store;
    final DwRun run;
    final Handler main = new Handler(Looper.getMainLooper());
    final Tick tick = new Tick(this);
    Dialog d;
    boolean closed;
    boolean hiding;
    int step = CLIENT;

    // the client
    long uid;
    String who = "";
    boolean female = true;
    /** The client's age in years (−1 = unknown: a guest, no birth date) — picks the 40+ form of a program. */
    int age = -1;
    /** The guest's sex (the guest buttons). */
    boolean guestFemale = true;
    boolean chosen;
    String letter;
    List<TrainUser> users = new ArrayList<TrainUser>();
    DwModel.Program prog;
    boolean contraHit;
    // the suit
    String mac;
    boolean training;

    // views
    LinearLayout header;
    LinearLayout steps;
    DwArt.Rhythm rhythm;
    FrameLayout content;
    LinearLayout footer;
    TextView suitChip;
    TextView clientChip;
    TextView hint;
    DwArt.Body body;
    DwArt.Ring ring;
    DwArt.Strip strip;
    TextView tvLeft;
    TextView tvTotal;
    TextView tvPhase;
    TextView tvSpec;
    TextView tvFeel;
    /** The live words of the phase: who works now and what comes next (moved from the graph, owner 1.1.693). */
    TextView tvNow;
    TextView tvCue;
    final TextView[] tvLevel = new TextView[DwModel.ZONES];
    final DwArt.Meter[] meter = new DwArt.Meter[DwModel.ZONES];
    final LinearLayout[] zoneCard = new LinearLayout[DwModel.ZONES];
    final View[] zoneBtns = new View[DwModel.ZONES];
    final TextView[] zoneSub = new TextView[DwModel.ZONES];
    final int[] shownOn = new int[DwModel.ZONES];
    TextView pauseBtn;
    TextView stopBtn;
    int shownState = -1;
    int shownCur = -2;
    long stopArmed;

    DwScreen(Activity a) {
        this.a = a;
        XemsUi.init(a);
        th = new DwArt.Theme(true);   // Deep Wave is always dark (owner, 1.1.651: no light theme)
        store = new DwStore(a);
        run = new DwRun(store, new Refresh(this));
    }

    int dp(float v) {
        return XemsUi.dp(a, v);
    }

    // ================================================================ the page

    void show() {
        d = new Dialog(a, android.R.style.Theme_Black_NoTitleBar_Fullscreen);
        d.requestWindowFeature(Window.FEATURE_NO_TITLE);
        FrameLayout root = new FrameLayout(a);
        root.addView(new DwArt.Backdrop(a, th), new FrameLayout.LayoutParams(-1, -1));
        LinearLayout page = XemsUi.vertical(a);
        page.setPadding(dp(26), dp(14), dp(26), dp(14));
        header = XemsUi.horizontal(a);
        header.setGravity(Gravity.CENTER_VERTICAL);
        page.addView(header, new LinearLayout.LayoutParams(-1, dp(60)));
        content = new FrameLayout(a);
        LinearLayout.LayoutParams cp = new LinearLayout.LayoutParams(-1, 0, 1f);
        cp.topMargin = dp(10);
        cp.bottomMargin = dp(10);
        page.addView(content, cp);
        footer = XemsUi.horizontal(a);
        footer.setGravity(Gravity.CENTER_VERTICAL);
        page.addView(footer, new LinearLayout.LayoutParams(-1, dp(64)));
        root.addView(page, new FrameLayout.LayoutParams(-1, -1));
        d.setContentView(root);
        Window w = d.getWindow();
        if (w != null) {
            w.setBackgroundDrawable(new ColorDrawable(th.bgTop));
            w.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        }
        d.setCancelable(false);
        d.setOnKeyListener(new BackKey(this));
        d.setOnDismissListener(new Dismiss(this));
        buildHeader();
        go(step);
        XemsFullscreen.showDialog(d);
        main.removeCallbacks(tick);
        main.post(tick);
    }

    void reshow(Activity act) {
        try {
            if (d != null && d.isShowing()) return;
            if (act != null) a = act;
            show();
        } catch (Throwable t) {
            XemsGuard.report("DwScreen.reshow", t);
        }
    }

    /** Hide the page, the session goes on (the menu brings it back). */
    void hide() {
        hiding = true;
        main.removeCallbacks(tick);
        try {
            // the dismiss callback comes later, from the queue: our own hide must not read as "closed"
            if (d != null) {
                d.setOnDismissListener(null);
                d.dismiss();
            }
        } catch (Throwable ignored) {
        }
        hiding = false;
    }

    void close() {
        closed = true;
        try {
            run.stop();
        } catch (Throwable t) {
            XemsGuard.report("DwScreen.stop", t);
        }
        hide();
        if (current == this) current = null;
    }

    void closeTapped() {
        boolean live = step == RUN && (run.state == DwRun.RUN || run.state == DwRun.PAUSE);
        if (kiosk()) {
            // nothing behind Deep Wave on this tablet: never closed — a finished page goes back to the first step
            if (!live && step != CLIENT && step != GOAL) go(CLIENT);
            return;
        }
        if (live) {
            hide();
            return;
        }
        close();
        // the studio's tablet: behind Deep Wave is its client list (owner, 1.1.685)
        if (com.isaigu.gymapp.widget.XemsDwMode.studio(a)) com.isaigu.gymapp.widget.XemsNav.goClients();
    }

    /** The owner held the logo {@link LogoHold#MS}: the whole app until it restarts (setup, settings). */
    void service() {
        if (step == RUN && (run.state == DwRun.RUN || run.state == DwRun.PAUSE)) return;
        com.isaigu.gymapp.widget.XemsDwMode.service = true;
        try {
            android.widget.Toast.makeText(a, "Сервизен режим — цялото приложение до рестарт", android.widget.Toast.LENGTH_LONG).show();
        } catch (Throwable ignored) {
        }
        Runnable r = com.isaigu.gymapp.widget.XemsDwMode.onChange;
        if (r != null) main.post(r);
        close();
    }

    /** After «Към Тренировка» on the Deep Wave tablet: the page comes back once a suit is connected. */
    void watchSuit() {
        main.removeCallbacks(suitWatch);
        suitWatch.left = SuitWatch.TRIES;
        main.postDelayed(suitWatch, SuitWatch.EVERY_MS);
    }

    final SuitWatch suitWatch = new SuitWatch(this);

    static final class SuitWatch implements Runnable {
        static final long EVERY_MS = 1000L;
        static final int TRIES = 15 * 60;       // a quarter of an hour, then the Deep Wave tile brings it back
        final DwScreen s;
        int left;

        SuitWatch(DwScreen s) {
            this.s = s;
        }

        @Override
        public void run() {
            if (s.closed || !s.focused() || (s.d != null && s.d.isShowing()) || --left < 0) return;
            if (BtBridge.connectedMac(null, null) != null) {
                s.main.postDelayed(new Reshow(s), 1500L);       // the row settles first (the program written)
                return;
            }
            s.main.postDelayed(this, EVERY_MS);
        }
    }

    static final class Reshow implements Runnable {
        final DwScreen s;

        Reshow(DwScreen s) {
            this.s = s;
        }

        @Override
        public void run() {
            if (!s.closed && s.focused()) s.reshow(s.a);
        }
    }

    /** A finger held on the logo for 5 s: the owner's way out of the Deep Wave tablet's mode. */
    static final class LogoHold implements View.OnTouchListener, Runnable {
        static final long MS = 5000L;
        final DwScreen s;

        LogoHold(DwScreen s) {
            this.s = s;
        }

        @Override
        public boolean onTouch(View v, android.view.MotionEvent e) {
            int act = e.getActionMasked();
            if (act == android.view.MotionEvent.ACTION_DOWN) {
                s.main.postDelayed(this, MS);
            } else if (act == android.view.MotionEvent.ACTION_UP || act == android.view.MotionEvent.ACTION_CANCEL) {
                s.main.removeCallbacks(this);
            }
            return true;
        }

        @Override
        public void run() {
            s.service();
        }
    }

    // ================================================================ header

    void buildHeader() {
        header.removeAllViews();
        DwArt.Logo logo = new DwArt.Logo(a, th.letters, false, false);
        if (kiosk()) logo.setOnTouchListener(new LogoHold(this));
        header.addView(logo, new LinearLayout.LayoutParams(dp(176), dp(46)));
        View bar = new View(a);
        bar.setBackgroundColor(th.stroke);
        LinearLayout.LayoutParams bl = new LinearLayout.LayoutParams(dp(1), dp(30));
        bl.leftMargin = dp(18);
        bl.rightMargin = dp(18);
        header.addView(bar, bl);
        steps = XemsUi.horizontal(a);
        steps.setGravity(Gravity.CENTER_VERTICAL);
        header.addView(steps, new LinearLayout.LayoutParams(-2, -1));
        header.addView(new View(a), new LinearLayout.LayoutParams(0, 1, 1f));
        clientChip = chip("", th.text, true);
        clientChip.setOnClickListener(new Click(this, A_STEP, CLIENT));
        header.addView(clientChip, chipLp());
        suitChip = chip("", th.muted, false);
        suitChip.setOnClickListener(new Click(this, A_DEVICES, 0));     // the devices near (owner, 1.1.687)
        header.addView(suitChip, chipLp());
        TextView info = round("i");
        info.setOnClickListener(new Click(this, A_INFO, 0));
        LinearLayout.LayoutParams il = new LinearLayout.LayoutParams(dp(44), dp(44));
        il.leftMargin = dp(12);
        header.addView(info, il);
        if (!kiosk()) {          // the Deep Wave tablet: nothing to go back to
            TextView x = round("✕");
            x.setOnClickListener(new Click(this, A_CLOSE, 0));
            LinearLayout.LayoutParams xl = new LinearLayout.LayoutParams(dp(44), dp(44));
            xl.leftMargin = dp(8);
            header.addView(x, xl);
        }
        updateHeader();
    }

    LinearLayout.LayoutParams chipLp() {
        LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(-2, dp(40));
        l.leftMargin = dp(10);
        return l;
    }

    TextView chip(String s, int color, boolean bold) {
        TextView t = XemsUi.text(a, s, 14, color, bold);
        t.setGravity(Gravity.CENTER_VERTICAL);
        t.setPadding(dp(16), 0, dp(16), 0);
        t.setMaxLines(1);
        t.setBackground(XemsUi.rounded(th.card, dp(20), th.stroke, dp(1)));
        return t;
    }

    TextView round(String s) {
        TextView t = XemsUi.text(a, s, 17, th.text, true);
        t.setGravity(Gravity.CENTER);
        t.setBackground(XemsUi.ripple(XemsUi.rounded(th.card, dp(22), th.stroke, dp(1)), th.text, dp(22)));
        XemsUi.pressable(t);
        return t;
    }

    void updateHeader() {
        steps.removeAllViews();
        String[] names = {"Клиент и цел", "Зони и старт"};
        int at = step > ZONES ? 2 : (step >= ZONES ? 1 : 0);
        for (int i = 0; i < 2; i++) {
            boolean on = i == at, done = i < at;
            TextView p = XemsUi.text(a, (done ? "✓  " : (i + 1) + "  ") + names[i], 14,
                    on ? 0xFFFFFFFF : (done ? th.text : th.hint), on || done);
            p.setGravity(Gravity.CENTER);
            p.setPadding(dp(16), 0, dp(16), 0);
            if (on) p.setBackground(XemsUi.rounded(th.card, dp(18), DwArt.alpha(th.text, 0x40), dp(1)));
            if (done && step < RUN) {
                p.setOnClickListener(new Click(this, A_STEP, i == 0 ? GOAL : ZONES));
                XemsUi.pressable(p);
            }
            LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(-2, dp(36));
            if (i > 0) l.leftMargin = dp(6);
            steps.addView(p, l);
        }
        steps.setVisibility(step >= RUN ? View.GONE : View.VISIBLE);
        clientChip.setText(chosen ? "●  " + who : "");
        clientChip.setVisibility(chosen ? View.VISIBLE : View.GONE);
        clientChip.setClickable(step < RUN);
        updateSuit();
    }

    void updateSuit() {
        int[] out = new int[1];
        mac = BtBridge.connectedMac(mac, out);
        training = mac != null && out[0] == 1;
        if (suitChip == null) return;
        if (mac == null) {
            suitChip.setText("○  Свържи устройство");
            suitChip.setTextColor(th.amber);
        } else if (training) {
            suitChip.setText("●  На тренировка");
            suitChip.setTextColor(th.amber);
        } else {
            String tail = mac.length() >= 5 ? mac.substring(mac.length() - 5) : mac;
            suitChip.setText("●  Устройство …" + tail);
            suitChip.setTextColor(th.go);
        }
    }

    // ================================================================ steps

    void go(int st) {
        if (st == CLIENT) st = GOAL;    // one first step: the client and the goal together (owner, 1.1.668)
        step = st;
        updateSuit();
        content.removeAllViews();
        footer.removeAllViews();
        body = null;
        ring = null;
        strip = null;
        rhythm = null;
        tvLeft = tvTotal = tvPhase = tvSpec = tvFeel = tvCue = tvNow = null;
        pauseBtn = stopBtn = null;
        hint = null;
        for (int z = 0; z < DwModel.ZONES; z++) {
            tvLevel[z] = null;
            meter[z] = null;
            zoneCard[z] = null;
        }
        View v;
        switch (st) {
            case GOAL: v = buildGoal(); break;
            case ZONES: v = buildZones(); break;
            case RUN: v = buildRun(); break;
            default: v = buildDone(); break;
        }
        content.addView(v, new FrameLayout.LayoutParams(-1, -1));
        XemsUi.enter(v);
        updateHeader();
        shownState = run.state;
        shownCur = run.cur;
        if (st == RUN) updateRun();
    }

    TextView title(String s) {
        return XemsUi.text(a, s, 24, th.text, true);
    }

    TextView sub(String s) {
        TextView t = XemsUi.text(a, s, 14, th.muted, false);
        t.setLineSpacing(0, 1.15f);
        return t;
    }

    TextView hintView() {
        hint = XemsUi.text(a, "", 14, th.muted, false);
        hint.setMaxLines(2);
        hint.setEllipsize(TextUtils.TruncateAt.END);
        hint.setGravity(Gravity.CENTER_VERTICAL);
        footer.addView(hint, new LinearLayout.LayoutParams(0, -1, 1f));
        return hint;
    }

    void addButton(TextView b) {
        LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(-2, dp(56));
        l.leftMargin = dp(12);
        footer.addView(b, l);
    }

    // ------------------------------------------------------------------ 1. client

    /**
     * The client row of the first step (owner, 1.1.668: a list of clients over most of the screen was absurd):
     * one line — the guests, the few clients of the moment (in a Deep Wave course first, then by name) and
     * „Всички клиенти“, which opens the whole list in a sheet.
     */
    View clientRow() {
        users = allUsers();
        HorizontalScrollView hs = new HorizontalScrollView(a);
        hs.setHorizontalScrollBarEnabled(false);
        hs.setOverScrollMode(View.OVER_SCROLL_NEVER);
        LinearLayout r = XemsUi.horizontal(a);
        r.setGravity(Gravity.CENTER_VERTICAL);
        hs.addView(r);
        r.addView(personChip(null, "Гост · жена", chosen && uid == 0 && guestFemale, new Click(this, A_GUEST, 0)));
        r.addView(personChip(null, "Гост · мъж", chosen && uid == 0 && !guestFemale, new Click(this, A_GUEST, 1)));
        List<Integer> few = new ArrayList<Integer>();
        for (int i = 0; i < users.size(); i++) if (store.lastUse(users.get(i).id) > 0) few.add(i);
        Collections.sort(few, new ByUse(this));
        for (int i = 0; i < users.size() && few.size() < SHOWN_CLIENTS; i++) if (!few.contains(i)) few.add(i);
        while (few.size() > SHOWN_CLIENTS) few.remove(few.size() - 1);
        boolean selShown = !chosen || uid == 0;
        for (int i : few) {
            TrainUser u = users.get(i);
            boolean on = chosen && u.id == uid;
            selShown |= on;
            r.addView(personChip(u, name(u), on, new Click(this, A_CLIENT, i)));
        }
        if (!selShown) {           // the chosen client always shows, even when not among the few
            for (int i = 0; i < users.size(); i++) {
                if (users.get(i).id == uid) r.addView(personChip(users.get(i), name(users.get(i)), true,
                        new Click(this, A_CLIENT, i)), 2);
            }
        }
        if (users.size() > few.size()) {
            TextView all = pill("Всички клиенти  ›", false, th.accent);
            all.setOnClickListener(new Click(this, A_CLIENTS, 0));
            r.addView(all, new LinearLayout.LayoutParams(-2, dp(48)));
        }
        return hs;
    }

    static final int SHOWN_CLIENTS = 5;

    /** A person in the client row: avatar (or ♀ / ♂ for a guest) + name; the chosen one in the GO green. */
    View personChip(TrainUser u, String label, boolean on, View.OnClickListener click) {
        LinearLayout t = XemsUi.horizontal(a);
        t.setGravity(Gravity.CENTER_VERTICAL);
        t.setPadding(dp(u != null ? 6 : 16), 0, dp(16), 0);
        t.setBackground(XemsUi.ripple(glass(24, on, th.go), th.text, dp(24)));
        if (u != null) {
            t.addView(new Avatar(a, name(u), u.iconUrl, u.id), new LinearLayout.LayoutParams(dp(36), dp(36)));
        }
        TextView n = XemsUi.text(a, (on ? "✓ " : "") + label, 15, on ? th.text : th.muted, on);
        n.setMaxLines(1);
        n.setEllipsize(TextUtils.TruncateAt.END);
        n.setMaxWidth(dp(150));
        LinearLayout.LayoutParams nl = new LinearLayout.LayoutParams(-2, -2);
        if (u != null) nl.leftMargin = dp(10);
        t.addView(n, nl);
        t.setOnClickListener(click);
        XemsUi.pressable(t);
        LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(-2, dp(48));
        l.rightMargin = dp(8);
        t.setLayoutParams(l);
        return t;
    }

    XemsUi.Shell clientSheet;
    LinearLayout clientList;

    /** Every client, in a sheet: one-tap first letters, those in a Deep Wave course first. */
    void clientsSheet() {
        letter = null;
        XemsUi.Shell sh = XemsUi.shell(a, "Клиенти", "Докосни клиент — Deep Wave помни курса и силата на всяка зона",
                900);
        clientSheet = sh;
        List<String> letters = letters();
        if (letters.size() > 1) {
            HorizontalScrollView hs = new HorizontalScrollView(a);
            hs.setHorizontalScrollBarEnabled(false);
            LinearLayout line = XemsUi.horizontal(a);
            hs.addView(line);
            List<String> all = new ArrayList<String>();
            all.add("Всички");
            all.addAll(letters);
            for (int i = 0; i < all.size(); i++) {
                TextView c = pill(all.get(i), false, th.accent);
                c.setOnClickListener(new Click(this, A_LETTER, i));
                LinearLayout.LayoutParams cl = new LinearLayout.LayoutParams(i == 0 ? -2 : dp(48), dp(44));
                cl.rightMargin = dp(6);
                line.addView(c, cl);
            }
            sh.body.addView(hs, XemsUi.matchWrap(a, 0));
        }
        clientList = XemsUi.vertical(a);
        LinearLayout.LayoutParams ll = new LinearLayout.LayoutParams(-1, -2);
        ll.topMargin = dp(12);
        sh.body.addView(clientList, ll);
        fillClients();
        showSheet(sh);
    }

    List<String> letters() {
        List<String> letters = new ArrayList<String>();
        for (TrainUser u : users) {
            String n = name(u);
            String l = n.length() > 0 ? n.substring(0, 1).toUpperCase(Locale.getDefault()) : "#";
            if (!letters.contains(l)) letters.add(l);
        }
        Collections.sort(letters);
        return letters;
    }

    void fillClients() {
        if (clientList == null) return;
        clientList.removeAllViews();
        List<Integer> inCourse = new ArrayList<Integer>();
        List<Integer> rest = new ArrayList<Integer>();
        for (int i = 0; i < users.size(); i++) {
            TrainUser u = users.get(i);
            if (letter != null && !name(u).toUpperCase(Locale.getDefault()).startsWith(letter)) continue;
            if (store.lastUse(u.id) > 0) inCourse.add(i);
            else rest.add(i);
        }
        Collections.sort(inCourse, new ByUse(this));
        if (!inCourse.isEmpty()) {
            clientList.addView(XemsUi.label(a, "В курс Deep Wave"));
            tiles(clientList, inCourse);
        }
        if (!rest.isEmpty()) {
            TextView l = XemsUi.label(a, inCourse.isEmpty() ? "Клиенти" : "Всички клиенти");
            if (!inCourse.isEmpty()) l.setPadding(0, dp(18), 0, dp(8));
            clientList.addView(l);
            tiles(clientList, rest);
        }
    }

    void tiles(LinearLayout list, List<Integer> idx) {
        LinearLayout line = null;
        for (int k = 0; k < idx.size(); k++) {
            if (k % 3 == 0) {
                line = XemsUi.horizontal(a);
                list.addView(line, XemsUi.matchWrap(a, k == 0 ? 0 : 10));
            }
            TrainUser u = users.get(idx.get(k));
            LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(0, dp(84), 1f);
            if (k % 3 > 0) l.leftMargin = dp(10);
            line.addView(tile(u, idx.get(k)), l);
        }
        if (line != null) {
            for (int k = idx.size() % 3; k > 0 && k < 3; k++) {
                LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(0, dp(84), 1f);
                l.leftMargin = dp(10);
                line.addView(new View(a), l);
            }
        }
    }

    View tile(TrainUser u, int index) {
        boolean on = chosen && u.id == uid;
        LinearLayout t = XemsUi.horizontal(a);
        t.setGravity(Gravity.CENTER_VERTICAL);
        t.setPadding(dp(14), 0, dp(14), 0);
        t.setBackground(XemsUi.ripple(glass(18, on, DwArt.CYAN), th.text, dp(18)));
        t.setOnClickListener(clientSheet != null ? new SheetClick(this, clientSheet, A_CLIENT, index)
                : new Click(this, A_CLIENT, index));
        XemsUi.pressable(t);
        Avatar av = new Avatar(a, name(u), u.iconUrl, u.id);
        t.addView(av, new LinearLayout.LayoutParams(dp(52), dp(52)));
        LinearLayout tx = XemsUi.vertical(a);
        TextView n = XemsUi.text(a, name(u), 16, th.text, true);
        n.setMaxLines(1);
        n.setEllipsize(TextUtils.TruncateAt.END);
        tx.addView(n);
        TextView s = XemsUi.text(a, status(u.id), 13, th.muted, false);
        s.setMaxLines(1);
        s.setEllipsize(TextUtils.TruncateAt.END);
        s.setPadding(0, dp(5), 0, 0);
        tx.addView(s);
        LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(0, -2, 1f);
        tl.leftMargin = dp(12);
        t.addView(tx, tl);
        return t;
    }

    /** "Лифтинг · 4 от 10 · почива до чт" / "Нов в Deep Wave" */
    String status(long id) {
        DwStore.Entry e = store.last(id);
        if (e == null) return "Нов в Deep Wave";
        DwModel.Program p = DwModel.byId(e.prog);
        if (p == null) return "Deep Wave";
        int n = store.count(id, p.id);
        String s = p.tag + " · " + (n >= p.course ? "курсът е завършен" : n + " от " + p.course);
        long ready = store.readyAt(id);
        if (ready > System.currentTimeMillis()) s += " · почива до " + when(ready);
        return s;
    }

    /** The chosen client's name for the machine's log ("" = a guest). */
    String whoName() {
        if (uid == 0 || users == null) return "";
        for (int i = 0; i < users.size(); i++) if (users.get(i).id == uid) return name(users.get(i));
        return "";
    }

    static String name(TrainUser u) {
        String n = u.name;
        if (n == null || n.trim().length() == 0) n = u.nickName;
        if (n == null || n.trim().length() == 0) n = u.username;
        return n == null ? "" : n.trim();
    }

    static List<TrainUser> allUsers() {
        List<TrainUser> out = new ArrayList<TrainUser>();
        try {
            DataMgr dm = DataMgr.getInstance();
            if (dm != null && dm.trainUsers != null) out.addAll(dm.trainUsers);
            // the studio's Deep Wave tablet: its clients only — the tablet's own Demo (id −1) is not one of them
            android.content.Context c = BtBridge.app();
            if (c != null && com.isaigu.gymapp.widget.XemsDwMode.focused(c)) {
                for (int i = out.size() - 1; i >= 0; i--) {
                    if (out.get(i) == null || out.get(i).id < 0) out.remove(i);
                }
            }
        } catch (Throwable ignored) {
        }
        Collections.sort(out, new ByName());
        return out;
    }

    static int ageOf(TrainUser u) {
        try {
            if (u == null || u.birtyday == null || u.birtyday.getTime() <= 0) return -1;
            java.util.Calendar b = java.util.Calendar.getInstance(), n = java.util.Calendar.getInstance();
            b.setTime(u.birtyday);
            int y = n.get(java.util.Calendar.YEAR) - b.get(java.util.Calendar.YEAR);
            if (n.get(java.util.Calendar.DAY_OF_YEAR) < b.get(java.util.Calendar.DAY_OF_YEAR)) y--;
            return y >= 0 && y < 120 ? y : -1;
        } catch (Throwable t) {
            return -1;
        }
    }

    /** «⚖ Измерване»: the scale page for the chosen client; no client (or a guest) → the guest's weigh-in. */
    void scale(View v) {
        try {
            TrainUser u = null;
            if (chosen && uid > 0) {
                for (TrainUser x : allUsers()) if (x != null && x.id == uid) u = x;
            }
            if (u != null) com.isaigu.gymapp.wearable.scale.ScaleScreen.open(a, u);
            else new com.isaigu.gymapp.wearable.scale.GuestWeigh.Open().onClick(v);
        } catch (Throwable t) {
            XemsGuard.report("DwScreen.scale", t);
        }
    }

    void pickClient(TrainUser u) {
        clientSheet = null;
        clientList = null;
        boolean same = chosen && u != null && u.id == uid;
        if (u == null) {
            uid = 0;
            who = guestFemale ? "Гост" : "Гост · мъж";
            female = guestFemale;
            age = -1;
        } else {
            uid = u.id;
            who = name(u);
            female = u.gender != Gender.Male;
            age = ageOf(u);
        }
        chosen = true;
        if (!same) {
            DwModel.Program on = store.ongoing(uid);       // the course in progress wins (derive, don't ask)
            if (on != null) prog = on;
            contraHit = false;
        }
        if (prog != null && !DwModel.fits(prog, female)) prog = null;
        prog = DwModel.forAge(prog, age);
        if (!female) {
            // a man has one procedure, the abdomen (owner, 1.1.651): nothing to choose — straight to its zones
            List<DwModel.Program> men = DwModel.forSex(false);
            if (!men.isEmpty()) {
                prog = men.get(0);
                toZones();
                return;
            }
        }
        go(GOAL);
    }

    // ------------------------------------------------------------------ 2. goal

    View buildGoal() {
        LinearLayout row = XemsUi.horizontal(a);
        LinearLayout left = XemsUi.vertical(a);
        body = new DwArt.Body(a, th);
        body.setSex(female);
        body.setSource(new Preview(this));
        left.addView(body, new LinearLayout.LayoutParams(-1, 0, 1f));
        strip = new DwArt.Strip(a, th);
        fillStrip(strip, prog);
        LinearLayout.LayoutParams sp = new LinearLayout.LayoutParams(-1, dp(40));
        sp.topMargin = dp(8);
        left.addView(strip, sp);
        row.addView(left, new LinearLayout.LayoutParams(0, -1, 0.82f));

        LinearLayout right = XemsUi.vertical(a);
        right.addView(XemsUi.label(a, "За кого"));
        LinearLayout.LayoutParams crl = new LinearLayout.LayoutParams(-1, dp(48));
        crl.topMargin = dp(6);
        crl.bottomMargin = dp(18);
        right.addView(clientRow(), crl);
        right.addView(title("Каква е целта?"));
        TextView s = sub(prog != null ? prog.result : DwModel.forClient(female, age).size() + " програми, по 20–25 минути, клиентът лежи и си почива.");
        s.setPadding(0, dp(4), 0, dp(12));
        right.addView(s);
        List<DwModel.Program> list = new ArrayList<DwModel.Program>();
        list.addAll(DwModel.forClient(female, age));
        LinearLayout grid = XemsUi.vertical(a);
        int rows = (list.size() + 1) / 2;
        for (int r = 0; r < rows; r++) {
            LinearLayout line = XemsUi.horizontal(a);
            for (int c = 0; c < 2; c++) {
                int i = r * 2 + c;
                LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(0, -1, 1f);
                if (c > 0) l.leftMargin = dp(12);
                line.addView(i < list.size() ? programCard(list.get(i)) : new View(a), l);
            }
            LinearLayout.LayoutParams ll = new LinearLayout.LayoutParams(-1, 0, 1f);
            if (r > 0) ll.topMargin = dp(12);
            grid.addView(line, ll);
        }
        right.addView(grid, new LinearLayout.LayoutParams(-1, 0, 1f));
        LinearLayout.LayoutParams rl = new LinearLayout.LayoutParams(0, -1, 1.25f);
        rl.leftMargin = dp(28);
        row.addView(right, rl);

        hintView();
        if (!chosen) {
            hint.setText(prog == null ? "Избери за кого и целта — фигурата показва как работи."
                    : "Избери за кого е процедурата.");
        } else if (prog == null) {
            hint.setText("Докосни цел — фигурата показва как работи. ⓘ на картата: физиологията.");
        } else {
            int n = store.count(uid, prog.id);
            String c = uid > 0 ? (n >= prog.course ? "Поддръжка · " + (n + 1) + "-а процедура"
                    : "Процедура " + (n + 1) + " от " + prog.course) : "Курс " + prog.course + " процедури";
            long ready = store.readyAt(uid);
            if (uid > 0 && ready > System.currentTimeMillis() && prog.motor()) {
                hint.setText(c + " · мускулите почиват до " + when(ready) + " — днес по-добре „Дренаж“");
                hint.setTextColor(th.amber);
            } else {
                hint.setText(c + " · " + prog.minutes + " мин · " + prog.perWeek);
            }
        }
        // from here: the scale for this client (or a guest) and, on the studio's tablet, the client list (owner, 1.1.687)
        if (com.isaigu.gymapp.widget.XemsDwMode.studio(a)) {
            TextView cl = button("Клиенти", B_GHOST);
            cl.setMinWidth(dp(110));
            cl.setOnClickListener(new Click(this, A_CLIENT_PAGE, 0));
            addButton(cl);
        }
        TextView sc = button("⚖  Измерване", B_GHOST);
        sc.setMinWidth(dp(130));
        sc.setOnClickListener(new Click(this, A_SCALE, 0));
        addButton(sc);
        TextView next = button("Зони и старт  ›", B_PRIMARY);
        next.setOnClickListener(new Click(this, A_NEXT, 0));
        enable(next, chosen && prog != null);
        addButton(next);
        return row;
    }

    View programCard(DwModel.Program p) {
        boolean on = prog == p;
        FrameLayout f = new FrameLayout(a);
        LinearLayout c = XemsUi.horizontal(a);
        c.setGravity(Gravity.CENTER_VERTICAL);
        c.setPadding(dp(14), dp(10), dp(14), dp(10));
        c.setBackground(XemsUi.ripple(glass(20, on, p.color), th.text, dp(20)));
        c.setOnClickListener(new Click(this, A_PROG, indexOf(p)));
        XemsUi.pressable(c);
        DwArt.Glyph g = new DwArt.Glyph(a, p.glyph, p.color);
        g.solid = on;
        c.addView(g, new LinearLayout.LayoutParams(dp(54), dp(54)));
        LinearLayout tx = XemsUi.vertical(a);
        LinearLayout top = XemsUi.horizontal(a);
        top.setGravity(Gravity.BOTTOM);
        TextView n = XemsUi.text(a, p.name, 17, th.text, true);
        n.setMaxLines(1);
        n.setEllipsize(TextUtils.TruncateAt.END);
        top.addView(n, new LinearLayout.LayoutParams(0, -2, 1f));
        TextView tag = XemsUi.text(a, p.tag.toUpperCase(Locale.ROOT), 11, DwArt.mix(p.color, th.text, th.dark ? 0.2f : 0f),
                true);
        tag.setLetterSpacing(0.12f);
        tag.setPadding(dp(8), 0, 0, dp(2));
        top.addView(tag);
        tx.addView(top);
        TextView r = XemsUi.text(a, p.result, 13, th.muted, false);
        r.setMaxLines(2);
        r.setEllipsize(TextUtils.TruncateAt.END);
        r.setPadding(0, dp(4), 0, dp(4));
        tx.addView(r);
        String z = "";
        for (int i = 0; i < DwModel.ZONES; i++) {
            if (!p.zones[i]) continue;
            z += (z.length() > 0 ? " · " : "") + DwModel.ZONE[i];
        }
        String line = z + "  ·  " + p.minutes + " мин";
        if (uid > 0) {
            int cnt = store.count(uid, p.id);
            if (cnt > 0) line += "  ·  " + (cnt >= p.course ? "курс ✓" : cnt + "/" + p.course);
        }
        TextView zl = XemsUi.text(a, line, 12, th.hint, false);
        zl.setMaxLines(1);
        zl.setEllipsize(TextUtils.TruncateAt.END);
        tx.addView(zl);
        LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(0, -2, 1f);
        tl.leftMargin = dp(14);
        c.addView(tx, tl);
        f.addView(c, new FrameLayout.LayoutParams(-1, -1));
        if (on) {
            TextView i = XemsUi.text(a, "i", 14, th.text, true);
            i.setGravity(Gravity.CENTER);
            i.setBackground(XemsUi.rounded(th.dark ? 0x33FFFFFF : 0x1A0B2348, dp(15), 0, 0));
            i.setOnClickListener(new Click(this, A_PROG_INFO, indexOf(p)));
            FrameLayout.LayoutParams il = new FrameLayout.LayoutParams(dp(30), dp(30), Gravity.TOP | Gravity.RIGHT);
            il.topMargin = dp(8);
            il.rightMargin = dp(8);
            f.addView(i, il);
            tag.setPadding(dp(8), 0, dp(30), dp(2));
        }
        return f;
    }

    static int indexOf(DwModel.Program p) {
        for (int i = 0; i < DwModel.PROGRAMS.length; i++) if (DwModel.PROGRAMS[i] == p) return i;
        return 0;
    }

    void fillStrip(DwArt.Strip s, DwModel.Program p) {
        if (p == null) {
            s.minutes = new int[0];
            return;
        }
        s.minutes = p.minutesArray();
        s.colors = new int[p.ph.length];
        s.names = new String[p.ph.length];
        for (int i = 0; i < p.ph.length; i++) {
            s.colors[i] = p.ph[i].k().color;
            s.names[i] = shortName(p.ph[i].kind);
        }
        s.invalidate();
    }

    static String shortName(int kind) {
        if (kind == DwModel.HOLD) return "Задържане";
        if (kind == DwModel.QUICK) return "Бързи";
        return DwModel.kind(kind).name;
    }

    // ------------------------------------------------------------------ 3. zones and start

    View buildZones() {
        LinearLayout row = XemsUi.horizontal(a);
        body = new DwArt.Body(a, th);
        body.setSex(female);
        body.setSource(new Preview(this));
        body.setOnZone(new ZoneTap(this));
        row.addView(body, new LinearLayout.LayoutParams(0, -1, 0.9f));

        ScrollView sc = new ScrollView(a);
        sc.setVerticalScrollBarEnabled(false);
        sc.setFillViewport(true);
        LinearLayout right = XemsUi.vertical(a);
        right.setGravity(Gravity.CENTER_VERTICAL);
        right.setPadding(0, 0, 0, dp(24));
        sc.addView(right, new ScrollView.LayoutParams(-1, -1));
        right.addView(title("Зони · " + prog.name));
        int nz = 0;
        for (int z = 0; z < DwModel.ZONES; z++) if (prog.allowed[z]) nz++;
        TextView s = sub(nz == 1 ? "Само " + DwModel.ZONE[firstAllowed()].toLowerCase(Locale.getDefault())
                + " — електродите са там. Силата се вдига по усещането."
                : "Докосни зона на фигурата или тук. Силата на всяка се вдига отделно, по усещането.");
        s.setPadding(0, dp(6), 0, dp(14));
        right.addView(s);
        // up to three tiles in a row: five zones (legs and calves left / right) take two rows of 3 + 2
        int perRow = nz > 3 ? (nz + 1) / 2 : nz;
        LinearLayout zr = null;
        int inRow = 0;
        for (int z = 0; z < DwModel.ZONES; z++) {
            if (!prog.allowed[z]) continue;      // a zone the program never uses is not shown at all
            if (zr == null || inRow == perRow) {
                zr = XemsUi.horizontal(a);
                LinearLayout.LayoutParams rl0 = new LinearLayout.LayoutParams(-1, -2);
                if (inRow > 0) rl0.topMargin = dp(10);
                right.addView(zr, rl0);
                inRow = 0;
            }
            // one zone: a tile of a third's width, not a band across the column
            LinearLayout.LayoutParams l = nz == 1 ? new LinearLayout.LayoutParams(dp(220), dp(96))
                    : new LinearLayout.LayoutParams(0, dp(96), 1f);
            if (inRow > 0) l.leftMargin = dp(10);
            inRow++;
            zr.addView(zoneToggle(z), l);
        }
        // the short last row keeps the tiles' width: an empty weight fills the rest
        if (zr != null && nz > 3) for (; inRow < perRow; inRow++) {
            LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(0, dp(96), 1f);
            l.leftMargin = dp(10);
            zr.addView(new View(a), l);
        }
        if (prog.postpartum) right.addView(postpartumCard(), XemsUi.matchWrap(a, 14));
        right.addView(planCard(), XemsUi.matchWrap(a, 14));
        right.addView(contraLine(), XemsUi.matchWrap(a, 12));
        LinearLayout.LayoutParams rl = new LinearLayout.LayoutParams(0, -1, 1.15f);
        rl.leftMargin = dp(28);
        row.addView(sc, rl);

        hintView();
        TextView back = button("‹  Клиент и цел", B_GHOST);
        back.setOnClickListener(new Click(this, A_STEP, GOAL));
        addButton(back);
        if (mac == null) {
            // the device from here (owner, 1.1.687); the training page only on the owner's tablet (Deep Wave in the menu)
            if (!focused()) {
                TextView tr = button("Към Тренировка  ›", B_GHOST);
                tr.setOnClickListener(new Click(this, A_TRAINING, 0));
                addButton(tr);
            }
            TextView dv = button("Свържи устройство  ›", B_GHOST);
            dv.setOnClickListener(new Click(this, A_DEVICES, 0));
            addButton(dv);
        }
        TextView start = button("▶  Старт", B_GO);
        start.setOnClickListener(new Click(this, A_START, 0));
        addButton(start);
        String block = blocker();
        enable(start, block == null);
        hint.setText(block != null ? block : prog.minutes + " мин · " + zonesLine() + " · силата се вдига след старта");
        hint.setTextColor(block != null ? th.amber : th.muted);
        return row;
    }

    /** The 20–25 minutes at a glance: the phases as a strip, the course under it. */
    View planCard() {
        LinearLayout c = card();
        LinearLayout top = XemsUi.horizontal(a);
        top.setGravity(Gravity.CENTER_VERTICAL);
        top.addView(XemsUi.text(a, "Как минават " + prog.minutes + " минути", 15, th.text, true),
                new LinearLayout.LayoutParams(0, -2, 1f));
        TextView tag = XemsUi.text(a, prog.tag.toUpperCase(Locale.ROOT), 11, prog.color, true);
        tag.setLetterSpacing(0.12f);
        top.addView(tag);
        c.addView(top);
        DwArt.Strip st = new DwArt.Strip(a, th);
        fillStrip(st, prog);
        LinearLayout.LayoutParams sl = new LinearLayout.LayoutParams(-1, dp(38));
        sl.topMargin = dp(10);
        c.addView(st, sl);
        int n = store.count(uid, prog.id);
        String course = uid > 0 && n > 0 ? (n >= prog.course ? "Курсът е минат · поддръжка" : "Минати " + n + " от " + prog.course)
                : "Курс " + prog.course + " процедури";
        if (uid > 0 && n > 0 && n < prog.course) {
            LinearLayout cr = XemsUi.horizontal(a);
            cr.setGravity(Gravity.CENTER_VERTICAL);
            cr.setPadding(0, dp(10), 0, 0);
            cr.addView(courseDots(n, prog.course, zoneCol()));
            cr.addView(XemsUi.text(a, "днес е " + (n + 1) + "-ата", 12, th.text, true));
            c.addView(cr);
        }
        TextView l = XemsUi.text(a, course + "  ·  " + prog.perWeek, 12, th.muted, false);
        l.setPadding(0, dp(6), 0, 0);
        c.addView(l);
        return c;
    }

    String zonesLine() {
        String s = "";
        for (int z = 0; z < DwModel.ZONES; z++) if (run.zoneOn[z]) s += (s.length() > 0 ? ", " : "") + DwModel.ZONE[z];
        return s.length() > 0 ? s : "без зони";
    }

    /** Why the zone cannot be chosen (null = it can). */
    String zoneLock(int z) {
        if (!DwRun.hasChannel(z)) return "няма канал — Настройки → Устройство bodytech";
        if (!prog.allowed[z]) return "не е за тази програма";
        if (prog.postpartum && z == DwModel.ABS) {
            int w = store.ppWeeks(uid);
            if (w >= 0 && !DwModel.absAllowedPostpartum(w, store.ppCsection(uid))) return "след секцио — от 12-та седмица";
        }
        return null;
    }

    /** The client's zone colour, as on the figures and the focus board: a woman's magenta pink, a man's cyan. */
    int zoneCol() {
        return DwArt.Body.zoneColor(female, 0.35f);     // the chosen-zone colour of the steps: violet, not the work's magenta
    }

    View zoneToggle(int z) {
        String lock = zoneLock(z);
        boolean on = run.zoneOn[z] && lock == null;
        LinearLayout c = XemsUi.vertical(a);
        int ph = DwModel.count(prog.allowed) >= 4 ? 12 : 16;
        c.setPadding(dp(ph), dp(14), dp(ph), dp(12));
        c.setBackground(XemsUi.ripple(glass(18, on, zoneCol()), th.text, dp(18)));
        LinearLayout top = XemsUi.horizontal(a);
        TextView n = XemsUi.text(a, DwModel.ZONE[z], 17, lock != null ? th.hint : th.text, true);
        top.addView(n, new LinearLayout.LayoutParams(0, -2, 1f));
        TextView mark = XemsUi.text(a, lock != null ? "⊘" : (on ? "✓" : "+"), 17, on ? zoneCol() : th.hint, true);
        top.addView(mark);
        c.addView(top);
        String line;
        if (lock != null) {
            line = lock;
        } else {
            int last = lastLevel(z);
            line = (z == DwModel.LEG_L || z == DwModel.LEG_R ? "бедро и седалище · " : "")
                    + DwRun.channels(z) + (last > 0 ? "\nминалия път " + last + " %" : "");   // narrow tiles: two lines
        }
        TextView l = XemsUi.text(a, line, 12, th.muted, false);
        l.setMaxLines(2);
        l.setPadding(0, dp(8), 0, 0);
        c.addView(l);
        if (lock == null) {
            c.setOnClickListener(new Click(this, A_ZONE, z));
            XemsUi.pressable(c);
        } else {
            c.setAlpha(0.6f);
        }
        return c;
    }

    /** The client's highest level in the last session of this program, per zone (0 = none). */
    int lastLevel(int z) {
        if (uid <= 0) return 0;
        List<DwStore.Entry> all = store.sessions(uid);
        for (int i = all.size() - 1; i >= 0; i--) {
            if (all.get(i).prog.equals(prog.id)) return all.get(i).levels[z];
        }
        return 0;
    }

    View postpartumCard() {
        LinearLayout c = card();
        int w = store.ppWeeks(uid);
        boolean cs = store.ppCsection(uid);
        c.addView(XemsUi.text(a, w >= 0 ? "След раждането: " + weeks(w) + (cs ? " · секцио" : "")
                : "Кога беше раждането?", 16, th.text, true));
        TextView s = XemsUi.text(a, "От 6-ата седмица и с разрешение от лекар; след секцио коремът — от 12-ата.", 12,
                th.muted, false);
        s.setPadding(0, dp(4), 0, dp(10));
        c.addView(s);
        LinearLayout r = XemsUi.horizontal(a);
        String[] labels = {"под 6 седм.", "6–12 седм.", "3–6 мес.", "над 6 мес."};
        int[] mid = {3, 9, 18, 36};
        for (int i = 0; i < labels.length; i++) {
            boolean on = w >= 0 && bucket(w) == i;
            TextView ch = pill(labels[i], on, prog.color);
            ch.setOnClickListener(new Click(this, A_PP, mid[i]));
            LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(-2, dp(44));
            l.rightMargin = dp(8);
            r.addView(ch, l);
        }
        TextView csb = pill((cs ? "✓ " : "") + "Секцио", cs, prog.color);
        csb.setOnClickListener(new Click(this, A_CS, cs ? 0 : 1));
        r.addView(csb, new LinearLayout.LayoutParams(-2, dp(44)));
        c.addView(r);
        return c;
    }

    static int bucket(int w) {
        return w < 6 ? 0 : (w < 12 ? 1 : (w < 26 ? 2 : 3));
    }

    static String weeks(int w) {
        if (w < 13) return w + (w == 1 ? " седмица" : " седмици");
        return (w * 7 / 30) + " месеца";
    }

    /** Contraindications as one quiet line (the start button itself confirms "none"); ⓘ opens the list. */
    View contraLine() {
        boolean ok = uid > 0 && store.contraOk(uid);
        String t = contraHit ? "⊘  Има противопоказание — днес без Deep Wave  ·  промени ⓘ"
                : (ok ? "✓  Без противопоказания · проверено " + day(store.contraAt(uid)) + "  ⓘ"
                : "Противопоказания  ⓘ   ·   „Старт“ потвърждава, че няма");
        TextView l = XemsUi.text(a, t, 13, contraHit ? th.danger : (ok ? th.go : th.muted), false);
        l.setPadding(dp(2), dp(6), 0, dp(6));
        l.setOnClickListener(new Click(this, A_CONTRA_LIST, 0));
        XemsUi.pressable(l);
        return l;
    }

    LinearLayout card() {
        LinearLayout c = XemsUi.vertical(a);
        c.setPadding(dp(18), dp(14), dp(18), dp(14));
        c.setBackground(XemsUi.rounded(th.card, dp(18), th.stroke, dp(1)));
        return c;
    }

    TextView pill(String s, boolean on, int color) {
        TextView t = XemsUi.text(a, s, 14, on ? 0xFFFFFFFF : th.text, on);
        t.setGravity(Gravity.CENTER);
        t.setPadding(dp(16), 0, dp(16), 0);
        t.setMaxLines(1);
        t.setBackground(XemsUi.ripple(on ? XemsUi.rounded(color, dp(22), 0, 0)
                : XemsUi.rounded(th.card, dp(22), DwArt.alpha(color, 0x66), dp(1)), th.text, dp(22)));
        XemsUi.pressable(t);
        return t;
    }

    /** What stops the start, in plain words, or null. */
    String blocker() {
        if (prog == null) return "Избери цел";
        if (contraHit) return "Има противопоказание — днес не пускаме Deep Wave";
        if (prog.postpartum) {
            String b = DwModel.postpartumBlock(store.ppWeeks(uid), store.ppCsection(uid));
            if (b != null) return b;
        }
        if (run.zoneCount() == 0) return "Избери поне една зона";
        if (mac == null) return "Устройството не е свързано — „Свържи устройство“ горе";
        if (training) return "На устройството върви тренировка — спри я, за да пуснеш Deep Wave";
        return null;
    }

    void toggleZone(int z) {
        if (step == ZONES) {
            if (zoneLock(z) != null) return;
            run.zoneOn[z] = !run.zoneOn[z];
            go(ZONES);
        } else if (step == RUN) {
            if (!prog.allowed[z] || !DwRun.hasChannel(z) || zoneLock(z) != null) return;
            if (run.zoneOn[z] && run.zoneCount() == 1) return;      // never the last one: ■ ends
            run.zoneOn[z] = !run.zoneOn[z];
            updateRun();
        }
    }

    int firstAllowed() {
        for (int z = 0; z < DwModel.ZONES; z++) if (prog.allowed[z]) return z;
        return DwModel.ABS;
    }

    /** Into the zones step with the program's zones (a lock leaves its zone out). */
    void toZones() {
        run.load(prog, uid);
        run.who = whoName();
        for (int z = 0; z < DwModel.ZONES; z++) if (zoneLock(z) != null) run.zoneOn[z] = false;
        go(ZONES);
    }

    void startRun() {
        updateSuit();
        if (blocker() != null) {
            go(ZONES);
            return;
        }
        if (uid > 0 && !store.contraOk(uid)) store.setContraOk(uid);
        run.mac = mac;
        run.wave = DwModel.SINE;
        run.smooth = store.smooth();
        run.start();
        go(RUN);
    }

    // ------------------------------------------------------------------ 4. the run

    View buildRun() {
        LinearLayout col = XemsUi.vertical(a);
        LinearLayout row = XemsUi.horizontal(a);
        body = new DwArt.Body(a, th);
        body.setSex(female);
        body.setSource(new Live(this));
        body.setOnZone(new ZoneTap(this));
        row.addView(body, new LinearLayout.LayoutParams(0, -1, 1f));

        // the centre: the ring with the time, the phase, the feel
        LinearLayout mid = XemsUi.vertical(a);
        mid.setGravity(Gravity.CENTER_HORIZONTAL);
        FrameLayout rf = new FrameLayout(a);
        ring = new DwArt.Ring(a, th);
        ring.minutes = run.minutes;
        ring.colors = new int[run.n];
        for (int i = 0; i < run.n; i++) ring.colors[i] = prog.ph[i].k().color;
        rf.addView(ring, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout inner = XemsUi.vertical(a);
        inner.setGravity(Gravity.CENTER);
        tvLeft = XemsUi.text(a, "", 56, th.text, false);
        tvLeft.setTypeface(Typeface.create("sans-serif-light", Typeface.NORMAL));
        tvLeft.setGravity(Gravity.CENTER);
        inner.addView(tvLeft);
        tvTotal = XemsUi.text(a, "", 13, th.muted, false);
        tvTotal.setGravity(Gravity.CENTER);
        inner.addView(tvTotal);
        tvCue = XemsUi.text(a, "", 16, 0xFFFFFFFF, true);
        tvCue.setGravity(Gravity.CENTER);
        tvCue.setPadding(dp(16), dp(6), dp(16), dp(6));
        tvCue.setVisibility(View.GONE);
        LinearLayout.LayoutParams cl = new LinearLayout.LayoutParams(-2, -2);
        cl.topMargin = dp(10);
        cl.gravity = Gravity.CENTER_HORIZONTAL;
        inner.addView(tvCue, cl);
        rf.addView(inner, new FrameLayout.LayoutParams(-1, -1, Gravity.CENTER));
        int ringSize = Math.min(dp(330), (int) (a.getResources().getDisplayMetrics().heightPixels * 0.46f));
        mid.addView(rf, new LinearLayout.LayoutParams(ringSize, ringSize));
        tvPhase = XemsUi.text(a, "", 24, th.text, true);
        tvPhase.setGravity(Gravity.CENTER);
        tvPhase.setPadding(0, dp(10), 0, 0);
        mid.addView(tvPhase);
        tvNow = XemsUi.text(a, "", 17, th.text, false);
        tvNow.setGravity(Gravity.CENTER);
        tvNow.setPadding(0, dp(4), 0, 0);
        mid.addView(tvNow);
        tvSpec = XemsUi.text(a, "", 13, th.muted, false);
        tvSpec.setGravity(Gravity.CENTER);
        tvSpec.setPadding(0, dp(4), 0, 0);
        mid.addView(tvSpec);
        tvFeel = XemsUi.text(a, "", 14, th.text, false);
        tvFeel.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.ITALIC));
        tvFeel.setGravity(Gravity.CENTER);
        tvFeel.setMaxLines(3);
        tvFeel.setPadding(dp(8), dp(10), dp(8), 0);
        tvFeel.setAlpha(0.85f);
        mid.addView(tvFeel);
        row.addView(mid, new LinearLayout.LayoutParams(0, -1, 0.95f));

        // the right: one card per zone, its level and − / +
        LinearLayout right = XemsUi.vertical(a);
        int shownZ = 0;
        int allowedZ = 0;
        for (int z = 0; z < DwModel.ZONES; z++) if (prog.allowed[z]) allowedZ++;
        // five zones always, four on a short screen (an 8" tablet): smaller cards; fewer keep the full size
        compactZ = allowedZ >= 5 || (allowedZ >= 4 && a.getResources().getConfiguration().screenHeightDp < 700);
        for (int z = 0; z < DwModel.ZONES; z++) {
            View zc = zoneControl(z);
            if (!prog.allowed[z]) continue;      // built (the updater keeps its views) but not shown
            LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(-1, -2);
            if (shownZ > 0) l.topMargin = dp(compactZ ? 8 : 10);
            shownZ++;
            right.addView(zc, l);
        }
        // the space under the zones: the live rhythm (owner, 1.1.653), not stretched keys
        LinearLayout rc = XemsUi.vertical(a);
        rc.setPadding(dp(16), dp(12), dp(16), dp(10));
        rc.setBackground(XemsUi.rounded(th.card, dp(18), th.stroke, dp(1)));
        rhythm = new DwArt.Rhythm(a, th);
rc.addView(rhythm, new LinearLayout.LayoutParams(-1, 0, 1f));
        LinearLayout.LayoutParams rcl = new LinearLayout.LayoutParams(-1, 0, 1f);
        rcl.topMargin = dp(10);
        right.addView(rc, rcl);
        // one or two zones leave room for the client's word: one tap turns it into the strength (owner, 1.1.653)
        feelLine = null;
        if (shownZ <= 2) {
            LinearLayout.LayoutParams fl = new LinearLayout.LayoutParams(-1, -2);
            fl.topMargin = dp(10);
            right.addView(feelCard(), fl);
        }
        // the 2nd impulse where «Всички зони» was (owner, 1.1.694); only where the program has a pause for it
        impCard = null;
        if (DwModel.hasPause(prog)) {
            LinearLayout.LayoutParams il = new LinearLayout.LayoutParams(-1, -2);
            il.topMargin = dp(compactZ ? 8 : 10);
            right.addView(impControl(), il);
        }
        // «Всички зони» in the middle, under the phase's text: − cyan at the left end, + magenta at the right
        if (shownZ > 1) {
            LinearLayout all = XemsUi.horizontal(a);
            all.setGravity(Gravity.CENTER_VERTICAL);
            all.setPadding(dp(8), dp(6), dp(8), dp(6));
            all.setBackground(XemsUi.rounded(th.card, dp(18), th.stroke, dp(1)));
            // the run's most used control (owner, 1.1.716: important keys must stand out) — larger keys
            all.addView(stepBtn("−", -1, -1), new LinearLayout.LayoutParams(dp(68), dp(58)));
            TextView al = XemsUi.text(a, "Всички зони", 18, th.text, true);
            al.setGravity(Gravity.CENTER);
            all.addView(al, new LinearLayout.LayoutParams(0, -2, 1f));
            all.addView(stepBtn("+", -1, 1), new LinearLayout.LayoutParams(dp(68), dp(58)));
            LinearLayout.LayoutParams alp = new LinearLayout.LayoutParams(dp(340), -2);
            alp.topMargin = dp(18);
            alp.gravity = Gravity.CENTER_HORIZONTAL;
            mid.addView(all, alp);
        }
        LinearLayout.LayoutParams rl = new LinearLayout.LayoutParams(dp(340), -1);
        rl.leftMargin = dp(18);
        row.addView(right, rl);
        col.addView(row, new LinearLayout.LayoutParams(-1, 0, 1f));

        strip = new DwArt.Strip(a, th);
        fillStrip(strip, prog);
        strip.minutes = run.minutes;
        LinearLayout.LayoutParams sp = new LinearLayout.LayoutParams(-1, dp(38));
        sp.topMargin = dp(12);
        col.addView(strip, sp);

        hintView();
        TextView skip = button("⏭  Следваща фаза", B_GHOST);
        skip.setOnClickListener(new Click(this, A_SKIP, 0));
        addButton(skip);
        pauseBtn = button("❚❚  Пауза", B_PAUSE);
        pauseBtn.setOnClickListener(new Click(this, A_PAUSE, 0));
        addButton(pauseBtn);
        stopBtn = button("■  Край", B_DANGER);
        stopBtn.setOnClickListener(new Click(this, A_STOP, 0));
        addButton(stopBtn);
        return col;
    }

    /** Four zones on the run screen: smaller cards (keys 44 dp, the kit's minimum touch). */
    boolean compactZ;

    /** The zone's − and + (hidden while the zone is off). */
    final View[] zoneMinus = new View[DwModel.ZONES], zonePlus = new View[DwModel.ZONES];

    /**
     * One zone (owner, 1.1.694): − at the left end, + at the right end, the name and the level in the middle — nothing
     * else in the card. The middle switches the zone; the keys only step (hold = repeat).
     */
    View zoneControl(int z) {
        LinearLayout c = XemsUi.vertical(a);
        int pv = compactZ ? 6 : 8, kb = compactZ ? 44 : 52;
        c.setPadding(dp(8), dp(pv), dp(8), dp(pv));
        c.setBackground(XemsUi.rounded(th.card, dp(18), th.stroke, dp(1)));
        zoneCard[z] = c;
        LinearLayout top = XemsUi.horizontal(a);
        top.setGravity(Gravity.CENTER_VERTICAL);
        zoneMinus[z] = stepBtn("−", z, -1);
        top.addView(zoneMinus[z], new LinearLayout.LayoutParams(dp(kb), dp(kb)));
        LinearLayout names = XemsUi.vertical(a);
        names.setGravity(Gravity.CENTER);
        TextView n = XemsUi.text(a, DwModel.ZONE[z], 14, th.muted, true);
        n.setGravity(Gravity.CENTER);
        names.addView(n);
        zoneSub[z] = n;
        tvLevel[z] = XemsUi.text(a, "", compactZ ? 24 : 28, th.text, true);
        tvLevel[z].setGravity(Gravity.CENTER);
        tvLevel[z].setIncludeFontPadding(false);
        names.addView(tvLevel[z]);
        names.setOnClickListener(new Click(this, A_ZONE, z));
        shownOn[z] = -1;
        top.addView(names, new LinearLayout.LayoutParams(0, -2, 1f));
        zonePlus[z] = stepBtn("+", z, 1);
        top.addView(zonePlus[z], new LinearLayout.LayoutParams(dp(kb), dp(kb)));
        zoneBtns[z] = top;
        c.addView(top);
        meter[z] = new DwArt.Meter(a, th);
        LinearLayout.LayoutParams ml = new LinearLayout.LayoutParams(-1, dp(compactZ ? 4 : 5));
        ml.topMargin = dp(compactZ ? 5 : 7);
        ml.leftMargin = ml.rightMargin = dp(8);
        c.addView(meter[z], ml);
        return c;
    }

    // ------------------------------------------------------------------ the 2nd impulse (owner, 1.1.694)

    LinearLayout impCard;
    View impMinus, impPlus;
    TextView impName, impLevel;

    /**
     * «Втори импулс» — the same card as a zone: off = one line «▶ Старт втори импулс», a tap anywhere turns it on;
     * on = − / + at the ends (they only step, hold = repeat), the name and the level in the middle (a tap there turns
     * it off). One control for every twitching zone: the level is the strongest side's, the others keep their ratio.
     */
    View impControl() {
        LinearLayout c = XemsUi.vertical(a);
        int pv = compactZ ? 6 : 8, kb = compactZ ? 44 : 52;
        c.setPadding(dp(8), dp(pv), dp(8), dp(pv));
        impCard = c;
        LinearLayout top = XemsUi.horizontal(a);
        top.setGravity(Gravity.CENTER_VERTICAL);
        top.setMinimumHeight(dp(kb));
        impMinus = stepBtn("−", IMP, -1);
        top.addView(impMinus, new LinearLayout.LayoutParams(dp(kb), dp(kb)));
        LinearLayout names = XemsUi.vertical(a);
        names.setGravity(Gravity.CENTER);
        impName = XemsUi.text(a, "", 14, th.muted, true);
        impName.setGravity(Gravity.CENTER);
        names.addView(impName);
        impLevel = XemsUi.text(a, "", compactZ ? 24 : 28, th.text, true);
        impLevel.setGravity(Gravity.CENTER);
        impLevel.setIncludeFontPadding(false);
        names.addView(impLevel);
        names.setOnClickListener(new ImpTap(this));
        top.addView(names, new LinearLayout.LayoutParams(0, -2, 1f));
        impPlus = stepBtn("+", IMP, 1);
        top.addView(impPlus, new LinearLayout.LayoutParams(dp(kb), dp(kb)));
        c.addView(top);
        styleImp();
        return c;
    }

    static final int IMP = -2;

    void styleImp() {
        if (impCard == null) return;
        boolean on = run.pauseMassage;
        int m = DwArt.Rhythm.RIPPLE;
        impMinus.setVisibility(on ? View.VISIBLE : View.GONE);
        impPlus.setVisibility(on ? View.VISIBLE : View.GONE);
        impLevel.setVisibility(on ? View.VISIBLE : View.GONE);
        impName.setText(on ? "Втори импулс" : "▶  Старт втори импулс");
        impName.setTextSize(on ? 14 : 17);
        impName.setTextColor(on ? th.muted : th.text);
        if (on) impLevel.setText(run.pauseLevel() + "%");
        // off: the whole card starts it; on: only the middle stops it (the keys at the ends never do)
        impCard.setOnClickListener(on ? null : new ImpTap(this));
        impCard.setClickable(!on);
        impCard.setBackground(on ? XemsUi.rounded(DwArt.alpha(m, 0x14), dp(18), DwArt.alpha(m, 0x66), dp(1))
                : XemsUi.ripple(XemsUi.rounded(th.card, dp(18), th.stroke, dp(1)), th.text, dp(18)));
    }

    static final class ImpTap implements View.OnClickListener {
        private final DwScreen s;

        ImpTap(DwScreen s) {
            this.s = s;
        }

        @Override
        public void onClick(View v) {
            boolean on = !s.run.pauseMassage;
            s.run.pauseMassage = on;
            s.store.setPauseMassage(on);
            XemsUi.haptic(v);
            s.styleImp();
            s.updateRun();
        }
    }

    TextView feelLine;

    /** "Как се усеща?" — Слабо (+2 steps), Приятно (this level is kept for next time), Силно (−3 steps: back off more). */
    View feelCard() {
        LinearLayout c = XemsUi.vertical(a);
        c.setPadding(dp(16), dp(12), dp(16), dp(12));
        c.setBackground(XemsUi.rounded(th.card, dp(18), th.stroke, dp(1)));
        LinearLayout top = XemsUi.horizontal(a);
        top.setGravity(Gravity.CENTER_VERTICAL);
        top.addView(XemsUi.text(a, "Как се усеща?", 13, th.muted, true), new LinearLayout.LayoutParams(0, -2, 1f));
        feelLine = XemsUi.text(a, "по думите на клиента", 12, th.hint, false);
        top.addView(feelLine);
        c.addView(top);
        LinearLayout r = XemsUi.horizontal(a);
        String[] l = {"Слабо", "Приятно", "Силно"};
        int[] col = {DwArt.CYAN, th.go, th.amber};
        for (int i = 0; i < 3; i++) {
            TextView p = pill(l[i], false, col[i]);
            p.setGravity(Gravity.CENTER);
            p.setOnClickListener(new Click(this, A_FEEL, i));
            LinearLayout.LayoutParams pl = new LinearLayout.LayoutParams(0, dp(44), 1f);
            if (i > 0) pl.leftMargin = dp(8);
            r.addView(p, pl);
        }
        LinearLayout.LayoutParams rl = new LinearLayout.LayoutParams(-1, -2);
        rl.topMargin = dp(10);
        c.addView(r, rl);
        return c;
    }

    void feel(int which) {
        if (run.state != DwRun.RUN && run.state != DwRun.PAUSE) return;
        int before = 0, after = 0, n = 0;
        for (int z = 0; z < DwModel.ZONES; z++) if (run.zoneOn[z]) { before += run.level[z]; n++; }
        if (which == 0) for (int i = 0; i < 2; i++) run.adjustAll(1);
        else if (which == 2) for (int i = 0; i < 3; i++) run.adjustAll(-1);
        else run.keepAll();
        for (int z = 0; z < DwModel.ZONES; z++) if (run.zoneOn[z]) after += run.level[z];
        int d = n > 0 ? Math.round((after - before) / (float) n) : 0;
        if (feelLine != null) {
            feelLine.setText(which == 1 ? "✓ силата е запомнена за следващия път"
                    : (which == 0 ? "Слабо → " : "Силно → ") + (d > 0 ? "+" : "") + d + " %");
            feelLine.setTextColor(which == 1 ? th.go : th.text);
        }
        updateRun();
    }

    TextView stepBtn(String s, int z, int dir) {
        // calm keys (owner, 1.1.694: solid cyan / magenta were loud): a glass key with a thin cyan edge; + a shade
        // stronger than −, both in the page's one accent
        int c = DwArt.CYAN;
        // 1.1.697: + is the action (solid cyan, white), − the glass key beside it
        TextView b = XemsUi.text(a, s, 24, dir > 0 ? 0xFFFFFFFF : DwArt.mix(c, th.text, 0.35f), dir > 0);
        b.setGravity(Gravity.CENTER);
        b.setIncludeFontPadding(false);
        b.setBackground(XemsUi.ripple(dir > 0 ? XemsUi.rounded(c, dp(14), 0, 0)
                : XemsUi.rounded(DwArt.alpha(c, 0x14), dp(14), DwArt.alpha(c, 0x59), dp(1)), 0xFFFFFFFF, dp(14)));
        XemsUi.repeatOnHold(b, new Step(this, z), dir);
        return b;
    }

    void adjust(int z, int dir) {
        if (run.state != DwRun.RUN && run.state != DwRun.PAUSE) return;
        if (z == IMP) run.adjustPause(dir);
        else if (z < 0) run.adjustAll(dir);
        else run.adjust(z, dir);
        updateRun();
    }

    /** Every runner tick: the live parts only. */
    void updateRun() {
        if (step != RUN || ring == null) return;
        if (run.state == DwRun.DONE) {
            go(DONE);
            return;
        }
        if (run.state == DwRun.IDLE) {
            go(ZONES);
            return;
        }
        DwModel.Kind k = run.kind();
        double total = run.totalSec();
        ring.elapsed = run.elapsed;
        float lv = 0;
        for (int z = 0; z < DwModel.ZONES; z++) lv = Math.max(lv, run.live[z]);
        ring.live = lv;
        ring.liveColor = k.color;
        ring.minutes = run.minutes;
        ring.invalidate();
        tvLeft.setText(clock(total - run.elapsed));
        tvTotal.setText(run.state == DwRun.PAUSE ? "ПАУЗА" : "остават от " + clock(total));
        tvTotal.setTextColor(run.state == DwRun.PAUSE ? th.amber : th.muted);
        tvPhase.setText(run.cur < 0 ? "Старт…" : k.name);
        tvPhase.setTextColor(DwArt.mix(k.color, th.text, th.dark ? 0.25f : 0.35f));
        // one short line (owner, 1.1.691: too much under the phase name): the time left; the rhythm is in «Ритъм сега»,
        // the impulse's numbers in ⓘ
        tvSpec.setText("още " + clock(run.phaseLeft()) + " от фазата");
        tvFeel.setText(k.feel);
        if (rhythm != null) {
            rhythm.set(k.id, run.zoneOn, run.smooth, Math.max(0, run.inPhase()), run.phaseLeft(),
                    run.state == DwRun.RUN && run.cur >= 0, female, run.pauseMassage, run.pausePct / 100f);
        }
        if (impCard != null && run.pauseMassage) {
            impLevel.setText(run.pauseLevel() + "%");
        }
        // now / next: only while it runs (in a pause nothing comes "in 16 s")
        String nowWords = run.state == DwRun.RUN && rhythm != null ? rhythm.captionNow() : "";
        tvNow.setText(nowWords);
        tvNow.setVisibility(nowWords.length() > 0 ? View.VISIBLE : View.GONE);
        if (k.cue && run.state == DwRun.RUN && run.cur >= 0) {
            boolean sq = DwModel.squeeze(k.id, run.inPhase(), run.smooth);
            tvCue.setText((sq ? "СТЕГНИ  " : "ОТПУСНИ  ") + DwModel.cueLeft(k.id, run.inPhase(), run.smooth));
            tvCue.setBackground(XemsUi.rounded(sq ? k.color : (th.dark ? 0x33FFFFFF : 0x330B2348), dp(18), 0, 0));
            tvCue.setTextColor(sq ? 0xFFFFFFFF : th.text);
            tvCue.setVisibility(View.VISIBLE);
        } else {
            tvCue.setVisibility(View.GONE);
        }
        for (int z = 0; z < DwModel.ZONES; z++) {
            if (tvLevel[z] == null || !prog.allowed[z]) continue;     // not in the program: not on the page
            boolean on = run.zoneOn[z];
            meter[z].color = DwArt.CYAN;                 // calm: the page accent, not the figure's pink
            meter[z].level = run.level[z] / 60f;
            meter[z].live = on ? run.live[z] : 0f;
            meter[z].invalidate();
            boolean can = DwRun.hasChannel(z) && prog.allowed[z] && zoneLock(z) == null;
            if (shownOn[z] != (on ? 1 : 0)) {
                // an off zone folds to one line (tap → on); the on ones share the height
                shownOn[z] = on ? 1 : 0;
                // an off zone folds to one thin, quiet line (the least important thing on the page)
                zoneMinus[z].setVisibility(on ? View.VISIBLE : View.GONE);
                zonePlus[z].setVisibility(on ? View.VISIBLE : View.GONE);
                tvLevel[z].setVisibility(on ? View.VISIBLE : View.GONE);
                zoneSub[z].setText(on ? DwModel.ZONE[z] : DwModel.ZONE[z] + "  ·  " + (can ? "изключена" : "няма канал"));
                meter[z].setVisibility(on ? View.VISIBLE : View.GONE);
                LinearLayout.LayoutParams zl = (LinearLayout.LayoutParams) zoneCard[z].getLayoutParams();
                zl.height = -2;
                zl.weight = 0f;
                zoneCard[z].setLayoutParams(zl);
                if (on) zoneCard[z].setOnClickListener(null);
                else if (can) zoneCard[z].setOnClickListener(new Click(this, A_ZONE, z));
            }
            tvLevel[z].setText(on ? run.level[z] + "%" : (can ? "изключена" : "няма канал"));
            tvLevel[z].setTextSize(on ? (compactZ ? 24 : 28) : 13);
            tvLevel[z].setTextColor(on ? th.text : DwArt.alpha(th.text, 0x99));
            zoneCard[z].setAlpha(on ? 1f : (can ? 0.6f : 0.35f));
            zoneCard[z].setBackground(on && run.live[z] > 0.05f
                    ? XemsUi.rounded(DwArt.alpha(k.color, (int) (0x14 + 0x30 * run.live[z])), dp(18),
                    DwArt.alpha(k.color, 0x99), dp(1))
                    : XemsUi.rounded(th.card, dp(18), th.stroke, dp(1)));
        }
        strip.elapsed = run.elapsed;
        strip.minutes = run.minutes;
        strip.invalidate();
        boolean paused = run.state == DwRun.PAUSE;
        if (pauseBtn != null) {
            pauseBtn.setText(paused ? "▶  Продължи" : "❚❚  Пауза");
            style(pauseBtn, paused ? B_RESUME : B_PAUSE);
            pauseBtn.setOnClickListener(new Click(this, paused ? A_RESUME : A_PAUSE, 0));
        }
        if (stopBtn != null && stopArmed > 0 && System.currentTimeMillis() - stopArmed > 3000) {
            stopArmed = 0;
            stopBtn.setText("■  Край");
        }
        if (hint != null) {
            if (run.error != null) {
                hint.setText(run.error);
                hint.setTextColor(th.amber);
            } else {
                int n = store.count(uid, prog.id);
                // the program and the count only: the client is on the chip above, the next phase on the strip
                hint.setText(prog.name + (uid > 0 ? "  ·  " + (n + 1) + "-а процедура" : ""));
                hint.setTextColor(th.muted);
            }
        }
    }

    static String clock(double sec) {
        int s = (int) Math.ceil(Math.max(0, sec));
        return (s / 60) + ":" + (s % 60 < 10 ? "0" : "") + (s % 60);
    }

    // ------------------------------------------------------------------ 5. done

    View buildDone() {
        LinearLayout row = XemsUi.horizontal(a);
        body = new DwArt.Body(a, th);
        body.setSex(female);
        body.setSource(new Done(this));
        row.addView(body, new LinearLayout.LayoutParams(0, -1, 0.9f));
        LinearLayout right = XemsUi.vertical(a);
        right.setGravity(Gravity.CENTER_VERTICAL);
        boolean counted = run.recorded;
        TextView check = XemsUi.text(a, counted ? "✓" : "■", 44, 0xFFFFFFFF, true);
        check.setGravity(Gravity.CENTER);
        check.setBackground(counted ? gradientOval(DwArt.CYAN, DwArt.MAGENTA) : XemsUi.rounded(th.hint, dp(46), 0, 0));
        right.addView(check, new LinearLayout.LayoutParams(dp(92), dp(92)));
        TextView t = XemsUi.text(a, counted ? "Готово" : "Спряно", 36, th.text, true);
        t.setPadding(0, dp(16), 0, 0);
        right.addView(t);
        int n = store.count(uid, prog.id);
        String line = counted
                ? (uid > 0 ? (n > prog.course ? "Поддръжка · " : "Процедура " + n + " от " + prog.course + " · ") : "")
                + prog.name
                : "Под " + Math.round(DwModel.COUNTS_FROM * 100) + " % от плана — не се брои за курса";
        TextView s = XemsUi.text(a, line, 17, th.muted, false);
        s.setPadding(0, dp(6), 0, dp(16));
        right.addView(s);
        if (uid > 0 && counted) {
            right.addView(courseDots(Math.min(n, prog.course), prog.course, prog.color));
            long ready = store.readyAt(uid);
            TextView nx = XemsUi.text(a, n >= prog.course
                    ? "Курсът е завършен 🎉  Поддръжка: една процедура на 1–2 седмици пази постигнатото."
                    : "Следващата: най-рано " + when(ready) + "  ·  " + prog.perWeek, 15, th.text, false);
            nx.setPadding(0, dp(16), 0, 0);
            right.addView(nx);
        }
        String top = "";
        for (int z = 0; z < DwModel.ZONES; z++) {
            if (run.top[z] > 0) top += (top.length() > 0 ? "  ·  " : "") + DwModel.ZONE[z] + " " + run.top[z] + " %";
        }
        if (top.length() > 0) {
            TextView tl = XemsUi.text(a, "Най-висока сила:  " + top, 14, th.muted, false);
            tl.setPadding(0, dp(10), 0, 0);
            right.addView(tl);
        }
        TextView tip = XemsUi.text(a, "Чаша вода и 10–20 минути леко движение след процедурата засилват дренажа "
                + "и ефекта. Лека мускулна умора утре е нормална.", 13, th.hint, false);
        tip.setPadding(0, dp(18), 0, 0);
        right.addView(tip);
        LinearLayout.LayoutParams rl = new LinearLayout.LayoutParams(0, -1, 1.1f);
        rl.leftMargin = dp(36);
        row.addView(right, rl);

        hintView().setText(who);
        if (!kiosk()) {
            TextView close = button("Затвори", B_GHOST);
            close.setOnClickListener(new Click(this, A_CLOSE, 0));
            addButton(close);
        }
        TextView next = button("Следващ клиент  ›", B_PRIMARY);
        next.setOnClickListener(new Click(this, A_AGAIN, 0));
        addButton(next);
        return row;
    }

    View courseDots(int done, int total, int color) {
        LinearLayout r = XemsUi.horizontal(a);
        r.setGravity(Gravity.CENTER_VERTICAL);
        for (int i = 0; i < total; i++) {
            View v = new View(a);
            boolean on = i < done;
            v.setBackground(XemsUi.rounded(on ? color : (th.dark ? 0x26FFFFFF : 0x1F0B2348), dp(9), 0, 0));
            LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(dp(on && i == done - 1 ? 30 : 18), dp(18));
            l.rightMargin = dp(6);
            r.addView(v, l);
        }
        return r;
    }

    // ================================================================ actions

    static final int A_CLOSE = 1, A_INFO = 2, A_STEP = 3, A_CLIENT = 4, A_GUEST = 5, A_LETTER = 6, A_PROG = 7,
            A_PROG_INFO = 8, A_NEXT = 9, A_ZONE = 10, A_START = 11, A_PAUSE = 12, A_RESUME = 13, A_SKIP = 14,
            A_STOP = 15, A_CONTRA_LIST = 16, A_CONTRA_HIT = 17, A_PP = 18, A_CS = 19, A_TRAINING = 21,
            A_AGAIN = 22, A_CONTRA_OK = 23, A_FEEL = 25, A_CLIENTS = 26, A_DEVICES = 27, A_SCALE = 28,
            A_CLIENT_PAGE = 29;

    void act(int what, int arg, View v) {
        XemsUi.haptic(v);
        switch (what) {
            case A_CLOSE:
                closeTapped();
                break;
            case A_INFO:
                info();
                break;
            case A_STEP:
                if (step >= RUN) return;
                if (arg == ZONES) {
                    if (prog != null) toZones();
                    return;
                }
                go(arg);
                break;
            case A_CLIENT:
                if (arg >= 0 && arg < users.size()) pickClient(users.get(arg));
                break;
            case A_GUEST:
                guestFemale = arg == 0;
                pickClient(null);
                break;
            case A_LETTER: {
                List<String> letters = letters();
                letter = arg == 0 || arg - 1 >= letters.size() ? null : letters.get(arg - 1);
                fillClients();
                break;
            }
            case A_CLIENTS:
                clientsSheet();
                break;
            case A_DEVICES:
                if (step != RUN) DwDevices.open(this);
                break;
            case A_SCALE:
                scale(v);
                break;
            case A_CLIENT_PAGE:
                close();
                com.isaigu.gymapp.widget.XemsNav.goClients();
                break;
            case A_PROG:
                prog = DwModel.PROGRAMS[arg];
                go(GOAL);
                break;
            case A_PROG_INFO:
                programInfo(DwModel.PROGRAMS[arg]);
                break;
            case A_NEXT:
                if (chosen && prog != null) toZones();
                break;
            case A_ZONE:
                toggleZone(arg);
                break;
            case A_START:
                startRun();
                break;
            case A_PAUSE:
                run.pause();
                updateRun();
                break;
            case A_RESUME:
                updateSuit();
                run.mac = mac;
                run.start();
                updateRun();
                break;
            case A_SKIP:
                run.skip();
                updateRun();
                break;
            case A_STOP:
                if (stopArmed == 0 && run.elapsed < run.totalSec() * DwModel.COUNTS_FROM) {
                    stopArmed = System.currentTimeMillis();
                    stopBtn.setText("■  Сигурно? Спри");
                    return;
                }
                stopArmed = 0;
                run.stop();
                go(DONE);
                break;
            case A_CONTRA_LIST:
                contraSheet();
                break;
            case A_CONTRA_HIT:
                contraHit = arg == 1;
                go(ZONES);
                break;
            case A_CONTRA_OK:
                contraHit = false;
                if (uid > 0) store.setContraOk(uid);
                go(ZONES);
                break;
            case A_PP:
                store.setBirth(uid, arg, store.ppCsection(uid));
                toZones();
                break;
            case A_CS:
                store.setCsection(uid, arg == 1);
                if (store.ppWeeks(uid) < 0) store.setBirth(uid, 9, arg == 1);
                toZones();
                break;
            case A_TRAINING:
                hide();
                try {
                    com.isaigu.gymapp.widget.XemsNav.goTraining();
                } catch (Throwable t) {
                    XemsGuard.report("DwScreen.training", t);
                }
                if (focused()) watchSuit();
                break;
            case A_FEEL:
                feel(arg);
                break;
            case A_AGAIN:
                run.load(prog, uid);
                run.who = whoName();
                run.state = DwRun.IDLE;
                chosen = false;
                prog = null;
                uid = 0;
                who = "";
                go(CLIENT);
                break;
            default:
                break;
        }
    }

    // ================================================================ sheets

    void info() {
        XemsUi.Shell s = XemsUi.shell(a, "Deep Wave — как действа", "Aussie ток · бедро и седалище, ляво и дясно · корем · пасивно", 940);
        sheetText(s, "Токът", "Синусоидален ток с честота 1 kHz (4 kHz в отпускането), подаден на кратки пакети — "
                + "австралийският (Aussie) ток на Alex Ward, La Trobe University. При kHz кожата пропуска тока по-лесно, "
                + "а пакетите от 2–4 ms дават най-голямата сила (4 ms) или най-голям комфорт (2 ms) от kHz токовете. "
                + "Ритъмът на пакетите (2–80 в секунда) решава какво прави мускулът: потрепване, вибрация или пълно "
                + "съкращение. Устройството дава една форма на тока на всички зони, а силата — на всяка отделно.");
        sheetText(s, "Една зона наведнъж", "Зоните никога не работят едновременно: редуват се отдолу нагоре — прасците (ако са "
                + "включени), двата крака — бедро и седалище на всяка страна, корем — с половин секунда пауза между тях, а почиващата зона е изключена. Устройството няма "
                + "галванично разделяне между каналите и при Aussie тока пакетите на зоните, пуснати заедно, се "
                + "застъпват през цялото време — токът би минавал и между електроди на различни зони (парене в една "
                + "точка, неравна сила). На смени всеки ток се затваря само между своите два електрода. Всяка зона "
                + "получава пълното си съкращение и почивката, която физиологията иска (лифтинг: 6 с работа, ≥ 12 с почивка).");
        for (DwModel.Kind k : DwModel.KIND) {
            sheetText(s, k.name + "  ·  " + k.spec() + "  ·  " + k.rhythm(), k.why);
        }
        sheetText(s, "Силата", "Всяка зона има своя сила, вдигана по усещането на клиента: двигателните фази — "
                + "„най-силното съкращение, което се търпи спокойно, без болка и парене“; отпускането — само изтръпване. "
                + "Deep Wave помни силата на всяка зона за всеки вид фаза и следващия път започва малко по-ниско от нея. "
                + "Усилването на канала от Настройки → Устройство bodytech се прилага отгоре.");
        sheetText(s, "Курс и почивка", "Двигателните програми — през поне 48 часа (мускулът укрепва в почивката), "
                + "„Антиейджинг“ — през 72; „Дренаж“ — и през ден. Процедурата се брои за курса от 60 % от плана.");
        sheetText(s, "Какво е доказано", "Електростимулацията доказано увеличава силата, мускулната маса и синтеза на "
                + "мускулен протеин, усилва венозния и лимфния отток и (с упражнения) прибира диастазата след раждане. "
                + "kHz токът не е доказано по-силен от обикновените импулси — сравним е, с по-голям комфорт при 2.5–4 kHz. "
                + "Колагенът и целулитът — подкрепени непряко (кръвоток, дренаж, механичен стимул). Мазнините не се "
                + "топят локално. Deep Wave е козметична и уелнес процедура, не лечение.");
        sheetText(s, "Противопоказания", DwModel.CONTRA.replace("\n", " · "));
        showSheet(s);
    }

    void programInfo(DwModel.Program p) {
        XemsUi.Shell s = XemsUi.shell(a, p.name + " · " + p.tag, p.result, 900);
        sheetText(s, "За кого", p.forWhom);
        sheetText(s, "Как действа", p.how);
        StringBuilder ph = new StringBuilder();
        for (DwModel.Ph x : p.ph) {
            ph.append(x.minutes).append(" мин  ").append(x.k().name).append("  —  ").append(x.k().spec()).append(", ")
                    .append(x.k().rhythm(DwModel.turns(p.zones), store.smooth())).append('\n');
        }
        sheetText(s, "Фази · " + p.minutes + " мин", ph.toString().trim());
        sheetText(s, "Какво е доказано", p.evidence);
        sheetText(s, "Курс", p.course + " процедури, " + p.perWeek + "; между две — поне " + p.gapH + " часа.");
        showSheet(s);
    }

    void contraSheet() {
        XemsUi.Shell s = XemsUi.shell(a, "Противопоказания", "Ако има нещо от тях — днес без Deep Wave; при съмнение — "
                + "бележка от лекар", 760);
        StringBuilder b = new StringBuilder();
        for (String l : DwModel.CONTRA.split("\n")) b.append("•  ").append(l).append('\n');
        TextView t = XemsUi.text(a, b.toString().trim(), 16, XemsUi.TEXT, false);
        t.setLineSpacing(dp(6), 1f);
        s.body.addView(t);
        TextView hit = XemsUi.button(a, "Има — не пускаме", XemsUi.DANGER_BTN);
        hit.setOnClickListener(new SheetClick(this, s, A_CONTRA_HIT, 1));
        s.footer.addView(hit, new LinearLayout.LayoutParams(0, dp(52), 1f));
        TextView ok = XemsUi.button(a, "✓ Няма нищо от тях", XemsUi.PRIMARY);
        ok.setOnClickListener(new SheetClick(this, s, A_CONTRA_OK, 0));
        LinearLayout.LayoutParams ol = new LinearLayout.LayoutParams(0, dp(52), 1f);
        ol.leftMargin = dp(12);
        s.footer.addView(ok, ol);
        showSheet(s);
    }

    void sheetText(XemsUi.Shell s, String head, String text) {
        TextView h = XemsUi.text(a, head, 15, XemsUi.TEXT, true);
        h.setPadding(0, s.body.getChildCount() == 0 ? 0 : dp(16), 0, dp(4));
        s.body.addView(h);
        TextView t = XemsUi.text(a, text, 14, XemsUi.MUTED, false);
        t.setLineSpacing(dp(3), 1f);
        s.body.addView(t);
    }

    void showSheet(XemsUi.Shell s) {
        XemsUi.fitHeight(a, s, 0.9f);
        XemsFullscreen.showDialog(s.dialog);
    }

    // ================================================================ kit

    static final int B_PRIMARY = 0, B_GO = 1, B_GHOST = 2, B_DANGER = 3, B_PAUSE = 4, B_RESUME = 5;
    static final int WINE = 0xFF8E2A38;

    /** A glass key: a faint fill and a thin edge in the colour of its meaning. */
    GradientDrawable glass(int col, int fill, int edge) {
        return XemsUi.rounded(DwArt.alpha(col, fill), dp(28), DwArt.alpha(col, edge), dp(1.5f));
    }

    TextView button(String label, int kind) {
        TextView b = XemsUi.text(a, label, 16, 0xFFFFFFFF, true);
        b.setGravity(Gravity.CENTER);
        b.setPadding(dp(24), 0, dp(24), 0);
        b.setMinWidth(dp(140));
        b.setMaxLines(1);
        style(b, kind);
        XemsUi.pressable(b);
        return b;
    }

    void style(TextView b, int kind) {
        b.setTag(kind);
        GradientDrawable g;
        int fg = 0xFFFFFFFF;
        switch (kind) {
            case B_PRIMARY:
                g = gradient(dp(28), DwArt.CYAN, DwArt.mix(DwArt.CYAN, DwArt.MAGENTA, 0.65f));
                break;
            case B_GO:
                g = XemsUi.rounded(th.go, dp(28), 0, 0);
                break;
            case B_DANGER:
                // the one solid key of the run: a deep wine red that sits on the navy (owner, 1.1.695: the bright red
                // and yellow shouted louder than the timer)
                g = XemsUi.rounded(XemsUi.KEY_WINE, dp(28), 0, 0);
                break;
            case B_PAUSE:
                // the run's main key (owner, 1.1.716 — the glass keys were washed out, nothing stood out): solid
                // amber, a dark word; ■ Край the deep wine beside it, ⏭ the ghost
                g = XemsUi.rounded(XemsUi.KEY_AMBER, dp(28), 0, 0);
                fg = XemsUi.KEY_INK;
                break;
            case B_RESUME:
                // the next step while paused: solid green, a dark word
                g = XemsUi.rounded(XemsUi.KEY_GO, dp(28), 0, 0);
                fg = XemsUi.KEY_INK;
                break;
            default:
                g = XemsUi.rounded(0x00000000, dp(28), th.stroke, dp(1.5f));
                fg = th.text;
                break;
        }
        b.setTextColor(fg);
        b.setBackground(XemsUi.ripple(g, fg, dp(28)));
    }

    /** Off = a plain outlined button in hint text (not a faded copy of the coloured one). */
    void enable(TextView b, boolean on) {
        b.setEnabled(on);
        b.setAlpha(1f);
        if (on) {
            Object k = b.getTag();
            style(b, k instanceof Integer ? (Integer) k : B_GHOST);
        } else {
            b.setTextColor(th.hint);
            b.setBackground(XemsUi.rounded(0x00000000, dp(28), th.stroke, dp(1.5f)));
        }
    }

    /** Accent fill: solid (owner: no shaded / gradient buttons in the app). {@code to} is ignored. */
    GradientDrawable gradient(float radius, int from, int to) {
        return XemsUi.rounded(from, radius, 0, 0);
    }

    GradientDrawable gradientOval(int from, int to) {
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        g.setColor(from);
        return g;
    }

    /** A card: glass, or (selected) a wash of the colour with a bright edge. */
    GradientDrawable glass(int radiusDp, boolean on, int color) {
        GradientDrawable g;
        if (on) {
            g = new GradientDrawable();
            g.setColor(DwArt.alpha(color, th.dark ? 0x22 : 0x16));     // an even tint, no shading
            g.setStroke(dp(1.5f), color);
        } else {
            g = new GradientDrawable();
            g.setColor(th.card);
            g.setStroke(dp(1), th.stroke);
        }
        g.setCornerRadius(dp(radiusDp));
        return g;
    }

    static String when(long t) {
        if (t <= System.currentTimeMillis()) return "сега";
        java.util.Calendar now = java.util.Calendar.getInstance();
        java.util.Calendar c = java.util.Calendar.getInstance();
        c.setTimeInMillis(t);
        String hm = new SimpleDateFormat("HH:mm", Locale.getDefault()).format(new Date(t));
        int dd = c.get(java.util.Calendar.DAY_OF_YEAR) - now.get(java.util.Calendar.DAY_OF_YEAR)
                + (c.get(java.util.Calendar.YEAR) - now.get(java.util.Calendar.YEAR)) * 365;
        if (dd == 0) return "днес " + hm;
        if (dd == 1) return "утре " + hm;
        String[] wd = {"нд", "пн", "вт", "ср", "чт", "пт", "сб"};
        return wd[c.get(java.util.Calendar.DAY_OF_WEEK) - 1] + " " + hm;
    }

    static String day(long t) {
        return t <= 0 ? "" : new SimpleDateFormat("dd.MM", Locale.getDefault()).format(new Date(t));
    }

    // ================================================================ named listeners (dx: no anonymous classes)

    static final class Click implements View.OnClickListener {
        final DwScreen s;
        final int what, arg;

        Click(DwScreen s, int what, int arg) {
            this.s = s;
            this.what = what;
            this.arg = arg;
        }

        @Override
        public void onClick(View v) {
            try {
                s.act(what, arg, v);
            } catch (Throwable t) {
                XemsGuard.report("DwScreen.act" + what, t);
            }
        }
    }

    static final class SheetClick implements View.OnClickListener {
        final DwScreen s;
        final XemsUi.Shell sheet;
        final int what, arg;

        SheetClick(DwScreen s, XemsUi.Shell sheet, int what, int arg) {
            this.s = s;
            this.sheet = sheet;
            this.what = what;
            this.arg = arg;
        }

        @Override
        public void onClick(View v) {
            try {
                sheet.dialog.dismiss();
            } catch (Throwable ignored) {
            }
            s.act(what, arg, v);
        }
    }

    static final class Step implements XemsUi.OnStep {
        final DwScreen s;
        final int z;

        Step(DwScreen s, int z) {
            this.s = s;
            this.z = z;
        }

        @Override
        public void onStep(int dir) {
            s.adjust(z, dir);
        }
    }

    static final class ZoneTap implements DwArt.Body.ZoneTap {
        final DwScreen s;

        ZoneTap(DwScreen s) {
            this.s = s;
        }

        @Override
        public void onZone(int z) {
            s.toggleZone(z);
        }
    }

    /** The runner's callback: the live parts, or a new step when the state changed. */
    static final class Refresh implements Runnable {
        final DwScreen s;

        Refresh(DwScreen s) {
            this.s = s;
        }

        @Override
        public void run() {
            try {
                if (s.d == null || !s.d.isShowing()) return;
                s.updateRun();
            } catch (Throwable t) {
                XemsGuard.report("DwScreen.refresh", t);
            }
        }
    }

    /** Twice a second: the suit's status (and the start's blocker on the zones step). */
    static final class Tick implements Runnable {
        final DwScreen s;
        private String lastMac = "?";
        private boolean lastTraining;

        Tick(DwScreen s) {
            this.s = s;
        }

        @Override
        public void run() {
            try {
                if (s.closed || s.d == null || !s.d.isShowing()) return;
                s.updateSuit();
                if (s.mac == null) BtBridge.seek(s.a);          // an approved suit switched on: it connects by itself
                boolean changed = !(s.mac == null ? lastMac == null : s.mac.equals(lastMac)) || s.training != lastTraining;
                lastMac = s.mac;
                lastTraining = s.training;
                if (changed && s.step == ZONES) s.go(ZONES);
                if (s.step == RUN && s.run.state == DwRun.PAUSE) s.updateRun();
            } catch (Throwable t) {
                XemsGuard.report("DwScreen.tick", t);
            }
            s.main.postDelayed(this, TICK_MS);
        }
    }

    static final class BackKey implements DialogInterface.OnKeyListener {
        final DwScreen s;

        BackKey(DwScreen s) {
            this.s = s;
        }

        @Override
        public boolean onKey(DialogInterface d, int code, KeyEvent e) {
            if (code != KeyEvent.KEYCODE_BACK) return false;
            if (e.getAction() == KeyEvent.ACTION_UP) {
                if (s.step == ZONES) s.go(GOAL);
                else s.closeTapped();
            }
            return true;
        }
    }

    /** The page went away without ✕ (the activity closed): nothing may keep running unseen. */
    static final class Dismiss implements DialogInterface.OnDismissListener {
        final DwScreen s;

        Dismiss(DwScreen s) {
            this.s = s;
        }

        @Override
        public void onDismiss(DialogInterface d) {
            s.main.removeCallbacks(s.tick);
            if (!s.hiding && !s.closed) s.close();
        }
    }

    static final class ByName implements Comparator<TrainUser> {
        @Override
        public int compare(TrainUser x, TrainUser y) {
            return name(x).compareToIgnoreCase(name(y));
        }
    }

    static final class ByUse implements Comparator<Integer> {
        final DwScreen s;

        ByUse(DwScreen s) {
            this.s = s;
        }

        @Override
        public int compare(Integer x, Integer y) {
            long a = s.store.lastUse(s.users.get(x).id), b = s.store.lastUse(s.users.get(y).id);
            return a > b ? -1 : (a < b ? 1 : 0);
        }
    }

    // ================================================================ the figure's sources

    /** Goal / zones: the chosen program's phases one after another, 6 s each, in their own rhythm and colour. */
    /** How a phase moves inside the zone on the figure: what the current does, in a picture. */
    static int motion(DwModel.Kind k) {
        if (k.id == DwModel.MICRO) return DwArt.Body.State.RIPPLE;
        if (k.id == DwModel.CALM) return DwArt.Body.State.SETTLE;
        if (k.id == DwModel.WAVE || k.id == DwModel.PUMP) return DwArt.Body.State.FLOW;
        return DwArt.Body.State.CONTRACT;     // waking and the motor phases: the muscle tightens
    }

    static final class Preview implements DwArt.Source {
        final DwScreen s;

        Preview(DwScreen s) {
            this.s = s;
        }

        @Override
        public void fill(DwArt.Body.State st, long now) {
            DwModel.Program p = s.prog;
            if (p == null) {
                for (int z = 0; z < DwModel.ZONES; z++) {
                    st.on[z] = true;
                    st.live[z] = 0.35f + 0.25f * (float) Math.sin(now / 900.0 + z);
                }
                st.color = DwArt.CYAN;
                st.flow = true;
                if (s.strip != null && s.strip.lit != -1) {
                    s.strip.lit = -1;
                    s.strip.invalidate();
                }
                return;
            }
            // each phase 12 s on the preview: long enough to see the zones take turns
            int i = (int) ((now / 12000L) % p.ph.length);
            DwModel.Kind k = p.ph[i].k();
            boolean[] onZones = new boolean[DwModel.ZONES];
            for (int z = 0; z < DwModel.ZONES; z++) onZones[z] = s.step == ZONES ? s.run.zoneOn[z] : p.zones[z];
            // a round longer than the 12 s (steady blocks of 15–20 s per zone, four zones) is played faster, so every
            // zone takes its turn on the preview — not only the first one
            double cyc = DwModel.cycle(k.id, Math.max(1, DwModel.turns(onZones)), s.store.smooth());
            double t = (now % 12000L) / 12000.0 * Math.max(12.0, cyc);
            for (int z = 0; z < DwModel.ZONES; z++) {
                boolean on = s.step == ZONES ? s.run.zoneOn[z] : p.zones[z];
                st.on[z] = on;
                st.locked[z] = s.step == ZONES && s.prog.allowed[z] && s.zoneLock(z) != null;
                st.live[z] = on ? 0.15f + 0.85f * DwModel.zoneFactor(k.id, z, onZones, t, s.store.smooth()) : 0f;
            }
            st.color = k.color;
            st.flow = true;
            st.mode = motion(k);
            st.speed = k.mode == DwModel.STEADY ? Math.min(1.6f, 0.25f + k.burstHz / 10f) : 0.5f;
            if (s.strip != null && s.strip.lit != i) {
                s.strip.lit = i;
                s.strip.invalidate();
            }
        }
    }

    /** The run: each zone's own envelope and level, in the phase's colour. */
    static final class Live implements DwArt.Source {
        final DwScreen s;

        Live(DwScreen s) {
            this.s = s;
        }

        @Override
        public void fill(DwArt.Body.State st, long now) {
            DwRun r = s.run;
            DwModel.Kind k = r.kind();
            for (int z = 0; z < DwModel.ZONES; z++) {
                st.on[z] = r.zoneOn[z];
                // the pause twitches glow softly (a pulse of 6 Hz would flicker: a calm half-glow instead)
                st.live[z] = Math.max(r.live[z], r.twitch[z] > 0f ? 0.25f + 0.5f * r.twitch[z] : 0f);
                st.level[z] = r.zoneOn[z] ? r.level[z] : -1;
            }
            st.color = k.color;
            st.mode = motion(k);
            st.flow = r.state == DwRun.RUN;
            st.speed = k.mode == DwModel.STEADY ? Math.min(1.6f, 0.25f + k.burstHz / 10f) : 0.6f;
        }
    }

    /** Done: the zones that worked, softly lit in the program's colour. */
    static final class Done implements DwArt.Source {
        final DwScreen s;

        Done(DwScreen s) {
            this.s = s;
        }

        @Override
        public void fill(DwArt.Body.State st, long now) {
            for (int z = 0; z < DwModel.ZONES; z++) {
                st.on[z] = s.run.zoneOn[z];
                st.live[z] = s.run.zoneOn[z] ? 0.45f + 0.15f * (float) Math.sin(now / 1200.0) : 0f;
            }
            st.color = s.prog != null ? s.prog.color : DwArt.CYAN;
            st.flow = true;
            st.mode = DwArt.Body.State.SETTLE;
            st.speed = 0.3f;
        }
    }

    // ================================================================ avatar

    /** The client's photo in a circle, or the initials on the brand's gradient. */
    static final class Avatar extends View {
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final String initials;
        private final int c1, c2;
        private Bitmap photo;

        Avatar(android.content.Context c, String name, String url, long id) {
            super(c);
            String[] parts = name.trim().split("\\s+");
            String in = "";
            for (int i = 0; i < parts.length && in.length() < 2; i++) {
                if (parts[i].length() > 0) in += parts[i].substring(0, 1).toUpperCase(Locale.getDefault());
            }
            initials = in.length() > 0 ? in : "?";
            int[][] pairs = {{DwArt.CYAN, DwArt.MAGENTA}, {0xFF19D3C5, DwArt.CYAN}, {DwArt.MAGENTA, 0xFF8B5CF6},
                    {0xFF38BDF8, 0xFF6366F1}, {0xFFFF7AB6, 0xFFFFB547}};
            int k = (int) (Math.abs(id) % pairs.length);
            c1 = pairs[k][0];
            c2 = pairs[k][1];
            try {
                // the client's photo (XemsLocalAvatar keeps it as a file:// square JPEG)
                if (url != null && url.startsWith("file://")) {
                    Bitmap b = android.graphics.BitmapFactory.decodeFile(android.net.Uri.parse(url).getPath());
                    photo = b != null ? Bitmap.createScaledBitmap(b, 120, 120, true) : null;
                }
            } catch (Throwable ignored) {
                photo = null;
            }
        }

        @Override
        protected void onDraw(Canvas c) {
            float s = Math.min(getWidth(), getHeight());
            if (photo != null) {
                android.graphics.BitmapShader sh = new android.graphics.BitmapShader(photo, Shader.TileMode.CLAMP,
                        Shader.TileMode.CLAMP);
                android.graphics.Matrix m = new android.graphics.Matrix();
                m.setScale(s / photo.getWidth(), s / photo.getHeight());
                sh.setLocalMatrix(m);
                p.setShader(sh);
                c.drawCircle(s / 2, s / 2, s / 2, p);
                p.setShader(null);
                return;
            }
            p.setShader(new LinearGradient(0, 0, s, s, c1, c2, Shader.TileMode.CLAMP));
            c.drawCircle(s / 2, s / 2, s / 2, p);
            p.setShader(null);
            p.setColor(Color.WHITE);
            p.setTextAlign(Paint.Align.CENTER);
            p.setTextSize(s * 0.36f);
            p.setFakeBoldText(true);
            c.drawText(initials, s / 2, s / 2 + s * 0.13f, p);
        }
    }
}
