package com.xems.bhspy;

/**
 * What the headset hears, cut into eight bands every 10 ms — the tablet does the feeling (rhythm, strength, impulse
 * frequency, beat prediction: VrSound). Eight RBJ band-pass biquads on the mono mix (double: a 40 Hz band at 48 kHz
 * needs it); the output is each band's mean power over the frame, full scale = 1. Pure Java (host test).
 * <pre>band  0: 20–60 Hz sub (the kick's weight) · 1: 60–120 kick · 2: 120–250 bass body · 3: 250–500 · 4: 500–1k
 *       5: 1–2.5 kHz (snare crack, voice, a racket) · 6: 2.5–6 kHz · 7: 6–16 kHz (hats, sizzle)</pre>
 */
final class Bands {
    static final int N = 8;
    static final double[] CENTRE = {38, 85, 175, 350, 700, 1580, 3900, 9800};
    static final double[] Q = {1.0, 1.2, 1.2, 1.4, 1.4, 1.1, 1.0, 0.9};

    final int rate;
    final int frame;
    private final double[][] c = new double[N][5];     // b0 b1 b2 a1 a2 (a0 = 1)
    private final double[][] z = new double[N][4];      // x1 x2 y1 y2
    private final double[] acc = new double[N];
    private double total;
    private float peak;
    private int n;
    final float[] out = new float[N];
    float outTotal;
    float outPeak;

    Bands(int rate) {
        this.rate = rate;
        this.frame = rate / 100;
        for (int b = 0; b < N; b++) {
            double w = 2 * Math.PI * Math.min(CENTRE[b], rate * 0.45) / rate;
            double alpha = Math.sin(w) / (2 * Q[b]);
            double a0 = 1 + alpha;
            c[b][0] = alpha / a0;
            c[b][1] = 0;
            c[b][2] = -alpha / a0;
            c[b][3] = -2 * Math.cos(w) / a0;
            c[b][4] = (1 - alpha) / a0;
        }
    }

    /** One mono sample (−1 … 1). True when a 10 ms frame is complete ({@link #out}, {@link #outTotal}). */
    boolean add(float x) {
        for (int b = 0; b < N; b++) {
            double[] k = c[b];
            double[] s = z[b];
            double y = k[0] * x + k[1] * s[0] + k[2] * s[1] - k[3] * s[2] - k[4] * s[3];
            s[1] = s[0];
            s[0] = x;
            s[3] = s[2];
            s[2] = y;
            acc[b] += y * y;
        }
        total += (double) x * x;
        float a = Math.abs(x);
        if (a > peak) peak = a;
        if (++n < frame) return false;
        for (int b = 0; b < N; b++) {
            out[b] = (float) (acc[b] / n);
            acc[b] = 0;
        }
        outTotal = (float) (total / n);
        outPeak = peak;
        total = 0;
        peak = 0;
        n = 0;
        return true;
    }
}
