package eu.xems.vrreport;

import android.app.usage.UsageEvents;
import android.app.usage.UsageStatsManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.os.Build;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Reads the system's usage history since the last report and sends it (docs/xems-usage-log.md §VR):
 * POST /v1/vr/hello once (a key), then POST /v1/vr/usage. Returns true when everything due was sent.
 */
final class Reporter {
    static final String BASE = "https://license.biocode-bg.com";
    static final String AGENT = "1.0";
    static final long FIRST_BACK_MS = 7L * 86400000L;
    static final long GAP_MS = 6L * 86400000L;
    static final int CHUNK = 900;

    private Reporter() {}

    static synchronized boolean run(Context c) throws Exception {
        SharedPreferences p = c.getSharedPreferences("report", Context.MODE_PRIVATE);
        String id = p.getString("id", null);
        if (id == null) {
            byte[] b = new byte[8];
            new SecureRandom().nextBytes(b);
            StringBuilder s = new StringBuilder();
            for (byte x : b) s.append(String.format("%02x", x & 0xFF));
            id = s.toString();
            p.edit().putString("id", id).apply();
        }
        String key = p.getString("key", null);
        if (key == null) {
            JSONObject h = new JSONObject();
            h.put("id", id);
            h.put("model", Build.MANUFACTURER + " " + Build.MODEL);
            h.put("serial", Build.DEVICE);
            h.put("agent", AGENT);
            JSONObject r = post("/v1/vr/hello", h);
            if (!r.optBoolean("ok")) return false;
            key = r.getString("key");
            p.edit().putString("key", key).apply();
        }
        long now = System.currentTimeMillis();
        long covered = p.getLong("covered", 0L);
        long from = covered > 0 ? covered : now - FIRST_BACK_MS;
        boolean gap = covered > 0 && now - covered > GAP_MS;
        if (now - from > FIRST_BACK_MS + 86400000L) from = now - FIRST_BACK_MS - 86400000L;

        UsageStatsManager um = (UsageStatsManager) c.getSystemService(Context.USAGE_STATS_SERVICE);
        UsageEvents ue = um.queryEvents(from, now);
        List<Intervals.Ev> evs = new ArrayList<Intervals.Ev>();
        UsageEvents.Event e = new UsageEvents.Event();
        while (ue.hasNextEvent()) {
            ue.getNextEvent(e);
            evs.add(new Intervals.Ev(e.getTimeStamp(), e.getEventType(), e.getPackageName()));
        }
        Intervals.Result res = Intervals.build(evs, now, c.getPackageName());
        PackageManager pm = c.getPackageManager();
        Map<String, String> labels = new HashMap<String, String>();
        int n = res.spans.size();
        for (int i = 0; i == 0 || i < n; i += CHUNK) {
            JSONArray rows = new JSONArray();
            for (int k = i; k < Math.min(n, i + CHUNK); k++) {
                Intervals.Span s = res.spans.get(k);
                JSONObject o = new JSONObject();
                o.put("kind", s.kind);
                o.put("id", s.start);
                o.put("end", s.end);
                if ("app".equals(s.kind)) {
                    o.put("pkg", s.pkg);
                    o.put("label", label(pm, labels, s.pkg));
                }
                rows.put(o);
            }
            boolean lastChunk = i + CHUNK >= n;
            JSONObject b = new JSONObject();
            b.put("id", id);
            b.put("key", key);
            b.put("agent", AGENT);
            b.put("rows", rows);
            b.put("covered", lastChunk ? res.openFrom : 0L);
            if (gap) b.put("gap", true);
            JSONObject r = post("/v1/vr/usage", b);
            if (!r.optBoolean("ok")) {
                if ("unknown_headset".equals(r.optString("error"))) p.edit().remove("key").apply();
                return false;
            }
        }
        p.edit().putLong("covered", Math.max(covered, res.openFrom)).apply();
        return true;
    }

    private static String label(PackageManager pm, Map<String, String> cache, String pkg) {
        String l = cache.get(pkg);
        if (l != null) return l;
        try {
            l = String.valueOf(pm.getApplicationLabel(pm.getApplicationInfo(pkg, 0)));
        } catch (Throwable t) {
            l = "";
        }
        cache.put(pkg, l);
        return l;
    }

    private static JSONObject post(String path, JSONObject body) throws Exception {
        HttpURLConnection h = (HttpURLConnection) new URL(BASE + path).openConnection();
        h.setConnectTimeout(15000);
        h.setReadTimeout(30000);
        h.setRequestMethod("POST");
        h.setDoOutput(true);
        h.setRequestProperty("Content-Type", "application/json");
        byte[] out = body.toString().getBytes("UTF-8");
        OutputStream os = h.getOutputStream();
        os.write(out);
        os.close();
        int code = h.getResponseCode();
        InputStream in = code < 400 ? h.getInputStream() : h.getErrorStream();
        ByteArrayOutputStream buf = new ByteArrayOutputStream();
        if (in != null) {
            byte[] b = new byte[4096];
            int k;
            while ((k = in.read(b)) > 0) buf.write(b, 0, k);
            in.close();
        }
        h.disconnect();
        String s = buf.toString("UTF-8");
        try {
            return new JSONObject(s);
        } catch (Throwable t) {
            JSONObject o = new JSONObject();
            o.put("ok", false);
            o.put("error", "http " + code);
            return o;
        }
    }
}
