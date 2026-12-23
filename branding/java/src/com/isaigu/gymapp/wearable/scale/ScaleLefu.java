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
        int last = lastMfr(adv);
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

    /** The online user (FFF2, SDK {@code sendCurrentUserinfoStart}): announce a 64-byte id → ok {@code 05 .. 06 00}. */
    public static byte[] userStart() {
        return new byte[] {0x05, 0x03, 0x06, 0x40, 0x00};
    }

    /** The id itself in one data frame ({@code 00 seq} + 64 bytes): the guest, Lefu's normalMemberId (zeros). */
    public static byte[] guestId() {
        return new byte[66];
    }

    /** End of the id → {@code 05 .. 07 st} (00 taken, 01 bad, else no such user). */
    public static byte[] userEnd() {
        return new byte[] {0x05, 0x01, 0x07};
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

    /**
     * The advert says this unit wants the BLE handshake below: Lefu's {@code DeviceFilterHelper.deviceAuthState}
     * (Torre) — the manufacturer data's last byte, bit 5. -1 = no manufacturer data (unknown).
     */
    public static int needsAuth(byte[] adv) {
        int last = lastMfr(adv);
        return last < 0 ? -1 : (last & 0x20) != 0 ? 1 : 0;
    }

    static int lastMfr(byte[] adv) {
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
        return last;
    }

    // ------------------------------------------------------------------ the BLE handshake (FFF2, C0…C3)

    /**
     * Lefu's handshake for the units whose advert asks for it (the SDK's obfuscated {@code g}, {@code G},
     * {@code a}, {@code f0}; it runs right after FFF2's notifications are on, before the MTU and any command — a
     * unit left without it ignores the app). Everything on FFF2:
     * <ol>
     * <li>key = MD5 of the MAC (upper case, no colons) as hex — AES-128, CBC, PKCS7, IV = sixteen ASCII "2";
     * a cipher text travels as the hex of its Base64 text;</li>
     * <li>app → {@code C0}: a random 15-character token, encrypted;</li>
     * <li>unit → {@code C1}: its own token, encrypted;</li>
     * <li>app → {@code C2}: "mine_its", encrypted;</li>
     * <li>unit → {@code C3}: {@code C3 01 00 01 00 …} = accepted, anything else = refused.</li>
     * </ol>
     * Packets: head, count, index, total bytes, ≤ 15 bytes of the hex, XOR of all before it.
     */
    public static final class Auth {
        public static final int WAIT = 0, SEND = 1, OK = 2, REFUSED = 3;
        final String key;
        final String mine;
        String theirs = "";
        /** What {@link #add} wants sent next (C2), when it returns SEND. */
        public java.util.List<byte[]> out;

        public Auth(String mac, String randomToken) {
            key = key(mac);
            mine = randomToken;
        }

        /** The first packets (C0). */
        public java.util.List<byte[]> start() {
            return packets(encrypt(mine, key), 0xC0);
        }

        /** One FFF2 notification: C1 parts (WAIT until the last, then SEND = C2 in {@link #out}), C3 the verdict. */
        public int add(byte[] f) {
            if (f == null || f.length < 3) {
                return WAIT;
            }
            int head = f[0] & 0xFF;
            if (head == 0xC1 && f.length >= 5) {
                int count = f[1] & 0xFF, index = f[2] & 0xFF;
                String part = hexOf(f, 4, f.length - 1);
                theirs = index == 0 ? part : theirs + part;
                if (index == count - 1) {
                    String dev = decrypt(theirs, key);
                    if (dev == null) {
                        return REFUSED;
                    }
                    out = packets(encrypt(mine + "_" + dev, key), 0xC2);
                    return SEND;
                }
                return WAIT;
            }
            if (head == 0xC3) {
                return hexOf(f, 0, f.length).toUpperCase(Locale.ROOT).contains("C301000100") ? OK : REFUSED;
            }
            return WAIT;
        }
    }

    /** A random 15-character token, as the SDK's (the head of a random UUID). */
    public static String token() {
        return java.util.UUID.randomUUID().toString().toLowerCase(Locale.ROOT).substring(0, 15);
    }

    static String key(String mac) {
        try {
            byte[] d = java.security.MessageDigest.getInstance("MD5")
                    .digest(mac.replace(":", "").toUpperCase(Locale.ROOT).getBytes("UTF-8"));
            return hexOf(d, 0, d.length);
        } catch (Exception e) {
            return "";
        }
    }

    static String encrypt(String plain, String keyHex) {
        try {
            javax.crypto.Cipher c = javax.crypto.Cipher.getInstance("AES/CBC/PKCS5Padding");
            c.init(javax.crypto.Cipher.ENCRYPT_MODE, new javax.crypto.spec.SecretKeySpec(bytesOf(keyHex), "AES"),
                    new javax.crypto.spec.IvParameterSpec("2222222222222222".getBytes("US-ASCII")));
            byte[] b64 = b64(c.doFinal(plain.getBytes("UTF-8"))).getBytes("US-ASCII");
            return hexOf(b64, 0, b64.length);
        } catch (Exception e) {
            return null;
        }
    }

    static String decrypt(String hex, String keyHex) {
        try {
            byte[] raw = unb64(new String(bytesOf(hex), "US-ASCII"));
            javax.crypto.Cipher c = javax.crypto.Cipher.getInstance("AES/CBC/PKCS5Padding");
            c.init(javax.crypto.Cipher.DECRYPT_MODE, new javax.crypto.spec.SecretKeySpec(bytesOf(keyHex), "AES"),
                    new javax.crypto.spec.IvParameterSpec("2222222222222222".getBytes("US-ASCII")));
            return new String(c.doFinal(raw), "UTF-8");
        } catch (Exception e) {
            return null;
        }
    }

    /** The SDK's packet split ({@code g.a}): 30 hex characters (15 bytes) a packet. */
    static java.util.List<byte[]> packets(String hex, int head) {
        java.util.List<byte[]> out = new java.util.ArrayList<byte[]>();
        if (hex == null || hex.length() == 0) {
            return out;
        }
        byte[] all = bytesOf(hex);
        int n = (all.length + 14) / 15;
        for (int k = 0; k < n; k++) {
            int from = k * 15, len = Math.min(15, all.length - from);
            byte[] p = new byte[4 + len + 1];
            p[0] = (byte) head;
            p[1] = (byte) n;
            p[2] = (byte) k;
            p[3] = (byte) all.length;
            System.arraycopy(all, from, p, 4, len);
            byte x = 0;
            for (int i = 0; i < p.length - 1; i++) {
                x ^= p[i];
            }
            p[p.length - 1] = x;
            out.add(p);
        }
        return out;
    }

    static String hexOf(byte[] b, int from, int to) {
        StringBuilder s = new StringBuilder();
        for (int i = from; i < to; i++) {
            s.append(Character.forDigit((b[i] >> 4) & 0xF, 16)).append(Character.forDigit(b[i] & 0xF, 16));
        }
        return s.toString();
    }

    static byte[] bytesOf(String hex) {
        byte[] b = new byte[hex.length() / 2];
        for (int i = 0; i < b.length; i++) {
            b[i] = (byte) Integer.parseInt(hex.substring(2 * i, 2 * i + 2), 16);
        }
        return b;
    }

    static final String B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";

    /** Base64 without line breaks (android.util.Base64 NO_WRAP), own: the offline test has no Android runtime. */
    static String b64(byte[] d) {
        StringBuilder s = new StringBuilder();
        for (int i = 0; i < d.length; i += 3) {
            int v = (d[i] & 0xFF) << 16 | (i + 1 < d.length ? (d[i + 1] & 0xFF) << 8 : 0)
                    | (i + 2 < d.length ? d[i + 2] & 0xFF : 0);
            s.append(B64.charAt(v >> 18 & 63)).append(B64.charAt(v >> 12 & 63));
            s.append(i + 1 < d.length ? B64.charAt(v >> 6 & 63) : '=');
            s.append(i + 2 < d.length ? B64.charAt(v & 63) : '=');
        }
        return s.toString();
    }

    static byte[] unb64(String s) {
        java.io.ByteArrayOutputStream o = new java.io.ByteArrayOutputStream();
        int v = 0, bits = 0;
        for (int i = 0; i < s.length(); i++) {
            int c = B64.indexOf(s.charAt(i));
            if (c < 0) {
                continue;
            }
            v = v << 6 | c;
            bits += 6;
            if (bits >= 8) {
                bits -= 8;
                o.write(v >> bits & 0xFF);
            }
        }
        return o.toByteArray();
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
            // 0x01 is what the Webber PS577 sends (real log, 1.1.624: `01 0d s s2 kg kg …`); 0x11 / 0x19 the SDK's others
            if ((t == 0x01 || t == 0x11 || t == 0x19) && f.length >= 6) {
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

        /** The ten impedances as one string — two live weigh-ins can never match to the 0.1 Ω. */
        public String signature() {
            return java.util.Arrays.toString(z20) + java.util.Arrays.toString(z100);
        }

        public static String signatureOf(Record r) {
            return java.util.Arrays.toString(r.z20) + java.util.Arrays.toString(r.z100);
        }

        /** A stored weigh-in pulled from the unit's memory ({@link Pull}) in place of the live frames. */
        public void take(Record r) {
            for (int i = 0; i < 5; i++) {
                z20[i] = r.z20[i];
                z100[i] = r.z100[i];
            }
            failMask = 0;
            if (r.bpm > 0 && bpm == 0) {
                bpm = r.bpm;
            }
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

    // ------------------------------------------------------------------ the unit's memory (FFF2)

    /** One stored weigh-in of a user on the unit: time (Unix s), kg, heart rate, the ten impedances (Ω×10). */
    public static final class Record {
        public long time;
        public double kg;
        public int bpm;
        public final int[] z20 = new int[5];
        public final int[] z100 = new int[5];

        public boolean complete() {
            for (int i = 0; i < 5; i++) {
                if (z20[i] <= 0 || z100[i] <= 0) {
                    return false;
                }
            }
            return true;
        }
    }

    /**
     * The weigh-in from the unit's memory (1.1.629-ai). Owner's log 2026-12-03: the PS577 measured (state 15 → 25,
     * then {@code 05 01 01} = "a new record in the history") but sent no impedance frame live, and on the evening
     * before it sent the same ten impedances, to the 0.1 Ω, four times in 30 min — the Unique Health weigh-in of
     * 20:05 replayed. The unit files each weigh-in under the user it recognised (the user Unique Health made), so we
     * read it back the way Lefu's SDK does ({@code TorreDelegate} / {@code ProtocalTorreDeviceHelper} 4.6.30):
     * <ol>
     * <li>users: {@code 05 02 05 00} → {@code 00 seq …} data (count, then 64-byte ids) → {@code 05 .. 05} →
     * {@code 05 02 05 01};</li>
     * <li>per user: {@code 02 03 07 40 00} → ok {@code 02 .. 07 00} → the id {@code 00 00 id[64]} and
     * {@code 02 01 08} → ok {@code 02 .. 08 00} → {@code 02 01 09} → {@code 00 seq …} (repeats dropped) →
     * {@code 02 .. 0A st}: st 00 = a batch, more follow; else the end, answered {@code 02 02 0A 00};</li>
     * <li>a batch = the 64-byte id, then 48-byte records (50 with foot length): time u32, kg×100 u16, heart rate,
     * kind (00 = eight electrodes), ten encoded u32 — right arm, left arm, trunk, right leg, left leg, each
     * 20 kHz then 100 kHz.</li>
     * </ol>
     * Only a record from this weigh-in counts: the newest complete one within {@link #FRESH_S} of now (the unit's
     * clock is set by us in UTC; local-as-UTC is accepted too) and within 1.5 kg of the live weight.
     */
    public static final class Pull {
        public static final int WAIT = 0, SEND = 1, DONE = 2;
        static final int LIST = 0, START = 1, ID = 2, HIST = 3, END = 4;
        public static final long FRESH_S = 15 * 60;

        final long nowS;
        final long offsetS;
        final double liveKg;
        int phase = LIST;
        int user = -1;
        final java.io.ByteArrayOutputStream buf = new java.io.ByteArrayOutputStream();
        final java.util.Set<Integer> seqs = new java.util.HashSet<Integer>();
        public final java.util.List<byte[]> users = new java.util.ArrayList<byte[]>();
        public final java.util.List<byte[]> out = new java.util.ArrayList<byte[]>();
        public Record best;
        public int records;

        public Pull(long nowMs, int offsetMs, double liveKg) {
            this.nowS = nowMs / 1000;
            this.offsetS = offsetMs / 1000;
            this.liveKg = liveKg;
        }

        public java.util.List<byte[]> start() {
            out.clear();
            phase = LIST;
            buf.reset();
            out.add(new byte[] {0x05, 0x02, 0x05, 0x00});
            return out;
        }

        /** One FFF2 notification → WAIT / SEND ({@link #out}) / DONE ({@link #out} may still hold the closing frame). */
        public int add(byte[] f) {
            out.clear();
            if (f == null || f.length < 2 || phase == END) {
                return WAIT;
            }
            int t = f[0] & 0xFF;
            if (t == 0x00) {
                if (phase == HIST && !seqs.add(Integer.valueOf(f[1] & 0xFF))) {
                    return WAIT;
                }
                buf.write(f, 2, f.length - 2);
                return WAIT;
            }
            if (f.length < 3) {
                return WAIT;
            }
            int sub = f[2] & 0xFF, st = f.length > 3 ? f[3] & 0xFF : 0;
            if (t == 0x05 && sub == 0x05 && phase == LIST) {
                byte[] b = buf.toByteArray();
                buf.reset();
                int n = b.length > 0 ? b[0] & 0xFF : 0;
                for (int i = 0; i < n && 1 + (i + 1) * 64 <= b.length; i++) {
                    users.add(java.util.Arrays.copyOfRange(b, 1 + i * 64, 1 + (i + 1) * 64));
                }
                out.add(new byte[] {0x05, 0x02, 0x05, 0x01});
                return next();
            }
            if (t == 0x02 && sub == 0x07 && phase == START) {
                if (st != 0) {
                    return next();
                }
                phase = ID;
                byte[] id = new byte[66];
                System.arraycopy(users.get(user), 0, id, 2, 64);
                out.add(id);
                out.add(new byte[] {0x02, 0x01, 0x08});
                return SEND;
            }
            if (t == 0x02 && sub == 0x08 && phase == ID) {
                if (st != 0) {
                    return next();
                }
                phase = HIST;
                buf.reset();
                seqs.clear();
                out.add(new byte[] {0x02, 0x01, 0x09});
                return SEND;
            }
            if (t == 0x02 && sub == 0x0A && phase == HIST) {
                byte[] b = buf.toByteArray();
                buf.reset();
                seqs.clear();
                batch(b);
                if (b.length > 0 && st == 0) {
                    return WAIT;
                }
                out.add(new byte[] {0x02, 0x02, 0x0A, 0x00});
                return next();
            }
            return WAIT;
        }

        int next() {
            user++;
            if (user < users.size()) {
                phase = START;
                out.add(new byte[] {0x02, 0x03, 0x07, 0x40, 0x00});
                return SEND;
            }
            phase = END;
            return DONE;
        }

        void batch(byte[] b) {
            int body = b.length - 64;
            if (body <= 0) {
                return;
            }
            int size = body % 48 == 0 ? 48 : body % 50 == 0 ? 50 : 48;
            for (int at = 64; at + 48 <= b.length; at += size) {
                Record r = record(b, at);
                records++;
                if (r != null && r.complete() && fresh(r.time)
                        && (liveKg <= 2 || Math.abs(r.kg - liveKg) <= 1.5)
                        && (best == null || r.time > best.time)) {
                    best = r;
                }
            }
        }

        boolean fresh(long t) {
            return Math.abs(t - nowS) <= FRESH_S || Math.abs(t - (nowS + offsetS)) <= FRESH_S;
        }

        static Record record(byte[] b, int at) {
            Record r = new Record();
            r.time = u32(b, at);
            r.kg = ((b[at + 4] & 0xFF) | (b[at + 5] & 0xFF) << 8) / 100.0;
            int hr = b[at + 6] & 0xFF;
            r.bpm = hr == 0xFF ? 0 : hr;
            if ((b[at + 7] & 0xFF) != 0) {
                return r;           // 4-electrode kinds: no segments
            }
            int[] seg = {ScaleProtocol.RIGHT_ARM, ScaleProtocol.LEFT_ARM, ScaleProtocol.TRUNK,
                    ScaleProtocol.RIGHT_LEG, ScaleProtocol.LEFT_LEG};
            for (int k = 0; k < 5; k++) {
                r.z20[seg[k]] = decode(u32(b, at + 8 + k * 8));
                r.z100[seg[k]] = decode(u32(b, at + 12 + k * 8));
            }
            return r;
        }
    }
}
