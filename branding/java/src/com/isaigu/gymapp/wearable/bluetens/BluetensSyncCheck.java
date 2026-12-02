package com.isaigu.gymapp.wearable.bluetens;

import java.util.Arrays;

/**
 * The automatic check of "Ритъм" while it plays (owner, 2026-12-02: "an automatic check, now or in real time") —
 * two independent witnesses, pure Java:
 * <ol>
 * <li><b>the pad's own clock</b> ({@link Clock}): {@code >stat} answers how many whole seconds the program has run.
 * Each answer bounds the program's true start: it lies between (sent − (tick+1) s) and (answered − tick s). The bounds
 * of many answers, taken a few times a second at shifting phases, close in on the start to about one round trip —
 * so a pad that started later than its "ok" said (loading the file, a busy radio) is seen and corrected;</li>
 * <li><b>the map against the real sound</b> ({@link #add} / {@link #offset}): the page listens to the clip while it
 * plays and gives its loudness per 20 ms by the clip's own time. Where its onsets sit against the map's onsets (a
 * cross-correlation, ±400 ms) is how far the map — learned here or taken from the library — is off the clip.</li>
 * </ol>
 */
public final class BluetensSyncCheck {
    static final int W = BluetensMusic.WINDOW_MS;
    static final int KEEP = 1000;                             // 20 s of live buckets
    static final int MAX_LAG = 20;                            // ±400 ms
    static final int MIN_BUCKETS = 300;                       // 6 s of sound before a verdict

    final int[] key = new int[KEEP];
    final float[] loud = new float[KEEP];
    public int count;

    /** One live bucket: clip bucket {@code k}, its RMS. */
    public void add(int k, float rms) {
        if (k < 0) {
            return;
        }
        int at = k % KEEP;
        key[at] = k + 1;                                      // 0 = empty
        loud[at] = rms;
        count++;
    }

    public void clear() {
        Arrays.fill(key, 0);
        count = 0;
    }

    /** Rows from the page ("k,rms,bass,mid,treble;…"). */
    public void rows(String text) {
        for (String row : text.split(";")) {
            int c1 = row.indexOf(',');
            if (c1 <= 0) {
                continue;
            }
            int c2 = row.indexOf(',', c1 + 1);
            try {
                add(Integer.parseInt(row.substring(0, c1)), Float.parseFloat(row.substring(c1 + 1, c2 > 0 ? c2 : row.length())));
            } catch (NumberFormatException ignored) {
            }
        }
    }

    /** The verdict of {@link #offset}: lag ms (map − clip), and how sure (0..1 correlation). */
    public float lagMs, quality;

    /**
     * Map time − clip time of the same sound, ms, over the newest 20 s heard; NaN when there is too little sound or
     * no clear peak. {@code felt} / {@code rhythm}: the map's curves per 20 ms.
     */
    public float offset(float[] felt, float[] rhythm, int n) {
        int hi = -1;
        for (int i = 0; i < KEEP; i++) {
            hi = Math.max(hi, key[i] - 1);
        }
        if (hi < 0) {
            return Float.NaN;
        }
        int lo = hi - KEEP + 1;
        // live onsets: the rise of loudness in dB, buckets lo..hi (a missing bucket = no onset)
        float[] lv = new float[KEEP];
        boolean[] has = new boolean[KEEP];
        int got = 0;
        for (int k = lo; k <= hi; k++) {
            if (k < 0) {
                continue;
            }
            int at = k % KEEP;
            if (key[at] == k + 1) {
                lv[k - lo] = (float) (20 * Math.log10(Math.max(1e-3, loud[at])));
                has[k - lo] = true;
                got++;
            }
        }
        if (got < MIN_BUCKETS) {
            return Float.NaN;
        }
        float[] lo1 = new float[KEEP];
        for (int i = 1; i < KEEP; i++) {
            lo1[i] = has[i] && has[i - 1] ? Math.max(0f, lv[i] - lv[i - 1]) : 0f;
        }
        // the map's onsets: the rise of the felt level and of the rhythm curve, each on its own scale
        float[] mo = new float[n];
        float fm = 1e-6f, rm = 1e-6f;
        for (int i = 1; i < n; i++) {
            fm = Math.max(fm, Math.abs(felt[i] - felt[i - 1]));
            rm = Math.max(rm, Math.abs(rhythm[i] - rhythm[i - 1]));
        }
        for (int i = 1; i < n; i++) {
            mo[i] = Math.max(0f, felt[i] - felt[i - 1]) / fm + Math.max(0f, rhythm[i] - rhythm[i - 1]) / rm;
        }
        float[] c = new float[2 * MAX_LAG + 1];
        float best = -2f;
        int bi = -1;
        for (int l = -MAX_LAG; l <= MAX_LAG; l++) {
            c[l + MAX_LAG] = corr(lo1, mo, lo, l, n);
            if (c[l + MAX_LAG] > best) {
                best = c[l + MAX_LAG];
                bi = l + MAX_LAG;
            }
        }
        quality = Math.max(0f, best);
        if (best < 0.25f || bi <= 0 || bi >= c.length - 1) {
            return Float.NaN;                                 // no clear match, or at the edge of the search
        }
        // a clear peak: higher than the lags a beat-ish away (a steady beat repeats, the true lag stands out)
        float a = c[bi - 1], b = c[bi], d = c[bi + 1];
        float den = a - 2 * b + d;
        float frac = den < 0 ? 0.5f * (a - d) / den : 0f;
        lagMs = (bi - MAX_LAG + frac) * W;
        return lagMs;
    }

    /** Pearson correlation of live onsets (bucket lo + i) with map onsets at bucket lo + i + lag. */
    static float corr(float[] lv, float[] mo, int lo, int lag, int n) {
        double sx = 0, sy = 0, sxx = 0, syy = 0, sxy = 0;
        int m = 0;
        for (int i = 1; i < lv.length; i++) {
            int j = lo + i + lag;
            if (lo + i < 0 || j < 1 || j >= n) {
                continue;
            }
            double x = lv[i], y = mo[j];
            sx += x;
            sy += y;
            sxx += x * x;
            syy += y * y;
            sxy += x * y;
            m++;
        }
        if (m < MIN_BUCKETS) {
            return -1f;
        }
        double vx = sxx - sx * sx / m, vy = syy - sy * sy / m;
        if (vx <= 1e-9 || vy <= 1e-9) {
            return -1f;
        }
        return (float) ((sxy - sx * sy / m) / Math.sqrt(vx * vy));
    }

    /**
     * The pad's program start from its {@code >stat} answers (System.nanoTime): the intersection of the bounds each
     * answer gives. A start of a new program resets it.
     */
    public static final class Clock {
        public long lo = Long.MIN_VALUE, hi = Long.MAX_VALUE;
        public int samples, conflicts;

        public void reset() {
            lo = Long.MIN_VALUE;
            hi = Long.MAX_VALUE;
            samples = 0;
        }

        /** An answer: asked at {@code sentNs}, answered at {@code gotNs}, the program had run {@code tick} whole s. */
        public void sample(long sentNs, long gotNs, int tick) {
            if (tick < 0 || gotNs < sentNs) {
                return;
            }
            long l = sentNs - (tick + 1) * 1000000000L;
            long h = gotNs - tick * 1000000000L;
            long nl = Math.max(lo, l), nh = Math.min(hi, h);
            if (nl > nh) {                                    // answers that disagree: start over from this one
                conflicts++;
                lo = l;
                hi = h;
                samples = 1;
                return;
            }
            lo = nl;
            hi = nh;
            samples++;
        }

        /** How narrow the window is, ms (huge before the first answers). */
        public int widthMs() {
            return samples == 0 ? Integer.MAX_VALUE : (int) Math.min(Integer.MAX_VALUE, (hi - lo) / 1000000L);
        }

        public long centreNs() {
            return lo + (hi - lo) / 2;
        }
    }
}
