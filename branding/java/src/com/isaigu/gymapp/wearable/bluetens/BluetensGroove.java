package com.isaigu.gymapp.wearable.bluetens;

import java.util.ArrayList;
import java.util.List;

/**
 * "Ритъм" as a drum machine on the pad (owner, 2026-12-03, a 140 BPM drill beat on 1.1.615: "the music is chopped,
 * no sync with the impulses — find a smart approach that works"). Pure Java — the offline test drives it.
 *
 * <p>What failed: live {@code >str} (70–100 ms a round trip) cannot carry a beat; a metronome on every beat is not the
 * song's groove (drill kicks and snares are syncopated); and pulling the music by speed / jumps chops it. So:
 * <ol>
 * <li><b>The song's grid, exactly</b> ({@link #fit}): the beat tracker's beats → a straight line (tempo to 0.01 BPM,
 * snapped to a whole BPM when within 0.12 — produced music is); hits fall on its 16ths within a few ms.</li>
 * <li><b>The groove</b> ({@link #score}): every hit of the song (bass / mid / high, felt level) on its 16th; the song cut
 * into phrases of {@link #BARS} bars (at the bar where most phrases repeat); alike phrases share one pattern
 * (≤ {@link #MAX_PATTERNS}) — a drill song is a handful of patterns over and over.</li>
 * <li><b>One small file per pattern</b> ({@link #program}): a short silent lead ({@link #PREROLL_MS}, the strength
 * comes back in it), the phrase step by step in whole ms (the 16ths' fractions carried, so the phrase is exact), then
 * the phrase twice more and silence — the pad never stops by itself.</li>
 * <li><b>The music is never touched.</b> At every phrase boundary the pad is started on that phrase's pattern — the
 * {@code >ssta} sent so the phrase's first 16th is felt when it is heard (sound delay, half the pad's round trip, the
 * muscle's lead, the trainer's trim). Each start re-anchors the pad; nothing drifts.</li>
 * </ol>
 */
public final class BluetensGroove {
    public static final int STEPS_PER_BEAT = 4, STEPS_PER_BAR = 16, BARS = 4, PHRASE = STEPS_PER_BAR * BARS;
    public static final int MAX_PATTERNS = 8;
    /** Silence at a file's start: the >str after >ssta lands in it (the pad starts at strength 1). */
    public static final int PREROLL_MS = 110;
    /** A contraction peaks ~40 ms after its pulse. */
    public static final int BODY_LEAD_MS = 40;
    public static final int NONE = 0, TAP = 1, HIGH = 2, MID = 3, BASS = 4;
    /** The between-phrases / waiting file: a beat of taps (or silence). */
    public static final String WAIT_FILE = "XQW";

    private BluetensGroove() {}

    // ------------------------------------------------------------------ the grid

    public static final class Grid {
        /** ms a beat (fraction kept). */
        public double beatMs = 500;
        /** Song ms of step 0 (≤ 0: a bar boundary at or before the song's start). */
        public double origin;
        public float bpm = 120f;
        /** RMS of the beats around the line (ms); large = not a fixed-tempo song. */
        public float residual;
        public boolean steady;

        public double stepMs() {
            return beatMs / STEPS_PER_BEAT;
        }

        public double phraseMs() {
            return stepMs() * PHRASE;
        }

        /** Song ms where step {@code i} begins. */
        public double at(long i) {
            return origin + i * stepMs();
        }

        /** The step a song ms falls into (floor). */
        public long stepOf(double songMs) {
            return (long) Math.floor((songMs - origin) / stepMs());
        }
    }

    /** The song's grid from the beat tracker: least squares over the beats, outliers (> 40 ms) dropped once. */
    public static Grid fit(BluetensBeat b) {
        Grid g = new Grid();
        if (b == null || b.count < 8) {
            if (b != null && b.bpm > 0) {
                g.bpm = b.bpm;
                g.beatMs = 60000.0 / b.bpm;
            }
            return g;
        }
        boolean[] use = new boolean[b.count];
        for (int i = 2; i < b.count; i++) {
            use[i] = true;
        }
        double p = 0, ph = 0;
        for (int pass = 0; pass < 2; pass++) {
            double sx = 0, sy = 0, sxx = 0, sxy = 0;
            int m = 0;
            for (int i = 0; i < b.count; i++) {
                if (use[i]) {
                    sx += i;
                    sy += b.beats[i];
                    sxx += (double) i * i;
                    sxy += i * (double) b.beats[i];
                    m++;
                }
            }
            if (m < 6) {
                break;
            }
            p = (m * sxy - sx * sy) / (m * sxx - sx * sx);
            ph = (sy - p * sx) / m;
            for (int i = 0; i < b.count; i++) {
                use[i] = use[i] && Math.abs(b.beats[i] - (ph + p * i)) <= 40;
            }
        }
        if (p <= 0) {
            return g;
        }
        double bpm = 60000.0 / p;
        if (Math.abs(bpm - Math.round(bpm)) < 0.12) {      // produced music sits on a whole BPM
            bpm = Math.round(bpm);
            p = 60000.0 / bpm;
            double s = 0;
            int m = 0;
            for (int i = 0; i < b.count; i++) {
                if (use[i]) {
                    s += b.beats[i] - p * i;
                    m++;
                }
            }
            ph = m > 0 ? s / m : ph;
        }
        double r = 0;
        int m = 0;
        for (int i = 0; i < b.count; i++) {
            if (use[i]) {
                double e = b.beats[i] - (ph + p * i);
                r += e * e;
                m++;
            }
        }
        g.beatMs = p;
        g.bpm = (float) bpm;
        g.residual = (float) Math.sqrt(r / Math.max(1, m));
        g.steady = b.steady();
        double bar = p * 4;
        g.origin = ph - Math.ceil(ph / bar) * bar;           // a bar line at or before 0
        return g;
    }

    // ------------------------------------------------------------------ the groove

    /** The song on its 16ths, cut into phrases, alike phrases sharing a pattern. */
    public static final class Score {
        public Grid grid;
        public byte[] kind;
        public byte[] level;
        /** Phrase k starts at step {@code offset + k·PHRASE}; its pattern, −1 = nothing in it. */
        public int offset;
        public int[] phraseOf;
        public final List<byte[]> patKind = new ArrayList<byte[]>();
        public final List<byte[]> patLevel = new ArrayList<byte[]>();
        /** Hits' distance to their 16th (median |ms|): how well the song sits on the grid. */
        public float onGridMs;
        public int hits;

        public int phrases() {
            return phraseOf.length;
        }

        /** First step of phrase {@code k} (may be negative for the first). */
        public long phraseStep(int k) {
            return offset + (long) k * PHRASE;
        }

        /** The phrase that holds song ms {@code ms} (−1 before the first, ≥ phrases() after the last). */
        public int phraseAt(double ms) {
            long s = grid.stepOf(ms);
            return (int) Math.floor((s - offset) / (double) PHRASE);
        }
    }

    /**
     * {@code hitsSoundMs[i]} / {@code kinds[i]} ({@link BluetensMusic#KIND_BASS} …) / {@code levels[i]} 0..1 — the song's
     * hits at the time they sound.
     */
    public static Score score(Grid g, int songMs, int[] hitsSoundMs, int[] kinds, float[] levels, int n) {
        Score s = new Score();
        s.grid = g;
        int steps = (int) Math.ceil((songMs - g.origin) / g.stepMs()) + 1;
        s.kind = new byte[Math.max(1, steps)];
        s.level = new byte[s.kind.length];
        float[] off = new float[Math.max(1, n)];
        int k = 0;
        for (int i = 0; i < n; i++) {
            int kd = kinds[i] == BluetensMusic.KIND_BASS ? BASS : kinds[i] == BluetensMusic.KIND_MID ? MID
                    : kinds[i] == BluetensMusic.KIND_HIGH ? HIGH : NONE;
            if (kd == NONE) {
                continue;
            }
            double q = (hitsSoundMs[i] - g.origin) / g.stepMs();
            long st = Math.round(q);
            if (st < 0 || st >= s.kind.length) {
                continue;
            }
            off[k++] = (float) Math.abs((q - st) * g.stepMs());
            int lv = levels[i] < 0.45f ? 1 : levels[i] < 0.75f ? 2 : 3;
            if (kd > s.kind[(int) st] || (kd == s.kind[(int) st] && lv > s.level[(int) st])) {
                s.kind[(int) st] = (byte) kd;
                s.level[(int) st] = (byte) lv;
            }
        }
        s.hits = k;
        if (k > 0) {
            java.util.Arrays.sort(off, 0, k);
            s.onGridMs = off[k / 2];
        }
        // where the phrases begin: the beat (the tracker does not know where "one" is) whose phrases repeat the most —
        // fewest patterns, then the least left over between a phrase and its pattern
        int bestO = 0;
        long bestCost = Long.MAX_VALUE;
        for (int o = 0; o < BARS * STEPS_PER_BAR / STEPS_PER_BEAT; o++) {
            int start = o * STEPS_PER_BEAT - (o > 0 ? PHRASE : 0);
            long cost = cost(s, start);
            if (cost < bestCost) {
                bestCost = cost;
                bestO = start;
            }
        }
        s.offset = bestO;                                     // phrase 0 may start before the song
        s.phraseOf = cluster(s, s.offset, s.patKind, s.patLevel);
        return s;
    }

    /** How well phrases from {@code offset} repeat: patterns × 1000 + every phrase's distance to its pattern. */
    static long cost(Score s, int offset) {
        List<byte[]> k = new ArrayList<byte[]>(), l = new ArrayList<byte[]>();
        int[] of = cluster(s, offset, k, l);
        long d = 0;
        for (int p = 0; p < of.length; p++) {
            if (of[p] < 0) {
                continue;
            }
            byte[] ph = new byte[PHRASE];
            for (int i = 0; i < PHRASE; i++) {
                int st = offset + p * PHRASE + i;
                ph[i] = st >= 0 && st < s.kind.length ? s.kind[st] : NONE;
            }
            d += distance(ph, k.get(of[p]));
        }
        return k.size() * 1000L + d;
    }

    static int distance(byte[] ka, byte[] kb) {
        int d = 0;
        for (int i = 0; i < PHRASE; i++) {
            if (ka[i] != kb[i]) {
                d += (ka[i] >= MID || kb[i] >= MID) ? 2 : 1;
            }
        }
        return d;
    }

    /** Phrases → pattern ids (greedy: first alike pattern within 10, else a new one; over the cap → the nearest). */
    static int[] cluster(Score s, int offset, List<byte[]> outK, List<byte[]> outL) {
        int count = (int) Math.ceil((s.kind.length - offset) / (double) PHRASE);
        int[] of = new int[Math.max(0, count)];
        List<byte[]> reps = new ArrayList<byte[]>();
        List<int[]> members = new ArrayList<int[]>();
        List<byte[]> phrK = new ArrayList<byte[]>(), phrL = new ArrayList<byte[]>();
        for (int p = 0; p < count; p++) {
            byte[] k = new byte[PHRASE], l = new byte[PHRASE];
            boolean any = false;
            for (int i = 0; i < PHRASE; i++) {
                int st = offset + p * PHRASE + i;
                if (st >= 0 && st < s.kind.length) {
                    k[i] = s.kind[st];
                    l[i] = s.level[st];
                    any |= k[i] != NONE;
                }
            }
            phrK.add(k);
            phrL.add(l);
            if (!any) {
                of[p] = -1;
                continue;
            }
            int best = -1, bd = Integer.MAX_VALUE;
            for (int r = 0; r < reps.size(); r++) {
                int d = distance(k, reps.get(r));
                if (d < bd) {
                    bd = d;
                    best = r;
                }
            }
            if (best < 0 || (bd > 10 && reps.size() < MAX_PATTERNS)) {
                reps.add(k);
                members.add(new int[] {p});
                of[p] = reps.size() - 1;
            } else {
                of[p] = best;
                int[] m = members.get(best);
                int[] m2 = java.util.Arrays.copyOf(m, m.length + 1);
                m2[m.length] = p;
                members.set(best, m2);
            }
        }
        if (outK != null) {
            // each pattern: per step the kind most of its phrases have (ties → the stronger), its usual level
            for (int r = 0; r < reps.size(); r++) {
                byte[] k = new byte[PHRASE], l = new byte[PHRASE];
                int[] m = members.get(r);
                for (int i = 0; i < PHRASE; i++) {
                    int[] votes = new int[5];
                    int[] lv = new int[5];
                    for (int p : m) {
                        int kd = phrK.get(p)[i];
                        votes[kd]++;
                        lv[kd] = Math.max(lv[kd], phrL.get(p)[i]);
                    }
                    int bk = 0;
                    for (int kd = 1; kd < 5; kd++) {
                        if (votes[kd] * 2 >= m.length && votes[kd] >= votes[bk]) {
                            bk = kd;
                        }
                    }
                    k[i] = (byte) bk;
                    l[i] = (byte) (bk == 0 ? 0 : Math.max(1, lv[bk]));
                }
                outK.add(k);
                outL.add(l);
            }
        }
        return of;
    }

    // ------------------------------------------------------------------ the files

    /** Pulses of one step: {hz×10, pulses, width µs} by kind and level 1..3. */
    static int[] shape(int kind, int level, int stepMs) {
        int lv = Math.max(1, Math.min(3, level)) - 1;
        switch (kind) {
            case BASS:                                       // a deep thump: 50 Hz, wide
                return new int[] {500, stepMs >= 90 ? 4 : 3, new int[] {200, 240, 280}[lv]};
            case MID:                                        // a punch: 100 Hz
                return new int[] {1000, 5, new int[] {160, 190, 220}[lv]};
            case HIGH:                                       // a tingle: 5 ms of 1 kHz, narrow
                return new int[] {10000, 5, new int[] {110, 130, 150}[lv]};
            case TAP:                                        // the background: one narrow pulse
                return new int[] {10000, 1, 100};
            default:                                         // nothing felt: one 20 µs pulse keeps the timing
                return new int[] {10000, 1, 20};
        }
    }

    static void silence(BluetensLok.Section s, int ms) {
        BluetensLok.block(s, 1, Math.max(0, ms - 1), 20, 10000, 1);
    }

    /** Steps in whole ms, the fractions carried: step i = round((i+1)·d) − round(i·d). */
    static void steps(BluetensLok.Section s, byte[] kind, byte[] level, int from, int count, double stepMs, boolean taps) {
        for (int i = from; i < from + count; i++) {
            int ms = (int) (Math.round((i + 1) * stepMs) - Math.round(i * stepMs));
            int kd = kind[i];
            if (kd == NONE && taps) {
                kd = TAP;
            }
            int[] sh = shape(kd, level[i], ms);
            int pulseMs = sh[1] * 10000 / sh[0];
            BluetensLok.block(s, 1, ms - pulseMs, sh[2], sh[0], sh[1]);
        }
    }

    /** One pattern's file: silent lead, the phrase ×3 (one heard, two in reserve), then a minute of silence. */
    public static BluetensLok program(byte[] kind, byte[] level, Grid g, boolean taps) {
        BluetensLok l = new BluetensLok();
        silence(l.section(1), PREROLL_MS);
        steps(l.section(3), kind, level, 0, PHRASE, g.stepMs(), taps);
        silence(l.section(60), 1000);
        return l;
    }

    /** The waiting file: silent lead, then beats of taps (or silence) — between a start / move and the next phrase. */
    public static BluetensLok waiting(Grid g, boolean taps) {
        BluetensLok l = new BluetensLok();
        silence(l.section(1), PREROLL_MS);
        byte[] k = new byte[STEPS_PER_BEAT], lv = new byte[STEPS_PER_BEAT];
        steps(l.section(600), k, lv, 0, STEPS_PER_BEAT, g.stepMs(), taps);
        return l;
    }

    /** The phrase's own length in the file (ms, whole): what the pad plays between two starts. */
    public static int phraseFileMs(Grid g) {
        return (int) Math.round(PHRASE * g.stepMs());
    }

    /**
     * Tablet ms to send {@code >ssta} so the file's first step is felt when song ms {@code songMs} is heard.
     * @param heardNow   song ms heard at {@code now}
     * @param padHalfRtt how long a command takes to act on the pad (half its round trip)
     * @param trimMs     the trainer's trim (+ = impulses later)
     */
    public static double sendAt(double now, double heardNow, double songMs, int padHalfRtt, int trimMs) {
        return now + (songMs - heardNow) - PREROLL_MS - padHalfRtt - BODY_LEAD_MS + trimMs;
    }

    /** The strength under the person's maximum from how loud the music is (felt level 0..100): 55–100 %. */
    public static int strength(int level, int max) {
        if (max <= 1) {
            return 1;
        }
        float f = 0.55f + 0.45f * Math.min(1f, level / 70f);
        return Math.max(1, Math.min(max, Math.round(max * f)));
    }

    /** A phrase as letters (log / test): B bass, M mid, H high, . nothing — bars split by a space. */
    public static String text(byte[] kind) {
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < kind.length; i++) {
            if (i > 0 && i % STEPS_PER_BAR == 0) {
                b.append(' ');
            }
            b.append(".tHMB".charAt(kind[i]));
        }
        return b.toString();
    }
}
