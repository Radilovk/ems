package com.isaigu.gymapp.wearable;

import java.util.ArrayList;
import java.util.List;

/**
 * "Последните 48 часа" (owner, 2026-12-23): what the client's phone and the last EMS training say, each on a scale of
 * 1–5 (5 = rested, train as planned), and which impulse parameters could follow. Pure Java, no AI: the same data always
 * gives the same answer. Test: scripts/day-sim/run.sh; the rules: docs/xems-day.md.
 * <ul>
 *   <li>Only what is clear is shown: no value, an impossible value, or no usual level of this client to compare with
 *       (the phone's days are broken) → the line is not there. Nothing is guessed.</li>
 *   <li>48 hours, because the muscles still carry a training of the day before yesterday; the nearer, the heavier.</li>
 *   <li>The strength is never touched — it is the trainer's / the client's, by feel.</li>
 * </ul>
 */
public final class DayCore {
    public static final int HRV = 0, PULSE = 1, SLEEP = 2, EMS = 3, WORKOUT = 4, STEPS = 5;
    /** How much each one weighs in the whole: the body's own answer first, then sleep and load, the steps last. */
    static final int[] WEIGHT = {3, 2, 2, 2, 2, 1};
    static final long DAY_MS = 24 * 3600000L;
    static final long WINDOW_MS = 48 * 3600000L;

    private DayCore() {}

    /** What came in; NaN / 0 = not known. */
    public static final class In {
        public long now;
        /** When the phone sent it; the summary is of today (the studio's day). */
        public long at;
        public boolean today;
        public double sleep = Double.NaN;
        /** The night before the last one, and yesterday's steps. */
        public double sleep1 = Double.NaN;
        public int steps1 = -1;
        public int rhr;
        public int rhr14;
        public int hrv;
        public int hrv14;
        public int steps = -1;
        public int steps7;
        /** Workouts: {end ms, minutes, kind 0 light / 1 usual / 2 hard}. */
        public final List<long[]> workouts = new ArrayList<long[]>();
        /** End of the last EMS training on this tablet, 0 = none. */
        public long emsEnd;
    }

    public static final class Line {
        public final int kind;
        /** 1–5, 5 = rested. */
        public final int level;
        public final double value;
        /** The client's usual value (pulse, HRV, steps), else 0. */
        public final double usual;
        /** The day before (sleep: the night before; steps: yesterday) or, for a workout, the hours since the newest; -1 = none. */
        public final double before;

        Line(int kind, int level, double value, double usual) {
            this(kind, level, value, usual, -1);
        }

        Line(int kind, int level, double value, double usual, double before) {
            this.kind = kind;
            this.level = level;
            this.value = value;
            this.usual = usual;
            this.before = before;
        }
    }

    public static final class Out {
        public final List<Line> lines = new ArrayList<Line>();
        /** 1–5, or 0 = not enough to say one thing about the whole day. */
        public int overall;

        public Line get(int kind) {
            for (Line l : lines) {
                if (l.kind == kind) {
                    return l;
                }
            }
            return null;
        }

        int lowest() {
            int m = 5;
            for (Line l : lines) {
                m = Math.min(m, l.level);
            }
            return m;
        }
    }

    public static Out read(In in) {
        Out o = new Out();
        long age = in.now - in.at;
        boolean phone = in.at > 0 && age < DAY_MS && age > -2 * 3600000L;
        // the night and the heart belong to the day they were sent on: yesterday's are not about this morning
        if (phone && in.today) {
            if (in.hrv >= 8 && in.hrv <= 250 && in.hrv14 >= 8) {
                double r = in.hrv / (double) in.hrv14;
                if (r >= 0.3 && r <= 2) {
                    o.lines.add(new Line(HRV, r >= 0.95 ? 5 : r >= 0.88 ? 4 : r > 0.80 ? 3 : r >= 0.65 ? 2 : 1, in.hrv,
                            in.hrv14));
                }
            }
            if (in.rhr >= 30 && in.rhr <= 120 && in.rhr14 >= 30) {
                int d = in.rhr - in.rhr14;
                if (Math.abs(d) <= 25) {
                    o.lines.add(new Line(PULSE, d <= 1 ? 5 : d <= 3 ? 4 : d <= 5 ? 3 : d <= 9 ? 2 : 1, in.rhr, in.rhr14));
                }
            }
            if (in.sleep >= 3 && in.sleep <= 14) {           // under 3 h the tracking has most likely broken off
                double s = in.sleep;
                int l = s >= 7 ? 5 : s >= 6.25 ? 4 : s >= 5.5 ? 3 : s >= 4.5 ? 2 : 1;
                boolean two = in.sleep1 >= 3 && in.sleep1 <= 14;
                if (two && in.sleep1 < 5.5) {                // the second short night in a row: one good night does not pay it all back
                    l = Math.max(1, l - 1);
                }
                o.lines.add(new Line(SLEEP, l, s, 0, two ? in.sleep1 : -1));
            }
        }
        if (in.emsEnd > 0 && in.now >= in.emsEnd && in.now - in.emsEnd < WINDOW_MS) {
            double h = (in.now - in.emsEnd) / 3600000.0;
            o.lines.add(new Line(EMS, h < 12 ? 1 : h < 24 ? 2 : 3, h, 0));
        }
        if (in.at > 0 && age < WINDOW_MS && age > -2 * 3600000L) {
            double load = 0;
            int min = 0;
            long last = 0;
            for (long[] w : in.workouts) {
                if (w[1] >= 5 && w[1] <= 600 && w[0] <= in.now + 60000L && in.now - w[0] < WINDOW_MS
                        && !(in.emsEnd > 0 && Math.abs(w[0] - in.emsEnd) < 40 * 60000L)) {   // the EMS itself, on the client's watch
                    min += w[1];
                    last = Math.max(last, w[0]);
                    // the second day back still counts: a hard one (running, strength) stays longer in the muscles
                    double left = in.now - w[0] < DAY_MS ? 1 : w[2] == 2 ? 0.7 : 0.5;
                    load += left * w[1] * (w[2] == 0 ? 0.4 : w[2] == 2 ? 1.4 : 1);
                }
            }
            if (min > 0) {                                   // none recorded is not "did not train": no line then
                o.lines.add(new Line(WORKOUT, load < 15 ? 5 : load < 30 ? 4 : load < 60 ? 3 : load < 100 ? 2 : 1, min, 0,
                        Math.max(0, in.now - last) / 3600000.0));
            }
        }
        if (phone && in.today && in.steps7 >= 500) {
            boolean now = in.steps >= 100 && in.steps <= 80000, was = in.steps1 >= 100 && in.steps1 <= 80000;
            if (now || was) {                                // yesterday's weigh one step less than today's
                int l = Math.min(now ? steps(in.steps, in.steps7) : 5, was ? Math.min(5, steps(in.steps1, in.steps7) + 1) : 5);
                o.lines.add(new Line(STEPS, l, now ? in.steps : 0, in.steps7, was ? in.steps1 : -1));
            }
        }
        o.overall = overall(o);
        return o;
    }

    /** Against this client's own usual day, not one number for all. */
    private static int steps(int n, int usual) {
        double r = n / (double) usual;
        int l = r <= 1.1 ? 5 : r <= 1.4 ? 4 : r <= 1.8 ? 3 : r <= 2.5 ? 2 : 1;
        return n < 6000 ? 5 : n < 9000 ? Math.max(4, l) : l;
    }

    /** One level for the day: needs the body's own sign (HRV, pulse or sleep) and at least two lines. */
    static int overall(Out o) {
        boolean body = o.get(HRV) != null || o.get(PULSE) != null || o.get(SLEEP) != null;
        if (!body || o.lines.size() < 2) {
            return 0;
        }
        double sum = 0, w = 0;
        for (Line l : o.lines) {
            sum += l.level * WEIGHT[l.kind];
            w += WEIGHT[l.kind];
        }
        double v = sum / w;
        Line h = o.get(HRV), p = o.get(PULSE);
        if (h != null && p != null && h.level <= 2 && p.level <= 2) {
            v -= 0.7;                                        // the two say the same thing: more certain, so heavier
        }
        int r = (int) Math.floor(v + 0.5);
        // one very poor sign is not averaged away, and the whole is never worse than its worst line
        return Math.max(o.lowest(), Math.min(Math.min(5, o.lowest() + 2), r));
    }

    // ---------------------------------------------------------------- the impulse

    public static final int OFF = 0, HZ = 1, RISE = 2, ON = 3, N = 4;

    /**
     * {pause s, Hz, rise ms, impulse s} for the day, from the ones on the row. The same array values back = nothing to
     * change. Only a fused impulse (≥ 20 Hz) is eased: a low one (massage, drainage) is light already. Always towards
     * lighter, never towards harder, and never the strength or the depth.
     */
    public static int[] adapt(Out o, int off, int hz, int riseMs, int on) {
        int[] v = {off, hz, riseMs, on};
        if (o == null || o.lines.isEmpty() || hz < 20) {
            return v;
        }
        int low = o.lowest();
        // no level for the whole day (one sign only): a careful step at most
        int k = o.overall > 0 ? (o.overall >= 4 && low <= 2 ? 3 : o.overall) : low <= 3 ? 3 : 5;
        if (k >= 4) {
            return v;
        }
        v[OFF] = off + (k == 1 ? 2 : 1);
        v[RISE] = Math.max(riseMs, Math.min(1000, Math.max(300, riseMs) + (k == 3 ? 200 : 300)));
        if (k <= 2 && hz > 50) {
            v[HZ] = Math.max(50, (int) Math.round(hz * (k == 1 ? 0.85 : 0.9)));
        }
        if (k == 1 && on >= 4) {
            v[ON] = on - 1;
        }
        return v;
    }
}
