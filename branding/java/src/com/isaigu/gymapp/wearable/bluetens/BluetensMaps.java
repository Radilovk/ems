package com.isaigu.gymapp.wearable.bluetens;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;

/**
 * The impulse maps on the tablet (owner, 2026-12-01: "not the whole video on the tablet — only the file made for the
 * stimulation"). Pure Java (the offline test reads and writes them). One small file per song / clip — what the music
 * engine heard, never the sound: per 20 ms the level (dB × 100, short), the rhythm and the tone (a byte each) —
 * 4 bytes a bucket, ≈ 12 KB a minute. Keyed by the item ("yt_&lt;id&gt;" for YouTube, "f_&lt;md5&gt;" for a file).
 * Felt level, beat and the pads' programs are worked out again from it in a moment.
 */
public final class BluetensMaps {
    static final int MAGIC = 0x58424D31;                       // "XBM1"

    public static final class Map {
        public String name = "";
        public float[] db, rhythm, tone;
        public int n;
    }

    static final java.util.regex.Pattern YT = java.util.regex.Pattern.compile(
            "(?:youtu\\.be/|[?&]v=|/shorts/|/embed/|/live/|/v/)([A-Za-z0-9_-]{11})(?![A-Za-z0-9_-])");

    private BluetensMaps() {}

    /** "https://youtu.be/…", "…watch?v=…", "/shorts/…", "/live/…", or a bare 11-character id → the id; "" if none. */
    public static String youtubeId(String text) {
        if (text == null) {
            return "";
        }
        String t = text.trim();
        if (t.matches("[A-Za-z0-9_-]{11}")) {
            return t;
        }
        java.util.regex.Matcher m = YT.matcher(t);
        return m.find() ? m.group(1) : "";
    }

    public static String key(String item) {
        if (item.startsWith("yt:")) {
            return "yt1x_" + item.substring(3).replaceAll("[^A-Za-z0-9_-]", "_");   // maps learned at 2× are not trusted
        }
        return "f_" + BluetensShell.md5(BluetensShell.ascii(item)).toLowerCase(java.util.Locale.ROOT);
    }

    static File file(File dir, String key) {
        return new File(dir, key + ".map");
    }

    public static boolean has(File dir, String key) {
        return file(dir, key).isFile();
    }

    public static void save(File dir, String key, String name, float[] db, float[] rhythm, float[] tone, int n)
            throws java.io.IOException {
        dir.mkdirs();
        File tmp = new File(dir, key + ".tmp");
        DataOutputStream o = new DataOutputStream(new BufferedOutputStream(new FileOutputStream(tmp)));
        try {
            o.writeInt(MAGIC);
            o.writeUTF(name != null ? name : "");
            o.writeInt(n);
            for (int i = 0; i < n; i++) {
                o.writeShort((short) Math.max(-32000, Math.min(32000, Math.round(db[i] * 100))));
                o.writeByte(Math.round(Math.max(0f, Math.min(1f, rhythm[i])) * 255));
                o.writeByte(Math.round(Math.max(0f, Math.min(1f, tone[i])) * 255));
            }
        } finally {
            o.close();
        }
        if (!tmp.renameTo(file(dir, key))) {
            throw new java.io.IOException("rename " + tmp);
        }
    }

    /** Null when there is none (or it cannot be read). */
    public static Map load(File dir, String key) {
        File f = file(dir, key);
        if (!f.isFile()) {
            return null;
        }
        DataInputStream in = null;
        try {
            in = new DataInputStream(new BufferedInputStream(new FileInputStream(f)));
            if (in.readInt() != MAGIC) {
                return null;
            }
            Map m = new Map();
            m.name = in.readUTF();
            m.n = in.readInt();
            if (m.n <= 0 || m.n > 1000000) {
                return null;
            }
            m.db = new float[m.n];
            m.rhythm = new float[m.n];
            m.tone = new float[m.n];
            for (int i = 0; i < m.n; i++) {
                m.db[i] = in.readShort() / 100f;
                m.rhythm[i] = (in.readByte() & 0xFF) / 255f;
                m.tone[i] = (in.readByte() & 0xFF) / 255f;
            }
            return m;
        } catch (Throwable t) {
            return null;
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    public static void remove(File dir, String key) {
        file(dir, key).delete();
    }
}
