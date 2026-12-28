package com.isaigu.gymapp.bodytech;

/** Offline check of Deep Wave's model: kinds fit the suit, programs add up, envelopes, levels, postpartum rules. */
public class DwModelTest {
    static int fails;

    static void eq(String what, Object want, Object got) {
        if (!String.valueOf(want).equals(String.valueOf(got))) {
            fails++;
            System.out.println("FAIL " + what + ": want " + want + " got " + got);
        }
    }

    public static void main(String[] args) {
        // every kind fits the suit: width, carrier, burst within T2/T4
        for (int i = 0; i < DwModel.KINDS; i++) {
            DwModel.Kind k = DwModel.kind(i);
            String w = "kind " + k.name;
            eq(w + " id", i, k.id);
            eq(w + " width", true, k.us >= BtTranslator.MIN_US && k.us <= BtTranslator.maxUsAt(k.carrier));
            eq(w + " carrier", true, k.carrier >= 1000 && k.carrier <= BtTranslator.TEST_HZ_MAX);
            int[] b = k.burst();
            eq(w + " burst on", true, b[0] >= 1 && b[0] <= BtTranslator.BURST_MAX_MS);
            eq(w + " burst off", true, b[1] >= 1 && b[1] <= BtTranslator.BURST_MAX_MS);
            eq(w + " pulses", true, k.pulses() >= 2);
            eq(w + " level", true, k.level >= 1 && k.level <= 40);
            eq(w + " rhythm", true, k.mode != DwModel.TOGETHER || (k.onS > 0 && k.offS > 0 && k.rampS * 2 <= k.onS));
        }
        // Aussie: 1 kHz in 2–4 ms bursts for every working phase; the calm one more comfortable (4 kHz)
        eq("lift is 1 kHz × 4 ms", "1000/4", DwModel.kind(DwModel.LIFT).carrier + "/" + DwModel.kind(DwModel.LIFT).burstMs);
        eq("firm is 2 ms (comfort)", 2, DwModel.kind(DwModel.FIRM).burstMs);
        eq("calm 4 kHz", 4000, DwModel.kind(DwModel.CALM).carrier);
        eq("burst 50 Hz × 4 ms", "4/16", DwModel.kind(DwModel.LIFT).burst()[0] + "/" + DwModel.kind(DwModel.LIFT).burst()[1]);
        eq("pump 2 Hz", "4/496", DwModel.kind(DwModel.PUMP).burst()[0] + "/" + DwModel.kind(DwModel.PUMP).burst()[1]);

        // programs: minutes add up, warm-up first and calm last, zones allowed, rest between motor ones
        java.util.Set<String> ids = new java.util.HashSet<String>();
        for (DwModel.Program p : DwModel.PROGRAMS) {
            String w = "prog " + p.id;
            eq(w + " unique", true, ids.add(p.id));
            int sum = 0;
            for (int m : p.minutesArray()) sum += m;
            eq(w + " minutes", p.minutes, sum);
            eq(w + " 20–25 min", true, sum >= 20 && sum <= 25);
            eq(w + " starts with wake", DwModel.WAKE, p.ph[0].kind);
            eq(w + " ends calm", DwModel.CALM, p.ph[p.ph.length - 1].kind);
            boolean any = false;
            for (int z = 0; z < DwModel.ZONES; z++) {
                if (p.zones[z]) {
                    any = true;
                    eq(w + " zone " + z + " allowed", true, p.allowed[z]);
                }
            }
            eq(w + " has zones", true, any);
            eq(w + " course", true, p.course >= 6 && p.course <= 15);
            if (p.motor()) eq(w + " rest ≥ 48 h", true, p.gapH >= 48);
            eq(w + " byId", p, DwModel.byId(p.id));
        }
        eq("9 programs", 9, DwModel.PROGRAMS.length);
        // a man: the men's abdomen only (owner, 1.1.651); a woman: the eight, never the men's
        java.util.List<DwModel.Program> men = DwModel.forSex(false), women = DwModel.forSex(true);
        eq("men: one program", 1, men.size());
        eq("men: the abdomen program", "men", men.get(0).id);
        eq("men: abdomen on", true, men.get(0).zones[DwModel.ABS]);
        eq("men: left leg never", false, men.get(0).allowed[DwModel.LEG_L]);
        eq("men: right leg never", false, men.get(0).allowed[DwModel.LEG_R]);
        eq("women: eight", 8, women.size());
        eq("women: no men's", false, women.contains(DwModel.byId("men")));
        eq("mama not for men", false, DwModel.fits(DwModel.byId("mama"), false));
        eq("men's not for women", false, DwModel.fits(DwModel.byId("men"), true));
        eq("mama female only", DwModel.SEX_FEMALE, DwModel.byId("mama").sex);
        eq("mama postpartum", true, DwModel.byId("mama").postpartum);

        // timeline
        int[] mins = {3, 4, 12};
        eq("phase at 0", "0/0", DwModel.phaseAt(mins, 0)[0] + "/" + DwModel.phaseAt(mins, 0)[1]);
        eq("phase at 3 min", "1/180", DwModel.phaseAt(mins, 180)[0] + "/" + DwModel.phaseAt(mins, 180)[1]);
        eq("phase past end", "-1/1140", DwModel.phaseAt(mins, 2000)[0] + "/" + DwModel.phaseAt(mins, 2000)[1]);

        // envelopes, one zone: steady ramps in, rhythmic goes 0 → 1 → 0
        eq("steady ramp", 0.5f, DwModel.factor(DwModel.WAKE, 0, 1, DwModel.kind(DwModel.WAKE).rampS / 2));
        eq("steady after ramp", 1f, DwModel.factor(DwModel.WAKE, 0, 1, 60));
        DwModel.Kind lift = DwModel.kind(DwModel.LIFT);
        eq("lift starts at 0", 0f, DwModel.factor(DwModel.LIFT, 0, 1, 0));
        eq("lift full mid-on", 1f, DwModel.factor(DwModel.LIFT, 0, 1, lift.onS / 2));
        eq("lift off in pause", 0f, DwModel.factor(DwModel.LIFT, 0, 1, lift.onS + 1));
        eq("lift alone: its own cycle", (double) (lift.onS + lift.offS), DwModel.cycle(DwModel.LIFT, 1));

        // one zone at a time (owner 1.1.647): never two zones above 0, a gap between them, every zone works fully,
        // rests at least the kind's OFF; the order from the knee up
        for (boolean sm : new boolean[]{false, true})
        for (int kd = 0; kd < DwModel.KINDS; kd++) {
            DwModel.Kind k = DwModel.kind(kd);
            float[] e = DwModel.env(kd, sm);
            for (int n = 1; n <= DwModel.ZONES; n++) {
                String w = k.name + (sm ? " smooth" : " firm") + " n=" + n;
                double cyc = DwModel.cycle(kd, n, sm);
                int span = k.cue ? n * DwModel.CUE_SET : 1;     // cue kinds: a set of cycles per zone
                float[] best = new float[n];
                double[] firstOn = new double[n];
                java.util.Arrays.fill(firstOn, -1);
                int[] onTicks = new int[n];
                boolean two = false;
                int lastOn = -1;
                double lastOff = -10;
                double minGap = 99;
                for (double t = 0; t < cyc * span; t += 0.01) {
                    int lit = 0, who = -1;
                    for (int u = 0; u < n; u++) {
                        float f = DwModel.factor(kd, u, n, t, sm);
                        if (f > best[u]) best[u] = f;
                        if (f > 0) {
                            lit++;
                            who = u;
                            onTicks[u]++;
                            if (firstOn[u] < 0) firstOn[u] = t;
                        }
                    }
                    if (lit > 1) two = true;
                    if (who >= 0 && lastOn >= 0 && who != lastOn) minGap = Math.min(minGap, t - lastOff);
                    if (who >= 0) {
                        lastOn = who;
                        lastOff = t;
                    }
                }
                eq(w + ": never two zones at once", false, two);
                if (n > 1) eq(w + ": a gap between zones ≥ 0.4 s", true, minGap >= 0.4);
                for (int u = 0; u < n; u++) {
                    eq(w + " zone " + u + " reaches full", true, best[u] > 0.99f);
                    if (u > 0) eq(w + " zone " + u + " after zone " + (u - 1), true, firstOn[u] > firstOn[u - 1]);
                    if (k.mode == DwModel.TOGETHER && n > 1) {
                        double on = onTicks[u] * 0.01 / (k.cue ? 1 : 1);
                        double rest = cyc * span - on;
                        eq(w + " zone " + u + " rests ≥ OFF", true, rest >= e[3] - 0.05);
                    }
                }
            }
        }
        // the smooth wave: ramps 1–1.5 s (owner's limit), S-shaped (no jump), the plateau never shorter than firm's,
        // the work : rest of the goal kept (strength 1:2, tone 1:1)
        for (int kd = 0; kd < DwModel.KINDS; kd++) {
            DwModel.Kind k = DwModel.kind(kd);
            float[] sm = DwModel.env(kd, true), fm = DwModel.env(kd, false);
            String w = "smooth " + k.name;
            eq(w + " ramp up 1–1.5", true, sm[0] >= DwModel.RAMP_MIN && sm[0] <= DwModel.RAMP_MAX);
            eq(w + " ramp down 1–1.5", true, sm[2] >= DwModel.RAMP_MIN && sm[2] <= DwModel.RAMP_MAX);
            if (k.mode != DwModel.STEADY) eq(w + " plateau ≥ firm's", true, sm[1] >= fm[1] - 0.01f);
            float prev = 0f, jump = 0f;
            for (double t = 0; t < DwModel.on(sm) + 0.2; t += 0.01) {
                float f = DwModel.shape(sm, t, true);
                jump = Math.max(jump, Math.abs(f - prev));
                prev = f;
            }
            eq(w + " no jump (S-shaped)", true, jump < 0.03f);
            eq(w + " soft start (S below straight)", true, DwModel.shape(sm, sm[0] * 0.2, true) < 0.2f);
        }
        for (int kd = 0; kd < DwModel.KINDS; kd++) {
            for (boolean sm : new boolean[]{false, true}) {
                eq(DwModel.kind(kd).name + (sm ? " smooth" : " firm") + " ≤ the goal's longest contraction", true,
                        DwModel.on(DwModel.env(kd, sm)) <= DwModel.MAX_ON[kd]);
            }
        }
        // pelvic sets: CUE_SET squeezes on one zone, then the next; one zone on: always it
        double hc = DwModel.cycle(DwModel.HOLD, 2, true);
        boolean[] ag = {true, true, true, false, false};
        for (int c = 0; c < 2 * DwModel.CUE_SET; c++) {
            int want = c < DwModel.CUE_SET ? DwModel.LEG_L : DwModel.ABS;   // from the knee up: the legs, then abdomen
            eq("pelvic set: cycle " + c, true, DwModel.zoneFactor(DwModel.HOLD, want, ag, c * hc + 3, true) > 0.9f);
            if (c < DwModel.CUE_SET) eq("pelvic set: both legs " + c, true,
                    DwModel.zoneFactor(DwModel.HOLD, DwModel.LEG_R, ag, c * hc + 3, true) > 0.9f);
        }
        boolean[] g = {false, true, true, false, false};
        eq("legs only: every cycle", true, DwModel.zoneFactor(DwModel.HOLD, DwModel.LEG_R, g, 4 * hc + 3, true) > 0.9f);
        // abdomen off: the legs and calves only, the abdomen never
        boolean[] gt = {false, true, true, true, true};
        for (double t = 0; t < 200; t += 0.25) {
            if (DwModel.zoneFactor(DwModel.LIFT, DwModel.ABS, gt, t, true) > 0) {
                eq("abdomen off never works", 0, 1);
                break;
            }
        }
        float[] lf = DwModel.env(DwModel.LIFT, true);
        eq("smooth lift 1:2", true, lf[3] >= 2 * DwModel.on(lf) - 0.01f);
        float[] fr = DwModel.env(DwModel.FIRM, true);
        eq("smooth firm 1:1", true, fr[3] >= DwModel.on(fr) - 0.01f);
        eq("smooth wave keeps the shortest ramp up", DwModel.RAMP_MIN, DwModel.env(DwModel.WAVE, true)[0]);
        eq("smooth cue: release at the top", false, DwModel.squeeze(DwModel.HOLD, 6.6, true));
        eq("smooth cue: squeeze while rising", true, DwModel.squeeze(DwModel.HOLD, 0.5, true));
        eq("smooth rhythm text", "↑1,5 · 5 с · ↓1 на зона · почивка 16,5 с", DwModel.kind(DwModel.LIFT).rhythm(3, true));

        boolean[] all = {true, true, true, true, true};
        eq("all zones: 3 turns", 3, DwModel.turns(all));
        double[] first = new double[DwModel.ZONES];
        java.util.Arrays.fill(first, -1);
        for (double t = 0; t < DwModel.waveCycle(); t += 0.05) {
            for (int z = 0; z < DwModel.ZONES; z++)
                if (first[z] < 0 && DwModel.zoneFactor(DwModel.WAVE, z, all, t) > 0.5f) first[z] = t;
            // the pairs work together, the calves never with the legs, the legs never with the abdomen
            float cl = DwModel.zoneFactor(DwModel.WAVE, DwModel.CALF_L, all, t), cr = DwModel.zoneFactor(DwModel.WAVE, DwModel.CALF_R, all, t);
            float ll = DwModel.zoneFactor(DwModel.WAVE, DwModel.LEG_L, all, t), lr = DwModel.zoneFactor(DwModel.WAVE, DwModel.LEG_R, all, t);
            float ab = DwModel.zoneFactor(DwModel.WAVE, DwModel.ABS, all, t);
            if (Math.abs(cl - cr) > 1e-4 || Math.abs(ll - lr) > 1e-4) { eq("wave pairs together at " + t, 0, 1); break; }
            if ((cl > 0 && ll > 0) || (ll > 0 && ab > 0) || (cl > 0 && ab > 0)) { eq("wave one turn at " + t, 0, 1); break; }
        }
        eq("wave calves first", true, first[DwModel.CALF_L] >= 0 && first[DwModel.CALF_L] < first[DwModel.LEG_L]);
        eq("wave legs before abs", true, first[DwModel.LEG_L] < first[DwModel.ABS]);
        eq("wave rests at the end", 0f, DwModel.zoneFactor(DwModel.WAVE, DwModel.ABS, all, DwModel.waveCycle() - 0.1));
        boolean[] two = {true, true, false, false, false};        // abdomen + left leg: the leg first
        eq("two zones: leg is first", true, DwModel.zoneFactor(DwModel.LIFT, DwModel.LEG_L, two, 3) > 0.9f);
        eq("two zones: abdomen waits", 0f, DwModel.zoneFactor(DwModel.LIFT, DwModel.ABS, two, 3));
        eq("zone off: 0", 0f, DwModel.zoneFactor(DwModel.LIFT, DwModel.LEG_R, two, 3));
        eq("lift, 3 zones: 6 s each, ≥ 12 s rest", "19.5", String.valueOf(DwModel.cycle(DwModel.LIFT, 3)));
        eq("rhythm text, 3 zones", "6 с на зона · почивка 13,5 с", DwModel.kind(DwModel.LIFT).rhythm(3));

        // cue: squeeze in the hold, release in the pause, counts down
        DwModel.Kind hold = DwModel.kind(DwModel.HOLD);
        eq("cue squeeze", true, DwModel.squeeze(DwModel.HOLD, 1));
        eq("cue release", false, DwModel.squeeze(DwModel.HOLD, hold.onS + 1));
        eq("cue left > 0", true, DwModel.cueLeft(DwModel.HOLD, 1) > 0);
        eq("no cue for lift", false, DwModel.squeeze(DwModel.LIFT, 1));

        // levels
        eq("pct cap", DwModel.MAX_LEVEL, DwModel.pct(90, 1f, 200));
        eq("pct off", 0, DwModel.pct(40, 0f, 100));
        eq("pct at least 1 when on", 1, DwModel.pct(1, 0.1f, 100));
        eq("pct gain", 30, DwModel.pct(20, 1f, 150));
        eq("start first time", DwModel.kind(DwModel.LIFT).level, DwModel.startLevel(0, DwModel.LIFT));
        eq("motor: the last level and a step more", 43, DwModel.startLevel(40, DwModel.LIFT));
        eq("not motor: the last level", 40, DwModel.startLevel(40, DwModel.WAVE));
        // no drop between the phases: carried over by the felt strength, a little higher, never > +25 %
        // carried by felt strength (1.1.689) + habituation for motor kinds (1.1.687)
        eq("firm 40 → lift: felt × 1.05", Math.round(40 * DwModel.eq(DwModel.LIFT) / DwModel.eq(DwModel.FIRM) * 1.05f),
                DwModel.carry(40, DwModel.FIRM, DwModel.LIFT, 0, 0));
        eq("lift 40 → calm: felt, no habituation (sensory)", Math.round(40 * DwModel.eq(DwModel.CALM) / DwModel.eq(DwModel.LIFT)),
                DwModel.carry(40, DwModel.LIFT, DwModel.CALM, 0, 0));
        eq("wake 30 → firm: up", true, DwModel.carry(30, DwModel.WAKE, DwModel.FIRM, 0, 0) > 30);
        for (int f = 0; f < DwModel.KINDS; f++) for (int t2 = 0; t2 < DwModel.KINDS; t2++)
            eq("carry cap " + f + "→" + t2, true, DwModel.carry(80, f, t2, 0, 0) <= 99
                    && DwModel.carry(40, f, t2, 0, 0) <= 56);
        eq("start never below default", DwModel.kind(DwModel.WAVE).level,
                DwModel.startLevel(2, DwModel.WAVE));
        eq("step fine low", 11, DwModel.step(10, 1));
        eq("step coarse high", 53, DwModel.step(50, 1));
        eq("step floor", 0, DwModel.step(0, -1));
        eq("step cap", DwModel.MAX_LEVEL, DwModel.step(98, 1));

        // postpartum
        eq("pp unknown asks", true, DwModel.postpartumBlock(-1, false) != null);
        eq("pp 4 weeks blocked", true, DwModel.postpartumBlock(4, false) != null);
        eq("pp 6 weeks ok", null, DwModel.postpartumBlock(6, false));
        eq("pp C-section abs at 8 weeks", false, DwModel.absAllowedPostpartum(8, true));
        eq("pp C-section abs at 12 weeks", true, DwModel.absAllowedPostpartum(12, true));
        eq("pp vaginal abs at 6 weeks", true, DwModel.absAllowedPostpartum(6, false));

        // zones ↔ sliders
        eq("slider 1 = abs", DwModel.ABS, DwModel.zoneOfSlider(1));
        eq("slider 6 (Гръб) = left leg", DwModel.LEG_L, DwModel.zoneOfSlider(6));
        eq("slider 8 (Седалище) = right leg", DwModel.LEG_R, DwModel.zoneOfSlider(8));
        eq("slider 4 (Ръце) = left calf", DwModel.CALF_L, DwModel.zoneOfSlider(4));
        eq("slider 5 (Трапец) = right calf", DwModel.CALF_R, DwModel.zoneOfSlider(5));
        eq("slider 7 (Кръст) = none", -1, DwModel.zoneOfSlider(7));
        eq("slider 2 (Бедра) = none", -1, DwModel.zoneOfSlider(2));
        // the default bodytech map: C4 left leg, C2 right leg, C6 left calf, C3 right calf, C8 abdomen; C1 C5 C7 unused
        int[] want = {-2, -1, DwModel.LEG_R, DwModel.CALF_R, DwModel.LEG_L, -1, DwModel.CALF_L, -1, DwModel.ABS};
        for (int ch = 1; ch <= 8; ch++) eq("C" + ch + " zone", want[ch], DwModel.zoneOfSlider(BtSettings.DEFAULT_SLIDER[ch]));
        DwModel.Program lp = DwModel.byId("lift");
        eq("lift: both legs on", true, lp.zones[DwModel.LEG_L] && lp.zones[DwModel.LEG_R]);
        eq("lift: calves off, allowed", true, !lp.zones[DwModel.CALF_L] && lp.allowed[DwModel.CALF_R]);
        // owner, 1.1.684: the calves mostly rest — off by default in every program, allowed where they were
        for (DwModel.Program p : DwModel.PROGRAMS) eq(p.id + ": calves off by default", false, p.zones[DwModel.CALF_L] || p.zones[DwModel.CALF_R]);
        eq("drain: calves allowed", true, DwModel.byId("drain").allowed[DwModel.CALF_L] && DwModel.byId("drain").allowed[DwModel.CALF_R]);
        eq("drain: both legs on", true, DwModel.byId("drain").zones[DwModel.LEG_L] && DwModel.byId("drain").zones[DwModel.LEG_R]);
        eq("lift's name", "Лифтинг на седалището", DwModel.byId("lift").name);

        // one name per idea (owner, 1.1.686): a client sees distinct names; 40+ gets the 40+ form of «Стягане на тялото»
        for (int age : new int[]{-1, 30, 45}) {
            for (boolean fem : new boolean[]{true, false}) {
                java.util.List<DwModel.Program> l = DwModel.forClient(fem, age);
                java.util.Set<String> names = new java.util.HashSet<String>();
                for (DwModel.Program p : l) eq("distinct name " + p.name + " age " + age, true, names.add(p.name));
                if (fem) eq("women " + age + ": seven", 7, l.size());
                else eq("men " + age + ": one", 1, l.size());
            }
        }
        eq("30: shape", true, DwModel.forClient(true, 30).contains(DwModel.byId("shape")));
        eq("45: renew", true, DwModel.forClient(true, 45).contains(DwModel.byId("renew")));
        eq("45: no shape", false, DwModel.forClient(true, 45).contains(DwModel.byId("shape")));
        eq("guest: shape", true, DwModel.forClient(true, -1).contains(DwModel.byId("shape")));
        eq("forAge back", DwModel.byId("shape"), DwModel.forAge(DwModel.byId("renew"), 35));

        // active pause: never with a contraction (any kind, any zones, both shapes), legs first, never pelvic / steady
        int combos = 1 << DwModel.ZONES;
        for (int mask = 1; mask < combos; mask++) {
            boolean[] on = new boolean[DwModel.ZONES];
            for (int z = 0; z < DwModel.ZONES; z++) on[z] = (mask & (1 << z)) != 0;
            for (int kd = 0; kd < DwModel.KINDS; kd++) {
                for (boolean sm : new boolean[]{false, true}) {
                    double cyc = DwModel.cycle(kd, DwModel.turns(on), sm);
                    boolean bad = false;
                    for (double t = 0; t < 3 * cyc && !bad; t += 0.05) {
                        float tw = 0, work = 0;
                        int twTurns = 0;
                        boolean[] tt = new boolean[DwModel.TURNS];
                        for (int z = 0; z < DwModel.ZONES; z++) {
                            float p = DwModel.pauseFactor(kd, z, on, t, sm);
                            if (p > 0 && !tt[DwModel.turn(z)]) { tt[DwModel.turn(z)] = true; twTurns++; }
                            tw = Math.max(tw, p);
                            // a contraction within the margin on either side
                            for (double d = -0.95; d <= 0.95; d += 0.05) work = Math.max(work, DwModel.zoneFactor(kd, z, on, t + d, sm));
                        }
                        if (tw > 0 && (work > 0 || twTurns > 1)) bad = true;
                    }
                    if (bad) eq("pause clear of work: kind " + kd + " mask " + mask + (sm ? " smooth" : ""), 0, 1);
                }
            }
        }
        boolean[] legs = {false, true, true, false, false};
        eq("lift, legs: ≥ 10 s of twitches a round", true, DwModel.pauseSeconds(DwModel.LIFT, legs, true) >= 10);
        eq("firm, legs: twitches", true, DwModel.pauseSeconds(DwModel.FIRM, legs, true) > 0);
        eq("hold: none", 0.0, DwModel.pauseSeconds(DwModel.HOLD, legs, true));
        eq("pump (steady): none", 0.0, DwModel.pauseSeconds(DwModel.PUMP, legs, true));
        boolean[] absLegs = {true, true, true, false, false};
        boolean absTw = false;
        for (double t = 0; t < 60; t += 0.1) absTw |= DwModel.pauseFactor(DwModel.LIFT, DwModel.ABS, absLegs, t, true) > 0;
        eq("abdomen + legs: the legs twitch, not the abdomen", false, absTw);
        eq("pause burst 6 Hz", 166, DwModel.pauseBurst()[0] + DwModel.pauseBurst()[1]);
        eq("men: calves never", false, DwModel.byId("men").allowed[DwModel.CALF_L]);

        if (fails > 0) {
            System.out.println("DwModelTest: " + fails + " FAIL");
            System.exit(1);
        }
        System.out.println("DwModelTest OK");
    }
}
