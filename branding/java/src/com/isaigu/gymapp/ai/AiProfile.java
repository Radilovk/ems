package com.isaigu.gymapp.ai;

import android.content.Context;
import android.content.SharedPreferences;

import com.isaigu.gymapp.bean.Gender;
import com.isaigu.gymapp.bean.TrainUser;
import com.isaigu.gymapp.train.model.TrainItem;

import java.util.Calendar;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * The client of a training slot as the AI session and the pulse module see them: sex, age and
 * weight from the client record, goal / fitness / contraindications from the client form
 * (prefs "xems_user_profiles", key u&lt;id&gt; = "goal|fitness|contra,contra").
 *
 * <p>Read only: the AI copies these into its own answers, which the trainer may change for the
 * session; the client record is never written from here.
 */
public final class AiProfile {
    static final String PREFS = "xems_user_profiles";

    public long userId;
    public AiModel.Sex sex;
    /** null = not known. */
    public Integer age;
    public Double weightKg;
    /** 0 = not in the client record. */
    public int heightCm;
    /** Body fat % of a fresh scale measurement (wearable/scale); null = none. */
    public Double fatPct;
    /** Body fat % per suit channel from the scale's segments; null = none. */
    public double[] channelFat;
    /** Today's scale readiness: strength factor (1 / 0.85 / 0.7) and the segment behind it (-1 = none). */
    public double readiness = 1.0;
    public int readinessSeg = -1;
    /** Fresh scale measurement: lean / skeletal muscle kg (&lt; 0 = none), muscle per channel, classes, focus. */
    public double leanKg = -1;
    public double skeletalKg = -1;
    public double[] chMuscle;
    public boolean muscleLow;
    public boolean fatObese;
    public boolean measured;
    public String scaleFocus;
    public AiModel.Fitness fitness;
    public AiModel.Goal goal;
    public final Set<String> contraindications = new HashSet<String>();
    /** Focus zones and state (client form / booking app): AiPersonal. */
    public final Set<String> focus = new HashSet<String>();
    public final Set<String> cond = new HashSet<String>();
    /** Today from the client's own phone (booking app → license inbox, widget/XemsPhoneActivity): the "Как е днес"
     *  states it suggests (t_sleep / t_active / t_stress) and the line the client step shows; empty = none. */
    public final Set<String> phoneHints = new HashSet<String>();
    public String phoneLine = "";

    private AiProfile() {}

    /** The client of the first slot with a client, or null. */
    public static AiProfile ofItems(List<TrainItem> items) {
        if (items == null) {
            return null;
        }
        for (int i = 0; i < items.size(); i++) {
            AiProfile p = of(items.get(i));
            if (p != null) {
                return p;
            }
        }
        return null;
    }

    public static AiProfile of(TrainItem item) {
        try {
            if (item == null || item.data == null || item.data.trainUser == null) {
                return null;
            }
            return of(item.data.trainUser);
        } catch (Throwable t) {
            return null;
        }
    }

    public static AiProfile of(TrainUser u) {
        if (u == null) {
            return null;
        }
        AiProfile p = new AiProfile();
        p.userId = u.id;
        if (u.gender != null) {
            p.sex = u.gender == Gender.Female ? AiModel.Sex.FEMALE : AiModel.Sex.MALE;
        }
        if (u.birtyday != null) {
            int years = yearsSince(u.birtyday);
            if (years >= 10 && years <= 100) {
                p.age = years;
            }
        }
        if (u.height >= 100 && u.height <= 230) {
            p.heightCm = u.height;
        }
        if (u.weight >= 30 && u.weight <= 250) {
            p.weightKg = (double) u.weight;
        }
        Context c = appContext();
        if (c != null) {
            // a fresh scale measurement knows the body better than the record (older model → rebuilt first)
            if (p.sex != null && p.age != null && p.heightCm >= 100) {
                com.isaigu.gymapp.wearable.scale.ScaleStore.upgrade(c, u.id, p.sex != AiModel.Sex.FEMALE, p.age,
                        p.heightCm);
            }
            double fat = com.isaigu.gymapp.wearable.scale.ScaleStore.freshFatPct(c, u.id);
            if (!Double.isNaN(fat)) {
                p.fatPct = fat;
            }
            p.channelFat = com.isaigu.gymapp.wearable.scale.ScaleStore.freshChannelFat(c, u.id);
            org.json.JSONObject sm = com.isaigu.gymapp.wearable.scale.ScaleStore.fresh(c, u.id);
            if (sm != null) {
                boolean male = p.sex != AiModel.Sex.FEMALE;
                int h = p.heightCm > 0 ? p.heightCm
                        : c.getSharedPreferences("xems_scale", Context.MODE_PRIVATE).getInt("h" + u.id, 0);
                p.measured = true;
                p.leanKg = sm.optDouble("lean", -1);
                double skel = sm.optDouble("skel", Double.NaN);
                p.skeletalKg = Double.isNaN(skel) ? -1 : sm.optDouble("w") * skel / 100.0;
                if (h >= 100) {
                    p.chMuscle = com.isaigu.gymapp.wearable.scale.ScaleInsight.channelMuscle(sm, male, h);
                    com.isaigu.gymapp.wearable.scale.ScaleInsight.Body b =
                            com.isaigu.gymapp.wearable.scale.ScaleInsight.body(sm, male, h);
                    p.muscleLow = b.muscleCls == 0;
                    p.fatObese = b.fatCls == 3;
                    p.scaleFocus = com.isaigu.gymapp.wearable.scale.ScaleInsight.weakFocus(sm, male, h);
                }
            }
            com.isaigu.gymapp.wearable.scale.ScaleInsight.Readiness ready =
                    com.isaigu.gymapp.wearable.scale.ScaleStore.readinessToday(c, u.id);
            if (ready != null) {
                p.readiness = ready.factor;
                p.readinessSeg = ready.worst;
            }
            double kg = com.isaigu.gymapp.wearable.scale.ScaleStore.freshWeight(c, u.id);
            if (!Double.isNaN(kg)) {
                p.weightKg = kg;
            }
            SharedPreferences prefs = c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            String[] parts = prefs.getString("u" + u.id, "").split("\\|", -1);
            if (parts.length >= 3) {
                p.goal = goal(parts[0]);
                p.fitness = fitness(parts[1]);
                for (String k : parts[2].split(",")) {
                    if (k.trim().length() > 0) {
                        p.contraindications.add(k.trim());
                    }
                }
            }
            addCsv(p.focus, prefs.getString("focus" + u.id, ""));
            addCsv(p.cond, prefs.getString("cond" + u.id, ""));
            com.isaigu.gymapp.widget.XemsPhoneActivity.Day ph =
                    com.isaigu.gymapp.widget.XemsPhoneActivity.today(c, u.email, u.phone);
            if (ph != null) {
                p.phoneHints.addAll(ph.hints);
                p.phoneLine = ph.line;
            }
        }
        return p;
    }

    /** The AI coach's "✓ Запази в профила": these conditions join the client's (prefs "cond" + id). */
    public static void addCond(Context c, long userId, Set<String> keys) {
        if (c == null || userId == 0 || keys == null || keys.isEmpty()) {
            return;
        }
        SharedPreferences prefs = c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        Set<String> all = new java.util.LinkedHashSet<String>();
        addCsv(all, prefs.getString("cond" + userId, ""));
        all.addAll(keys);
        StringBuilder b = new StringBuilder();
        for (String k : all) {
            b.append(b.length() > 0 ? "," : "").append(k);
        }
        prefs.edit().putString("cond" + userId, b.toString()).apply();
    }

    /** The AI coach's advice of the client's last AI training (the client card shows it): {"d":ms,"l":[lines]}. */
    public static void saveAdvice(Context c, long userId, java.util.List<String> lines) {
        if (c == null || userId == 0 || lines == null || lines.isEmpty()) {
            return;
        }
        StringBuilder b = new StringBuilder("{\"d\":").append(System.currentTimeMillis()).append(",\"l\":[");
        for (int i = 0; i < lines.size() && i < 8; i++) {
            b.append(i > 0 ? "," : "").append(AiBrief.q(lines.get(i)));
        }
        c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putString("advice" + userId, b.append("]}").toString())
                .apply();
    }

    public static String adviceJson(Context c, long userId) {
        try {
            return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getString("advice" + userId, "");
        } catch (Throwable t) {
            return "";
        }
    }

    static void addCsv(Set<String> into, String csv) {
        for (String k : csv.split(",")) {
            if (k.trim().length() > 0) {
                into.add(k.trim());
            }
        }
    }

    /** Focus zones and state as they shape a session. */
    public AiPersonal.Effect personal() {
        return AiPersonal.of(focus, cond);
    }

    /** Pre-fills the AI answers with what the client record knows (the rest stays as it was). */
    public void applyTo(AiModel.SessionInput in) {
        if (in == null) {
            return;
        }
        if (sex != null) {
            in.sex = sex;
        }
        if (age != null) {
            in.age = age;
        }
        if (weightKg != null) {
            in.weightKg = weightKg;
        }
        if (fitness != null) {
            in.fitness = fitness;
        }
        if (goal != null) {
            in.goal = goal;
            if (!AiModel.isAllowed(in.goal, in.mode)) {
                for (AiModel.Mode m : AiModel.Mode.values()) {
                    if (AiModel.isAllowed(in.goal, m)) {
                        in.mode = m;
                        break;
                    }
                }
            }
        }
        in.focus = new HashSet<String>(focus);
        in.cond = new HashSet<String>(cond);
        in.phoneHints = new HashSet<String>(phoneHints);
        in.phoneLine = phoneLine;
        if (heightCm > 0) {
            in.heightCm = heightCm;
        }
        if (in.cond.contains("beta_blocker")) {
            in.screening.hrLoweringMedication = true;
        }
        in.leanKg = leanKg;
        in.skeletalKg = skeletalKg;
        in.chMuscle = chMuscle;
        in.readiness = readiness;
        in.scaleFocus = scaleFocus;
        if (in.screening != null) {
            for (String k : contraindications) {
                if (in.screening.contraindications.containsKey(k)) {
                    in.screening.contraindications.put(k, true);
                }
            }
        }
    }

    /** A session input with the client's data (defaults where unknown) — for the pulse module. */
    public AiModel.SessionInput toInput() {
        AiModel.SessionInput in = new AiModel.SessionInput();
        applyTo(in);
        return in;
    }

    static AiModel.Goal goal(String s) {
        if ("tone".equals(s)) return AiModel.Goal.TONE;
        if ("fat".equals(s)) return AiModel.Goal.FAT;
        if ("massage".equals(s)) return AiModel.Goal.MASSAGE;
        if ("drain".equals(s)) return AiModel.Goal.DRAIN;
        if ("cellulite".equals(s)) return AiModel.Goal.CELLULITE;
        return null;
    }

    static AiModel.Fitness fitness(String s) {
        if ("low".equals(s)) return AiModel.Fitness.LOW;
        if ("mid".equals(s)) return AiModel.Fitness.MID;
        if ("high".equals(s)) return AiModel.Fitness.HIGH;
        return null;
    }

    static int yearsSince(java.util.Date d) {
        Calendar then = Calendar.getInstance();
        then.setTime(d);
        Calendar now = Calendar.getInstance();
        int y = now.get(Calendar.YEAR) - then.get(Calendar.YEAR);
        if (now.get(Calendar.DAY_OF_YEAR) < then.get(Calendar.DAY_OF_YEAR)) {
            y--;
        }
        return y;
    }

    private static Context appContext() {
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            return (Context) at.getMethod("currentApplication").invoke(null);
        } catch (Throwable t) {
            return null;
        }
    }
}
