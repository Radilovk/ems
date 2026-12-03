package com.isaigu.gymapp.wearable.bluetens;

/**
 * "Ритъм" played live — since 1.1.616-ai only its level map is used (the music is in {@link BluetensSegments} files) (owner, 2026-12-02: "terrible sync — the pad reloads a file every time"; then "no manual sync —
 * it must correct itself all the time, precisely, in real time"; "not one frequency for the whole rhythm"). Pure Java —
 * the offline test drives it.
 *
 * <p>The pad has no live frequency / width command, but it answers a strength ({@code >str}) in ~70–100 ms and starts a
 * stored program ({@code >ssta}) as fast (owner's Duo log). So four small programs stay on the pad — one per
 * <b>sensation</b> ({@link #KINDS}): a deep thump (50 Hz, wide), a punch (100 Hz), a tingle (1 kHz bursts, narrow) and
 * the melody (taps, 8 Hz) — uploaded once. While the music plays, the map tells ahead what comes: in the quiet before a
 * hit the pad is switched to that hit's program, and at the hit the strength goes up, by its felt level, under the
 * person's maximum. Nothing is uploaded during a session; the timing is read every 20 ms from the media's own clock.
 *
 * <p>{@link #drive} → per {@link #STEP_MS}: a level 0..100 and the sensation. A bass / mid hit holds 80 ms, a high one
 * 40 ms; the melody (whole music) is faint; between hits 0 (strength 1 — nearly nothing). Fatigue: at most 400 ms of
 * strong level in any second.
 */
public final class BluetensLive {
    public static final int STEP_MS = 20;
    public static final int K_BASS = 0, K_MID = 1, K_HIGH = 2, K_MELODY = 3;
    public static final String[] KINDS = {"XKB", "XKM", "XKH", "XKL"};
    static final int HOLD_STRONG_MS = 80, HOLD_HIGH_MS = 40;
    /** Below this no hit sounds (the melody at most): the pad may switch its sensation then. */
    public static final int QUIET = 40;
    /** A main hit (bass / punch) at full strength: the switches are planned around these. */
    public static final int STRONG = 60;

    private BluetensLive() {}

    /** The program of one sensation: continuous, an hour long, a few dozen bytes. */
    public static BluetensLok program(int kind) {
        BluetensLok l = new BluetensLok();
        BluetensLok.Section s = l.section(3600);
        switch (kind) {
            case K_BASS:                                       // a deep thump: 50 Hz, wide — the deep motor fibres
                BluetensLok.block(s, 1, 0, 250, 500, 50);
                break;
            case K_MID:                                        // a punch: 100 Hz
                BluetensLok.block(s, 1, 0, 200, 1000, 100);
                break;
            case K_HIGH:                                       // a tingle: 5 ms of 1 kHz, 25 a second, narrow
                BluetensLok.block(s, 25, 35, 150, 10000, 5);
                break;
            default:                                           // the melody: single taps, 8 a second
                BluetensLok.block(s, 8, 124, 180, 10000, 1);
                break;
        }
        return l;
    }

    /** What the pads get: per {@link #STEP_MS} a level (0..100) and a sensation ({@code K_*}). */
    public static final class Drive {
        public byte[] level;
        public byte[] kind;
        public int n;
    }

    public static Drive drive(BluetensMusic.Result r, int feel) {
        int n = Math.max(1, (r.musicMs + STEP_MS - 1) / STEP_MS);
        int[] lv = new int[n];
        int[] kd = new int[n];
        for (int i = 0; i < n; i++) {
            kd[i] = -1;
        }
        // the melody first (faint, underneath), then the hits over it
        for (int pass = 0; pass < 2; pass++) {
            for (BluetensMusic.Hit h : r.hits) {
                if (h.kind == BluetensMusic.KIND_LEAD || (h.kind == BluetensMusic.KIND_MELODY) != (pass == 0)) {
                    continue;
                }
                int t = h.startMs - r.songStartMs + BluetensMusic.lead(h.kind);   // the sound's own time
                int w0 = t / STEP_MS;
                float l = Math.max(0f, Math.min(1f, h.level));
                int v, k, hold;
                if (h.kind == BluetensMusic.KIND_BASS) {
                    v = Math.round(100 * l);
                    k = K_BASS;
                    hold = HOLD_STRONG_MS;
                } else if (h.kind == BluetensMusic.KIND_MID) {
                    v = Math.round(100 * l);
                    k = K_MID;
                    hold = HOLD_STRONG_MS;
                } else if (h.kind == BluetensMusic.KIND_HIGH) {
                    v = Math.round(70 * l);
                    k = K_HIGH;
                    hold = HOLD_HIGH_MS;
                } else {
                    if (feel != BluetensMusic.FEEL_FULL) {
                        continue;
                    }
                    v = Math.round(35 * l);
                    k = K_MELODY;
                    hold = 100;
                }
                for (int w = Math.max(0, w0); w < Math.min(n, w0 + hold / STEP_MS); w++) {
                    if (v > lv[w]) {
                        lv[w] = v;
                        kd[w] = k;
                    }
                }
            }
        }
        // fatigue: strong (≥ 60) at most 400 ms in any second
        int per = 1000 / STEP_MS;
        int cap = 400 / STEP_MS;
        int strong = 0;
        for (int w = 0; w < n; w++) {
            if (w >= per && lv[w - per] >= 60) {
                strong--;
            }
            if (lv[w] >= 60) {
                if (strong >= cap) {
                    lv[w] = 40;
                } else {
                    strong++;
                }
            }
        }
        Drive d = new Drive();
        d.n = n;
        d.level = new byte[n];
        d.kind = new byte[n];
        int last = K_BASS;
        for (int i = 0; i < n; i++) {
            d.level[i] = (byte) lv[i];
            if (kd[i] >= 0) {
                last = kd[i];
            }
            d.kind[i] = (byte) (kd[i] >= 0 ? kd[i] : last);
        }
        return d;
    }

    public static int level(Drive d, int ms) {
        if (d == null || ms < 0) {
            return 0;
        }
        int w = ms / STEP_MS;
        return w < d.n ? d.level[w] : 0;
    }

    /**
     * The next hit after {@code ms} within {@code aheadMs}: {start ms, sensation}, or null. A switch of program goes
     * into the quiet before it.
     */
    public static int[] nextHit(Drive d, int ms, int aheadMs) {
        if (d == null) {
            return null;
        }
        int w = Math.max(0, ms / STEP_MS);
        if (w < d.n && d.level[w] >= STRONG) {
            return null;                                       // inside a hit: never switch through it
        }
        int end = Math.min(d.n, w + aheadMs / STEP_MS);
        int high = -1;
        boolean quiet = true;
        for (int i = w + 1; i < end; i++) {
            if (d.level[i] >= STRONG && d.kind[i] != K_HIGH) {
                return quiet || i > w + 1 ? new int[] {i * STEP_MS, d.kind[i]} : null;   // the next main hit decides
            }
            if (high < 0 && d.level[i] >= QUIET && d.kind[i] == K_HIGH) {
                high = i;
            }
        }
        return high >= 0 ? new int[] {high * STEP_MS, K_HIGH} : null;   // only highs ahead: their tingle
    }

    /** A person's strength for a level: 1 (nothing) at 0, else up to their own maximum. */
    public static int strength(int level, int max) {
        if (level <= 0 || max <= 1) {
            return 1;
        }
        return Math.max(1, Math.min(BluetensShell.MAX_STRENGTH, Math.round(max * level / 100f)));
    }
}
