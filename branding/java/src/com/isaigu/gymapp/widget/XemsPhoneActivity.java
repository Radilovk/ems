package com.isaigu.gymapp.widget;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.Calendar;
import java.util.LinkedHashSet;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/**
 * The client's own phone before the training: steps so far, last night's sleep, resting pulse and HRV against the
 * client's 14-day norm, workouts. The studio's booking app (XB-Studio, Health Connect, only after the client says yes)
 * sends one day summary a few times before the booked hour; the booking server forwards it to the license server; the
 * tablet takes it with the profile inbox poll that already runs on events (XemsClientSync: no new request).
 * <p>
 * Kept by the card hashes (XemsDossier: e-mail / the phone's last 9 digits), 3 days. Only today's day is used: the
 * client step shows a line, and "Как е днес" starts pre-marked with what the day says (the server's hints) — the
 * trainer and the client confirm or untick; the states only soften the session (AiPersonal).
 */
public final class XemsPhoneActivity {
    static final String PREFS = "xems_phone_activity";
    static final long KEEP_MS = 3 * 86400000L;

    private XemsPhoneActivity() {}

    /** Today's day from the client's phone. */
    public static final class Day {
        /** AiPersonal.TODAY keys the day suggests (t_sleep, t_active, t_stress). */
        public final Set<String> hints = new LinkedHashSet<String>();
        /** "📱 Телефонът (към 14:05): 8 400 крачки · сън 5,5 ч · …" for the client step. */
        public String line = "";
        /** The client tapped "Пристигнах" in the app. */
        public boolean checkin;
    }

    static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    /** The inbox cursor: XemsClientSync adds it to the profile pull. */
    public static String pullField(Context c) {
        if (c == null) {
            return "";
        }
        return ",\"activity\":{\"since\":" + prefs(c).getLong("since", 0) + "}";
    }

    /** The inbox answer's "activity" (oldest first) → kept by hash; a "forget" removes the client's days. */
    public static void apply(Context c, JSONArray a) {
        if (c == null || a == null) {
            return;
        }
        SharedPreferences p = prefs(c);
        Map<String, ?> all = p.getAll();
        SharedPreferences.Editor e = p.edit();
        java.util.HashMap<String, String> put = new java.util.HashMap<String, String>();
        long since = p.getLong("since", 0);
        for (int i = 0; i < a.length(); i++) {
            JSONObject it = a.optJSONObject(i);
            if (it == null) {
                continue;
            }
            since = Math.max(since, it.optLong("t"));
            String ek = it.optString("ek", "");
            String pk = it.optString("pk", "");
            String[] keys = {ek.length() > 0 ? "e" + ek : null, pk.length() > 0 ? "p" + pk : null};
            for (String k : keys) {
                if (k == null) {
                    continue;
                }
                if (it.optBoolean("forget")) {
                    put.remove(k);
                    e.remove(k);
                    continue;
                }
                String was = put.containsKey(k) ? put.get(k) : (all.get(k) instanceof String ? (String) all.get(k) : null);
                if (was != null && it.optString("day", "").compareTo(dayOf(was)) < 0) {
                    continue;                                   // an older day changed late: today's stays
                }
                String v = it.toString();
                put.put(k, v);
                e.putString(k, v);
            }
        }
        e.putLong("since", since);
        long old = System.currentTimeMillis() / 1000L - KEEP_MS / 1000L;
        for (Map.Entry<String, ?> en : all.entrySet()) {
            String k = en.getKey();
            if (!put.containsKey(k) && en.getValue() instanceof String && tOf((String) en.getValue()) < old) {
                e.remove(k);
            }
        }
        e.apply();
    }

    /** Today's summary for the client with this e-mail / phone, or null. */
    public static Day today(Context c, String email, String phone) {
        if (c == null) {
            return null;
        }
        try {
            SharedPreferences p = prefs(c);
            String ek = XemsDossier.emailHash(email);
            String pk = XemsDossier.phoneHash(phone);
            String v = null;
            String today = todayKey();
            String[] keys = {ek.length() > 0 ? "e" + ek : null, pk.length() > 0 ? "p" + pk : null};
            for (String k : keys) {
                String s = k != null ? p.getString(k, null) : null;
                if (s != null && today.equals(dayOf(s)) && (v == null || tOf(s) > tOf(v))) {
                    v = s;
                }
            }
            return v != null ? dayFrom(new JSONObject(v)) : null;
        } catch (Throwable t) {
            return null;
        }
    }

    /**
     * The newest summary of this client from the last 48 h as it came ({t, day, a: {…}}), whichever day it is of, or null
     * — the last-48-hours window (wearable/DayScreen) judges it itself.
     */
    public static JSONObject last(Context c, String email, String phone) {
        if (c == null) {
            return null;
        }
        try {
            SharedPreferences p = prefs(c);
            String ek = XemsDossier.emailHash(email);
            String pk = XemsDossier.phoneHash(phone);
            String v = null;
            String[] keys = {ek.length() > 0 ? "e" + ek : null, pk.length() > 0 ? "p" + pk : null};
            for (String k : keys) {
                String s = k != null ? p.getString(k, null) : null;
                if (s != null && (v == null || tOf(s) > tOf(v))) {
                    v = s;
                }
            }
            if (v == null || System.currentTimeMillis() / 1000L - tOf(v) > 2 * 86400L) {
                return null;
            }
            JSONObject o = new JSONObject(v);
            o.put("today", todayKey().equals(dayOf(v)));
            return o;
        } catch (Throwable t) {
            return null;
        }
    }

    static Day dayFrom(JSONObject it) {
        Day d = new Day();
        JSONArray h = it.optJSONArray("hints");
        for (int i = 0; h != null && i < h.length(); i++) {
            String k = h.optString(i, "");
            if ("t_sleep".equals(k) || "t_active".equals(k) || "t_stress".equals(k)) {
                d.hints.add(k);
            }
        }
        d.checkin = it.optLong("checkin") > 0;
        d.line = line(it.optJSONObject("a"), it.optLong("t") * 1000L);
        return d;
    }

    /** "📱 Телефонът към 14:05: 8 400 крачки · сън 5,5 ч · пулс в покой 62 (норма 56) · HRV 38 (норма 45) · тренировка 45 мин". */
    static String line(JSONObject a, long atMs) {
        if (a == null) {
            return "";
        }
        StringBuilder b = new StringBuilder();
        int steps = a.optInt("steps", -1);
        if (steps >= 0) {
            add(b, group(steps) + XemsLang.tr(" крачки", " steps"));
        }
        double sleep = a.optDouble("sleep", 0);
        if (sleep > 0) {
            add(b, XemsLang.tr("сън ", "sleep ") + oneDec(sleep) + XemsLang.tr(" ч", " h"));
        }
        int rhr = a.optInt("rhr", 0);
        if (rhr > 0) {
            int n = a.optInt("rhr14", 0);
            add(b, XemsLang.tr("пулс в покой ", "resting pulse ") + rhr
                    + (n > 0 ? XemsLang.tr(" (норма ", " (usual ") + n + ")" : ""));
        }
        int hrv = a.optInt("hrv", 0);
        if (hrv > 0) {
            int n = a.optInt("hrv14", 0);
            add(b, "HRV " + hrv + (n > 0 ? XemsLang.tr(" (норма ", " (usual ") + n + ")" : ""));
        }
        JSONArray ws = a.optJSONArray("workouts");
        int min = 0;
        for (int i = 0; ws != null && i < ws.length(); i++) {
            JSONObject w = ws.optJSONObject(i);
            if (w != null && atMs - w.optLong("end") < 2 * 86400000L) {
                min += w.optInt("min", 0);
            }
        }
        if (min > 0) {
            add(b, XemsLang.tr("тренировка ", "workout ") + min + XemsLang.tr(" мин за 48 ч", " min in 48 h"));
        }
        if (b.length() == 0) {
            return "";
        }
        Calendar cal = Calendar.getInstance();
        cal.setTimeInMillis(atMs);
        String at = String.format(Locale.ROOT, "%d:%02d", cal.get(Calendar.HOUR_OF_DAY), cal.get(Calendar.MINUTE));
        return XemsLang.tr("📱 Телефонът към " + at + ": ", "📱 Phone at " + at + ": ") + b;
    }

    private static void add(StringBuilder b, String s) {
        b.append(b.length() > 0 ? " · " : "").append(s);
    }

    /** 8400 → "8 400" (no-break space). */
    static String group(int n) {
        String s = String.valueOf(n);
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            if (i > 0 && (s.length() - i) % 3 == 0) {
                b.append(' ');
            }
            b.append(s.charAt(i));
        }
        return b.toString();
    }

    static String oneDec(double v) {
        long t = Math.round(v * 10);
        String s = (t / 10) + (t % 10 != 0 ? XemsLang.tr(",", ".") + (t % 10) : "");
        return s;
    }

    static String todayKey() {
        Calendar cal = Calendar.getInstance();
        return String.format(Locale.ROOT, "%04d-%02d-%02d", cal.get(Calendar.YEAR), cal.get(Calendar.MONTH) + 1,
                cal.get(Calendar.DAY_OF_MONTH));
    }

    private static String dayOf(String json) {
        try {
            return new JSONObject(json).optString("day", "");
        } catch (Throwable t) {
            return "";
        }
    }

    private static long tOf(String json) {
        try {
            return new JSONObject(json).optLong("t");
        } catch (Throwable t) {
            return 0;
        }
    }
}
