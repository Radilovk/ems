package com.isaigu.gymapp.wearable.scale;

import android.content.Context;

import com.isaigu.gymapp.wearable.WearableBleDiagLog;
import com.isaigu.gymapp.widget.XemsLicense;
import com.isaigu.gymapp.widget.XemsLicenseToken;

import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

/**
 * The scale's connection log to our server (POST /v1/devlog, kind "scale") when a scale page closes after a link
 * that gave no result — or any Lefu link (owner 2026-12-02: "it sees the scale but does not connect; read the
 * logs"). The log is read from the server's database, no tablet needed. A background thread, best effort.
 */
public final class ScaleLogSend implements Runnable {
    final Context app;

    ScaleLogSend(Context app) {
        this.app = app;
    }

    public static void send(Context c) {
        try {
            Thread t = new Thread(new ScaleLogSend(c.getApplicationContext()), "xems-scale-log");
            t.setDaemon(true);
            t.start();
        } catch (Throwable ignored) {
        }
    }

    /** The scale lines of the diagnostics log (the file, else the memory ring). */
    public static String text(Context c) {
        WearableBleDiagLog.init(c);
        String all = WearableBleDiagLog.readTail(c, "wearable-ble.log", 200000);
        if (all == null || !all.contains("[scale]")) {
            all = WearableBleDiagLog.getRecentText();
        }
        StringBuilder b = new StringBuilder();
        if (all != null) {
            for (String line : all.split("\n")) {
                if (line.contains("scale")) {
                    b.append(line).append('\n');
                }
            }
        }
        return b.toString();
    }

    @Override
    public void run() {
        HttpURLConnection con = null;
        try {
            String token = XemsLicense.token(), base = XemsLicense.server();
            String log = text(app);
            if (token == null || token.length() == 0 || base == null || base.length() == 0 || log.length() == 0) {
                return;
            }
            while (base.endsWith("/")) {
                base = base.substring(0, base.length() - 1);
            }
            if (log.length() > 58000) {
                log = log.substring(log.length() - 58000);
            }
            String body = "{\"device_id\":" + XemsLicenseToken.quote(XemsLicense.deviceId()) + ",\"token\":"
                    + XemsLicenseToken.quote(token) + ",\"kind\":\"scale\",\"text\":" + XemsLicenseToken.quote(log) + "}";
            con = (HttpURLConnection) new URL(base + "/v1/devlog").openConnection();
            con.setRequestMethod("POST");
            con.setConnectTimeout(5000);
            con.setReadTimeout(8000);
            con.setRequestProperty("User-Agent", "XEMS-Android");
            con.setRequestProperty("Content-Type", "application/json; charset=utf-8");
            con.setDoOutput(true);
            OutputStream o = con.getOutputStream();
            o.write(body.getBytes("UTF-8"));
            o.close();
            WearableBleDiagLog.log("scale", "log sent to the server: HTTP " + con.getResponseCode());
        } catch (Throwable t) {
            WearableBleDiagLog.log("scale", "log not sent: " + t);
        } finally {
            if (con != null) {
                con.disconnect();
            }
        }
    }
}
