package com.isaigu.gymapp.wearable.bluetens;

import java.util.List;

/**
 * "Ритъм" — the full music engine, in segments the pad plays on its own clock, each started exactly with the sound
 * (owner, 2026-12-03: "we must feel the music the way the XEMS engine does — not only the beats"). Pure Java — the
 * offline test drives it.
 *
 * <p>The pad has no live stream (only {@code >str}, 70–100 ms a round trip), so the music is rendered ahead by the
 * engine ({@link BluetensMusic}: bass / mid / high hits, felt level as width, quiet parts, the melody) into small files:
 * <ul>
 * <li><b>Segments</b> ({@link #bounds}) of about {@link #TARGET_MS}, each boundary moved (±{@link #SEARCH_MS}) to the
 * quietest moment around it — a start resets the pad's strength to 1 for ~100 ms, so it must fall where nothing is
 * felt.</li>
 * <li><b>A segment's file</b> ({@link #file}): its music from {@link #PREROLL_MS} before the boundary (the strength
 * comes back in that), the segment, {@link #RESERVE_MS} more music (a missed start goes on in time) and silence. The
 * song's clock in the file is the engine's own: song ms {@code from} sits at file ms {@link #PREROLL_MS} exactly.</li>
 * <li><b>The start</b> ({@link #sendAt}): {@code >ssta} sent so file ms {@link #PREROLL_MS} plays when the boundary is
 * heard — every segment re-anchors the pad; nothing drifts. The muscle's lead is inside the file (each hit starts
 * before its sound).</li>
 * </ul>
 */
public final class BluetensSegments {
    public static final int TARGET_MS = 7000, SEARCH_MS = 900, MIN_MS = 3000;
    /** The first segment of an item ends early: the start of a session / item is the least sure — re-anchor soon. */
    public static final int FIRST_MS = 2500;
    /** Music before the boundary in a file: the {@code >str} after {@code >ssta} lands in it. */
    public static final int PREROLL_MS = 110;
    public static final int RESERVE_MS = 2500;
    /** After the music: silence, so the pad never stops by itself before the next start. */
    public static final int TAIL_MS = 60000;

    private BluetensSegments() {}

    /**
     * Segment boundaries of a song (song ms, first 0, last = its end) from the engine's hits ({@code hits} of a whole
     * render, file times; {@code songStartMs} where the song begins in that file).
     */
    public static int[] bounds(List<BluetensMusic.Hit> hits, int songStartMs, int songMs) {
        int n = hits.size();
        int[] at = new int[n], end = new int[n];
        float[] w = new float[n];
        for (int i = 0; i < n; i++) {
            BluetensMusic.Hit h = hits.get(i);
            at[i] = h.startMs - songStartMs;
            end[i] = at[i] + Math.max(5, h.ms());
            w[i] = h.kind == BluetensMusic.KIND_MELODY ? 0.3f * h.level : h.level;
        }
        int[] out = new int[songMs / MIN_MS + 3];
        int k = 0;
        out[k++] = 0;
        int prev = 0;
        while (true) {
            int target = prev + (k == 1 ? FIRST_MS : TARGET_MS);
            if (target + MIN_MS > songMs) {
                break;
            }
            int best = target;
            float bestCost = Float.MAX_VALUE;
            for (int t = Math.max(prev + MIN_MS, target - SEARCH_MS); t <= Math.min(songMs - MIN_MS, target + SEARCH_MS); t += 10) {
                float c = 0f;
                // the start's weak stretch: from the preroll to ~120 ms after the boundary
                for (int i = 0; i < n; i++) {
                    if (end[i] > t - PREROLL_MS && at[i] < t + 120) {
                        c += w[i];
                    }
                }
                c += Math.abs(t - target) / 20000f;           // among equals, nearest the target
                if (c < bestCost) {
                    bestCost = c;
                    best = t;
                }
            }
            out[k++] = best;
            prev = best;
        }
        out[k++] = songMs;
        return java.util.Arrays.copyOf(out, k);
    }

    /**
     * The file of the segment that starts at song ms {@code from} and ends at {@code to}: the engine's render of
     * [{@code from} − preroll, {@code to} + reserve], the song's clock placed so song ms {@code from} is file ms
     * {@link #PREROLL_MS}.
     */
    public static BluetensMusic.Result file(BluetensMusic.Song s, int from, int to, int feel) {
        int w = BluetensMusic.WINDOW_MS;
        int base = Math.max(0, (int) Math.ceil((from - PREROLL_MS) / (double) w) * w);   // the engine reads whole 20 ms
        int pre = PREROLL_MS - (from - base);                   // 0 … 20 ms of silence (or the song's own start)
        int stop = Math.min(s.ms(), to + RESERVE_MS);
        return BluetensMusic.part(s, base, Math.max(base + w, stop), feel, new BluetensMusic.Frame(0, pre, TAIL_MS));
    }

    /** File ms at which song ms {@code songMs} plays, for a file made by {@link #file} from {@code from}. */
    public static int fileMsOf(int from, int songMs) {
        return PREROLL_MS + (songMs - from);
    }

    /**
     * Tablet ms to send {@code >ssta} so the boundary plays when it is heard.
     * @param heardNow   song ms heard at {@code now}
     * @param padHalfRtt how long a command takes to act on the pad (half its round trip)
     * @param trimMs     the trainer's trim (+ = impulses later)
     */
    public static double sendAt(double now, double heardNow, double boundary, int padHalfRtt, int trimMs) {
        return now + (boundary - heardNow) - PREROLL_MS - padHalfRtt + trimMs;
    }

    /** The strength under the person's maximum from how loud the music is (felt level 0..100): 55–100 %. */
    public static int strength(int level, int max) {
        if (max <= 1) {
            return 1;
        }
        float f = 0.55f + 0.45f * Math.min(1f, level / 70f);
        return Math.max(1, Math.min(max, Math.round(max * f)));
    }
}
