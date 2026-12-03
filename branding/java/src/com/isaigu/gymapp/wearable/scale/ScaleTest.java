package com.isaigu.gymapp.wearable.scale;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.isaigu.gymapp.wearable.WearableBleDiagLog;
import com.isaigu.gymapp.widget.XemsLang;
import com.isaigu.gymapp.widget.XemsLicense;
import com.isaigu.gymapp.widget.XemsLicenseToken;
import com.isaigu.gymapp.widget.XemsUi;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

/**
 * The hidden test mode of the scale page (1.1.634-ai, owner: "a hidden test mode where I mark the situation — before
 * / after water and how much, before / after the toilet, with / without clothes, arms down / up"). Long press on the
 * big weight turns it on. While it is on, every standing is NOT saved to the client's history (a deliberately
 * disturbed reading would move the Kalman filter and the physiological limits) — it goes to this tablet's test log
 * with its raw impedances (every sweep and the merged one), the scale's own fat %, our single-reading fat % and the
 * situation as marked at that moment: posture, toilet, clothes (+ kg), water (ml + minutes since drinking), thirst,
 * minutes since an EMS session, cold hands / feet, a free note. "Изпрати" shares the log as one file (one JSON per
 * line) and posts it to the server's device log (kind "scale"). What the tests are for: docs/xems-scale.md
 * "Test mode".
 */
public final class ScaleTest {
    static final String PREFS = "xems_scale_test", K_ON = "on", K_REC = "rec", K_TAGS = "tags";
    static final int MAX_RECORDS = 400;

    private ScaleTest() {
    }

    static String tr(String bg, String en) {
        return XemsLang.tr(bg, en);
    }

    static SharedPreferences prefs(Context c) {
        return c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    public static boolean on(Context c) {
        return prefs(c).getBoolean(K_ON, false);
    }

    public static void setOn(Context c, boolean on) {
        prefs(c).edit().putBoolean(K_ON, on).apply();
    }

    /** The situation as marked now (persisted: the page can close between "drank" and "+60 min"). */
    public static JSONObject tags(Context c) {
        try {
            return new JSONObject(prefs(c).getString(K_TAGS, "{}"));
        } catch (Throwable t) {
            return new JSONObject();
        }
    }

    static void saveTags(Context c, JSONObject t) {
        prefs(c).edit().putString(K_TAGS, t.toString()).apply();
    }

    public static JSONArray records(Context c) {
        try {
            return new JSONArray(prefs(c).getString(K_REC, "[]"));
        } catch (Throwable t) {
            return new JSONArray();
        }
    }

    public static int count(Context c) {
        return records(c).length();
    }

    public static void clear(Context c) {
        prefs(c).edit().putString(K_REC, "[]").apply();
    }

    static JSONArray arr(double[] v) throws org.json.JSONException {
        JSONArray a = new JSONArray();
        for (double x : v) {
            a.put(Double.isNaN(x) ? JSONObject.NULL : (Object) Double.valueOf(Math.round(x * 10) / 10.0));
        }
        return a;
    }

    /** The situation of a record at time t: the stored tags + the minutes since drinking / the EMS session. */
    static JSONObject snapshot(JSONObject tags, long t) throws org.json.JSONException {
        JSONObject s = new JSONObject(tags.toString());
        long dr = tags.optLong("drinkT", 0), ems = tags.optLong("emsT", 0);
        if (dr > 0) {
            s.put("drinkMin", Math.round((t - dr) / 6000.0) / 10.0);
        }
        if (ems > 0) {
            s.put("emsMin", Math.round((t - ems) / 6000.0) / 10.0);
        }
        s.remove("drinkT");
        s.remove("emsT");
        return s;
    }

    /**
     * One sweep of a standing: the standing's record (key {@code standing}) is created by its first sweep, every
     * further sweep is appended and the merged reading replaces the previous merge. Returns the record's number.
     */
    public static int record(Context c, long standing, long userId, boolean male, int age, int heightCm,
            ScaleProtocol.Reading sweep, ScaleProtocol.Reading merged, int n) {
        try {
            JSONArray rs = records(c);
            JSONObject r = null;
            int at = -1;
            for (int i = rs.length() - 1; i >= 0 && i >= rs.length() - 3; i--) {
                if (rs.getJSONObject(i).optLong("s") == standing) {
                    r = rs.getJSONObject(i);
                    at = i;
                    break;
                }
            }
            long now = System.currentTimeMillis();
            if (r == null) {
                r = new JSONObject();
                r.put("s", standing);
                r.put("u", userId);
                r.put("sex", male ? "m" : "f");
                r.put("age", age);
                r.put("h", heightCm);
                r.put("tags", snapshot(tags(c), now));
                r.put("sw", new JSONArray());
            }
            ScaleProtocol.Reading m = merged != null ? merged : sweep;
            r.put("t", now);
            r.put("dev", m.lefu > 0 ? "lefu" + m.lefu : m.single ? "single" : "icomon");
            r.put("kg", Math.round(m.weightKg * 100) / 100.0);
            r.put("n", n);
            if (m.bpm > 0) {
                r.put("bpm", m.bpm);
            }
            if (!Double.isNaN(m.scaleFatPct)) {
                r.put("scaleFat", m.scaleFatPct);
            }
            r.put("z20", arr(m.z20));
            r.put("z100", arr(m.z100));
            double f = ScaleModel.fatPct(m, male, age, heightCm);
            if (!Double.isNaN(f)) {
                r.put("fatRaw", Math.round(f * 10) / 10.0);
            }
            JSONObject s = new JSONObject();
            s.put("kg", Math.round(sweep.weightKg * 100) / 100.0);
            s.put("z20", arr(sweep.z20));
            s.put("z100", arr(sweep.z100));
            r.getJSONArray("sw").put(s);
            if (at < 0) {
                rs.put(r);
                at = rs.length() - 1;
            } else {
                rs.put(at, r);
            }
            if (rs.length() > MAX_RECORDS) {
                JSONArray keep = new JSONArray();
                for (int i = rs.length() - MAX_RECORDS; i < rs.length(); i++) {
                    keep.put(rs.get(i));
                }
                rs = keep;
                at = rs.length() - 1;
            }
            prefs(c).edit().putString(K_REC, rs.toString()).apply();
            WearableBleDiagLog.log("scale", "TEST #" + (at + 1) + " " + r.optJSONObject("tags") + " " + m.weightKg);
            return at + 1;
        } catch (Throwable t) {
            WearableBleDiagLog.log("scale", "TEST not recorded: " + t);
            return -1;
        }
    }

    /** The situation in words, for the status line ("ръце долу · след вода 500 мл, 15 мин · жаден"). */
    public static String label(JSONObject s) {
        StringBuilder b = new StringBuilder();
        int pose = s.optInt("pose", -1);
        if (pose >= 0) {
            add(b, Panel.pick(POSE[pose]));
        }
        int wc = s.optInt("toilet", -1);
        if (wc >= 0) {
            add(b, Panel.pick(TOILET[wc]));
        }
        int cl = s.optInt("clothes", -1);
        if (cl == 0) {
            add(b, tr("без дрехи", "no clothes"));
        } else if (cl == 1) {
            add(b, tr("с дрехи", "clothes") + (s.has("clothesKg") ? " " + s.optDouble("clothesKg") + tr(" кг", " kg")
                    : ""));
        }
        if (s.optBoolean("preWater")) {
            add(b, tr("преди вода", "before water"));
        }
        if (s.optInt("drinkMl", 0) > 0) {
            add(b, tr("вода ", "water ") + s.optInt("drinkMl") + tr(" мл", " ml") + (s.has("drinkMin") ? ", "
                    + Math.round(s.optDouble("drinkMin")) + tr(" мин", " min") : ""));
        }
        if (s.optBoolean("thirsty")) {
            add(b, tr("жаден", "thirsty"));
        }
        if (s.has("emsMin")) {
            add(b, tr("след EMS ", "after EMS ") + Math.round(s.optDouble("emsMin")) + tr(" мин", " min"));
        }
        if (s.optBoolean("coldHands")) {
            add(b, tr("студени ръце", "cold hands"));
        }
        if (s.optBoolean("coldFeet")) {
            add(b, tr("студени крака", "cold feet"));
        }
        String note = s.optString("note", "");
        if (note.length() > 0) {
            add(b, note);
        }
        return b.length() == 0 ? tr("без отметки", "nothing marked") : b.toString();
    }

    static void add(StringBuilder b, String s) {
        if (b.length() > 0) {
            b.append(" · ");
        }
        b.append(s);
    }

    static final String[] POSE = {tr0("ръце долу", "arms down"), tr0("ръце вдигнати", "arms raised")};
    static final String[] TOILET = {tr0("преди тоалетна", "before toilet"), tr0("след · урина", "after · urine"),
            tr0("след · изхождане", "after · stool"), tr0("след · двете", "after · both")};

    static String tr0(String bg, String en) {
        return bg + "\u0000" + en;
    }

    /** The whole log as text: a header, then one JSON object per line. */
    public static String text(Context c) {
        JSONArray rs = records(c);
        StringBuilder b = new StringBuilder("XEMS-SCALE-TEST 1 · " + rs.length() + "\n");
        for (int i = 0; i < rs.length(); i++) {
            b.append(rs.optJSONObject(i)).append('\n');
        }
        return b.toString();
    }

    /** Share the log as a file and post it to the server's device log. */
    public static void send(Activity a) {
        String txt = text(a);
        try {
            Thread t = new Thread(new Post(a.getApplicationContext(), txt), "xems-scale-test");
            t.setDaemon(true);
            t.start();
        } catch (Throwable ignored) {
        }
        ScaleShare.send(a, "xems-scale-test-" + new java.text.SimpleDateFormat("yyyyMMdd-HHmm", java.util.Locale.US)
                .format(new java.util.Date()) + ".txt", "text/plain", txt.getBytes(java.nio.charset.Charset
                .forName("UTF-8")), "XEMS scale test");
    }

    /** POST /v1/devlog (kind "scale"), in pieces under the server's 60 000 characters. */
    static final class Post implements Runnable {
        final Context app;
        final String text;

        Post(Context app, String text) {
            this.app = app;
            this.text = text;
        }

        @Override
        public void run() {
            String[] lines = text.split("\n");
            StringBuilder part = new StringBuilder();
            int n = 0;
            for (String line : lines) {
                if (part.length() + line.length() > 55000 && part.length() > 0) {
                    post(part.toString());
                    part.setLength(0);
                    if (++n >= 5) {
                        return;   // the server takes 6 a minute
                    }
                }
                part.append(line).append('\n');
            }
            if (part.length() > 0) {
                post(part.toString());
            }
        }

        void post(String log) {
            HttpURLConnection con = null;
            try {
                String token = XemsLicense.token(), base = XemsLicense.server();
                if (token == null || token.length() == 0 || base == null || base.length() == 0) {
                    return;
                }
                while (base.endsWith("/")) {
                    base = base.substring(0, base.length() - 1);
                }
                String body = "{\"device_id\":" + XemsLicenseToken.quote(XemsLicense.deviceId()) + ",\"token\":"
                        + XemsLicenseToken.quote(token) + ",\"kind\":\"scale\",\"text\":"
                        + XemsLicenseToken.quote("[scale-test]\n" + log) + "}";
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
                WearableBleDiagLog.log("scale", "test log sent: HTTP " + con.getResponseCode());
            } catch (Throwable t) {
                WearableBleDiagLog.log("scale", "test log not sent: " + t);
            } finally {
                if (con != null) {
                    con.disconnect();
                }
            }
        }
    }

    // ================================================================ the panel

    /** The page that holds the panel: told when the mode is switched off. */
    public interface Host {
        void testOff();
    }

    /** The marking panel (shown under the status while the mode is on). Rebuilt on every change. */
    public static final class Panel {
        final Activity a;
        final Host host;
        public final LinearLayout root;
        EditText note;

        public Panel(Activity a, Host host) {
            this.a = a;
            this.host = host;
            root = XemsUi.vertical(a);
            root.setPadding(XemsUi.dp(a, 12), XemsUi.dp(a, 10), XemsUi.dp(a, 12), XemsUi.dp(a, 10));
            root.setBackgroundDrawable(XemsUi.rounded(XemsUi.alpha(XemsUi.AMBER, 0x18), XemsUi.dp(a, 14),
                    XemsUi.alpha(XemsUi.AMBER, 0x99), XemsUi.dp(a, 1)));
            build();
        }

        static String pick(String two) {
            int i = two.indexOf('\u0000');
            return i < 0 ? two : tr(two.substring(0, i), two.substring(i + 1));
        }

        public void build() {
            root.removeAllViews();
            JSONObject t = tags(a);
            LinearLayout head = XemsUi.horizontal(a);
            head.setGravity(Gravity.CENTER_VERTICAL);
            TextView title = XemsUi.text(a, tr("🧪 ТЕСТ · ", "🧪 TEST · ") + count(a) + tr(" записа", " records")
                    + tr(" · не влизат в историята", " · not in the history"), 14, XemsUi.AMBER, true);
            head.addView(title, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            head.addView(button(tr("Изпрати", "Send"), XemsUi.SECONDARY, new Act(this, Act.SEND)));
            head.addView(button(tr("Изчисти", "Clear"), XemsUi.GHOST, new Act(this, Act.CLEAR)));
            head.addView(button(tr("Изключи", "Off"), XemsUi.GHOST, new Act(this, Act.OFF)));
            root.addView(head);

            row(tr("Поза", "Posture"), new String[] {pick(POSE[0]), pick(POSE[1])}, "pose", t.optInt("pose", -1));
            row(tr("Тоалетна", "Toilet"), new String[] {pick(TOILET[0]), pick(TOILET[1]), pick(TOILET[2]),
                    pick(TOILET[3])}, "toilet", t.optInt("toilet", -1));

            LinearLayout[] h = new LinearLayout[1];
            HorizontalScrollView sv = rowHead(tr("Дрехи", "Clothes"), h);
            int cl = t.optInt("clothes", -1);
            chip(h[0], tr("без дрехи", "no clothes"), cl == 0, new Set(this, "clothes", 0));
            chip(h[0], tr("с дрехи", "clothes"), cl == 1, new Set(this, "clothes", 1));
            if (cl == 1) {
                chip(h[0], "−", false, new Kg(this, -0.1));
                TextView kg = XemsUi.text(a, (t.has("clothesKg") ? String.valueOf(t.optDouble("clothesKg")) : "?")
                        + tr(" кг", " kg"), 15, XemsUi.TEXT, true);
                kg.setPadding(XemsUi.dp(a, 6), 0, XemsUi.dp(a, 10), 0);
                h[0].addView(kg);
                chip(h[0], "+", false, new Kg(this, 0.1));
            }
            root.addView(sv, XemsUi.matchWrap(a, 6));

            sv = rowHead(tr("Вода", "Water"), h);
            int ml = t.optInt("drinkMl", 0);
            chip(h[0], tr("преди вода", "before water"), t.optBoolean("preWater"), new Water(this, -1));
            int[] mls = {250, 500, 750, 1000};
            for (int m : mls) {
                chip(h[0], tr("изпих ", "drank ") + m + tr(" мл", " ml"), ml == m, new Water(this, m));
            }
            chip(h[0], tr("жаден", "thirsty"), t.optBoolean("thirsty"), new Flag(this, "thirsty"));
            if (ml > 0 && t.optLong("drinkT") > 0) {
                TextView since = XemsUi.text(a, "  " + Math.round((System.currentTimeMillis() - t.optLong("drinkT"))
                        / 60000.0) + tr(" мин от пиенето", " min since drinking"), 13, XemsUi.MUTED, false);
                h[0].addView(since);
            }
            root.addView(sv, XemsUi.matchWrap(a, 6));

            sv = rowHead(tr("Тяло", "Body"), h);
            chip(h[0], t.optLong("emsT") > 0 ? tr("след EMS ", "after EMS ") + Math.round((System.currentTimeMillis()
                    - t.optLong("emsT")) / 60000.0) + tr(" мин", " min") : tr("EMS току-що свърши", "EMS just ended"),
                    t.optLong("emsT") > 0, new Ems(this));
            chip(h[0], tr("студени ръце", "cold hands"), t.optBoolean("coldHands"), new Flag(this, "coldHands"));
            chip(h[0], tr("студени крака", "cold feet"), t.optBoolean("coldFeet"), new Flag(this, "coldFeet"));
            chip(h[0], tr("нулирай всичко", "reset all"), false, new Act(this, Act.RESET));
            root.addView(sv, XemsUi.matchWrap(a, 6));

            note = new EditText(a);
            note.setSingleLine(true);
            note.setTextSize(14);
            note.setTextColor(XemsUi.TEXT);
            note.setHintTextColor(XemsUi.MUTED);
            note.setHint(tr("бележка (по желание) — напр. „след душ“", "note (optional) — e.g. \"after a shower\""));
            note.setText(t.optString("note", ""));
            note.addTextChangedListener(new Note(this));
            root.addView(note, XemsUi.matchWrap(a, 4));
            TextView now = XemsUi.text(a, tr("Сега се записва: ", "Recording now: ") + label(snapshotNow()), 13,
                    XemsUi.TEXT, false);
            root.addView(now, XemsUi.matchWrap(a, 4));
        }

        JSONObject snapshotNow() {
            try {
                return snapshot(tags(a), System.currentTimeMillis());
            } catch (Throwable t) {
                return new JSONObject();
            }
        }

        TextView button(String label, int style, View.OnClickListener l) {
            TextView b = XemsUi.button(a, label, style);
            b.setOnClickListener(l);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.leftMargin = XemsUi.dp(a, 6);
            b.setLayoutParams(lp);
            return b;
        }

        HorizontalScrollView rowHead(String label, LinearLayout[] holder) {
            HorizontalScrollView sv = XemsUi.chipRow(a, holder);
            holder[0].setGravity(Gravity.CENTER_VERTICAL);
            TextView l = XemsUi.text(a, label, 13, XemsUi.MUTED, true);
            l.setMinWidth(XemsUi.dp(a, 70));
            holder[0].addView(l);
            return sv;
        }

        void row(String label, String[] names, String key, int sel) {
            LinearLayout[] h = new LinearLayout[1];
            HorizontalScrollView sv = rowHead(label, h);
            for (int i = 0; i < names.length; i++) {
                chip(h[0], names[i], sel == i, new Set(this, key, i));
            }
            root.addView(sv, XemsUi.matchWrap(a, 6));
        }

        void chip(LinearLayout row, String label, boolean selected, View.OnClickListener l) {
            TextView c = XemsUi.chip(a, label, selected, XemsUi.AMBER);
            c.setOnClickListener(l);
            XemsUi.addChip(a, row, c);
        }

        void change(String key, Object v) {
            JSONObject t = tags(a);
            try {
                if (v == null) {
                    t.remove(key);
                } else {
                    t.put(key, v);
                }
            } catch (Throwable ignored) {
            }
            saveTags(a, t);
            build();
        }
    }

    /** One choice of a group: tapping the selected one clears the group. */
    static final class Set implements View.OnClickListener {
        final Panel p;
        final String key;
        final int v;

        Set(Panel p, String key, int v) {
            this.p = p;
            this.key = key;
            this.v = v;
        }

        @Override
        public void onClick(View view) {
            XemsUi.haptic(view);
            p.change(key, tags(p.a).optInt(key, -1) == v ? null : (Object) Integer.valueOf(v));
        }
    }

    static final class Flag implements View.OnClickListener {
        final Panel p;
        final String key;

        Flag(Panel p, String key) {
            this.p = p;
            this.key = key;
        }

        @Override
        public void onClick(View view) {
            XemsUi.haptic(view);
            p.change(key, tags(p.a).optBoolean(key) ? null : (Object) Boolean.TRUE);
        }
    }

    /** Clothes kg ± 0.1 (weigh them on the scale first). */
    static final class Kg implements View.OnClickListener {
        final Panel p;
        final double d;

        Kg(Panel p, double d) {
            this.p = p;
            this.d = d;
        }

        @Override
        public void onClick(View view) {
            XemsUi.haptic(view);
            double k = tags(p.a).optDouble("clothesKg", 0.5) + d;
            p.change("clothesKg", Double.valueOf(Math.max(0, Math.round(k * 10) / 10.0)));
        }
    }

    /** "Before water" (−1) or "drank N ml" — the clock starts at the tap. */
    static final class Water implements View.OnClickListener {
        final Panel p;
        final int ml;

        Water(Panel p, int ml) {
            this.p = p;
            this.ml = ml;
        }

        @Override
        public void onClick(View view) {
            XemsUi.haptic(view);
            JSONObject t = tags(p.a);
            try {
                if (ml < 0) {
                    boolean was = t.optBoolean("preWater");
                    t.remove("drinkMl");
                    t.remove("drinkT");
                    if (was) {
                        t.remove("preWater");
                    } else {
                        t.put("preWater", true);
                    }
                } else if (t.optInt("drinkMl", 0) == ml) {
                    t.remove("drinkMl");
                    t.remove("drinkT");
                } else {
                    t.remove("preWater");
                    t.put("drinkMl", ml);
                    t.put("drinkT", System.currentTimeMillis());
                }
            } catch (Throwable ignored) {
            }
            saveTags(p.a, t);
            p.build();
        }
    }

    /** "EMS just ended": the clock starts; a second tap stops it. */
    static final class Ems implements View.OnClickListener {
        final Panel p;

        Ems(Panel p) {
            this.p = p;
        }

        @Override
        public void onClick(View view) {
            XemsUi.haptic(view);
            p.change("emsT", tags(p.a).optLong("emsT") > 0 ? null : (Object) Long.valueOf(System.currentTimeMillis()));
        }
    }

    static final class Note implements TextWatcher {
        final Panel p;

        Note(Panel p) {
            this.p = p;
        }

        @Override
        public void beforeTextChanged(CharSequence s, int start, int count, int after) {
        }

        @Override
        public void onTextChanged(CharSequence s, int start, int before, int count) {
        }

        @Override
        public void afterTextChanged(Editable s) {
            JSONObject t = tags(p.a);
            try {
                String v = s.toString().trim();
                if (v.length() == 0) {
                    t.remove("note");
                } else {
                    t.put("note", v);
                }
            } catch (Throwable ignored) {
            }
            saveTags(p.a, t);   // no rebuild: the field keeps the focus
        }
    }

    static final class Act implements View.OnClickListener {
        static final int SEND = 0, CLEAR = 1, OFF = 2, RESET = 3;
        final Panel p;
        final int what;

        Act(Panel p, int what) {
            this.p = p;
            this.what = what;
        }

        @Override
        public void onClick(View view) {
            XemsUi.haptic(view);
            if (what == SEND) {
                send(p.a);
            } else if (what == CLEAR) {
                clear(p.a);
                p.build();
            } else if (what == RESET) {
                saveTags(p.a, new JSONObject());
                p.build();
            } else {
                setOn(p.a, false);
                p.host.testOff();
            }
        }
    }
}
