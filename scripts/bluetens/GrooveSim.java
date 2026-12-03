import com.isaigu.gymapp.wearable.bluetens.BluetensBeat;
import com.isaigu.gymapp.wearable.bluetens.BluetensGroove;
import com.isaigu.gymapp.wearable.bluetens.BluetensLok;
import com.isaigu.gymapp.wearable.bluetens.BluetensMusic;

import java.util.Random;

/**
 * Offline test of "Ритъм" as a drum machine (BluetensGroove): the song's grid from noisy beats, a syncopated groove in
 * phrases and patterns, every file's phrase exact to the ms, and the start moment (the phrase's first 16th felt when it
 * is heard) under a pad's round-trip jitter. No pad, no tablet.
 */
public class GrooveSim {
    static int fails;

    static void check(boolean ok, String what) {
        System.out.println((ok ? "  ok   " : "  FAIL ") + what);
        if (!ok) {
            fails++;
        }
    }

    public static void main(String[] a) {
        Random r = new Random(11);
        System.out.println("== the grid from the beat tracker (20 ms buckets, a wrong first beat)");
        for (double bpm : new double[] {140, 128, 150, 92.5}) {
            BluetensBeat b = new BluetensBeat();
            double p = 60000 / bpm, ph = 41;
            int n = (int) (180000 / p);
            b.beats = new float[n];
            for (int i = 0; i < n; i++) {
                b.beats[i] = (float) (Math.round((ph + i * p) / 20.0) * 20 + r.nextGaussian() * 4);
            }
            b.beats[0] = 0;
            b.count = n;
            b.bpm = (float) bpm;
            b.confidence = 0.9f;
            BluetensGroove.Grid g = BluetensGroove.fit(b);
            double beat0 = g.origin;
            while (beat0 < ph - p / 2) {
                beat0 += p;
            }
            check(Math.abs(g.bpm - bpm) < 0.02 && Math.abs(beat0 - ph) < 6, String.format("%.1f BPM → %.3f BPM, beat at %.1f ms (true %.0f), rms %.1f",
                    bpm, g.bpm, beat0, ph, g.residual));
        }

        System.out.println("== a drill-like groove: two 4-bar phrases taking turns, syncopated, some hits missing");
        BluetensGroove.Grid g = new BluetensGroove.Grid();
        g.beatMs = 60000.0 / 140;
        g.bpm = 140;
        g.origin = 41 - 4 * g.beatMs;
        String[] phraseA = {"B..HH.H.H.HHH.H.", "H..HM.....B...B.", "B..BB.B.B..BBBB.", "BB....B.B.B.M.H."};
        String[] phraseB = {"M.....B.M.HHH.H.", "H...H..HM...B...", "M.......M..HH.H.", "H.M...B..B.MM.B."};
        int phrases = 12;
        java.util.List<int[]> hits = new java.util.ArrayList<int[]>();
        for (int ph = 0; ph < phrases; ph++) {
            String[] pat = ph == 0 ? new String[] {"................", "................", "................", "................"}
                    : ph % 2 == 1 ? phraseA : phraseB;
            for (int bar = 0; bar < 4; bar++) {
                for (int st = 0; st < 16; st++) {
                    char c = pat[bar].charAt(st);
                    if (c == '.' || r.nextInt(20) == 0) {      // 5 % of the hits not heard
                        continue;
                    }
                    long step = 4 + ph * 64L + bar * 16 + st;   // phrase 0 starts one bar into the grid
                    int t = (int) Math.round(g.at(step) + r.nextGaussian() * 4);
                    hits.add(new int[] {t, c == 'B' ? BluetensMusic.KIND_BASS : c == 'M' ? BluetensMusic.KIND_MID
                            : BluetensMusic.KIND_HIGH});
                }
            }
        }
        int n = hits.size();
        int[] at = new int[n], kd = new int[n];
        float[] lv = new float[n];
        for (int i = 0; i < n; i++) {
            at[i] = hits.get(i)[0];
            kd[i] = hits.get(i)[1];
            lv[i] = 0.8f;
        }
        int songMs = (int) g.at(4 + phrases * 64L);
        BluetensGroove.Score s = BluetensGroove.score(g, songMs, at, kd, lv, n);
        StringBuilder seq = new StringBuilder();
        for (int p : s.phraseOf) {
            seq.append(p < 0 ? "-" : String.valueOf(p));
        }
        check(s.patKind.size() == 2,
                "patterns " + s.patKind.size() + ", phrases " + seq + ", offset " + s.offset + ", on grid " + s.onGridMs + " ms");
        check(BluetensGroove.text(s.patKind.get(0)).equals(String.join(" ", phraseA))
                        || BluetensGroove.text(s.patKind.get(1)).equals(String.join(" ", phraseA)),
                "phrase A rebuilt exactly (missing hits filled by the others): " + BluetensGroove.text(s.patKind.get(0)));
        check(s.offset == 4 || s.offset == 4 - 64, "phrases start where the song's phrases start (step " + s.offset + ")");

        System.out.println("== the files: lead, phrase exact to the ms, never ending by itself");
        for (double bpm : new double[] {140, 128, 150, 92.5, 174}) {
            BluetensGroove.Grid gg = new BluetensGroove.Grid();
            gg.beatMs = 60000.0 / bpm;
            BluetensLok l = BluetensGroove.program(s.patKind.get(0), s.patLevel.get(0), gg, true);
            String txt = l.build();
            BluetensLok back = BluetensLok.parse(txt);
            double lead = back.sections.get(0).ms();
            double phrase = back.sections.get(1).ms() / back.sections.get(1).repeat;
            check(Math.abs(lead - BluetensGroove.PREROLL_MS) < 1e-6 && Math.abs(phrase - Math.round(64 * gg.stepMs())) < 1e-6
                            && Math.abs(phrase - 64 * gg.stepMs()) <= 0.5 && back.ms() > 60000 && txt.length() < 900,
                    String.format("%.1f BPM: lead %.0f ms, phrase %.0f ms (true %.2f), file %d B, plays %.0f s",
                            bpm, lead, phrase, 64 * gg.stepMs(), txt.length(), back.ms() / 1000));
            // each 16th starts where its fraction says (no drift inside the phrase)
            double t = 0, worst = 0;
            int i = 0;
            for (BluetensLok.Block b : back.sections.get(1).blocks) {
                for (int k = 0; k < b.repeat; k++) {
                    worst = Math.max(worst, Math.abs(t - i * gg.stepMs()));
                    t += 10000.0 / b.freq10 * b.cluster + b.interval;
                    i++;
                }
            }
            check(i == 64 && worst <= 0.5, "  every 16th within " + worst + " ms of its place");
        }
        BluetensLok w = BluetensLok.parse(BluetensGroove.waiting(g, true).build());
        check(w.ms() > 120000, "waiting file plays " + Math.round(w.ms() / 1000) + " s");

        System.out.println("== the start: the phrase's first 16th felt when it is heard");
        double worst = 0, sum = 0;
        int cnt = 0;
        for (int i = 0; i < 400; i++) {
            int half = 30 + r.nextInt(30);                    // the pad's half round trip as measured
            double now = 10000 + r.nextInt(100000);
            double heard = 5000 + r.nextInt(100000);
            double boundary = heard + 300 + r.nextInt(400);
            double send = BluetensGroove.sendAt(now, heard, boundary, half, 0);
            double acts = send + half + r.nextGaussian() * 12; // the real one-way, jittering
            double felt = acts + BluetensGroove.PREROLL_MS + BluetensGroove.BODY_LEAD_MS;
            double heardAt = now + (boundary - heard);
            double e = felt - heardAt;
            worst = Math.max(worst, Math.abs(e));
            sum += Math.abs(e);
            cnt++;
        }
        check(sum / cnt < 12 && worst < 45, String.format("BLE jitter ±12 ms → mean %.1f ms, worst %.1f ms off the sound", sum / cnt, worst));
        double tr = BluetensGroove.sendAt(0, 0, 1000, 40, 30) - BluetensGroove.sendAt(0, 0, 1000, 40, 0);
        check(tr == 30, "trim +30 ms → the start 30 ms later");

        System.out.println(fails == 0 ? "GrooveSim: all ok" : "GrooveSim: " + fails + " FAILED");
        if (fails > 0) {
            System.exit(1);
        }
    }
}
