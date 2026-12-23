package com.isaigu.gymapp.wearable.scale;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONArray;
import org.json.JSONObject;

/**
 * The client's scale measurements on this tablet (prefs "xems_scale", key m&lt;userId&gt; = JSON array, oldest
 * first, at most {@link #KEEP}). Raw impedances are kept with the result, so a better formula can recompute the
 * history later. Also remembers the scale's address so the next search finds it at once.
 */
public final class ScaleStore {
    static final String PREFS = "xems_scale";
    static final int KEEP = 120;
    /** A measurement older than this no longer stands for the client's body today. */
    public static final long FRESH_MS = 60L * 24 * 3600 * 1000;

    private ScaleStore() {}

    static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    /** Everything kept for one id (the guest's temporary weigh-in, ai/AiGuestScale): measurements, typed weight, height. */
    public static void forget(Context c, long userId) {
        if (c != null) {
            prefs(c).edit().remove("m" + userId).remove("wm" + userId).remove("h" + userId)
                    .remove(ScaleUploader.SENT + userId).remove(ScaleUploader.DELETED + userId).apply();
        }
    }

    public static JSONArray list(Context c, long userId) {
        try {
            return new JSONArray(prefs(c).getString("m" + userId, "[]"));
        } catch (Throwable t) {
            return new JSONArray();
        }
    }

    /** The newest measurement, or null. */
    public static JSONObject latest(Context c, long userId) {
        JSONArray a = c != null ? list(c, userId) : new JSONArray();
        return a.length() > 0 ? a.optJSONObject(a.length() - 1) : null;
    }

    /** The one before the newest (for the change since last time), or null. */
    public static JSONObject previous(Context c, long userId) {
        JSONArray a = list(c, userId);
        return a.length() > 1 ? a.optJSONObject(a.length() - 2) : null;
    }

    /** Body fat % of a fresh measurement; NaN when there is none. */
    public static double freshFatPct(Context c, long userId) {
        JSONObject m = c != null ? latest(c, userId) : null;
        if (m == null || System.currentTimeMillis() - m.optLong("t") > FRESH_MS) {
            return Double.NaN;
        }
        double f = m.optDouble("fat", Double.NaN);
        return f > 2 && f < 70 ? f : Double.NaN;
    }

    /**
     * Weight of a fresh measurement; NaN when there is none or when a weight typed in the card (client form /
     * booking app) is newer — the last entry wins, typed or weighed (owner, 1.1.458).
     */
    public static double freshWeight(Context c, long userId) {
        JSONObject m = c != null ? latest(c, userId) : null;
        if (m == null || System.currentTimeMillis() - m.optLong("t") > FRESH_MS || typedAt(c, userId) > m.optLong("t")) {
            return Double.NaN;
        }
        double w = m.optDouble("w", Double.NaN);
        return w >= 20 && w <= 250 ? w : Double.NaN;
    }

    /** When the weight was last typed in the card (XemsLocalUserForm, XemsClientSync); 0 = never. */
    public static long typedAt(Context c, long userId) {
        return c != null ? prefs(c).getLong("wm" + userId, 0) : 0;
    }

    /** Readiness of today's measurement (at most 12 h old) against the client's baseline; null without one. */
    public static ScaleInsight.Readiness readinessToday(Context c, long userId) {
        JSONArray a = c != null ? list(c, userId) : new JSONArray();
        if (a.length() == 0) {
            return null;
        }
        JSONObject m = a.optJSONObject(a.length() - 1);
        if (m == null || System.currentTimeMillis() - m.optLong("t") > ScaleInsight.TODAY_MS) {
            return null;
        }
        ScaleInsight.Readiness r = ScaleInsight.readiness(a, a.length() - 1);
        return r.known() ? r : null;
    }

    /** Body fat % per suit channel from a fresh measurement; null without one. */
    public static double[] freshChannelFat(Context c, long userId) {
        JSONObject m = c != null ? latest(c, userId) : null;
        if (m == null || System.currentTimeMillis() - m.optLong("t") > FRESH_MS) {
            return null;
        }
        return ScaleInsight.channelFat(m);
    }

    /** The newest measurement if it is still fresh (60 days), else null. */
    public static JSONObject fresh(Context c, long userId) {
        JSONObject m = c != null ? latest(c, userId) : null;
        return m != null && System.currentTimeMillis() - m.optLong("t") <= FRESH_MS && m.has("fat") ? m : null;
    }

    static JSONArray arr(double[] v) throws org.json.JSONException {
        JSONArray a = new JSONArray();
        for (double d : v) {
            a.put(Double.isNaN(d) ? JSONObject.NULL : (Object) Double.valueOf(Math.round(d * 100) / 100.0));
        }
        return a;
    }

    public static JSONObject toJson(ScaleProtocol.Reading r, ScaleBody b, long nowMs) throws org.json.JSONException {
        JSONObject o = new JSONObject();
        o.put("t", nowMs);
        o.put("w", Math.round(r.weightKg * 100) / 100.0);
        o.put("z20", arr(r.z20));
        o.put("z100", arr(r.z100));
        if (!Double.isNaN(r.scaleFatPct)) {
            o.put("sfat", r.scaleFatPct);
        }
        if (r.single) {
            o.put("f1", 1);
        }
        if (r.lefu > 0) {
            o.put("lf", r.lefu);
        }
        if (r.bpm > 0) {
            o.put("hr", r.bpm);
        }
        if (b != null) {
            o.put("fat", b.fatPct);
            o.put("fatKg", b.fatKg);
            o.put("lean", b.leanKg);
            o.put("water", b.waterPct);
            o.put("muscle", b.muscleKg);
            o.put("skel", b.skeletalPct);
            o.put("bone", b.boneKg);
            o.put("prot", b.proteinPct);
            o.put("visc", b.visceral);
            o.put("subc", b.subcutPct);
            o.put("bmr", b.bmr);
            o.put("bage", b.bodyAge);
            o.put("bmi", b.bmi);
            o.put("segFat", arr(b.segFatKg));
            o.put("segMus", arr(b.segMuscleKg));
        }
        return o;
    }

    /**
     * Appends the measurement through {@link ScaleModel} (sex-aware, smoothed against the client's history); the
     * stored object (with "t"), or null when it could not be written.
     */
    public static JSONObject save(Context c, long userId, ScaleProtocol.Reading r, boolean male, int age,
            int heightCm) {
        return save(c, userId, r, male, age, heightCm, 1);
    }

    /** As {@link #save}, for a reading merged from {@code steps} sweeps ("n"). */
    public static JSONObject save(Context c, long userId, ScaleProtocol.Reading r, boolean male, int age,
            int heightCm, int steps) {
        return save(c, userId, r, male, age, heightCm, steps, 0);
    }

    /**
     * As {@link #save}; {@code replaceT} &gt; 0 = the same measurement refined (another sweep while the client still
     * stands): the entry with that "t" is replaced, keeps its "t" (the server overwrites it) and goes up again.
     */
    public static JSONObject save(Context c, long userId, ScaleProtocol.Reading r, boolean male, int age,
            int heightCm, int steps, long replaceT) {
        try {
            JSONArray a0 = upgrade(c, userId, male, age, heightCm);
            JSONArray a = new JSONArray();
            for (int i = 0; i < a0.length(); i++) {
                JSONObject m = a0.optJSONObject(i);
                if (m != null && (replaceT <= 0 || m.optLong("t") != replaceT)) {
                    a.put(m);
                }
            }
            ScaleModel.State st = ScaleModel.stateOf(a);
            JSONObject o = ScaleModel.entry(r, male, age, heightCm, replaceT > 0 ? replaceT
                    : System.currentTimeMillis(), st, RestHrStore.typical(c, userId));
            ScaleModel.mark(o, male, heightCm);
            if (steps > 1) {
                o.put("n", steps);
            }
            JSONArray out = new JSONArray();
            for (int i = Math.max(0, a.length() - KEEP + 1); i < a.length(); i++) {
                out.put(a.get(i));
            }
            out.put(o);
            SharedPreferences p = prefs(c);
            SharedPreferences.Editor e = p.edit().putString("m" + userId, out.toString());
            if (replaceT > 0) {
                // send it again (the server keeps one row per "t")
                StringBuilder sent = new StringBuilder();
                for (String x : p.getString(ScaleUploader.SENT + userId, "").split(",")) {
                    if (x.length() > 0 && !x.equals(String.valueOf(replaceT))) {
                        sent.append(sent.length() > 0 ? "," : "").append(x);
                    }
                }
                e.putString(ScaleUploader.SENT + userId, sent.toString());
            }
            e.apply();
            return o;
        } catch (Throwable t) {
            com.isaigu.gymapp.widget.XemsGuard.report("ScaleStore.save", t);
            return null;
        }
    }

    /**
     * The history, rebuilt from its raw impedances when it was computed by an older model or for another sex /
     * age / height (then everything goes to the server again).
     */
    public static JSONArray upgrade(Context c, long userId, boolean male, int age, int heightCm) {
        JSONArray a = list(c, userId);
        try {
            // a resting HR measured after the last weigh-in: that weigh-in's physical age takes it in now
            JSONObject last = a.length() > 0 ? a.optJSONObject(a.length() - 1) : null;
            double rhr = RestHrStore.typical(c, userId);
            boolean heart = last != null && last.has("z20") && !last.has("rhr") && !Double.isNaN(rhr);
            if (heart) {
                last.put("rhr", Math.round(rhr * 10) / 10.0);
            }
            if (heart || ScaleModel.stale(a, male, age, heightCm)) {
                a = ScaleModel.rebuild(a, male, age, heightCm);
                prefs(c).edit().putString("m" + userId, a.toString()).remove(ScaleUploader.SENT + userId).apply();
            }
        } catch (Throwable t) {
            com.isaigu.gymapp.widget.XemsGuard.report("ScaleStore.upgrade", t);
        }
        return a;
    }

    /**
     * Removes one measurement (someone else on the client's profile, a bad step) and re-smooths the rest; the
     * server is told on the next upload.
     */
    public static JSONArray delete(Context c, long userId, long t, boolean male, int age, int heightCm) {
        JSONArray a = list(c, userId);
        JSONArray keep = new JSONArray();
        for (int i = 0; i < a.length(); i++) {
            JSONObject m = a.optJSONObject(i);
            if (m != null && m.optLong("t") != t) {
                keep.put(m);
            }
        }
        keep = ScaleModel.rebuild(keep, male, age, heightCm);
        SharedPreferences p = prefs(c);
        String del = p.getString(ScaleUploader.DELETED + userId, "");
        p.edit().putString("m" + userId, keep.toString())
                .putString(ScaleUploader.DELETED + userId, del.length() > 0 ? del + "," + t : String.valueOf(t))
                .remove(ScaleUploader.SENT + userId).apply();
        return keep;
    }

    public static String mac(Context c) {
        return prefs(c).getString("mac", "");
    }

    public static void setMac(Context c, String mac) {
        prefs(c).edit().putString("mac", mac != null ? mac : "").apply();
    }

    /** The saved scale's protocol ('A', 'B', 'S', 'L', 'X'; 0 = not known yet) and Lefu calibration product. */
    public static char kind(Context c) {
        String k = prefs(c).getString("kind", "");
        return k.length() == 1 ? k.charAt(0) : 0;
    }

    public static void setKind(Context c, char kind, int lefuProduct) {
        prefs(c).edit().putString("kind", String.valueOf(kind)).putInt("lfp", lefuProduct).apply();
    }

    public static int lefuProduct(Context c) {
        return prefs(c).getInt("lfp", 1);
    }

    // ================================================================ the scales this tablet knows (1.1.644-ai)

    /** At most this many scales are remembered (a studio with a P1 and a PS577, a spare). */
    static final int KNOWN_MAX = 4;

    /**
     * The scales this tablet has measured with, newest first: [{mac, kind, lfp, name, t}]. Before 1.1.644 one
     * MAC was kept ("mac", "kind", "lfp"): it is read as the first known scale.
     */
    public static JSONArray known(Context c) {
        JSONArray a;
        try {
            a = new JSONArray(prefs(c).getString("known", "[]"));
        } catch (Throwable t) {
            a = new JSONArray();
        }
        String mac = mac(c);
        if (a.length() == 0 && mac.length() > 0) {
            try {
                JSONObject o = new JSONObject();
                o.put("mac", mac);
                o.put("kind", String.valueOf(kind(c) == 0 ? ' ' : kind(c)).trim());
                o.put("lfp", lefuProduct(c));
                a.put(o);
            } catch (Throwable ignored) {
            }
        }
        return a;
    }

    /** The known scale with this address, or null. */
    public static JSONObject knownOf(Context c, String mac) {
        if (mac == null) {
            return null;
        }
        JSONArray a = known(c);
        for (int i = 0; i < a.length(); i++) {
            JSONObject o = a.optJSONObject(i);
            if (o != null && mac.equalsIgnoreCase(o.optString("mac"))) {
                return o;
            }
        }
        return null;
    }

    /** Its protocol ('A', 'B', 'S', 'L'; 0 = not known). */
    public static char knownKind(Context c, String mac) {
        JSONObject o = knownOf(c, mac);
        String k = o != null ? o.optString("kind", "") : "";
        return k.length() == 1 ? k.charAt(0) : 0;
    }

    /** The newest known scale's name ("" when none or unnamed). */
    public static String knownName(Context c) {
        JSONArray a = known(c);
        JSONObject o = a.length() > 0 ? a.optJSONObject(0) : null;
        return o != null ? o.optString("name", "") : "";
    }

    /**
     * A scale gave a result on this tablet: it goes first in the known list (and is the saved scale), so the next
     * scale page listens for it before anything else.
     */
    public static void remember(Context c, String mac, char kind, int lefuProduct, String name) {
        if (mac == null || mac.length() == 0) {
            return;
        }
        JSONArray a = known(c), out = new JSONArray();
        try {
            JSONObject o = new JSONObject();
            o.put("mac", mac.toUpperCase(java.util.Locale.ROOT));
            o.put("kind", kind == 0 ? "" : String.valueOf(kind));
            o.put("lfp", lefuProduct);
            JSONObject old = knownOf(c, mac);
            o.put("name", name != null && name.length() > 0 ? name : old != null ? old.optString("name", "") : "");
            o.put("t", System.currentTimeMillis());
            out.put(o);
            for (int i = 0; i < a.length() && out.length() < KNOWN_MAX; i++) {
                JSONObject x = a.optJSONObject(i);
                if (x != null && !mac.equalsIgnoreCase(x.optString("mac"))) {
                    out.put(x);
                }
            }
        } catch (Throwable ignored) {
            return;
        }
        prefs(c).edit().putString("known", out.toString()).putString("mac", mac)
                .putString("kind", kind == 0 ? "" : String.valueOf(kind)).putInt("lfp", lefuProduct).apply();
    }
}
