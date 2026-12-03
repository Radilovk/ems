import com.isaigu.gymapp.wearable.bluetens.BluetensMusic;
import com.isaigu.gymapp.wearable.bluetens.BluetensSegments;
import java.util.List;

/**
 * Offline test of "Ритъм" segments ({@link BluetensSegments}): a synthetic 140 BPM track with a syncopated kick and
 * hats is cut into segments; each boundary must sit in a quiet spot, each segment's file must hold the engine's own
 * hits at exactly the song's time (song ms {@code from} = file ms PREROLL_MS), small enough to send in time.
 */
public class SegSim {
    static int fails;

    static void check(boolean ok, String what) {
        System.out.println((ok ? "  ok   " : "  FAIL ") + what);
        if (!ok) {
            fails++;
        }
    }

    /** The tab's loop in short: a probe around each expected turn, the pad answering with its real tick. */
    static BluetensSegments.Delay probe(int truth, boolean locked, int count) {
        java.util.Random r = new java.util.Random(7 + truth);
        BluetensSegments.Delay d = new BluetensSegments.Delay();
        int half = 40;
        long ssta = 0;
        for (int i = 0; i < count; i++) {
            if (i % 5 == 0) {
                ssta += 7000;                                  // a new segment started
            }
            long j = 1 + i % 5;
            long sent = ssta + d.centre(half) + d.probeOffset() - half + 1000 * j;
            long acts = sent + half + r.nextInt(51) - 25;      // when the pad really reads it
            long el = acts - (ssta + truth);
            int tick = locked ? (int) Math.floor(el / 1000.0) : r.nextInt(8);
            long rel = sent + half - ssta;
            int jj = (int) Math.round((rel - d.centre(half)) / 1000.0);
            d.add((int) (rel - 1000L * jj), tick >= jj);
        }
        return d;
    }

    public static void main(String[] a) {
        int n = 60000 / 20;                                   // 60 s
        float[] db = new float[n], rh = new float[n], tn = new float[n];
        double step = 60000.0 / 140 / 4;                      // a 16th at 140 BPM
        boolean[] kick = {true, false, false, true, false, false, true, false, false, false, true, false, false, true, false, false};
        for (int i = 0; i < n; i++) {
            db[i] = -38f;
            tn[i] = 0.5f;
        }
        for (int s = 0; s * step < n * 20; s++) {
            int b = (int) Math.round(s * step / 20);
            boolean k = kick[s % 16];
            boolean hat = s % 2 == 0;
            if (!k && !hat) {
                continue;
            }
            for (int j = 0; j < 4 && b + j < n; j++) {
                db[b + j] = Math.max(db[b + j], (k ? -4f : -14f) - 6 * j);
                rh[b + j] = Math.max(rh[b + j], (k ? 1f : 0.5f) * (1 - 0.25f * j));
                tn[b + j] = k ? 0.05f : 0.9f;
            }
        }
        BluetensMusic.Song song = BluetensMusic.analyse(db, rh, tn, n);
        for (int feel = 0; feel <= 1; feel++) {
            System.out.println("feel " + (feel == 0 ? "beats" : "full"));
            BluetensMusic.Result whole = BluetensMusic.part(song, 0, song.ms(), feel, new BluetensMusic.Frame(0, 0, 0));
            int[] bd = BluetensSegments.bounds(whole.hits, whole.songStartMs, song.ms());
            check(bd[0] == 0 && bd[bd.length - 1] == song.ms(), "bounds start at 0 and end at the song's end (" + (bd.length - 1) + " segments)");
            boolean spacing = true;
            for (int k = 1; k < bd.length; k++) {
                int d = bd[k] - bd[k - 1];
                spacing &= d >= BluetensSegments.MIN_MS || k == bd.length - 1;
                spacing &= d <= BluetensSegments.TARGET_MS + BluetensSegments.SEARCH_MS + BluetensSegments.MIN_MS;
            }
            check(spacing, "segments " + BluetensSegments.MIN_MS + " … ~" + BluetensSegments.TARGET_MS + " ms");
            // quiet at the boundaries: no bass/mid hit inside the start's weak stretch
            int loud = 0;
            for (int k = 1; k < bd.length - 1; k++) {
                for (BluetensMusic.Hit h : whole.hits) {
                    int at = h.startMs - whole.songStartMs;
                    if (h.kind <= BluetensMusic.KIND_MID && at + h.ms() > bd[k] - BluetensSegments.PREROLL_MS && at < bd[k] + 120) {
                        loud++;
                    }
                }
            }
            check(loud <= (bd.length - 2) / 2, "boundaries in quiet spots (" + loud + " strong hits near " + (bd.length - 2) + " starts)");
            // every hit of the whole render is in its segment file at the same song time
            int max = 0, total = 0, missing = 0, worst = 0;
            for (int k = 0; k + 1 < bd.length; k++) {
                BluetensMusic.Result r = BluetensSegments.file(song, bd[k], bd[k + 1], feel);
                max = Math.max(max, r.text.length());
                total += r.text.length();
                for (BluetensMusic.Hit h : whole.hits) {
                    int sound = h.startMs - whole.songStartMs + BluetensMusic.lead(h.kind);
                    if (h.kind == BluetensMusic.KIND_MELODY || sound < bd[k] + 200 || sound >= bd[k + 1]) {
                        continue;
                    }
                    int want = BluetensSegments.fileMsOf(bd[k], sound);
                    int best = Integer.MAX_VALUE;
                    for (BluetensMusic.Hit g : r.hits) {
                        if (g.kind == h.kind) {
                            best = Math.min(best, Math.abs(g.startMs + BluetensMusic.lead(g.kind) - want));
                        }
                    }
                    if (best > 20) {
                        missing++;
                    } else {
                        worst = Math.max(worst, best);
                    }
                }
            }
            check(missing <= whole.hits.size() / 50, "the segments hold the whole render's hits at the song's time (worst " + worst + " ms, " + missing + " off)");
            check(max < 4000, "files small: max " + max + " B, average " + total / Math.max(1, bd.length - 1) + " B");
        }
        double at = BluetensSegments.sendAt(1000, 5000, 7000, 40, 0);
        check(at == 1000 + 2000 - BluetensSegments.PREROLL_MS - 40, "start sent preroll + half round trip before the boundary");
        check(BluetensSegments.sendAt(1000, 5000, 7000, 40, 30) == at + 30, "trim + = later");
        // the pad's start delay, measured from its second tick (true delay 63 ms, half round trip 40, BLE noise ±25)
        for (int truth : new int[] {63, 140, 15, 95, 230}) {
            BluetensSegments.Delay d = probe(truth, true, 30);
            check(d.usable && Math.abs(d.ms - truth) <= 12, "delay " + truth + " ms measured as " + d.ms + " after " + d.probes
                    + " probes (" + d.wrong + " contradict)");
        }
        BluetensSegments.Delay bad = probe(63, false, 40);
        check(!bad.usable, "a tick that does not follow the start is not used (" + bad.wrong + " of " + bad.n + " contradict)");
        System.out.println(fails == 0 ? "SegSim: all ok" : "SegSim: " + fails + " FAILED");
        if (fails > 0) {
            System.exit(1);
        }
    }
}
