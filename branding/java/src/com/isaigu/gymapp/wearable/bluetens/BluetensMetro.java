package com.isaigu.gymapp.wearable.bluetens;

/**
 * "Ритъм" as a metronome (owner, 2026-12-02: "no sync with the music — the approach is wrong"; "a fixed beat, 140 or
 * 150 BPM, corrected in real time — a low background rhythm, and on the beat stronger, higher hits"). Pure Java — the
 * offline test drives it.
 *
 * <p><b>The pad keeps the beat, the music follows it.</b> Strength over BLE ({@code >str}) answers in 70–100 ms, one at
 * a time — no beat survives that. So the pad gets one small program: a hit (50 Hz, wide) on every beat and, between,
 * light taps on the 16ths (the background, 6–11 Hz) — played by the pad's own crystal, to the millisecond, started
 * once. The tablet then holds the <b>music</b> on the pad's grid: it plays the song 0.9…1.1× (pitch kept) so the
 * song's beat lands on the pad's — the DJ's beat-matching. {@code >str} moves only slowly (loud / quiet parts).
 *
 * <ul>
 * <li>{@link #program}: the beat loop; a whole number of ms per beat ({@link #beatMs}).</li>
 * <li>{@link Clock}: where the pad's beat is on the tablet's clock — first from the {@code >ssta} round trip, then
 * from the pad's {@code >stat} tick: each answer bounds the moment its second turned, the bounds narrow to a few ms.
 * If the tick does not count from the start, the round trip stays.</li>
 * <li>{@link Lock}: the phase between the beat heard and the beat felt, and the music's speed that closes it.</li>
 * </ul>
 */
public final class BluetensMetro {
    public static final String FILE = "XKT";
    /** The tempi offered (0 = the first song's own). */
    public static final int[] TEMPI = {0, 130, 140, 150, 160};
    /** The hit: 4 pulses of 50 Hz = 80 ms (≤ 80 ms fused, ≤ 280 µs at 50 Hz — docs/xems-bluetens.md limits). */
    static final int HIT_HZ10 = 500, HIT_PULSES = 4, HIT_US = 280;
    /** A background tap: one narrow pulse. */
    static final int TAP_US = 110;
    /** Beats in the file: about an hour at 140. */
    static final int REPEAT = 9000;
    /** A contraction peaks ~40 ms after its pulse: the pulse goes that much before the beat heard. */
    public static final int BODY_LEAD_MS = 40;
    /** Music speed: base ± correction, never outside. */
    static final float SPEED_MIN = 0.88f, SPEED_MAX = 1.12f, CORR_MAX = 0.05f;
    /** A phase error closes over about this long (ms): fast enough to follow, slow enough not to be heard. */
    static final float CLOSE_MS = 1500f;

    private BluetensMetro() {}

    public static int beatMs(float bpm) {
        return Math.max(250, Math.min(1000, Math.round(60000f / Math.max(60f, bpm))));
    }

    /** The tempo the pad plays: chosen, or the song's own (rounded to whole ms a beat). */
    public static int padBeatMs(int chosenBpm, BluetensBeat songBeat) {
        if (chosenBpm > 0) {
            return beatMs(chosenBpm);
        }
        if (songBeat != null && songBeat.steady()) {
            float b = songBeat.bpm;
            while (b < 100f) {
                b *= 2f;
            }
            while (b > 180f) {
                b /= 2f;
            }
            return beatMs(b);
        }
        return beatMs(140f);
    }

    /** The beat loop: hit, then 3 taps on the 16ths ({@code taps} false = silence there). */
    public static BluetensLok program(int beatMs, boolean taps) {
        BluetensLok l = new BluetensLok();
        BluetensLok.Section s = l.section(REPEAT);
        int sub = beatMs / 4;
        int rem = beatMs - 4 * sub;
        int hit = HIT_PULSES * 10000 / HIT_HZ10;             // 80 ms
        if (!taps) {
            BluetensLok.block(s, 1, beatMs - hit, HIT_US, HIT_HZ10, HIT_PULSES);
            return l;
        }
        BluetensLok.block(s, 1, sub - hit, HIT_US, HIT_HZ10, HIT_PULSES);
        BluetensLok.block(s, 2, sub - 1, TAP_US, 10000, 1);   // 1 ms pulse + the rest of the 16th
        BluetensLok.block(s, 1, sub - 1 + rem, TAP_US, 10000, 1);
        return l;
    }

    /** One beat's length as the pad will play the file (ms) — must be {@code beatMs}. */
    public static double loopMs(BluetensLok l) {
        BluetensLok.Section s = l.sections.get(0);
        return s.ms() / s.repeat;
    }

    // ------------------------------------------------------------------ the pad's clock

    /**
     * Where beat 0 of the pad is on the tablet's clock (ms). {@code >ssta}: the pad starts about half a round trip after
     * it is sent. {@code >stat}: "tick=k" answered between send and reply says the pad's k-th second has begun and the
     * (k+1)-th not — so the start lies in {@code (sent − (k+1)·1000, got − k·1000]}. The newest ~40 s of bounds are
     * intersected (the clocks may drift a little); a contradiction drops the oldest.
     */
    public static final class Clock {
        public long ssta = Long.MIN_VALUE;
        public int sstaRtt;
        final long[] lo = new long[64], hi = new long[64], at = new long[64];
        int n;
        public int edges;
        int lastTick = -1;
        /** The tick did not count from our start: only the round trip is used. */
        public boolean tickForeign;
        static final long KEEP_MS = 40000;

        public void started(long sentMs, long gotMs) {
            ssta = sentMs + (gotMs - sentMs) / 2;
            sstaRtt = (int) (gotMs - sentMs);
            n = 0;
            edges = 0;
            lastTick = -1;
            tickForeign = false;
        }

        public void stat(long sentMs, long gotMs, double tickS, boolean fraction) {
            if (ssta == Long.MIN_VALUE || tickS < 0) {
                return;
            }
            double res = fraction ? 1.0 : 1000.0;
            long l = (long) Math.floor(sentMs - tickS * 1000 - res);
            long h = (long) Math.ceil(gotMs - tickS * 1000);
            int k = (int) Math.floor(tickS);
            if (k != lastTick) {
                edges++;
                lastTick = k;
            }
            if (n == lo.length) {
                drop();
            }
            lo[n] = l;
            hi[n] = h;
            at[n] = gotMs;
            n++;
            while (n > 1 && (at[0] < gotMs - KEEP_MS || maxLo() > minHi())) {
                drop();
            }
            // a tick that counts from boot (or anything but our start) never fits the round trip
            if (edges >= 6 && width() < 300 && Math.abs(mid() - ssta) > Math.max(250, sstaRtt + 150)) {
                tickForeign = true;
            }
        }

        void drop() {
            System.arraycopy(lo, 1, lo, 0, n - 1);
            System.arraycopy(hi, 1, hi, 0, n - 1);
            System.arraycopy(at, 1, at, 0, n - 1);
            n--;
        }

        long maxLo() {
            long m = Long.MIN_VALUE;
            for (int i = 0; i < n; i++) {
                m = Math.max(m, lo[i]);
            }
            return m;
        }

        long minHi() {
            long m = Long.MAX_VALUE;
            for (int i = 0; i < n; i++) {
                m = Math.min(m, hi[i]);
            }
            return m;
        }

        /** How wide the tick's bounds still are (ms); large = not yet known. */
        public int width() {
            return n == 0 ? Integer.MAX_VALUE : (int) Math.min(Integer.MAX_VALUE, minHi() - maxLo());
        }

        long mid() {
            return maxLo() + (minHi() - maxLo()) / 2;
        }

        /** The tick is used once it is clearly narrower than the round trip's own doubt. */
        public boolean fromTick() {
            return !tickForeign && n > 0 && edges >= 3 && width() < sstaRtt - 20;
        }

        public boolean known() {
            return ssta != Long.MIN_VALUE;
        }

        /** Beat 0 of the pad, tablet ms. */
        public long t0() {
            return fromTick() ? mid() : ssta;
        }

        /** The tick's start less the round trip's (ms): how far the >ssta guess was — for the log. */
        public int tickVsSsta() {
            return n == 0 ? 0 : (int) (mid() - ssta);
        }

        /** ± how sure (ms). */
        public int doubt() {
            return fromTick() ? width() / 2 : sstaRtt / 2;
        }
    }

    // ------------------------------------------------------------------ the music on the pad's grid

    /**
     * The song's beats for a pad of {@code padMs} a beat: the song's own beats, halved or doubled so the two tempi
     * are nearest (a 70 BPM song on a 140 pad: every half beat). {@code null} = no steady beat.
     */
    public static float[] grid(BluetensBeat b, int padMs) {
        if (b == null || !b.steady() || b.count < 2) {
            return null;
        }
        float songMs = 60000f / b.bpm;
        float ratio = songMs / padMs;
        if (ratio > 1.45f) {                                 // slow song: its half beats
            float[] g = new float[b.count * 2 - 1];
            for (int i = 0; i < b.count - 1; i++) {
                g[2 * i] = b.beats[i];
                g[2 * i + 1] = (b.beats[i] + b.beats[i + 1]) / 2f;
            }
            g[g.length - 1] = b.beats[b.count - 1];
            return g;
        }
        if (ratio < 0.7f) {                                  // fast song: every other beat
            float[] g = new float[(b.count + 1) / 2];
            for (int i = 0; i < g.length; i++) {
                g[i] = b.beats[2 * i];
            }
            return g;
        }
        return java.util.Arrays.copyOf(b.beats, b.count);
    }

    /** Index of the last grid beat at or before {@code ms} (−1 before the first). */
    static int before(float[] g, float ms) {
        int lo = -1, hi = g.length;
        while (hi - lo > 1) {
            int mid = (lo + hi) >>> 1;
            if (g[mid] <= ms) {
                lo = mid;
            } else {
                hi = mid;
            }
        }
        return lo;
    }

    /** Wrap {@code x} into (−p/2, p/2]. */
    static float wrap(float x, float p) {
        float r = x % p;
        if (r > p / 2) {
            r -= p;
        } else if (r <= -p / 2) {
            r += p;
        }
        return r;
    }

    /**
     * The music held on the pad's beat. {@link #update} each step with where the song is heard now; it gives the
     * speed to play at. {@code error} = heard beat − felt beat (ms, + = music late), smoothed.
     */
    public static final class Lock {
        public float speed = 1f;
        /** The local song ms per pad beat ÷ pad beat: what speed would hold the tempi equal. */
        public float base = 1f;
        public float error;
        public float rawError;
        public boolean locked;
        boolean have;

        public void reset() {
            have = false;
            locked = false;
            error = 0f;
        }

        /**
         * @param now    tablet ms
         * @param heard  song ms heard now (the media position less the sound's delay)
         * @param g      the song's grid ({@link #grid}); null = no beat: speed 1
         * @param t0     pad beat 0 (tablet ms), already moved by the body's lead
         * @param padMs  pad ms a beat
         */
        public float update(long now, float heard, float[] g, long t0, int padMs) {
            if (g == null || g.length < 2) {
                reset();
                speed = 1f;
                base = 1f;
                return speed;
            }
            int i = before(g, heard);
            if (i < 0 || i >= g.length - 1) {                 // before the first beat / after the last: keep the tempo
                int a = Math.max(0, Math.min(g.length - 2, i));
                base = clampf((g[a + 1] - g[a]) / padMs, SPEED_MIN, SPEED_MAX);
                speed = base;
                have = false;
                locked = false;
                return speed;
            }
            float songBeat = g[i + 1] - g[i];
            // the tempo over up to 8 beats around here: one beat's own wobble is not the song's tempo
            int a = Math.max(0, i - 4), b = Math.min(g.length - 1, i + 4);
            base = clampf((g[b] - g[a]) / (b - a) / padMs, SPEED_MIN, SPEED_MAX);
            // the nearest song beat, on the tablet's clock (song ms → tablet ms at the current speed)
            float frac = (heard - g[i]) / songBeat;
            float heardBeatAt = frac < 0.5f ? now - (heard - g[i]) / speed : now + (g[i + 1] - heard) / speed;
            float e = wrap(heardBeatAt - t0, padMs);
            rawError = e;
            if (!have) {
                error = e;
                have = true;
            } else {
                float d = wrap(e - error, padMs);
                error = wrap(error + 0.25f * d, padMs);
            }
            locked = Math.abs(error) < 25f;
            float corr = clampf(error / CLOSE_MS, -CORR_MAX, CORR_MAX);  // late (+) → faster
            speed = clampf(base * (1f + corr), SPEED_MIN, SPEED_MAX);
            return speed;
        }
    }

    static float clampf(float v, float a, float b) {
        return Math.max(a, Math.min(b, v));
    }

    /**
     * The strength under the person's maximum from how loud the music is about now (the felt level, 0..100): a loud
     * part at the maximum, a quiet one at about half — never 0 while the music plays (the beat goes on).
     */
    public static int strength(int level, int max) {
        if (max <= 1) {
            return 1;
        }
        float f = 0.55f + 0.45f * Math.min(1f, level / 70f);
        return Math.max(1, Math.min(max, Math.round(max * f)));
    }
}
