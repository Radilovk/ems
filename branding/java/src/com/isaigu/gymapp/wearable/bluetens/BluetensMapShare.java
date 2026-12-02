package com.isaigu.gymapp.wearable.bluetens;

import com.isaigu.gymapp.widget.XemsLicense;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

/**
 * The shared library of YouTube clips' impulse maps on the licence server (server/src/maps.js; owner, 2026-12-02:
 * "learning in seconds"). A map is numbers — what the music engine heard per 20 ms — never the sound. Before a clip is
 * learned, the library is asked; after it is learned (or read from its file), the map goes there for every tablet.
 * Blocking calls: run them off the main thread.
 */
final class BluetensMapShare {
    static final int TIMEOUT_MS = 8000;

    private BluetensMapShare() {}

    static String base() {
        String b = XemsLicense.server();
        if (b == null) {
            return null;
        }
        while (b.endsWith("/")) {
            b = b.substring(0, b.length() - 1);
        }
        return b.length() > 0 ? b : null;
    }

    /** The library's map of a clip, written to {@code into}; true when there was one (and it reads as a map). */
    static boolean fetch(String id, File dir, String key) {
        String b = base();
        if (b == null) {
            return false;
        }
        HttpURLConnection c = null;
        try {
            c = (HttpURLConnection) new URL(b + "/v1/maps/yt/" + id).openConnection();
            c.setConnectTimeout(TIMEOUT_MS);
            c.setReadTimeout(TIMEOUT_MS * 2);
            c.setRequestProperty("User-Agent", "XEMS-Android");
            if (c.getResponseCode() != 200) {
                return false;
            }
            InputStream in = c.getInputStream();
            ByteArrayOutputStream o = new ByteArrayOutputStream();
            byte[] buf = new byte[16384];
            int n;
            while ((n = in.read(buf)) > 0) {
                o.write(buf, 0, n);
            }
            in.close();
            dir.mkdirs();
            File tmp = new File(dir, key + ".net");
            java.io.FileOutputStream f = new java.io.FileOutputStream(tmp);
            f.write(o.toByteArray());
            f.close();
            File to = new File(dir, key + ".map");
            if (!tmp.renameTo(to)) {
                tmp.delete();
                return false;
            }
            if (BluetensMaps.load(dir, key) == null) {
                to.delete();                                  // not a map after all
                return false;
            }
            return true;
        } catch (Throwable t) {
            return false;
        } finally {
            if (c != null) {
                c.disconnect();
            }
        }
    }

    /** The tablet's map of a clip to the library (with its licence); false when it could not go. */
    static boolean send(String id, File dir, String key) {
        String b = base();
        String token = XemsLicense.token();
        File f = new File(dir, key + ".map");
        if (b == null || token == null || token.length() == 0 || !f.isFile()) {
            return false;
        }
        HttpURLConnection c = null;
        try {
            byte[] body = new byte[(int) f.length()];
            FileInputStream in = new FileInputStream(f);
            int at = 0;
            while (at < body.length) {
                int r = in.read(body, at, body.length - at);
                if (r < 0) {
                    break;
                }
                at += r;
            }
            in.close();
            c = (HttpURLConnection) new URL(b + "/v1/maps/yt/" + id).openConnection();
            c.setRequestMethod("PUT");
            c.setDoOutput(true);
            c.setConnectTimeout(TIMEOUT_MS);
            c.setReadTimeout(TIMEOUT_MS * 2);
            c.setRequestProperty("User-Agent", "XEMS-Android");
            c.setRequestProperty("Content-Type", "application/octet-stream");
            c.setRequestProperty("X-Xems-Token", token);
            c.setRequestProperty("X-Xems-Device", XemsLicense.deviceId());
            c.setFixedLengthStreamingMode(body.length);
            OutputStream o = c.getOutputStream();
            o.write(body);
            o.close();
            return c.getResponseCode() == 200;
        } catch (Throwable t) {
            return false;
        } finally {
            if (c != null) {
                c.disconnect();
            }
        }
    }
}
