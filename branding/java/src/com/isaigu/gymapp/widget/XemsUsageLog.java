package com.isaigu.gymapp.widget;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/**
 * The machine's use for the studio's accounting (docs/xems-usage-log.md): every procedure this tablet ran — when,
 * how long it worked, which mode and program, which client (0 = a guest) — kept in files/xems_usage.json and sent
 * once a day (POST /v1/usage) while the admin has this tablet ticked as "Отчетен" (the refresh answer's
 * {@code reporting}). Kept locally either way, so ticking a tablet sends what it already did.
 * <p>
 * A training that goes on with the same client is saved again under the same start: the entry is replaced, and only
 * an entry closed for {@link #SETTLE_MS} is sent (the server keeps the first copy it gets, append-only).
 */
public final class XemsUsageLog {
    static final String FILE = "xems_usage.json";
    static final String PREFS = "xems_usage";
    static final String K_REPORTING = "reporting";
    static final String K_SENT_AT = "sent_at";
    static final long SETTLE_MS = 2L * 3600L * 1000L;
    static final long SEND_EVERY_MS = 24L * 3600L * 1000L;
    static final long RETRY_MS = 3L * 3600L * 1000L;
    static final int KEEP = 5000;
    static final int BATCH = 400;

    private static Context app;
    private static volatile boolean sending;

    private XemsUsageLog() {}

    public static void init(Context c) {
        if (c != null && app == null) {
            app = c.getApplicationContext();
        }
    }

    /**
     * One procedure. {@code startMs} identifies it (a later save of the same training replaces it); {@code workS}
     * = seconds the outputs worked; {@code mode} one of manual, auto, ai, deepwave, face, massage, other.
     */
    public static synchronized void record(Context c, long startMs, long endMs, int workS, String mode,
            String program, long clientId, String client, String suit, boolean stopped) {
        init(c);
        if (app == null || startMs <= 0 || endMs < startMs || workS <= 0) {
            return;
        }
        try {
            JSONObject all = read();
            JSONObject e = new JSONObject();
            e.put("id", startMs);
            e.put("end", endMs);
            e.put("work", Math.min(workS, (int) ((endMs - startMs) / 1000L) + 5));
            e.put("mode", mode == null ? "other" : mode);
            e.put("program", program == null ? "" : program);
            e.put("cid", Math.max(0L, clientId));
            e.put("client", clientId > 0 && client != null ? client : "");
            e.put("suit", suit == null ? "" : suit);
            e.put("stopped", stopped);
            all.put(String.valueOf(startMs), e);
            trim(all);
            write(all);
        } catch (Throwable ignored) {
        }
    }

    /** The refresh answer (on its own thread): remember the tick, send when a day has passed. */
    public static void onRefresh(Context c, Object reporting) {
        init(c);
        if (app == null) {
            return;
        }
        boolean on = reporting != null && !"0".equals(String.valueOf(reporting))
                && !"0.0".equals(String.valueOf(reporting)) && !"false".equals(String.valueOf(reporting));
        prefs().edit().putBoolean(K_REPORTING, on).apply();
        if (on) {
            sendIfDue(false);
        }
    }

    public static boolean reporting() {
        return app != null && prefs().getBoolean(K_REPORTING, false);
    }

    /** Off the main thread. {@code force}: now, whatever the day (the admin's "send now" path / tests). */
    static void sendIfDue(boolean force) {
        if (sending || app == null || !reporting()) {
            return;
        }
        long now = System.currentTimeMillis();
        long last = prefs().getLong(K_SENT_AT, 0L);
        if (!force && now - last < SEND_EVERY_MS && now >= last) {
            return;
        }
        sending = true;
        try {
            boolean more = true;
            for (int round = 0; more && round < 10; round++) {
                List<JSONObject> ready = new ArrayList<JSONObject>();
                synchronized (XemsUsageLog.class) {
                    JSONObject all = read();
                    Iterator<String> it = all.keys();
                    while (it.hasNext() && ready.size() < BATCH) {
                        JSONObject e = all.optJSONObject(it.next());
                        if (e != null && now - e.optLong("end") >= SETTLE_MS) {
                            ready.add(e);
                        }
                    }
                }
                if (ready.isEmpty()) {
                    break;
                }
                JSONArray rows = new JSONArray();
                for (int i = 0; i < ready.size(); i++) {
                    rows.put(ready.get(i));
                }
                Map<String, Object> r = XemsLicenseClient.postUsage(app, rows.toString());
                if (!Boolean.TRUE.equals(r.get("ok"))) {
                    prefs().edit().putLong(K_SENT_AT, now - SEND_EVERY_MS + RETRY_MS).apply();
                    return;
                }
                synchronized (XemsUsageLog.class) {
                    JSONObject all = read();
                    for (int i = 0; i < ready.size(); i++) {
                        JSONObject sent = ready.get(i);
                        String k = String.valueOf(sent.optLong("id"));
                        JSONObject cur = all.optJSONObject(k);
                        // saved again after it was read (rare: settled entries do not change): kept for next time
                        if (cur != null && cur.optLong("end") == sent.optLong("end")) {
                            all.remove(k);
                        }
                    }
                    write(all);
                }
                more = ready.size() >= BATCH;
            }
            prefs().edit().putLong(K_SENT_AT, now).apply();
        } catch (Throwable t) {
            prefs().edit().putLong(K_SENT_AT, now - SEND_EVERY_MS + RETRY_MS).apply();
        } finally {
            sending = false;
        }
    }

    /** Waiting to be sent (for the sim / diagnostics). */
    public static synchronized int pending() {
        return app == null ? 0 : read().length();
    }

    private static SharedPreferences prefs() {
        return app.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    private static void trim(JSONObject all) {
        int over = all.length() - KEEP;
        if (over <= 0) {
            return;
        }
        List<Long> ids = new ArrayList<Long>();
        Iterator<String> it = all.keys();
        while (it.hasNext()) {
            try {
                ids.add(Long.valueOf(it.next()));
            } catch (NumberFormatException ignored) {
            }
        }
        java.util.Collections.sort(ids);
        for (int i = 0; i < over && i < ids.size(); i++) {
            all.remove(String.valueOf(ids.get(i)));
        }
    }

    private static JSONObject read() {
        File f = new File(app.getFilesDir(), FILE);
        if (!f.exists()) {
            return new JSONObject();
        }
        FileInputStream in = null;
        try {
            in = new FileInputStream(f);
            byte[] b = new byte[(int) f.length()];
            int n = 0;
            while (n < b.length) {
                int k = in.read(b, n, b.length - n);
                if (k < 0) {
                    break;
                }
                n += k;
            }
            return new JSONObject(new String(b, 0, n, "UTF-8"));
        } catch (Throwable t) {
            return new JSONObject();
        } finally {
            try {
                if (in != null) {
                    in.close();
                }
            } catch (Throwable ignored) {
            }
        }
    }

    private static void write(JSONObject all) {
        File dir = app.getFilesDir();
        File tmp = new File(dir, FILE + ".tmp");
        FileOutputStream out = null;
        try {
            out = new FileOutputStream(tmp);
            out.write(all.toString().getBytes("UTF-8"));
            out.getFD().sync();
            out.close();
            out = null;
            if (!tmp.renameTo(new File(dir, FILE))) {
                tmp.delete();
            }
        } catch (Throwable ignored) {
            try {
                if (out != null) {
                    out.close();
                }
            } catch (Throwable ignored2) {
            }
        }
    }
}
