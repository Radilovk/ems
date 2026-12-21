package com.isaigu.gymapp.wearable.scale;

/**
 * A QR code (ISO/IEC 18004) of a short text in byte mode, error correction M, versions 1–10 (up to 213 bytes —
 * a link). After Project Nayuki's reference generator (MIT): the same steps, cut down to what the guest's link
 * needs. {@link #encode} → the dark modules, {@code [y][x]}; null when the text does not fit. dx-safe (no lambdas).
 */
public final class QrCode {
    private QrCode() {}

    static final int MAX_VER = 10;
    // error correction level M, index = version
    static final int[] ECC_PER_BLOCK = {-1, 10, 16, 26, 18, 24, 16, 18, 22, 22, 26};
    static final int[] BLOCKS = {-1, 1, 1, 1, 2, 2, 4, 4, 4, 5, 5};
    static final int FORMAT_M = 0;

    public static boolean[][] encode(String text) {
        byte[] data;
        try {
            data = text.getBytes("UTF-8");
        } catch (java.io.UnsupportedEncodingException e) {
            return null;
        }
        int ver = 1;
        for (; ver <= MAX_VER; ver++) {
            int need = 4 + (ver < 10 ? 8 : 16) + data.length * 8;
            if (need <= dataCodewords(ver) * 8) {
                break;
            }
        }
        if (ver > MAX_VER) {
            return null;
        }
        // the bit stream: mode, count, bytes, terminator, padding
        int cap = dataCodewords(ver);
        byte[] cw = new byte[cap];
        int[] pos = {0};
        put(cw, pos, 4, 4);
        put(cw, pos, data.length, ver < 10 ? 8 : 16);
        for (byte b : data) {
            put(cw, pos, b & 0xFF, 8);
        }
        put(cw, pos, 0, Math.min(4, cap * 8 - pos[0]));
        if (pos[0] % 8 != 0) {
            put(cw, pos, 0, 8 - pos[0] % 8);
        }
        for (int pad = 0xEC; pos[0] < cap * 8; pad ^= 0xEC ^ 0x11) {
            put(cw, pos, pad, 8);
        }
        return new Grid(ver).build(interleave(ver, cw));
    }

    static void put(byte[] out, int[] pos, int val, int len) {
        for (int i = len - 1; i >= 0; i--, pos[0]++) {
            if (((val >>> i) & 1) != 0) {
                out[pos[0] >>> 3] |= (byte) (0x80 >>> (pos[0] & 7));
            }
        }
    }

    static int rawModules(int ver) {
        int r = (16 * ver + 128) * ver + 64;
        if (ver >= 2) {
            int n = ver / 7 + 2;
            r -= (25 * n - 10) * n - 55;
            if (ver >= 7) {
                r -= 36;
            }
        }
        return r;
    }

    static int dataCodewords(int ver) {
        return rawModules(ver) / 8 - ECC_PER_BLOCK[ver] * BLOCKS[ver];
    }

    static byte[] interleave(int ver, byte[] data) {
        int nb = BLOCKS[ver], ecLen = ECC_PER_BLOCK[ver], raw = rawModules(ver) / 8;
        int nShort = nb - raw % nb, shortLen = raw / nb;
        byte[] div = divisor(ecLen);
        byte[][] blocks = new byte[nb][];
        for (int i = 0, k = 0; i < nb; i++) {
            int len = shortLen - ecLen + (i < nShort ? 0 : 1);
            byte[] dat = new byte[len];
            System.arraycopy(data, k, dat, 0, len);
            k += len;
            byte[] ecc = remainder(dat, div);
            byte[] b = new byte[shortLen + 1];
            System.arraycopy(dat, 0, b, 0, len);
            System.arraycopy(ecc, 0, b, shortLen + 1 - ecLen, ecLen);
            blocks[i] = b;
        }
        byte[] out = new byte[raw];
        int o = 0;
        for (int i = 0; i < shortLen + 1; i++) {
            for (int j = 0; j < nb; j++) {
                if (i != shortLen - ecLen || j >= nShort) {
                    out[o++] = blocks[j][i];
                }
            }
        }
        return out;
    }

    static byte[] divisor(int degree) {
        byte[] r = new byte[degree];
        r[degree - 1] = 1;
        int root = 1;
        for (int i = 0; i < degree; i++) {
            for (int j = 0; j < degree; j++) {
                r[j] = (byte) mul(r[j] & 0xFF, root);
                if (j + 1 < degree) {
                    r[j] ^= r[j + 1];
                }
            }
            root = mul(root, 2);
        }
        return r;
    }

    static byte[] remainder(byte[] data, byte[] div) {
        byte[] r = new byte[div.length];
        for (byte b : data) {
            int f = (b ^ r[0]) & 0xFF;
            System.arraycopy(r, 1, r, 0, r.length - 1);
            r[r.length - 1] = 0;
            for (int i = 0; i < r.length; i++) {
                r[i] ^= (byte) mul(div[i] & 0xFF, f);
            }
        }
        return r;
    }

    static int mul(int x, int y) {
        int z = 0;
        for (int i = 7; i >= 0; i--) {
            z = (z << 1) ^ ((z >>> 7) * 0x11D);
            z ^= ((y >>> i) & 1) * x;
        }
        return z;
    }

    /** The matrix being drawn. */
    static final class Grid {
        final int ver, size;
        final boolean[][] dark, fixed;

        Grid(int ver) {
            this.ver = ver;
            size = ver * 4 + 17;
            dark = new boolean[size][size];
            fixed = new boolean[size][size];
        }

        void set(int x, int y, boolean d) {
            dark[y][x] = d;
            fixed[y][x] = true;
        }

        boolean[][] build(byte[] cw) {
            for (int i = 0; i < size; i++) {
                set(6, i, i % 2 == 0);
                set(i, 6, i % 2 == 0);
            }
            finder(3, 3);
            finder(size - 4, 3);
            finder(3, size - 4);
            int[] al = align();
            int n = al.length;
            for (int i = 0; i < n; i++) {
                for (int j = 0; j < n; j++) {
                    if (!(i == 0 && j == 0 || i == 0 && j == n - 1 || i == n - 1 && j == 0)) {
                        alignAt(al[i], al[j]);
                    }
                }
            }
            format(0);
            version();
            codewords(cw);
            int best = 0, bestP = Integer.MAX_VALUE;
            for (int m = 0; m < 8; m++) {
                mask(m);
                format(m);
                int p = penalty();
                if (p < bestP) {
                    bestP = p;
                    best = m;
                }
                mask(m);
            }
            mask(best);
            format(best);
            return dark;
        }

        void finder(int x, int y) {
            for (int dy = -4; dy <= 4; dy++) {
                for (int dx = -4; dx <= 4; dx++) {
                    int d = Math.max(Math.abs(dx), Math.abs(dy)), xx = x + dx, yy = y + dy;
                    if (xx >= 0 && xx < size && yy >= 0 && yy < size) {
                        set(xx, yy, d != 2 && d != 4);
                    }
                }
            }
        }

        int[] align() {
            if (ver == 1) {
                return new int[0];
            }
            int n = ver / 7 + 2, step = (ver * 4 + n * 2 + 1) / (n * 2 - 2) * 2;
            int[] r = new int[n];
            r[0] = 6;
            for (int i = n - 1, p = size - 7; i >= 1; i--, p -= step) {
                r[i] = p;
            }
            return r;
        }

        void alignAt(int x, int y) {
            for (int dy = -2; dy <= 2; dy++) {
                for (int dx = -2; dx <= 2; dx++) {
                    set(x + dx, y + dy, Math.max(Math.abs(dx), Math.abs(dy)) != 1);
                }
            }
        }

        static boolean bit(int v, int i) {
            return ((v >>> i) & 1) != 0;
        }

        void format(int m) {
            int data = FORMAT_M << 3 | m, rem = data;
            for (int i = 0; i < 10; i++) {
                rem = (rem << 1) ^ ((rem >>> 9) * 0x537);
            }
            int b = (data << 10 | rem) ^ 0x5412;
            for (int i = 0; i <= 5; i++) {
                set(8, i, bit(b, i));
            }
            set(8, 7, bit(b, 6));
            set(8, 8, bit(b, 7));
            set(7, 8, bit(b, 8));
            for (int i = 9; i < 15; i++) {
                set(14 - i, 8, bit(b, i));
            }
            for (int i = 0; i < 8; i++) {
                set(size - 1 - i, 8, bit(b, i));
            }
            for (int i = 8; i < 15; i++) {
                set(8, size - 15 + i, bit(b, i));
            }
            set(8, size - 8, true);
        }

        void version() {
            if (ver < 7) {
                return;
            }
            int rem = ver;
            for (int i = 0; i < 12; i++) {
                rem = (rem << 1) ^ ((rem >>> 11) * 0x1F25);
            }
            int b = ver << 12 | rem;
            for (int i = 0; i < 18; i++) {
                boolean d = bit(b, i);
                int a = size - 11 + i % 3, c = i / 3;
                set(a, c, d);
                set(c, a, d);
            }
        }

        void codewords(byte[] cw) {
            int i = 0;
            for (int right = size - 1; right >= 1; right -= 2) {
                if (right == 6) {
                    right = 5;
                }
                for (int v = 0; v < size; v++) {
                    for (int j = 0; j < 2; j++) {
                        int x = right - j;
                        boolean up = ((right + 1) & 2) == 0;
                        int y = up ? size - 1 - v : v;
                        if (!fixed[y][x] && i < cw.length * 8) {
                            dark[y][x] = bit(cw[i >>> 3], 7 - (i & 7));
                            i++;
                        }
                    }
                }
            }
        }

        void mask(int m) {
            for (int y = 0; y < size; y++) {
                for (int x = 0; x < size; x++) {
                    boolean inv;
                    switch (m) {
                        case 0: inv = (x + y) % 2 == 0; break;
                        case 1: inv = y % 2 == 0; break;
                        case 2: inv = x % 3 == 0; break;
                        case 3: inv = (x + y) % 3 == 0; break;
                        case 4: inv = (x / 3 + y / 2) % 2 == 0; break;
                        case 5: inv = x * y % 2 + x * y % 3 == 0; break;
                        case 6: inv = (x * y % 2 + x * y % 3) % 2 == 0; break;
                        default: inv = ((x + y) % 2 + x * y % 3) % 2 == 0; break;
                    }
                    if (inv && !fixed[y][x]) {
                        dark[y][x] = !dark[y][x];
                    }
                }
            }
        }

        /** Runs, 2×2 blocks and the dark share (the standard's rules 1, 2, 4) — enough to pick a clean mask. */
        int penalty() {
            int p = 0, darkN = 0;
            for (int y = 0; y < size; y++) {
                int runR = 1, runC = 1;
                for (int x = 0; x < size; x++) {
                    if (dark[y][x]) {
                        darkN++;
                    }
                    if (x > 0) {
                        if (dark[y][x] == dark[y][x - 1]) {
                            runR++;
                            if (runR == 5) p += 3; else if (runR > 5) p++;
                        } else {
                            runR = 1;
                        }
                        if (dark[x][y] == dark[x - 1][y]) {
                            runC++;
                            if (runC == 5) p += 3; else if (runC > 5) p++;
                        } else {
                            runC = 1;
                        }
                    }
                    if (x > 0 && y > 0 && dark[y][x] == dark[y - 1][x] && dark[y][x] == dark[y][x - 1]
                            && dark[y][x] == dark[y - 1][x - 1]) {
                        p += 3;
                    }
                }
            }
            int total = size * size, k = (Math.abs(darkN * 20 - total * 10) + total - 1) / total - 1;
            return p + Math.max(0, k) * 10;
        }
    }
}
