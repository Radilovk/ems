package com.isaigu.gymapp.bodytech;

/**
 * Deep Wave (owner, 2026-12-15 — docs/xems-deep-wave.md): passive body procedures of the Australian current (Aussie,
 * Ward: a sine kHz carrier in short bursts) on a bodytech suit, for three zones — abdomen, glutes, thighs. Pure logic
 * (no Android; tested offline in bodytech/xems/test/DwModelTest.java): the phase kinds, the programs, the timeline,
 * each zone's envelope second by second and the course rules.
 * <p>
 * The suit gives ONE carrier / width / waveform / burst to every channel at a time (bodytech/PROTOCOL.md), but its own
 * strength to each — so a phase is one kind of impulse for all zones, and the tablet shapes each zone's strength in
 * time ({@link #factor}): together (lift, firm, pelvic), one after the other from the knee up (the wave — the drainage
 * direction), or steady (twitch rhythms, calm). Each zone has its own level, set by the trainer by the client's feel.
 */
public final class DwModel {
    private DwModel() {}

    // ------------------------------------------------------------------ zones

    public static final int ABS = 0, GLUTES = 1, THIGHS = 2, ZONES = 3;
    public static final String[] ZONE = {"Корем", "Седалище", "Бедра"};
    /** XEMS slider indexes (BtSettings.SLIDERS) whose bodytech channels belong to the zone (thighs: the legs' sliders). */
    static final int[][] ZONE_SLIDERS = {{1}, {8}, {0, 2, 9}};
    /** The wave's order: from the knee up (thighs → glutes → abdomen), the way the lymph and the veins drain. */
    public static final int[] WAVE_ORDER = {THIGHS, GLUTES, ABS};

    /** Zone of a XEMS slider (−1 = not a Deep Wave zone). */
    public static int zoneOfSlider(int s) {
        for (int z = 0; z < ZONES; z++) {
            for (int x : ZONE_SLIDERS[z]) {
                if (x == s) return z;
            }
        }
        return -1;
    }

    // ------------------------------------------------------------------ phase kinds

    public static final int SQUARE = 0, SINE = 1;
    /** How the zones move in a phase. */
    public static final int TOGETHER = 0, WAVE_UP = 1, STEADY = 2;

    public static final int WAKE = 0, FIRM = 1, LIFT = 2, WAVE = 3, PUMP = 4, MICRO = 5, HOLD = 6, QUICK = 7,
            CALM = 8, KINDS = 9;

    /** One kind of phase: the impulse on the suit and its rhythm. Starting values — every level is the trainer's. */
    public static final class Kind {
        public final int id;
        public final String name, feel, why;
        /** Carrier Hz (the suit's "Hz" register) and the pulse width µs (half the carrier's period). */
        public final int carrier, us;
        /** Burst rate Hz and burst length ms (the suit's T2 / T4). */
        public final int burstHz, burstMs;
        /** Rhythm: ON seconds (ramps inside), OFF seconds, ramp seconds; mode TOGETHER / WAVE_UP / STEADY. */
        public final float onS, offS, rampS;
        public final int mode;
        /** First level % for a client who never had it. */
        public final int level;
        /** The colour of the kind on the timeline (ARGB). */
        public final int color;
        /** The client is asked to squeeze along (pelvic floor). */
        public final boolean cue;

        Kind(int id, String name, String feel, String why, int carrier, int us, int burstHz, int burstMs, float onS,
             float offS, float rampS, int mode, int level, int color, boolean cue) {
            this.id = id;
            this.name = name;
            this.feel = feel;
            this.why = why;
            this.carrier = carrier;
            this.us = us;
            this.burstHz = burstHz;
            this.burstMs = burstMs;
            this.onS = onS;
            this.offS = offS;
            this.rampS = rampS;
            this.mode = mode;
            this.level = level;
            this.color = color;
            this.cue = cue;
        }

        /** Burst ON / OFF ms on the suit. */
        public int[] burst() {
            int period = 1000 / burstHz;
            return new int[]{burstMs, period - burstMs};
        }

        /** Pulses of the carrier in one burst (for the screen). */
        public int pulses() {
            return Math.max(1, burstMs * carrier / 1000);
        }

        /** A motor phase (the muscle contracts hard) — counts for the 48 h rest. */
        public boolean motor() {
            return id == FIRM || id == LIFT || id == HOLD || id == QUICK;
        }

        /** "1 kHz · 50 Hz × 4 ms" */
        public String spec() {
            String c = carrier >= 1000 ? (carrier % 1000 == 0 ? (carrier / 1000) + " kHz" : (carrier / 100) / 10.0 + " kHz")
                    : carrier + " Hz";
            return c + " · " + burstHz + " Hz × " + burstMs + " ms";
        }

        /** The rhythm in words for the info sheet (zones unknown): every zone on. */
        public String rhythm() {
            return rhythm(ZONES);
        }

        /** The rhythm in words with n zones taking turns. */
        public String rhythm(int n) {
            if (mode == WAVE_UP) return "вълна от коляното нагоре · " + fmt((float) cycle(id, n)) + " с";
            if (mode == STEADY) return n <= 1 ? "непрекъснат ритъм" : "по " + fmt(BLOCK_S) + " с на зона, редуват се";
            if (cue) return fmt(onS) + " с стягане · " + fmt(offS) + " с почивка" + (n > 1 ? " · зоните се редуват" : "");
            return n <= 1 ? fmt(onS) + " с работа · " + fmt(offS) + " с почивка"
                    : fmt(onS) + " с на зона · почивка " + fmt((float) (cycle(id, n) - onS)) + " с";
        }
    }

    static String fmt(float s) {
        return s == (int) s ? String.valueOf((int) s) : String.valueOf(s).replace('.', ',');
    }

    // colours of the kinds: the brand's cyan for the deep work, magenta for lift, violet for the pelvic floor, teal for
    // the flow, ice for the calm
    public static final int C_WAKE = 0xFF5EC8FF, C_FIRM = 0xFF00AEEF, C_LIFT = 0xFFD61F8C, C_WAVE = 0xFF19D3C5,
            C_PUMP = 0xFF2DD4BF, C_MICRO = 0xFF8B9CFF, C_PELVIC = 0xFFB56BFF, C_CALM = 0xFFBFE9FF;

    /** The kinds (index = id). Sources and what is proven / not: docs/xems-deep-wave.md. */
    public static final Kind[] KIND = {
            new Kind(WAKE, "Събуждане",
                    "Леко ритмично потрепване на мускула — приятно, без болка.",
                    "Ритмични единични потрепвания (6 в секунда) затоплят мускула и отварят кръвотока; кожата под "
                            + "електродите се навлажнява и пропуска тока по-равно. Подготвя за дълбоката работа.",
                    1000, 500, 6, 4, 0, 0, 4, STEADY, 6, C_WAKE, false),
            new Kind(FIRM, "Стягане",
                    "Ясно стягане и отпускане в ритъм — силно, но спокойно.",
                    "1 kHz на пакети по 2 ms (Aussie, оптимумът на комфорта при Ward): плътно, гладко съкращение по "
                            + "4 с на зона, зоните се редуват — много повторения, тонус и издръжливост на влакната "
                            + "(тип IIa), повтарящо се опъване на фасцията и кожата над мускула.",
                    1000, 500, 50, 2, 4, 4, 1, TOGETHER, 8, C_FIRM, false),
            new Kind(LIFT, "Лифт",
                    "Дълбоко, силно задържано стягане — най-много, колкото се търпи спокойно.",
                    "1 kHz на пакети по 4 ms (Aussie, най-голямата сила при Ward), 50 пакета в секунда — пълно "
                            + "(тетанично) съкращение. Токът включва и бързите влакна тип II от първата секунда, "
                            + "без тежест за ставите — те дават плътността и формата и първи намаляват с възрастта. "
                            + "6 с задържане на зона, после следващата — всяка почива поне 12 с: влакната се "
                            + "възстановяват и всяко съкращение е пълно.",
                    1000, 500, 50, 4, 6, 12, 1.5f, TOGETHER, 8, C_LIFT, false),
            new Kind(WAVE, "Вълна",
                    "Стягане, което тръгва от бедрата и се качва към корема — като вълна.",
                    "Зоните се стягат една след друга от коляното нагоре: бедра → седалище → корем, после почивка. "
                            + "Всяко съкращение притиска вените и лимфните съдове и ги изпразва нагоре, всяко "
                            + "отпускане ги пълни отново — мускулна помпа в посоката на оттока (като пресотерапия, но "
                            + "отвътре). 30 пакета в секунда — гладко, по-малко уморяващо стягане.",
                    1000, 500, 30, 4, 3.5f, 0, 0.8f, WAVE_UP, 8, C_WAVE, false),
            new Kind(PUMP, "Помпа",
                    "Бавни ритмични потрепвания, два пъти в секунда.",
                    "Единични потрепвания 2 пъти в секунда: кратко притискане на вените и лимфните съдове при много "
                            + "малка умора — най-икономичният ритъм за оттока (изследванията на мускулната помпа "
                            + "намират 1–2 Hz за еднакво ефективни и по-удобни от по-високите честоти).",
                    1000, 500, 2, 4, 0, 0, 3, STEADY, 8, C_PUMP, false),
            new Kind(MICRO, "Микромасаж",
                    "Бързо, плътно трептене под кожата — като вибрационен масаж.",
                    "8 потрепвания в секунда: най-силното усилване на кръвотока от ритмична стимулация. Тъканите се "
                            + "раздвижват отвътре, кожата се затопля; фибробластите получават механичен стимул и повече "
                            + "кръв — условията за обновяване на колагена.",
                    1000, 500, 8, 4, 0, 0, 3, STEADY, 7, C_MICRO, false),
            new Kind(HOLD, "Тазово дъно · задържане",
                    "Стягане отдолу и навътре, задържано. Клиентката стяга заедно с импулса.",
                    "20 пакета в секунда, 8 с задържане / 10 с почивка — ритъмът на бавните влакна, които са ~70 % "
                            + "от тазовото дъно. Коремът или седалището (редуват се) се стяга и мускулите на тазовото дъно "
                            + "се включват заедно с него (ко-активация); съзнателното стягане в такт с импулса е "
                            + "най-ефективното.",
                    1000, 500, 20, 4, 8, 10, 1.5f, TOGETHER, 6, C_PELVIC, true),
            new Kind(QUICK, "Тазово дъно · бързи",
                    "Кратки бързи стягания. Клиентката стяга заедно с всяко.",
                    "Кратки пълни съкращения (50 пакета в секунда, 3 с / 6 с) за бързите влакна — рефлексното "
                            + "стягане при кашлица, смях и вдигане.",
                    1000, 500, 50, 2, 3, 6, 0.5f, TOGETHER, 6, C_PELVIC, true),
            new Kind(CALM, "Отпускане",
                    "Меко изтръпване, без движение на мускула.",
                    "4 kHz (най-комфортният Aussie ток), 80 пакета в секунда, под прага на свиване: сетивният вход "
                            + "успокоява, мускулът се отпуска, кръвотокът остава висок.",
                    4000, 125, 80, 4, 0, 0, 3, STEADY, 6, C_CALM, false),
    };

    public static Kind kind(int id) {
        return KIND[id < 0 ? 0 : (id >= KINDS ? KINDS - 1 : id)];
    }

    // ------------------------------------------------------------------ one zone at a time

    /*
     * Owner (1.1.647): the zones never work at the same moment. The bodytech suit has no galvanic isolation: two
     * channels on together leak into each other's electrodes (the owner felt it on a person — docs/xems-bodytech.md
     * «Pulse slots»), and the Aussie carrier is on for the whole burst (1 kHz, 500 µs phases = no gap), so bursts that
     * start together overlap all the time — the slots that keep plain EMS pulses apart cannot work here. So the zones
     * take turns, from the knee up (thighs → glutes → abdomen), with a gap between two of them; a zone that rests is
     * switched off on the suit (SEL off). Docs: docs/xems-deep-wave.md «One zone at a time».
     */

    /** Between the end of one zone and the start of the next: nothing on (≥ 2 runner ticks; the BLE frames settle). */
    public static final float GAP_S = 0.5f;
    /** Steady kinds with more zones: each zone this long (ramps inside), then the next. */
    public static final float BLOCK_S = 6f, BLOCK_RAMP = 1f;
    /** The wave: after the last zone, everything rests this long. */
    public static final float WAVE_REST = 4.5f;

    /** One rotation of n zones, seconds (cue kinds: one cycle of the kind — a zone per cycle). */
    public static double cycle(int kind, int n) {
        Kind k = kind(kind);
        if (n < 1) n = 1;
        switch (k.mode) {
            case STEADY:
                return n == 1 ? BLOCK_S : n * (BLOCK_S + GAP_S);
            case WAVE_UP:
                return n * (k.onS + GAP_S) + WAVE_REST;
            default:
                if (k.cue) return k.onS + k.offS;
                return Math.max(n * (k.onS + GAP_S), k.onS + k.offS);
        }
    }

    /** The wave's cycle with every zone on. */
    public static float waveCycle() {
        return (float) cycle(WAVE, ZONES);
    }

    // ------------------------------------------------------------------ the programs

    /** One phase of a program: a kind and its minutes. */
    public static final class Ph {
        public final int kind, minutes;

        Ph(int kind, int minutes) {
            this.kind = kind;
            this.minutes = minutes;
        }

        public Kind k() {
            return KIND[kind];
        }
    }

    static Ph ph(int kind, int min) {
        return new Ph(kind, min);
    }

    public static final int SEX_ANY = 0, SEX_FEMALE = 1;

    /** A Deep Wave program: what it gives, where, how, how often. */
    public static final class Program {
        public final String id, name, tag, result, forWhom, how, evidence;
        /** Zones on by default; zones that may be added. */
        public final boolean[] zones, allowed;
        public final Ph[] ph;
        public final int minutes;
        /** Sessions in a course, the gap between two sessions (hours), sessions per week (text). */
        public final int course, gapH;
        public final String perWeek;
        public final int sex;
        /** Postpartum: asks when the birth was and how. */
        public final boolean postpartum;
        public final int color;
        /** The card's glyph (DwArt.glyph). */
        public final int glyph;

        Program(String id, String name, String tag, String result, String forWhom, int color, int glyph, boolean[] zones,
                boolean[] allowed, int course, int gapH, String perWeek, int sex, boolean postpartum, String how,
                String evidence, Ph... ph) {
            this.id = id;
            this.name = name;
            this.tag = tag;
            this.result = result;
            this.forWhom = forWhom;
            this.color = color;
            this.glyph = glyph;
            this.zones = zones;
            this.allowed = allowed;
            this.course = course;
            this.gapH = gapH;
            this.perWeek = perWeek;
            this.sex = sex;
            this.postpartum = postpartum;
            this.how = how;
            this.evidence = evidence;
            this.ph = ph;
            int m = 0;
            for (Ph p : ph) m += p.minutes;
            minutes = m;
        }

        public int[] minutesArray() {
            int[] a = new int[ph.length];
            for (int i = 0; i < ph.length; i++) a[i] = ph[i].minutes;
            return a;
        }

        /** Some phase works the muscle hard (the 48 h rule). */
        public boolean motor() {
            for (Ph p : ph) if (p.k().motor()) return true;
            return false;
        }
    }

    private static boolean[] z(boolean abs, boolean glutes, boolean thighs) {
        return new boolean[]{abs, glutes, thighs};
    }

    private static final boolean[] ALL = {true, true, true};

    public static final int G_LIFT = 0, G_SHAPE = 1, G_DRAIN = 2, G_SMOOTH = 3, G_RENEW = 4, G_MAMA = 5, G_CORE = 6,
            G_FLAT = 7;

    public static final Program[] PROGRAMS = {
            new Program("lift", "Лифт на седалището", "Lift",
                    "Повдигнато, стегнато, заоблено седалище",
                    "Увиснало или „плоско“ седалище; форма без тренировка.", C_LIFT, G_LIFT,
                    z(false, true, true), ALL, 10, 48, "2 пъти седмично",
                    SEX_ANY, false,
                    "Дълбокото Aussie стягане натоварва седалищните мускули с пълна сила, докато клиентът лежи. "
                            + "Бързите влакна тип II (те държат плътността и формата и първи намаляват след 25 г.) "
                            + "се включват още от първите минути. Ритъм 6 с работа / 12 с почивка — пълни "
                            + "съкращения без изтощаване. Накрая вълната изтегля метаболитите и водата, отпускането "
                            + "успокоява.",
                    "Мускулна хипертрофия от електростимулация: доказана (повече синтез на мускулен протеин, по-голям "
                            + "напречен срез при курс 6–8 седмици). Aussie 1 kHz / 4 ms дава най-голямата сила от "
                            + "kHz токовете (Ward); спрямо обикновени импулси — сравнимо. Видимият лифт идва от по-плътния "
                            + "мускул; резултатът зависи и от храненето.",
                    ph(WAKE, 3), ph(FIRM, 4), ph(LIFT, 12), ph(WAVE, 4), ph(CALM, 2)),
            new Program("shape", "Оформяне и стягане", "Shape",
                    "По-изваяна линия на ханша, бедрата и корема",
                    "Форма, а не просто по-малко килограми; стягане след отслабване.", C_FIRM, G_SHAPE,
                    ALL, ALL, 10, 48, "2 пъти седмично",
                    SEX_ANY, false,
                    "Трите зони работят на смени, от коляното нагоре: първо стягане в ритъм (тонус, плътност), после силен лифт, накрая "
                            + "вълна от коляното нагоре. Силата на всяка зона е отделна — избирателно точно там, "
                            + "където трябва, без обема, който дава тежката тренировка на бедрата.",
                    "Тонус и сила от електростимулация: доказани. Оформянето е резултат от по-плътния мускул и по-малко "
                            + "задържана вода; мазнините се топят от общия разход и храненето, не локално.",
                    ph(WAKE, 3), ph(FIRM, 8), ph(LIFT, 8), ph(WAVE, 4), ph(CALM, 2)),
            new Program("drain", "Дренаж", "Drain",
                    "По-прибрани обиколки, леки крака",
                    "Задържана вода, тежки и подути крака, дълго седене или стоене.", C_WAVE, G_DRAIN,
                    ALL, ALL, 8, 24, "2–3 пъти седмично",
                    SEX_ANY, false,
                    "Мускулната помпа на целия крак: вълна от коляното нагоре (бедра → седалище → корем) и бавни "
                            + "ритмични потрепвания. Всяко съкращение притиска вените и лимфните съдове и ги изпразва "
                            + "към сърцето; работи отвътре, като пресотерапия. Мека, приятна — подходяща за начало на "
                            + "курс. Краката леко повдигнати; вода след процедурата.",
                    "Електростимулацията усилва венозния и лимфния оток (доказано за прасеца и бедрото; по-малко "
                            + "изследвано за седалището). Обиколките се прибират от изведената вода — бърз, но "
                            + "временен ефект, който се поддържа с курс и движение. Не е лечение на лимфедем.",
                    ph(WAKE, 2), ph(PUMP, 4), ph(WAVE, 15), ph(PUMP, 2), ph(CALM, 2)),
            new Program("smooth", "Гладка кожа · антицелулит", "Smooth",
                    "По-гладка, плътна кожа; колаген и по-малко целулит",
                    "Целулит, неравна и отпусната кожа на седалището и бедрата.", C_MICRO, G_SMOOTH,
                    z(false, true, true), ALL, 10, 48, "2 пъти седмично",
                    SEX_ANY, false,
                    "Три механизма в една процедура: микромасаж (8 Hz — най-силният прилив на кръв, затопляне, "
                            + "механичен стимул за фибробластите, които правят колаген), вълна (изтегля задържаната "
                            + "вода и подуването, което прави „портокаловата кора“ по-видима) и стягане + лифт "
                            + "(по-плътен, гладък мускул под кожата, който я опъва отвътре).",
                    "Кръвотокът и дренажът от стимулацията са доказани; колагенът от електростимулация е доказан в "
                            + "лаборатория и при животни, при хора — непряко. Целулитът намалява видимо, но не изчезва "
                            + "напълно; най-добре с движение, вода и хранене.",
                    ph(WAKE, 2), ph(MICRO, 6), ph(WAVE, 6), ph(FIRM, 5), ph(LIFT, 4), ph(CALM, 2)),
            new Program("renew", "Антиейджинг 40+", "Renew",
                    "Тонус, стойка и свежи мускули за цялото тяло",
                    "Над 40 г., когато тялото „се отпуска“; малко време за тренировка.", 0xFFFFB547, G_RENEW,
                    ALL, ALL, 10, 72, "2 пъти седмично, после поддръжка",
                    SEX_ANY, false,
                    "Работят най-големите мускули на тялото — седалище, бедра, корем — с акцент върху бързите влакна, "
                            + "които стареят първи. Силната работа включва енергийния сензор на клетката (AMPK), "
                            + "мускулът поема повече захар от кръвта и отделя сигнални вещества (миокини), които "
                            + "поддържат обмяната в целия организъм. По-дълги почивки — възстановяването след 40 е "
                            + "по-бавно.",
                    "При по-възрастни електростимулацията доказано увеличава синтеза на мускулен протеин, силата и "
                            + "чувствителността към инсулин. Миокините и AMPK са механизмът на всяко мускулно "
                            + "натоварване; при електростимулация — показани по-малко директно.",
                    ph(WAKE, 3), ph(FIRM, 4), ph(LIFT, 10), ph(MICRO, 3), ph(WAVE, 3), ph(CALM, 2)),
            new Program("mama", "След раждане", "Mama",
                    "Корем, тазово дъно и форма — меко възстановяване",
                    "След 6 седмици (след секцио — 12) и разрешение от лекар.", 0xFFFF7AB6, G_MAMA,
                    ALL, ALL, 12, 48, "2–3 пъти седмично",
                    SEX_FEMALE, true,
                    "Меко и постепенно: тазовото дъно в ритъма на бавните и бързите влакна (стяга се заедно с "
                            + "импулса), коремът — стягане за правия и напречния мускул (диастазата се прибира с "
                            + "по-силен корем), вълна за подуването и тежестта в краката. Силата се вдига бавно, "
                            + "първите сесии — по-ниско.",
                    "Електростимулация + упражнения прибират диастазата повече от упражненията сами (рандомизирани "
                            + "проучвания след раждане, 8 седмици). Тазовото дъно не се стимулира пряко от костюма — "
                            + "включва се заедно с корема и седалището и със съзнателното стягане; при изпускане на урина "
                            + "— и при специалист.",
                    ph(WAKE, 3), ph(HOLD, 5), ph(FIRM, 6), ph(QUICK, 3), ph(WAVE, 5), ph(CALM, 3)),
            new Program("core", "Тазово дъно", "Core",
                    "Стегнато тазово дъно и сигурност при смях, кашлица, спорт",
                    "Отпуснато тазово дъно, след раждане, след 40, при спорт с подскоци.", 0xFFB56BFF, G_CORE,
                    z(true, true, false), z(true, true, true), 12, 48, "2–3 пъти седмично",
                    SEX_ANY, false,
                    "Коремът и седалището се редуват в ритъма на тазовото дъно: дълги задържания за бавните влакна и "
                            + "кратки бързи стягания за рефлекса. Клиентът стяга „отдолу и навътре“ заедно с всеки "
                            + "импулс — на екрана се вижда кога (СТЕГНИ / ОТПУСНИ).",
                    "Тренировката на тазовото дъно е доказаната първа стъпка; електростимулацията помага повече, когато "
                            + "клиентът стяга заедно с нея. Костюмът не стимулира тазовото дъно пряко — то се включва "
                            + "заедно с корема (ко-активация) и със съзнателното стягане.",
                    ph(WAKE, 2), ph(HOLD, 6), ph(QUICK, 4), ph(HOLD, 4), ph(QUICK, 2), ph(CALM, 2)),
            new Program("flat", "Стегнат корем", "Flat",
                    "По-плосък, стегнат корем и по-тънка талия",
                    "Отпуснат корем, „изтегнат“ корем след бременност или отслабване.", 0xFF38BDF8, G_FLAT,
                    z(true, false, false), z(true, true, false), 10, 48, "2–3 пъти седмично",
                    SEX_ANY, false,
                    "Правият и косите коремни мускули работят в ритъм и със силни задържани стягания — като стотици "
                            + "коремни преси без натоварване на кръста. По-силната стена на корема прибира талията "
                            + "отвътре; микромасажът раздвижва кожата.",
                    "Електростимулацията увеличава силата и дебелината на коремните мускули (доказано, и след "
                            + "раждане). Мазнините на корема не се топят локално — тънката талия идва от по-стегнатата "
                            + "стена и общия разход. Не на пълен стомах.",
                    ph(WAKE, 2), ph(FIRM, 6), ph(LIFT, 12), ph(MICRO, 3), ph(CALM, 2)),
    };

    public static Program byId(String id) {
        if (id == null) return null;
        for (Program p : PROGRAMS) {
            if (p.id.equals(id)) return p;
        }
        return null;
    }

    // ------------------------------------------------------------------ timeline

    /** Where a chain of phases is at second t: {index, second the phase started}; past the end = {−1, total}. */
    public static int[] phaseAt(int[] minutes, double t) {
        int start = 0;
        for (int i = 0; i < minutes.length; i++) {
            int end = start + minutes[i] * 60;
            if (t < end) return new int[]{i, start};
            start = end;
        }
        return new int[]{-1, start};
    }

    /** Envelope of one ON : OFF cycle at second c of it: 0..1 (straight ramps). */
    static float pulse(float onS, float rampS, double c) {
        if (c < 0 || c >= onS) return 0f;
        float r = rampS * 2 > onS ? onS / 2f : rampS;
        if (r <= 0) return 1f;
        if (c < r) return (float) (c / r);
        if (c > onS - r) return (float) ((onS - c) / r);
        return 1f;
    }

    /**
     * Strength factor 0..1 of the u-th of n zones taking turns (u in {@link #WAVE_ORDER} order among the zones that
     * are on) at second t of a phase of kind k. Never two zones above 0 at once (test). One zone: the kind's own
     * rhythm (steady = a soft ramp, then on).
     * <ul>
     * <li>rhythmic (FIRM, LIFT): zone after zone, each its ON, a {@link #GAP_S} between; the round is stretched to
     * the kind's ON + OFF so each zone rests at least its OFF;</li>
     * <li>pelvic (cue): the kind's own cycle, one zone per cycle (the client's squeeze keeps its rhythm);</li>
     * <li>wave: zone after zone from the knee up, then {@link #WAVE_REST};</li>
     * <li>steady: blocks of {@link #BLOCK_S} per zone with soft edges.</li>
     * </ul>
     */
    public static float factor(int kind, int u, int n, double t) {
        Kind k = kind(kind);
        if (t < 0 || n < 1 || u < 0 || u >= n) return 0f;
        double cyc = cycle(kind, n);
        switch (k.mode) {
            case STEADY:
                if (n == 1) return k.rampS > 0 && t < k.rampS ? (float) (t / k.rampS) : 1f;
                return pulse(BLOCK_S, BLOCK_RAMP, t % cyc - u * (BLOCK_S + GAP_S));
            case WAVE_UP:
                return pulse(k.onS, k.rampS, t % cyc - u * (k.onS + GAP_S));
            default:
                if (k.cue) return ((long) (t / cyc)) % n == u ? pulse(k.onS, k.rampS, t % cyc) : 0f;
                return pulse(k.onS, k.rampS, t % cyc - u * (k.onS + GAP_S));
        }
    }

    /** {@link #factor(int, int, int, double)} for zone z, the zones on[] taking turns. */
    public static float zoneFactor(int kind, int z, boolean[] on, double t) {
        int u = -1, n = 0;
        for (int w : WAVE_ORDER) {
            if (!on[w]) continue;
            if (w == z) u = n;
            n++;
        }
        return u < 0 ? 0f : factor(kind, u, n, t);
    }

    /** Zones on in on[]. */
    public static int count(boolean[] on) {
        int n = 0;
        for (boolean b : on) if (b) n++;
        return n;
    }

    /** The cue for the client in a pelvic phase: true = squeeze now (rising or holding). */
    public static boolean squeeze(int kind, double t) {
        Kind k = kind(kind);
        if (!k.cue) return false;
        double c = t % (k.onS + k.offS);
        return c < k.onS - k.rampS * 0.5;
    }

    /** Seconds to the next change of the cue (for "СТЕГНИ 3" / "ОТПУСНИ 6"). */
    public static int cueLeft(int kind, double t) {
        Kind k = kind(kind);
        double c = t % (k.onS + k.offS);
        double edge = k.onS - k.rampS * 0.5;
        return (int) Math.ceil(c < edge ? edge - c : k.onS + k.offS - c);
    }

    /** Strength % of a channel: the zone's level × factor × the channel's gain (0..300 %), 0..99. */
    public static int pct(int level, float factor, int chGainPct) {
        int v = Math.round(level * factor * chGainPct / 100f);
        if (factor > 0f && v < 1 && level > 0 && chGainPct > 0) v = 1;
        return v < 0 ? 0 : (v > MAX_LEVEL ? MAX_LEVEL : v);
    }

    public static final int MAX_LEVEL = 99;

    /** The level a phase starts at: the client's last one for this kind and zone, a step lower (the skin and the day
     *  differ); never below the kind's own first level; the first time the kind's own. */
    public static int startLevel(int remembered, int kind) {
        int def = kind(kind).level;
        if (remembered <= 0) return def;
        int v = Math.round(remembered * 0.85f);
        return v < def ? def : (v > MAX_LEVEL ? MAX_LEVEL : v);
    }

    /** A + / − step for a level: fine low, coarser high. */
    public static int step(int level, int dir) {
        int s = level < 15 ? 1 : (level < 40 ? 2 : 3);
        int v = level + dir * s;
        return v < 0 ? 0 : (v > MAX_LEVEL ? MAX_LEVEL : v);
    }

    // ------------------------------------------------------------------ course and safety

    /** A session counts for the course from this share of the program's minutes. */
    public static final float COUNTS_FROM = 0.6f;

    /** Postpartum: weeks since the birth from which Deep Wave may run (vaginal / C-section), and when the abdomen may. */
    public static final int PP_WEEKS = 6, PP_CS_WEEKS = 12;

    /**
     * What stops a postpartum start: null = may start. weeks < 0 = unknown (asked first). C-section before
     * {@link #PP_CS_WEEKS}: the abdomen stays off (the scar), the rest may run from {@link #PP_WEEKS}.
     */
    public static String postpartumBlock(int weeks, boolean csection) {
        if (weeks < 0) return "Кога беше раждането?";
        if (weeks < PP_WEEKS) return "Рано е — от " + PP_WEEKS + "-ата седмица и с разрешение от лекар";
        return null;
    }

    public static boolean absAllowedPostpartum(int weeks, boolean csection) {
        return !csection || weeks >= PP_CS_WEEKS;
    }

    public static final String CONTRA = "Пейсмейкър, дефибрилатор или друг имплантиран електронен уред\n"
            + "Бременност\n"
            + "Епилепсия\n"
            + "Тромбоза сега или в миналото (краката)\n"
            + "Активно онкологично заболяване\n"
            + "Температура, остро възпаление или инфекция\n"
            + "Метален имплант в зоната на електродите\n"
            + "Рана, екзема, изгаряне или прясна операция в зоната\n"
            + "Неконтролирано високо кръвно или сърдечно заболяване\n"
            + "Нарушена чувствителност на кожата в зоната";

    /** The contraindication answer is asked again after this many days. */
    public static final int CONTRA_DAYS = 90;
}
