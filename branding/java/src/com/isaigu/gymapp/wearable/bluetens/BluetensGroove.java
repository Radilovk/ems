package com.isaigu.gymapp.wearable.bluetens;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * "Ритъм" by the song's own groove (owner, 2026-12-02, after three approaches: "think of another approach — no sync,
 * no feel, pause and start far too slow"). Pure Java — the offline test drives it.
 *
 * <p>Workout music repeats one bar. So the pad is given that bar — which 16th has a bass (50 Hz), a punch (100 Hz) or a
 * tingle (1 kHz), how strong — as a tiny program that loops on its own for an hour. The pad's own clock keeps the
 * tempo, its own program changes the frequency per hit; nothing goes over Bluetooth while it plays but a start.
 * <ul>
 * <li>{@link #of}: the song's hits (the music engine) folded onto its beat grid ({@link BluetensBeat}): per 16th of
 * the bar, how often a hit is there and of which kind — a step that sounds in ≥ 30 % of the bars is in the loop;</li>
 * <li>two variants: {@link #FULL} and {@link #LIGHT} (the beats only, softer) for the quiet bars (a break), per bar
 * ({@link #variant});</li>
 * <li>{@link #lok}: one file per variant × the beat of the bar it starts on (4) — so the pads can join on any beat:
 * {@link #LEAD_MS} of near nothing (the strength comes back after {@code >ssta}), then the loop. The loop is
 * {@link #bars} bars long so that its length in whole ms is as close as possible to the song's tempo;</li>
 * <li>{@link #view}: the impulses of the whole song as the pads give them (for the picture).</li>
 * </ul>
 * File time 0 ↔ sound time (beat − {@link #LEAD_MS} − {@link #EARLY_MS}); a hit fires {@link BluetensMusic#lead}
 * before its sound (the muscle's own delay).
 */
public final class BluetensGroove {
    public static final int STEPS = 16;
    public static final int FULL = 0, LIGHT = 1;
    /** Near nothing at the start of a file: {@code >ssta} restarts at strength 1, the {@code >str} after it needs time. */
    public static final int LEAD_MS = 260;
    /** The earliest a hit fires before its sound ({@link BluetensMusic#lead} of a bass). */
    public static final int EARLY_MS = 40;
    static final float PRESENT = 0.30f;

    /** Song beat times, ms (the grid); bar = 4 beats from beat 0. */
    public float[] beats;
    public int count;
    /** The pad's beat, ms (median of the song's). */
    public float beatMs;
    /** Bars per loop. */
    public int bars;
    /** Per step: kind ({@code -1} none), Hz, pulses, width µs, level. */
    public final int[] kind = new int[STEPS], hz = new int[STEPS], pulses = new int[STEPS], pw = new int[STEPS];
    public final float[] level = new float[STEPS];
    /** Per bar: {@link #FULL} / {@link #LIGHT}. */
    public byte[] barVariant = new byte[0];

    /** The groove of a song, or null when it has no beat to hang it on. */
    public static BluetensGroove of(BluetensMusic.Song s, int feel) {
        BluetensBeat b = s.beat;
        if (b == null || b.count < 16 || b.bpm < 60f) {
            return null;
        }
        BluetensGroove g = new BluetensGroove();
        g.beats = b.beats;
        g.count = b.count;
        float[] iv = new float[b.count - 1];
        for (int i = 1; i < b.count; i++) {
            iv[i - 1] = b.beats[i] - b.beats[i - 1];
        }
        Arrays.sort(iv);
        g.beatMs = iv[iv.length / 2];
        // the song's hits, in 2-minute parts (one part of a long clip would be thinned to fit a file)
        List<BluetensMusic.Hit> hits = new ArrayList<BluetensMusic.Hit>();
        int ms = s.ms();
        for (int from = 0; from < ms; from += 120000) {
            BluetensMusic.Result r = BluetensMusic.part(s, from, Math.min(ms, from + 120000), feel,
                    new BluetensMusic.Frame(0, 0, 0));
            for (BluetensMusic.Hit h : r.hits) {
                if (h.kind == BluetensMusic.KIND_LEAD || h.kind == BluetensMusic.KIND_MELODY) {
                    continue;
                }
                BluetensMusic.Hit c = new BluetensMusic.Hit();
                c.startMs = from + h.startMs - r.songStartMs + BluetensMusic.lead(h.kind);   // its sound
                c.kind = h.kind;
                c.hz = h.hz;
                c.pulses = h.pulses;
                c.pw = h.pw;
                c.level = h.level;
                hits.add(c);
            }
        }
        g.fold(hits);
        return g;
    }

    /** Bar of the grid a time falls in, and the 16th in it: {bar, step}; null outside the grid. */
    int[] place(float t) {
        if (t < beats[0] - beatMs / 8 || t >= beats[count - 1]) {
            return null;
        }
        int lo = 0, hi = count - 1;
        while (hi - lo > 1) {
            int mid = (lo + hi) >>> 1;
            if (beats[mid] <= t) {
                lo = mid;
            } else {
                hi = mid;
            }
        }
        if (t < beats[0]) {
            lo = 0;
        }
        float len = beats[lo + 1] - beats[lo];
        int sub = Math.round((t - beats[lo]) / len * 4f);
        int beat = lo;
        if (sub >= 4) {
            sub = 0;
            beat++;
        }
        if (sub < 0) {
            sub = 0;
        }
        return new int[] {beat / 4, (beat % 4) * 4 + sub};
    }

    void fold(List<BluetensMusic.Hit> hits) {
        int nb = Math.max(1, count / 4);
        float[][] w = new float[STEPS][4];
        int[][] n = new int[STEPS][4];
        long[][] pwSum = new long[STEPS][4];
        int[][] pulseMax = new int[STEPS][4];
        boolean[][] seen = new boolean[nb + 1][STEPS];
        float[] barScore = new float[nb + 1];
        for (BluetensMusic.Hit h : hits) {
            int[] p = place(h.startMs);
            if (p == null || p[0] > nb) {
                continue;
            }
            int k = Math.min(3, Math.max(0, h.kind));
            w[p[1]][k] += h.level;
            n[p[1]][k]++;
            pwSum[p[1]][k] += h.pw;
            pulseMax[p[1]][k] = Math.max(pulseMax[p[1]][k], h.pulses);
            seen[p[0]][p[1]] = true;
            barScore[p[0]] += h.level;
        }
        for (int st = 0; st < STEPS; st++) {
            int bars = 0;
            for (int b = 0; b <= nb; b++) {
                bars += seen[b][st] ? 1 : 0;
            }
            kind[st] = -1;
            if (bars < PRESENT * nb) {
                continue;
            }
            int best = -1;
            for (int k = 0; k < 3; k++) {
                if (n[st][k] > 0 && (best < 0 || w[st][k] > w[st][best])) {
                    best = k;
                }
            }
            if (best < 0) {
                continue;
            }
            kind[st] = best;
            hz[st] = best == BluetensMusic.KIND_BASS ? 50 : best == BluetensMusic.KIND_MID ? 100 : 1000;
            pulses[st] = Math.max(1, pulseMax[st][best]);
            pw[st] = (int) (pwSum[st][best] / n[st][best]);
            level[st] = w[st][best] / n[st][best];
        }
        boolean any = false;
        for (int st = 0; st < STEPS; st++) {
            any |= kind[st] >= 0;
        }
        if (!any) {                                          // no clear pattern: a plain four-on-the-floor
            for (int st = 0; st < STEPS; st += 4) {
                kind[st] = st % 8 == 0 ? BluetensMusic.KIND_BASS : BluetensMusic.KIND_MID;
                hz[st] = st % 8 == 0 ? 50 : 100;
                pulses[st] = 3;
                pw[st] = st % 8 == 0 ? BluetensMusic.PW_BASS * 3 / 4 : BluetensMusic.PW_MID * 3 / 4;
                level[st] = 0.7f;
            }
        }
        // the quiet bars: well under the song's usual bar
        float[] sc = Arrays.copyOf(barScore, nb);
        Arrays.sort(sc);
        float med = sc[sc.length / 2];
        barVariant = new byte[nb + 1];
        for (int b = 0; b <= nb; b++) {
            barVariant[b] = (byte) (barScore[b] < 0.45f * med ? LIGHT : FULL);
        }
        // no flicker: a run shorter than 4 bars takes its neighbours' variant
        int i = 0;
        while (i <= nb) {
            int j = i;
            while (j + 1 <= nb && barVariant[j + 1] == barVariant[i]) {
                j++;
            }
            if (j - i + 1 < 4 && i > 0) {
                for (int k = i; k <= j; k++) {
                    barVariant[k] = barVariant[i - 1];
                }
            }
            i = j + 1;
        }
        // the loop: as many bars (1..8) as make its length closest to whole ms
        float bar = 4 * beatMs;
        float bestErr = 1e9f;
        for (int L = 1; L <= 8; L++) {
            float x = L * bar;
            float err = Math.abs(x - Math.round(x)) / L;
            if (err < bestErr - 0.01f) {
                bestErr = err;
                bars = L;
            }
        }
    }

    public int variant(int bar) {
        return bar >= 0 && bar < barVariant.length ? barVariant[bar] : FULL;
    }

    /** Step {@code st} in a variant: {kind, hz, pulses, pw} or null (no hit). */
    int[] step(int st, int variant) {
        int k = kind[st];
        if (k < 0) {
            return null;
        }
        if (variant == LIGHT) {
            if (st % 4 != 0) {
                return null;                                  // the beats only
            }
            return new int[] {k, hz[st], Math.max(1, pulses[st] - 1), Math.max(BluetensMusic.PW_MIN, pw[st] * 6 / 10)};
        }
        return new int[] {k, hz[st], pulses[st], pw[st]};
    }

    /** The file name of a variant starting on beat {@code rot} of the bar, in slot {@code slot} (0 / 1: two songs). */
    public static String file(int slot, int variant, int rot) {
        return "X" + (slot == 0 ? "A" : "B") + (variant == FULL ? "F" : "L") + rot;
    }

    /** The loop of a variant, starting on beat {@code rot} (0..3) of the bar. */
    public BluetensLok lok(int variant, int rot) {
        float stepMs = beatMs / 4f;
        int total = STEPS * bars;
        int period = Math.round(total * stepMs);
        // the hits of one loop, at their firing time from the loop's start (+ EARLY_MS so none is negative)
        List<int[]> ev = new ArrayList<int[]>();
        for (int i = 0; i < total; i++) {
            int st = (rot * 4 + i) % STEPS;
            int[] s = step(st, variant);
            if (s == null) {
                continue;
            }
            int t = Math.round(i * stepMs) + EARLY_MS - BluetensMusic.lead(s[0]);
            ev.add(new int[] {t, s[1], s[2], s[3]});
        }
        BluetensLok l = new BluetensLok();
        BluetensLok.Section lead = l.section(1);
        if (ev.isEmpty()) {
            BluetensLok.block(lead, 1, LEAD_MS - 1, BluetensMusic.FAINT_PW, 10000, 1);
            BluetensLok.Section q = l.section(Math.max(1, 3600000 / Math.max(1, period)));
            BluetensLok.block(q, 1, period - 1, BluetensMusic.FAINT_PW, 10000, 1);
            return l;
        }
        int first = ev.get(0)[0];
        BluetensLok.block(lead, 1, Math.max(0, LEAD_MS + first - 1), BluetensMusic.FAINT_PW, 10000, 1);
        BluetensLok.Section loop = l.section(Math.max(1, 3600000 / Math.max(1, period)));
        for (int i = 0; i < ev.size(); i++) {
            int[] e = ev.get(i);
            int next = i + 1 < ev.size() ? ev.get(i + 1)[0] : first + period;
            int room = next - e[0];
            int per = 1000 / e[1];
            int c = Math.max(1, Math.min(e[2], (room - 2) / per));
            BluetensLok.block(loop, 1, Math.max(0, room - c * per), e[3], e[1] * 10, c);
        }
        return l;
    }

    /** The pad's sound time (song ms) at {@code ms} after a file started on beat {@code b}. */
    public float soundAt(int b, float ms) {
        float k = (ms - LEAD_MS - EARLY_MS) / beatMs;          // beats since beat b, by the pad's clock
        return beatTime(b + k);
    }

    /** Song ms of a fractional beat index (beyond the grid: on at the pad's beat). */
    public float beatTime(float idx) {
        if (idx <= 0) {
            return beats[0] + idx * beatMs;
        }
        int i = (int) idx;
        if (i >= count - 1) {
            return beats[count - 1] + (idx - (count - 1)) * beatMs;
        }
        return beats[i] + (idx - i) * (beats[i + 1] - beats[i]);
    }

    /** The first beat whose file would have to start no earlier than {@code ms} (song time). */
    public int beatAfter(float ms) {
        for (int i = 0; i < count; i++) {
            if (beats[i] - LEAD_MS - EARLY_MS >= ms) {
                return i;
            }
        }
        return -1;
    }

    /** The impulses of the whole song as the pads give them (firing time, song ms), for the picture. */
    public BluetensMusic.Result view(int musicMs) {
        BluetensMusic.Result r = new BluetensMusic.Result();
        r.musicMs = musicMs;
        for (int b = 0; b + 1 < count; b++) {
            int v = variant(b / 4);
            for (int sub = 0; sub < 4; sub++) {
                int[] s = step((b % 4) * 4 + sub, v);
                if (s == null) {
                    continue;
                }
                BluetensMusic.Hit h = new BluetensMusic.Hit();
                h.startMs = Math.round(beatTime(b + sub / 4f)) - BluetensMusic.lead(s[0]);
                h.kind = s[0];
                h.hz = s[1];
                h.pulses = s[2];
                h.pw = s[3];
                int st = (b % 4) * 4 + sub;
                h.level = level[st] * (v == LIGHT ? 0.6f : 1f);
                r.hits.add(h);
                if (h.kind == BluetensMusic.KIND_BASS) {
                    r.bass++;
                } else if (h.kind == BluetensMusic.KIND_MID) {
                    r.mid++;
                } else {
                    r.high++;
                }
            }
        }
        r.perMinute = musicMs > 0 ? (int) (r.hits.size() * 60000L / musicMs) : 0;
        return r;
    }

    /** One line for the log: the bar as the pad plays it. */
    public String describe() {
        StringBuilder sb = new StringBuilder();
        for (int st = 0; st < STEPS; st++) {
            sb.append(kind[st] < 0 ? '·' : kind[st] == BluetensMusic.KIND_BASS ? 'Б' : kind[st] == BluetensMusic.KIND_MID ? 'У' : 'в');
            if (st % 4 == 3 && st < STEPS - 1) {
                sb.append(' ');
            }
        }
        int light = 0;
        for (byte b : barVariant) {
            light += b == LIGHT ? 1 : 0;
        }
        return String.format(java.util.Locale.ROOT, "%.1f BPM · такт %s · цикъл %d такта · тихи %d/%d", 60000f / beatMs,
                sb, bars, light, barVariant.length);
    }
}
