package com.isaigu.gymapp.wearable.bluetens;

import java.util.Arrays;

/**
 * The beat of a song or a workout clip (owner, 2026-12-01: "a clip with a workout and music, say 140 BPM") — pure
 * Java, from the music engine's onset curve (20 ms). Two steps, as the common beat trackers do:
 * <ol>
 * <li><b>tempo</b>: a comb over the first 3 minutes — for each BPM 70…190 (½ BPM steps), how much onset sits one,
 * two and four beats later; a mild preference around 120 BPM settles half / double tempo;</li>
 * <li><b>beats</b>: a phase-locked walk — from the best phase, each next beat is expected one period on; an onset
 * near it pulls the beat (20 %) and the period (5 %, at most ±4 %) toward it, no onset keeps the prediction. So a
 * live drummer's drift is followed and a quiet bar does not lose the count.</li>
 * </ol>
 * {@link #snap} puts a hit on the nearest 16th of the beat when it is within 35 ms — the 20 ms analysis grid becomes
 * the song's own grid, to the millisecond. Only when the beat is {@link #steady} (most beats found an onset).
 */
public final class BluetensBeat {
    static final int WINDOW_MS = BluetensMusic.WINDOW_MS;
    static final float BPM_MIN = 70f, BPM_MAX = 190f;
    static final int SNAP_MS = 35;

    public float bpm;
    /** Share of beats that found an onset near them. */
    public float confidence;
    /** Beat times, ms. */
    public float[] beats = new float[0];
    public int count;

    public boolean steady() {
        return confidence >= 0.75f && count >= 8;            // a grid only when it is sure — a wrong one moves hits
    }

    public static BluetensBeat track(float[] rhythm, int n) {
        BluetensBeat b = new BluetensBeat();
        if (n < 100) {
            return b;
        }
        float[] o = new float[n];
        for (int i = 1; i < n; i++) {
            o[i] = Math.max(0f, rhythm[i] - rhythm[i - 1]);
        }
        // ---- tempo
        int m = Math.min(n, 9000);
        float best = 0f;
        float bestBpm = 0f;
        for (float bpm = BPM_MIN; bpm <= BPM_MAX; bpm += 0.5f) {
            float p = 60000f / bpm / WINDOW_MS;               // buckets a beat
            double s = 0;
            for (int i = 0; i < m; i++) {
                if (o[i] <= 0f) {
                    continue;
                }
                s += o[i] * (at(o, i + p, n) + 0.5f * at(o, i + 2 * p, n) + 0.25f * at(o, i + 4 * p, n));
            }
            double oct = Math.log(bpm / 120.0) / Math.log(2) / 0.8;
            s *= Math.exp(-0.5 * oct * oct);
            if (s > best) {
                best = (float) s;
                bestBpm = bpm;
            }
        }
        if (bestBpm <= 0f) {
            return b;
        }
        float base = 60000f / bestBpm;                        // ms a beat
        // ---- phase: the offset whose beats sit on most onset over the first 20 s
        float phase = 0f;
        float ph = 0f;
        for (float f = 0f; f < base; f += 10f) {
            float s = 0f;
            for (float t = f; t < Math.min(20000f, n * WINDOW_MS); t += base) {
                s += near(o, t, n);
            }
            if (s > ph) {
                ph = s;
                phase = f;
            }
        }
        // ---- walk
        float[] out = new float[(int) (n * WINDOW_MS / (base * 0.9f)) + 4];
        int k = 0;
        int found = 0;
        float p = base;
        float t = phase;
        float end = n * WINDOW_MS;
        while (t < end && k < out.length) {
            out[k++] = t;
            float pred = t + p;
            float win = 0.12f * p;
            float sig = 0.06f * p;
            float bw = 0f;
            int bj = -1;
            for (int j = Math.max(0, (int) ((pred - win) / WINDOW_MS)); j <= Math.min(n - 1, (int) ((pred + win) / WINDOW_MS)); j++) {
                float d = (j * WINDOW_MS - pred) / sig;
                float w = o[j] * (float) Math.exp(-0.5 * d * d);
                if (w > bw) {
                    bw = w;
                    bj = j;
                }
            }
            if (bj >= 0 && o[bj] >= 0.15f) {
                float err = bj * WINDOW_MS - pred;
                t = pred + 0.2f * err;
                p = Math.max(base * 0.96f, Math.min(base * 1.04f, p + 0.05f * err));
                found++;
            } else {
                t = pred;
            }
        }
        b.beats = Arrays.copyOf(out, k);
        b.count = k;
        b.confidence = k > 0 ? found / (float) k : 0f;
        float[] iv = new float[Math.max(1, k - 1)];
        for (int i = 1; i < k; i++) {
            iv[i - 1] = b.beats[i] - b.beats[i - 1];
        }
        Arrays.sort(iv);
        b.bpm = k > 2 ? 60000f / iv[iv.length / 2] : bestBpm;
        return b;
    }

    /** Onset at a fractional bucket (linear). */
    static float at(float[] o, float x, int n) {
        int i = (int) x;
        if (i + 1 >= n) {
            return 0f;
        }
        float f = x - i;
        return o[i] * (1f - f) + o[i + 1] * f;
    }

    /** The strongest onset within one bucket of time {@code t} (ms). */
    static float near(float[] o, float t, int n) {
        int i = Math.round(t / WINDOW_MS);
        float s = 0f;
        for (int j = Math.max(0, i - 1); j <= Math.min(n - 1, i + 1); j++) {
            s = Math.max(s, o[j]);
        }
        return s;
    }

    /** {@code ms} on the nearest 16th of the beat when within {@link #SNAP_MS}; else unchanged. */
    public int snap(int ms) {
        if (!steady()) {
            return ms;
        }
        int lo = 0;
        int hi = count - 1;
        if (ms < beats[0] || ms >= beats[hi]) {
            return ms;
        }
        while (hi - lo > 1) {
            int mid = (lo + hi) >>> 1;
            if (beats[mid] <= ms) {
                lo = mid;
            } else {
                hi = mid;
            }
        }
        float sub = (beats[lo + 1] - beats[lo]) / 4f;
        float g = beats[lo] + Math.round((ms - beats[lo]) / sub) * sub;
        return Math.abs(ms - g) <= SNAP_MS ? Math.round(g) : ms;
    }
}
