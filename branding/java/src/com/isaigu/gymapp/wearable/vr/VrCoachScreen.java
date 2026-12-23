package com.isaigu.gymapp.wearable.vr;

import android.app.Activity;
import android.content.DialogInterface;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.isaigu.gymapp.widget.XemsGuard;
import com.isaigu.gymapp.widget.XemsLang;
import com.isaigu.gymapp.widget.XemsUi;

/**
 * "Пулт VR" — the trainer leads a client who wears the headset and the suit (owner, 2026-12). Landscape, full screen:
 * left the client live from above ({@link VrTwinView}, tap the floor = "come here"), right what the trainer does,
 * most urgent first:
 * <ol>
 * <li>EMS — ❚❚ / ▶ of the training (the real stop of the impulses) and the strength ceiling while the game drives;</li>
 * <li>the game — start / pause / go on, level − / +, finish; skip or show the explanation, the next song, room;</li>
 * <li>orientation — "Центрирай" (ahead = where the client looks now, the middle = where they stand),
 * "Върни в средата" (a gold ring on the middle);</li>
 * <li>say — one-tap messages in front of the client's eyes (the headset is loud; this always reaches them).</li>
 * </ol>
 * Footer: "Картина от очите" ({@link VrCoachOverlay}: Meta's cast with this pult floating over it). Opens by itself
 * at the game's first VIEW ({@link VrCoach#onLink}). No lambdas / anonymous classes (dx).
 */
public final class VrCoachScreen {
    private static final long REFRESH_MS = 250L;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    static final String[][] SAY = {
            {"Браво! 💪", "Great! 💪"},
            {"Дишай спокойно", "Breathe calmly"},
            {"Свий коленете", "Bend your knees"},
            {"По-силно!", "Harder!"},
            {"Гледай напред", "Look ahead"},
            {"Отпусни раменете", "Relax your shoulders"},
            {"Още малко!", "A little more!"},
            {"Почивка — пий вода", "Rest — drink water"},
    };

    private static XemsUi.Shell shell;
    private static Activity activity;
    private static VrTwinView twin;
    private static TextView state;
    private static TextView numbers;
    private static TextView emsStop;
    private static TextView emsStart;
    private static XemsUi.Stepper ceiling;
    private static TextView ceilingHint;
    private static TextView gStart;
    private static TextView gPause;
    private static TextView gResume;
    private static TextView sent;
    private static Refresh refresh;
    /** Our game (commands) vs a game with only the layer's pose (boxing): which sections show. */
    private static LinearLayout gameSec;
    private static LinearLayout saySec;
    private static LinearLayout boxSec;
    private static View middleBtn;
    private static TextView placeHint;
    private static TextView boxBig;
    private static TextView boxPace;
    private static TextView boxTaken;
    private static TextView boxCue;

    private VrCoachScreen() {}

    public static boolean isShown() {
        XemsUi.Shell s = shell;
        return s != null && s.dialog.isShowing();
    }

    public static void open(Activity a) {
        if (a == null) {
            return;
        }
        try {
            build(a);
        } catch (Throwable t) {
            XemsGuard.report("VrCoachScreen.open", t);
        }
    }

    private static void build(Activity a) {
        if (isShown()) {
            return;
        }
        activity = a;
        VrSettings.load(a);
        XemsUi.Shell s = XemsUi.shell(a, tr("Пулт VR", "VR coach"), "", 1600);
        shell = s;
        XemsUi.fullScreen(s);
        s.info.setVisibility(View.VISIBLE);
        s.info.setOnClickListener(new Click(Click.INFO));
        int h = a.getResources().getDisplayMetrics().heightPixels;
        int bodyH = (int) (h * 0.74f);

        LinearLayout cols = XemsUi.horizontal(a);
        cols.setBaselineAligned(false);

        // Left: the client, live.
        LinearLayout left = XemsUi.vertical(a);
        LinearLayout top = XemsUi.horizontal(a);
        top.setGravity(Gravity.CENTER_VERTICAL);
        state = XemsUi.text(a, "", 22, XemsUi.TEXT, true);
        top.addView(state, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        numbers = XemsUi.text(a, "", 14, XemsUi.MUTED, false);
        top.addView(numbers);
        left.addView(top);
        twin = new VrTwinView(a, false);
        LinearLayout.LayoutParams tp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
        tp.topMargin = XemsUi.dp(a, 8);
        left.addView(twin, tp);
        cols.addView(left, new LinearLayout.LayoutParams(0, bodyH, 1.35f));

        // Right: what the trainer does.
        ScrollView sv = new ScrollView(a);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout right = XemsUi.vertical(a);
        sv.addView(right);
        LinearLayout.LayoutParams rp = new LinearLayout.LayoutParams(0, bodyH, 1f);
        rp.leftMargin = XemsUi.dp(a, 20);
        cols.addView(sv, rp);

        right.addView(XemsUi.label(a, tr("Костюм", "Suit")));
        LinearLayout ems = XemsUi.horizontal(a);
        ems.setGravity(Gravity.CENTER_VERTICAL);
        FrameLayout emsBtn = new FrameLayout(a);
        emsStop = XemsUi.button(a, tr("❚❚ Спри ЕМС", "❚❚ Stop EMS"), XemsUi.DANGER_BTN);
        emsStop.setOnClickListener(new Click(Click.EMS));
        emsStart = XemsUi.button(a, tr("▶ Пусни ЕМС", "▶ Start EMS"), XemsUi.PRIMARY);
        emsStart.setOnClickListener(new Click(Click.EMS));
        emsBtn.addView(emsStop);
        emsBtn.addView(emsStart);
        ems.addView(emsBtn, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        ceiling = XemsUi.stepper(a, "—", tr("таван", "ceiling"), 20, new Step());
        LinearLayout.LayoutParams cp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        cp.leftMargin = XemsUi.dp(a, 10);
        ems.addView(ceiling.view, cp);
        right.addView(ems, XemsUi.matchWrap(a, 6));
        ceilingHint = XemsUi.text(a, "", 12, XemsUi.HINT, false);
        right.addView(ceilingHint, XemsUi.matchWrap(a, 4));

        boxSec = boxSection(a);
        right.addView(boxSec, XemsUi.matchWrap(a, 0));

        gameSec = XemsUi.vertical(a);
        right.addView(gameSec, XemsUi.matchWrap(a, 0));
        gameSec.addView(XemsUi.label(a, tr("Играта", "The game")), XemsUi.matchWrap(a, 14));
        LinearLayout g = XemsUi.horizontal(a);
        FrameLayout gBtn = new FrameLayout(a);
        gStart = XemsUi.button(a, tr("▶ Старт", "▶ Start"), XemsUi.PRIMARY);
        gStart.setOnClickListener(new Click(Click.START));
        gPause = XemsUi.button(a, tr("❚❚ Пауза", "❚❚ Pause"), XemsUi.SECONDARY);
        gPause.setOnClickListener(new Click(Click.PAUSE));
        gResume = XemsUi.button(a, tr("▶ Продължи", "▶ Go on"), XemsUi.PRIMARY);
        gResume.setOnClickListener(new Click(Click.RESUME));
        gBtn.addView(gStart);
        gBtn.addView(gPause);
        gBtn.addView(gResume);
        g.addView(gBtn, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.3f));
        g.addView(small(a, tr("Ниво −", "Level −"), Click.LEVEL_DOWN), XemsUi.weight(1f, 8, a));
        g.addView(small(a, tr("Ниво +", "Level +"), Click.LEVEL_UP), XemsUi.weight(1f, 8, a));
        g.addView(small(a, tr("■ Край", "■ Finish"), Click.FINISH), XemsUi.weight(1f, 8, a));
        gameSec.addView(g, XemsUi.matchWrap(a, 6));
        LinearLayout[] holder = new LinearLayout[1];
        gameSec.addView(XemsUi.chipRow(a, holder), XemsUi.matchWrap(a, 8));
        chip(a, holder[0], tr("⏭ Прескочи обяснението", "⏭ Skip the explanation"), Click.SKIP);
        chip(a, holder[0], tr("? Покажи обяснението", "? Show the explanation"), Click.TUTORIAL);
        chip(a, holder[0], tr("♫ Друга песен", "♫ Next song"), Click.TRACK);
        chip(a, holder[0], tr("↻ Друга зала", "↻ Next room"), Click.ROOM);

        right.addView(XemsUi.label(a, tr("Посока и място", "Direction and place")), XemsUi.matchWrap(a, 14));
        LinearLayout o = XemsUi.horizontal(a);
        o.addView(small(a, tr("⌖ Центрирай", "⌖ Centre"), Click.RECENTER), XemsUi.weight(1f, 0, a));
        middleBtn = small(a, tr("◎ Върни в средата", "◎ Back to the middle"), Click.MIDDLE);
        o.addView(middleBtn, XemsUi.weight(1f, 8, a));
        right.addView(o, XemsUi.matchWrap(a, 6));
        placeHint = XemsUi.text(a, "", 12, XemsUi.HINT, false);
        right.addView(placeHint, XemsUi.matchWrap(a, 4));

        saySec = XemsUi.vertical(a);
        right.addView(saySec, XemsUi.matchWrap(a, 0));

        LinearLayout sayHead = XemsUi.horizontal(a);
        sayHead.setGravity(Gravity.CENTER_VERTICAL);
        sayHead.addView(XemsUi.label(a, tr("Кажи му (пред очите)", "Tell them (in front of the eyes)")),
                new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        sent = XemsUi.text(a, "", 12.5f, XemsUi.GO_TEXT, true);
        sayHead.addView(sent);
        saySec.addView(sayHead, XemsUi.matchWrap(a, 14));
        LinearLayout grid = XemsUi.vertical(a);
        LinearLayout row = null;
        for (int i = 0; i < SAY.length; i++) {
            if (i % 2 == 0) {
                row = XemsUi.horizontal(a);
                grid.addView(row, XemsUi.matchWrap(a, i == 0 ? 0 : 8));
            }
            TextView b = XemsUi.button(a, tr(SAY[i][0], SAY[i][1]), XemsUi.SECONDARY);
            b.setOnClickListener(new Say(i));
            row.addView(b, XemsUi.weight(1f, i % 2 == 0 ? 0 : 8, a));
        }
        saySec.addView(grid, XemsUi.matchWrap(a, 6));

        s.body.addView(cols, XemsUi.matchWrap(a, 2));

        TextView cast = XemsUi.button(a, tr("📺 Картина от очите", "📺 The client's own view"), XemsUi.GHOST);
        cast.setOnClickListener(new Click(Click.CAST));
        s.footer.addView(cast);
        TextView haptics = XemsUi.button(a, tr("⚙ VR хаптика", "⚙ VR haptics"), XemsUi.GHOST);
        haptics.setOnClickListener(new Click(Click.HAPTICS));
        s.footer.addView(haptics);
        s.footer.addView(XemsUi.spacer(a), new LinearLayout.LayoutParams(0, 1, 1f));
        TextView done = XemsUi.button(a, tr("Готово", "Done"), XemsUi.PRIMARY);
        done.setOnClickListener(new Click(Click.DONE));
        s.footer.addView(done, new LinearLayout.LayoutParams(XemsUi.dp(a, 200), ViewGroup.LayoutParams.WRAP_CONTENT));

        s.dialog.setOnDismissListener(new Dismiss(s));
        s.dialog.show();
        refreshNow();
        refresh = new Refresh();
        MAIN.postDelayed(refresh, REFRESH_MS);
    }

    /**
     * Boxing (a game with only the layer's pose): the round in numbers, the trainer's cue in the client's hand
     * (the controller vibrates — the headset is loud, a touch always gets through) and the hit test.
     */
    private static LinearLayout boxSection(Activity a) {
        LinearLayout b = XemsUi.vertical(a);
        LinearLayout head = XemsUi.horizontal(a);
        head.setGravity(Gravity.CENTER_VERTICAL);
        head.addView(XemsUi.label(a, tr("Рундът", "The round")), new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        TextView round = XemsUi.chip(a, tr("↺ Нов рунд", "↺ New round"), false, VrPanel.TINT);
        round.setOnClickListener(new Click(Click.ROUND));
        head.addView(round);
        b.addView(head, XemsUi.matchWrap(a, 14));
        LinearLayout nums = XemsUi.horizontal(a);
        nums.setGravity(Gravity.BOTTOM);
        boxBig = XemsUi.text(a, "", 26, XemsUi.TEXT, true);
        nums.addView(boxBig, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        boxPace = XemsUi.text(a, "", 15, XemsUi.MUTED, true);
        nums.addView(boxPace);
        b.addView(nums, XemsUi.matchWrap(a, 4));
        boxTaken = XemsUi.text(a, "", 14, XemsUi.MUTED, false);
        b.addView(boxTaken, XemsUi.matchWrap(a, 2));

        LinearLayout cueHead = XemsUi.horizontal(a);
        cueHead.setGravity(Gravity.CENTER_VERTICAL);
        cueHead.addView(XemsUi.label(a, tr("Сигнал в ръката (вибрира)", "Cue in the hand (vibrates)")),
                new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        boxCue = XemsUi.text(a, "", 12.5f, XemsUi.GO_TEXT, true);
        cueHead.addView(boxCue);
        b.addView(cueHead, XemsUi.matchWrap(a, 14));
        LinearLayout cue = XemsUi.horizontal(a);
        cue.addView(small(a, tr("📳 Лява", "📳 Left"), Click.BUZZ_L), XemsUi.weight(1f, 0, a));
        cue.addView(small(a, tr("📳📳 Двете", "📳📳 Both"), Click.BUZZ_BOTH), XemsUi.weight(1f, 8, a));
        cue.addView(small(a, tr("📳 Дясна", "📳 Right"), Click.BUZZ_R), XemsUi.weight(1f, 8, a));
        b.addView(cue, XemsUi.matchWrap(a, 6));
        b.addView(XemsUi.text(a, tr("Уговорете знака преди рунда: лява / дясна = удари с нея, двете = гард и назад",
                "Agree on it before the round: left / right = punch with it, both = guard up and step back"),
                12, XemsUi.HINT, false), XemsUi.matchWrap(a, 4));
        TextView hit = small(a, tr("👊 Удар във VR — сила и усещане", "👊 VR hit — strength and feel"), Click.HIT);
        b.addView(hit, XemsUi.matchWrap(a, 10));
        return b;
    }

    private static TextView small(Activity a, String label, int what) {
        TextView b = XemsUi.button(a, label, XemsUi.SECONDARY);
        b.setOnClickListener(new Click(what));
        return b;
    }

    private static void chip(Activity a, LinearLayout row, String label, int what) {
        TextView c = XemsUi.chip(a, label, false, VrPanel.TINT);
        c.setOnClickListener(new Click(what));
        XemsUi.addChip(a, row, c);
    }

    // ================================================================ state

    private static void refreshNow() {
        if (!isShown()) {
            return;
        }
        VrView v = VrCoach.view();
        XemsUi.Shell s = shell;
        s.badge.setVisibility(View.VISIBLE);
        if (v == null && VrBox.active()) {
            XemsUi.setBadge(s.badge, "● " + tr("Удари на живо", "Hits live"), XemsUi.GO_TEXT);
            state.setText(tr("▶ Бокс — броят се ударите", "▶ Boxing — hits are counted"));
            numbers.setText(tr("без схема: играта не праща поза", "no picture: the game sends no pose"));
        } else if (v == null) {
            XemsUi.setBadge(s.badge, tr("Няма връзка", "Not linked"), XemsUi.HINT);
            state.setText(VrDrive.isLinked() ? tr("Очилата са свързани — играта не праща картина",
                    "Headset linked — the game sends no picture") : tr("Чака XEMS Studio", "Waiting for XEMS Studio"));
            numbers.setText("");
        } else {
            XemsUi.setBadge(s.badge, "● " + tr("На живо", "Live"), XemsUi.GO_TEXT);
            state.setText(stateText(v));
            numbers.setText(numbersText(v));
        }
        boolean running = VrCoach.emsRunning();
        emsStop.setVisibility(running ? View.VISIBLE : View.INVISIBLE);
        emsStart.setVisibility(running ? View.INVISIBLE : View.VISIBLE);
        int c = VrCoach.ceiling();
        ceiling.set(c >= 0 ? c + "%" : "—", tr("таван", "ceiling"));
        ceiling.view.setAlpha(c >= 0 ? 1f : 0.45f);
        ceilingHint.setText(c >= 0
                ? tr("Ударите в играта движат силата до тавана · сега " + Math.max(0, VrDrive.liveApplied()) + "%",
                "Hits in the game move the strength up to the ceiling · now " + Math.max(0, VrDrive.liveApplied()) + "%")
                : tr("Таванът се мени, докато играта води силата на пуснат ред", "The ceiling changes while the game drives a running row"));
        if (VrSound.INSTANCE.active(System.nanoTime()) && VrSettings.sound() != VrSettings.SOUND_OFF) {
            ceilingHint.append("\n" + VrPanel.soundText());
        }
        // boxing: the layer's pose, or (a Meta Store game, not patchable) only the zone hits of the bHaptics listener
        boolean box = v != null ? v.layer : VrBox.active() || VrBox.any();
        boxSec.setVisibility(box ? View.VISIBLE : View.GONE);
        gameSec.setVisibility(box ? View.GONE : View.VISIBLE);
        saySec.setVisibility(box ? View.GONE : View.VISIBLE);
        middleBtn.setVisibility(box ? View.GONE : View.VISIBLE);
        placeHint.setText(box
                ? tr("⌖ = картината тук: средата е където стои, напред е където гледа. Самата игра се центрира в "
                + "очилата: задръж бутона Meta на десния контролер.", "⌖ = the picture here: the middle is where they "
                + "stand, ahead is where they look. The game itself centres on the headset: hold the Meta button.")
                : tr("Докосни пода на картината — там светва златен кръг „Ела тук“",
                "Tap the floor in the picture — a gold \"come here\" ring lights up there"));
        if (box) {
            refreshBox();
        }
        boolean playing = v != null && v.playing();
        boolean paused = v != null && v.paused();
        gStart.setVisibility(!playing && !paused ? View.VISIBLE : View.INVISIBLE);
        gPause.setVisibility(playing && !paused ? View.VISIBLE : View.INVISIBLE);
        gResume.setVisibility(paused ? View.VISIBLE : View.INVISIBLE);
    }

    private static void refreshBox() {
        int l = VrBox.punchL;
        int r = VrBox.punchR;
        boxBig.setText(tr("👊 " + (l + r) + " удара", "👊 " + (l + r) + " punches") + "   "
                + tr("Л " + l + " · Д " + r, "L " + l + " · R " + r));
        int pw = VrBox.power();
        boxPace.setText(VrBox.punches() > 0 ? VrBox.perMinute() + tr("/мин", "/min")
                + (pw >= 0 ? tr(" · сила ", " · power ") + pw + "%" : "") : "");
        boxTaken.setText(VrBox.any()
                ? tr("Поети: глава " + VrBox.head + " · тяло " + VrBox.body + " · в гарда " + VrBox.blocked,
                "Taken: head " + VrBox.head + " · body " + VrBox.body + " · on the guard " + VrBox.blocked)
                : tr("Още няма удари — броят се от хаптиката на играта", "No hits yet — counted from the game's haptics"));
    }

    static String stateText(VrView v) {
        if (v.layer) {
            String n = VrDrive.shortAppName();
            return "▶ " + (n == null || n.isEmpty() ? tr("Играта в очилата", "The headset game") : n);
        }
        if (v.paused()) {
            return tr("❚❚ Пауза", "❚❚ Paused") + " · " + tr("ниво ", "level ") + v.level;
        }
        switch (v.st) {
            case VrView.ST_PLAY:
                return "▶ " + tr("Играе · ниво ", "Playing · level ") + v.level;
            case VrView.ST_COUNTDOWN:
                return tr("Брои до старта", "Counting down");
            case VrView.ST_TUTORIAL:
            case VrView.ST_PRACTICE:
                return tr("Учи правилата", "Learning the rules");
            case VrView.ST_SUMMARY:
                return tr("Резултат от нивото", "Level result");
            default:
                return tr("В менюто", "In the menu");
        }
    }

    private static String numbersText(VrView v) {
        StringBuilder b = new StringBuilder();
        if (v.leftS >= 0 && v.playing()) {
            b.append(String.format(java.util.Locale.US, "%d:%02d ", v.leftS / 60, v.leftS % 60)).append(tr("остават", "left"));
        }
        if (v.score > 0) {
            if (b.length() > 0) b.append("  ·  ");
            b.append(v.score).append(tr(" т.", " pts"));
        }
        if (v.combo > 2) {
            b.append("  ·  ").append(tr("серия ", "combo ")).append(v.combo);
        }
        return b.toString();
    }

    private static void flashSent(String what) {
        if (sent != null) {
            sent.setText(what);
            sent.removeCallbacks(CLEAR_SENT);
            sent.postDelayed(CLEAR_SENT, 2500);
        }
    }

    private static final ClearSent CLEAR_SENT = new ClearSent();

    private static void flashCue(String what) {
        if (boxCue != null) {
            boxCue.setText(what);
            boxCue.removeCallbacks(CLEAR_SENT);
            boxCue.postDelayed(CLEAR_SENT, 2500);
        }
    }

    static void cue(int hand, int count) {
        if (VrCoach.buzz(hand, count)) {
            flashCue("✓ " + tr("Вибрира", "Buzzed"));
        } else if (activity != null) {
            android.widget.Toast.makeText(activity, tr("Очилата не са свързани", "The headset is not linked"),
                    android.widget.Toast.LENGTH_SHORT).show();
        }
    }

    static final class ClearSent implements Runnable {
        @Override
        public void run() {
            if (sent != null) sent.setText("");
            if (boxCue != null) boxCue.setText("");
        }
    }

    /** A game command; says so when no game listens. */
    static boolean cmd(int op, int arg, int value) {
        boolean ok = VrCoach.send(op, arg, value, null);
        if (!ok) {
            notLinked(activity);
        }
        return ok;
    }

    static void notLinked(android.content.Context c) {
        if (c != null) {
            android.widget.Toast.makeText(c, tr("Играта не е свързана — пусни XEMS Studio в очилата",
                    "The game is not linked — start XEMS Studio on the headset"), android.widget.Toast.LENGTH_SHORT).show();
        }
    }

    private static String tr(String bg, String en) {
        return XemsLang.tr(bg, en);
    }

    // ================================================================ handlers (named, dx-safe)

    static final class Click implements View.OnClickListener {
        static final int INFO = 0, EMS = 1, START = 2, PAUSE = 3, RESUME = 4, LEVEL_DOWN = 5, LEVEL_UP = 6,
                FINISH = 7, SKIP = 8, TUTORIAL = 9, TRACK = 10, ROOM = 11, RECENTER = 12, MIDDLE = 13, CAST = 14,
                HAPTICS = 15, DONE = 16, ROUND = 17, BUZZ_L = 18, BUZZ_R = 19, BUZZ_BOTH = 20, HIT = 21;
        private final int what;

        Click(int what) {
            this.what = what;
        }

        @Override
        public void onClick(View v) {
            try {
                XemsUi.haptic(v);
                switch (what) {
                    case INFO:
                        VrCoachInfo.show(activity);
                        break;
                    case EMS:
                        VrCoach.emsPlayPause();
                        break;
                    case START:
                        cmd(VrWire.CMD_START, 0, 0);
                        break;
                    case PAUSE:
                        cmd(VrWire.CMD_PAUSE, 1, 0);
                        break;
                    case RESUME:
                        cmd(VrWire.CMD_PAUSE, 0, 0);
                        break;
                    case LEVEL_DOWN:
                        cmd(VrWire.CMD_LEVEL, 0, -1);
                        break;
                    case LEVEL_UP:
                        cmd(VrWire.CMD_LEVEL, 0, 1);
                        break;
                    case FINISH:
                        cmd(VrWire.CMD_FINISH, 0, 0);
                        break;
                    case SKIP:
                        cmd(VrWire.CMD_SKIP, 0, 0);
                        break;
                    case TUTORIAL:
                        cmd(VrWire.CMD_TUTORIAL, 0, 0);
                        break;
                    case TRACK:
                        cmd(VrWire.CMD_TRACK, 0, 1);
                        break;
                    case ROOM:
                        cmd(VrWire.CMD_ROOM, 0, 0);
                        break;
                    case RECENTER:
                        if (VrCoach.centreTwin()) {
                            flashCue(tr("✓ Картината е центрирана", "✓ Picture centred"));
                        } else if (cmd(VrWire.CMD_RECENTER, 0, 0)) {
                            flashSent(tr("✓ Центрирано", "✓ Centred"));
                        }
                        break;
                    case ROUND:
                        VrBox.reset();
                        flashCue(tr("✓ Нов рунд", "✓ New round"));
                        break;
                    case BUZZ_L:
                        cue(VrWire.HAND_LEFT, 1);
                        break;
                    case BUZZ_R:
                        cue(VrWire.HAND_RIGHT, 1);
                        break;
                    case BUZZ_BOTH:
                        cue(VrWire.HAND_BOTH, 2);
                        break;
                    case HIT:
                        VrHitPanel.open(activity);
                        break;
                    case MIDDLE:
                        if (cmd(VrWire.CMD_MARK, 1, 0) && twin != null) twin.markMiddle();
                        break;
                    case CAST:
                        VrCoachOverlay.startCast(activity);
                        break;
                    case HAPTICS:
                        VrPanel.openSettings(activity);
                        break;
                    case DONE:
                        shell.dialog.dismiss();
                        break;
                    default:
                }
                refreshNow();
            } catch (Throwable t) {
                XemsGuard.report("VrCoachScreen.click", t);
            }
        }
    }

    static final class Say implements View.OnClickListener {
        private final int i;

        Say(int i) {
            this.i = i;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            String text = tr(SAY[i][0], SAY[i][1]);
            if (VrCoach.say(text)) {
                flashSent("✓ " + tr("Изпратено", "Sent"));
            } else {
                notLinked(activity);
            }
        }
    }

    static final class Step implements XemsUi.OnStep {
        @Override
        public void onStep(int direction) {
            VrCoach.strength(direction * 2);
            refreshNow();
        }
    }

    static final class Refresh implements Runnable {
        @Override
        public void run() {
            if (refresh != this || !isShown()) {
                return;
            }
            try {
                refreshNow();
            } catch (Throwable t) {
                XemsGuard.report("VrCoachScreen.refresh", t);
            }
            MAIN.postDelayed(this, REFRESH_MS);
        }
    }

    static final class Dismiss implements DialogInterface.OnDismissListener {
        private final XemsUi.Shell s;

        Dismiss(XemsUi.Shell s) {
            this.s = s;
        }

        @Override
        public void onDismiss(DialogInterface d) {
            if (shell == s) {
                shell = null;
                refresh = null;
                twin = null;
                boxSec = null;
            }
        }
    }
}
