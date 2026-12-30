package com.isaigu.gymapp.bodytech;

import android.content.Context;
import android.content.SharedPreferences;

import java.util.ArrayList;
import java.util.List;

/**
 * Deep Wave's memory on this tablet (prefs "xems_deepwave"), per client (TrainUser.id; 0 = a guest, nothing kept):
 * the sessions (for the course and the 48 h rest), each zone's level per phase kind (the next session starts from it),
 * the contraindication answer (asked again after {@link DwModel#CONTRA_DAYS} days) and, after a birth, its date and
 * kind (asked once — the weeks are counted from it). Autosaved, nothing to press.
 */
final class DwStore {
    static final String PREFS = "xems_deepwave";
    static final int KEEP = 80;
    static final long DAY = 24L * 3600L * 1000L;

    private final SharedPreferences p;

    DwStore(Context c) {
        p = c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        com.isaigu.gymapp.widget.XemsUsageLog.init(c);
    }

    /** One finished session. */
    static final class Entry {
        final long t;
        final String prog;
        final int minutes;
        final int[] levels = new int[DwModel.ZONES];

        Entry(long t, String prog, int minutes) {
            this.t = t;
            this.prog = prog;
            this.minutes = minutes;
        }
    }

    // ------------------------------------------------------------------ levels

    // "lv2": the zones of 1.1.682 (abdomen, left / right leg, left / right calf) — the levels of the old zones
    // (abdomen, glutes, thighs, calves) belong to other pads: every zone starts afresh from the kind's first level
    int level(long uid, int kind, int zone) {
        if (uid <= 0) return 0;
        return p.getInt("lv2:" + uid + ":" + kind + ":" + zone, 0);
    }

    void setLevel(long uid, int kind, int zone, int v) {
        if (uid <= 0) return;
        p.edit().putInt("lv2:" + uid + ":" + kind + ":" + zone, v).apply();
    }

    // ------------------------------------------------------------------ sessions

    List<Entry> sessions(long uid) {
        List<Entry> out = new ArrayList<Entry>();
        if (uid <= 0) return out;
        String s = p.getString("h:" + uid, "");
        for (String line : s.split("\n")) {
            String[] f = line.split("\\|");
            if (f.length < 3) continue;
            try {
                Entry e = new Entry(Long.parseLong(f[0]), f[1], Integer.parseInt(f[2]));
                if (f.length > 3) {
                    String[] l = f[3].split(",");
                    if (l.length == 4) {
                        // a session of the old zones (abdomen, glutes, thighs, calves): the legs' top, the calves'
                        int leg = Math.max(Integer.parseInt(l[1]), Integer.parseInt(l[2])), calf = Integer.parseInt(l[3]);
                        e.levels[DwModel.ABS] = Integer.parseInt(l[0]);
                        e.levels[DwModel.LEG_L] = leg;
                        e.levels[DwModel.LEG_R] = leg;
                        e.levels[DwModel.CALF_L] = calf;
                        e.levels[DwModel.CALF_R] = calf;
                    } else {
                        for (int z = 0; z < DwModel.ZONES && z < l.length; z++) e.levels[z] = Integer.parseInt(l[z]);
                    }
                }
                out.add(e);
            } catch (NumberFormatException ignored) {
            }
        }
        return out;
    }

    void record(long uid, String prog, int minutes, int[] top) {
        if (uid <= 0) return;
        List<Entry> all = sessions(uid);
        StringBuilder sb = new StringBuilder();
        int from = Math.max(0, all.size() - (KEEP - 1));
        for (int i = from; i < all.size(); i++) {
            Entry e = all.get(i);
            sb.append(line(e.t, e.prog, e.minutes, e.levels)).append('\n');
        }
        sb.append(line(System.currentTimeMillis(), prog, minutes, top));
        p.edit().putString("h:" + uid, sb.toString()).putLong("last:" + uid, System.currentTimeMillis()).apply();
    }

    private static String line(long t, String prog, int minutes, int[] lv) {
        StringBuilder sb = new StringBuilder();
        sb.append(t).append('|').append(prog).append('|').append(minutes).append('|');
        for (int z = 0; z < DwModel.ZONES; z++) {
            if (z > 0) sb.append(',');
            sb.append(lv != null && z < lv.length ? lv[z] : 0);
        }
        return sb.toString();
    }

    /** Sessions of this program the client has done (each counts once). */
    int count(long uid, String prog) {
        int n = 0;
        for (Entry e : sessions(uid)) if (e.prog.equals(prog)) n++;
        return n;
    }

    Entry last(long uid) {
        List<Entry> all = sessions(uid);
        return all.isEmpty() ? null : all.get(all.size() - 1);
    }

    /** The program the client is in the middle of (its course not finished yet), or null. */
    DwModel.Program ongoing(long uid) {
        Entry e = last(uid);
        if (e == null) return null;
        DwModel.Program pr = DwModel.byId(e.prog);
        if (pr == null) return null;
        return count(uid, pr.id) < pr.course ? pr : null;
    }

    /** When the muscles are ready again: the last session + its program's gap (0 = now). */
    long readyAt(long uid) {
        Entry e = last(uid);
        if (e == null) return 0;
        DwModel.Program pr = DwModel.byId(e.prog);
        int gap = pr != null ? pr.gapH : 48;
        return e.t + gap * 3600L * 1000L;
    }

    long lastUse(long uid) {
        return p.getLong("last:" + uid, 0);
    }

    // ------------------------------------------------------------------ safety answers

    /** The client said "none of these" within {@link DwModel#CONTRA_DAYS} days. */
    boolean contraOk(long uid) {
        if (uid <= 0) return false;
        long t = p.getLong("contra:" + uid, 0);
        return t > 0 && System.currentTimeMillis() - t < DwModel.CONTRA_DAYS * DAY;
    }

    long contraAt(long uid) {
        return p.getLong("contra:" + uid, 0);
    }

    void setContraOk(long uid) {
        if (uid <= 0) return;
        p.edit().putLong("contra:" + uid, System.currentTimeMillis()).apply();
    }

    /** Weeks since the birth (−1 = not told). */
    int ppWeeks(long uid) {
        long b = p.getLong("birth:" + uid, 0);
        if (b <= 0) return -1;
        return (int) ((System.currentTimeMillis() - b) / (7 * DAY));
    }

    boolean ppCsection(long uid) {
        return p.getBoolean("cs:" + uid, false);
    }

    /** The birth was about this many weeks ago (the middle of the chip's range). */
    void setBirth(long uid, int weeksAgo, boolean csection) {
        if (uid <= 0) return;
        p.edit().putLong("birth:" + uid, System.currentTimeMillis() - weeksAgo * 7 * DAY)
                .putBoolean("cs:" + uid, csection).apply();
    }

    void setCsection(long uid, boolean cs) {
        if (uid <= 0) return;
        p.edit().putBoolean("cs:" + uid, cs).apply();
    }

    // ------------------------------------------------------------------ the tablet's choice

    /**
     * Waveform of the kHz carrier: always the sine (owner, 1.1.649). The Australian current is by definition a
     * sinusoidal kHz carrier in short bursts (Ward); a square carrier is a different current, so there is no choice.
     */
    int wave() {
        return DwModel.SINE;
    }

    /**
     * The contraction's shape: the smooth wave (S-shaped ramps 1–1.5 s, default) or firm (short straight ramps). A
     * tablet setting (Settings → Костюм bodytech → «Deep Wave · плавна вълна», owner 1.1.649), not on the page.
     */
    /** The pause twitches of the rhythmic kinds (DwModel «active pause»): on unless turned off in Settings. */
    boolean pauseMassage() {
        return p.getBoolean("pause_massage", true);
    }

    void setPauseMassage(boolean on) {
        p.edit().putBoolean("pause_massage", on).apply();
    }

    /** The client's 2nd impulse share, % (DwModel.PAUSE_PCT the first time). */
    int pausePct(long uid) {
        return p.getInt("pause_pct:" + uid, DwModel.PAUSE_PCT);
    }

    void setPausePct(long uid, int pct) {
        p.edit().putInt("pause_pct:" + uid, pct).apply();
    }

    boolean smooth() {
        return p.getBoolean("smooth", true);
    }

    void setSmooth(boolean on) {
        p.edit().putBoolean("smooth", on).apply();
    }
}
