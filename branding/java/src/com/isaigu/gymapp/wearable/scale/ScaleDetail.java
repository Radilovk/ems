package com.isaigu.gymapp.wearable.scale;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.List;

/**
 * The full report of one weigh-in, as the fitness apps list it — every value with its status word — plus the five
 * zones against their standard and the weight control, without their biases: the target weight is the one this
 * client's own lean mass needs at a healthy fat %, not BMI 22 (a muscular man is not "4 kg over"). Pure Java;
 * both languages in each row.
 */
public final class ScaleDetail {
    public static final int S_NONE = -1, S_LOW = 0, S_STD = 1, S_HIGH = 2, S_VERY_HIGH = 3, S_GOOD = 4;

    private ScaleDetail() {}

    public static String statusBg(int s) {
        switch (s) {
            case S_LOW: return "Ниско";
            case S_STD: return "Норма";
            case S_HIGH: return "Високо";
            case S_VERY_HIGH: return "Много високо";
            case S_GOOD: return "Отлично";
            default: return "";
        }
    }

    public static String statusEn(int s) {
        switch (s) {
            case S_LOW: return "Low";
            case S_STD: return "Normal";
            case S_HIGH: return "High";
            case S_VERY_HIGH: return "Very high";
            case S_GOOD: return "Excellent";
            default: return "";
        }
    }

    /** The status colour (good green, standard teal, low / high amber, very high red). */
    public static int statusColor(int s) {
        switch (s) {
            case S_LOW: return ScaleInsight.AMBER;
            case S_STD: return ScaleInsight.TEAL;
            case S_HIGH: return ScaleInsight.ORANGE;
            case S_VERY_HIGH: return ScaleInsight.RED;
            case S_GOOD: return ScaleInsight.GREEN;
            default: return 0xFF94A3B8;
        }
    }

    /** One line of the report. */
    public static final class Row {
        public final String key, bg, en, unit;
        public final double value;
        public final int decimals;
        public int status;
        /** A text value (body type) instead of the number. */
        public String textBg, textEn;

        Row(String key, String bg, String en, double value, String unit, int decimals, int status) {
            this.key = key;
            this.bg = bg;
            this.en = en;
            this.value = value;
            this.unit = unit;
            this.decimals = decimals;
            this.status = status;
        }

        public String value() {
            if (textBg != null) {
                return textBg;
            }
            return Double.isNaN(value) ? "—" : decimals == 0 ? String.valueOf(Math.round(value))
                    : String.valueOf(Math.round(value * 10) / 10.0);
        }
    }

    static double bmiStd(boolean male) {
        return male ? 22 : 21;
    }

    /** The middle of the healthy fat range for the sex and age (Gallagher 2000, as ScaleInsight.fatNorm). */
    public static double fatTarget(boolean male, int age) {
        ScaleInsight.Norm n = ScaleInsight.fatNorm(Double.NaN, male, age, new String[] {"", "", "", "", ""});
        return (n.edges[2] + n.edges[3]) / 2;
    }

    /**
     * The fat % this body should aim for (1.1.630-ai, owner: "+2.6 kg fat for me at 13.8 % — strange"). Inside the
     * healthy range it stays where it is — nobody is told to gain fat to reach the middle of the range; below it, up
     * to its lower edge only; above it, down to the middle (as before).
     */
    public static double fatAim(boolean male, int age, double fatPct) {
        ScaleInsight.Norm n = ScaleInsight.fatNorm(Double.NaN, male, age, new String[] {"", "", "", "", ""});
        if (Double.isNaN(fatPct)) {
            return fatTarget(male, age);
        }
        if (fatPct < n.edges[2]) {
            return n.edges[2];
        }
        return fatPct <= n.edges[3] ? fatPct : fatTarget(male, age);
    }

    /** The lowest normal lean mass for the height (FFMI men 17, women 14). */
    static double leanFloor(boolean male, int heightCm) {
        double h2 = Math.pow(heightCm / 100.0, 2);
        return (male ? 17 : 14) * h2;
    }

    /** Weight control: where this body is healthy and what it takes (fat − / muscle +). */
    public static final class Control {
        public double target = Double.NaN, total = Double.NaN, fat = Double.NaN, muscle = Double.NaN;
    }

    public static Control control(JSONObject m, boolean male, int age, int heightCm) {
        Control c = new Control();
        if (m == null || !m.has("lean") || heightCm < 100 || !ScaleInsight.adult(age)) {
            return c;
        }
        double w = m.optDouble("w"), lean = m.optDouble("lean"), fat = m.optDouble("fatKg", w - lean);
        double needLean = Math.max(lean, leanFloor(male, heightCm));
        double f = fatAim(male, age, w > 0 ? 100 * fat / w : Double.NaN) / 100;
        c.target = needLean / (1 - f);
        c.muscle = needLean - lean;
        c.fat = c.target * f - fat;
        c.total = c.target - w;
        return c;
    }

    static int bySector(int sector, int[] map) {
        return sector < 0 ? S_NONE : map[sector];
    }

    /**
     * Muscle by fat-free mass against THIS body's standard (ScaleInsight.leanRatio): under the FFMI floor ÷ median
     * (≈ 90 %) low, above its mirror (≈ 110 %) excellent. FFMI alone praised every obese body ("excellent muscle"
     * at 115 kg) — a heavier body carries more lean by nature (Webster 1984). Without lean mass: FFMI.
     */
    static int muscleStatus(JSONObject m, boolean male, int heightCm) {
        double r = ScaleInsight.leanRatio(m, male, heightCm) * 100, lo = ScaleInsight.musLowEdge(male);
        if (Double.isNaN(r)) {
            ScaleInsight.Body b = ScaleInsight.body(m, male, heightCm);
            return bySector(ScaleInsight.muscleNorm(b.ffmi, male, new String[] {"", "", "", "", ""}).sector(),
                    new int[] {S_LOW, S_LOW, S_STD, S_GOOD, S_GOOD});
        }
        return r < lo ? S_LOW : r <= 200 - lo ? S_STD : S_GOOD;
    }

    /**
     * Water's status = the measured split (ScaleInsight.waterNorm, 1.1.643-ai): the extracellular share above 39 %
     * is fluid outside the cells; the amount itself (0.733 × lean) read "normal" by construction. One frequency:
     * no verdict.
     */
    static int waterStatus(JSONObject m) {
        double ecw = ecwPct(m);
        return Double.isNaN(ecw) || !m.has("water") ? S_NONE : ecw <= 39 ? S_STD : ecw <= 40 ? S_HIGH : S_VERY_HIGH;
    }

    /** Mifflin–St Jeor resting energy for the weight, height and age. */
    static double mifflin(boolean male, double w, int heightCm, int age) {
        return 10 * w + 6.25 * heightCm - 5 * age + (male ? 5 : -161);
    }

    public static String typeBg(ScaleInsight.Body b) {
        switch (b.type) {
            case ScaleInsight.T_ATHLETIC: return "Атлетично";
            case ScaleInsight.T_BALANCED: return "Балансирано";
            case ScaleInsight.T_STRONG_FAT: return "Силно, с излишни мазнини";
            case ScaleInsight.T_FAT: return b.fatCls >= 3 ? "Затлъстяване" : "Излишни мазнини";
            case ScaleInsight.T_FAT_LOW_MUSCLE: return "Мазнини, малко мускули";
            case ScaleInsight.T_LEAN_LOW_MUSCLE: return "Слабо, малко мускули";
            case ScaleInsight.T_VERY_LEAN: return "Много ниски мазнини";
            default: return "—";
        }
    }

    public static String typeEn(ScaleInsight.Body b) {
        switch (b.type) {
            case ScaleInsight.T_ATHLETIC: return "Athletic";
            case ScaleInsight.T_BALANCED: return "Balanced";
            case ScaleInsight.T_STRONG_FAT: return "Strong, excess fat";
            case ScaleInsight.T_FAT: return b.fatCls >= 3 ? "Obese" : "Excess fat";
            case ScaleInsight.T_FAT_LOW_MUSCLE: return "Fat, little muscle";
            case ScaleInsight.T_LEAN_LOW_MUSCLE: return "Slim, little muscle";
            case ScaleInsight.T_VERY_LEAN: return "Very low fat";
            default: return "—";
        }
    }

    /** Every value of the weigh-in with its status, in the order the apps show them. */
    // ------------------------------------------------------------ the vendors' extra values, computed our way

    /**
     * Extracellular water as a share of total body water (%), from the two frequencies of the four limbs:
     * Hanai / De Lorenzo — ECW from the low-frequency, TBW from the high-frequency resistance, each ∝ (H²/R)^(2/3),
     * so ECW/TBW ∝ (Z100/Z20)^(2/3); anchored so the healthy adults' limb ρ 0.88 ({@link ScaleModel#RHO}) reads
     * 38.0 % (InBody's normal 36–39 %). Unlike Lefu's BH270 (ECW = a fixed 0.369·TBW + 1.33, no information) it
     * moves with the measured dispersion: swelling raises it, dehydration of the cells too. NaN when the scale gave
     * one frequency (f1) or a limb is missing.
     */
    public static double ecwPct(JSONObject m) {
        if (m == null || m.optInt("f1", 0) == 1) {
            return Double.NaN;
        }
        JSONArray a = m.optJSONArray("z20"), b = m.optJSONArray("z100");
        if (a == null || b == null || a.length() < 5 || b.length() < 5) {
            return Double.NaN;
        }
        double s20 = 0, s100 = 0;
        int[] limbs = {ScaleProtocol.LEFT_ARM, ScaleProtocol.RIGHT_ARM, ScaleProtocol.LEFT_LEG, ScaleProtocol.RIGHT_LEG};
        for (int i : limbs) {
            double x = a.optDouble(i, Double.NaN), y = b.optDouble(i, Double.NaN);
            if (Double.isNaN(x) || Double.isNaN(y) || x <= 0 || y <= 0) {
                return Double.NaN;
            }
            s20 += x;
            s100 += y;
        }
        double rho = s100 / s20;
        if (m.optInt("lf", 0) > 0) {
            rho *= ScaleModel.LF_LIMB100 / ScaleModel.LF_LIMB20;      // the PS577's limbs in P1 terms (anchor 0.88)
        }
        if (rho < 0.6 || rho >= 1) {
            return Double.NaN;
        }
        return ECW_AT_TYPICAL * Math.pow(rho / 0.88, 2.0 / 3.0);
    }

    static final double ECW_AT_TYPICAL = 38.0;

    /** Body cell mass (kg) as InBody defines it: intracellular water + protein. NaN without the parts. */
    public static double cellMass(JSONObject m, double ecwPct) {
        double w = m.optDouble("w", Double.NaN), water = m.optDouble("water", Double.NaN);
        double prot = m.optDouble("prot", Double.NaN);
        if (Double.isNaN(ecwPct) || Double.isNaN(water) || Double.isNaN(prot)) {
            return Double.NaN;
        }
        double tbw = w * water / 100;
        return tbw * (1 - ecwPct / 100) + w * prot / 100;
    }

    /**
     * The standard weight of THIS body (1.1.632-ai, owner: "122 % of a 67 kg standard for a 175 cm, 40 y man with
     * 14 % fat?"): its own lean mass (at least the normal lean floor for the height) carrying the middle of the
     * healthy fat range for sex and age (Gallagher 2000). Without lean mass (weight only): the BMI 22 / 21 weight.
     */
    public static double stdWeightOf(JSONObject m, boolean male, int age, int heightCm) {
        if (m == null || heightCm < 100) {
            return Double.NaN;
        }
        double w = m.optDouble("w", Double.NaN), lean = m.optDouble("lean", Double.NaN);
        if (Double.isNaN(lean) && m.has("fatKg")) {
            lean = w - m.optDouble("fatKg");
        }
        if (Double.isNaN(lean) || lean <= 0) {
            return ScaleBody.stdWeight(heightCm, male);
        }
        return Math.max(lean, leanFloor(male, heightCm)) / (1 - fatTarget(male, age) / 100);
    }

    /** Weight as % of this body's standard weight (stdWeightOf) — the "obesity degree" of the InBody sheet. */
    public static double obesity(JSONObject m, boolean male, int age, int heightCm) {
        double w = m.optDouble("w", Double.NaN), sw = stdWeightOf(m, male, age, heightCm);
        return Double.isNaN(sw) ? Double.NaN : w / sw * 100;
    }

    /**
     * The bands of the weight vs its standard: the healthy fat range carried by the same lean mass (so 100 % = the
     * middle, the healthy band = Gallagher's band for sex and age); BMI 22-based InBody bands without lean mass.
     */
    public static double[] obesityEdges(JSONObject m, boolean male, int age) {
        if (m == null || (!m.has("lean") && !m.has("fatKg"))) {
            return new double[] {60, 80, 90, 110, 120, 160};
        }
        double[] f = ScaleInsight.fatNorm(Double.NaN, male, age, new String[] {"", "", "", "", ""}).edges;
        double mid = 1 - fatTarget(male, age) / 100;
        return new double[] {70, 100 * mid / (1 - f[1] / 100), 100 * mid / (1 - f[2] / 100),
                100 * mid / (1 - f[3] / 100), 100 * mid / (1 - f[4] / 100), 100 * mid / (1 - f[5] / 100)};
    }

    static int obesityStatus(double ob, double[] e) {
        return Double.isNaN(ob) ? S_NONE : ob < e[2] ? S_LOW : ob <= e[3] ? S_STD : ob <= e[4] ? S_HIGH : S_VERY_HIGH;
    }

    /** The fat % in or under its normal band: weight over the standard is then muscle. */
    static boolean fatOk(JSONObject m, boolean male, int age) {
        double f = m.optDouble("fat", Double.NaN);
        int s = Double.isNaN(f) ? -1 : ScaleInsight.fatNorm(f, male, age, new String[] {"", "", "", "", ""}).sector();
        return s >= 0 && s <= 2;
    }

    /** Daily energy at a moderately active life (BMR × 1.55, FAO/WHO PAL) — the vendors' "recommended intake". */
    public static final double PAL = 1.55;

    /**
     * One number for the body (0–100), InBody's rule on our own control values: 80, minus a point per kg of fat over
     * the healthy fat for this lean mass, minus a point per kg of lean mass under the floor, plus a point per kg over
     * it (≤ 20). A summary of the values above, not a new measurement.
     */
    public static double score(JSONObject m, boolean male, int age, int heightCm) {
        Control c = control(m, male, age, heightCm);
        if (Double.isNaN(c.target)) {
            return Double.NaN;
        }
        double lean = m.optDouble("lean");
        double over = Math.min(20, Math.max(0, lean - leanFloor(male, heightCm)));
        return Math.max(0, Math.min(100, 80 - Math.max(0, -c.fat) - Math.max(0, c.muscle) + over));
    }

    /** Muscle balance: left/right of the arms and of the legs, upper/lower (arms vs legs, % of their norms). */
    public static double[] balance(JSONObject m, boolean male, int heightCm) {
        JSONArray k = m.optJSONArray("segMus");
        double arms = ScaleInsight.asymmetry(k, ScaleProtocol.LEFT_ARM, ScaleProtocol.RIGHT_ARM);
        double legs = ScaleInsight.asymmetry(k, ScaleProtocol.LEFT_LEG, ScaleProtocol.RIGHT_LEG);
        double[] n = ScaleInsight.muscleOfNormal(m, male, heightCm);
        double up = (n[ScaleProtocol.LEFT_ARM] + n[ScaleProtocol.RIGHT_ARM]) / 2;
        double down = (n[ScaleProtocol.LEFT_LEG] + n[ScaleProtocol.RIGHT_LEG]) / 2;
        return new double[] {arms, legs, up - down};
    }

    /** The largest of the three imbalances (absolute %), NaN without segments. */
    static double worst(double[] b) {
        double w = Double.NaN;
        for (double x : b) {
            if (!Double.isNaN(x) && (Double.isNaN(w) || Math.abs(x) > w)) {
                w = Math.abs(x);
            }
        }
        return w;
    }

    static String pct0(double v) {
        return Double.isNaN(v) ? "—" : Math.round(Math.abs(v)) + " %";
    }

    public static List<Row> rows(JSONObject m, boolean male, int age, int heightCm) {
        List<Row> out = new ArrayList<Row>();
        if (m == null) {
            return out;
        }
        String[] n5 = {"", "", "", "", ""};
        double w = m.optDouble("w", Double.NaN);
        Control c = control(m, male, age, heightCm);
        int ws = Double.isNaN(c.target) ? S_NONE : w < c.target * 0.9 ? S_LOW : w > c.target * 1.1 ? S_HIGH : S_STD;
        out.add(new Row("w", "Тегло", "Weight", w, " кг", 1, ws));
        double bmi = m.optDouble("bmi", Double.NaN);
        out.add(new Row("bmi", "ИТМ", "BMI", bmi, "", 1, Double.isNaN(bmi) ? S_NONE
                : bmi < 18.5 ? S_LOW : bmi < 25 || fatOk(m, male, age) ? S_STD : bmi < 30 ? S_HIGH : S_VERY_HIGH));
        if (!m.has("fat")) {
            return out;
        }
        double fat = m.optDouble("fat"), lean = m.optDouble("lean", Double.NaN);
        int fs = bySector(ScaleInsight.fatNorm(fat, male, age, n5).sector(),
                new int[] {S_LOW, S_GOOD, S_STD, S_HIGH, S_VERY_HIGH});
        out.add(new Row("fat", "Телесни мазнини", "Body fat", fat, " %", 1, fs));
        out.add(new Row("fatKg", "Мазнини", "Fat mass", m.optDouble("fatKg", Double.NaN), " кг", 1, fs));
        out.add(new Row("lean", "Безмазнена маса", "Fat-free mass", lean, " кг", 1, S_NONE));
        ScaleInsight.Body b = ScaleInsight.body(m, male, heightCm);
        int ms = muscleStatus(m, male, heightCm);
        double muscle = m.optDouble("muscle", Double.NaN);
        out.add(new Row("muscle", "Мускулна маса", "Muscle mass", muscle, " кг", 1, ms));
        out.add(new Row("musclePct", "Мускулна маса, %", "Muscle rate", muscle / w * 100, " %", 1, ms));
        double skel = m.optDouble("skel", Double.NaN);
        // skeletal %, protein, bone and water are shares of the same fat-free mass: as % of the weight they only
        // fall with fat (an obese body read "low skeletal muscle, low water" beside "excellent muscle"). Their
        // status follows the muscle's verdict; water is judged as the fat-free mass's hydration (1.1.633-ai)
        out.add(new Row("skel", "Скелетни мускули", "Skeletal muscle", skel, " %", 1, Double.isNaN(skel) ? S_NONE
                : ms));
        double bone = m.optDouble("bone", Double.NaN);
        // bone is not measured by any BIA scale: a fixed share of the lean (6.7 %) — an estimate, no verdict
        out.add(new Row("bone", "Костна маса (оценка)", "Bone mass (estimate)", bone, " кг", 1, S_NONE));
        double prot = m.optDouble("prot", Double.NaN);
        int ps = Double.isNaN(prot) ? S_NONE : ms;
        out.add(new Row("protKg", "Белтък", "Protein", w * prot / 100, " кг", 1, ps));
        out.add(new Row("prot", "Белтък, %", "Protein rate", prot, " %", 1, ps));
        double water = m.optDouble("water", Double.NaN);
        int wt = waterStatus(m);
        out.add(new Row("waterKg", "Вода", "Body water", w * water / 100, " кг", 1, wt));
        out.add(new Row("water", "Вода, %", "Water rate", water, " %", 1, wt));
        double ecw = ecwPct(m);
        if (!Double.isNaN(ecw)) {
            out.add(new Row("ecw", "Извънклетъчна вода", "Extracellular water", ecw, " %", 1,
                    ecw < 36 ? S_LOW : ecw <= 39 ? S_STD : S_HIGH));
            out.add(new Row("icw", "Вътреклетъчна вода", "Intracellular water",
                    w * water / 100 * (1 - ecw / 100), " кг", 1, ecw > 39 ? S_LOW : ecw < 36 ? S_GOOD : S_STD));
            out.add(new Row("bcm", "Клетъчна маса", "Body cell mass", cellMass(m, ecw), " кг", 1, S_NONE));
        }
        double subc = m.optDouble("subc", Double.NaN);
        // a fixed function of the fat % (≈ 0.72 ×): its verdict is the fat's, by sex and age (1.1.643-ai)
        out.add(new Row("subc", "Подкожни мазнини", "Subcutaneous fat", subc, " %", 1, Double.isNaN(subc) ? S_NONE
                : fs));
        int visc = m.optInt("visc", -1);
        out.add(new Row("visc", "Висцерални мазнини", "Visceral fat", visc < 0 ? Double.NaN : visc, "", 0,
                visc < 0 ? S_NONE : visc < 10 ? S_STD : visc < 15 ? S_HIGH : S_VERY_HIGH));
        double bmr = m.optDouble("bmr", Double.NaN);
        out.add(new Row("bmr", "Базов метаболизъм", "BMR", bmr, " kcal", 0, Double.isNaN(bmr) ? S_NONE
                : bmr >= mifflin(male, w, heightCm, age) ? S_GOOD : S_STD));
        if (!Double.isNaN(bmr)) {
            out.add(new Row("dci", "Дневни калории", "Daily calories", bmr * PAL, " kcal", 0, S_NONE));
        }
        double ob = obesity(m, male, age, heightCm);
        out.add(new Row("obes", "Тегло спрямо стандарта", "Weight vs standard", ob, " %", 0,
                obesityStatus(ob, obesityEdges(m, male, age))));
        double bw = worst(balance(m, male, heightCm));
        if (!Double.isNaN(bw)) {
            out.add(new Row("bal", "Мускулен баланс", "Muscle balance", bw, " %", 0,
                    bw < 5 ? S_GOOD : bw < 10 ? S_STD : S_HIGH));
        }
        double sco = score(m, male, age, heightCm);
        out.add(new Row("score", "Оценка на тялото", "Body score", sco, "", 0, Double.isNaN(sco) ? S_NONE
                : sco < 70 ? S_LOW : sco < 80 ? S_STD : S_GOOD));
        double pa = b.physicalAge;
        out.add(new Row("page", "Възраст на тялото", "Body age", pa, "", 0, Double.isNaN(pa) ? S_NONE
                : pa <= age - 2 ? S_GOOD : pa <= age + 2 ? S_STD : S_HIGH));
        if (!Double.isNaN(b.almi)) {
            out.add(new Row("almi", "Индекс на крайниците", "Limb muscle index", b.almi, " кг/м²", 1,
                    b.almi < (male ? 7.0 : 5.5) ? S_LOW : S_STD));
        }
        if (m.optInt("hr", 0) > 0) {
            int hr = m.optInt("hr");
            out.add(new Row("hr", "Пулс на кантара", "Heart rate", hr, " уд/мин", 0,
                    hr > 100 ? S_HIGH : S_STD));
        }
        out.add(new Row("target", "Здравословно тегло", "Healthy weight", c.target, " кг", 1, S_NONE));
        Row t = new Row("type", "Тип тяло", "Body type", Double.NaN, "", 0, S_NONE);
        t.textBg = typeBg(b);
        t.textEn = typeEn(b);
        out.add(t);
        if (!ScaleInsight.adult(age)) {
            // under 18 the adult norms do not apply: the values without a verdict
            for (Row r : out) {
                r.status = S_NONE;
            }
        }
        return out;
    }

    /** One zone: fat and muscle in kg and % of the vendor's standard, each with its status. */
    public static final class Zone {
        public double fatKg = Double.NaN, fatPct = Double.NaN, musKg = Double.NaN, musPct = Double.NaN;
        public int fatStatus = S_NONE, musStatus = S_NONE;
        /** The zone's share of the body's fat against the typical share (1 = typical, 1.2 = 20 % more). */
        public double fatShare = Double.NaN;
        /** The fat's healthy band and the "high" edge in % of the zone's standard (from Gallagher, per person). */
        public double fatLo = 80, fatHi = 120, fatVh = 160;
        /** The muscle's normal band (% of standard): arms 80–115, trunk and legs 90–110. */
        public double musLo, musHi;
    }

    /** Display order of the zones: left arm, right arm, trunk, left leg, right leg. */
    public static final int[] ORDER = {ScaleProtocol.LEFT_ARM, ScaleProtocol.RIGHT_ARM, ScaleProtocol.TRUNK,
            ScaleProtocol.LEFT_LEG, ScaleProtocol.RIGHT_LEG};

    /**
     * Typical share of the body's fat per zone — the split of the segment estimator itself (ScaleBody.chain: trunk
     * 0.5525, each arm 0.0812, each leg 0.1354 of the fat mass, normalised; the rest comes from the zone's own
     * impedance). It is the same for both sexes, so it is the only fair 100: DXA's female split (trunk ≈ 45 %,
     * Kelly 2009) against an estimator that always puts ≈ 56 % in the trunk read every woman's trunk "high".
     * So a zone's fat follows the body's fat, moved by what that zone's impedance adds or takes.
     */
    static final double[] SHARE_FAT = {0.5605, 0.0824, 0.0824, 0.1374, 0.1374};
    /** The estimator's fat coefficients per zone (ScaleBody.chain): trunk, left arm, right arm, left leg, right leg. */
    static final double[] FAT_COEF = {0.552545, 0.081201, 0.081201, 0.135438, 0.135438};

    /**
     * By segment index. Fat (1.1.632–633-ai, owner: "trunk fat 157 % of norm at 14 % body fat and visceral 3?"): the
     * segment estimator gives each zone c·(body fat) + g(that zone's impedance) — a fixed share of the body's fat,
     * the same for both sexes, moved by the zone's own reading. A zone's standard is therefore what it holds at
     * THIS body's healthy middle of fat (lean mass carrying Gallagher's middle for sex and age), its band what it
     * holds at Gallagher's edges. A zone is never "high" while the body's fat is normal — the scale cannot place fat
     * finer than that; where the fat sits is told only by Zone.fatShare. The vendors measured against a BMI-22 body
     * at 15 % fat with a ~43 % trunk share — every muscular man read "high" in the trunk. Muscle:
     * ScaleInsight.muscleOfNormal.
     */
    public static Zone[] zones(JSONObject m, boolean male, int age, int heightCm) {
        Zone[] z = new Zone[5];
        for (int i = 0; i < 5; i++) {
            z[i] = new Zone();
            boolean arm = i == ScaleProtocol.LEFT_ARM || i == ScaleProtocol.RIGHT_ARM;
            // the floor is the FFMI floor over the median (♂ 17 / 18.9, ♀ 14 / 15.4 ≈ 90 %); arms 10 points wider —
            // their share of the muscle follows upper-body work more than the legs' and the trunk's
            double lo = ScaleInsight.musLowEdge(male);
            z[i].musLo = arm ? lo - 10 : lo;
            z[i].musHi = arm ? 115 : 200 - lo;
        }
        JSONArray f = m != null ? m.optJSONArray("segFat") : null;
        JSONArray k = m != null ? m.optJSONArray("segMus") : null;
        if (f == null || k == null || heightCm < 100) {
            return z;
        }
        double w = m.optDouble("w", Double.NaN);
        double fatKg = m.optDouble("fatKg", w * m.optDouble("fat", Double.NaN) / 100);
        double sw = stdWeightOf(m, male, age, heightCm), mid = fatTarget(male, age) / 100;
        double stdFat = sw * mid, sum = 0;
        for (int i = 0; i < 5; i++) {
            sum += f.isNull(i) ? 0 : Math.max(0, f.optDouble(i));
        }
        double[] fe = ScaleInsight.fatNorm(Double.NaN, male, age, new String[] {"", "", "", "", ""}).edges;
        double leanEff = sw * (1 - mid);
        double[] mus = ScaleInsight.muscleOfNormal(m, male, heightCm);
        for (int i = 0; i < 5; i++) {
            if (!f.isNull(i)) {
                z[i].fatKg = f.optDouble(i);
                if (sum > 0 && fatKg > 0 && stdFat > 0) {
                    z[i].fatShare = z[i].fatKg / sum / SHARE_FAT[i];
                    // the estimator: zone = c·body fat + g(the zone's own impedance). The zone's standard is what it
                    // holds at this body's healthy middle of fat, the band what it holds at Gallagher's edges
                    double c = FAT_COEF[i], g = z[i].fatKg - c * fatKg, at = c * stdFat + g;
                    if (at > 0.05) {
                        z[i].fatPct = z[i].fatKg / at * 100;
                        z[i].fatLo = (c * leanEff * fe[2] / (100 - fe[2]) + g) / at * 100;
                        z[i].fatHi = (c * leanEff * fe[3] / (100 - fe[3]) + g) / at * 100;
                        z[i].fatVh = (c * leanEff * fe[4] / (100 - fe[4]) + g) / at * 100;
                        // less fat in a zone is never a warning; above the healthy band's top is excess
                        z[i].fatStatus = z[i].fatPct < z[i].fatLo ? S_GOOD : z[i].fatPct <= z[i].fatHi ? S_STD
                                : z[i].fatPct <= z[i].fatVh ? S_HIGH : S_VERY_HIGH;
                    }
                }
            }
            if (!k.isNull(i)) {
                z[i].musKg = k.optDouble(i);
                z[i].musPct = mus[i];
                if (!Double.isNaN(z[i].musPct)) {
                    z[i].musStatus = z[i].musPct < z[i].musLo ? S_LOW : z[i].musPct <= z[i].musHi ? S_STD : S_GOOD;
                }
            }
        }
        return z;
    }

    public static String zoneBg(int seg) {
        switch (seg) {
            case ScaleProtocol.TRUNK: return "Торс";
            case ScaleProtocol.LEFT_ARM: return "Лява ръка";
            case ScaleProtocol.RIGHT_ARM: return "Дясна ръка";
            case ScaleProtocol.LEFT_LEG: return "Ляв крак";
            default: return "Десен крак";
        }
    }

    public static String zoneEn(int seg) {
        switch (seg) {
            case ScaleProtocol.TRUNK: return "Trunk";
            case ScaleProtocol.LEFT_ARM: return "Left arm";
            case ScaleProtocol.RIGHT_ARM: return "Right arm";
            case ScaleProtocol.LEFT_LEG: return "Left leg";
            default: return "Right leg";
        }
    }

    // ================================================================ the interactive analysis: metrics as tiles

    public static final int G_FAT = 0, G_MUSCLE = 1, G_BUILD = 2, G_BODY = 3;

    public static String groupBg(int g) {
        return g == G_FAT ? "Мазнини" : g == G_MUSCLE ? "Мускулатура" : g == G_BUILD ? "Вода, белтък, кости" : "Общи показатели";
    }

    public static String groupEn(int g) {
        return g == G_FAT ? "Fat" : g == G_MUSCLE ? "Muscle" : g == G_BUILD ? "Water, protein, bone" : "General";
    }

    /** One tile of the analysis: its value on a 5-sector norm, the status word that matches the sector, a line. */
    public static final class Metric {
        public final String key, bg, en;
        public final int group;
        public double value = Double.NaN;
        public String unit = "";
        public int decimals = 1;
        /** The same value in other units ("49.6 кг" under "60.9 %"). */
        public String subBg = "", subEn = "";
        public ScaleInsight.Norm norm;
        public int status = S_NONE;
        /** Which way is good for the change: 1 more, −1 less, 0 neither (weight). */
        public int dir;
        public String whatBg = "", whatEn = "";

        Metric(String key, int group, String bg, String en) {
            this.key = key;
            this.group = group;
            this.bg = bg;
            this.en = en;
        }

        public String text() {
            return Double.isNaN(value) ? "—" : decimals == 0 ? String.valueOf(Math.round(value))
                    : String.valueOf(Math.round(value * 10) / 10.0);
        }
    }

    static final String[] N_BOTH_BG = {"много ниско", "ниско", "норма", "високо", "много високо"};
    static final String[] N_BOTH_EN = {"very low", "low", "normal", "high", "very high"};
    static final String[] N_MORE_BG = {"много ниско", "ниско", "норма", "добро", "отлично"};
    static final String[] N_MORE_EN = {"very low", "low", "normal", "good", "excellent"};
    static final String[] N_FAT_BG = {"много ниски", "ниски", "норма", "повишени", "високи"};
    static final String[] N_FAT_EN = {"very low", "low", "normal", "elevated", "high"};
    static final String[] N_AGE_BG = {"много по-ниска", "по-ниска", "отговаря", "по-висока", "много по-висока"};
    static final String[] N_AGE_EN = {"much younger", "younger", "matches", "older", "much older"};

    static final int[] M_BOTH = {S_LOW, S_LOW, S_STD, S_HIGH, S_VERY_HIGH};
    static final int[] M_MORE = {S_LOW, S_LOW, S_STD, S_GOOD, S_GOOD};
    static final int[] M_FATS = {S_LOW, S_GOOD, S_STD, S_HIGH, S_VERY_HIGH};
    static final int[] M_VISC = {S_STD, S_STD, S_STD, S_HIGH, S_VERY_HIGH};
    static final int[] M_AGE = {S_GOOD, S_GOOD, S_STD, S_HIGH, S_VERY_HIGH};

    static String[] pick(boolean bg, String[] b, String[] e) {
        return bg ? b : e;
    }

    static ScaleInsight.Norm scaled(ScaleInsight.Norm n, double k, double v, String unit, int dec) {
        double[] e = new double[6];
        for (int i = 0; i < 6; i++) {
            e[i] = n.edges[i] * k;
        }
        return ScaleInsight.norm(e, n.colors, n.names, v, unit, dec, n.source);
    }

    /** Muscle bands in % of this body's standard (ScaleInsight.leanRatio): floor ≈ 90, its mirror ≈ 110. */
    static double[] musPct(boolean male) {
        double lo = ScaleInsight.musLowEdge(male);
        return new double[] {lo - 30, lo - 15, lo, 200 - lo, 215 - lo, 240 - lo};
    }

    /**
     * A bar in the value's own unit whose bands are a relative scale: the value sits where `at` (its % of the
     * standard) sits in `pct` — so the bar and the status are the same verdict, shown in kg or %.
     */
    static ScaleInsight.Norm rel(double[] pct, double v, double at, int[] cols, String[] names, String unit,
            int dec, String source) {
        double[] e = new double[6];
        for (int i = 0; i < 6; i++) {
            e[i] = Double.isNaN(at) || at <= 0 ? Double.NaN : v * pct[i] / at;
        }
        return ScaleInsight.norm(e, cols, names, v, unit, dec, source);
    }

    static void put(Metric m, ScaleInsight.Norm n, int[] map) {
        m.norm = n;
        int s = n.sector();
        m.status = s < 0 ? S_NONE : map[s];
    }

    static String kg(boolean bg, double v) {
        return Double.isNaN(v) ? "" : Math.round(v * 10) / 10.0 + (bg ? " кг" : " kg");
    }

    /**
     * The analysis tiles of one weigh-in, by group; the status word always matches the sector the bar lights.
     * Language: bg = Bulgarian names on the bars.
     */
    public static List<Metric> metrics(JSONObject m, boolean male, int age, int heightCm, boolean bg) {
        List<Metric> out = new ArrayList<Metric>();
        if (m == null || !m.has("fat") || heightCm < 100) {
            return out;
        }
        double w = m.optDouble("w"), h2 = Math.pow(heightCm / 100.0, 2);
        ScaleInsight.Body b = ScaleInsight.body(m, male, heightCm);
        String[] both = pick(bg, N_BOTH_BG, N_BOTH_EN), more = pick(bg, N_MORE_BG, N_MORE_EN);
        String u = bg ? " кг" : " kg";

        // fat
        Metric f = new Metric("fat", G_FAT, "Телесни мазнини", "Body fat");
        f.value = m.optDouble("fat");
        f.unit = " %";
        f.subBg = kg(true, m.optDouble("fatKg"));
        f.subEn = kg(false, m.optDouble("fatKg"));
        f.dir = -1;
        put(f, ScaleInsight.fatNorm(f.value, male, age, pick(bg, N_FAT_BG, N_FAT_EN)), M_FATS);
        f.whatBg = "Делът на мазнините в теглото. Нормата зависи от пола и възрастта.";
        f.whatEn = "The share of fat in the weight. The norm depends on sex and age.";
        out.add(f);
        Metric sc = new Metric("subc", G_FAT, "Подкожни мазнини", "Subcutaneous fat");
        sc.value = m.optDouble("subc", Double.NaN);
        sc.unit = " %";
        sc.dir = -1;
        // the subcutaneous share is the vendor's fixed function of the fat % → its bands are the fat's (by sex
        // and age, Gallagher) passed through the same function, so both always say the same (1.1.643-ai)
        double[] fe = ScaleInsight.fatNorm(Double.NaN, male, age, N_FAT_BG).edges, se = new double[6];
        for (int i = 0; i < 6; i++) {
            se[i] = (fe[i] * -0.0002 + 0.72) * fe[i];
        }
        put(sc, ScaleInsight.norm(se, ScaleInsight.LESS, pick(bg, N_FAT_BG, N_FAT_EN), sc.value, " %", 1,
                "WLA25 · Gallagher 2000"), M_FATS);
        sc.whatBg = "Мазнините под кожата. Повече подкожни мазнини изискват по-висока сила на тока.";
        sc.whatEn = "Fat under the skin. More of it needs a higher current strength.";
        out.add(sc);
        Metric vf = new Metric("visc", G_FAT, "Висцерални мазнини", "Visceral fat");
        vf.value = m.has("visc") ? m.optInt("visc") : Double.NaN;
        vf.decimals = 0;
        vf.dir = -1;
        put(vf, ScaleInsight.visceralNorm(vf.value, both), M_VISC);
        vf.whatBg = "Мазнините около вътрешните органи. Стойност до 9 е в нормата; от 10 нагоре повишава здравния риск.";
        vf.whatEn = "Fat around the internal organs. Up to 9 is normal; 10 and above raises the health risk.";
        out.add(vf);

        // muscle
        Metric mu = new Metric("muscle", G_MUSCLE, "Мускулна маса", "Muscle mass");
        mu.value = m.optDouble("muscle", Double.NaN);
        mu.unit = u;
        mu.subBg = Math.round(mu.value / w * 1000) / 10.0 + " % от теглото";
        mu.subEn = Math.round(mu.value / w * 1000) / 10.0 + " % of the weight";
        mu.dir = 1;
        double lr = ScaleInsight.leanRatio(m, male, heightCm) * 100;
        double[] mp = musPct(male);
        String musSrc = "Schutz 2002 (FFMI) · Webster 1984 · XEMS";
        if (Double.isNaN(lr)) {
            put(mu, scaled(ScaleInsight.muscleNorm(Double.NaN, male, more), h2 * 0.933, mu.value, u, 1), M_MORE);
        } else {
            put(mu, rel(mp, mu.value, lr, ScaleInsight.MORE, more, u, 1, musSrc), M_MORE);
            mu.subBg += " · " + Math.round(lr) + " % от нормата за вас";
            mu.subEn += " · " + Math.round(lr) + " % of your norm";
        }
        mu.whatBg = "Мекотъканна маса без мазнини — мускули заедно с водата в тях. Нормата е за ВАШИЯ ръст и тегло: "
                + "средната безмастна маса на млади хора с този ръст (FFMI " + (male ? "18,9" : "15,4") + " кг/м², "
                + "Schutz 2002) плюс ¼ от теглото над нея — по-тежкото тяло носи повече мускули (Webster 1984). "
                + "Под ~" + Math.round(mp[2]) + " % е ниско, над ~" + Math.round(mp[3]) + " % — отлично. "
                + "Сравнява се с млади хора на всяка възраст, както саркопенията (EWGSOP2).";
        mu.whatEn = "Soft lean mass — muscle with its water. The norm is for YOUR height and weight: young adults' "
                + "median fat-free mass for the height (FFMI " + (male ? "18.9" : "15.4") + ", Schutz 2002) plus ¼ of "
                + "the weight above it — a heavier body carries more muscle (Webster 1984). Under ~" + Math.round(mp[2])
                + " % is low, over ~" + Math.round(mp[3]) + " % excellent; judged against young adults at any age, "
                + "as sarcopenia is (EWGSOP2).";
        out.add(mu);
        Metric sk = new Metric("skel", G_MUSCLE, "Скелетни мускули", "Skeletal muscle");
        sk.value = m.optDouble("skel", Double.NaN);
        sk.unit = " %";
        sk.subBg = kg(true, w * sk.value / 100);
        sk.subEn = kg(false, w * sk.value / 100);
        sk.dir = 1;
        double[] ke = male ? new double[] {20, 28, 33.3, 43.5, 48, 60} : new double[] {15, 21, 25.1, 36.1, 40, 50};
        if (Double.isNaN(lr)) {
            put(sk, ScaleInsight.norm(ke, ScaleInsight.MORE, more, sk.value, " %", 1, "Janssen 2000 (MRI)"), M_MORE);
        } else {
            // % of the weight falls with fat alone: the verdict is the muscle's against this body's norm
            put(sk, rel(mp, sk.value, lr, ScaleInsight.MORE, more, " %", 1, musSrc), M_MORE);
        }
        sk.whatBg = "Мускулите, които движат тялото и които EMS тренира. Растат при силово натоварване и достатъчно белтък.";
        sk.whatEn = "The muscles that move the body and that EMS trains. They grow with strength work and enough protein.";
        out.add(sk);
        Metric le = new Metric("lean", G_MUSCLE, "Безмазнена маса", "Fat-free mass");
        le.value = m.optDouble("lean", Double.NaN);
        le.unit = u;
        le.subBg = "FFMI " + Math.round(b.ffmi * 10) / 10.0;
        le.subEn = le.subBg;
        le.dir = 1;
        if (Double.isNaN(lr)) {
            put(le, scaled(ScaleInsight.muscleNorm(Double.NaN, male, more), h2, le.value, u, 1), M_MORE);
        } else {
            put(le, rel(mp, le.value, lr, ScaleInsight.MORE, more, u, 1, musSrc), M_MORE);
        }
        le.whatBg = "Цялото тегло без мазнините: мускули, кости, вода и органи. Индексът спрямо ръста (FFMI) е по-точен от ИТМ.";
        le.whatEn = "All of the weight except fat: muscle, bone, water and organs. The index for the height (FFMI) is more accurate than BMI.";
        out.add(le);
        if (!Double.isNaN(b.almi)) {
            Metric al = new Metric("almi", G_MUSCLE, "Индекс на крайниците", "Limb muscle index");
            al.value = b.almi;
            al.unit = bg ? " кг/м²" : " kg/m²";
            al.subBg = kg(true, b.almi * h2) + " в ръцете и краката";
            al.subEn = kg(false, b.almi * h2) + " in the arms and legs";
            al.dir = 1;
            double[] ae = male ? new double[] {5.0, 6.0, 7.0, 9.3, 10.2, 12.0} : new double[] {3.8, 4.7, 5.5, 6.9, 7.4, 9.0};
            put(al, ScaleInsight.norm(ae, ScaleInsight.MORE, more, al.value, al.unit, 1,
                    "EWGSOP2 2019 · Imboden 2017"), M_MORE);
            al.whatBg = "Мускулите на ръцете и краката спрямо ръста. Под " + (male ? "7,0" : "5,5")
                    + " е признак за загуба на мускулна маса (саркопения) — точно това EMS възстановява.";
            al.whatEn = "Arm and leg muscle for the height. Below " + (male ? "7.0" : "5.5")
                    + " signals muscle loss (sarcopenia) — exactly what EMS rebuilds.";
            out.add(al);
        }

        double[] ba = balance(m, male, heightCm);
        double bw = worst(ba);
        if (!Double.isNaN(bw)) {
            Metric bl = new Metric("bal", G_MUSCLE, "Мускулен баланс", "Muscle balance");
            bl.value = bw;
            bl.unit = " %";
            bl.decimals = 0;
            bl.subBg = "ръце " + pct0(ba[0]) + " · крака " + pct0(ba[1]) + " · горе/долу " + pct0(ba[2]);
            bl.subEn = "arms " + pct0(ba[0]) + " · legs " + pct0(ba[1]) + " · upper/lower " + pct0(ba[2]);
            bl.dir = -1;
            put(bl, ScaleInsight.norm(new double[] {0, 0.01, 5, 10, 15, 40}, ScaleInsight.LESS,
                    pick(bg, new String[] {"балансирано", "балансирано", "леко", "неравно", "силно неравно"},
                            new String[] {"balanced", "balanced", "slight", "uneven", "strongly uneven"}),
                    bw, " %", 0, "InBody 270 (баланс)"), new int[] {S_GOOD, S_GOOD, S_STD, S_HIGH, S_VERY_HIGH});
            bl.whatBg = "Най-голямата разлика в мускулите: лява/дясна ръка, ляв/десен крак или ръце спрямо крака "
                    + "(всяко спрямо нормата си). До 5 % е балансирано, над 10 % — EMS с повече ток на по-слабата страна "
                    + "не помага; помагат едностранни упражнения.";
            bl.whatEn = "The largest muscle difference: left/right arm, left/right leg or arms against legs (each "
                    + "against its norm). Under 5 % is balanced, over 10 % calls for single-side exercises.";
            out.add(bl);
        }

        // water and frame
        Metric wa = new Metric("water", G_BUILD, "Вода", "Body water");
        wa.value = m.optDouble("water", Double.NaN);
        wa.unit = " %";
        wa.subBg = kg(true, w * wa.value / 100);
        wa.subEn = kg(false, w * wa.value / 100);
        wa.dir = 1;
        ScaleInsight.Norm wn = ScaleInsight.waterNorm(m, male, pick(bg, ScaleInsight.WATER_BG, ScaleInsight.WATER_EN));
        if (Double.isNaN(wn.value)) {
            wa.norm = wn;
            wa.status = S_NONE;
        } else {
            put(wa, wn, new int[] {S_GOOD, S_GOOD, S_STD, S_HIGH, S_VERY_HIGH});
        }
        wa.whatBg = "Общото количество вода в тялото — около 73 % от безмазнената маса. Като процент от теглото пада "
                + "само защото има повече мазнини, без да сте обезводнени. Оценката е по измереното разпределение: "
                + "колко от водата е извън клетките (норма до 39 %).";
        wa.whatEn = "Total body water — about 73 % of the fat-free mass. As % of the weight it falls merely with more "
                + "fat, without dehydration. It is judged by the measured split: how much of it is outside the cells "
                + "(normal up to 39 %).";
        out.add(wa);
        Metric pr = new Metric("prot", G_BUILD, "Белтък", "Protein");
        pr.value = m.optDouble("prot", Double.NaN);
        pr.unit = " %";
        pr.subBg = kg(true, w * pr.value / 100);
        pr.subEn = kg(false, w * pr.value / 100);
        pr.dir = 1;
        if (Double.isNaN(lr)) {
            put(pr, ScaleInsight.norm(new double[] {8, 12, 16, 20, 22, 26}, ScaleInsight.MORE, more, pr.value, " %",
                    1, "WLA25 / Fitdays"), M_MORE);
        } else {
            put(pr, rel(mp, pr.value, lr, ScaleInsight.MORE, more, " %", 1, musSrc), M_MORE);
        }
        pr.whatBg = "Белтъкът в тялото — основен градивен материал на мускулите.";
        pr.whatEn = "Body protein — the main building material of muscle.";
        out.add(pr);
        double ecw = ecwPct(m);
        if (!Double.isNaN(ecw)) {
            Metric ec = new Metric("ecw", G_BUILD, "Извънклетъчна вода", "Extracellular water");
            ec.value = ecw;
            ec.unit = " %";
            double tbw = w * m.optDouble("water", Double.NaN) / 100;
            ec.subBg = kg(true, tbw * ecw / 100) + " · клетъчна маса " + kg(true, cellMass(m, ecw));
            ec.subEn = kg(false, tbw * ecw / 100) + " · cell mass " + kg(false, cellMass(m, ecw));
            ec.dir = 0;
            put(ec, ScaleInsight.norm(new double[] {33, 35, 36, 39, 40, 43}, ScaleInsight.BOTH, both, ecw, " %", 1,
                    "Hanai · InBody 36–39 %"), M_BOTH);
            ec.whatBg = "Каква част от водата е извън клетките. Расте при подуване (след тежка тренировка, при "
                    + "задръжка на течности) и когато клетките губят вода; пада при добре хидратирани мускули. "
                    + "Изчислява се от двете честоти на тока — най-сигурна е промяната от измерване до измерване.";
            ec.whatEn = "How much of the water is outside the cells. It rises with swelling (after a hard session, "
                    + "fluid retention) and when the cells lose water. From the two frequencies — the change between "
                    + "weigh-ins is the surest part.";
            out.add(ec);
            Metric ic = new Metric("icw", G_BUILD, "Вътреклетъчна вода", "Intracellular water");
            ic.value = 100 - ecw;
            ic.unit = " %";
            ic.subBg = kg(true, tbw * (1 - ecw / 100)) + " · " + Math.round(100 - ecw) + " % от водата";
            ic.subEn = kg(false, tbw * (1 - ecw / 100)) + " · " + Math.round(100 - ecw) + " % of the water";
            ic.dir = 1;
            put(ic, ScaleInsight.norm(new double[] {57, 60, 61, 64, 65, 67}, ScaleInsight.MORE, more, ic.value, " %",
                    1, "Hanai · InBody 61–64 %"), M_MORE);
            ic.whatBg = "Водата в клетките — главно в мускулите. Расте с мускулната маса и с доброто възстановяване; "
                    + "пада при обезводняване на клетките и при загуба на мускули. Повече е по-добре.";
            ic.whatEn = "The water inside the cells — mostly in muscle. It grows with muscle and good recovery and "
                    + "falls when the cells dry out or muscle is lost. More is better.";
            out.add(ic);
        }
        Metric bo = new Metric("bone", G_BUILD, "Костна маса", "Bone mass");
        bo.value = m.optDouble("bone", Double.NaN);
        bo.unit = u;
        bo.dir = 1;
        // not measured by BIA (a fixed 6.7 % of the lean): shown as an estimate, without a bar or a verdict
        bo.whatBg = "Минералното съдържание на костите — оценка (около 6,7 % от безмазнената маса). Кантарът не мери "
                + "костите, затова няма оценка „ниско / норма“; за плътност на костите — DXA.";
        bo.whatEn = "The bone mineral content — an estimate (about 6.7 % of the fat-free mass). The scale does not "
                + "measure bone, so there is no low / normal verdict; for bone density — DXA.";
        out.add(bo);

        // body and energy
        Control c = control(m, male, age, heightCm);
        Metric we = new Metric("w", G_BODY, "Тегло", "Weight");
        we.value = w;
        we.unit = u;
        we.subBg = Double.isNaN(c.target) ? "" : "здравословно: " + kg(true, c.target);
        we.subEn = Double.isNaN(c.target) ? "" : "healthy " + kg(false, c.target);
        we.dir = 0;
        if (!Double.isNaN(c.target)) {
            double t = c.target;
            put(we, ScaleInsight.norm(new double[] {0.7 * t, 0.82 * t, 0.92 * t, 1.08 * t, 1.2 * t, 1.45 * t},
                    ScaleInsight.BOTH, both, w, u, 1, "XEMS"), M_BOTH);
        }
        we.whatBg = "Здравословното тегло се определя от собствената мускулна маса при здравословен процент мазнини.";
        we.whatEn = "The healthy weight is derived from the client's own muscle mass at a healthy fat percentage.";
        out.add(we);
        Metric bm = new Metric("bmi", G_BODY, "ИТМ", "BMI");
        bm.value = m.optDouble("bmi", Double.NaN);
        bm.dir = 0;
        put(bm, ScaleInsight.bmiNorm(bm.value, both), M_BOTH);
        if (bm.value >= 25 && fatOk(m, male, age)) {
            bm.status = S_STD;    // the weight over BMI 25 is muscle: the fat % decides, not BMI
            bm.subBg = "над 25 от мускули, не от мазнини";
            bm.subEn = "over 25 by muscle, not fat";
        }
        bm.whatBg = "Съотношение тегло/ръст. Не различава мускули от мазнини и при атлетично телосложение надценява.";
        bm.whatEn = "Weight relative to height. It does not tell muscle from fat and overrates athletic builds.";
        out.add(bm);
        Metric me = new Metric("bmr", G_BODY, "Базов метаболизъм", "Basal metabolic rate");
        me.value = m.optDouble("bmr", Double.NaN);
        me.unit = " kcal";
        me.decimals = 0;
        me.dir = 1;
        double mf = mifflin(male, w, heightCm, age);
        put(me, ScaleInsight.norm(new double[] {0.72 * mf, 0.85 * mf, 0.95 * mf, 1.05 * mf, 1.15 * mf, 1.35 * mf},
                ScaleInsight.MORE, more, me.value, " kcal", 0, "Katch–McArdle · Mifflin"), M_MORE);
        me.whatBg = "Енергията, която тялото изразходва в покой за едно денонощие.";
        me.whatEn = "The energy the body uses at rest in a day.";
        out.add(me);
        if (!Double.isNaN(me.value)) {
            Metric dc = new Metric("dci", G_BODY, "Дневни калории", "Daily calories");
            dc.value = me.value * PAL;
            dc.unit = " kcal";
            dc.decimals = 0;
            dc.subBg = "при умерена активност (×1,55)";
            dc.subEn = "at a moderately active life (×1.55)";
            dc.whatBg = "Колко енергия харчи тялото за ден при умерена активност — базовият метаболизъм × 1,55. "
                    + "За отслабване се яде с 300–500 kcal по-малко, за мускули — с 200–300 повече.";
            dc.whatEn = "The energy the body spends in a day at a moderately active life — BMR × 1.55. "
                    + "To lose fat eat 300–500 kcal less, to build muscle 200–300 more.";
            out.add(dc);
        }
        double obv = obesity(m, male, age, heightCm);
        if (!Double.isNaN(obv)) {
            Metric ob = new Metric("obes", G_BODY, "Тегло спрямо стандарта", "Weight vs standard");
            ob.value = obv;
            ob.unit = " %";
            ob.decimals = 0;
            double sw = stdWeightOf(m, male, age, heightCm), bmiW = ScaleBody.stdWeight(heightCm, male);
            boolean own = m.has("lean") || m.has("fatKg");
            ob.subBg = "от стандартното за вас " + kg(true, sw) + (own ? " (по ИТМ " + (male ? "22" : "21") + ": "
                    + kg(true, bmiW) + ")" : "");
            ob.subEn = "of your standard " + kg(false, sw) + (own ? " (by BMI " + (male ? "22" : "21") + ": "
                    + kg(false, bmiW) + ")" : "");
            ob.dir = 0;
            double[] oe = obesityEdges(m, male, age);
            put(ob, ScaleInsight.norm(oe, ScaleInsight.BOTH, both, obv, " %", 0, own ? "Gallagher 2000 · XEMS"
                    : "InBody 270"), M_BOTH);
            ob.status = obesityStatus(obv, oe);
            ob.whatBg = "(В Unique Health / InBody: „степен на затлъстяване“.) Теглото спрямо стандартното за ВАШЕТО "
                    + "тяло: собствената ви мускулна (безмастна) маса плюс мазнини в средата на здравословния диапазон "
                    + "за пол и възраст. 100 % = точно там; зелената зона = здравословните мазнини. Кантарите и InBody "
                    + "мерят спрямо ИТМ " + (male ? "22" : "21") + " (" + kg(true, bmiW) + ") — таблица, която не "
                    + "различава мускули от мазнини и поставя всеки мускулест човек „над нормата“.";
            ob.whatEn = "The weight against the standard for YOUR body: your own lean mass plus fat at the middle of "
                    + "the healthy range for sex and age. 100 % = right there; the green band = healthy fat. Scales and "
                    + "InBody use BMI " + (male ? "22" : "21") + " (" + kg(false, bmiW) + ") — a table that does not "
                    + "tell muscle from fat and puts every muscular person \"over the norm\".";
            out.add(ob);
        }
        Metric pa = new Metric("page", G_BODY, "Възраст на тялото", "Body age");
        pa.value = b.physicalAge;
        pa.decimals = 0;
        boolean heart = !Double.isNaN(b.restHr);
        pa.subBg = "реална " + age + (heart ? " · пулс " + Math.round(b.restHr) : "");
        pa.subEn = "actual " + age + (heart ? " · HR " + Math.round(b.restHr) : "");
        pa.dir = -1;
        ScaleInsight.Norm an = ScaleInsight.ageNorm(pa.value, age, pick(bg, N_AGE_BG, N_AGE_EN));
        put(pa, an, M_AGE);
        pa.whatBg = "Къде е тялото спрямо хората от същия пол и възраст: мускулатура, мазнини"
                + (heart ? " и пулс в покой" : "; при измерен пулс в покой се включва и той") + ".";
        pa.whatEn = "Where the body stands among people of the same sex and age: muscle, fat"
                + (heart ? " and resting heart rate" : "; a measured resting heart rate is included too") + ".";
        out.add(pa);
        int hr = m.optInt("hr", 0);
        if (hr > 0) {
            Metric he = new Metric("hr", G_BODY, "Пулс на кантара", "Heart rate on the scale");
            he.value = hr;
            he.unit = bg ? " уд/мин" : " bpm";
            he.decimals = 0;
            he.dir = -1;
            put(he, ScaleInsight.norm(new double[] {35, 50, 60, 90, 105, 140}, ScaleInsight.LESS,
                    pick(bg, new String[] {"много нисък", "нисък", "норма", "висок", "много висок"},
                            new String[] {"very low", "low", "normal", "high", "very high"}), he.value, he.unit, 0,
                    "AHA"), new int[] {S_STD, S_GOOD, S_STD, S_HIGH, S_VERY_HIGH});
            he.whatBg = "Пулсът, измерен през дръжките на кантара, прав. Прав е с 5–10 удара по-висок от пулса в покой легнал.";
            he.whatEn = "The heart rate measured through the scale's handles, standing. Standing reads 5–10 beats above lying at rest.";
            out.add(he);
        }
        double sv = score(m, male, age, heightCm);
        if (!Double.isNaN(sv)) {
            Metric so = new Metric("score", G_BODY, "Оценка на тялото", "Body score");
            so.value = sv;
            so.decimals = 0;
            so.subBg = "от 100";
            so.subEn = "of 100";
            so.dir = 1;
            put(so, ScaleInsight.norm(new double[] {0, 50, 70, 80, 90, 101}, ScaleInsight.MORE, more, sv, "", 0,
                    "InBody (правило)"), M_MORE);
            so.whatBg = "Обобщение в една цифра: 80 точки, минус по точка за всеки килограм мазнини над здравословните "
                    + "и за всеки килограм липсваща безмазнена маса, плюс по точка за всеки килограм над нормата (до 20).";
            so.whatEn = "One number: 80 points, minus one per kg of fat over the healthy amount and per kg of missing "
                    + "lean mass, plus one per kg of lean mass over the norm (up to 20).";
            out.add(so);
        }
        if (!ScaleInsight.adult(age)) {
            // under 18 the adult norms do not apply: the values without a bar or a verdict
            for (Metric x : out) {
                x.norm = null;
                x.status = S_NONE;
                x.whatBg = "Под 18 години нормите за възрастни не важат — стойността е без оценка. " + x.whatBg;
                x.whatEn = "Under 18 the adult norms do not apply — the value has no verdict. " + x.whatEn;
            }
        }
        return out;
    }

    /** One metric of a weigh-in by key (for its line through the history); NaN when not there. */
    public static double value(JSONObject m, String key, boolean male, int age, int heightCm) {
        for (Metric x : metrics(m, male, age, heightCm, true)) {
            if (x.key.equals(key)) {
                return x.value;
            }
        }
        return Double.NaN;
    }

    /** The zone's fat (% of this body's zone standard) on its bar: the band from Gallagher (Zone.fatLo/Hi/Vh). */
    public static ScaleInsight.Norm zoneFatNorm(Zone z, boolean bg) {
        return ScaleInsight.norm(new double[] {0, z.fatLo / 2, z.fatLo, z.fatHi, z.fatVh, z.fatVh * 1.6},
                ScaleInsight.LESS, pick(bg, new String[] {"много ниско", "ниско", "норма", "повишено", "високо"},
                        new String[] {"very low", "low", "standard", "elevated", "high"}), z.fatPct, " %", 0,
                "Gallagher 2000 · XEMS");
    }

    /** The zone's muscle (% of this body's standard) on its bar, with the zone's own band (Zone.musLo/Hi). */
    public static ScaleInsight.Norm zoneMuscleNorm(Zone z, boolean bg) {
        double[] e = {z.musLo - 30, z.musLo - 10, z.musLo, z.musHi, z.musHi + 15, z.musHi + 45};
        return ScaleInsight.norm(e, ScaleInsight.MORE, pick(bg, N_MORE_BG, N_MORE_EN), z.musPct, " %", 0,
                "Schutz 2002 (FFMI) · Webster 1984 · XEMS");
    }

    /** The metric that needs attention first: very high / high / low before the rest; else body fat. */
    public static int focusOf(List<Metric> ms) {
        int best = 0, rank = -1;
        for (int i = 0; i < ms.size(); i++) {
            int s = ms.get(i).status;
            int r = s == S_VERY_HIGH ? 3 : s == S_HIGH ? 2 : s == S_LOW ? 1 : 0;
            if (ms.get(i).key.equals("bmi")) {
                r = 0;   // BMI alone does not lead
            }
            if (r > rank) {
                rank = r;
                best = i;
            }
        }
        return best;
    }
}
