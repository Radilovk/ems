import com.isaigu.gymapp.wearable.bluetens.BluetensBeat;
import com.isaigu.gymapp.wearable.bluetens.BluetensLok;
import com.isaigu.gymapp.wearable.bluetens.BluetensMetro;

import java.util.Random;

/**
 * Offline test of the "Ритъм" metronome (BluetensMetro): the program's beat is exact; the pad's clock is found from
 * noisy >ssta / >stat round trips; the music is pulled onto the pad's beat by its speed. No pad, no tablet.
 */
public class MetroSim {
    static int fails;

    static void check(boolean ok, String what) {
        System.out.println((ok ? "  ok   " : "  FAIL ") + what);
        if (!ok) {
            fails++;
        }
    }

    public static void main(String[] a) {
        System.out.println("== metronome program");
        for (int bpm : new int[] {120, 130, 140, 150, 160, 175}) {
            int ms = BluetensMetro.beatMs(bpm);
            for (boolean taps : new boolean[] {false, true}) {
                BluetensLok l = BluetensMetro.program(ms, taps);
                String txt = l.build();
                BluetensLok back = BluetensLok.parse(txt);
                check(Math.abs(BluetensMetro.loopMs(l) - ms) < 1e-6 && Math.abs(BluetensMetro.loopMs(back) - ms) < 1e-6,
                        bpm + " BPM taps=" + taps + ": beat " + ms + " ms, file " + txt);
            }
        }

        System.out.println("== pad clock from >stat (tick counts whole seconds from the start; used only when tighter)");
        Random r = new Random(7);
        long trueT0 = 0;
        for (int run = 0; run < 3; run++) {
            BluetensMetro.Clock c = new BluetensMetro.Clock();
            long now = 10000 + r.nextInt(1000);
            long sent = now;
            long padStart = sent + 20 + r.nextInt(50);          // one-way + the pad's own handling
            long got = padStart + 20 + r.nextInt(50);
            trueT0 = padStart;
            c.started(sent, got);
            int sstaErr = (int) Math.abs(c.t0() - trueT0);
            now = got;
            long end = now + 30000;
            while (now < end) {
                long s = now;
                long sample = s + 15 + r.nextInt(60);
                long g = sample + 15 + r.nextInt(60);
                double tick = Math.floor((sample - trueT0) / 1000.0);
                c.stat(s, g, tick, false);
                now = g + 60;
            }
            check(Math.abs(c.t0() - trueT0) <= Math.max(sstaErr, 20), String.format("run %d: ssta off %d ms → %s off %d ms (±%d)",
                    run, sstaErr, c.fromTick() ? "tick" : "ssta", Math.abs(c.t0() - trueT0), c.doubt()));
        }

        System.out.println("== tick from boot (not our start): the round trip stays");
        BluetensMetro.Clock f = new BluetensMetro.Clock();
        f.started(5000, 5080);
        long now = 5080;
        for (int i = 0; i < 400; i++) {
            long sample = now + 30;
            double tick = Math.floor((sample + 777) / 1000.0); // boot at −777 ms
            f.stat(now, now + 60, tick, false);
            now += 120;
        }
        check(f.tickForeign && !f.fromTick() && f.t0() == 5040, "foreign tick found, t0 from ssta");

        System.out.println("== music onto the pad's beat");
        for (float songBpm : new float[] {138.5f, 140f, 70.2f, 146f}) {
            for (int off : new int[] {0, 150, -190}) {
                BluetensBeat b = new BluetensBeat();
                float bm = 60000f / songBpm;
                int n = (int) (240000 / bm);
                b.beats = new float[n];
                for (int i = 0; i < n; i++) {
                    b.beats[i] = 500 + i * bm + (float) (r.nextGaussian() * 3);   // a little human
                }
                b.count = n;
                b.bpm = songBpm;
                b.confidence = 1f;
                int padMs = BluetensMetro.beatMs(140);
                float[] g = BluetensMetro.grid(b, padMs);
                BluetensMetro.Lock lock = new BluetensMetro.Lock();
                long t0 = 0;
                double song = -off;                              // song ms heard at tablet time 0
                float speed = 1f;
                double worst = 0, sum = 0;
                int cnt = 0;
                long t;
                for (t = 0; t < 60000; t += 20) {
                    float jitter = (float) (r.nextGaussian() * 6); // the media clock's own jitter
                    speed = lock.update(t, (float) song + jitter, g, t0, padMs);
                    if (t > 15000) {
                        // true error: nearest song beat vs nearest pad beat
                        double ph = trueError(g, song, t, speed, padMs);
                        worst = Math.max(worst, Math.abs(ph));
                        sum += Math.abs(ph);
                        cnt++;
                    }
                    song += 20 * speed;
                }
                check(sum / cnt < 8 && worst < 25, String.format("song %.1f BPM, start %+d ms: after 15 s mean %.1f, worst %.1f ms (beats ±3 ms), speed %.3f",
                        songBpm, off, sum / cnt, worst, speed));
            }
        }
        System.out.println(fails == 0 ? "MetroSim: all ok" : "MetroSim: " + fails + " FAILED");
        if (fails > 0) {
            System.exit(1);
        }
    }

    static double trueError(float[] g, double song, long t, float speed, int padMs) {
        int i = 0;
        while (i < g.length - 1 && g[i + 1] <= song) {
            i++;
        }
        double best = 1e9;
        for (int j = Math.max(0, i - 1); j <= Math.min(g.length - 1, i + 1); j++) {
            double at = t + (g[j] - song) / speed;
            double e = at % padMs;
            if (e > padMs / 2.0) {
                e -= padMs;
            } else if (e < -padMs / 2.0) {
                e += padMs;
            }
            if (Math.abs(e) < Math.abs(best)) {
                best = e;
            }
        }
        return best;
    }
}
