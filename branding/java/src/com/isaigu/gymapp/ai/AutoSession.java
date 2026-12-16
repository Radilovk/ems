package com.isaigu.gymapp.ai;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.view.View;

import com.isaigu.gymapp.bean.ProgramDataBean;
import com.isaigu.gymapp.bean.TrainUser;
import com.isaigu.gymapp.train.TrainItemManager;
import com.isaigu.gymapp.train.model.TrainItem;
import com.isaigu.gymapp.train.utils.MasterStrengthControl;
import com.isaigu.gymapp.train.utils.MusicSync;
import com.isaigu.gymapp.wearable.NotifyWearableBridge;
import com.isaigu.gymapp.wearable.WearableBleDiagLog;
import com.isaigu.gymapp.wearable.WearableConfig;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * Android side of the automatic mode: owns the {@link AutoEngine}, writes each cycle to every
 * participant row with that row's own limits, and keeps manual changes on the main screen
 * inside the limits (spec §8). Entry points: {@link #onPulseCycle} and {@link #onHeartRate}
 * (called from {@link AiSession}'s hooks), the "Авто" tile ({@link AutoUi#open}).
 */
public final class AutoSession {
    public enum Stage { IDLE, SETUP, CALIB, RUNNING, REPORT }

    public static final String OWNER_BAND = "auto";
    private static final long TICK_MS = 250L;
    private static final String PREFS = "auto_session";
    private static final long GUARD_TOAST_GAP_MS = 3500L;
    /** Calibration: strength units a row may rise per second (G3 spirit). */
    private static final double CALIB_RISE_PER_S = 5.0;

    /** One participant row: its client, limits, calibration and the person's own changes. */
    static final class Row {
        TrainItem item;
        long userId;
        String name = "";
        AutoModel.Input input;
        AutoModel.Plan plan;
        String block;
        int cal;
        double user = 1.0;
        final int[] zoneOffset = new int[AutoModel.CHANNELS];
        /** Each channel's share set at the calibration (owner, 1.1.315), % of what the program asks; 100 = as is. */
        final int[] zoneRatio = full(AutoModel.CHANNELS, 100);
        int lastStrength = -1;
        /** The strength of its last working impulse (not the 0 of a rest) and that cycle's share of the program. */
        int working;
        double workFrac;
        int writtenStrength = -1;
        int[] writtenZones;
        double raiseBudget = AutoLimits.RAISE_PER_CYCLE;
        /** The strength this client last trained at (AutoHistory), 0 = none — offered, never started on. */
        int prev;
        /** "↗ как миналия път": the calibration rises to this at the calibration's pace; −1 = none. */
        int target = -1;
    }

    private static int[] full(int n, int v) {
        int[] a = new int[n];
        Arrays.fill(a, v);
        return a;
    }

    /** The leader's energy model (kcal): his data, the impulses the suit really gives, the heart, the exercise. */
    private static AiEnergy energy;
    private static boolean epocClosed;
    /** Pulse width the calibration ran at (the tolerated charge is measured there). */
    private static int calPw = 350;

    private static TrainItemManager manager;
    private static View panelRoot;
    private static Stage stage = Stage.IDLE;

    private static AutoModel.Input input = new AutoModel.Input();
    private static AutoModel.Plan plan;
    private static AutoEngine engine;
    /** The session's exercises (active template programs), null otherwise. */
    private static AutoTemplates.Script script;
    private static final List<Row> rows = new ArrayList<Row>();
    private static AutoEngine.Cmd written;
    private static AutoEngine.Cmd lastApplied;
    private static boolean zeroed;
    private static long lastTickMs;
    /** Seconds of impulses in this calibration (SafeLimits.CALIB_MAX_S). */
    private static double calibRunS;
    private static long lastGuardToastMs;
    private static boolean recorded;
    private static String lastNotice = "";
    public static final int INFO = 0;
    public static final int LIMIT = 1;
    public static final int SAFETY = 2;
    private static int lastNoticeKind;
    private static long lastNoticeMs;
    // engine events already announced
    private static int seenCorridorExt;
    private static int seenDoseExt;
    private static boolean seenDoseStop;
    private static long hrNearMs;
    // first-use tips (info hints): on / off and the ones already shown (prefs "auto_tips")
    private static final String TIPS_PREFS = "auto_tips";
    private static boolean tipsOn = true;
    private static final java.util.Set<String> seenTips = new java.util.HashSet<String>();

    // heart rate before the start (resting estimate) and live
    private static final int[] restRing = new int[40];
    private static final long[] restRingMs = new long[40];
    private static int restCount;
    private static int lastBandHr = -1;
    private static long lastBandHrMs;

    private static final Handler handler = new Handler(Looper.getMainLooper());
    private static final Runnable ticker = new Ticker();
    private static final Runnable goNow = new GoNow();
    /** The leader row's last impulse hook: the countdown ends with the device's next impulse when it can. */
    private static long lastHookMs;
    /** Countdowns already announced (beeps scheduled) — by their go time. */
    private static long beepsForGoMs;
    private static AutoEngine.Forecast forecast;
    private static double forecastScale = 1.0;
    private static boolean forecastDouble;
    private static long forecastMs;

    private AutoSession() {}

    // ================================================================ hooks

    static void attach(View root, TrainItemManager itemManager) {
        panelRoot = root;
        manager = itemManager;
    }

    public static void onPulseCycle(TrainItem item) {
        try {
            if (item != null && stage == Stage.CALIB && item == leader()) {
                lastHookMs = System.currentTimeMillis();          // the face studio's picture follows the calibration too
                return;
            }
            if (item == null || item != leader() || stage != Stage.RUNNING || engine == null) {
                return;
            }
            long now = System.currentTimeMillis();
            lastHookMs = now;
            AutoEngine.State before = engine.getState();
            AutoEngine.Cmd c = engine.onCycle(now);
            if (before == AutoEngine.State.COUNTDOWN && engine.getState() == AutoEngine.State.RUN) {
                onGo(now);
            } else if (c != null && c != written) {
                applyCycle(c);
            } else if (before == AutoEngine.State.RUN && engine.getState() != AutoEngine.State.RUN) {
                zeroOutput();                    // the set ended on this impulse: nothing more goes out
                onStateChange(before, now);
            }
        } catch (Throwable t) {
            WearableBleDiagLog.log("auto", "onPulseCycle: " + t);
        }
    }

    public static void onHeartRate(int bpm) {
        try {
            long now = System.currentTimeMillis();
            lastBandHr = bpm;
            lastBandHrMs = now;
            if (stage == Stage.SETUP || stage == Stage.CALIB) {
                int i = restCount % restRing.length;
                restRing[i] = bpm;
                restRingMs[i] = now;
                restCount++;
            }
            if (engine != null && stage == Stage.RUNNING) {
                engine.onHr(now, bpm);
            }
        } catch (Throwable t) {
            WearableBleDiagLog.log("auto", "onHeartRate: " + t);
        }
    }

    /** True while the automatic mode drives the output (the pulse module keeps its hands off). */
    public static boolean ownsOutput() {
        return stage == Stage.CALIB || (stage == Stage.RUNNING && engine != null
                && engine.getState() != AutoEngine.State.DONE
                && engine.getState() != AutoEngine.State.STOPPED);
    }

    public static boolean isActive() {
        return stage != Stage.IDLE;
    }

    // ================================================================ reads

    public static Stage getStage() {
        return stage;
    }

    public static AutoModel.Input getInput() {
        return input;
    }

    public static AutoModel.Plan getPlan() {
        return plan;
    }

    public static AutoEngine getEngine() {
        return engine;
    }

    static List<Row> getRows() {
        return rows;
    }

    public static int getLastBandHr() {
        return System.currentTimeMillis() - lastBandHrMs < 10000L ? lastBandHr : -1;
    }

    public static String getLastNotice() {
        return lastNotice;
    }

    // ================================================================ tips

    /** Info hints on (first use of each key control); limits and safety are shown anyway. */
    public static boolean tipsOn() {
        return tipsOn;
    }

    /** Off: only limit / safety hints. On again: every tip shows once more. */
    public static void setTips(Context c, boolean on) {
        tipsOn = on;
        if (on) {
            seenTips.clear();
        }
        saveTips(c);
    }

    /** A tip not shown yet (and tips are on). */
    public static boolean isNewTip(String key) {
        return tipsOn && key != null && !seenTips.contains(key);
    }

    public static void markTip(String key) {
        if (key != null && seenTips.add(key)) {
            saveTips(panelRoot != null ? panelRoot.getContext() : null);
        }
    }

    /** An info hint: only the first time this control is used, and only with tips on. */
    static void tip(String key, String text, long now) {
        if (!isNewTip(key)) {
            return;
        }
        markTip(key);
        notice(text, INFO, now);
    }

    private static void loadTips(Context c) {
        if (c == null) {
            return;
        }
        try {
            SharedPreferences p = c.getSharedPreferences(TIPS_PREFS, Context.MODE_PRIVATE);
            tipsOn = p.getBoolean("on", true);
            seenTips.clear();
            for (String k : p.getString("seen", "").split(",")) {
                if (k.length() > 0) {
                    seenTips.add(k);
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static void saveTips(Context c) {
        if (c == null) {
            return;
        }
        try {
            StringBuilder sb = new StringBuilder();
            for (String k : seenTips) {
                sb.append(sb.length() > 0 ? "," : "").append(k);
            }
            c.getSharedPreferences(TIPS_PREFS, Context.MODE_PRIVATE).edit()
                    .putBoolean("on", tipsOn).putString("seen", sb.toString()).apply();
        } catch (Throwable ignored) {
        }
    }

    /** {@link #INFO} (a change was taken), {@link #LIMIT} (brought back to a limit), {@link #SAFETY}. */
    public static int getLastNoticeKind() {
        return lastNoticeKind;
    }

    public static long getLastNoticeMs() {
        return lastNoticeMs;
    }

    /** Median of the band's samples in the last 60 s before stimulation, or −1. */
    public static int restHrEstimate() {
        long now = System.currentTimeMillis();
        List<Integer> v = new ArrayList<Integer>();
        for (int i = 0; i < Math.min(restCount, restRing.length); i++) {
            if (now - restRingMs[i] <= 60000L && restRing[i] >= 35 && restRing[i] <= 130) {
                v.add(restRing[i]);
            }
        }
        if (v.size() < 5) {
            return -1;
        }
        java.util.Collections.sort(v);
        return v.get(v.size() / 2);
    }

    public static boolean isBandConfigured(Context c) {
        try {
            return c != null && WearableConfig.isConfigured(c);
        } catch (Throwable t) {
            return false;
        }
    }

    // ================================================================ flow

    /** Text when another automatic mode owns the output, else null. */
    public static String conflict() {
        String other = OutputOwner.conflict(OutputOwner.AUTO);
        if (other != null) {
            return other;
        }
        if (leader() == null) {
            return AiText.t("Добави участник и свържи костюма.", "Add a participant and connect the suit.");
        }
        return null;
    }

    public static void beginSetup(Context c) {
        facePwUs = 0;
        loadOptions(c);
        loadTips(c);
        rows.clear();
        List<TrainItem> list = items();
        long now = System.currentTimeMillis();
        for (TrainItem item : list) {
            Row r = new Row();
            r.item = item;
            r.input = new AutoModel.Input();
            AiProfile p = AiProfile.of(item);
            if (p != null) {
                r.userId = p.userId;
                if (p.sex != null) {
                    r.input.sex = p.sex;
                }
                if (p.age != null) {
                    r.input.age = p.age;
                }
                if (p.weightKg != null) {
                    r.input.weightKg = p.weightKg;
                }
                r.input.heightCm = p.heightCm;
                if (p.fatPct != null) {
                    r.input.fatPct = p.fatPct;
                }
                r.input.channelFat = p.channelFat;
                r.input.readiness = p.readiness;
                r.input.leanKg = p.leanKg;
                r.input.skeletalKg = p.skeletalKg;
                r.input.chMuscle = p.chMuscle;
                r.input.muscleLow = p.muscleLow;
                r.input.fatObese = p.fatObese;
                r.input.measured = p.measured;
                r.input.scaleFocus = p.scaleFocus;
                if (p.fitness != null) {
                    r.input.fitness = p.fitness;
                }
                for (String k : AiScreening.CONTRAINDICATIONS) {
                    r.input.screening.contraindications.put(k, p.contraindications.contains(k));
                }
                r.input.focus = new java.util.HashSet<String>(p.focus);
                r.input.cond = new java.util.HashSet<String>(p.cond);
                r.input.phoneHints = new java.util.HashSet<String>(p.phoneHints);
                r.input.phoneLine = p.phoneLine;
                if (p.cond.contains("diastasis")) {
                    r.input.extra.diastasis = true;
                }
                if (rows.isEmpty()) {
                    input.goal = AutoCatalog.goalOf(p.goal);
                    input.kind = AutoCatalog.kindOf(p.goal);
                    if (p.goal == AiModel.Goal.DRAIN) {
                        input.programId = AutoCatalog.DRAIN;
                    } else if (p.goal == AiModel.Goal.CELLULITE) {
                        input.programId = AutoCatalog.CELLULITE;
                    } else if (p.goal == AiModel.Goal.MASSAGE) {
                        input.programId = AutoCatalog.RECOVERY;
                    }
                }
            } else {
                for (String k : AiScreening.CONTRAINDICATIONS) {
                    r.input.screening.contraindications.put(k, false);
                }
            }
            r.name = nameOf(item);
            AutoHistory.Info h = AutoHistory.of(c, r.userId);
            r.input.sessions = h.sessions;
            r.input.hoursSinceActive = AutoHistory.hoursSince(h.lastActiveMs, now);
            rows.add(r);
        }
        // The leader's client is the one the wizard shows and edits.
        Row lead = rows.isEmpty() ? null : rows.get(0);
        if (lead != null) {
            copyClient(lead.input, input);
        }
        plan = null;
        engine = null;
        restCount = 0;
        stage = Stage.SETUP;
        recorded = false;
        acquireBand(AiSession.activityOf(panelRoot));
        startTicker();
    }

    /** Client fields (not the session options) from → to. */
    static void copyClient(AutoModel.Input from, AutoModel.Input to) {
        to.sex = from.sex;
        to.age = from.age;
        to.weightKg = from.weightKg;
        to.heightCm = from.heightCm;
        to.fatPct = from.fatPct;
        to.channelFat = from.channelFat;
        to.readiness = from.readiness;
        to.leanKg = from.leanKg;
        to.skeletalKg = from.skeletalKg;
        to.chMuscle = from.chMuscle;
        to.muscleLow = from.muscleLow;
        to.fatObese = from.fatObese;
        to.measured = from.measured;
        to.scaleFocus = from.scaleFocus;
        to.fitness = from.fitness;
        to.sessions = from.sessions;
        to.hoursSinceActive = from.hoursSinceActive;
        to.screening = from.screening;
        to.extra = from.extra;
        to.focus = from.focus;
        to.cond = from.cond;
        to.phoneHints = from.phoneHints;
        to.phoneLine = from.phoneLine;
    }

    /** Session options (program, intensity, …) from the wizard → every row. */
    private static void copyOptions(AutoModel.Input from, AutoModel.Input to) {
        to.goal = from.goal;
        to.kind = from.kind;
        to.programId = from.programId;
        to.operator = from.operator;
        to.intensity = from.intensity;
        to.variant = from.variant;
        to.doublePulse = from.doublePulse;
        to.exercises = from.exercises;
        to.totalSeconds = from.totalSeconds;
        to.zoneForce = from.zoneForce;
        to.aiIntensity = from.aiIntensity;
        to.aiSeconds = from.aiSeconds;
    }

    /** The wizard edited the leader's client (height, answers): back into row 0. */
    static void syncLeaderInput() {
        if (!rows.isEmpty()) {
            copyClient(input, rows.get(0).input);
        }
    }

    /** Save the entered height into the client record (it is required from now on). */
    static void saveHeight(Activity a, int cm) {
        input.heightCm = cm;
        syncLeaderInput();
        try {
            TrainItem item = leader();
            if (item == null || item.data == null || item.data.trainUser == null) {
                return;
            }
            TrainUser u = item.data.trainUser;
            u.height = cm;
            Class<?> store = Class.forName("com.isaigu.gymapp.widget.XemsLocalStore");
            for (java.lang.reflect.Method m : store.getDeclaredMethods()) {
                if ("saveUser".equals(m.getName()) && m.getParameterTypes().length == 3) {
                    m.setAccessible(true);
                    m.invoke(null, a, u, Boolean.TRUE);
                    break;
                }
            }
        } catch (Throwable t) {
            WearableBleDiagLog.log("auto", "saveHeight: " + t);
        }
    }

    /** Build the plan for the leader and every other row (same timeline, each row's own limits). */
    public static void buildPlan() {
        syncLeaderInput();
        // time and intensity are the program's (owner, 1.1.336): the soft / intense choice and the minutes are gone
        // … unless the AI brief read a softer / harder approach or named minutes from the trainer's text (1.1.534)
        input.intensity = input.aiIntensity != null ? input.aiIntensity : AutoModel.Intensity.STANDARD;
        input.totalSeconds = input.aiSeconds;
        AutoCatalog.Program p = AutoCatalog.get(input.programId);
        int cap = Integer.MAX_VALUE;
        for (Row r : rows) {
            copyOptions(input, r.input);
            r.block = p != null ? AutoCatalog.blockReason(p, input.goal, r.input) : null;
            if (r.block == null && r.input.heightCm <= 0 && r != rows.get(0)) {
                r.block = AiText.t("Няма ръст в профила", "No height in the client record");
            }
            // contraindications are settled at registration (owner): a session no longer blocks on them
            if (r.block == null && p != null) {
                cap = Math.min(cap, AutoPlanner.maxSeconds(p, input.goal, r.input));
            }
        }
        int hrRest = restHrEstimate();
        plan = AutoPlanner.build(input, hrRest);
        if (cap != Integer.MAX_VALUE && plan.activeS > cap) {
            input.totalSeconds = cap;
            plan = AutoPlanner.build(input, hrRest);
        }
        for (Row r : rows) {
            r.input.totalSeconds = plan.activeS;
            r.plan = r == rows.get(0) ? plan : AutoPlanner.build(r.input, -1);
        }
    }

    /** The AI screening on the automatic mode's answers (contraindications, fever, …). */
    static AiModel.SessionInput screeningInput(AutoModel.Input in) {
        AiModel.SessionInput s = new AiModel.SessionInput();
        s.age = in.age;
        s.sex = in.sex;
        s.goal = AiModel.Goal.MASSAGE;
        s.mode = AiModel.Mode.PASSIVE;
        s.screening = in.screening;
        return s;
    }

    public static void beginCalibration() {
        if (plan == null) {
            buildPlan();
        }
        faceMode();
        stage = Stage.CALIB;
        AutoEngine.Cmd c = calibrationCmd();
        Context ctx = panelRoot != null ? panelRoot.getContext() : null;
        for (Row r : rows) {
            r.cal = 0;
            r.user = 1.0;
            Arrays.fill(r.zoneOffset, 0);
            Arrays.fill(r.zoneRatio, 100);
            r.raiseBudget = CALIB_RISE_PER_S;
            // Safety (owner, 1.1.531): no program ever starts on a raised strength — every row's current is 0 and the
            // trainer raises it (or taps "↗ как миналия път", which rises to the client's last level gradually).
            // The program's channels are on, the others at 0 and free to switch on.
            r.lastStrength = 0;
            r.target = -1;
            r.prev = r.block == null ? AutoHistory.lastStrength(ctx, r.userId, plan.program.id) : 0;
        }
        calibRunS = 0;
        setWorkLengthAll(3600);
        writeRows(c, true);
        try {
            if (manager != null) {
                manager.startAll();
            }
        } catch (Throwable t) {
            WearableBleDiagLog.log("auto", "startAll: " + t);
        }
        startTicker();
    }

    /** The cycle the calibration runs at: the program's main work (its longest phase). */
    static AutoEngine.Cmd calibrationCmd() {
        AutoModel.Phase best = null;
        for (AutoModel.Phase ph : plan.phases) {
            if (ph.isCooldown() || "WARMUP".equals(ph.id)) {
                continue;
            }
            if (best == null || ph.durationS > best.durationS) {
                best = ph;
            }
        }
        if (best == null) {
            best = plan.phases.get(0);
        }
        AutoModel.Step s = best.steps.get(0);
        for (AutoModel.Step st : best.steps) {
            if (st.sigma > 0) {
                s = st;
                break;
            }
        }
        AutoEngine.Cmd c = new AutoEngine.Cmd();
        c.hz = s.hz;
        c.pwUs = s.pwUs;
        c.onS = s.onS;
        c.offS = s.offS;
        c.rampUpMs = s.rampUpMs;
        c.rampDownMs = s.rampDownMs;
        c.frac = 1.0;
        c.ceiling = 1.0;
        c.phi = 1.0;
        c.env = 1.0;
        c.scale = 1.0;
        c.base = s;
        return c;
    }

    /** ± from the calibration screen on one row (−1 = all rows). */
    public static void adjustCalibration(int rowIndex, int delta) {
        for (int i = 0; i < rows.size(); i++) {
            Row r = rows.get(i);
            if ((rowIndex >= 0 && i != rowIndex) || r.block != null) {
                continue;
            }
            int v = Math.max(0, Math.min(100, r.lastStrength + delta));
            r.lastStrength = v;
            if (delta < 0) {
                r.target = -1;
            }
        }
        writeRows(written != null ? written : calibrationCmd(), true);
    }

    /** "↗ как миналия път" on one row (−1 = every row): rises to the client's last level at the calibration's pace. */
    public static void riseToLast(int rowIndex) {
        if (stage != Stage.CALIB) {
            return;
        }
        for (int i = 0; i < rows.size(); i++) {
            Row r = rows.get(i);
            if ((rowIndex >= 0 && i != rowIndex) || r.block != null || r.prev <= 0) {
                continue;
            }
            // 80 % of the last level (owner, 1.1.532): the same % is not the same current today (wetting, skin) and
            // the first minutes feel stronger than the end of the last session — the last steps are by hand
            int to = (int) Math.round(r.prev * SafeLimits.LAST_LEVEL_SHARE);
            r.target = to > r.lastStrength ? to : -1;
        }
    }

    /** One calibration tick of a "↗ как миналия път" rise: at most the calibration's +5 / s. */
    private static void riseTick() {
        boolean any = false;
        for (Row r : rows) {
            if (r.target < 0 || r.block != null) {
                continue;
            }
            int step = (int) Math.floor(r.raiseBudget);
            if (r.lastStrength >= r.target) {
                r.target = -1;
                continue;
            }
            if (step <= 0) {
                continue;
            }
            int v = Math.min(r.target, r.lastStrength + step);
            r.raiseBudget = Math.max(0, r.raiseBudget - (v - r.lastStrength));
            r.lastStrength = v;
            any = true;
        }
        if (any) {
            writeRows(written != null ? written : calibrationCmd(), true);
        }
    }

    /** The setting-up never runs on (SafeLimits.CALIB_MAX_S of impulses): the suit stops, ▶ Старт goes on. */
    private static void calibCap(double dt, long now) {
        if (!leaderRunning()) {
            return;
        }
        calibRunS += dt;
        if (calibRunS < SafeLimits.CALIB_MAX_S) {
            return;
        }
        calibRunS = SafeLimits.CALIB_MAX_S - 60;           // a manual restart: one more minute
        for (Row r : rows) {
            r.target = -1;
        }
        stopDevice();
        WearableBleDiagLog.log("auto", "calibration " + SafeLimits.CALIB_MAX_S + " s — suit stopped");
        notice(AiText.t("Настройването трае над " + SafeLimits.CALIB_MAX_S / 60
                        + " мин — импулсите спряха. „▶ Старт“ тръгва от зададената сила.",
                "Setting up over " + SafeLimits.CALIB_MAX_S / 60 + " min — impulses stopped. ▶ Start goes on from the set strength."),
                SAFETY, now);
    }

    /** No client on the lead row (an unregistered person): the AI brief's guest taps (docs/xems-ai-brief.md). */
    /** The session is the AI training (AiTrain): the AI board on the screen, the coach on top (1.1.537). */
    public static boolean aiMode;
    /** The AI's veto on the main impulse (1.1.539), given to the engine at ▶; 0 = the program's. */
    public static int vetoHz, vetoOn, vetoOff;
    public static String vetoReason;

    public static boolean isGuest() {
        return rows.isEmpty() || rows.get(0).userId == 0;
    }

    /**
     * ▶ Старт without a strength set before (owner, 1.1.537: "the strength is set during the session by the person"):
     * every row starts at 0 and the countdown begins; the first + on a row becomes its base (guard: "not calibrated at
     * the start"), +5 per impulse at most. The face keeps its own calibration (FaceAuto).
     */
    public static void startDirect(Context c) {
        if (plan == null) {
            buildPlan();
        }
        faceMode();
        written = calibrationCmd();
        for (Row r : rows) {
            r.cal = 0;
            r.user = 1.0;
            Arrays.fill(r.zoneOffset, 0);
            Arrays.fill(r.zoneRatio, 100);
            r.lastStrength = 0;
            r.target = -1;
        }
        startRunNow(c);
        notice(AiText.t("Програмата тръгна. Качи силата с + на реда до приятно усещане.",
                "The program has started. Raise the strength with + on the row to a comfortable feel."), INFO,
                System.currentTimeMillis());
    }

    public static boolean canStart() {
        for (Row r : rows) {
            if (r.block == null && r.lastStrength > 0) {
                return true;
            }
        }
        return false;
    }

    /** Example exercises for the running program (null: the program has none). Only an example here: no link to
     *  the cycles, no share in kcal or load, no history — the Smart Session is the mode that follows exercises. */
    static AutoTemplates.Script getScript() {
        return script;
    }

    public static void startRun(Context c) {
        if (plan == null || !canStart()) {
            return;
        }
        startRunNow(c);
    }

    private static void startRunNow(Context c) {
        if (plan == null) {
            return;
        }
        saveOptions(c);
        for (Row r : rows) {
            r.cal = r.block == null ? r.lastStrength : 0;
            r.user = 1.0;
            r.lastStrength = -1;
        }
        plan.limitAge = -1;
        for (TrainItem it : items()) {
            if (it.data != null) {
                plan.limitAge = Math.max(plan.limitAge, com.isaigu.gymapp.wearable.SafeGuard.age(it.data.trainUser));
            }
        }
        faceMode();
        engine = new AutoEngine(plan);
        // the AI training never stops by itself: no rests between sets, no HR stop — the impulse adapts (1.1.548)
        engine.setContinuous(aiMode);
        secondScale = 1.0;
        AiAnnounce.reset();
        AiLive.reset();
        if (aiMode && (vetoHz > 0 || vetoOn > 0 || vetoOff > 0)) {
            engine.setVeto(vetoHz, vetoOn, vetoOff);
        }
        startEnergy();
        long now = System.currentTimeMillis();
        script = null;
        ExerciseFigure.preload(c);
        try {
            AutoTemplates.noCardioMachine = !AutoHistory.cardioMachine(c);
            script = AutoTemplates.script(plan, null);         // the profile's level, no history
            if (script != null) {
                WearableBleDiagLog.log("auto", "template " + script.programId + " L" + script.level);
            }
        } catch (Throwable t) {
            WearableBleDiagLog.log("auto", "template: " + t);
        }
        engine.setScript(script);
        try {
            forecastDouble = plan.doublePulseAllowed && plan.input.doublePulse;
            forecastScale = 1.0;
            forecast = AutoEngine.forecast(plan, script, forecastDouble);
            engine.setDoseBudget(forecast.dose);             // D of the total load: the plan's own work
            engine.setZoneBudget(forecast.zoneDose, forecast.zoneExDose); // each zone's optimum = the plan's work on it
        } catch (Throwable t) {
            forecast = null;
            WearableBleDiagLog.log("auto", "forecast: " + t);
        }
        seenCorridorExt = 0;
        seenDoseExt = 0;
        seenDoseStop = false;
        hrNearMs = 0;
        lastNotice = "";
        lastNoticeKind = INFO;
        beepsForGoMs = 0;
        // impulse time ≤ plan.totalS; the rests between exercises come on top of it
        setWorkLengthAll(plan.totalS + 3600);
        stage = Stage.RUNNING;
        zeroOutput();                            // calibration impulses off: the start counts down first
        ensureDeviceRunning();
        engine.startAt(now, goTime(now));
        onCountdown(now);
        WearableBleDiagLog.log("auto", "run " + plan.program.id + " goal=" + input.goal + " T=" + plan.totalS
                + " rows=" + rows.size() + " cap=" + plan.hrCap);
        startTicker();
    }

    /** The whole session planned ahead (the live board's timeline), null before the start. */
    static AutoEngine.Forecast getForecast() {
        return forecast;
    }

    /** ⏭ Next: the set ends now / the next exercise / the next phase (never past the recovery). */
    public static boolean next() {
        if (engine == null || stage != Stage.RUNNING) {
            return false;
        }
        long now = System.currentTimeMillis();
        AutoEngine.State before = engine.getState();
        if (!engine.next(now)) {
            return false;
        }
        if (engine.getState() != AutoEngine.State.RUN) {
            zeroOutput();
        }
        onStateChange(before, now);
        return true;
    }

    /**
     * ■ STOP (owner, 1.1.270): the session never ends on one stop. In the active part it goes to the passive
     * recovery (10 min, waits for ▶); in the recovery — or before the session started — it ends.
     */
    public static void stop() {
        if (stage == Stage.CALIB) {
            end();
            return;
        }
        if (stage != Stage.RUNNING || engine == null) {
            return;
        }
        long now = System.currentTimeMillis();
        AutoBeep.cancel();
        handler.removeCallbacks(goNow);
        if (engine.stopPress(now)) {
            end();
            return;
        }
        zeroOutput();
        notice(AiText.t("Активната част е спряна → възстановяване " + plan.recoveryS / 60
                        + " мин. „▶ Старт“ го пуска; второ СТОП приключва тренировката.",
                "Active part stopped → recovery " + plan.recoveryS / 60 + " min. ▶ Start runs it; a second STOP ends the session."),
                SAFETY, now);
        AutoUi.show();
    }

    /** Ends at once (closing Auto, the second stop): impulses off, the device stops, the report opens. */
    static void end() {
        if (engine != null) {
            engine.stop(System.currentTimeMillis());
        }
        AutoBeep.cancel();
        handler.removeCallbacks(goNow);
        zeroOutput();
        stopDevice();
        if (stage == Stage.RUNNING) {
            finishToReport();
        } else if (stage == Stage.CALIB) {
            stage = Stage.SETUP;
        }
    }

    public static void close() {
        if (stage == Stage.RUNNING || stage == Stage.CALIB) {
            end();
        }
        setFace(false);
        facePwUs = 0;
        stopTicker();
        AutoHints.hide();
        AiRamp.clear();
        AutoLook.restore();
        AutoLook.unbindMainKeys(leaderRunning());
        AutoBoard.detach();
        if (aiMode) {
            WakeListener.stop();
        }
        stage = Stage.IDLE;
        aiMode = false;
        vetoHz = vetoOn = vetoOff = 0;
        vetoReason = null;
        written = null;
        engine = null;
        plan = null;
        rows.clear();
        releaseBand();
    }

    /** Pause during the work, ▶ in a pause or after an exercise, cancel during the countdown. */
    public static void togglePause() {
        if (engine == null) {
            return;
        }
        long now = System.currentTimeMillis();
        AutoEngine.State st = engine.getState();
        if (st == AutoEngine.State.COUNTDOWN) {
            engine.cancelCountdown(now);
            AutoBeep.cancel();
            handler.removeCallbacks(goNow);
            beepsForGoMs = 0;
        } else if (st == AutoEngine.State.REST || engine.canResume()) {
            startNext();
        } else if (st == AutoEngine.State.RUN) {
            engine.userPause(now);
            zeroOutput();
            stopDevice();                      // the rows' own ❚❚ shows paused too: one pause, however it was asked
        }
    }

    /**
     * The main panel's ▶/❚❚ during Auto (owner, 1.1.276 — the board has no keys): pause while the impulses run,
     * the next set / resume when it waits (too early → the notice says why), cancel during the countdown.
     */
    /** True while Auto runs: the right panel's ▶ and ■ belong to it (XemsPanel routes them here). */
    public static boolean mainKeysOwned() {
        return stage == Stage.RUNNING && engine != null && engine.getState() != AutoEngine.State.DONE
                && engine.getState() != AutoEngine.State.STOPPED;
    }

    /** ⏭ can do something now: a set or a rest of exercises, or a phase that is not the recovery. */
    public static boolean canNext() {
        if (!mainKeysOwned()) {
            return false;
        }
        AutoModel.Phase ph = engine.phase();
        AutoEngine.State st = engine.getState();
        return ph != null && !ph.isCooldown() && !engine.isRestBeforeCooldown()
                && (st == AutoEngine.State.RUN || st == AutoEngine.State.REST);
    }

    /** The right panel's ⏭ (between ▶ and +): skip — on in order, the session shorter by what is skipped. */
    public static void nextFromPanel() {
        if (!canNext()) {
            return;
        }
        double sk0 = engine.getSkippedS();
        if (next()) {
            long cut = Math.round(engine.getSkippedS() - sk0);
            String to = engine.getExercise();
            String where = engine.isRestBeforeCooldown() ? AiText.t("към възстановяването", "to the recovery")
                    : to != null && to.length() > 0 ? AiText.t("към „", "to ") + AutoTemplates.name(to) + AiText.t("“", "")
                    : AiText.t("към следващата част", "to the next part");
            notice("⏭ " + AiText.t("Пропуснато ", "Skipped ") + (cut > 0 ? "−" + AiText.mmss(cut) + " · " : "") + where,
                    INFO, System.currentTimeMillis());
        }
        AutoUi.refresh();
    }

    /** For the right panel's start tile: −1 = not Auto, 1 = impulses run (show ❚❚), 0 = it waits (show ▶). */
    public static int mainKeyState() {
        if (!mainKeysOwned()) {
            return -1;
        }
        AutoEngine.State st = engine.getState();
        return st == AutoEngine.State.RUN || st == AutoEngine.State.COUNTDOWN ? 1 : 0;
    }

    public static void mainStartPause() {
        if (engine == null || stage != Stage.RUNNING) {
            return;
        }
        long now = System.currentTimeMillis();
        AutoEngine.State st = engine.getState();
        if (st == AutoEngine.State.RUN) {
            engine.userPause(now);
            zeroOutput();
            stopDevice();
            notice(AiText.t("Пауза. ▶ продължава, ■ — към възстановяване.", "Paused. ▶ resumes, ■ — to the recovery."),
                    INFO, now);
        } else if (st == AutoEngine.State.HR_PAUSE && !engine.canResume()) {
            notice(AiText.t("Пулсът е висок — ▶ се отключва, когато спадне.", "HR is high — ▶ unlocks when it drops."),
                    LIMIT, now);
        } else {
            togglePause();
        }
        AutoUi.refresh();
    }

    /**
     * The main panel's ■ during Auto: while the impulses run it only pauses (■ works from a pause — never one press
     * to the end); in a pause or a rest it is the Auto STOP (active part → recovery, recovery → end).
     */
    public static void mainStop() {
        if (engine == null || stage != Stage.RUNNING) {
            return;
        }
        long now = System.currentTimeMillis();
        AutoEngine.State st = engine.getState();
        if (st == AutoEngine.State.RUN || st == AutoEngine.State.COUNTDOWN) {
            if (st == AutoEngine.State.COUNTDOWN) {
                engine.cancelCountdown(now);
                AutoBeep.cancel();
                handler.removeCallbacks(goNow);
                beepsForGoMs = 0;
            }
            if (engine.getState() == AutoEngine.State.RUN) {
                engine.userPause(now);
                stopDevice();
            }
            zeroOutput();
            notice(AiText.t("Пауза. ■ още веднъж — " + (engine.phase() != null && engine.phase().isCooldown()
                            ? "край." : "към възстановяване."),
                    "Paused. ■ again — " + (engine.phase() != null && engine.phase().isCooldown() ? "end." : "to the recovery.")),
                    LIMIT, now);
        } else {
            stop();
        }
        AutoUi.refresh();
    }

    /** True when ▶ may be pressed now (the next set, a pause, a confirmed HR resume). */
    public static boolean startReady() {
        if (engine == null) {
            return false;
        }
        long now = System.currentTimeMillis();
        if (engine.getState() == AutoEngine.State.REST) {
            return engine.getRestLeftS(now) == 0 && !engine.isRestHrHigh(now);
        }
        return engine.canResume();
    }

    /**
     * ▶ Start: the countdown begins (3 short beeps, the impulse with the long one). Too early after an exercise →
     * nothing starts and the notice says why (the physiological rest, or the HR). Returns true when started.
     */
    public static boolean startNext() {
        if (engine == null || stage != Stage.RUNNING) {
            return false;
        }
        long now = System.currentTimeMillis();
        if (engine.getState() == AutoEngine.State.REST && !startReady()) {
            notice(waitReason(now), LIMIT, now);
            return false;
        }
        ensureDeviceRunning();
        if (!engine.requestGo(now, goTime(now))) {
            return false;
        }
        onCountdown(now);
        return true;
    }

    /** Why the next set cannot start yet (shown when ▶ is pressed too early). */
    static String waitReason(long now) {
        int left = engine.getRestLeftS(now);
        if (left > 0) {
            return AiText.t("Още " + left + " s почивка. След тази серия мускулите трябва ~" + engine.getRestMinS()
                            + " s, за да възстановят енергията си (фосфокреатин) — иначе следващата серия тръгва уморена,"
                            + " силата пада и натоварването става опасно.",
                    left + " s more rest. After this set the muscles need ~" + engine.getRestMinS()
                            + " s to refill their energy (phosphocreatine) — otherwise the next set starts tired.");
        }
        if (engine.isRestHrHigh(now)) {
            return AiText.t("Пулсът е " + engine.getHr(now) + " — следващата серия тръгва при " + engine.getRestHrLimit()
                            + " или по-малко. Почини още малко.",
                    "HR is " + engine.getHr(now) + " — the next set starts at " + engine.getRestHrLimit() + " or less.");
        }
        return "";
    }

    /** Countdown end: always 3 s from now (owner, 1.1.290 — never stretched to meet the device's own impulse). */
    private static long goTime(long now) {
        return now + AutoEngine.COUNTDOWN_MS;
    }

    /** A countdown started (by ▶, the start, the HR resume): the short beeps and the exact go time. */
    private static void onCountdown(long now) {
        long go = engine.getGoMs();
        if (go == beepsForGoMs) {
            return;
        }
        beepsForGoMs = go;
        AutoBeep.countdown(go);
        handler.removeCallbacks(goNow);
        handler.postDelayed(goNow, Math.max(0, go - now));
        AutoHints.refresh();
    }

    /** The impulses start: the long beep and the first cycle. */
    private static void onGo(long now) {
        AutoBeep.go();
        beepsForGoMs = 0;
        handler.removeCallbacks(goNow);
        AutoEngine.Cmd c = engine.getCurrent();
        if (c != null) {
            applyCycle(c);
        }
        ensureDeviceRunning();
    }

    static final class GoNow implements Runnable {
        @Override
        public void run() {
            try {
                tick();
            } catch (Throwable t) {
                WearableBleDiagLog.log("auto", "go: " + t);
            }
        }
    }

    /** After an exercise / at the end of the active part: say what comes and when ▶ is allowed. */
    private static void onStateChange(AutoEngine.State before, long now) {
        AutoEngine.State after = engine.getState();
        if (after == AutoEngine.State.REST && before != AutoEngine.State.REST) {
            if (before == AutoEngine.State.RUN) {
                AutoBeep.end();                          // one long tone: the exercise is over, rest
                AutoUi.flashSetEnd();                    // and the card flashes amber
            }
            if (engine.isRestBeforeCooldown()) {
                notice(AiText.t("Активната част свърши. Следва възстановяване " + plan.recoveryS / 60
                                + " мин — легни / седни удобно и натисни „▶ Старт“.",
                        "The active part is done. Recovery " + plan.recoveryS / 60 + " min next — get comfortable and press ▶ Start."),
                        INFO, now);
            } else {
                notice(AiText.t("Серията свърши — почивка поне " + engine.getRestMinS() + " s, после „▶ Старт“.",
                        "Set done — rest at least " + engine.getRestMinS() + " s, then ▶ Start."), INFO, now);
            }
        }
    }

    /** The last cycle written to the suits (null before the first). */
    static AutoEngine.Cmd getWritten() {
        return written;
    }

    /**
     * The current the suits get now, for the column under the row's time (owner, 1.1.288): {Hz, µs, impulse s,
     * pause s, 2nd-impulse Hz (0 = none), 2nd-impulse %}. The last cycle written (in the rest: what ran); null
     * before the first or on a step without output.
     */
    static int[] paramsNow() {
        AutoEngine.Cmd c = written;
        if (c == null || c.frac <= 0) {
            return null;
        }
        boolean dbl = c.pauseHz > 0 && c.pauseSigma > 0 && engine != null && engine.isDoublePulseOn();
        return new int[] {c.hz, c.pwUs, Math.max(1, c.onS), Math.max(1, c.offS), dbl ? c.pauseHz : 0,
                dbl ? (int) Math.round(100 * c.pauseSigma) : 0};
    }

    /** The settings window may open: an automatic / AI session is running (owner, 1.1.601). */
    public static boolean canShowLive() {
        return mainKeysOwned() && written != null;
    }

    /** Pulse width now (µs) and the range the limits allow at the current frequency: {now, min, max, step}. */
    static int[] widthRange() {
        AutoEngine.Cmd c = written;
        if (c == null) {
            return null;
        }
        return new int[] {c.pwUs, AutoLimits.pwMin(plan), AutoLimits.pwMax(c.hz), 10};
    }

    /**
     * The trainer's pulse width, in real time: no pause, no restart — the engine rebuilds the running cycle with it
     * and the rows are written at once (owner, 1.1.601). The limits clamp it; returns the width that was written.
     */
    static int setLiveWidth(int us) {
        if (engine == null || stage != Stage.RUNNING) {
            return -1;
        }
        long now = System.currentTimeMillis();
        AutoEngine.Cmd c = engine.setSessionWidth(us, now);
        if (c != null) {
            lastApplied = c;
            if (engine.getState() == AutoEngine.State.RUN) {
                writeRows(c, false);
            } else {
                written = c;
            }
        }
        return c != null ? c.pwUs : -1;
    }

    /** −10 % on every row (the "reduce" button; never automatically given back). */
    public static void reduceAll() {
        for (Row r : rows) {
            r.user = Math.max(0.2, r.user - 0.10);
        }
        if (engine != null && engine.getState() == AutoEngine.State.RUN && written != null) {
            writeRows(written, false);
        }
        tip("btn_reduce", AiText.t("−10 % за всички редове. Не се връща само — върни с „+5 %“ или с + на реда.",
                "−10 % for all rows. Not given back automatically — use +5 % or the row's +."), System.currentTimeMillis());
    }

    /** +5 % on every row, inside the envelope (the engine and the limits decide how far). */
    public static void raiseAll() {
        int[] before = new int[rows.size()];
        for (int i = 0; i < rows.size(); i++) {
            Row r = rows.get(i);
            before[i] = r.writtenStrength;
            r.user = Math.min(2.0, r.user + 0.05);
        }
        if (engine != null && engine.getState() == AutoEngine.State.RUN && written != null) {
            writeRows(written, false);
            boolean any = false;
            for (int i = 0; i < rows.size(); i++) {
                Row r = rows.get(i);
                if (r.writtenStrength > before[i]) {
                    any = true;
                } else if (r.cal > 0 && r.block == null) {
                    r.user = Math.max(0.1, r.user - 0.05);     // at the ceiling: do not bank the step
                }
            }
            if (any) {
                boolean face = plan != null && AutoCatalog.isFace(plan.program);
                tip("btn_raise", face ? AiText.t("+5 % за всички, но никога над тавана на фазата и най-много +5 на импулс.",
                        "+5 % for all, never above the phase ceiling and at most +5 per pulse.")
                        : AiText.t("+5 % за всички — силата е твоя; плавно, най-много +5 на импулс.",
                        "+5 % for all — the strength is yours; gradually, at most +5 per pulse."), System.currentTimeMillis());
            } else {
                notice(AiText.t("Силата е на максимума", "The strength is at its maximum"),
                        LIMIT, System.currentTimeMillis());
            }
        }
    }

    public static void setDoublePulse(boolean on) {
        if (engine != null) {
            long now = System.currentTimeMillis();
            engine.setDoublePulse(on, now);
            if (engine.getState() == AutoEngine.State.RUN && written != null) {
                AutoEngine.Cmd c = engine.refresh(now);
                lastApplied = c;
                writeRows(c, false);
            }
        }
    }


    private static boolean leaderRunning() {
        TrainItem l = leader();
        return l != null && l.data != null && l.data.start;
    }

    private static void finishToReport() {
        stage = Stage.REPORT;
        AutoLook.unbindMainKeys(false);
        AutoBoard.detach();
        AutoHints.hide();
        AutoLook.restore();
        // The board closes and the client's report opens (after this tick).
        handler.post(new Finished());
        if (!recorded && engine != null) {
            recorded = true;
            Context c = panelRoot != null ? panelRoot.getContext() : null;
            long now = System.currentTimeMillis();
            for (Row r : rows) {
                if (r.block == null && r.cal > 0) {
                    AutoHistory.record(c, r.userId, plan.program.isActive(), engine.getImpulseS(), now);
                    AutoHistory.rememberStrength(c, r.userId, plan.program.id,
                            (int) Math.round(r.cal * r.user));
                }
            }
        }
    }

    // ================================================================ ticker

    private static void startTicker() {
        handler.removeCallbacks(ticker);
        lastTickMs = System.currentTimeMillis();
        handler.postDelayed(ticker, TICK_MS);
    }

    private static void stopTicker() {
        handler.removeCallbacks(ticker);
    }

    static final class Ticker implements Runnable {
        @Override
        public void run() {
            try {
                tick();
            } catch (Throwable t) {
                WearableBleDiagLog.log("auto", "tick: " + t);
            }
            if (stage != Stage.IDLE && stage != Stage.REPORT) {
                handler.postDelayed(this, TICK_MS);
            }
            if ((stage == Stage.CALIB || stage == Stage.RUNNING) && plan != null) {
                AutoLook.params(paramsNow(), engine != null && engine.getState() == AutoEngine.State.RUN);
                AutoLook.apply(panelRoot, plan.program.name());
            } else {
                AutoLook.restore();
            }
            AutoBoard.sync(panelRoot);
            if (stage == Stage.RUNNING && engine != null) {
                AutoEngine.State es = engine.getState();
                AutoLook.bindMainKeys(panelRoot, es == AutoEngine.State.RUN || es == AutoEngine.State.COUNTDOWN);
            } else {
                AutoLook.unbindMainKeys(leaderRunning());
            }
            AutoUi.refresh();
            AutoHints.refresh();
        }
    }

    static final class Finished implements Runnable {
        @Override
        public void run() {
            try {
                AutoUi.onFinished();
            } catch (Throwable t) {
                WearableBleDiagLog.log("auto", "finished: " + t);
            }
        }
    }

    private static void tick() {
        long now = System.currentTimeMillis();
        double dt = Math.max(0, (now - lastTickMs) / 1000.0);
        lastTickMs = now;
        if (stage == Stage.CALIB) {
            for (Row r : rows) {
                r.raiseBudget = Math.min(CALIB_RISE_PER_S, r.raiseBudget + CALIB_RISE_PER_S * dt);
            }
            guard(now);
            riseTick();
            calibCap(dt, now);
            return;
        }
        if (stage != Stage.RUNNING || engine == null) {
            return;
        }
        try {
            if (MusicSync.isRunning() && engine.getState() == AutoEngine.State.RUN) {
                engine.userPause(now);
                zeroOutput();
                notice(AiText.t("Музикалната синхронизация пое силата — Авто е на пауза.",
                        "Music sync took the strength — Auto paused."), now, true);
                AutoUi.show();
            }
        } catch (Throwable ignored) {
        }
        guard(now);
        feedLive(now);
        AutoEngine.State before = engine.getState();
        engine.tick(now);
        engine.traceTick(now);                   // a pause / rest: the timeline falls with the load as it lasts
        AutoEngine.State after = engine.getState();
        engineEvents(now);
        if (aiMode) {
            AiAnnounce.auto(engine);
            AiLive.tick();                           // the engine's decisions, said and explained (1.1.564)                 // the steps aloud (owner, 1.1.548)
        }
        if (before == AutoEngine.State.COUNTDOWN && after == AutoEngine.State.RUN) {
            onGo(now);
        } else if (after == AutoEngine.State.COUNTDOWN) {
            onCountdown(now);                    // e.g. the HR came down: the engine counts down by itself
        }
        if (before != after) {
            onStateChange(before, now);
        }
        if (after == AutoEngine.State.RUN) {
            AutoEngine.Cmd c = engine.getCurrent();
            if (c != null && c != lastApplied) {
                applyCycle(c);          // engine clock: the device hook did not deliver it
            }
        } else if (!zeroed) {
            zeroOutput();
        }
        tickEnergy(now, after);
        if ((after == AutoEngine.State.DONE || after == AutoEngine.State.STOPPED) && stage == Stage.RUNNING) {
            zeroOutput();
            stopDevice();
            finishToReport();
            AutoBeep.cancel();
            WearableBleDiagLog.log("auto", "end " + after);
        }
        if (before != after) {
            WearableBleDiagLog.log("auto", "state " + before + " → " + after);
            if (after == AutoEngine.State.HR_PAUSE) {
                notice(AiText.t("Пулсът стигна тавана (" + plan.hrCap + ") — импулсите спират, докато спадне",
                        "HR at the ceiling (" + plan.hrCap + ") — pulses stop until it drops"), SAFETY, now);
            } else if (before == AutoEngine.State.HR_PAUSE && after == AutoEngine.State.COUNTDOWN) {
                notice(AiText.t("Пулсът спадна — продължаваме по-меко (" + Math.round(engine.getCurrent() != null
                        ? 100 * engine.getReentry() : 80) + " %, +10 % на импулс)",
                        "HR is down — resuming softer (+10 % per pulse)"), LIMIT, now);
                AutoUi.show();
            }
        }
    }

    // ================================================================ energy (docs/xems-ems-physiology.md §4)

    // ================================================================ the face studio (wearable/face/FaceAuto)

    /**
     * Face: the pulse width the studio chose, 0 = the program's own. The suit takes the width as one byte in 50 µs
     * units (CommandUtil: pulseWidth / 50), so only 50 / 100 / 150 µs exist — nothing narrower, nothing between.
     */
    private static int facePwUs;
    public static final int FACE_PW_MIN = 50, FACE_PW_MAX = 150, FACE_PW_STEP = 50;

    /** The face studio sets the width (§12: narrower = a more superficial feel); 0 = back to the program's. */
    public static void setFacePw(int us) {
        int w = Math.round(us / (float) FACE_PW_STEP) * FACE_PW_STEP;
        facePwUs = us <= 0 ? 0 : Math.max(FACE_PW_MIN, Math.min(FACE_PW_MAX, w));
        if (stage == Stage.CALIB) {
            writeRows(written != null ? written : calibrationCmd(), true);
        } else if (stage == Stage.RUNNING && engine != null && engine.getState() == AutoEngine.State.RUN && written != null) {
            writeRows(written, false);
        }
    }

    /** The width the face works at now (the chosen one, else the program's main step). */
    public static int facePw() {
        if (facePwUs > 0) {
            return facePwUs;
        }
        AutoEngine.Cmd c = written != null ? written : (plan != null ? calibrationCmd() : null);
        return c != null ? c.pwUs : 0;
    }

    /** The encoder's face mode follows the plan: on for a face program (every channel gently divided), else off. */
    private static void faceMode() {
        setFace(plan != null && AutoCatalog.isFace(plan.program));
    }

    private static void setFace(boolean on) {
        try {
            com.isaigu.gymapp.train.utils.ChannelStrengthScale.setFace(on);
        } catch (Throwable t) {
            WearableBleDiagLog.log("auto", "face mode: " + t);
        }
    }

    /** One face site's share on every row, 10 % a step (100 % = as the program asks; the master strength stays). */
    /**
     * A spoken step of the overall strength (owner, 1.1.539): ~10 % of each row's strength now ("малко" ~5 %), at least 1;
     * up still rises at most +5 per impulse (rowStrength). Returns the leader's new value (−1 = nothing changed).
     */
    public static int strengthStep(int dir, boolean small) {
        return strengthStep(dir, small, -1, -1);
    }

    /**
     * @param by   the step's size ("увеличи с 10"), −1 = ~10 % of the value now
     * @param set  the level asked for ("силата на 50"), −1 = a step
     */
    public static int strengthStep(int dir, boolean small, int by, int set) {
        int lead = -1;
        for (Row r : rows) {
            if (r.block != null) {
                continue;
            }
            int now = level(r);
            int ms = maxShare(r);
            int to;
            if (set >= 0) {
                // owner, 1.1.597: "всичко на 70" = the highest channel at 70, every other one follows it
                to = ms > 0 ? (int) Math.round(Math.min(set, voiceMax) * 100.0 / ms) : set;
            } else {
                to = now + dir * (by > 0 ? by : AiVoiceCmd.step(Math.max(now, 1), small));
            }
            if (to > now && ms > 0) {
                // a spoken / AI command never takes the highest channel over voiceMax (never 100)
                to = Math.min(to, Math.max(now, (int) Math.floor(voiceMax * 100.0 / ms)));
            }
            to = Math.max(0, Math.min(100, to));
            setRowStrength(r, to);
            if (lead < 0) {
                lead = to;
            }
        }
        refreshOutput();
        return lead;
    }

    /**
     * A spoken step of one channel (owner, 1.1.539): ~10 % of its value now ("малко" ~5 %), at least 1 — legs at 50 → ±5,
     * arms at 4 → ±1; off = 0, on = back to the program's share. Returns the leader's new value (−1 = none).
     */
    public static int channelStep(int ch, String dir, boolean small) {
        return channelStep(new int[] {ch}, dir, small);
    }

    /** A muscle group (legs = front thigh, back thigh, calf) moved together; the level of the first is returned. */
    public static int channelStep(int[] chs, String dir, boolean small) {
        return channelStep(chs, dir, small, -1);
    }

    /**
     * The highest level a command may take a channel to (owner, 1.1.597: "up to 50, 70, 80 % is fine — never 100, that
     * is a forbidden command"; 1.1.596: "Окей тренер, стоп" was heard as "100" and the suit went to 100). AiTrain sets
     * it for spoken / AI commands (AiVoiceCmd.VOICE_MAX_LEVEL); 100 = no limit (the trainer's own hands on the UI).
     * A level already above it is kept, never lowered by an "up".
     */
    public static volatile int voiceMax = 100;

    /** The row's highest channel share now (0..100): its strength × this = its highest channel's level. */
    static int maxShare(Row r) {
        int[] base = stepZones(r, written);
        int m = 0;
        for (int i = 0; i < base.length; i++) {
            m = Math.max(m, Math.max(0, Math.min(100, base[i] + r.zoneOffset[i])));
        }
        return m;
    }

    /** @param value "set": the level asked for; up / down: the step's size (−1 = ~10 % of the level now) */
    public static int channelStep(int[] chs, String dir, boolean small, int value) {
        if (chs == null || chs.length == 0) {
            return -1;
        }
        for (int c : chs) {
            if (c < 0 || c >= AutoModel.CHANNELS) {
                return -1;
            }
        }
        int ch = chs[0];
        int lead = -1;
        for (Row r : rows) {
            if (r.block != null) {
                continue;
            }
            int[] base = stepZones(r, written);
            int[] share = new int[AutoModel.CHANNELS];
            for (int i = 0; i < share.length; i++) {
                share[i] = Math.max(0, Math.min(100, base[i] + r.zoneOffset[i]));   // what the next impulse writes
            }
            int s = level(r);
            // the channel's REAL level (what its bar shows): strength × its share — a share already at 100 % made
            // "увеличи краката" do nothing and say "100 %" (owner, 1.1.546)
            int now = (int) Math.round(s * share[ch] / 100.0);
            int to;
            if ("off".equals(dir)) {
                to = 0;
            } else if ("on".equals(dir)) {
                to = now > 0 ? now : Math.max(1, (int) Math.round(s * Math.max(50, base[ch]) / 100.0));
            } else if ("set".equals(dir)) {
                to = Math.max(0, value);
            } else {
                to = now + ("up".equals(dir) ? 1 : -1) * (value > 0 ? value : AiVoiceCmd.step(Math.max(now, 1), small));
            }
            if (to > now) {
                to = Math.min(to, Math.max(now, voiceMax));
            }
            to = Math.max(0, Math.min(100, to));
            if (to > s && s >= 0) {
                // above the row's strength: the strength goes up to it, every other channel keeps its own level
                int s2 = to;
                for (int i = 0; i < share.length; i++) {
                    boolean mine = false;
                    for (int c : chs) {
                        mine |= c == i;
                    }
                    int keep = mine ? (int) Math.round(Math.min(100, (s * share[i] / 100.0 + (to - now)) * 100.0 / s2))
                            : s2 > 0 ? (int) Math.round(s * share[i] / (double) s2) : share[i];
                    r.zoneOffset[i] = Math.max(0, Math.min(100, keep)) - base[i];
                }
                setRowStrength(r, s2);
            } else {
                for (int c : chs) {
                    int lv = (int) Math.round(s * share[c] / 100.0) + (to - now);
                    if ("off".equals(dir)) {
                        lv = 0;
                    }
                    int sh = s > 0 ? (int) Math.round(Math.max(0, lv) * 100.0 / s) : 0;
                    r.zoneOffset[c] = Math.max(0, Math.min(100, sh)) - base[c];
                }
            }
            if (lead < 0) {
                lead = to;
            }
        }
        refreshOutput();
        return lead;
    }

    /**
     * The row's strength as the person feels it: the impulse now, else (a rest, a pause: the output is 0) its last
     * working impulse — a spoken step counted from that 0 collapsed the strength to 1 and zeroed every other
     * channel (owner, 1.1.546, tools/app-sim).
     */
    static int level(Row r) {
        if (r.writtenStrength > 0) {
            return r.writtenStrength;
        }
        AutoModel.Plan rp = r.plan != null ? r.plan : plan;
        if (r.cal > 0 && rp != null && rp.phiMax > 0) {
            // the level of the program's strongest impulse: what "силата на 30" means and what is said back — the
            // wave's lower impulses go under it (a level of the impulse now changed with every step of the wave)
            return Math.max(0, Math.min(100, (int) Math.round(r.cal * r.user * rp.phiMax)));
        }
        return r.working > 0 ? r.working : Math.max(0, r.lastStrength);
    }

    /**
     * A channel's slider in Auto / AI shows and sets the channel's REAL level (strength × its share), not the share
     * (owner, 1.1.549: "the sliders stand at the top and show 0, a channel does not move up from 0").
     * PartStrength.bar hands the finger's value here.
     */
    /** The 2nd impulse's strength by voice / the coach: × this on what the program gives it (1.1.551). */
    static double secondScale = 1.0;

    static int secondStep(int dir, boolean small) {
        secondScale = Math.max(0.3, Math.min(1.5, secondScale + dir * (small ? 0.05 : 0.1)));   // hard top: 1.5 × the main
        refreshOutput();
        return (int) Math.round(secondScale * 100);
    }

    /** "приключи след N минути": the active part ends then (the coach's end_in_min, by voice). */
    static boolean endIn(int minutes) {
        if (engine == null) {
            return false;
        }
        engine.endActiveIn(minutes, System.currentTimeMillis());
        return true;
    }

    /** Minutes to the end of the session (the active part and the recovery). */
    static int minutesLeft() {
        if (engine == null || plan == null) {
            return -1;
        }
        return (int) Math.ceil(Math.max(0, plan.totalS - engine.getElapsedS()) / 60.0);
    }

    static int leaderLevel() {
        return rows.isEmpty() ? -1 : level(rows.get(0));
    }

    public static boolean channelFromSlider(int ch, int level) {
        if (!ownsOutput() || ch < 0 || ch >= AutoModel.CHANNELS) {
            return false;
        }
        channelStep(new int[] {ch}, "set", false, Math.max(0, Math.min(100, level)));
        return true;
    }

    /** What a channel's slider shows in Auto / AI: its real level, −1 = not ours. */
    public static int channelShown(int ch) {
        if (!ownsOutput() || rows.isEmpty() || ch < 0 || ch >= AutoModel.CHANNELS) {
            return -1;
        }
        Row r = rows.get(0);
        int[] base = stepZones(r, written);
        int share = Math.max(0, Math.min(100, base[ch] + r.zoneOffset[ch]));
        return (int) Math.round(level(r) * share / 100.0);
    }

    /** The row's strength to this value now (as strengthStep does). */
    private static void setRowStrength(Row r, int to) {
        AutoModel.Plan rp = r.plan != null ? r.plan : plan;
        double f = rp != null && rp.phiMax > 0 ? rp.phiMax : 1.0;      // the strongest impulse (level(r))
        if (r.cal <= 0) {
            r.cal = Math.max(1, (int) Math.round(to / f));   // not raised yet: this becomes its base
        }
        if (f > 0) {
            r.user = Math.max(0.05, to / (r.cal * f));
        }
    }

    private static void refreshOutput() {
        if (stage == Stage.RUNNING && engine != null && engine.getState() == AutoEngine.State.RUN && written != null) {
            writeRows(written, false);
        }
    }

    public static void adjustChannel(int ch, int delta) {
        if (ch < 0 || ch >= AutoModel.CHANNELS) {
            return;
        }
        for (Row r : rows) {
            r.zoneRatio[ch] = Math.max(20, Math.min(100, r.zoneRatio[ch] + (delta > 0 ? 10 : -10)));
        }
        if (stage == Stage.CALIB) {
            writeRows(written != null ? written : calibrationCmd(), true);
        } else if (stage == Stage.RUNNING && engine != null && engine.getState() == AutoEngine.State.RUN && written != null) {
            writeRows(written, false);
        }
    }

    /** The leader's share of a site, % (100 = as the program asks). */
    public static int channelShare(int ch) {
        return rows.isEmpty() || ch < 0 || ch >= AutoModel.CHANNELS ? 100 : rows.get(0).zoneRatio[ch];
    }

    /** The zones the leader's step asks for now (null = none written yet). */
    public static int[] leaderZones() {
        return rows.isEmpty() || rows.get(0).writtenZones == null ? null : rows.get(0).writtenZones.clone();
    }

    /** When the leader's impulse cycle last began (the device's hook; 0 = not yet). */
    public static long lastCycleMs() {
        return lastHookMs;
    }

    /** The strength the face works at: the calibration value, then what the suit really gets. */
    public static int leaderStrength() {
        if (rows.isEmpty()) {
            return 0;
        }
        if (stage == Stage.CALIB) {
            return Math.max(0, rows.get(0).lastStrength);
        }
        Row r = leaderRow();
        if (r == null) {
            return 0;
        }
        return r.writtenStrength >= 0 ? r.writtenStrength : strengthOf(r.item);
    }

    public static String leaderName() {
        return rows.isEmpty() ? "" : rows.get(0).name;
    }

    public static long leaderUserId() {
        return rows.isEmpty() ? 0 : rows.get(0).userId;
    }

    /** A blocking reason for the leader (the program's own rules), null = may run. */
    public static String leaderBlock() {
        return rows.isEmpty() ? null : rows.get(0).block;
    }

    /** ± 5 % on every row during the run (the face's small step; the limits keep the ceiling). */
    public static void nudge(int dir) {
        for (Row r : rows) {
            r.user = Math.max(0.2, Math.min(2.0, r.user + 0.05 * (dir > 0 ? 1 : -1)));
        }
        if (engine != null && engine.getState() == AutoEngine.State.RUN && written != null) {
            writeRows(written, false);
        }
    }

    private static Row leaderRow() {
        TrainItem l = leader();
        for (Row r : rows) {
            if (r.item == l) {
                return r;
            }
        }
        return null;
    }

    private static void startEnergy() {
        energy = null;
        epocClosed = false;
        AiEnergy.exerciseMet = 0;
        try {
            Row r = leaderRow();
            AutoModel.Input in = r != null && r.input != null ? r.input : input;
            AutoModel.Plan pl = r != null && r.plan != null ? r.plan : plan;
            boolean med = in.screening != null && in.screening.hrLoweringMedication;
            energy = AiEnergy.forPerson(in.sex, in.age, in.weightKg, in.fitness, in.leanKg, in.skeletalKg, in.chMuscle,
                    med, pl.hrRestMeasured ? pl.hrRest : -1, pl.hrMax);
            calPw = calibrationCmd().pwUs > 0 ? calibrationCmd().pwUs : 350;
        } catch (Throwable t) {
            WearableBleDiagLog.log("auto", "energy: " + t);
        }
    }

    /**
     * Once per tick: the heart, what the suit really gives the leader now (impulse, or the second impulse in the
     * pause; hz, pulse width, strength, channels), and the movement of the running set — the same physiology as the
     * Smart Session. At the end the fast part of the debt is closed.
     */
    private static void tickEnergy(long now, AutoEngine.State st) {
        if (energy == null || engine == null) {
            return;
        }
        if (st == AutoEngine.State.DONE || st == AutoEngine.State.STOPPED) {
            AiEnergy.exerciseMet = 0;
            if (!epocClosed) {
                epocClosed = true;
                energy.closeEpoc();
            }
            return;
        }
        double hr = engine.getHr(now);
        AiEnergy.Stim es = null;
        double met = 0;
        Row r = leaderRow();
        if (st == AutoEngine.State.RUN && r != null && r.block == null && r.cal > 0 && r.item.data != null) {
            ProgramDataBean b = bean(r.item);
            if (b != null && b.strenth > 0) {
                boolean inImpulse = r.item.data.inStart;
                if (inImpulse || (b.activePause && b.pauseHz > 0)) {
                    es = new AiEnergy.Stim();
                    // the work is the program's, never the strength (owner, 2026-11-25): a channel that works counts
                    // whole at the person's own level, one at 0 does not count
                    if (b.strenthBean != null && b.strenthBean.buwei != null) {
                        es.channels = b.strenthBean.buwei.clone();
                        for (int k = 0; k < es.channels.length; k++) {
                            es.channels[k] = es.channels[k] > 0 ? 100 : 0;
                        }
                    }
                    if (r.item.partsDisabled != null) {
                        es.disabled = r.item.partsDisabled.clone();
                    }
                    es.hz = b.hz;
                    es.pwUs = b.pulseWidth;
                    if (inImpulse) {
                        es.strengthPct = r.cal;                 // the person's own level: the depth still counts
                        es.onShare = 1.0;
                    } else {
                        es.onShare = 0;
                        es.pauseHz = b.pauseHz;
                        es.pauseStrengthPct = r.cal;
                        es.pauseShare = 1.0;
                    }
                    // tolerated level = the calibration (its strength at its pulse width) on each channel
                    es.toleratedCharge = new double[AiEnergy.CH_MASS.length];
                    for (int i = 0; i < es.toleratedCharge.length; i++) {
                        double chPct = es.channels != null && i < es.channels.length ? es.channels[i] : 100;
                        es.toleratedCharge[i] = chPct / 100.0
                                * (i == AiEnergy.ARMS ? AiEnergy.armsSent(calPw) : AiEnergy.channelSent(i, calPw))
                                * r.cal / 100.0 * calPw / 350.0;
                    }
                }
            }
            met = currentMet();
        }
        AiEnergy.exerciseMet = met;
        energy.tick(now, hr, es);
    }

    /** MET of the movement of the running set (0 in a rest, a pause or without exercises). */
    private static double currentMet() {
        int ix = currentExercise();
        return ix >= 0 ? AutoTemplates.met(ix) : 0;
    }

    /** Index of the exercise done now (AutoTemplates table); −1 outside a running set — for the record and the kcal. */
    public static int currentExercise() {
        try {
            if (stage != Stage.RUNNING || engine == null || engine.getState() != AutoEngine.State.RUN) {
                return -1;
            }
            String id = engine.getExercise();
            return id != null ? AutoTemplates.index(id) : -1;
        } catch (Throwable t) {
            return -1;
        }
    }

    /** Estimated kcal of this session (total, with the open debt), −1 before the start. */
    public static double getKcal() {
        return energy != null ? energy.getKcal() : -1;
    }

    public static AiEnergy getEnergy() {
        return energy;
    }

    // ================================================================ writing

    private static void applyCycle(AutoEngine.Cmd c) {
        if (c == null) {
            return;
        }
        lastApplied = c;
        zeroed = false;
        for (Row r : rows) {
            r.raiseBudget = AutoLimits.RAISE_PER_CYCLE;
        }
        writeRows(c, false);
        double scale = 0;
        for (Row r : rows) {
            double f = AutoEngine.rowFrac(c, r.plan != null ? r.plan.phiMax : plan.phiMax);
            if (r.cal > 0 && f > 0 && r.writtenStrength >= 0) {
                scale = Math.max(scale, r.writtenStrength / (r.cal * f));
            }
        }
        if (scale > 0) {
            engine.setUserScale(scale);
        }
    }

    /** The strength a row gets on this cycle. */
    private static int rowStrength(Row r, AutoEngine.Cmd c, boolean calib) {
        if (r.block != null) {
            return 0;
        }
        if (calib) {
            return Math.max(0, Math.min(100, r.lastStrength));
        }
        AutoModel.Plan rp = r.plan != null ? r.plan : plan;
        double f = AutoEngine.rowFrac(c, rp.phiMax);
        // no program ceiling — the strength is the person's (owner, 1.1.526; the face too since 2026-11-25)
        double ceil = 100.0;
        if (f <= 0) {
            // a silent step (a wave's refill, a rest) is no "0" to climb back from: the next impulse is at the
            // person's level at once, not +5 a cycle (sim, 2026-11-25: every wave came back 5 → 6 → …)
            return 0;
        }
        int v = AutoLimits.rowStrength(r.cal, f, r.user, ceil, r.lastStrength);
        r.lastStrength = v;
        return v;
    }

    /** The zones the running step asks for on this row (a wave / even step, else the plan), before the person's moves. */
    private static int[] stepZones(Row r, AutoEngine.Cmd c) {
        int[] z = stepZonesRaw(r, c);
        for (int i = 0; i < z.length; i++) {
            z[i] = Math.max(0, Math.min(100, (int) Math.round(z[i] * r.zoneRatio[i] / 100.0)));
        }
        return z;
    }

    /** As {@link #stepZones} without the calibration's channel shares. */
    private static int[] stepZonesRaw(Row r, AutoEngine.Cmd c) {
        AutoModel.Plan rp = r.plan != null ? r.plan : plan;
        int[] z = c == null || c.zones == null ? rp.zones.clone() : c.zones.clone();
        for (int i = 0; i < z.length; i++) {
            if (rp.zoneLocked[i] && rp.zones[i] == 0) {
                z[i] = 0;
            }
            z[i] = Math.min(z[i], rp.zoneMax[i]);
        }
        return z;
    }

    /**
     * The step's zones + the person's own move per channel (owner, 1.1.286: every channel is set individually —
     * on a wave and an even step too; the move stays with the row for the rest of the session).
     */
    private static int[] rowZones(Row r, AutoEngine.Cmd c) {
        AutoModel.Plan rp = r.plan != null ? r.plan : plan;
        int[] base = stepZones(r, c);
        boolean moved = false;
        int[] want = new int[AutoModel.CHANNELS];
        for (int i = 0; i < want.length; i++) {
            want[i] = base[i] + r.zoneOffset[i];
            moved |= r.zoneOffset[i] != 0;
        }
        if (!moved) {
            return base;                                   // the wave as it is
        }
        return AutoLimits.clampZones(want, base, rp);
    }

    /**
     * The lead row's real output → the engine (strength / calibration, zones as set), so the fatigue, the rests,
     * the heat map and the timeline follow every manual change. Then, at most every 5 s, the forecast is rebuilt
     * when the person's strength factor or the double impulse has moved (the remaining time and the profile).
     */
    private static void feedLive(long now) {
        if (engine == null || stage != Stage.RUNNING) {
            return;
        }
        Row lead = null;
        for (Row r : rows) {
            if (r.block == null && r.cal > 0) {
                lead = r;
                break;
            }
        }
        AutoEngine.Cmd c = engine.getCurrent();
        boolean changed = false;
        if (lead != null && engine.getState() == AutoEngine.State.RUN && c != null) {
            engine.setLive(Math.max(0, lead.writtenStrength) / (double) lead.cal, lead.writtenZones, now);
            AutoModel.Plan rp = lead.plan != null ? lead.plan : plan;
            double planned = AutoEngine.rowFrac(c, rp.phiMax);
            double scale = planned > 0 ? Math.max(0, lead.writtenStrength) / (lead.cal * planned) : 1.0;
            boolean dbl = engine.isDoublePulseOn();
            changed = Math.abs(scale - forecastScale) > 0.03 || dbl != forecastDouble;
            forecastScale = scale;
            forecastDouble = dbl;
        }
        // the timeline's future runs on from the live state (strength, zones, µs, fatigue, dose, HR) — every
        // FORECAST_MS, at once (≥ 1 s) after a change of the output
        if (now - forecastMs >= FORECAST_MS || (changed && now - forecastMs >= 1000L)) {
            forecastMs = now;
            try {
                AutoEngine.Forecast f = engine.forecastFrom(now);
                if (f != null) {
                    forecast = f;
                }
            } catch (Throwable t) {
                WearableBleDiagLog.log("auto", "forecast: " + t);
            }
        }
    }

    /** How often the live forecast is rebuilt (ms). */
    static final long FORECAST_MS = 5000L;

    private static void writeRows(AutoEngine.Cmd c, boolean calib) {
        if (c == null) {
            return;
        }
        AiRamp.set(c.rampUpMs, c.rampDownMs);
        written = c;
        for (Row r : rows) {
            ProgramDataBean b = bean(r.item);
            if (b == null) {
                continue;
            }
            int strength = rowStrength(r, c, calib);
            int[] zones = rowZones(r, c);
            if (facePwUs > 0 && plan != null && AutoCatalog.isFace(plan.program)) {
                c.pwUs = facePwUs;                    // the face studio's chosen width, the whole session (§12)
            }
            b.hz = c.hz;
            b.pulseWidth = c.pwUs;
            b.pulseContinue = Math.max(1, c.onS);
            b.pulsePause = Math.max(1, c.offS);
            b.strenth = strength;
            // the row's 2nd-impulse switch stays as the session's setting (owner, 1.1.537: it followed every cycle and
            // the stock index buttons blinked); a cycle / a rest without it gives it 0 strength
            boolean pause = c.pauseHz > 0 && strength > 0 && AiSession.pauseAllowed(r.item);
            // ≤ 1 Hz: the limits switch the 2nd impulse off at every phase (SafeLimits AP) — steady "on" there blinked
            b.activePause = pause || (steadyDouble(r) && c.hz >= 2);
            if (pause) {
                b.pauseHz = c.pauseHz;
                b.pauseStrenthPercent = Math.max(1, (int) Math.round(strength * c.pauseSigma * secondScale));
            } else if (b.activePause) {
                b.pauseStrenthPercent = 0;
                if (b.pauseHz <= 0) {
                    b.pauseHz = 7;
                }
            }
            if (b.strenthBean != null && b.strenthBean.buwei != null) {
                for (int i = 0; i < Math.min(zones.length, b.strenthBean.buwei.length); i++) {
                    b.strenthBean.buwei[i] = zones[i];
                }
            }
            r.writtenStrength = strength;
            r.writtenZones = zones;
            if (strength > 0 && !calib) {
                AutoModel.Plan wp = r.plan != null ? r.plan : plan;
                r.working = strength;
                r.workFrac = wp != null ? AutoEngine.rowFrac(c, wp.phiMax) : 1.0;
            }
            if (r.item.data != null && r.item.data.inStart) {
                r.item.data.secondValue = b.pulseContinue;
            }
            try {
                r.item.onParamsChange();
            } catch (Throwable t) {
                WearableBleDiagLog.log("auto", "onParamsChange: " + t);
            }
        }
        try {
            MasterStrengthControl.resetApplied();
        } catch (Throwable ignored) {
        }
        if (!calib) {
            feedLive(System.currentTimeMillis());
        }
    }

    /** The session's double-impulse setting for this row (the switch the row shows, steady through the session). */
    private static boolean steadyDouble(Row r) {
        if (r == null || r.item == null || plan == null || !plan.doublePulseAllowed || !AiSession.pauseAllowed(r.item)) {
            return false;
        }
        return engine != null ? engine.isDoublePulseOn() : plan.input.doublePulse;
    }

    private static void zeroOutput() {
        zeroed = true;
        AutoEngine.Cmd c = written != null ? written : calibrationCmd();
        for (Row r : rows) {
            ProgramDataBean b = bean(r.item);
            if (b == null) {
                continue;
            }
            b.strenth = 0;
            b.activePause = steadyDouble(r) && (written == null || written.hz >= 2);   // steady; nothing goes out
            b.pauseStrenthPercent = 0;
            r.writtenStrength = 0;
            try {
                r.item.onParamsChange();
            } catch (Throwable t) {
                WearableBleDiagLog.log("auto", "zero: " + t);
            }
        }
        written = c;
    }

    /**
     * Manual changes on the main screen (spec §8): kept when inside the limits, brought back to
     * the limit otherwise. Stop on the main screen = pause.
     */
    private static void guard(long now) {
        if (written == null) {
            return;
        }
        boolean calib = stage == Stage.CALIB;
        AutoModel.Phase ph = engine != null ? engine.phase() : null;
        boolean running = engine != null && engine.getState() == AutoEngine.State.RUN;
        if (!calib && engine != null) {
            TrainItem l = leader();
            if (l != null && l.data != null && !l.data.start && running) {
                engine.userPause(now);
                zeroOutput();
                notice(AiText.t("Спряно от основния екран — Авто е на пауза.",
                        "Stopped from the main screen — Auto paused."), now, true);
                AutoUi.show();
                return;
            }
        }
        if (!calib && !running) {
            // paused / the start's countdown: the output stays at 0 — but a + pressed now is not thrown away
            // (owner, 1.1.549: "+ at the start does nothing"): it raises the row's level for when the impulses run
            boolean any = false;
            for (Row r : rows) {
                ProgramDataBean b = bean(r.item);
                if (b != null && b.strenth != 0) {
                    if (b.strenth > 0 && r.block == null && engine != null
                            && (engine.getState() == AutoEngine.State.COUNTDOWN || engine.getState() == AutoEngine.State.USER_PAUSE
                            || engine.getState() == AutoEngine.State.READY)) {
                        setRowStrength(r, Math.min(100, level(r) + b.strenth));
                        WearableBleDiagLog.log("auto", "+ while waiting → level " + level(r));
                    }
                    any = true;
                }
            }
            if (any) {
                zeroOutput();
            }
            return;
        }
        // 1 · frequency / ON / OFF / width / double impulse (common to all rows)
        for (Row r : rows) {
            ProgramDataBean b = bean(r.item);
            if (b == null) {
                continue;
            }
            boolean params = b.hz != written.hz || b.pulseWidth != written.pwUs
                    || b.pulseContinue != Math.max(1, written.onS) || b.pulsePause != Math.max(1, written.offS);
            boolean pulseNow = written.pauseHz > 0 && r.writtenStrength > 0 && AiSession.pauseAllowed(r.item);
            boolean pause = b.activePause != (pulseNow || (steadyDouble(r) && written.hz >= 2))
                    || (pulseNow && b.pauseHz != written.pauseHz);
            if (!params && !pause) {
                continue;
            }
            if (calib || engine == null) {
                writeRows(written, calib);
                notice(AiText.t("При калибриране честотата и паузите са на програмата.",
                        "During calibration frequency and pauses belong to the program."), LIMIT, now);
                return;
            }
            if (pause && !params) {
                boolean want = b.activePause;
                if (engine.isDoublePulseAvailable()) {
                    engine.setDoublePulse(want, now);
                    AutoEngine.Cmd c = engine.refresh(now);
                    lastApplied = c;
                    writeRows(c, false);
                    tip("double_main", AiText.t("Двоен импулс: лек нискочестотен импулс в паузата. Програмата решава в кои фази.",
                            "Double impulse: a light low-frequency pulse in the pause. The program decides in which phases."), now);
                } else {
                    writeRows(written, false);
                    notice(AiText.t("Тази програма / фаза няма двоен импулс.", "No double impulse in this program / phase."),
                            LIMIT, now);
                }
                return;
            }
            int wantHz = b.hz != written.hz ? b.hz : -1;
            int wantOn = b.pulseContinue != Math.max(1, written.onS) ? b.pulseContinue : -1;
            int wantOff = b.pulsePause != Math.max(1, written.offS)
                    ? Math.max(1, b.pulsePause - engine.getOffExtension()) : -1;
            int wantPw = b.pulseWidth != written.pwUs ? b.pulseWidth : -1;
            AutoEngine.Cmd c = engine.userParams(wantHz, wantOn, wantOff, wantPw, now);
            writeRows(c, false);
            lastApplied = c;
            boolean clamped = (wantHz > 0 && c.hz != wantHz) || (wantOn > 0 && c.onS != wantOn)
                    || (wantOff > 0 && c.offS != b.pulsePause) || (wantPw > 0 && c.pwUs != wantPw);
            boolean locked = ph != null && !ph.window.hz && !ph.window.on && !ph.window.off && !ph.window.pw;
            String now3 = c.hz + " Hz · " + c.onS + "/" + c.offS + " s · " + c.pwUs + " µs";
            if (locked) {
                notice(AiText.t("В тази фаза параметрите са фиксирани: ", "Parameters are fixed in this phase: ")
                        + now3, LIMIT, now);
            } else if (clamped) {
                notice(AiText.t("Лимит на фазата: ", "Phase limit: ") + windowText(ph, c)
                        + AiText.t(" → сега ", " → now ") + now3, LIMIT, now);
            } else {
                tip("params", AiText.t("Прието: ", "Taken: ") + now3 + AiText.t(". Важи до края на фазата; прозорец: ",
                        ". Holds until the phase ends; window: ") + windowText(ph, c), now);
            }
            return;
        }
        // 2 · zones and strength (per row)
        boolean rewrite = false;
        String msg = null;
        String msgKey = null;
        int msgKind = INFO;
        for (Row r : rows) {
            ProgramDataBean b = bean(r.item);
            if (b == null) {
                continue;
            }
            AutoModel.Plan rp = r.plan != null ? r.plan : plan;
            if (b.strenthBean != null && b.strenthBean.buwei != null && r.writtenZones != null) {
                int[] now10 = new int[AutoModel.CHANNELS];
                boolean changed = false;
                for (int i = 0; i < AutoModel.CHANNELS && i < b.strenthBean.buwei.length; i++) {
                    now10[i] = b.strenthBean.buwei[i];
                    changed |= now10[i] != r.writtenZones[i];
                }
                if (changed && r.block == null) {
                    // the row's own channel sliders set each channel's share against the program (owner, 1.1.316 at
                    // the calibration; 1.1.338 also during the run, templates and exercises alike): free, it holds
                    // from then on
                    int[] raw = stepZonesRaw(r, written);
                    for (int i = 0; i < AutoModel.CHANNELS; i++) {
                        if (now10[i] == r.writtenZones[i]) {
                            continue;
                        }
                        if (raw[i] > 0) {
                            r.zoneRatio[i] = Math.max(0, Math.min(300, (int) Math.round(now10[i] * 100.0 / raw[i])));
                            r.zoneOffset[i] = 0;
                        } else {
                            r.zoneOffset[i] = now10[i];
                        }
                    }
                    if (msgKind == INFO) {
                        msgKey = "calib_zone";
                        msg = who(r) + AiText.t("делът на зоните е зададен — пази се до края.",
                                "zone shares set — kept to the end.");
                    }
                    rewrite = true;
                } else if (changed) {
                    if (r.block != null) {
                        msg = who(r) + r.block;
                        msgKind = LIMIT;
                    } else {
                        // the person's move is kept as an offset over what the step asks (plan, wave or even step)
                        int[] base = stepZones(r, written);
                        int[] want = new int[AutoModel.CHANNELS];
                        for (int i = 0; i < AutoModel.CHANNELS; i++) {
                            want[i] = base[i] + r.zoneOffset[i] + (now10[i] - r.writtenZones[i]);
                        }
                        int[] z = AutoLimits.clampZones(want, base, rp);
                        for (int i = 0; i < AutoModel.CHANNELS; i++) {
                            r.zoneOffset[i] = z[i] - base[i];
                        }
                        int bad = -1;
                        int moved = -1;
                        for (int i = 0; i < AutoModel.CHANNELS; i++) {
                            if (z[i] != now10[i] && bad < 0) {
                                bad = i;
                            }
                            if (now10[i] != r.writtenZones[i] && moved < 0) {
                                moved = i;
                            }
                        }
                        if (bad >= 0) {
                            msg = who(r) + zoneReason(bad, now10[bad], z[bad], rp, base);
                            msgKind = LIMIT;
                        } else if (moved >= 0 && msgKind == INFO) {
                            msgKey = "zone";
                            msg = who(r) + AutoCues.zoneNames()[moved] + " " + z[moved]
                                    + (rp.zoneDelta >= 100
                                    ? AiText.t(" % — пази се до края. Силата на зоната е твоя.",
                                            " % — kept to the end. The zone's strength is yours.")
                                    : AiText.t(" % — пази се до края. Надолу свободно, нагоре до +",
                                            " % — kept to the end. Down freely, up to +")
                                    + rp.zoneDelta + AiText.t(" от програмата.", " over the program."));
                        }
                    }
                    rewrite = true;
                }
            }
            int s = b.strenth;
            if (s == r.writtenStrength) {
                continue;
            }
            if (r.block != null) {
                rewrite = true;
                msg = who(r) + r.block;
                msgKind = LIMIT;
                continue;
            }
            if (s < r.writtenStrength) {
                r.target = -1;                                 // a hand down stops a "↗ как миналия път" rise
                acceptStrength(r, s, calib);
                if (msgKind == INFO) {
                    msgKey = "strength_down";
                    msg = who(r) + AiText.t("сила ", "strength ") + s + " ↓" + limitText(r, calib)
                            + AiText.t(". Намалението се пази до края.", ". A reduction is kept to the end.");
                }
                continue;
            }
            // up: rate and envelope
            int allowed = Math.min(s, r.writtenStrength + (int) Math.floor(r.raiseBudget));
            if (!calib) {
                AutoModel.Plan rpl = r.plan != null ? r.plan : plan;
                double f = AutoEngine.rowFrac(written, rpl.phiMax);
                if (r.cal <= 0 && f > 0) {
                    // not calibrated at the start: this value becomes the calibration
                    r.cal = Math.min(100, (int) Math.round(allowed / f));
                } else {
                    // the start strength is no ceiling (owner, 1.1.315): a raise with + over the phase cap moves
                    // the calibration up with it, so the whole session runs on the new strength; +5 per pulse stays
                    double ceil = engine.rowCeiling(written, rpl.phiMax, rpl.envMax);
                    if (ceil > 0 && allowed > (int) Math.floor(r.cal * ceil + 1e-9)) {
                        r.cal = Math.min(100, (int) Math.ceil(allowed / ceil - 1e-9));
                    }
                    allowed = Math.min(allowed, (int) Math.floor(r.cal * ceil + 1e-9));
                }
            }
            int rateCap = r.writtenStrength + (int) Math.floor(r.raiseBudget);
            allowed = Math.max(r.writtenStrength, Math.min(100, allowed));
            r.raiseBudget = Math.max(0, r.raiseBudget - (allowed - r.writtenStrength));
            acceptStrength(r, allowed, calib);
            if (allowed < s) {
                rewrite = true;
                msgKind = LIMIT;
                if (allowed >= rateCap && allowed < 100) {
                    msg = who(r) + AiText.t("сила " + allowed + " — плавно: най-много +5 " + (calib ? "в секунда" : "на импулс"),
                            "strength " + allowed + " — gradually: at most +5 per " + (calib ? "second" : "pulse"));
                } else if (!calib) {
                    AutoModel.Plan rpl = r.plan != null ? r.plan : plan;
                    AutoModel.Phase cur = engine.phase();
                    msg = who(r) + AiText.t("таван на силата сега " + allowed + " (калибриране " + r.cal + " × "
                            + Math.round(100 * engine.rowCeiling(written, rpl.phiMax, rpl.envMax)) + " % в „"
                            + (cur != null ? cur.nameBg : "") + "“)",
                            "strength ceiling now " + allowed + " (calibration " + r.cal + " × "
                            + Math.round(100 * engine.rowCeiling(written, rpl.phiMax, rpl.envMax)) + " % in "
                            + (cur != null ? cur.nameEn : "") + ")");
                } else {
                    msg = who(r) + AiText.t("сила 100 — максимумът на уреда", "strength 100 — the device maximum");
                }
            } else if (msgKind == INFO) {
                msgKey = calib ? "calib_up" : "strength_up";
                msg = who(r) + AiText.t("сила ", "strength ") + allowed + " ↑" + limitText(r, calib)
                        + (calib ? AiText.t(". Качвай до целевото усещане, най-много +5 в секунда.",
                        ". Raise to the target feeling, at most +5 per second.")
                        : AiText.t(". Нагоре — до тавана на фазата, +5 на импулс.", ". Up — to the phase ceiling, +5 per pulse."));
            }
        }
        if (rewrite) {
            writeRows(written, calib);
        }
        if (msg != null) {
            if (msgKind == INFO) {
                tip(msgKey, msg, now);
            } else {
                notice(msg, msgKind, now);
            }
        }
    }

    /** " (limit now 42)" for a row, "" during the calibration. */
    private static String limitText(Row r, boolean calib) {
        if (calib || engine == null || written == null || r.cal <= 0) {
            return "";
        }
        AutoModel.Plan rp = r.plan != null ? r.plan : plan;
        int lim = (int) Math.floor(r.cal * engine.rowCeiling(written, rp.phiMax, rp.envMax) + 1e-9);
        return AiText.t(" (лимит сега ", " (limit now ") + Math.min(100, lim) + ")";
    }

    private static void acceptStrength(Row r, int s, boolean calib) {
        r.writtenStrength = s;
        r.lastStrength = s;
        if (!calib) {
            AutoModel.Plan rp = r.plan != null ? r.plan : plan;
            double f = AutoEngine.rowFrac(written, rp.phiMax);
            if (r.cal > 0 && f > 0) {
                r.user = Math.max(0.1, s / (r.cal * f));
            }
        }
    }

    private static void notice(String text, long now, boolean force) {
        notice(text, force ? SAFETY : LIMIT, now);
    }

    /**
     * A hint for the screen: the hint card and the board show it; a toast only when neither is on
     * screen. A lower kind does not replace a higher one younger than 3 s.
     */
    static void notice(String text, int kind, long now) {
        if (text == null || text.length() == 0) {
            return;
        }
        if (kind < lastNoticeKind && now - lastNoticeMs < 3000L) {
            return;
        }
        boolean same = text.equals(lastNotice);
        lastNotice = text;
        lastNoticeKind = kind;
        lastNoticeMs = now;
        if (!same) {
            WearableBleDiagLog.log("auto", "notice[" + kind + "]: " + text);
        }
        if (AutoHints.isShowing() || AutoUi.isShowing() || kind == INFO) {
            return;
        }
        if (kind < SAFETY && now - lastGuardToastMs < GUARD_TOAST_GAP_MS) {
            return;
        }
        lastGuardToastMs = now;
        try {
            if (panelRoot != null) {
                android.widget.Toast.makeText(panelRoot.getContext(), text, android.widget.Toast.LENGTH_SHORT).show();
            }
        } catch (Throwable ignored) {
        }
    }

    /** Safety / regulation events of the engine, told once each (spec §4, §7). */
    private static void engineEvents(long now) {
        if (engine == null || plan == null) {
            return;
        }
        int ce = engine.getCorridorExt();
        if (ce > seenCorridorExt) {
            notice(AiText.t("Пулсът е над зоната (" + engine.getHr(now) + " > " + plan.corridorHiHr() + ") — ",
                    "HR above the zone (" + engine.getHr(now) + " > " + plan.corridorHiHr() + ") — ")
                    + engine.protectText(), LIMIT, now);
        } else if (ce == 0 && seenCorridorExt > 0) {
            tip("corridor_ok", AiText.t("Пулсът е в зоната — импулсът е отново по програмата.",
                    "HR back in the zone — the impulse is the program's again."), now);
        }
        seenCorridorExt = ce;
        int de = engine.getDoseExt();
        if (de > seenDoseExt) {
            notice(AiText.t("Над плановата доза — ", "Above the planned dose — ") + engine.protectText(), LIMIT, now);
        }
        seenDoseExt = de;
        if (engine.isDoseStopped() && !seenDoseStop) {
            seenDoseStop = true;
            notice(AiText.t("Бюджетът на дозата е изчерпан — към охлаждане", "Dose budget used up — to the cool-down"),
                    SAFETY, now);
        }
        int hr = engine.getHr(now);
        if (hr > 0 && plan.hrUse != AutoModel.HrUse.NONE && hr >= plan.hrCap - 5 && hr < plan.hrCap
                && now - hrNearMs > 60000L) {
            hrNearMs = now;
            notice(AiText.t("Пулсът наближава тавана: " + hr + " / " + plan.hrCap + " — забави темпото",
                    "HR near the ceiling: " + hr + " / " + plan.hrCap + " — slow down"), SAFETY, now);
        }
    }

    /** Name of a row for a hint ("" in a single-client session). */
    private static String who(Row r) {
        if (rows.size() <= 1) {
            return "";
        }
        return (r.name.length() > 0 ? r.name : AiText.t("Участник ", "Participant ") + (rows.indexOf(r) + 1)) + ": ";
    }

    /** Why zone {@code i} was brought back (a lock, the zone maximum, +delta). */
    private static String zoneReason(int i, int wanted, int got, AutoModel.Plan rp, int[] base) {
        String[] n = AutoCues.zoneNames();
        if (rp.zoneLocked[i]) {
            return n[i] + AiText.t(" е заключена на ", " is locked at ") + got + " %";
        }
        if (wanted > rp.zoneMax[i]) {
            return n[i] + AiText.t(" най-много ", " at most ") + rp.zoneMax[i] + " %";
        }
        if (base != null && wanted > base[i] + rp.zoneDelta && got == Math.min(base[i] + rp.zoneDelta, rp.zoneMax[i])) {
            return n[i] + " " + got + AiText.t(" % — нагоре най-много +", " % — up at most +") + rp.zoneDelta
                    + AiText.t(" над програмата (", " over the program (") + base[i] + ")";
        }
        return n[i] + " " + got + " %";
    }

    /** The phase window as text: what a person may set now. */
    private static String windowText(AutoModel.Phase ph, AutoEngine.Cmd c) {
        if (ph == null || c == null || c.base == null) {
            return "";
        }
        AutoModel.Window w = ph.window;
        AutoModel.Step b = c.base;
        StringBuilder sb = new StringBuilder();
        if (w.hz) {
            int d = Math.max(1, (int) Math.round(b.hz * w.hzShare));
            sb.append(b.hz - d).append("–").append(Math.min(AutoLimits.hzMax(plan), b.hz + d)).append(" Hz");
        }
        if (w.on) {
            sb.append(sb.length() > 0 ? " · " : "").append("ON ").append(Math.max(1, b.onS - w.onMinus)).append("–")
                    .append(Math.min(b.onS + w.onPlus, AutoLimits.onMax(plan, ph))).append(" s");
        }
        if (w.off) {
            sb.append(sb.length() > 0 ? " · " : "").append(AiText.t("пауза ", "pause ")).append(Math.max(1, b.offS - w.offMinus))
                    .append("–").append(b.offS + w.offPlus).append(" s");
        }
        if (w.pw) {
            sb.append(sb.length() > 0 ? " · " : "").append(b.pwUs - w.pwDelta).append("–")
                    .append(Math.min(AutoLimits.pwMax(c.hz), b.pwUs + w.pwDelta)).append(" µs");
        }
        return sb.toString();
    }

    // ================================================================ device

    static TrainItem leader() {
        List<TrainItem> l = items();
        return l.isEmpty() ? null : l.get(0);
    }

    static List<TrainItem> items() {
        List<TrainItem> out = new ArrayList<TrainItem>();
        if (manager == null) {
            return out;
        }
        try {
            List<TrainItem> list = manager.getItemList();
            if (list != null) {
                for (TrainItem item : list) {
                    if (item != null && !item.isEmpty() && item.getTrainProgram() != null) {
                        out.add(item);
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        return out;
    }

    private static ProgramDataBean bean(TrainItem item) {
        try {
            return item != null && item.getTrainProgram() != null ? item.getTrainProgram().matchProgram() : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static int strengthOf(TrainItem item) {
        ProgramDataBean b = bean(item);
        return b != null ? b.strenth : 0;
    }

    private static String nameOf(TrainItem item) {
        try {
            TrainUser u = item.data.trainUser;
            if (u.nickName != null && u.nickName.length() > 0) {
                return u.nickName;
            }
            return u.name != null ? u.name : "";
        } catch (Throwable t) {
            return "";
        }
    }

    private static void ensureDeviceRunning() {
        TrainItem l = leader();
        if (l == null || l.data == null || l.data.start) {
            return;
        }
        try {
            manager.startAll();
        } catch (Throwable t) {
            WearableBleDiagLog.log("auto", "startAll: " + t);
        }
    }

    private static void setWorkLengthAll(int seconds) {
        for (TrainItem item : items()) {
            item.workLength = seconds;
        }
    }

    private static void stopDevice() {
        AiRamp.clear();
        try {
            if (manager != null) {
                manager.stopAll();
            }
        } catch (Throwable t) {
            WearableBleDiagLog.log("auto", "stopAll: " + t);
        }
    }

    private static void acquireBand(Activity a) {
        try {
            if (a != null && isBandConfigured(a)) {
                NotifyWearableBridge.acquire(a, OWNER_BAND);
            }
        } catch (Throwable t) {
            WearableBleDiagLog.log("auto", "acquireBand: " + t);
        }
    }

    private static void releaseBand() {
        try {
            NotifyWearableBridge.release(panelRoot != null ? panelRoot.getContext() : null, OWNER_BAND);
        } catch (Throwable t) {
            WearableBleDiagLog.log("auto", "releaseBand: " + t);
        }
    }

    // ================================================================ persistence

    private static void loadOptions(Context c) {
        input = new AutoModel.Input();
        if (c == null) {
            return;
        }
        try {
            SharedPreferences p = c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            input.goal = AutoModel.Goal.valueOf(p.getString("goal", "TONE"));
            input.kind = AutoModel.Kind.valueOf(p.getString("kind", "ACTIVE"));
            input.programId = p.getString("program", null);
            input.operator = AiModel.Operator.valueOf(p.getString("operator", "TRAINER"));
            input.intensity = AutoModel.Intensity.valueOf(p.getString("intensity", "STANDARD"));
            input.doublePulse = p.getBoolean("double", true);
            input.exercises = p.getBoolean("exercises", true);
        } catch (Throwable ignored) {
        }
    }

    private static void saveOptions(Context c) {
        if (c == null) {
            return;
        }
        try {
            c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
                    .putString("goal", input.goal.name())
                    .putString("kind", input.kind.name())
                    .putString("program", input.programId)
                    .putString("operator", input.operator.name())
                    .putString("intensity", input.intensity.name())
                    .putBoolean("double", input.doublePulse)
                    .putBoolean("exercises", input.exercises)
                    .apply();
        } catch (Throwable ignored) {
        }
    }

    static View getPanelRoot() {
        return panelRoot;
    }
}
