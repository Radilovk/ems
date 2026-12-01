package com.isaigu.gymapp.wearable.bluetens;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/**
 * Music → a Bluetens program (owner, 2026-12-01: "the most real feel of the music in the muscles — hearing the music
 * with the body"; "quiet sounds must still be felt, at their own frequency; loud ones louder, within reason").
 * Pure Java, no Android: the offline test drives it (scripts/bluetens/run.sh). docs/xems-bluetens.md § Music.
 *
 * <p>The pad has no live frequency / width command (only {@code >str}), so the song is <b>rendered into the
 * program</b> the pad plays on its own clock, from the music engine's pre-analysed 20 ms curves
 * ({@code MusicPlayerEngine}: level, rhythm onsets, tone bass … treble). Every hit is timed to the millisecond.
 *
 * <p><b>Level — a broadcast-style processor for the skin, not the ear.</b> Felt magnitude of electric stimulation
 * grows very steeply with charge (Stevens' exponent ≈ 3.5, against ≈ 0.3 for loudness), so a sound's 30–40 dB must
 * shrink to a narrow charge band between "just felt" and the person's limit, or quiet parts vanish and loud ones hurt:
 * <ol>
 * <li>per-song loudness normalisation (as ReplayGain): the song's own 95th percentile = 0 dB, so every song of a
 * playlist is felt alike;</li>
 * <li>slow AGC, 3 : 1 over ±1.5 s: a quiet verse comes up (up to +15 dB), a loud chorus down a little (−4 dB) —
 * the song's shape stays, its extremes do not;</li>
 * <li>the fast detail stays: a hit over the local level is felt over it (transient = punch);</li>
 * <li>felt dB → charge: width factor {@code 2^(dB/35)} — loudness doubles per +10 dB, and with the 3.5 exponent
 * the felt intensity doubles per ×1.22 charge, so −30 dB is 0.55 of the width (just above the threshold when the
 * trainer set the strength for the loud parts), 0 dB the full width. Below −45 dB: silence.</li>
 * </ol>
 * <b>Where and how deep — by the sound's frequency:</b>
 * <ul>
 * <li>bass hit (kick, bass note) — deep thump: 2 / 3 pulses at 50 Hz, wide (to 280 µs reaches the deep motor
 * fibres);</li>
 * <li>mid hit (snare, guitar, voice attack) — punch: 3 / 5 pulses at 100 Hz, to 230 µs;</li>
 * <li>high hit (hi-hat, cymbal) — light tingle near the surface: a 3 / 5 ms burst of 1 kHz, narrow (to 160 µs);</li>
 * <li>melody ({@link #FEEL_FULL}) — single pulses 4–8 a second between the hits, faster and narrower when the sound
 * is brighter, slower and wider when it is darker.</li>
 * </ul>
 * <b>Timing — the muscle is slow:</b> a twitch peaks 40–60 ms after its pulse, so the hits that contract a muscle
 * start before the sound ({@link #lead}); the tingle (sensory) is immediate. Limits (docs/xems-safety-limits.md):
 * every Hz divides 1000 (whole-ms blocks, file clock = song clock), ≤ 280 µs at 50 Hz, ≤ 230 from 100 Hz, ≤ 250 at
 * 1 kHz, a fused stretch ≤ 80 ms, ≤ 300 ms fused in any second; between the hits ≤ 8 Hz.
 * Size: the vendor's own files reach 12.8 KB / 2 896 blocks / 501 a section, so a song stays under
 * {@link #MAX_BYTES}: repeated bars become sections with R; when it still would not fit, the widths get coarser, the
 * melody slows, then goes, then the weakest hits go (hi-hats first) — {@link Result#coarse}.
 */
public final class BluetensMusic {
    public static final int WINDOW_MS = 20;
    /** First song only: 2 light ticks a second while the strength comes up (the audio starts after it). */
    public static final int LEAD_MS = 3000;
    public static final int FEEL_BEATS = 0, FEEL_FULL = 1;
    public static final int KIND_BASS = 0, KIND_MID = 1, KIND_HIGH = 2, KIND_MELODY = 3, KIND_LEAD = 4;
    public static final int PW_BASS = 280, PW_MID = 230, PW_HIGH = 160;
    public static final int PW_MIN = 40, PW_MAX = 280;
    public static final int MAX_BYTES = 12000;
    public static final int SECTION_BLOCKS = 300;
    /** Felt-level processor (see the class comment). */
    static final float GATE_DB = -45f, FLOOR_DB = -30f, AGC_RATIO = 3f, AGC_UP_DB = 15f, AGC_DOWN_DB = 4f,
            CHARGE_DB = 35f;
    static final int AGC_HALF = 75;
    /** At most this much fused stimulation (bass + mid hits) in any second. */
    static final int FUSED_PER_S = 300;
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
        /** 0..1 how strong it is felt (for the picture and for thinning). */
        public float level;

        public int ms() {
            return pulses * 1000 / hz;
        }
    }

    public static final class Result {
        public BluetensLok lok;
        public String text;
        public final List<Hit> hits = new ArrayList<Hit>();
        /** Song length, ms. */
        public int musicMs;
        /** Where the song starts in the file (lead-in or the short silence before it), ms. */
        public int songStartMs;
        /** Whole program, ms. */
        public int totalMs;
        public int bass, mid, high, melody;
        /** Hits a minute (bass + mid + high) — the song's pulse. */
        public int perMinute;
        /** 0 = full detail; 1..4 = made coarser to fit the pad. */
        public int coarse;
        /** The felt level per 20 ms (0 = silence, else 0.55..1), as the processor made it. */
        public float[] felt;
    }

    /** Where the song sits in its file: before it (lead-in / a short silence) and after it (the pad keeps going). */
    public static final class Frame {
        public int leadMs;
        public int preMs;
        public int tailMs;

        public Frame(int leadMs, int preMs, int tailMs) {
            this.leadMs = leadMs;
            this.preMs = preMs;
            this.tailMs = tailMs;
        }
    }

    /** A whole song / clip read once: felt level over all of it (one reference for all its parts) and its beat. */
    public static final class Song {
        public float[] felt, rhythm, tone;
        public int n;
        /** Null = no grid (hits stay on the 20 ms analysis grid). */
        public BluetensBeat beat;

        public int ms() {
            return n * WINDOW_MS;
        }
    }

    private BluetensMusic() {}

    public static Song analyse(float[] db, float[] rhythm, float[] tone, int n) {
        Song s = new Song();
        s.felt = felt(db, n);
        s.rhythm = rhythm;
        s.tone = tone;
        s.n = n;
        s.beat = BluetensBeat.track(rhythm, n);
        return s;
    }

    /** One song alone: the lead-in, then the song. */
    public static Result build(float[] db, float[] rhythm, float[] tone, int n, int feel) {
        return build(db, rhythm, tone, n, feel, new Frame(LEAD_MS, 0, 0));
    }

    /**
     * @param db     level per 20 ms in dB (any reference — the song's own 95th percentile becomes 0 dB); ≤ −90 = silent
     * @param rhythm onset curve per 20 ms, 0..1 (held + decaying, as {@code MusicPlayerEngine} builds it)
     * @param tone   0 bass … 1 treble per 20 ms (stretched over the track's own range)
     */
    public static Result build(float[] db, float[] rhythm, float[] tone, int n, int feel, Frame f) {
        Song s = analyse(db, rhythm, tone, n);
        return part(s, 0, s.ms(), feel, f);
    }

    /**
     * The program for {@code fromMs … toMs} of a song (a long clip goes in parts; a resume starts mid-way), framed by
     * {@code f}. Times in the result are the file's own (the part starts at {@link Result#songStartMs}).
     */
    public static Result part(Song s, int fromMs, int toMs, int feel, Frame f) {
        int b0 = Math.max(0, Math.min(s.n - 1, fromMs / WINDOW_MS));
        int b1 = Math.max(b0 + 1, Math.min(s.n, (toMs + WINDOW_MS - 1) / WINDOW_MS));
        Result r = null;
        for (int coarse = 0; coarse <= 3; coarse++) {
            r = render(s, b0, b1, feel, coarse, 0f, f);
            if (r.text.length() <= MAX_BYTES) {
                return r;
            }
        }
        // still too big (a long, dense part): the weakest hits go first, until it fits
        for (int k = 0; k < 12 && r.text.length() > MAX_BYTES; k++) {
            float floor = cut(r, 1f - 0.9f * MAX_BYTES / r.text.length());
            r = render(s, b0, b1, feel, 3, floor, f);
            r.coarse = 4;
        }
        return r;
    }

    // ------------------------------------------------------------------ the felt-level processor

    /** dB per bucket → felt charge factor (0 = silent, else 2^(F/35) in 0.55..1). */
    public static float[] felt(float[] db, int n) {
        float[] out = new float[n];
        float ref = percentile(db, n, 0.95f);
        if (ref <= -89f) {
            return out;                                        // all silent
        }
        double[] sum = new double[n + 1];
        int[] cnt = new int[n + 1];
        for (int i = 0; i < n; i++) {
            float d = db[i] - ref;
            boolean on = d >= GATE_DB;
            sum[i + 1] = sum[i] + (on ? d : 0);
            cnt[i + 1] = cnt[i] + (on ? 1 : 0);
        }
        for (int i = 0; i < n; i++) {
            float d = db[i] - ref;
            if (d < GATE_DB) {
                continue;
            }
            int a = Math.max(0, i - AGC_HALF);
            int b = Math.min(n, i + AGC_HALF + 1);
            int c = cnt[b] - cnt[a];
            float local = c > 0 ? (float) ((sum[b] - sum[a]) / c) : d;
            float g = -local * (1f - 1f / AGC_RATIO);
            g = Math.max(-AGC_DOWN_DB, Math.min(AGC_UP_DB, g));
            float fdb = Math.max(FLOOR_DB, Math.min(0f, d + g));
            out[i] = (float) Math.pow(2.0, fdb / CHARGE_DB);
        }
        return out;
    }

    /** The {@code p} percentile of the audible buckets (above −90 dB); −90 when none. */
    static float percentile(float[] db, int n, float p) {
        float[] s = new float[n];
        int k = 0;
        for (int i = 0; i < n; i++) {
            if (db[i] > -90f) {
                s[k++] = db[i];
            }
        }
        if (k == 0) {
            return -90f;
        }
        java.util.Arrays.sort(s, 0, k);
        return s[Math.min(k - 1, Math.round(p * (k - 1)))];
    }

    /** How early a hit starts against the sound: the muscle's contraction peaks 40–60 ms after the pulse. */
    public static int lead(int kind) {
        return kind == KIND_BASS ? 40 : kind == KIND_MID ? 30 : kind == KIND_MELODY ? 20 : 0;
    }

    // ------------------------------------------------------------------ rendering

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
        Collections.sort(lv);
        int i = Math.max(0, Math.min(lv.size() - 1, Math.round(share * lv.size())));
        return lv.get(i) + 1e-4f;
    }

    /** How much a hit matters when some must go: the high ones (hi-hats) first. */
    static float weight(Hit h) {
        return h.kind == KIND_HIGH ? h.level * 0.75f : h.level;
    }

    static Result render(Song song, int b0, int b1, int feel, int coarse, float floor, Frame f) {
        float[] felt = song.felt;
        float[] rhythm = song.rhythm;
        float[] tone = song.tone;
        int all = song.n;
        int base = b0 * WINDOW_MS;
        Result r = new Result();
        r.coarse = coarse;
        r.felt = felt;
        r.musicMs = (b1 - b0) * WINDOW_MS;
        r.songStartMs = f.leadMs + f.preMs;
        r.totalMs = r.songStartMs + r.musicMs + f.tailMs;
        int at0 = r.songStartMs;
        List<Hit> hits = r.hits;
        for (int t = 0; t < f.leadMs; t += 500) {
            hits.add(hit(t, KIND_LEAD, 1000, 1, 100, 0.3f));
        }
        // ---- the hits of the music (onsets of the rhythm curve)
        float gate = coarse >= 3 ? 0.30f : 0.22f;
        int minGap = coarse >= 3 ? 140 : 90;
        int pwStep = coarse == 0 ? 10 : coarse == 1 ? 20 : 30;
        List<Hit> beats = new ArrayList<Hit>();
        for (int i = Math.max(1, b0); i < b1; i++) {
            float s = rhythm[i];
            if (s < gate || s < rhythm[i - 1] + 0.08f || felt[i] <= 0f) {
                continue;
            }
            if (i + 1 < all && rhythm[i + 1] > s) {
                s = rhythm[i + 1];                             // the peak may land one bucket later
            }
            // on the song's own grid (the nearest 16th of its beat) when it has a steady one
            int abs = song.beat != null ? song.beat.snap(i * WINDOW_MS) : i * WINDOW_MS;
            int at = Math.max(0, Math.min(r.musicMs - 1, abs - base));
            Hit last = beats.isEmpty() ? null : beats.get(beats.size() - 1);
            if (last != null && at - last.startMs < minGap) {
                if (s > last.level) {                          // two onsets too close: keep the stronger
                    beats.set(beats.size() - 1, beat(at, s, felt[i], tone[i], pwStep));
                }
                continue;
            }
            beats.add(beat(at, s, felt[i], tone[i], pwStep));
        }
        // ---- fatigue: at most FUSED_PER_S ms of fused hits in any second (the later one gives way)
        List<Hit> kept = new ArrayList<Hit>();
        for (Hit h : beats) {
            if (floor > 0f && weight(h) < floor) {
                continue;
            }
            if (h.kind != KIND_HIGH) {
                int fused = h.ms();
                for (int k = kept.size() - 1; k >= 0 && kept.get(k).startMs > h.startMs - 1000; k--) {
                    if (kept.get(k).kind != KIND_HIGH) {
                        fused += kept.get(k).ms();
                    }
                }
                if (fused > FUSED_PER_S) {
                    continue;
                }
            }
            kept.add(h);
        }
        beats = kept;
        // ---- the melody between the hits
        List<Hit> melody = new ArrayList<Hit>();
        if (feel == FEEL_FULL && coarse < 2) {             // the hits matter more than the melody
            int step = coarse == 1 ? 40 : 30;
            int next = 0;
            int bi = 0;
            for (int i = b0; i < b1; i++) {
                int at = (i - b0) * WINDOW_MS;
                if (at < next) {
                    continue;
                }
                float l = avg(felt, i, 10, all);
                if (l < 0.45f) {                               // mostly silence around: no melody
                    next = at + WINDOW_MS;
                    continue;
                }
                while (bi < beats.size() && beats.get(bi).startMs + beats.get(bi).ms() + 90 <= at) {
                    bi++;
                }
                if (bi < beats.size() && beats.get(bi).startMs < at + 70) {
                    next = at + WINDOW_MS;
                    continue;
                }
                float tn = avg(tone, i, 10, all);
                int period = coarse >= 1 ? 240 : tn > 0.66f ? 120 : tn > 0.33f ? 160 : 240;
                int pw = quant((int) ((180 - 80 * tn) * l), step);
                melody.add(hit(at, KIND_MELODY, 1000, 1, pw, l * 0.6f));
                next = at + period;
            }
        }
        // ---- into the file's time (with the muscle's lead), in order, each ends before the next starts
        List<Hit> music = new ArrayList<Hit>(beats);
        music.addAll(melody);
        for (Hit h : music) {
            h.startMs = Math.max(at0 - f.preMs, at0 + h.startMs - lead(h.kind));
        }
        Collections.sort(music, new ByStart());
        if (hits.isEmpty() && (music.isEmpty() || music.get(0).startMs > 0)) {
            hits.add(hit(0, KIND_LEAD, 1000, 1, FAINT_PW, 0f));          // a file starts with a pulse
        }
        int lastStart = hits.isEmpty() ? -1 : hits.get(hits.size() - 1).startMs;
        for (Hit h : music) {
            if (h.startMs <= lastStart) {
                continue;                                      // the lead pushed it onto the one before
            }
            hits.add(h);
            lastStart = h.startMs;
        }
        for (int i = 0; i < hits.size(); i++) {
            Hit h = hits.get(i);
            int end = i + 1 < hits.size() ? hits.get(i + 1).startMs : r.totalMs;
            fit(h, end - h.startMs);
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

    static Hit beat(int at, float s, float q, float t, int pwStep) {
        float punch = 0.82f + 0.18f * s;                      // over the local level: the transient
        boolean strong = s >= 0.55f;                          // two lengths per kind: fewer changes, a smaller file
        if (t < 0.38f) {
            return hit(at, KIND_BASS, 50, strong ? 3 : 2, quant((int) (PW_BASS * q * punch), pwStep), q * punch);
        }
        if (t < 0.70f) {
            return hit(at, KIND_MID, 100, strong ? 5 : 3, quant((int) (PW_MID * q * punch), pwStep), q * punch);
        }
        return hit(at, KIND_HIGH, 1000, strong ? 5 : 3, quant((int) (PW_HIGH * q * punch), pwStep), q * punch);
    }

    static final class ByStart implements Comparator<Hit> {
        @Override
        public int compare(Hit a, Hit b) {
            return a.startMs < b.startMs ? -1 : a.startMs > b.startMs ? 1 : 0;
        }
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

    // ------------------------------------------------------------------ the file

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
