package com.isaigu.gymapp.bodytech;

import java.util.ArrayList;
import java.util.List;

/**
 * Deep Wave (owner, 2026-12-15 — docs/xems-deep-wave.md): passive body procedures of the Australian current (Aussie,
 * Ward: a sine kHz carrier in short bursts) on a bodytech suit, for three zones — abdomen, glutes, thighs. Pure logic
 * (no Android; tested offline in bodytech/xems/test/DwModelTest.java): the phase kinds, the programs, the timeline,
 * each zone's envelope second by second and the course rules.
 * <p>
 * The suit gives ONE carrier / width / waveform / burst to every channel at a time (bodytech/PROTOCOL.md), but its own
 * strength to each — so a phase is one kind of impulse for all zones, and the tablet shapes each zone's strength in
 * time ({@link #factor}): together (lift, firm, pelvic), one after the other from the ankle up (the wave — the drainage
 * direction), or steady (twitch rhythms, calm). Each zone has its own level, set by the trainer by the client's feel.
 */
public final class DwModel {
    private DwModel() {}

    // ------------------------------------------------------------------ zones

    /**
     * The zones (owner, 1.1.682): the abdomen, each leg whole (thigh + its glute, one channel) and each calf — every
     * one its own channel and its own strength.
     */
    public static final int ABS = 0, LEG_L = 1, LEG_R = 2, CALF_L = 3, CALF_R = 4, ZONES = 5;
    public static final String[] ZONE = {"Корем", "Лява страна", "Дясна страна", "Ляв прасец", "Десен прасец"};
    /**
     * XEMS slider indexes (BtSettings.SLIDERS) whose bodytech channel feeds the zone in Deep Wave (the pads are placed
     * for Deep Wave, not by the XEMS labels): Корем → abdomen, Гръб → left leg (left thigh + left glute), Седалище →
     * right leg (right thigh + right glute), Ръце → left calf, Трапец → right calf. Кръст and the bodytech «Бедра»
     * (C5 / C7) are not used in Deep Wave.
     */
    static final int[][] ZONE_SLIDERS = {{1}, {6}, {8}, {4}, {5}};
    /**
     * The turns, from the ankle up (the way the lymph and the veins drain): the two calves together (far apart — no
     * current between them), then the two legs together, then the abdomen. One turn at a time (§One zone at a time).
     */
    public static final int TURNS = 3;
    /** The zones in the wave's order (calves → legs → abdomen). */
    public static final int[] WAVE_ORDER = {CALF_L, CALF_R, LEG_L, LEG_R, ABS};

    /** The turn of zone z (0 = calves, 1 = legs, 2 = abdomen). */
    public static int turn(int z) {
        return z == ABS ? 2 : z == LEG_L || z == LEG_R ? 1 : 0;
    }

    /** Turns taken by the zones on[] (both calves count once, both legs once). */
    public static int turns(boolean[] on) {
        boolean[] t = new boolean[TURNS];
        for (int z = 0; z < ZONES && z < on.length; z++) if (on[z]) t[turn(z)] = true;
        return count(t);
    }

    /** The name of a zone's turn ("Прасци" for both calves, "Крака" for both legs). */
    public static String turnName(int z) {
        return z == CALF_L || z == CALF_R ? "Прасци" : z == LEG_L || z == LEG_R ? "Крака" : ZONE[z];
    }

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
            // no-break spaces inside a value: a line never breaks between "30" and "Hz"
            String c = carrier >= 1000 ? (carrier % 1000 == 0 ? (carrier / 1000) + "\u00A0kHz" : (carrier / 100) / 10.0 + "\u00A0kHz")
                    : carrier + "\u00A0Hz";
            return c + " · " + burstHz + "\u00A0Hz\u00A0×\u00A0" + burstMs + "\u00A0ms";
        }

        /** The rhythm in words for the info sheet (zones unknown): every zone on, firm. */
        public String rhythm() {
            return rhythm(TURNS, false);
        }

        public String rhythm(int n) {
            return rhythm(n, false);
        }

        /** The rhythm in words with n zones taking turns: "↑1,5 · 5 с · ↓1 · почивка 16 с". */
        public String rhythm(int n, boolean smooth) {
            float[] e = env(id, smooth);
            float on = on(e);
            String shape = smooth ? "↑" + fmt(e[0]) + " · " + fmt(e[1]) + " с · ↓" + fmt(e[2]) : fmt(on) + " с";
            if (mode == WAVE_UP) return "вълна отдолу нагоре, " + shape + " на зона";
            if (mode == STEADY) return n <= 1 ? "непрекъснат ритъм" : shape + " на зона, редуват се";
            if (cue) return shape + " стягане · " + fmt(e[3]) + " с почивка" + (n > 1 ? " · по " + CUE_SET + " на зона" : "");
            return n <= 1 ? shape + " · почивка " + fmt(e[3]) + " с"
                    : shape + " на зона · почивка " + fmt((float) (cycle(id, n, smooth) - on)) + " с";
        }
    }

    static String fmt(float s) {
        return s == (int) s ? String.valueOf((int) s) : String.valueOf(s).replace('.', ',');
    }

    // colours of the kinds: the brand's cyan for the deep work, magenta for lift, violet for the pelvic floor, teal for
    // the flow, ice for the calm
    public static final int C_WAKE = 0xFF5EC8FF, C_FIRM = 0xFF00AEEF, C_LIFT = 0xFF9C6BFF, C_WAVE = 0xFF19D3C5,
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
                            + "(тип IIa), повтарящо се опъване на фасцията и кожата над мускула. В паузата — меки потрепвания "
                            + "6 пъти в секунда: мускулната помпа движи кръвта и водата и в почивката, почти без умора.",
                    1000, 500, 50, 2, 4, 4, 1, TOGETHER, 8, C_FIRM, false),
            new Kind(LIFT, "Лифтинг",
                    "Дълбоко, силно задържано стягане — най-много, колкото се търпи спокойно.",
                    "1 kHz на пакети по 4 ms (Aussie, най-голямата сила при Ward), 50 пакета в секунда — пълно "
                            + "(тетанично) съкращение. Токът включва и бързите влакна тип II от първата секунда, "
                            + "без тежест за ставите — те дават плътността и формата и първи намаляват с възрастта. "
                            + "6 с задържане на зона, после следващата — всяка почива поне 12 с: влакната се "
                            + "възстановяват и всяко съкращение е пълно. В паузата — леки потрепвания (6 в секунда, "
                            + "под половината от силата): кръвта отнася умората, а бързите влакна почиват.",
                    1000, 500, 50, 4, 6, 12, 1.5f, TOGETHER, 8, C_LIFT, false),
            new Kind(WAVE, "Вълна",
                    "Стягане, което тръгва отдолу и се качва към корема — като вълна.",
                    "Зоните се стягат една след друга отдолу нагоре: двата крака (бедро и седалище) → корем, с прасците най-отпред, "
                            + "ако са включени; после почивка. "
                            + "Всяко съкращение притиска вените и лимфните съдове и ги изпразва нагоре, всяко "
                            + "отпускане ги пълни отново — мускулна помпа в посоката на оттока (като пресотерапия, но "
                            + "отвътре). 30 пакета в секунда — гладко, по-малко уморяващо стягане. Докато вълната почива, "
                            + "краката потрепват леко — помпата не спира.",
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
                            + "от тазовото дъно. Коремът или двата крака (бедро и седалище; редуват се) се стягат и мускулите на тазовото дъно "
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
     * take turns, from the ankle up (calves → thighs → glutes → abdomen), with a gap between two of them; a zone that rests is
     * switched off on the suit (SEL off). Docs: docs/xems-deep-wave.md «One zone at a time».
     */

    /** Between the end of one zone and the start of the next: nothing on (≥ 2 runner ticks; the BLE frames settle). */
    public static final float GAP_S = 0.5f;
    /** Firm shape: the soft edges of a steady kind's block (its length: {@link #SMOOTH_ENV}). */
    public static final float BLOCK_RAMP = 1f;
    /**
     * Pelvic cue kinds: a zone keeps this many squeezes in a row, then the next zone (owner, 1.1.648: "several cycles
     * of the abdomen, then several of the glutes"). The pelvic floor works in every cycle either way; a set lets the
     * client feel and follow one place.
     */
    public static final int CUE_SET = 3;
    /** The wave: after the last zone, everything rests this long. */
    public static final float WAVE_REST = 4.5f;

    // ------------------------------------------------------------------ the envelope: firm or smooth wave

    /*
     * Two shapes of one contraction (owner, 1.1.648 — docs/xems-deep-wave.md «Smooth wave»):
     * - FIRM (the first design): straight ramps, as short as the kind wants (quick 0.5 s, wave 0.8 s, lift 1.5 s);
     * - SMOOTH wave: S-shaped ramps (half a cosine — no corner at the start or the top) of 1–1.5 s, never longer
     *   (owner's limit); the plateau is kept or lengthened so the work at full strength is not lost, and the rest
     *   grows with it (strength 1:2, tone 1:1, pelvic ≈ 1:1.6).
     * A ramp counts little as work (the force rises with the recruitment, most of it in the last third): the plateau
     * is what trains. Ramps change comfort, not the strength gain (NMES reviews); the one place a ramp costs is the
     * drainage pump — a 1 s ramp gave a smaller peak venous velocity than none (thigh NMES, Flodin 2023) — so the
     * wave keeps the shortest ramp allowed (1 s).
     */

    /** {up, plateau, down, off} seconds of the smooth wave per kind; steady kinds: one block per zone, off unused. */
    static final float[][] SMOOTH_ENV = {
            {1.5f, 12f, 1.5f, 0f},      // WAKE   block 15 s per zone
            {1f, 3f, 1f, 5f},           // FIRM   5 s on, 1:1
            {1.5f, 5f, 1f, 15f},        // LIFT   7.5 s on, 1:2
            {1f, 2f, 1f, 0f},           // WAVE   4 s per zone, then WAVE_REST
            {1.5f, 17f, 1.5f, 0f},      // PUMP   block 20 s per zone
            {1.5f, 17f, 1.5f, 0f},      // MICRO  block 20 s (the blood flow builds over 10–30 s)
            {1.5f, 5f, 1f, 12f},        // HOLD   7.5 s on (slow fibres)
            {1f, 2f, 1f, 8f},           // QUICK  4 s on, 1:2
            {1.5f, 17f, 1.5f, 0f},      // CALM   block 20 s
    };

    /**
     * The longest contraction (ramps included, seconds) a kind may ever have, by its goal — a hard ceiling for both
     * shapes (test): strength (LIFT, 4 ms Aussie) 10.5 — past ~8 s at full strength the kHz force fades inside the
     * contraction and the comfort goes; tone (FIRM) 7; drainage (WAVE) 6 — a longer squeeze adds nothing to the venous
     * flow (plateau 1.5–6 s alike), it only delays the refill; pelvic slow (HOLD) 10 — pelvic-floor holds stop at
     * 10 s; pelvic fast (QUICK) 5. Steady kinds: no contraction (twitches / sensory), their block is a turn, not a
     * squeeze.
     */
    public static final float[] MAX_ON = {99f, 7f, 10.5f, 6f, 99f, 99f, 10f, 5f, 99f};

    /** Smooth ramps stay within these (owner: 1–1.5 s). */
    public static final float RAMP_MIN = 1f, RAMP_MAX = 1.5f;

    /** {up, plateau, down, off} of a kind in this style (steady kinds: the block a zone gets when zones take turns). */
    public static float[] env(int kind, boolean smooth) {
        Kind k = kind(kind);
        if (smooth) return SMOOTH_ENV[k.id].clone();
        if (k.mode == STEADY) {
            float block = on(SMOOTH_ENV[k.id]);
            return new float[]{BLOCK_RAMP, block - 2 * BLOCK_RAMP, BLOCK_RAMP, 0f};
        }
        float r = k.rampS * 2 > k.onS ? k.onS / 2f : k.rampS;
        return new float[]{r, k.onS - 2 * r, r, k.offS};
    }

    /** ON seconds (ramps included) of an envelope. */
    public static float on(float[] e) {
        return e[0] + e[1] + e[2];
    }

    /** One rotation of n zones, seconds (cue kinds: one cycle of the kind — a zone per cycle). */
    public static double cycle(int kind, int n, boolean smooth) {
        Kind k = kind(kind);
        float[] e = env(kind, smooth);
        float on = on(e);
        if (n < 1) n = 1;
        switch (k.mode) {
            case STEADY:
                return n == 1 ? on : n * (on + GAP_S);
            case WAVE_UP:
                return n * (on + GAP_S) + WAVE_REST;
            default:
                if (k.cue) return on + e[3];
                return Math.max(n * (on + GAP_S), on + e[3]);
        }
    }

    public static double cycle(int kind, int n) {
        return cycle(kind, n, false);
    }

    /** The wave's cycle with every zone on. */
    public static float waveCycle() {
        return (float) cycle(WAVE, TURNS, false);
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

    /**
     * Who a program is for. SEX_ANY = a woman's list (every program but the men's: the zone set of the glutes and
     * thighs is a woman's procedure here); SEX_MALE (owner, 1.1.651) = a man's list — the abdomen only, no other zone.
     */
    public static final int SEX_ANY = 0, SEX_FEMALE = 1, SEX_MALE = 2;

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

    /** Both legs and both calves go together in a program's choice (the trainer may switch one side off). */
    private static boolean[] z(boolean abs, boolean legs, boolean calves) {
        return new boolean[]{abs, legs, legs, calves, calves};
    }

    private static final boolean[] ALL = {true, true, true, true, true};

    public static final int G_LIFT = 0, G_SHAPE = 1, G_DRAIN = 2, G_SMOOTH = 3, G_RENEW = 4, G_MAMA = 5, G_CORE = 6,
            G_FLAT = 7;

    public static final Program[] PROGRAMS = {
            new Program("lift", "Лифтинг на седалището", "Lift",
                    "Повдигнато, заоблено седалище — повече обем и форма",
                    "Увиснало или „плоско“ седалище; форма без тренировка.", C_LIFT, G_LIFT,
                    z(false, true, false), ALL, 10, 48, "2 пъти седмично",
                    SEX_ANY, false,
                    "Дълбокото Aussie стягане натоварва седалището и бедрото на всяка страна (един канал, своя сила) с пълна "
                            + "сила, докато клиентът лежи — тук води най-силното задържано стягане (обем и повдигане; "
                            + "за тонус на цялото тяло — „Стягане на тялото“). "
                            + "Бързите влакна тип II (те държат плътността и формата и първи намаляват след 25 г.) "
                            + "се включват още от първите минути. Ритъм 6 с работа / 12 с почивка — пълни "
                            + "съкращения без изтощаване. Накрая вълната изтегля метаболитите и водата, отпускането "
                            + "успокоява.",
                    "Мускулна хипертрофия от електростимулация: доказана (повече синтез на мускулен протеин, по-голям "
                            + "напречен срез при курс 6–8 седмици). Aussie 1 kHz / 4 ms дава най-голямата сила от "
                            + "kHz токовете (Ward); спрямо обикновени импулси — сравнимо. Видимият лифтинг идва от по-плътния "
                            + "мускул; резултатът зависи и от храненето.",
                    ph(WAKE, 3), ph(FIRM, 4), ph(LIFT, 12), ph(WAVE, 4), ph(CALM, 2)),
            new Program("shape", "Стягане на тялото", "Tone",
                    "Плътни, стегнати крака и корем — тонус, без обем",
                    "Отпуснато тяло, стягане след отслабване, малко време за спорт.", C_FIRM, G_SHAPE,
                    z(true, true, false), ALL, 10, 48, "2 пъти седмично",
                    SEX_ANY, false,
                    "Бедрото и седалището на всяка страна работят заедно, на смени с корема: най-дълго — стягане в ритъм "
                            + "(тонус и плътност, то води тук), после кратък лифтинг, накрая вълна отдолу нагоре. За обем и повдигане на "
                            + "седалището — „Лифтинг на седалището“. Силата на всяка страна е отделна — избирателно точно там, "
                            + "където трябва, без обема, който дава тежката тренировка на бедрата.",
                    "Тонус и сила от електростимулация: доказани. Оформянето е резултат от по-плътния мускул и по-малко "
                            + "задържана вода; мазнините се топят от общия разход и храненето, не локално.",
                    ph(WAKE, 3), ph(FIRM, 10), ph(LIFT, 6), ph(WAVE, 4), ph(CALM, 2)),
            new Program("drain", "Дренаж", "Drain",
                    "Леки крака и по-прибрани обиколки — изтегля задържаната вода",
                    "Задържана вода, тежки и подути крака, дълго седене или стоене.", C_WAVE, G_DRAIN,
                    z(true, true, false), ALL, 8, 24, "2–3 пъти седмично",
                    SEX_ANY, false,
                    "Мускулната помпа на краката: вълна отдолу нагоре (бедро и седалище → корем; прасците, ако са включени — "
                            + "първи) и бавни "
                            + "ритмични потрепвания. Всяко съкращение притиска вените и лимфните съдове и ги изпразва "
                            + "към сърцето; работи отвътре, като пресотерапия. Мека, приятна — подходяща за начало на "
                            + "курс. Краката леко повдигнати; вода след процедурата.",
                    "Електростимулацията усилва венозния и лимфния оток (доказано за прасеца и бедрото; по-малко "
                            + "изследвано за седалището). Обиколките се прибират от изведената вода — бърз, но "
                            + "временен ефект, който се поддържа с курс и движение. Не е лечение на лимфедем.",
                    ph(WAKE, 2), ph(PUMP, 4), ph(WAVE, 15), ph(PUMP, 2), ph(CALM, 2)),
            new Program("smooth", "Гладка кожа", "Smooth",
                    "По-гладка, плътна кожа; колаген и по-малко целулит",
                    "Целулит, неравна и отпусната кожа на седалището и бедрата.", C_MICRO, G_SMOOTH,
                    z(false, true, false), ALL, 10, 48, "2 пъти седмично",
                    SEX_ANY, false,
                    "Три механизма в една процедура: микромасаж (8 Hz — най-силният прилив на кръв, затопляне, "
                            + "механичен стимул за фибробластите, които правят колаген), вълна (изтегля задържаната "
                            + "вода и подуването, което прави „портокаловата кора“ по-видима) и стягане + лифтинг "
                            + "(по-плътен, гладък мускул под кожата, който я опъва отвътре).",
                    "Кръвотокът и дренажът от стимулацията са доказани; колагенът от електростимулация е доказан в "
                            + "лаборатория и при животни, при хора — непряко. Целулитът намалява видимо, но не изчезва "
                            + "напълно; най-добре с движение, вода и хранене.",
                    ph(WAKE, 2), ph(MICRO, 6), ph(WAVE, 6), ph(FIRM, 5), ph(LIFT, 4), ph(CALM, 2)),
            new Program("renew", "Стягане на тялото", "Tone 40+",
                    "Плътни, стегнати крака и корем — тонус, без обем",
                    "След 40 г., когато тялото „се отпуска“: по-дълги почивки, бързите влакна на фокус.", 0xFFFFB547, G_RENEW,
                    z(true, true, false), ALL, 10, 72, "2 пъти седмично, после поддръжка",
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
                    z(true, true, false), ALL, 12, 48, "2–3 пъти седмично",
                    SEX_FEMALE, true,
                    "Меко и постепенно: тазовото дъно в ритъма на бавните и бързите влакна (стяга се заедно с "
                            + "импулса), коремът — стягане за правия и напречния мускул (диастазата се прибира с "
                            + "по-силен корем), вълна за подуването и тежестта в краката. Силата се вдига бавно, "
                            + "първите сесии — по-ниско.",
                    "Електростимулация + упражнения прибират диастазата повече от упражненията сами (рандомизирани "
                            + "проучвания след раждане, 8 седмици). Тазовото дъно не се стимулира пряко от устройството — "
                            + "включва се заедно с корема и седалището и със съзнателното стягане; при изпускане на урина "
                            + "— и при специалист.",
                    ph(WAKE, 3), ph(HOLD, 5), ph(FIRM, 6), ph(QUICK, 3), ph(WAVE, 5), ph(CALM, 3)),
            new Program("core", "Тазово дъно", "Core",
                    "Стегнато тазово дъно и сигурност при смях, кашлица, спорт",
                    "Отпуснато тазово дъно, след раждане, след 40, при спорт с подскоци.", 0xFFB56BFF, G_CORE,
                    z(true, true, false), ALL, 12, 48, "2–3 пъти седмично",
                    SEX_ANY, false,
                    "Коремът и двата крака (бедро и седалище) се редуват в ритъма на тазовото дъно: дълги задържания за бавните влакна и "
                            + "кратки бързи стягания за рефлекса. Клиентът стяга „отдолу и навътре“ заедно с всеки "
                            + "импулс — на екрана се вижда кога (СТЕГНИ / ОТПУСНИ).",
                    "Тренировката на тазовото дъно е доказаната първа стъпка; електростимулацията помага повече, когато "
                            + "клиентът стяга заедно с нея. Устройството не стимулира тазовото дъно пряко — то се включва "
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
            // owner, 1.1.651: a man's passive procedure is the abdomen only (his electrodes there, no other zone)
            new Program("men", "Стегнат корем", "Core",
                    "Плътна, релефна коремна стена и по-стегната талия",
                    "Мъже: отпуснат корем от седене, корем без релеф, слаб корем и кръст.", 0xFF22D3EE, G_FLAT,
                    z(true, false, false), z(true, false, false), 12, 48, "2–3 пъти седмично",
                    SEX_MALE, false,
                    "Правият, косите и напречният коремен мускул работят със силни задържани стягания — като "
                            + "стотици преси без натоварване на кръста и шията. Акцентът е на силата: дълъг лифтинг за "
                            + "плътността и релефа на правия мускул, стягане в ритъм за тонуса, накрая микромасаж за "
                            + "кръвта. При мъжете подкожната мазнина на корема е по-дебела — средночестотният ток "
                            + "минава по-дълбоко и по-меко през нея, затова силата може да се вдигне високо.",
                    "Курс от 8 седмици електростимулация на корема увеличава силата и издръжливостта на коремните "
                            + "мускули и прибира обиколката на талията, без да променя мазнините и теглото (Porcari "
                            + "2005). Мазнините на корема (и вътрешните) не се топят локално — релефът се вижда при по-"
                            + "малко мазнини от общия разход и храненето. Не на пълен стомах.",
                    ph(WAKE, 2), ph(FIRM, 4), ph(LIFT, 14), ph(MICRO, 3), ph(CALM, 2)),
    };

    /** The programs a client of this sex sees: a man only the men's (the abdomen), a woman every other. */
    public static List<Program> forSex(boolean female) {
        List<Program> out = new ArrayList<Program>();
        for (Program p : PROGRAMS) {
            if (female ? p.sex != SEX_MALE : p.sex == SEX_MALE) out.add(p);
        }
        return out;
    }

    /**
     * The programs a client sees (owner, 1.1.686: one name per idea): by sex, and «Стягане на тялото» in its 40+ form
     * (renew: longer rests, 72 h) for a client of 40 or more — the age is known, never asked. Unknown age (a guest):
     * the base form.
     */
    public static List<Program> forClient(boolean female, int age) {
        List<Program> out = new ArrayList<Program>();
        for (Program p : forSex(female)) {
            Program q = forAge(p, age);
            if (!out.contains(q)) out.add(q);
        }
        return out;
    }

    /** The form of a program for this age: shape ↔ renew (the same «Стягане на тялото»). */
    public static Program forAge(Program p, int age) {
        if (p == null) return null;
        if ("shape".equals(p.id) && age >= 40) return byId("renew");
        if ("renew".equals(p.id) && age < 40) return byId("shape");
        return p;
    }

    /** May a client of this sex have the program? */
    public static boolean fits(Program p, boolean female) {
        return p != null && (female ? p.sex != SEX_MALE : p.sex == SEX_MALE);
    }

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
        float r = rampS * 2 > onS ? onS / 2f : rampS;
        return shape(new float[]{r, onS - 2 * r, r, 0f}, c, false);
    }

    /** A ramp's share 0..1 at x of it: straight, or S-shaped (half a cosine: soft start, soft top). */
    static float ramp(double x, boolean smooth) {
        if (x <= 0) return 0f;
        if (x >= 1) return 1f;
        return smooth ? (float) (0.5 - 0.5 * Math.cos(Math.PI * x)) : (float) x;
    }

    /** One contraction {up, plateau, down} at second c of it. */
    static float shape(float[] e, double c, boolean smooth) {
        float on = on(e);
        if (c < 0 || c >= on) return 0f;
        if (c < e[0]) return ramp(c / e[0], smooth);
        if (c < e[0] + e[1]) return 1f;
        return e[2] > 0 ? ramp((on - c) / e[2], smooth) : 1f;
    }

    /**
     * Strength factor 0..1 of the u-th of n zones taking turns (u in {@link #WAVE_ORDER} order among the zones that
     * are on) at second t of a phase of kind k, firm or smooth. Never two zones above 0 at once (test). One zone: the
     * kind's own rhythm (steady = a soft ramp, then on).
     * <ul>
     * <li>rhythmic (FIRM, LIFT): zone after zone, each its ON, a {@link #GAP_S} between; the round is stretched to
     * the kind's ON + OFF so each zone rests at least its OFF;</li>
     * <li>pelvic (cue): the kind's own cycle, one zone per cycle (the client's squeeze keeps its rhythm);</li>
     * <li>wave: zone after zone from the ankle up, then {@link #WAVE_REST};</li>
     * <li>steady: blocks per zone with soft edges.</li>
     * </ul>
     */
    public static float factor(int kind, int u, int n, double t, boolean smooth) {
        Kind k = kind(kind);
        if (t < 0 || n < 1 || u < 0 || u >= n) return 0f;
        float[] e = env(kind, smooth);
        float slot = on(e) + GAP_S;
        double cyc = cycle(kind, n, smooth);
        switch (k.mode) {
            case STEADY:
                if (n == 1) {
                    float r = smooth ? e[0] : k.rampS;
                    return r > 0 && t < r ? ramp(t / r, smooth) : 1f;
                }
                return shape(e, t % cyc - u * slot, smooth);
            case WAVE_UP:
                return shape(e, t % cyc - u * slot, smooth);
            default:
                if (k.cue) return ((long) (t / cyc) / CUE_SET) % n == u ? shape(e, t % cyc, smooth) : 0f;
                return shape(e, t % cyc - u * slot, smooth);
        }
    }

    public static float factor(int kind, int u, int n, double t) {
        return factor(kind, u, n, t, false);
    }

    /**
     * {@link #factor(int, int, int, double, boolean)} for zone z, the turns of the zones on[] taking turns (both calves
     * share theirs).
     */
    public static float zoneFactor(int kind, int z, boolean[] on, double t, boolean smooth) {
        if (z < 0 || z >= ZONES || !on[z]) return 0f;
        boolean[] tk = new boolean[TURNS];
        for (int w = 0; w < ZONES; w++) if (on[w]) tk[turn(w)] = true;
        int u = -1, n = 0;
        for (int k = 0; k < TURNS; k++) {
            if (!tk[k]) continue;
            if (k == turn(z)) u = n;
            n++;
        }
        return u < 0 ? 0f : factor(kind, u, n, t, smooth);
    }

    public static float zoneFactor(int kind, int z, boolean[] on, double t) {
        return zoneFactor(kind, z, on, t, false);
    }

    // ------------------------------------------------------------------ active pause (owner, 1.1.686)

    /*
     * In the rest of a rhythmic kind the muscle gets soft twitches, 6 a second (Aussie bursts at a low rate, the same
     * carrier: no waveform change): the muscle pump keeps the blood and the water moving in the pause, almost without
     * fatigue (a twitch, not a contraction; stimulation in the rest raises the muscle's blood flow — docs/xems-deep-wave.md
     * «Active pause»). Automatic, never a choice on the procedure (Settings can turn it off: DwStore.pauseMassage).
     * Only where nothing else works (one zone at a time): the common rest after the last turn of the round, 1 s clear
     * of every contraction; the turn that twitches is the legs, else the calves, else the abdomen (the biggest pump).
     * Not in the pelvic kinds (their rest is "relax"), the steady kinds (no rest) and the calm.
     */

    /** The kinds whose rest gets the 2nd impulse (1 = yes): tone, strength, wave. */
    public static final float[] PAUSE_SHARE = {0f, 1f, 1f, 1f, 0f, 0f, 0f, 0f, 0f};
    /**
     * The 2nd impulse's strength: one share of each twitching zone's own level, so the sides keep their ratio
     * (owner, 1.1.694: one control for all, proportional). Default 50 % — felt as clear twitches, far from the
     * contraction's strength; 20–100 % (never above the zone's own level).
     */
    public static final int PAUSE_PCT = 50, PAUSE_PCT_MIN = 20, PAUSE_PCT_MAX = 100;
    public static final int PAUSE_HZ = 6, PAUSE_MS = 4;
    /** Clear of every contraction on both sides; the twitches' own soft edge; the shortest window worth it. */
    public static final float PAUSE_MARGIN = 1f, PAUSE_EDGE = 0.5f, PAUSE_MIN = 1.5f;

    /** Has the program a phase with pause twitches? (the run screen shows the switch only then) */
    public static boolean hasPause(Program p) {
        if (p == null) return false;
        for (Ph x : p.ph) {
            Kind k = x.k();
            if (PAUSE_SHARE[k.id] > 0f && !k.cue && k.mode != STEADY) return true;
        }
        return false;
    }

    /** Burst ON / OFF ms of the pause twitches. */
    public static int[] pauseBurst() {
        return new int[]{PAUSE_MS, 1000 / PAUSE_HZ - PAUSE_MS};
    }

    /** The turn that twitches in the common rest: the legs, else the calves, else the abdomen. */
    static int pauseTurn(boolean[] on) {
        if (on[LEG_L] || on[LEG_R]) return turn(LEG_L);
        if (on[CALF_L] || on[CALF_R]) return turn(CALF_L);
        return turn(ABS);
    }

    /** The twitch envelope 0..1 of zone z at second t (0 = no twitch; × the share = its level). Never while any zone
     *  contracts (test). */
    public static float pauseFactor(int kind, int z, boolean[] on, double t, boolean smooth) {
        Kind k = kind(kind);
        if (t < 0 || PAUSE_SHARE[k.id] <= 0f || k.cue || k.mode == STEADY) return 0f;
        if (z < 0 || z >= ZONES || !on[z] || turn(z) != pauseTurn(on)) return 0f;
        int n = turns(on);
        float[] e = env(kind, smooth);
        float slot = on(e) + GAP_S;
        double cyc = cycle(kind, n, smooth);
        double a = (n - 1) * slot + on(e) + PAUSE_MARGIN, b = cyc - PAUSE_MARGIN;
        if (b - a < PAUSE_MIN) return 0f;
        double c = t % cyc;
        if (c < a || c >= b) return 0f;
        return PAUSE_SHARE[k.id] * ramp(Math.min(c - a, b - c) / PAUSE_EDGE, true);
    }

    /** Seconds of pause twitches in one round (0 = none) — for the texts. */
    public static double pauseSeconds(int kind, boolean[] on, boolean smooth) {
        Kind k = kind(kind);
        if (PAUSE_SHARE[k.id] <= 0f || k.cue || k.mode == STEADY) return 0;
        int n = turns(on);
        float[] e = env(kind, smooth);
        double w = cycle(kind, n, smooth) - PAUSE_MARGIN - ((n - 1) * (on(e) + GAP_S) + on(e) + PAUSE_MARGIN);
        return w < PAUSE_MIN ? 0 : w;
    }

    /** Zones on in on[]. */
    public static int count(boolean[] on) {
        int n = 0;
        for (boolean b : on) if (b) n++;
        return n;
    }

    /** The cue for the client in a pelvic phase: true = squeeze now (rising or holding; release with the fall). */
    public static boolean squeeze(int kind, double t, boolean smooth) {
        Kind k = kind(kind);
        if (!k.cue) return false;
        float[] e = env(kind, smooth);
        double c = t % (on(e) + e[3]);
        return c < cueEdge(e, smooth);
    }

    public static boolean squeeze(int kind, double t) {
        return squeeze(kind, t, false);
    }

    /** Where the cue turns to "release": the firm shape halfway down its short fall, the smooth one at its top. */
    static double cueEdge(float[] e, boolean smooth) {
        return e[0] + e[1] + (smooth ? 0 : e[2] * 0.5);
    }

    /** Seconds to the next change of the cue (for "СТЕГНИ 3" / "ОТПУСНИ 6"). */
    public static int cueLeft(int kind, double t, boolean smooth) {
        float[] e = env(kind, smooth);
        double cyc = on(e) + e[3];
        double c = t % cyc;
        double edge = cueEdge(e, smooth);
        return (int) Math.ceil(c < edge ? edge - c : cyc - c);
    }

    public static int cueLeft(int kind, double t) {
        return cueLeft(kind, t, false);
    }

    /** Strength % of a channel: the zone's level × factor × the channel's gain (0..300 %), 0..99. */
    public static int pct(int level, float factor, int chGainPct) {
        int v = Math.round(level * factor * chGainPct / 100f);
        if (factor > 0f && v < 1 && level > 0 && chGainPct > 0) v = 1;
        return v < 0 ? 0 : (v > MAX_LEVEL ? MAX_LEVEL : v);
    }

    public static final int MAX_LEVEL = 99;

    /**
     * The level a kind starts at from the client's last one for it (owner, 1.1.687 — real test: the levels fell between
     * the phases and between the sessions): the same level, and one step more for a motor kind — the receptors get used
     * to the current and a course is progressive (the trainer and «Силно» take it back at once). Never below the kind's
     * own first level; the first time the kind's own.
     */
    public static int startLevel(int remembered, int kind) {
        int def = kind(kind).level;
        if (remembered <= 0) return def;
        int v = kind(kind).motor() ? step(remembered, 1) : remembered;
        return v < def ? def : (v > MAX_LEVEL ? MAX_LEVEL : v);
    }

    // ------------------------------------------------------------------ the strength from phase to phase

    /*
     * Owner (1.1.689): once the client's strength is set in the first phase, the next phases must feel right without
     * + / − — before, each new kind started at its own first level (6–8 %) and the strength fell far down. The level
     * is carried: the client's felt strength stays, the % changes by how strongly each kind is felt per % —
     *   burst length (strength–duration of the kHz burst, Lapicque, effective chronaxie 1.5 ms: a 4 ms burst needs
     *   ~21 % less current than a 2 ms one for the same effect; Ward: 1 kHz, 2–4 ms bursts),
     *   carrier (4 kHz needs ~1.9× the current of 1 kHz for the same motor effect; Ward & Robertson),
     *   burst rate (single twitches at 2–8 Hz feel lighter than a fused 50 Hz contraction at the same current,
     *   temporal summation: (50 / Hz)^0.12),
     *   hold (a long hold builds up: (4 s / ON)^0.1),
     *   and the kind's role — how strong it is meant to feel next to «Стягане» (light warm-up, strong lift,
     *   sub-motor calm).
     * The client's own ratios win once known: a kind the client set before is carried by the client's remembered
     * levels (today's level × theirs), so a correction made once is never needed again.
     */
    static final float CHRONAXIE_MS = 1.5f;
    /** How strong each kind is meant to feel next to «Стягане» (in multiples of the client's threshold). */
    static final float[] ROLE = {0.85f, 1.00f, 1.05f, 0.97f, 0.92f, 0.90f, 0.95f, 0.95f, 0.47f};
    /** A carried level never jumps up more than this from the phase before (the soft start does the rest). */
    static final float CARRY_UP_MAX = 1.4f;
    /**
     * The receptors got used to the current in the phase before (owner, 1.1.687 — real test: the strength must not
     * fall, rather rise where the physiology says so): a motor phase starts 5 % above the felt strength carried.
     */
    public static final float HABITUATION = 1.05f;

    /** The level % a kind needs for the client's felt strength, «Стягане» = 1. */
    public static float eq(int kind) {
        Kind k = kind(kind);
        float burst = (1f + CHRONAXIE_MS / k.burstMs) / (1f + CHRONAXIE_MS / 2f);
        float carrier = (float) Math.pow(k.carrier / 1000.0, 0.46);
        float rate = (float) Math.pow(50.0 / k.burstHz, 0.12);
        float hold = k.mode == STEADY || k.onS <= 0 ? 1f : (float) Math.pow(4.0 / k.onS, 0.1);
        return burst * carrier * rate * hold * ROLE[k.id];
    }

    /**
     * The level the next phase starts at, from the phase before: its level (as the client has it now), its kind, the
     * next kind, and the client's remembered levels of both (0 = none).
     */
    public static int carry(int prevLevel, int from, int to, int remFrom, int remTo) {
        int def = kind(to).level;
        if (prevLevel <= 0) return startLevel(remTo, to);
        float model = eq(to) / eq(from);
        float r = model;
        if (remFrom > 0 && remTo > 0) {
            float own = remTo / (float) remFrom;            // the client's own ratio, within reason
            r = Math.max(model * 0.6f, Math.min(model * 1.6f, own));
        }
        if (kind(to).motor()) r *= HABITUATION;
        int v = Math.round(prevLevel * r);
        if (remTo > 0 && remFrom <= 0) v = Math.max(v, startLevel(remTo, to));
        v = Math.min(v, Math.round(prevLevel * CARRY_UP_MAX));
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
