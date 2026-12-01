package com.isaigu.gymapp.wearable.bluetens;

import java.util.ArrayList;
import java.util.List;

/**
 * Music → a Bluetens program (owner, 2026-12-01: "the most real feel of the music in the muscles — hearing the music
 * with the body"). Pure Java, no Android: the offline test drives it (scripts/bluetens/run.sh).
 *
 * <p>The pad has no live frequency / width command (only {@code >str}), so the song is <b>rendered into the
 * program</b> the pad plays on its own clock, the way the music engine ({@code MusicPlayerEngine} → {@code MusicSync})
 * reads a track: the same pre-analysed 20 ms curves — loudness, rhythm (onsets per band) and tone (bass … treble).
 * Each hit of the music becomes a hit in the muscle, timed to the millisecond inside the file (no BLE lag):
 * <ul>
 * <li><b>bass hit</b> (kick, bass note) — a deep thump: 2 / 3 pulses at 50 Hz (40 / 60 ms), wide;</li>
 * <li><b>mid hit</b> (snare, guitar, voice attack) — a punch: 3 / 5 pulses at 100 Hz (30 / 50 ms);</li>
 * <li><b>high hit</b> (hi-hat, cymbal) — a light tingle: a 3 / 5 ms burst of 1 kHz pulses, narrower;</li>
 * <li><b>the melody</b> ({@link #FEEL_FULL}) — between the hits, while the music sounds: single pulses, 4–8 a second
 * (faster when the sound is brighter), as wide as the music is loud.</li>
 * </ul>
 * The music's dynamics are the pulse width (60–250 µs): a quiet intro is felt light, the drop strong; the pad's
 * strength (the trainer's − / +) stays the overall level. Every Hz divides 1000, so each block lasts whole
 * milliseconds and the file's clock is the song's clock exactly. Limits (docs/xems-safety-limits.md): ≤ 250 µs at
 * every rate (≤ 300 from 100 Hz), a fused stretch lasts ≤ 80 ms, the rest is ≤ 8 Hz.
 * Size: the vendor's own files reach 12.8 KB / 2 896 blocks / 501 blocks a section, so a song stays under
 * {@link #MAX_BYTES} and {@link #SECTION_BLOCKS}: repeated bars become sections with R; when it still would not fit,
 * the melody slows, then goes, then the weakest hits go (hi-hats first) — {@link Result#coarse}.
 */
public final class BluetensMusic {
    public static final int WINDOW_MS = 20;
    /** Before the music: 2 light ticks a second while the strength comes up (the audio starts after it). */
    public static final int LEAD_MS = 3000;
    public static final int FEEL_BEATS = 0, FEEL_FULL = 1;
    public static final int KIND_BASS = 0, KIND_MID = 1, KIND_HIGH = 2, KIND_MELODY = 3, KIND_LEAD = 4;
    public static final int PW_MIN = 60, PW_MAX = 250;
    public static final int MAX_BYTES = 12000;
    public static final int SECTION_BLOCKS = 300;
    /** A gap longer than this gets a faint tick (a block's pause stays small). */
    static final int MAX_GAP_MS = 20000;
    static final int FAINT_PW = 20;

    /** One hit in the muscle. */
    public static final class Hit {
        public int startMs;
        public int kind;
        public int hz;
        public int pulses;
        public int pw;
        /** 0..1 how strong the music was there (for the picture). */
        public float level;

        public int ms() {
            return pulses * 1000 / hz;
        }
    }

    public static final class Result {
        public BluetensLok lok;
        public String text;
        public final List<Hit> hits = new ArrayList<Hit>();
        /** Song length (without the lead-in), ms. */
        public int musicMs;
        /** Whole program, ms (lead-in + song). */
        public int totalMs;
        public int bass, mid, high, melody;
        /** Hits a minute (bass + mid + high) — the song's pulse. */
        public int perMinute;
        /** 0 = full detail; 1..3 = made coarser to fit the pad. */
        public int coarse;
    }

    private BluetensMusic() {}

    /**
     * @param loud   loudness per 20 ms, 0..1 (already through the music engine's dB mapping)
     * @param rhythm onset curve per 20 ms, 0..1 (held + decaying, as {@code MusicPlayerEngine} builds it)
     * @param tone   0 bass … 1 treble per 20 ms (stretched over the track's own range)
     */
    public static Result build(float[] loud, float[] rhythm, float[] tone, int n, int feel) {
        Result r = null;
        for (int coarse = 0; coarse <= 3; coarse++) {
            r = render(loud, rhythm, tone, n, feel, coarse, 0f);
            if (r.text.length() <= MAX_BYTES) {
                return r;
            }
        }
        // still too big (a long, dense song): the weakest hits go first, until it fits
        float floor = 0f;
        for (int k = 0; k < 12 && r.text.length() > MAX_BYTES; k++) {
            floor = cut(r, 1f - 0.9f * MAX_BYTES / r.text.length());
            r = render(loud, rhythm, tone, n, feel, 3, floor);
            r.coarse = 4;
        }
        return r;
    }

    /** The level under which the given share of this result's hits lies. */
    static float cut(Result r, float share) {
        List<Float> lv = new ArrayList<Float>();
        for (Hit h : r.hits) {
            if (h.kind <= KIND_HIGH) {
                lv.add(weight(h));
            }
        }
        if (lv.isEmpty()) {
            return 1f;
        }
        java.util.Collections.sort(lv);
        int i = Math.max(0, Math.min(lv.size() - 1, Math.round(share * lv.size())));
        return lv.get(i) + 1e-4f;
    }

    /** How much a hit matters when some must go: the high ones (hi-hats) first. */
    static float weight(Hit h) {
        return h.kind == KIND_HIGH ? h.level * 0.75f : h.level;
    }

    static Result render(float[] loud, float[] rhythm, float[] tone, int n, int feel, int coarse, float floor) {
        Result r = new Result();
        r.coarse = coarse;
        r.musicMs = n * WINDOW_MS;
        r.totalMs = LEAD_MS + r.musicMs;
        List<Hit> hits = r.hits;
        for (int t = 0; t < LEAD_MS; t += 500) {
            hits.add(hit(t, KIND_LEAD, 1000, 1, 100, 0.3f));
        }
        // ---- the hits of the music (onsets of the rhythm curve)
        float gate = coarse >= 3 ? 0.30f : 0.22f;
        int minGap = coarse >= 3 ? 140 : 90;
        List<Hit> beats = new ArrayList<Hit>();
        for (int i = 1; i < n; i++) {
            float s = rhythm[i];
            if (s < gate || s < rhythm[i - 1] + 0.08f || loud[i] < 0.03f) {
                continue;
            }
            if (i + 1 < n && rhythm[i + 1] > s) {
                s = rhythm[i + 1];                             // the peak may land one bucket later
            }
            int at = i * WINDOW_MS;
            Hit last = beats.isEmpty() ? null : beats.get(beats.size() - 1);
            if (last != null && at - last.startMs < minGap) {
                if (s > last.level) {                          // two onsets too close: keep the stronger
                    beats.set(beats.size() - 1, beat(at, s, loud[i], tone[i]));
                }
                continue;
            }
            beats.add(beat(at, s, loud[i], tone[i]));
        }
        int pwStep = coarse == 0 ? 30 : coarse == 1 ? 45 : 60;
        for (int k = beats.size() - 1; k >= 0; k--) {
            Hit h = beats.get(k);
            if (floor > 0f && weight(h) < floor) {
                beats.remove(k);
            } else {
                h.pw = quant(h.pw, pwStep);
            }
        }
        // ---- the melody between the hits
        List<Hit> melody = new ArrayList<Hit>();
        if (feel == FEEL_FULL && coarse < 2) {             // the hits matter more than the melody
            int step = coarse == 1 ? 3 : 2;                              // width steps of 40 / 60 µs
            int next = 0;
            int bi = 0;
            for (int i = 0; i < n; i++) {
                int at = i * WINDOW_MS;
                if (at < next) {
                    continue;
                }
                float l = avg(loud, i, 10, n);
                if (l < 0.18f) {
                    next = at + WINDOW_MS;
                    continue;
                }
                while (bi < beats.size() && beats.get(bi).startMs + beats.get(bi).ms() + 90 <= at) {
                    bi++;
                }
                boolean near = bi < beats.size() && beats.get(bi).startMs < at + 70;
                if (near) {
                    next = at + WINDOW_MS;
                    continue;
                }
                float tn = avg(tone, i, 10, n);
                int period = coarse >= 1 ? 240 : tn > 0.66f ? 120 : tn > 0.33f ? 160 : 240;
                int pw = quant(PW_MIN + (int) ((PW_MAX - PW_MIN) * 0.55f * l), 20 * step);
                melody.add(hit(at, KIND_MELODY, 1000, 1, pw, l * 0.55f));
                next = at + period;
            }
        }
        // ---- merge in time order, each hit ends before the next one starts
        int bi = 0;
        int mi = 0;
        while (bi < beats.size() || mi < melody.size()) {
            Hit h = mi >= melody.size() || (bi < beats.size() && beats.get(bi).startMs <= melody.get(mi).startMs)
                    ? beats.get(bi++) : melody.get(mi++);
            h.startMs += LEAD_MS;
            hits.add(h);
        }
        for (int i = LEAD_MS / 500; i < hits.size(); i++) {
            Hit h = hits.get(i);
            int end = i + 1 < hits.size() ? hits.get(i + 1).startMs - LEAD_MS : r.musicMs;
            h.startMs -= LEAD_MS;
            fit(h, end - h.startMs);
            h.startMs += LEAD_MS;
            if (h.kind == KIND_BASS) {
                r.bass++;
            } else if (h.kind == KIND_MID) {
                r.mid++;
            } else if (h.kind == KIND_HIGH) {
                r.high++;
            } else if (h.kind == KIND_MELODY) {
                r.melody++;
            }
        }
        r.perMinute = r.musicMs > 0 ? (int) ((r.bass + r.mid + r.high) * 60000L / r.musicMs) : 0;
        r.lok = lok(hits, r.totalMs);
        r.text = r.lok.build();
        return r;
    }

    static Hit beat(int at, float s, float l, float t) {
        float body = Math.min(1f, 0.65f * s + 0.35f * l);
        int pw = quant(PW_MIN + (int) ((PW_MAX - PW_MIN) * (float) Math.pow(body, 0.8)), 10);
        boolean strong = s >= 0.55f;                          // two lengths per kind: fewer changes, a smaller file
        if (t < 0.38f) {
            return hit(at, KIND_BASS, 50, strong ? 3 : 2, pw, body);
        }
        if (t < 0.70f) {
            return hit(at, KIND_MID, 100, strong ? 5 : 3, pw, body);
        }
        return hit(at, KIND_HIGH, 1000, strong ? 5 : 3, Math.max(PW_MIN, pw * 4 / 5), body);
    }

    /** Shorten a hit so it ends at least 10 ms before {@code room} runs out (never below one pulse). */
    static void fit(Hit h, int room) {
        int per = 1000 / h.hz;
        int max = Math.max(1, (room - 10) / per);
        if (h.pulses > max) {
            h.pulses = max;
        }
    }

    static Hit hit(int at, int kind, int hz, int pulses, int pw, float level) {
        Hit h = new Hit();
        h.startMs = at;
        h.kind = kind;
        h.hz = hz;
        h.pulses = pulses;
        h.pw = Math.max(1, Math.min(PW_MAX, pw));
        h.level = level;
        return h;
    }

    static int quant(int v, int step) {
        return Math.max(PW_MIN, Math.min(PW_MAX, Math.round(v / (float) step) * step));
    }

    static float avg(float[] a, int i, int half, int n) {
        float s = 0f;
        int k = 0;
        for (int j = Math.max(0, i - half); j <= Math.min(n - 1, i + half); j++) {
            s += a[j];
            k++;
        }
        return k > 0 ? s / k : 0f;
    }

    /**
     * Hits → blocks (each block: its pulses, then the pause to the next hit). Equal neighbours merge into a block's R;
     * a run of blocks that repeats (a bar of the song) becomes a section with R — music loops, so this is the big
     * saving. At most {@link #MAX_SECTIONS} sections (the vendor's files have up to 45).
     */
    static BluetensLok lok(List<Hit> hits, int totalMs) {
        BluetensLok lok = new BluetensLok();
        List<Hit> all = new ArrayList<Hit>();
        // long silences: a faint tick every MAX_GAP_MS so no pause gets huge
        for (int i = 0; i < hits.size(); i++) {
            Hit h = hits.get(i);
            all.add(h);
            int end = h.startMs + h.ms();
            int next = i + 1 < hits.size() ? hits.get(i + 1).startMs : totalMs;
            for (int t = end + MAX_GAP_MS; t + 1 < next; t += MAX_GAP_MS) {
                all.add(hit(t, KIND_LEAD, 1000, 1, FAINT_PW, 0f));
            }
        }
        int m = all.size();
        long[] key = new long[m];
        int[] pause = new int[m];
        for (int i = 0; i < m; i++) {
            Hit h = all.get(i);
            int next = i + 1 < m ? all.get(i + 1).startMs : totalMs;
            pause[i] = Math.max(0, next - h.startMs - h.ms());
            key[i] = (((long) h.hz * 64 + h.pulses) * 512 + h.pw) * 65536L + pause[i];
        }
        BluetensLok.Section sec = null;
        int i = 0;
        while (i < m) {
            int bestL = 0;
            int bestK = 0;
            int bestSave = 0;
            if (lok.sections.size() < MAX_SECTIONS - 2) {
                for (int len = 2; len <= MAX_UNIT && i + 2 * len <= m; len++) {
                    int k = 1;
                    while (i + (k + 1) * len <= m && same(key, i, i + k * len, len)) {
                        k++;
                    }
                    int save = (k - 1) * len;
                    if (k >= 2 && save > bestSave) {
                        bestSave = save;
                        bestL = len;
                        bestK = k;
                    }
                }
            }
            if (bestSave >= MIN_SAVE) {
                BluetensLok.Section loop = lok.section(bestK);
                add(loop, all, pause, i, bestL);
                sec = null;
                i += bestL * bestK;
                continue;
            }
            if (sec == null || sec.blocks.size() >= SECTION_BLOCKS) {
                sec = lok.section(1);
            }
            add(sec, all, pause, i, 1);
            i++;
        }
        return lok;
    }

    static final int MAX_SECTIONS = 60, MAX_UNIT = 48, MIN_SAVE = 12;

    static boolean same(long[] key, int a, int b, int len) {
        for (int j = 0; j < len; j++) {
            if (key[a + j] != key[b + j]) {
                return false;
            }
        }
        return true;
    }

    /** Blocks {@code from … from+len} into {@code sec}; a block equal to the one before only counts it up. */
    static void add(BluetensLok.Section sec, List<Hit> all, int[] pause, int from, int len) {
        for (int j = from; j < from + len; j++) {
            Hit h = all.get(j);
            BluetensLok.Block prev = sec.blocks.isEmpty() ? null : sec.blocks.get(sec.blocks.size() - 1);
            if (prev != null && prev.freq10 == h.hz * 10 && prev.cluster == h.pulses && prev.impulse == h.pw
                    && prev.interval == pause[j]) {
                prev.repeat++;
            } else {
                BluetensLok.block(sec, 1, pause[j], h.pw, h.hz * 10, h.pulses);
            }
        }
    }
}
