package com.isaigu.gymapp.wearable.vr;

import java.util.Locale;

/**
 * Encouraging notes in the headset during any game (docs/xems-vr-cheer.md, owner 2026-12): the kcal of the session
 * (the same number as the tablet's dial: EMS + the game's movement, the HR band only refines it) with a sweet in
 * brackets — biscuits that climb, then a slice of pizza / chocolate — and now and then the walking it equals; one
 * summary at the end. Only encouragement, round numbers, at most one note a minute. Shown by the bHaptics listener as
 * a system notification (the one thing Horizon OS draws over a running immersive game).
 */
public final class VrCheer {
    public static final int BISCUIT = 45;          // kcal, one plain biscuit
    public static final int STEP = 135;            // kcal: ¼ of a 100 g chocolate bar ≈ ½ slice of pizza
    /**
     * Owner 2026-12-16: off for now — without the game's own data (a Meta Store game, no HR band) the kcal of the
     * movement are a guess, so nothing is shown in front of the client's eyes. The engine stays, ready to switch on.
     */
    public static final boolean NOTES_ON = false;
    public static final long MIN_GAP_MS = 60_000L;
    public static final long WALK_GAP_MS = 300_000L;
    /** The session is over when the kcal stop rising for this long. */
    public static final long IDLE_END_MS = 90_000L;
    /** Gross kcal per km of walking at 5 km/h ≈ 3.5 MET → 0.7 kcal / kg / km. */
    public static final double WALK_KCAL_PER_KG_KM = 0.7;

    // ------------------------------------------------------------------------------ the ladder (pure)

    /** The n-th milestone (n ≥ 1) in kcal: 45 … 225 by biscuits, then every 135. */
    static int milestone(int n) {
        return n <= 5 ? n * BISCUIT : (n - 4) * STEP;
    }

    /** What the n-th milestone equals. */
    static String sweet(int n) {
        if (n <= 5) return n + (n == 1 ? " бисквита" : " бисквити") + " 🍪";
        int q = n - 4;                              // quarters of a chocolate bar
        if (q % 4 == 2) return pizza(q / 2);        // 270, 810, 1350: whole slices of pizza
        return chocolate(q) + " 🍫";
    }

    private static String pizza(int slices) {
        return (slices == 1 ? "1 парче пица" : slices + " парчета пица") + " 🍕";
    }

    /** {@code q} quarters of a chocolate bar in words. */
    static String chocolate(int q) {
        int whole = q / 4;
        int rest = q % 4;
        String frac = rest == 1 ? "¼" : rest == 2 ? "½" : rest == 3 ? "¾" : "";
        if (whole == 0) return frac + " шоколад";
        if (whole == 1 && rest == 0) return "цял шоколад";
        return whole + frac + " шоколада";
    }

    /** Kilometres of walking with the same kcal, down to ½ km. */
    static double walkKm(double kcal, double weightKg) {
        double w = weightKg > 30 ? weightKg : 75;
        return Math.floor(kcal / (WALK_KCAL_PER_KG_KM * w) * 2.0) / 2.0;
    }

    static String km(double km) {
        return (km == Math.floor(km) ? String.valueOf((int) km) : String.format(Locale.US, "%.1f", km).replace('.', ','))
                + " км";
    }

    private static final String[] OPEN = {"Изгори", "Вече изгори", "Браво! Изгори"};

    /** The pure engine: one call a second, a note when one is due. */
    static final class Core {
        private double lastKcal = -1;
        private long lastRiseMs;
        private int next = 1;
        private long lastNoteMs = -MIN_GAP_MS;
        private long lastWalkMs;
        private double lastWalkKm;
        private boolean active;
        private boolean summed;
        private int notes;

        /**
         * @param kcal    the session's kcal now (gross, as the dial)
         * @param linked  the listener answers (else nothing is spent: the notes wait)
         * @return the note to show now, or null
         */
        String step(long nowMs, double kcal, double weightKg, boolean linked) {
            if (lastKcal >= 0 && kcal < lastKcal - 5) {           // a new session (the count started again)
                reset();
            }
            if (kcal > lastKcal + 0.05) {
                if (lastKcal >= 0) {
                    active = true;
                    summed = false;
                }
                lastRiseMs = nowMs;
            }
            lastKcal = Math.max(lastKcal, kcal);
            if (!linked) return null;
            if (active && nowMs - lastRiseMs > IDLE_END_MS) return end(weightKg);
            if (!active || nowMs - lastNoteMs < MIN_GAP_MS) return null;
            int reached = 0;
            while (milestone(next) <= kcal) {
                reached = next;
                next++;
            }
            if (reached > 0) {
                lastNoteMs = nowMs;
                return OPEN[notes++ % OPEN.length] + " " + milestone(reached) + " kcal (" + sweet(reached) + ")";
            }
            double k = walkKm(kcal, weightKg);
            // walking only between sweets (after the first one), a whole km more than last time, ~every 5 min
            if (notes > 0 && k >= 1 && k >= lastWalkKm + 1 && nowMs - lastWalkMs >= WALK_GAP_MS
                    && nowMs - lastNoteMs >= MIN_GAP_MS * 2) {
                lastWalkKm = k;
                lastWalkMs = nowMs;
                lastNoteMs = nowMs;
                return "До тук — колкото " + km(k) + " ходене 🚶";
            }
            return null;
        }

        /** The training was stopped / went quiet: one summary (only after something was burnt). */
        String end(double weightKg) {
            if (!active || summed || lastKcal < 30) {
                active = false;
                return null;
            }
            summed = true;
            active = false;
            int k = (int) Math.round(lastKcal);
            int n = 0;
            while (milestone(n + 1) <= lastKcal) n++;
            String s = "Днес: " + k + " kcal 🔥";
            if (n > 0) s += " — " + (milestone(n) < k ? "повече от " : "") + sweet(n).replace(" 🍪", "").replace(" 🍫", "")
                    .replace(" 🍕", "");
            double w = walkKm(lastKcal, weightKg);
            if (w >= 0.5) s += ", колкото " + km(w) + " ходене";
            return s;
        }

        void reset() {
            lastKcal = -1;
            next = 1;
            lastNoteMs = -MIN_GAP_MS;
            lastWalkMs = 0;
            lastWalkKm = 0;
            active = false;
            summed = false;
            notes = 0;
        }
    }

    // ------------------------------------------------------------------------------ the ticker

    private static final Core CORE = new Core();
    private static volatile Thread thread;
    private static volatile String lastText = "";
    private static volatile long lastAtMs;

    private VrCheer() {}

    /** The last note sent to the headset ("" = none yet) — the VR sheet shows it. */
    public static String lastText() {
        return lastText;
    }

    public static long lastAtMs() {
        return lastAtMs;
    }

    static synchronized void start() {
        if (thread != null) return;
        Thread t = new Thread(new Tick(), "xems-vr-cheer");
        t.setDaemon(true);
        thread = t;
        t.start();
    }

    static synchronized void stop() {
        Thread t = thread;
        thread = null;
        if (t != null) t.interrupt();
        com.isaigu.gymapp.ai.AiEnergy.vrMet = 0;
    }

    /** A full stop of the training: the summary now. */
    static void onTrainingStopped() {
        String s;
        synchronized (CORE) {
            s = CORE.end(com.isaigu.gymapp.ai.AiEnergy.lastWeightKg);
        }
        show(s);
    }

    private static void show(String s) {
        if (!NOTES_ON) return;
        if (s == null || !VrHeadset.INSTANCE.linked()) return;
        lastText = s;
        lastAtMs = System.currentTimeMillis();
        VrHeadset.INSTANCE.note(s);
    }

    static final class Tick implements Runnable {
        @Override
        public void run() {
            while (thread == Thread.currentThread()) {
                try {
                    VrHeadset h = VrHeadset.INSTANCE;
                    boolean linked = h.linked();
                    long now = System.currentTimeMillis();
                    com.isaigu.gymapp.ai.AiEnergy.vrMet = VrMotion.now(!h.playing().isEmpty());
                    com.isaigu.gymapp.ai.AiEnergy.vrMetAtMs = now;
                    double kcal = com.isaigu.gymapp.wearable.HrGuard.liveKcal();
                    String s;
                    synchronized (CORE) {
                        s = CORE.step(now, kcal, com.isaigu.gymapp.ai.AiEnergy.lastWeightKg, linked);
                    }
                    show(s);
                } catch (Throwable t) {
                    com.isaigu.gymapp.widget.XemsGuard.report("VrCheer.tick", t);
                }
                try {
                    Thread.sleep(1000L);
                } catch (InterruptedException e) {
                    return;
                }
            }
        }
    }
}
