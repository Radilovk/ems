package com.isaigu.gymapp.ai;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * XEMS Smart Session data model (docs/xems-smart-session-spec.md §1, §3, §4).
 * Pure Java — no Android dependencies, so the engine runs in JVM tests.
 */
public final class AiModel {
    private AiModel() {}

    public enum Goal { TONE, FAT, MASSAGE, DRAIN, CELLULITE }

    public enum Mode { ACTIVE, PASSIVE }

    public enum Sex { MALE, FEMALE }

    public enum Fitness { LOW, MID, HIGH }

    public enum Operator { TRAINER, SELF }

    public enum PhaseId { WARMUP, MAIN, METABOLIC, COOLDOWN }

    public enum BlockMode { FATIGUE_DRIVEN, CONTINUOUS }

    /**
     * Double impulse (active pause between impulses): AUTO = on where the AI programs it,
     * PASSIVE = off (silence between impulses). ACTIVE is kept only for stored preferences and
     * behaves like AUTO — where and how is always the AI's decision.
     */
    public enum PauseMode { AUTO, PASSIVE, ACTIVE }

    /** Drainage needs full relaxation between contractions (vessels refill), so no active pause. */
    public static boolean activePauseAllowed(Goal goal) {
        return goal != Goal.DRAIN;
    }

    /** §1.2 — answered before every session. */
    public static final class Screening {
        /** R15 contraindication key → answer (true = present → REJECT). */
        public final Map<String, Boolean> contraindications = new LinkedHashMap<String, Boolean>();
        public boolean feverOrIllness;
        public boolean alcoholOrStress48h;
        public boolean ateLast2h = true;
        public boolean hydrated = true;
        public boolean hrLoweringMedication;
        public boolean knownArrhythmia;
        public boolean restedLast10min = true;
    }

    /** §1 */
    public static final class SessionInput {
        public Goal goal = Goal.TONE;
        public Mode mode = Mode.ACTIVE;
        public Sex sex = Sex.MALE;
        public int age = 35;
        /** For the energy model only (kcal). */
        public double weightKg = 75;
        /** Height in cm (the AI coach's intake; 0 = unknown). */
        public int heightCm;
        /** EMS sessions before this one (the coach's intake / the history); −1 = unknown (no adaptation rule). */
        public int sessions = -1;
        public Fitness fitness = Fitness.MID;
        /** null → template default. */
        public Integer totalSeconds;
        public Operator operator = Operator.TRAINER;
        public Screening screening = new Screening();
        /** Optional HR ceiling; for SELF it may only lower the derived cap. */
        public Integer hrCapOverride;
        public PauseMode pause = PauseMode.AUTO;
        /** Focus zones and state from the client form (AiPersonal). */
        public java.util.Set<String> focus = new java.util.HashSet<String>();
        public java.util.Set<String> cond = new java.util.HashSet<String>();
        /** How the client is today (AiPersonal.TODAY): never blocks, quietly softens the session. */
        public java.util.Set<String> today = new java.util.HashSet<String>();
        /** Today from the client's phone (AiProfile.phoneHints / phoneLine): pre-marks "Как е днес" at setup. */
        public java.util.Set<String> phoneHints = new java.util.HashSet<String>();
        public String phoneLine = "";
        /** Scale (fresh measurement), &lt; 0 = not measured: lean mass and skeletal muscle (kg). */
        public double leanKg = -1;
        public double skeletalKg = -1;
        /** Muscle per suit channel against the body's mean (mean ≈ 1); null = the standard distribution. */
        public double[] chMuscle;
        /** Today's scale readiness (1 / 0.85 / 0.7). */
        public double readiness = 1.0;
        /** Focus zone the scale asks for (client-form key); null = none. */
        public String scaleFocus;

        public boolean isTraining() {
            return mode == Mode.ACTIVE;
        }
    }

    /** §1.1 — allowed goal × mode combinations. */
    public static boolean isAllowed(Goal goal, Mode mode) {
        if (goal == Goal.TONE || goal == Goal.FAT) {
            return true;
        }
        return mode == Mode.PASSIVE;
    }

    /** Derived physiology and corridors (§2, §3). */
    public static final class Profile {
        public int hrRest;
        public double sigmaRest;
        public long dtHrMs;
        public boolean hrAvailable;
        public int hrMax;
        public int hrr;
        public double xLo = Double.NaN;
        public double xHi;
        public double xCap;
        public double xRec;
        public int hrCap;
        /** c_rate from the measured sample interval (§2.1). */
        public double cRate;
        public double cMed = 1.0;
        /** true → HR only feeds G7 (§2.1, §8 passive programs). */
        public boolean safetyOnly;
        public final List<String> flags = new ArrayList<String>();

        public int hrAt(double x) {
            return (int) Math.round(hrRest + x * hrr);
        }

        public double xOf(double hr) {
            return hrr > 0 ? (hr - hrRest) / hrr : 0.0;
        }
    }

    /** One stimulation cycle definition (§4.1). */
    public static final class CycleSpec {
        public int hz;
        public int pwUs;
        public int onS;
        /** 0 = continuous; the device needs ≥1 s, the driver maps 0 → 1 s. */
        public int offS;
        /** Segment strength factor vs calibrated ceiling (σ). */
        public double sigma = 1.0;
        /** Active pause frequency during OFF (0 = passive pause). */
        public int pauseHz;
        /** Active pause strength as a share of this cycle's work strength. */
        public double pauseSigma;

        public CycleSpec() {}

        public CycleSpec(int hz, int pwUs, int onS, int offS, double sigma) {
            this.hz = hz;
            this.pwUs = pwUs;
            this.onS = onS;
            this.offS = offS;
            this.sigma = sigma;
        }

        public CycleSpec copy() {
            CycleSpec c = new CycleSpec(hz, pwUs, onS, offS, sigma);
            c.pauseHz = pauseHz;
            c.pauseSigma = pauseSigma;
            return c;
        }

        public boolean hasActivePause() {
            return pauseHz > 0 && pauseSigma > 0 && offS > 0;
        }

        public boolean isTetanic() {
            return hz >= 20;
        }
    }

    /** §4.1 Phase. */
    public static final class Phase {
        public PhaseId id;
        public int durationS;
        public double phiStart;
        public double phiEnd;
        public BlockMode blockMode = BlockMode.CONTINUOUS;
        public CycleSpec a;
        /** Optional alternating segment B (A↔B every cycle). */
        public CycleSpec b;
        public String exerciseClass = "FULL";

        public double phiAt(double progress) {
            double p = Math.max(0.0, Math.min(1.0, progress));
            return phiStart + (phiEnd - phiStart) * p;
        }
    }

    public static final class Plan {
        public final List<Phase> phases = new ArrayList<Phase>();
        public int totalS;
        /** Relative dose units (ρ·µs·Hz·s), see §6.2. */
        public double qPlan;
        public double qBudget;
        public double phiMax = 1.0;
        /** CR10 target band for calibration (§9 CALIB). */
        public int cr10Lo;
        public int cr10Hi;
        /** Fatigue parameters by fitness (§6.3). */
        public double fMax;
        public double fRec;
        public double tauR;
        /** Double impulse on at the start (programmed cycles use their pause). */
        public boolean pauseOn;
        /** The plan has cycles with a programmed active pause (so it can be switched live). */
        public boolean pauseAvailable;
        /** Q_plan with the double impulse on / off (the budget follows a live switch). */
        public double qPlanPauseOn;
        public double qPlanPauseOff;
        /** Planned dose of the cool-down: the G6 budget keeps room for it (it is never cut). */
        public double qCool;
        /** What the client's focus zones and state changed (AiPersonal); never null after build. */
        public AiPersonal.Effect personal;
    }
}
