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
        eq("8 programs", 8, DwModel.PROGRAMS.length);
        eq("mama female only", DwModel.SEX_FEMALE, DwModel.byId("mama").sex);
        eq("mama postpartum", true, DwModel.byId("mama").postpartum);

        // timeline
        int[] mins = {3, 4, 12};
        eq("phase at 0", "0/0", DwModel.phaseAt(mins, 0)[0] + "/" + DwModel.phaseAt(mins, 0)[1]);
        eq("phase at 3 min", "1/180", DwModel.phaseAt(mins, 180)[0] + "/" + DwModel.phaseAt(mins, 180)[1]);
        eq("phase past end", "-1/1140", DwModel.phaseAt(mins, 2000)[0] + "/" + DwModel.phaseAt(mins, 2000)[1]);

        // envelopes: steady ramps in, together goes 0 → 1 → 0, the wave climbs from the knee
        eq("steady ramp", 0.5f, DwModel.factor(DwModel.WAKE, 0, DwModel.kind(DwModel.WAKE).rampS / 2));
        eq("steady after ramp", 1f, DwModel.factor(DwModel.WAKE, 0, 60));
        DwModel.Kind lift = DwModel.kind(DwModel.LIFT);
        eq("lift starts at 0", 0f, DwModel.factor(DwModel.LIFT, 0, 0));
        eq("lift full mid-on", 1f, DwModel.factor(DwModel.LIFT, 0, lift.onS / 2));
        eq("lift off in pause", 0f, DwModel.factor(DwModel.LIFT, 0, lift.onS + 1));
        eq("lift all zones alike", DwModel.factor(DwModel.LIFT, 0, 3), DwModel.factor(DwModel.LIFT, 2, 3));
        float[] peakAt = new float[DwModel.ZONES];
        float[] best = new float[DwModel.ZONES];
        boolean overlap = false;
        for (double t = 0; t < DwModel.waveCycle(); t += 0.05) {
            int lit = 0;
            for (int z = 0; z < DwModel.ZONES; z++) {
                float f = DwModel.factor(DwModel.WAVE, z, t);
                if (f > best[z]) {
                    best[z] = f;
                    peakAt[z] = (float) t;
                }
                if (f > 0.5f) lit++;
            }
            if (lit >= 2) overlap = true;
        }
        eq("wave thighs first", true, peakAt[DwModel.THIGHS] < peakAt[DwModel.GLUTES]);
        eq("wave glutes before abs", true, peakAt[DwModel.GLUTES] < peakAt[DwModel.ABS]);
        eq("wave zones overlap (a sweep, not steps)", true, overlap);
        eq("wave rests at the end", 0f, DwModel.factor(DwModel.WAVE, DwModel.ABS, DwModel.waveCycle() - 0.1));
        for (int z = 0; z < DwModel.ZONES; z++) eq("wave zone " + z + " full", true, best[z] > 0.99f);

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
        eq("start a step lower", 34, DwModel.startLevel(40, DwModel.LIFT));
        eq("start never below default", DwModel.kind(DwModel.LIFT).level,
                DwModel.startLevel(DwModel.kind(DwModel.LIFT).level, DwModel.LIFT));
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
        eq("slider 8 = glutes", DwModel.GLUTES, DwModel.zoneOfSlider(8));
        eq("slider 2 = thighs", DwModel.THIGHS, DwModel.zoneOfSlider(2));
        eq("slider 5 = none", -1, DwModel.zoneOfSlider(5));

        if (fails > 0) {
            System.out.println("DwModelTest: " + fails + " FAIL");
            System.exit(1);
        }
        System.out.println("DwModelTest OK");
    }
}
