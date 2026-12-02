package com.isaigu.gymapp.wearable.bluetens;

/**
 * "Ритъм" played live (owner, 2026-12-02, after the first sessions: "terrible sync — the pad reloads a file every
 * time; neither the start nor the stop is on time"). The pad has no live frequency command, but it answers a new
 * strength ({@code >str}) in ~70–100 ms (owner's Duo log). So the pad runs one small base program the whole time
 * (uploaded once: {@link #base}) and the music is the strength, ~10 times a second, read from the song's map a little
 * ahead (Bluetooth + the tablet's sound delay). Start, pause, seek, the next song: nothing is uploaded, nothing restarts.
 * Pure Java — the offline test drives it.
 *
 * <p>{@link #drive} turns the song's hits into a level 0..100 per 100 ms: a bass / mid hit = its felt level (0.55..1 —
 * the loudness processor of {@link BluetensMusic}), a high hit lighter, the melody (whole music) faint; between hits 0
 * (the pad at strength 1, nearly nothing). Fatigue: at most 4 strong windows (400 ms) in any second.
 */
public final class BluetensLive {
    public static final int STEP_MS = 100;
    public static final String BASE_FILE = "XBASE";
    /** The base: 50 Hz, 200 µs, for an hour — felt only as strong as the music makes the strength. */
    public static final int BASE_HZ = 50, BASE_US = 200;

    private BluetensLive() {}

    public static BluetensLok base() {
        BluetensLok l = new BluetensLok();
        BluetensLok.Section s = l.section(3600);
        BluetensLok.block(s, 1, 0, BASE_US, BASE_HZ * 10, BASE_HZ);     // 1 s a repeat
        return l;
    }

    /** Level 0..100 per {@link #STEP_MS} of the song, from its hits (times as in {@code r}: song start = songStartMs). */
    public static byte[] drive(BluetensMusic.Result r, int feel) {
        int n = Math.max(1, (r.musicMs + STEP_MS - 1) / STEP_MS);
        int[] lv = new int[n];
        for (BluetensMusic.Hit h : r.hits) {
            if (h.kind == BluetensMusic.KIND_LEAD) {
                continue;
            }
            int t = h.startMs - r.songStartMs;
            int w = t / STEP_MS;
            if (w < 0 || w >= n) {
                continue;
            }
            float l = Math.max(0f, Math.min(1f, h.level));
            int v;
            if (h.kind == BluetensMusic.KIND_BASS || h.kind == BluetensMusic.KIND_MID) {
                v = Math.round(100 * l);
            } else if (h.kind == BluetensMusic.KIND_HIGH) {
                v = Math.round(55 * l);
            } else {
                v = feel == BluetensMusic.FEEL_FULL ? Math.round(30 * l) : 0;
            }
            lv[w] = Math.max(lv[w], v);
        }
        // fatigue: strong windows (≥ 60) at most 4 in any second — the weaker ones fall to a light touch
        for (int w = 0; w < n; w++) {
            if (lv[w] < 60) {
                continue;
            }
            int strong = 0;
            for (int k = Math.max(0, w - 9); k < w; k++) {
                strong += lv[k] >= 60 ? 1 : 0;
            }
            if (strong >= 4) {
                lv[w] = 40;
            }
        }
        byte[] out = new byte[n];
        for (int i = 0; i < n; i++) {
            out[i] = (byte) lv[i];
        }
        return out;
    }

    /** The level at a song time (ms); 0 outside the song. */
    public static int at(byte[] drive, int ms) {
        if (drive == null || ms < 0) {
            return 0;
        }
        int w = ms / STEP_MS;
        return w < drive.length ? drive[w] : 0;
    }

    /** A person's strength for a level: 1 (nothing) at 0, else up to their own maximum. */
    public static int strength(int level, int max) {
        if (level <= 0 || max <= 1) {
            return 1;
        }
        return Math.max(1, Math.min(BluetensShell.MAX_STRENGTH, Math.round(max * level / 100f)));
    }
}
