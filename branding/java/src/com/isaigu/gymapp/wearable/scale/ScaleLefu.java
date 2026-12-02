package com.isaigu.gymapp.wearable.scale;

import java.util.Locale;
import java.util.UUID;

/**
 * The Lefu 8-electrode scales ("Torre" protocol of Lefu's PPBluetoothKit; Unique Health app, package
 * {@code com.lefu.xin}) over BLE — pure Java, no radio. The owner's Webber PS577 "Liora" is Lefu's CF577 under
 * another name. Source: Lefu's own SDK (PPBluetoothKit / PPCalculateKit 4.6.30 from their public Maven repo,
 * decompiled) and the native {@code libbh5BodyComposition.so} (docs/xems-scale.md "Lefu / Unique Health").
 *
 * <p>GATT: service FFF0 — FFF1 commands (write + notify), FFF2 bulk data (users, history, Wi-Fi), FFF3
 * measurement (notify). Commands are plain bytes, no framing: time {@code 04 06 unix(4 LE) tz 01}, start measuring
 * {@code 24 00}, stop {@code 28 00}, keep-alive {@code 10 00} every 10 s.
 *
 * <p>FFF3 frames, the first byte is the type:
 * <ul>
 * <li>{@code 11} (and {@code 19} with SpO2) — state {@code s} at 2, {@code s2} at 3, weight kg×100 LE at 4–5.
 * {@code s}: bits 2–3 weight (00 live · 01 settled · 10 over · 11 stepped off), bits 4–5 impedance (01 measuring ·
 * 10 done · 11 failed), bits 6–7 heart rate (01 measuring · 10 done, bpm at 7). {@code s2} bit 7 = the
 * measurement is complete, bit 6 = the scale switches off.</li>
 * <li>{@code 02} — impedances: byte 3 = 1 / 2 is a 4-electrode scale; otherwise byte 2 is a segment mask and pairs
 * of u32 LE (20 kHz, 100 kHz) follow from byte 4: mask 0x01 right arm @4 · 0x02 left arm @12 · 0x04 trunk @4 ·
 * 0x08 right leg @12 · 0x10 left leg @4 (three frames).</li>
 * <li>{@code 16} — impedance failed, byte 4 names the segment.</li>
 * </ul>
 * Each impedance u32 is obfuscated, not encrypted: {@link #decode} is the vendor's {@code Bh25DecodeImpedance}
 * (no key) → Ω×10. The vendor's demo vectors decode to arms 295–423 Ω, legs 219–336 Ω, trunk 1–23 Ω,
 * Z100/Z20 0.88–0.92 — the same body the P1 sees, so every XEMS algorithm runs on it unchanged.
 */
public final class ScaleLefu {
    private ScaleLefu() {}

    public static final UUID SERVICE = ScaleProtocol.uuid16(0xFFF0);
    public static final UUID F1 = ScaleProtocol.uuid16(0xFFF1);
    public static final UUID F2 = ScaleProtocol.uuid16(0xFFF2);
    public static final UUID F3 = ScaleProtocol.uuid16(0xFFF3);

    public static final long KEEP_ALIVE_MS = 10000;

    /**
     * Names of Lefu's Torre-protocol 8-electrode scales (Lefu's device table, 2026) and the owner's Webber.
     * FFF0 + FFF1…FFF3 is a stock BLE module layout too, so a name (or the saved MAC) is still required.
     */
    public static boolean looksLike(String name) {
        if (name == null) {
            return false;
        }
        String n = name.toLowerCase(Locale.ROOT).trim();
        // model codes only: generic names ("SmartScale", "Body Pro") would pull in other brands' scales and
        // non-scales — a Lefu decision must never take a Senssun / iComon / foreign device
        return n.contains("cf577") || n.contains("ps577") || n.contains("liora") || n.contains("webber")
                || n.startsWith("lefu") || n.matches(".*\\bcf(5|6)\\d\\d.*") || n.startsWith("tm-420")
                || n.startsWith("bc-ca380") || n.startsWith("te-750") || n.startsWith("h17-1")
                || n.contains("kropsscanner") || n.startsWith("bs960k") || n.startsWith("body pilot")
                || n.contains("honor scale") || n.startsWith("dietarius") || n.startsWith("btwlfs")
                || n.startsWith("sp8x") || n.contains("royyt") || n.startsWith("hyg-p101") || n.contains("fitdex")
                || n.startsWith("yx-b8");
    }

    /**
     * Which of the vendor's two CF577 calibrations this unit uses, from its advert — exactly as Lefu's SDK picks it
     * (DeviceFilterHelper, Torre): the last byte of the manufacturer data (AD 0xFF, company id included), bits
     * 4–3: 00 → product 1 ({@code z_trim_leFu_CF577}, BH270 in bh2), 01 → product 5 ({@code CF577_2}, bh5 — the
     * same equation). 0 = no manufacturer data / another value: the caller keeps what it had.
     */
    public static int variant(byte[] adv) {
        int last = -1;
        for (int i = 0; adv != null && i + 1 < adv.length; ) {
            int len = adv[i] & 0xFF;
            if (len == 0 || i + len >= adv.length + 1) {
                break;
            }
            if ((adv[i + 1] & 0xFF) == 0xFF && len >= 2) {
                last = adv[i + len] & 0xFF;
            }
            i += len + 1;
        }
        if (last < 0) {
            return 0;
        }
        int bits = (last >> 3) & 3;
        return bits == 0 ? 1 : bits == 1 ? 5 : 0;
    }

    // ------------------------------------------------------------------ commands (FFF1)

    /** Time: {@code 04 06} · Unix seconds + the sub-hour part of the zone (LE) · zone hours (bit 7 = west) · 24 h. */
    public static byte[] time(long unixMs, int offsetMs) {
        int hours = offsetMs / 3600000;
        long secs = unixMs / 1000 + (offsetMs - hours * 3600000L) / 1000;
        int tz = (hours < 0 ? 0x80 : 0) | (Math.abs(hours) & 0x7F);
        return new byte[] {0x04, 0x06, (byte) secs, (byte) (secs >> 8), (byte) (secs >> 16), (byte) (secs >> 24),
                (byte) tz, 0x01};
    }

    public static byte[] startMeasure() {
        return new byte[] {0x24, 0x00};
    }

    public static byte[] keepAlive() {
        return new byte[] {0x10, 0x00};
    }

    // ------------------------------------------------------------------ impedances

    /** The vendor's Bh25DecodeImpedance: a 28-bit word → Ω×10. */
    public static int decode(long e) {
        int a = (int) (((e & 0xF000L) >> 8) + ((e & 0xF0L) >> 4));
        int b = (int) ((e & 0xF00000L) >> 20);
        int c = (int) (((e & 0xF000000L) >> 12) + ((e & 0xF0000L) >> 8) + ((e & 0xF00L) >> 4) + (e & 0xFL));
        return ((c - a * b) ^ a) & 0xFFFF;
    }

    /** The inverse for tests (the scale's random byte fixed): Ω×10 → the word the scale would send. */
    static long encode(int ohm10, int rnd) {
        int r8 = rnd & 0xFF, k = (rnd & 0xF00) >> 8;
        int v = ((ohm10 ^ r8) + r8 * k) & 0xFFFF;
        long w = ((long) (rnd & 0xF000) << 16) + ((long) (rnd & 0xF00) << 12) + ((rnd & 0xF0) << 8) + ((rnd & 0xF) << 4);
        return w + ((v & 0xF000) << 12) + ((v & 0xF00) << 8) + ((v & 0xF0) << 4) + (v & 0xF);
    }

    static long u32(byte[] f, int i) {
        return (f[i] & 0xFFL) | (f[i + 1] & 0xFFL) << 8 | (f[i + 2] & 0xFFL) << 16 | (f[i + 3] & 0xFFL) << 24;
    }

    // ------------------------------------------------------------------ the vendor's body model (BH270)

    /**
     * Lefu's per-device calibration of the CF577 (BestHealth's {@code z_trim_leFu_CF577}, product 1 of
     * {@code libbh2BodyComposition.so}): the five segments become the six electrode paths a hand-to-foot meter
     * sees (foot–foot, hand–hand, LA–LL, RA–RL, RA–LL, LA–RL), each path is scaled by its factor (20 kHz paths
     * 0–5, 100 kHz 6–11), and back to segments. The factors (0.90–0.94) are the hardware's own offset against the
     * vendor's reference meter; they matter for the vendor's equation below, which was fitted on trimmed values.
     */
    static final double[] TRIM_CF577 = {0.9381, 0.9027, 0.9211, 0.9208, 0.9226, 0.9193, 0.9231, 0.9165, 0.921,
            0.9195, 0.9221, 0.9184};
    /** Product 5 ({@code z_trim_lEFU_CF577_2}, identical in bh2 and bh5): the units whose advert says 01. */
    static final double[] TRIM_CF577_2 = {0.9476, 0.9124, 0.9293, 0.9317, 0.9311, 0.9299, 0.9083, 0.9152, 0.916,
            0.9163, 0.9162, 0.9161};

    /** Segments in the vendor's order (RA, LA, trunk, RL, LL), Ω×10 → trimmed, the same order. Integer as theirs. */
    static int[] trim(int[] s, int off) {
        return trim(s, off, 1);
    }

    static int[] trim(int[] s, int off, int product) {
        double[] k = product == 5 ? TRIM_CF577_2 : TRIM_CF577;
        int[] p = {s[3] + s[4], s[0] + s[1], s[1] + s[2] + s[4], s[0] + s[2] + s[3], s[0] + s[2] + s[4],
                s[1] + s[2] + s[3]};
        for (int i = 0; i < 6; i++) {
            p[i] = (int) (p[i] * (float) k[off + i] + 0.5f) & 0xFFFF;
        }
        int[] o = new int[5];
        o[4] = (2 * p[0] + p[2] - p[3] + p[4] - p[5]) >> 2;
        o[3] = (2 * p[0] - p[2] + p[3] - p[4] + p[5]) >> 2;
        o[0] = (2 * p[1] - p[2] + p[3] + p[4] - p[5]) >> 2;
        o[1] = (2 * p[1] + p[2] - p[3] - p[4] + p[5]) >> 2;
        o[2] = (p[2] + p[3] - p[1] - p[0]) >> 1;
        return o;
    }

    /** Ω by {@link ScaleProtocol} index → Ω×10 in the vendor's order; null when a segment is missing. */
    static int[] vendorOrder(double[] z) {
        int[] idx = {ScaleProtocol.RIGHT_ARM, ScaleProtocol.LEFT_ARM, ScaleProtocol.TRUNK, ScaleProtocol.RIGHT_LEG,
                ScaleProtocol.LEFT_LEG};
        int[] o = new int[5];
        for (int i = 0; i < 5; i++) {
            double v = z[idx[i]];
            if (Double.isNaN(v) || v <= 0) {
                return null;
            }
            o[i] = (int) Math.round(v * 10);
        }
        return o;
    }

    /**
     * Total body water, kg, by BestHealth's BH270 (the InBody-270-style equation in the Unique Health app, read from
     * {@code libbh2BodyComposition.so}): trimmed segments, the trunk re-weighted with the limbs
     * (0.4·Zt + 4.8 Ω + 0.006·ΣZarms + 0.012·ΣZlegs), then one regression over height, weight, BMI and the six
     * 1/Z terms at both frequencies, clamped to 25–72.5 % of the weight. No sex and no age in it. NaN when the
     * vendor's own gates refuse the reading (weight 10–200 kg, height 90–220 cm, trunk 5–100 Ω, limbs 100–700 Ω).
     */
    public static double tbw(ScaleProtocol.Reading r, int heightCm) {
        int[] a = vendorOrder(r.z20), b = vendorOrder(r.z100);
        int w10 = (int) Math.round(r.weightKg * 10);
        if (a == null || b == null || w10 < 100 || w10 > 2000 || heightCm < 90 || heightCm > 220) {
            return Double.NaN;
        }
        for (int[] z : new int[][] {a, b}) {
            if (z[2] < 50 || z[2] > 1000) {
                return Double.NaN;
            }
            for (int i : new int[] {0, 1, 3, 4}) {
                if (z[i] < 1000 || z[i] > 7000) {
                    return Double.NaN;
                }
            }
        }
        int product = r.lefu == 5 ? 5 : 1;
        a = trim(a, 0, product);
        b = trim(b, 6, product);
        a[2] = (int) (a[2] * 0.4f + 48 + (a[0] + a[1]) * 0.006f + (a[3] + a[4]) * 0.012f);
        b[2] = (int) (b[2] * 0.4f + 48 + (b[0] + b[1]) * 0.006f + (b[3] + b[4]) * 0.012f);
        // float, in the vendor's order of operations — the result matches theirs to the 0.1 kg
        float h2 = (float) (heightCm * heightCm) / 10000f;
        int bmi10 = (int) (w10 / h2);
        float t = (542.736f - 6.152f * heightCm) + 0.246f * w10 + h2 * -3350f / a[2] + h2 * 8560f / b[2]
                + h2 * -35040f / (a[0] + a[1]) + h2 * -822210f / (a[3] + a[4]) + h2 * 266460f / (b[0] + b[1])
                + h2 * 807250f / (b[3] + b[4]) + 201.221f * h2;
        t -= 0.445f * bmi10;
        t = Math.max((int) (0.25f * w10 + 0.5f), Math.min((int) (0.725f * w10 + 0.5f), t));
        return (int) (t + 0.5f) / 10.0;
    }

    /** Body fat %, BH270: fat-free mass = water / 0.733 (at most 97 % of the weight). NaN as {@link #tbw}. */
    public static double fatPct(ScaleProtocol.Reading r, int heightCm) {
        double tbw = tbw(r, heightCm);
        if (Double.isNaN(tbw)) {
            return Double.NaN;
        }
        double ffm = Math.min(tbw / 0.733, 0.97 * r.weightKg);
        return 100 * (r.weightKg - ffm) / r.weightKg;
    }

    // ------------------------------------------------------------------ FFF3 reader

    /** One weigh-in as the frames build it. */
    public static final class Reader {
        public static final int NONE = 0, LIVE = 1, DONE = 2, FAILED = 3, IMPEDANCE = 4;

        public double kg;
        public boolean stable;
        /** Heart rate from the handles (0 = none). */
        public int bpm;
        /** Ω×10, encoded words decoded, by {@link ScaleProtocol} segment index; 0 = not sent. */
        public final int[] z20 = new int[5];
        public final int[] z100 = new int[5];
        /** Segments that failed (frame 16), and a 4-electrode scale (logged, weight only). */
        public int failMask;
        /** The calibration this unit's advert names ({@link #variant}): 1 or 5. */
        public int product = 1;
        public boolean fourElectrodes;
        boolean anyNew;

        public void reset() {
            for (int i = 0; i < 5; i++) {
                z20[i] = 0;
                z100[i] = 0;
            }
            failMask = 0;
            bpm = 0;
            anyNew = false;
        }

        public boolean complete8() {
            for (int i = 0; i < 5; i++) {
                if (z20[i] <= 0 || z100[i] <= 0) {
                    return false;
                }
            }
            return true;
        }

        /** One FFF3 notification → what it was. */
        public int add(byte[] f) {
            if (f == null || f.length < 2) {
                return NONE;
            }
            int t = f[0] & 0xFF;
            if ((t == 0x11 || t == 0x19) && f.length >= 6) {
                int s = f[2] & 0xFF, s2 = f[3] & 0xFF;
                kg = ((f[4] & 0xFF) | (f[5] & 0xFF) << 8) / 100.0;
                int w = s & 0x0C;
                stable = w == 0x04;
                if ((s & 0xC0) == 0x80 && f.length > 7) {
                    bpm = f[7] & 0xFF;
                }
                anyNew = true;
                if ((s2 & 0x80) != 0) {
                    return DONE;
                }
                return w == 0x0C ? NONE : LIVE;
            }
            if (t == 0x02 && f.length >= 4) {
                int kind = f[3] & 0xFF;
                if (kind == 1 || kind == 2) {
                    fourElectrodes = true;
                    return IMPEDANCE;
                }
                int m = f[2] & 0xFF;
                if ((m & 0x01) != 0) put(ScaleProtocol.RIGHT_ARM, f, 4);
                if ((m & 0x02) != 0) put(ScaleProtocol.LEFT_ARM, f, 12);
                if ((m & 0x04) != 0) put(ScaleProtocol.TRUNK, f, 4);
                if ((m & 0x08) != 0) put(ScaleProtocol.RIGHT_LEG, f, 12);
                if ((m & 0x10) != 0) put(ScaleProtocol.LEFT_LEG, f, 4);
                anyNew = true;
                return IMPEDANCE;
            }
            if (t == 0x16 && f.length >= 5) {
                failMask |= f[4] & 0xFF;
                return FAILED;
            }
            return NONE;
        }

        void put(int seg, byte[] f, int at) {
            if (f.length < at + 8) {
                return;
            }
            z20[seg] = decode(u32(f, at));
            z100[seg] = decode(u32(f, at + 4));
        }

        /** The finished weigh-in for the page: all five segments, or the weight alone. */
        public ScaleProtocol.Reading reading() {
            ScaleProtocol.Reading r = new ScaleProtocol.Reading();
            r.weightKg = kg;
            r.stable = true;
            r.result = true;
            r.lefu = product == 5 ? 5 : 1;
            r.bpm = bpm;
            if (failMask == 0 && complete8()) {
                for (int i = 0; i < 5; i++) {
                    r.z20[i] = z20[i] / 10.0;
                    r.z100[i] = z100[i] / 10.0;
                }
            }
            return r;
        }
    }
}
