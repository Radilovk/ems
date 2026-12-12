package com.isaigu.gymapp.wearable.scale;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * What one value of a weigh-in means for THIS person — said for a wide audience, from the number itself, the
 * other values of the same weigh-in and the change since the client's own earlier ones. Pure Java.
 * <ul>
 *   <li>Blocks: "Вашата стойност" (what this number says), "Защо може да е така" (likely causes, from the other
 *       values), "Свързано с" (what moves with it), "Какво помага" (what to do; EMS where it fits).</li>
 *   <li>Water: the extracellular share (two frequencies) + where the change sits against the client's baseline
 *       ({@link ScaleInsight#readiness}: Δρ per segment, legs' Z20, weight) → retention pattern: legs only
 *       (standing, heat, evening), one zone (load, bruise, local inflammation), the whole body (salt, alcohol,
 *       sleep, cycle, illness, a hard session), dried cells (weight down, Z20 up). Never a diagnosis: when it stays
 *       high without a reason, or with visible swelling, the text sends to a doctor.</li>
 * </ul>
 * docs/xems-scale.md "Explanations per value".
 */
public final class ScaleExplain {
    private ScaleExplain() {}

    /** One block: heading + text. */
    public static final class Block {
        public final String head, body;

        Block(String head, String body) {
            this.head = head;
            this.body = body;
        }
    }

    /** Context of one weigh-in, computed once. */
    static final class Ctx {
        JSONObject m, prev;
        boolean male, bg;
        int age, h;
        Map<String, ScaleDetail.Metric> by = new HashMap<String, ScaleDetail.Metric>();
        ScaleInsight.Readiness r;
        ScaleInsight.Body b;
        double w;

        String t(String bgText, String enText) {
            return bg ? bgText : enText;
        }

        double v(String key) {
            ScaleDetail.Metric x = by.get(key);
            return x == null ? Double.NaN : x.value;
        }

        int st(String key) {
            ScaleDetail.Metric x = by.get(key);
            return x == null ? ScaleDetail.S_NONE : x.status;
        }

        /** The same value on the previous weigh-in (NaN without one). */
        double before(String key) {
            return prev == null ? Double.NaN : ScaleDetail.value(prev, key, male, age, h);
        }

        boolean high(String key) {
            int s = st(key);
            return s == ScaleDetail.S_HIGH || s == ScaleDetail.S_VERY_HIGH;
        }

        boolean low(String key) {
            return st(key) == ScaleDetail.S_LOW;
        }

        int hour() {
            java.util.Calendar c = java.util.Calendar.getInstance();
            c.setTimeInMillis(m.optLong("t"));
            return c.get(java.util.Calendar.HOUR_OF_DAY);
        }
    }

    static String n1(double v) {
        return String.valueOf(Math.round(v * 10) / 10.0);
    }

    /** One part of body age in years, bounded as the whole is (span · tanh) so a part never reads absurd. */
    static String partAge(double years, int passport) {
        double d = years - passport;
        return String.valueOf(Math.round(Math.max(ScaleInsight.MIN_AGE,
                passport + ScaleInsight.AGE_SPAN * Math.tanh(d / ScaleInsight.AGE_SPAN))));
    }

    static String n0(double v) {
        return String.valueOf(Math.round(v));
    }

    static String signed(double v, String unit) {
        return (v > 0 ? "+" : v < 0 ? "−" : "") + n1(Math.abs(v)) + unit;
    }

    /** The blocks for one metric of the weigh-in at {@code at}. Empty when there is nothing to say. */
    public static List<Block> of(String key, JSONArray hist, int at, boolean male, int age, int heightCm, boolean bg) {
        List<Block> out = new ArrayList<Block>();
        JSONObject m = hist != null ? hist.optJSONObject(at) : null;
        if (m == null || heightCm < 100) {
            return out;
        }
        Ctx c = new Ctx();
        c.m = m;
        c.male = male;
        c.bg = bg;
        c.age = age;
        c.h = heightCm;
        c.w = m.optDouble("w", Double.NaN);
        for (int i = at - 1; i >= 0; i--) {
            JSONObject o = hist.optJSONObject(i);
            if (o != null && o.has("fat")) {
                c.prev = o;
                break;
            }
        }
        for (ScaleDetail.Metric x : ScaleDetail.metrics(m, male, age, heightCm, bg)) {
            c.by.put(x.key, x);
        }
        c.r = ScaleInsight.readiness(hist, at);
        c.b = ScaleInsight.body(m, male, heightCm);
        if ("ecw".equals(key) || "icw".equals(key) || "water".equals(key)) {
            water(c, key, out);
        } else if ("fat".equals(key) || "subc".equals(key) || "visc".equals(key)) {
            fat(c, key, out);
        } else if ("muscle".equals(key) || "skel".equals(key) || "lean".equals(key) || "almi".equals(key)) {
            muscle(c, key, out);
        } else if ("bal".equals(key)) {
            balance(c, out);
        } else if ("prot".equals(key) || "bone".equals(key)) {
            build(c, key, out);
        } else if ("w".equals(key) || "bmi".equals(key) || "obes".equals(key)) {
            weight(c, key, out);
        } else if ("bmr".equals(key) || "dci".equals(key)) {
            energy(c, key, out);
        } else if ("page".equals(key) || "score".equals(key)) {
            summary(c, key, out);
        } else if ("hr".equals(key)) {
            heart(c, out);
        }
        change(c, key, out);
        return out;
    }

    static void add(List<Block> out, String head, StringBuilder body) {
        String s = body.toString().trim();
        if (s.length() > 0) {
            out.add(new Block(head, s));
        }
    }

    // ================================================================ water

    static final String[] SEG_BG = {"трупа", "лявата ръка", "дясната ръка", "левия крак", "десния крак"};
    static final String[] IN_BG = {"в трупа", "в лявата ръка", "в дясната ръка", "в левия крак", "в десния крак"};
    static final String[] SEG_EN = {"the trunk", "the left arm", "the right arm", "the left leg", "the right leg"};

    static void water(Ctx c, String key, List<Block> out) {
        double ecw = ScaleDetail.ecwPct(c.m);
        double water = c.m.optDouble("water", Double.NaN);
        double tbw = c.w * water / 100;
        StringBuilder you = new StringBuilder(), why = new StringBuilder(), rel = new StringBuilder(),
                help = new StringBuilder();
        if ("water".equals(key) && !Double.isNaN(water)) {
            you.append(c.t("Водата е " + n1(tbw) + " кг — " + n1(water) + " % от теглото. ",
                    "Water is " + n1(tbw) + " kg — " + n1(water) + " % of the weight. "));
            if (c.high("fat") || c.st("fat") == ScaleDetail.S_STD && water < (c.male ? 55 : 50)) {
                you.append(c.t("Мазнините почти не държат вода (около 10 %), а мускулите — около 75 %. Затова при "
                                + "повече мазнини процентът вода пада, без тялото да е жадно. ",
                        "Fat holds little water (about 10 %), muscle about 75 %. With more fat the water % drops "
                                + "without the body being thirsty. "));
            } else if (c.st("muscle") == ScaleDetail.S_GOOD) {
                you.append(c.t("Високият дял вода идва главно от мускулите — те са около три четвърти вода. ",
                        "The high water share comes mainly from muscle — about three quarters water. "));
            }
        }
        if (Double.isNaN(ecw)) {
            if ("water".equals(key)) {
                help.append(c.t("Този кантар мери с една честота — разделяне на вода в и извън клетките няма.",
                        "This scale uses one frequency — no split into water inside and outside the cells."));
            }
            add(out, c.t("Вашата стойност", "Your value"), you);
            add(out, c.t("Какво помага", "What helps"), help);
            return;
        }
        double ecwKg = tbw * ecw / 100, icwKg = tbw - ecwKg;
        if ("icw".equals(key)) {
            you.append(c.t("Вътреклетъчната вода е " + n1(icwKg) + " кг — водата вътре в клетките, главно в мускулите. "
                            + "Тя е „работещата“ вода: расте с мускулите и с доброто възстановяване. ",
                    "Intracellular water is " + n1(icwKg) + " kg — the water inside the cells, mostly in muscle. It "
                            + "is the working water: it grows with muscle and good recovery. "));
        }
        if (!"water".equals(key)) {
            you.append(c.t("Извън клетките (кръв, лимфа, междуклетъчна течност): " + n1(ecwKg) + " кг, "
                            + n1(ecw) + " %. В клетките (главно мускулите): " + n1(icwKg) + " кг, " + n1(100 - ecw)
                            + " %. ",
                    "Outside the cells (blood, lymph, fluid between cells): " + n1(ecwKg) + " kg, " + n1(ecw)
                            + " %. Inside the cells (mostly muscle): " + n1(icwKg) + " kg, " + n1(100 - ecw) + " %. "));
        }
        if (ecw < 36) {
            you.append(c.t("Клетките държат повече вода от обичайното — така изглежда тяло с много мускули, добре "
                            + "възстановено и хидратирано. Признак за задържане на вода няма.",
                    "The cells hold more water than usual — the picture of a muscular, recovered, hydrated body. "
                            + "No sign of water retention."));
        } else if (ecw <= 39) {
            you.append(c.t("Разпределението е нормално (36–39 % извън клетките). Тялото не задържа вода.",
                    "The split is normal (36–39 % outside the cells). The body is not retaining water."));
        } else if (ecw <= 40) {
            you.append(c.t("Малко повече вода е извън клетките от обичайното — лек признак за задържане на течности.",
                    "Slightly more water outside the cells than usual — a mild sign of fluid retention."));
        } else {
            you.append(c.t("Повече вода е извън клетките, отколкото трябва — тялото задържа течности в тъканите.",
                    "More water is outside the cells than it should be — the body is holding fluid in the tissues."));
        }
        // where the change sits, against the client's own baseline
        ScaleInsight.Readiness r = c.r;
        List<Integer> up = new ArrayList<Integer>();
        if (r.known()) {
            for (int s = 0; s < 5; s++) {
                if (!Double.isNaN(r.swell[s]) && r.swell[s] >= ScaleInsight.SWELL_AMBER) {
                    up.add(s);
                }
            }
        }
        boolean legsOnly = !up.isEmpty();
        for (int s : up) {
            legsOnly &= s == ScaleProtocol.LEFT_LEG || s == ScaleProtocol.RIGHT_LEG;
        }
        boolean dried = r.known() && (!Double.isNaN(r.dry) && r.dry >= ScaleInsight.DRY_AMBER
                || !Double.isNaN(r.weight) && r.weight <= -ScaleInsight.WEIGHT_DROP);
        if (!r.known()) {
            why.append(c.t("За да се види дали тялото задържа вода СЕГА, кантарът сравнява с вашите обичайни стойности — "
                            + "трябват поне 2–3 измервания по едно и също време на деня. ",
                    "To see whether the body holds water NOW, the scale compares with your usual values — it needs "
                            + "2–3 weigh-ins at the same time of day. "));
        } else if (up.isEmpty() && !dried) {
            why.append(c.t("Спрямо вашите обичайни стойности няма подуване в никоя зона. ",
                    "Against your usual values no zone is swollen. "));
        } else if (dried) {
            why.append(c.t("Спрямо обичайното клетките са по-сухи" + (!Double.isNaN(r.weight) && r.weight < 0
                            ? " и теглото е с " + n1(-r.weight) + " % по-ниско" : "") + " — най-често от недостатъчно пиене, "
                            + "изпотяване (жега, сауна, тренировка без вода), алкохол предната вечер или кафе. ",
                    "Against your usual the cells are drier" + (!Double.isNaN(r.weight) && r.weight < 0
                            ? " and the weight " + n1(-r.weight) + " % lower" : "") + " — most often too little "
                            + "drink, sweating (heat, sauna, training without water), alcohol the night before or coffee. "));
        } else if (up.size() >= 3) {
            why.append(c.t("Водата се е увеличила в цялото тяло спрямо обичайното. Чести причини: солена храна или "
                            + "много въглехидрати предния ден, алкохол, малко сън, жега, "
                            + (c.male ? "" : "дните преди менструация, ")
                            + "тежка тренировка в последните 1–3 дни, започваща настинка или друга инфекция. ",
                    "Water rose in the whole body against your usual. Common causes: salty food or many carbs the day "
                            + "before, alcohol, little sleep, heat, " + (c.male ? "" : "the days before a period, ")
                            + "a hard session in the last 1–3 days, a starting cold or other infection. "));
        } else if (legsOnly) {
            why.append(c.t("Повече вода има само в краката. Най-често е от гравитацията — дълго стоене или седене, жега, "
                            + (c.hour() >= 15 ? "а и измерването е следобед/вечер, когато това е нормално. "
                            : "дълъг път. ")
                            + "Ако е всеки ден и с видим оток на глезените — за лекар (вени, сърце, бъбреци). ",
                    "Only the legs hold more water. Most often gravity — long standing or sitting, heat, "
                            + (c.hour() >= 15 ? "and the weigh-in is in the afternoon/evening, when it is normal. "
                            : "a long journey. ") + "If it is every day and the ankles swell visibly — see a doctor. "));
        } else {
            StringBuilder z = new StringBuilder();
            for (int i = 0; i < up.size(); i++) {
                z.append(i == 0 ? "" : c.t(" и ", " and ")).append(c.bg ? SEG_BG[up.get(i)] : SEG_EN[up.get(i)]);
            }
            why.append(c.t("Повече вода се е събрала локално — в " + z + ". Местно подуване идва от натоварване на "
                            + "тази зона (мускулна треска 1–3 дни след тренировка), удар, навяхване или местно "
                            + "възпаление (стави, сухожилия). ",
                    "Water gathered locally — in " + z + ". Local swelling comes from load on that zone (soreness "
                            + "1–3 days after training), a knock, a sprain or local inflammation (joints, tendons). "));
        }
        if (ecw > 39 || up.size() >= 3) {
            why.append(c.t("Възпаление също изкарва течност от съдовете в тъканите и вдига този дял — но кантарът не "
                            + "може да каже дали е възпаление; той вижда само, че водата е преразпределена. ",
                    "Inflammation also pushes fluid from the vessels into the tissues and raises this share — the scale "
                            + "cannot tell whether it is inflammation; it only sees the water moved. "));
        }
        // what moves with it
        if (c.st("muscle") == ScaleDetail.S_GOOD || c.st("skel") == ScaleDetail.S_GOOD) {
            rel.append(c.t("Повече мускули → повече вода в клетките и по-нисък дял извън тях. ",
                    "More muscle → more water in the cells and a lower share outside. "));
        } else if (c.low("muscle") || c.low("almi")) {
            rel.append(c.t("По-малко мускули → по-малко вода в клетките; затова делът извън тях расте с годините и при "
                            + "загуба на мускули. ",
                    "Less muscle → less water in the cells; so the outside share grows with age and muscle loss. "));
        }
        double cm = ScaleDetail.cellMass(c.m, ecw);
        if (!Double.isNaN(cm)) {
            rel.append(c.t("Клетъчната маса (вода в клетките + белтък) е " + n1(cm) + " кг — това е „живата“, "
                            + "работещата част от тялото. ",
                    "Cell mass (water in the cells + protein) is " + n1(cm) + " kg — the living, working part of the "
                            + "body. "));
        }
        rel.append(c.t("Токът на EMS минава по-лесно през добре хидратирани мускули; при подуване тъканта е "
                        + "по-чувствителна.",
                "EMS current passes more easily through well-hydrated muscle; swollen tissue is more sensitive."));
        // what helps
        if (dried) {
            help.append(c.t("Пийте вода през деня (около 30–35 мл на кг тегло), повече при жега и тренировка. ",
                    "Drink through the day (about 30–35 ml per kg), more in heat and training. "));
        } else if (ecw > 39 || !up.isEmpty()) {
            help.append(c.t("По-малко сол и алкохол, сън, движение (ходене, EMS лимфодренаж); тежка тренировка "
                            + "на подутата зона — след 1–2 дни. Ако остава над 40 % в няколко поредни сутрешни "
                            + "измервания без причина, или има видим оток или задух — към лекар. ",
                    "Less salt and alcohol, sleep, movement (walking, EMS lymph drainage); hard work on the swollen "
                            + "zone after 1–2 days. If it stays over 40 % on several morning weigh-ins without a "
                            + "reason, or with visible swelling or breathlessness — see a doctor. "));
        } else {
            help.append(c.t("Сравнявайте измерванията по едно и също време (сутрин, преди храна) — тогава промяната "
                            + "с 1–2 % вече е знак.",
                    "Compare weigh-ins at the same time (morning, before food) — then a 1–2 % change is a sign."));
        }
        add(out, c.t("Вашата стойност", "Your value"), you);
        add(out, c.t("Задържа ли тялото вода и защо", "Is the body holding water, and why"), why);
        add(out, c.t("Свързано с", "Moves with"), rel);
        add(out, c.t("Какво помага", "What helps"), help);
    }

    // ================================================================ fat

    static void fat(Ctx c, String key, List<Block> out) {
        StringBuilder you = new StringBuilder(), why = new StringBuilder(), rel = new StringBuilder(),
                help = new StringBuilder();
        double fat = c.v("fat"), fatKg = c.m.optDouble("fatKg", Double.NaN);
        double target = ScaleDetail.fatTarget(c.male, c.age);
        ScaleDetail.Zone[] z = ScaleDetail.zones(c.m, c.male, c.age, c.h);
        int top = -1;
        for (int i = 0; i < 5; i++) {
            if (!Double.isNaN(z[i].fatPct) && (top < 0 || z[i].fatPct > z[top].fatPct)) {
                top = i;
            }
        }
        if ("fat".equals(key)) {
            you.append(c.t("Мазнините са " + n1(fatKg) + " кг (" + n1(fat) + " %). За " + (c.male ? "мъж" : "жена")
                            + " на " + c.age + " г. средата на здравословното е около " + n0(target) + " %. ",
                    "Fat is " + n1(fatKg) + " kg (" + n1(fat) + " %). For a " + (c.male ? "man" : "woman") + " of "
                            + c.age + " the middle of healthy is about " + n0(target) + " %. "));
            if (c.st("fat") == ScaleDetail.S_GOOD || c.low("fat")) {
                you.append(c.t("Под средата сте — стегнато тяло. ", "Below the middle — a lean body. "));
            } else if (c.high("fat")) {
                ScaleDetail.Control ct = ScaleDetail.control(c.m, c.male, c.age, c.h);
                you.append(c.t("Над здравословното сте" + (!Double.isNaN(ct.fat) && ct.fat < 0 ? " с около "
                                + n1(-ct.fat) + " кг" : "") + ". ",
                        "Above healthy" + (!Double.isNaN(ct.fat) && ct.fat < 0 ? " by about " + n1(-ct.fat) + " kg"
                                : "") + ". "));
            } else {
                you.append(c.t("В здравословните граници сте. ", "Within the healthy range. "));
            }
        } else if ("subc".equals(key)) {
            you.append(c.t("Подкожните мазнини са " + n1(c.v("subc")) + " % от теглото — това е слоят под кожата, "
                            + "който се хваща с пръсти. ",
                    "Subcutaneous fat is " + n1(c.v("subc")) + " % of the weight — the layer under the skin you can "
                            + "pinch. "));
        } else {
            int visc = c.m.optInt("visc", 0);
            you.append(c.t("Висцералните мазнини (около органите в корема) са ниво " + visc + ". "
                            + (visc <= 9 ? "Това е в нормата (до 9). " : visc < 15 ? "Над нормата (10–14): "
                            + "това е мазнината, свързана с кръвно, захар и сърце. " : "Високо (15+): ясен здравен риск. "),
                    "Visceral fat (around the organs) is level " + visc + ". " + (visc <= 9 ? "Normal (up to 9). "
                            : visc < 15 ? "Above normal (10–14): the fat linked to blood pressure, sugar and heart. "
                            : "High (15+): a clear health risk. ")));
        }
        if (top >= 0) {
            rel.append(c.t("Спрямо нормата на всяка зона най-много мазнини има " + IN_BG[top] + " ("
                            + n0(z[top].fatPct) + " %). ",
                    "Relative to each zone's norm the most fat sits in " + SEG_EN[top] + " (" + n0(z[top].fatPct)
                            + " %). "));
            if (top == ScaleProtocol.TRUNK && z[top].fatShare > 1.15 && !c.high("fat")) {
                rel.append(c.t("Общо мазнините са в норма, но трупът носи повече от своя дял — " + (c.male
                                ? "при мъжете коремът е първото място, където мазнините се трупат, и последното, "
                                + "откъдето слизат. " : "при жените след 40 мазнините се местят към корема. "),
                        "Overall fat is normal, but the trunk carries more than its share — " + (c.male
                                ? "in men the belly is the first place fat goes and the last it leaves. "
                                : "in women after 40 fat moves to the belly. ")));
            }
            if (top == ScaleProtocol.TRUNK) {
                rel.append(c.t("Мазнините в трупа вървят с висцералните и с обиколката на талията — те са и най-важните "
                                + "за здравето. ",
                        "Trunk fat moves with visceral fat and waist size — the ones that matter most for health. "));
            }
        }
        if (c.st("muscle") == ScaleDetail.S_GOOD && c.high("fat")) {
            rel.append(c.t("Мускулите ви са над средното — тялото е силно, но носи и излишни мазнини. ",
                    "Your muscle is above average — a strong body that also carries extra fat. "));
        }
        if ("visc".equals(key) && c.m.optInt("visc", 0) >= 10 || c.high("fat")) {
            why.append(c.t("Мазнините се трупат, когато дълго се приема повече енергия, отколкото се харчи; около "
                            + "органите — повече при стрес, малко сън, алкохол, захар и седене, и с възрастта"
                            + (c.male ? " (при мъжете — по-лесно в корема)" : " (при жените след менопауза)") + ". ",
                    "Fat builds up when more energy comes in than goes out for long; around the organs — more with "
                            + "stress, little sleep, alcohol, sugar, sitting and age. "));
            help.append(c.t("Около 300–500 kcal под дневните калории, белтък на всяко хранене, сила 2–3 пъти седмично "
                            + "(EMS пази мускулите при сваляне) и ходене. Висцералните мазнини слизат първи.",
                    "About 300–500 kcal under the daily calories, protein at each meal, strength 2–3 times a week "
                            + "(EMS keeps the muscle while losing) and walking. Visceral fat goes first."));
        } else if (c.st("fat") == ScaleDetail.S_GOOD || c.low("fat")) {
            help.append(c.t("Пазете белтъка и съня; при цел мускули — 200–300 kcal над дневните калории.",
                    "Keep protein and sleep; for muscle gain — 200–300 kcal over the daily calories."));
        }
        add(out, c.t("Вашата стойност", "Your value"), you);
        add(out, c.t("Защо може да е така", "Why it may be so"), why);
        add(out, c.t("Свързано с", "Moves with"), rel);
        add(out, c.t("Какво помага", "What helps"), help);
    }

    // ================================================================ muscle

    static void muscle(Ctx c, String key, List<Block> out) {
        StringBuilder you = new StringBuilder(), why = new StringBuilder(), rel = new StringBuilder(),
                help = new StringBuilder();
        ScaleInsight.Body b = c.b;
        int s = c.st(key);
        String what = "almi".equals(key)
                ? c.t("Мускулите на ръцете и краката са " + n1(c.v("almi")) + " кг на м² ръст. ",
                "Arm and leg muscle is " + n1(c.v("almi")) + " kg per m² of height. ")
                : "skel".equals(key) ? c.t("Скелетните мускули (тези, които движите и EMS тренира) са " + n1(c.v("skel"))
                + " % от теглото. ", "Skeletal muscle (the muscle you move and EMS trains) is " + n1(c.v("skel"))
                + " % of the weight. ")
                : "lean".equals(key) ? c.t("Безмазнената маса е " + n1(c.v("lean")) + " кг; спрямо ръста — индекс "
                + n1(b.ffmi) + ". ", "Fat-free mass is " + n1(c.v("lean")) + " kg; for the height — index " + n1(b.ffmi)
                + ". ")
                : c.t("Мускулната маса е " + n1(c.v("muscle")) + " кг. ", "Muscle mass is " + n1(c.v("muscle")) + " kg. ");
        you.append(what);
        if (s == ScaleDetail.S_GOOD) {
            you.append(c.t("Над средното за пола и ръста — силна основа. ", "Above average for sex and height — a strong "
                    + "base. "));
        } else if (s == ScaleDetail.S_LOW) {
            you.append(c.t("Под нормата — мускулите са по-малко, отколкото тялото има нужда. ",
                    "Below the norm — less muscle than the body needs. "));
            why.append(c.t("Мускулите намаляват след 30–35 г. (около 1 % на година без силово натоварване), при малко "
                            + "движение, малко белтък, след болест или диети без сила. ",
                    "Muscle declines after 30–35 (about 1 % a year without strength work), with little movement, "
                            + "little protein, after illness or diets without strength. "));
            if ("almi".equals(key)) {
                why.append(c.t("Под " + (c.male ? "7,0" : "5,5") + " е признак за саркопения — загуба на мускулна сила "
                                + "и маса, която повишава риска от падане. ",
                        "Below " + (c.male ? "7.0" : "5.5") + " signals sarcopenia — muscle loss that raises the "
                                + "risk of falls. "));
            }
        } else {
            you.append(c.t("В нормата. ", "Normal. "));
        }
        rel.append(c.t("Мускулите движат базовия метаболизъм (" + n0(c.v("bmr")) + " kcal) — всеки кг мускул харчи "
                        + "енергия и в покой; държат и водата в клетките. ",
                "Muscle drives the resting burn (" + n0(c.v("bmr")) + " kcal) — every kg burns energy at rest; it "
                        + "also holds the water in the cells. "));
        double bw = c.v("bal");
        if (!Double.isNaN(bw) && bw >= 6) {
            rel.append(c.t("Между ляво и дясно има разлика " + n0(bw) + " % — виж „Мускулен баланс“. ",
                    "Left and right differ by " + n0(bw) + " % — see \"Muscle balance\". "));
        }
        help.append(s == ScaleDetail.S_LOW
                ? c.t("Сила 2–3 пъти седмично (EMS 20 минути е достатъчна), 1,2–1,6 г белтък на кг тегло дневно, "
                + "сън 7–8 ч. Първите промени се виждат след 6–8 седмици.",
                "Strength 2–3 times a week (20 min EMS is enough), 1.2–1.6 g protein per kg a day, 7–8 h sleep. "
                        + "First changes after 6–8 weeks.")
                : c.t("Поддържайте със сила 1–2 пъти седмично и достатъчно белтък.",
                "Keep it with strength 1–2 times a week and enough protein."));
        add(out, c.t("Вашата стойност", "Your value"), you);
        add(out, c.t("Защо може да е така", "Why it may be so"), why);
        add(out, c.t("Свързано с", "Moves with"), rel);
        add(out, c.t("Какво помага", "What helps"), help);
    }

    static void balance(Ctx c, List<Block> out) {
        StringBuilder you = new StringBuilder(), why = new StringBuilder(), help = new StringBuilder();
        double[] ba = ScaleDetail.balance(c.m, c.male, c.h);
        JSONArray k = c.m.optJSONArray("segMus");
        if (!Double.isNaN(ba[0])) {
            you.append(c.t("Ръце: " + (Math.abs(ba[0]) < 2 ? "почти равни" : (ba[0] > 0 ? "лявата" : "дясната")
                            + " е с " + n0(Math.abs(ba[0])) + " % по-силна") + ". ",
                    "Arms: " + (Math.abs(ba[0]) < 2 ? "nearly equal" : (ba[0] > 0 ? "the left" : "the right")
                            + " is " + n0(Math.abs(ba[0])) + " % stronger") + ". "));
        }
        if (!Double.isNaN(ba[1])) {
            you.append(c.t("Крака: " + (Math.abs(ba[1]) < 2 ? "почти равни" : (ba[1] > 0 ? "левият" : "десният")
                            + " е с " + n0(Math.abs(ba[1])) + " % по-силен") + ". ",
                    "Legs: " + (Math.abs(ba[1]) < 2 ? "nearly equal" : (ba[1] > 0 ? "the left" : "the right")
                            + " is " + n0(Math.abs(ba[1])) + " % stronger") + ". "));
        }
        if (!Double.isNaN(ba[2])) {
            you.append(c.t(Math.abs(ba[2]) < 5 ? "Горната и долната част са в баланс. "
                            : (ba[2] > 0 ? "Ръцете" : "Краката") + " са по-развити спрямо нормата си с " + n0(Math.abs(ba[2]))
                            + " пункта. ",
                    Math.abs(ba[2]) < 5 ? "Upper and lower body are balanced. " : (ba[2] > 0 ? "The arms" : "The legs")
                            + " are more developed against their norm by " + n0(Math.abs(ba[2])) + " points. "));
        }
        double w = c.v("bal");
        if (!Double.isNaN(w) && w >= 5) {
            why.append(c.t("Разлика до 5 % е нормална — водещата ръка/крак винаги е малко по-силна. Над това: работа "
                            + "или спорт с едната страна, стара травма или операция, щадене на болезнена става. ",
                    "Up to 5 % is normal — the leading side is always a bit stronger. Above that: one-sided work or "
                            + "sport, an old injury or surgery, sparing a painful joint. "));
            help.append(c.t("Едностранни упражнения, започвайки от по-слабата страна, с еднакъв брой повторения. "
                            + "В EMS каналът на по-слабата страна не се вдига насила — усещането решава.",
                    "Single-side exercises, starting with the weaker side, same reps. In EMS the weaker side's "
                            + "channel is not forced up — the feel decides."));
        }
        add(out, c.t("Вашата стойност", "Your value"), you);
        add(out, c.t("Защо може да е така", "Why it may be so"), why);
        add(out, c.t("Какво помага", "What helps"), help);
    }

    // ================================================================ protein, bone

    static void build(Ctx c, String key, List<Block> out) {
        StringBuilder you = new StringBuilder(), rel = new StringBuilder(), help = new StringBuilder();
        if ("prot".equals(key)) {
            double p = c.v("prot");
            you.append(c.t("Белтъкът в тялото е " + n1(c.w * p / 100) + " кг (" + n1(p) + " %). Той е главно в "
                            + "мускулите — затова върви заедно с тях. ",
                    "Body protein is " + n1(c.w * p / 100) + " kg (" + n1(p) + " %). It sits mostly in muscle — so it "
                            + "moves with it. "));
            if (c.low("prot")) {
                you.append(c.t("Под нормата: малко мускули или недостатъчно белтък в храната. ",
                        "Below the norm: little muscle or too little protein in food. "));
                help.append(c.t("Белтък на всяко хранене — месо, риба, яйца, извара, бобови; 1,2–1,6 г на кг дневно "
                                + "при тренировки.",
                        "Protein at each meal — meat, fish, eggs, cottage cheese, legumes; 1.2–1.6 g per kg a day "
                                + "when training."));
            }
            if (c.high("fat")) {
                rel.append(c.t("При повече мазнини процентът белтък изглежда по-нисък, дори мускулите да са наред. ",
                        "With more fat the protein % looks lower even when the muscle is fine. "));
            }
        } else {
            you.append(c.t("Костната маса е " + n1(c.v("bone")) + " кг. Кантарът я изчислява от безмазнената маса — не "
                            + "мери плътност. ",
                    "Bone mass is " + n1(c.v("bone")) + " kg. The scale estimates it from fat-free mass — it does not "
                            + "measure density. "));
            rel.append(c.t("Повече мускули → по-висока стойност. Остеопороза кантар не може да покаже — за това е "
                            + "DXA изследване. ",
                    "More muscle → a higher value. A scale cannot show osteoporosis — that takes a DXA scan. "));
            help.append(c.t("Силовото натоварване, калций и витамин D пазят костите.",
                    "Strength work, calcium and vitamin D keep the bones."));
        }
        add(out, c.t("Вашата стойност", "Your value"), you);
        add(out, c.t("Свързано с", "Moves with"), rel);
        add(out, c.t("Какво помага", "What helps"), help);
    }

    // ================================================================ weight, BMI

    static void weight(Ctx c, String key, List<Block> out) {
        StringBuilder you = new StringBuilder(), rel = new StringBuilder();
        ScaleDetail.Control ct = ScaleDetail.control(c.m, c.male, c.age, c.h);
        boolean fatOk = ScaleDetail.fatOk(c.m, c.male, c.age);
        double bmi = c.v("bmi");
        if ("w".equals(key)) {
            you.append(c.t("Теглото е " + n1(c.w) + " кг. Здравословното за вашите мускули е около " + n1(ct.target)
                            + " кг — изчислено от собствената ви мускулна маса при здравословен процент мазнини, а не "
                            + "от таблица. ",
                    "Weight is " + n1(c.w) + " kg. Healthy for your muscle is about " + n1(ct.target) + " kg — from "
                            + "your own muscle at a healthy fat %, not a table. "));
            if (!Double.isNaN(ct.total) && Math.abs(ct.total) >= 1) {
                you.append(c.t("Разлика: " + signed(-ct.total, " кг") + " спрямо него. ",
                        "Difference: " + signed(-ct.total, " kg") + " from it. "));
            }
        } else if ("obes".equals(key)) {
            double sw = ScaleDetail.stdWeightOf(c.m, c.male, c.age, c.h), ob = c.v("obes");
            you.append(c.t("Теглото е " + n0(ob) + " % от стандартното за вас — " + n1(sw) + " кг: вашата "
                            + "безмастна маса плюс мазнини в средата на здравословното за пол и възраст. ",
                    "Weight is " + n0(ob) + " % of your standard — " + n1(sw) + " kg: your lean mass plus fat at "
                            + "the middle of the healthy range for sex and age. "));
            you.append(c.t("Таблицата на кантарите (ИТМ " + (c.male ? "22" : "21") + ") дава "
                            + n1(ScaleBody.stdWeight(c.h, c.male)) + " кг за всеки с този ръст — тя не знае колко "
                            + "мускули носите, затова мускулест човек при нея винаги е „над нормата“. ",
                    "The scales' table (BMI " + (c.male ? "22" : "21") + ") gives " + n1(ScaleBody.stdWeight(c.h,
                            c.male)) + " kg to anyone this tall — it does not know your muscle, so a muscular "
                            + "person is always \"over the norm\" by it. "));
        } else {
            you.append(c.t("ИТМ " + n1(bmi) + ". ", "BMI " + n1(bmi) + ". "));
            if (bmi >= 25 && fatOk) {
                you.append(c.t("По таблицата това е „над нормата“, но мазнините ви са нормални — излишъкът е мускул. "
                                + "Затова тук не е оцветено като проблем. ",
                        "By the table this is \"above normal\", but your fat is normal — the excess is muscle. So it "
                                + "is not coloured as a problem. "));
            } else if (bmi >= 25) {
                you.append(c.t("Над нормата, и мазнините също са над нормата — излишъкът е мазнина. ",
                        "Above normal, and fat is above normal too — the excess is fat. "));
            }
        }
        rel.append(c.t("ИТМ и стандартното тегло гледат само тегло и ръст; какво е теглото — мускул или мазнина — "
                        + "показват мазнините и мускулите.",
                "BMI and the standard weight see only weight and height; whether it is muscle or fat — the fat and "
                        + "muscle values show."));
        add(out, c.t("Вашата стойност", "Your value"), you);
        add(out, c.t("Свързано с", "Moves with"), rel);
    }

    static void energy(Ctx c, String key, List<Block> out) {
        StringBuilder you = new StringBuilder(), rel = new StringBuilder();
        double bmr = c.v("bmr");
        if ("bmr".equals(key)) {
            you.append(c.t("В пълен покой тялото харчи " + n0(bmr) + " kcal на ден — за сърце, мозък, дишане, топлина. ",
                    "At full rest the body burns " + n0(bmr) + " kcal a day — heart, brain, breathing, warmth. "));
        } else {
            you.append(c.t("С обичайното движение за ден отиват около " + n0(bmr * ScaleDetail.PAL) + " kcal. За "
                            + "сваляне — около " + n0(bmr * ScaleDetail.PAL - 400) + ", за мускули — около "
                            + n0(bmr * ScaleDetail.PAL + 250) + ". ",
                    "With usual movement a day takes about " + n0(bmr * ScaleDetail.PAL) + " kcal. To lose — about "
                            + n0(bmr * ScaleDetail.PAL - 400) + ", to build muscle — about "
                            + n0(bmr * ScaleDetail.PAL + 250) + ". "));
        }
        rel.append(c.t("Изчислява се от безмазнената маса (" + n1(c.v("lean")) + " кг): повече мускули → повече "
                        + "изгаряне дори в съня.",
                "Computed from fat-free mass (" + n1(c.v("lean")) + " kg): more muscle → more burn even in sleep."));
        add(out, c.t("Вашата стойност", "Your value"), you);
        add(out, c.t("Свързано с", "Moves with"), rel);
    }

    static void summary(Ctx c, String key, List<Block> out) {
        StringBuilder you = new StringBuilder();
        if ("page".equals(key)) {
            double pa = c.b.physicalAge;
            you.append(c.t("Тялото ви отговаря на " + n0(pa) + " г. при реални " + c.age + ". ",
                    "Your body matches " + n0(pa) + " at an actual " + c.age + ". "));
            ScaleInsight.Body pb = c.b;
            you.append(c.t("Това е възрастта, на която хората обикновено имат такова тяло. ",
                    "That is the age at which people usually have such a body. "));
            if (!Double.isNaN(pb.ageFromFat)) {
                you.append(c.t("По мазнините: " + partAge(pb.ageFromFat, c.age) + ". ",
                        "By fat: " + partAge(pb.ageFromFat, c.age) + ". "));
            }
            if (!Double.isNaN(pb.ageFromMuscle)) {
                you.append(c.t("По мускулите на ръцете и краката: " + partAge(pb.ageFromMuscle, c.age) + ". ",
                        "By arm and leg muscle: " + partAge(pb.ageFromMuscle, c.age) + ". "));
            }
            if (!Double.isNaN(pb.ageFromHeart)) {
                you.append(c.t("По пулса в покой: " + partAge(pb.ageFromHeart, c.age) + ". ",
                        "By resting pulse: " + partAge(pb.ageFromHeart, c.age) + ". "));
            }
        } else {
            ScaleDetail.Control ct = ScaleDetail.control(c.m, c.male, c.age, c.h);
            you.append(c.t("Оценката е " + n0(c.v("score")) + " от 100. Започва от 80; ",
                    "The score is " + n0(c.v("score")) + " of 100. It starts at 80; "));
            if (!Double.isNaN(ct.fat) && ct.fat < 0) {
                you.append(c.t("излишните ~" + n1(-ct.fat) + " кг мазнини отнемат толкова точки; ",
                        "the extra ~" + n1(-ct.fat) + " kg of fat take as many points; "));
            }
            if (!Double.isNaN(ct.muscle) && ct.muscle > 0) {
                you.append(c.t("липсващите ~" + n1(ct.muscle) + " кг мускули — също; ",
                        "the missing ~" + n1(ct.muscle) + " kg of muscle too; "));
            }
            you.append(c.t("мускулите над нормата добавят. ", "muscle over the norm adds. "));
        }
        add(out, c.t("Вашата стойност", "Your value"), you);
    }

    static void heart(Ctx c, List<Block> out) {
        StringBuilder you = new StringBuilder();
        int hr = c.m.optInt("hr", 0);
        you.append(c.t("Пулсът на кантара е " + hr + " удара в минута, прав. ",
                "The heart rate on the scale is " + hr + " bpm, standing. "));
        you.append(hr > 100 ? c.t("Висок е: след качване по стълби, кафе, стрес или ако тялото се бори с нещо. "
                        + "Измерете отново след 5 минути седнали. ",
                "It is high: after stairs, coffee, stress or when the body fights something. Measure again after 5 "
                        + "minutes sitting. ")
                : c.t("Прав пулсът е с 5–10 удара по-висок от легнал; за пулс в покой — сутрин в леглото. ",
                "Standing reads 5–10 beats above lying; for resting heart rate — in bed in the morning. "));
        add(out, c.t("Вашата стойност", "Your value"), you);
    }

    /** The change since the previous weigh-in, with what a change of that size can mean. */
    static void change(Ctx c, String key, List<Block> out) {
        if (c.prev == null) {
            return;
        }
        double now = c.v(key), was = c.before(key);
        if (Double.isNaN(now) || Double.isNaN(was)) {
            return;
        }
        double d = now - was;
        ScaleDetail.Metric x = c.by.get(key);
        String unit = x != null ? x.unit : "";
        long days = Math.max(0, (c.m.optLong("t") - c.prev.optLong("t")) / 86400000L);
        StringBuilder s = new StringBuilder();
        s.append(c.t("Спрямо предишното измерване (" + (days == 0 ? "същия ден" : "преди " + days + " дни") + "): "
                        + signed(d, unit) + ". ",
                "Against the previous weigh-in (" + (days == 0 ? "the same day" : days + " days ago") + "): "
                        + signed(d, unit) + ". "));
        if (ScaleModel.device(c.m) != ScaleModel.device(c.prev)) {
            s.append(c.t("Предишното измерване е на друг кантар — част от разликата може да идва от кантара. ",
                    "The previous weigh-in was on another scale — part of the difference may come from the scale. "));
        }
        if (("fat".equals(key) || "muscle".equals(key) || "lean".equals(key)) && days < 7 && Math.abs(d) >= 0.5) {
            s.append(c.t("За дни мазнини и мускули не се менят толкова — това е вода (храна, сол, тренировка, час на "
                            + "деня). Истинската промяна личи след 3–4 седмици.",
                    "Fat and muscle do not change that much in days — it is water (food, salt, training, time of "
                            + "day). A real change shows after 3–4 weeks."));
        }
        out.add(new Block(c.t("Промяна", "Change"), s.toString().trim()));
    }

    /** Plain text of the blocks (for the share page). */
    public static String plain(List<Block> bs) {
        StringBuilder s = new StringBuilder();
        for (Block b : bs) {
            s.append(b.head.toUpperCase(Locale.ROOT)).append('\n').append(b.body).append("\n\n");
        }
        return s.toString().trim();
    }
}
