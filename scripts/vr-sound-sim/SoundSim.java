package com.xems.bhspy;

import com.isaigu.gymapp.wearable.vr.VrSound;

import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/**
 * The headset's sound -> the body, off-device (docs/xems-vr-sound.md): a synthetic track (kick on every beat, snare on
 * 2 and 4, hats, a bass line; 124 BPM, an explosion off the beat, silence, then 100 BPM) -> the listener's real band
 * analysis (Bands) -> frames with Wi-Fi delay + jitter -> the tablet's real engine (VrSound), read every 10 ms like
 * VrDrive. Measures when each kick is felt against when it is heard: felt = the write + BODY_MS, heard = captured +
 * EAR_MS. Prints the tempo found and the error; exit 1 when out of bounds.
 */
public final class SoundSim {
    static final int SR = 48000;

    public static void main(String[] a) {
        double len = 52;
        float[] x = new float[(int) (len * SR)];
        Random rnd = new Random(7);
        List<Double> kicks = new ArrayList<Double>();
        section(x, rnd, 2.0, 28.0, 124, kicks);
        section(x, rnd, 31.0, 52.0, 100, kicks);
        double boom = 20.3;                                   // an explosion off the beat
        for (int i = 0; i < (int) (0.4 * SR); i++) {
            int k = (int) (boom * SR) + i;
            x[k] += (float) ((rnd.nextDouble() * 2 - 1) * 0.9 * Math.exp(-i / (0.12 * SR)));
        }
        for (int i = 0; i < x.length; i++) x[i] = (float) Math.max(-1, Math.min(1, x[i]));

        Bands b = new Bands(SR);
        List<long[]> fr = new ArrayList<long[]>();            // cap, arrive, index into frames
        List<float[]> fb = new ArrayList<float[]>();
        for (int i = 0; i < x.length; i++) {
            if (b.add(x[i])) {
                long cap = (long) ((i + 1) * 1e9 / SR);
                long arrive = cap + 18000000L + (long) (rnd.nextDouble() * 8e6);
                float[] v = new float[9];
                System.arraycopy(b.out, 0, v, 0, 8);
                v[8] = b.outTotal;
                fr.add(new long[] {cap, arrive});
                fb.add(v);
            }
        }
        VrSound s = new VrSound();
        int fi = 0;
        float prev = 0;
        List<Long> rises = new ArrayList<Long>();
        long silentAt = -1;
        int bpmA = 0, bpmB = 0;
        boolean boomFelt = false;
        for (long now = 0; now < (long) (len * 1e9); now += 10000000L) {
            while (fi < fr.size() && fr.get(fi)[1] <= now) {
                float[] v = fb.get(fi);
                s.feed(fr.get(fi)[0], fr.get(fi)[1], 1, v, v[8]);
                fi++;
            }
            float l = s.level(now);
            if (l - prev > 0.15f) rises.add(now);
            if (now > 28.4e9 && now < 31e9 && l == 0 && silentAt < 0) silentAt = now;
            if (now > 20.3e9 + 18e6 && now < 20.3e9 + 90e6 && l - prev > 0.1f) boomFelt = true;
            if (Math.abs(now - 26e9) < 5e6) bpmA = s.bpm();
            if (Math.abs(now - 50e9) < 5e6) bpmB = s.bpm();
            prev = l;
        }
        // match every kick (after a settle time in its section) to the nearest rise
        List<Double> errA = new ArrayList<Double>(), errB = new ArrayList<Double>();
        for (double k : kicks) {
            boolean a1 = k > 8 && k < 20 || k > 21 && k < 28;
            boolean b1 = k > 37 && k < 52;
            if (!a1 && !b1) continue;
            double heard = k * 1e3 + VrSound.EAR_MS;
            double best = 1e9;
            for (long r : rises) {
                double felt = r / 1e6 + VrSound.BODY_MS;
                if (Math.abs(felt - heard) < Math.abs(best)) best = felt - heard;
            }
            (a1 ? errA : errB).add(best);
        }
        double[] ra = stats(errA), rb = stats(errB);
        System.out.printf("124 BPM: found %d, kick felt vs heard: median %+.0f ms, |p90| %.0f ms, n=%d%n", bpmA, ra[0], ra[1], errA.size());
        System.out.printf("100 BPM: found %d, kick felt vs heard: median %+.0f ms, |p90| %.0f ms, n=%d%n", bpmB, rb[0], rb[1], errB.size());
        System.out.printf("predicted pulses %d, reactive %d, explosion felt at once: %s, silence -> 0 after %s ms%n",
            s.predictedCount(), s.reactiveCount(), boomFelt, silentAt < 0 ? "never" : String.valueOf((silentAt - 28_000_000_000L) / 1000000));
        System.out.printf("reactive only would be about %+.0f ms late (Wi-Fi ~22 + frame 5 + body %d - ears %d)%n",
            22 + 5 + (double) VrSound.BODY_MS - VrSound.EAR_MS, VrSound.BODY_MS, VrSound.EAR_MS);
        boolean ok = Math.abs(bpmA - 124) <= 2 && Math.abs(bpmB - 100) <= 2 && Math.abs(ra[0]) <= 12 && ra[1] <= 25
            && Math.abs(rb[0]) <= 12 && rb[1] <= 25 && boomFelt && silentAt > 0 && silentAt < 28_700_000_000L;
        System.out.println(ok ? "PASS" : "FAIL");
        System.exit(ok ? 0 : 1);
    }

    static double[] stats(List<Double> e) {
        if (e.isEmpty()) return new double[] {999, 999};
        List<Double> s = new ArrayList<Double>(e);
        java.util.Collections.sort(s);
        List<Double> ab = new ArrayList<Double>();
        for (double v : e) ab.add(Math.abs(v));
        java.util.Collections.sort(ab);
        return new double[] {s.get(s.size() / 2), ab.get((int) (ab.size() * 0.9))};
    }

    /** Kick every beat (±3 ms human), snare on 2 and 4, eighth hats, a held bass line. */
    static void section(float[] x, Random rnd, double from, double to, double bpm, List<Double> kicks) {
        double p = 60.0 / bpm;
        int beat = 0;
        for (double t = from; t < to - 0.3; t += p, beat++) {
            double k = t + (rnd.nextDouble() * 6 - 3) / 1000.0;
            kicks.add(k);
            int s0 = (int) (k * SR);
            double ph = 0;
            for (int i = 0; i < (int) (0.25 * SR); i++) {
                double f = 45 + 40 * Math.exp(-i / (0.03 * SR));
                ph += 2 * Math.PI * f / SR;
                x[s0 + i] += (float) (0.8 * Math.sin(ph) * Math.exp(-i / (0.09 * SR)));
                if (i < 0.003 * SR) x[s0 + i] += (float) ((rnd.nextDouble() * 2 - 1) * 0.3);
            }
            if (beat % 2 == 1) {
                double last = 0;
                for (int i = 0; i < (int) (0.15 * SR); i++) {
                    double n = rnd.nextDouble() * 2 - 1;
                    double hp = n - last;
                    last = n;
                    x[s0 + i] += (float) (0.35 * hp * Math.exp(-i / (0.05 * SR)));
                }
            }
            for (int h = 0; h < 2; h++) {
                int hs = (int) ((t + h * p / 2) * SR);
                double last = 0;
                for (int i = 0; i < (int) (0.03 * SR); i++) {
                    double n = rnd.nextDouble() * 2 - 1;
                    x[hs + i] += (float) (0.06 * (n - last) * Math.exp(-i / (0.01 * SR)));
                    last = n;
                }
            }
        }
        for (int i = (int) (from * SR); i < (int) (to * SR); i++) {
            x[i] += (float) (0.12 * Math.sin(2 * Math.PI * 110 * i / SR));
        }
    }
}
