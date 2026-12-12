package com.isaigu.gymapp.wearable.scale;

import java.util.List;

/**
 * Offline test of the scale protocol and body composition against real captures published by the two MIT
 * projects (sacoma-lib: SACOMA Ultra, generation B; Fitman: iCOMON FG2305ULB, generation A) and their expected
 * Fitdays / WLA25 values. See docs/xems-scale.md.
 */
public final class ScaleSim {
    static int fails;
    static int checks;

    static byte[] hex(String s) {
        s = s.replace(" ", "");
        byte[] b = new byte[s.length() / 2];
        for (int i = 0; i < b.length; i++) {
            b[i] = (byte) Integer.parseInt(s.substring(2 * i, 2 * i + 2), 16);
        }
        return b;
    }

    static String hex(byte[] b) {
        StringBuilder s = new StringBuilder();
        for (byte x : b) {
            s.append(String.format("%02x", x & 0xFF));
        }
        return s.toString();
    }

    /** Fitman's test frames carry no check byte: append sum(type + payload) & 0x1F. */
    static byte[] seal(String h) {
        byte[] raw = hex(h);
        byte[] out = new byte[raw.length + 1];
        System.arraycopy(raw, 0, out, 0, raw.length);
        int s = 0;
        for (int i = 4; i < raw.length; i++) {
            s += raw[i] & 0xFF;
        }
        out[raw.length] = (byte) (s & 0x1F);
        return out;
    }

    static void eq(String what, double got, double want, double tol) {
        checks++;
        if (Double.isNaN(got) || Math.abs(got - want) > tol) {
            fails++;
            System.out.println("FAIL " + what + ": got " + got + " want " + want);
        }
    }

    static void eq(String what, String got, String want) {
        checks++;
        if (!got.equals(want)) {
            fails++;
            System.out.println("FAIL " + what + ":\n  got  " + got + "\n  want " + want);
        }
    }

    static void ok(String what, boolean c) {
        checks++;
        if (!c) {
            fails++;
            System.out.println("FAIL " + what);
        }
    }

    // ---------------------------------------------------------------- generation B (sacoma-lib)

    /** The vector's own check byte where it is right; sacoma's EXACT frame 0 was edited by hand without it. */
    static byte[] sealB(String h) {
        byte[] f = hex(h);
        int s = 0;
        for (int i = 3; i < 19; i++) {
            s += f[i] & 0xFF;
        }
        f[19] = (byte) (s & 0x1F);
        return f;
    }

    static ScaleProtocol.Reading a3(String f0, String f1) {
        ScaleProtocol.AssemblerB asm = new ScaleProtocol.AssemblerB();
        ok("frag0 waits", asm.add(sealB(f0)) == null);
        return ScaleProtocol.decodeB(asm.add(hex(f1)));
    }

    static void genB() {
        // decode: the two-fragment A3 result (different seq numbers on purpose)
        ScaleProtocol.Reading r = a3("01 1a 00 a3 19 00 fd 02 00 00 d3 0b 85 0b 4e 0a 74 0a f6 15",
                "01 1a 01 00 96 0a 0a 09 ec 09 2d 09 b6 00 00 00 00 00 00 14");
        ok("display A3 decoded", r != null && r.result);
        eq("display weight", r.weightKg, 64.77, 1e-9);
        double[] want = {21.1, 294.9, 289.4, 267.6, 280.6, 15.0, 257.0, 254.0, 234.9, 248.6};
        for (int i = 0; i < 10; i++) {
            eq("display z" + i, i < 5 ? r.z20[i] : r.z100[i - 5], want[i], 1e-9);
        }
        ScaleBody b = ScaleBody.of(r, true, 30, 165);
        eq("display bmi", b.bmi, 23.8, 1e-4);
        eq("display fat%", b.fatPct, 15.9, 1e-4);
        eq("display bone", b.boneKg, 3.7, 0.2);        // app display rounding (sacoma: 3.6 shown as 3.7)
        eq("display visceral", b.visceral, 3, 0);
        eq("display bmr", b.bmr, 1547, 1);
        eq("display body age", b.bodyAge, 28, 0);
        double[] segFat = {5.6, 0.4, 0.4, 1.8, 1.8};
        for (int i = 0; i < 5; i++) {
            eq("display segFat" + i, b.segFatKg[i], segFat[i], 0.05);
        }

        r = a3("02 1a 00 a3 19 00 fe 06 00 00 cf 0b 26 0a f9 09 f3 0a 7d 0a",
                "02 1a 01 00 8c 09 a6 09 9e 08 c2 09 55 00 00 00 00 00 00 0a");
        eq("exact weight", r.weightKg, 65.03, 1e-9);
        b = ScaleBody.of(r, true, 30, 165);
        eq("exact bmi", b.bmi, 23.9, 1e-4);
        eq("exact fat%", b.fatPct, 15.2, 1e-4);
        eq("exact muscle%", b.musclePct, 79.1, 1e-4);
        eq("exact skeletal%", b.skeletalPct, 47.8, 1e-4);
        eq("exact water%", b.waterPct, 62.1, 1e-4);
        eq("exact protein%", b.proteinPct, 17.0, 1e-4);
        eq("exact bone", b.boneKg, 3.7, 1e-4);
        eq("exact visceral", b.visceral, 2, 0);
        eq("exact bmr", b.bmr, 1560, 0);
        eq("exact body age", b.bodyAge, 28, 0);
        // sacoma order: left arm, right arm, left leg, right leg, trunk
        double[] fat = {0.3466890690242769, 0.3665922690242768, 1.7313771483345035, 1.7479206483345036,
                5.444233703420809};
        double[] mus = {3.164282732394943, 3.1561568323949434, 8.993348787350007, 9.011398887350007,
                24.001202669398396};
        int[] seg = {ScaleProtocol.LEFT_ARM, ScaleProtocol.RIGHT_ARM, ScaleProtocol.LEFT_LEG,
                ScaleProtocol.RIGHT_LEG, ScaleProtocol.TRUNK};
        for (int i = 0; i < 5; i++) {
            eq("exact segFat" + i, b.segFatKg[seg[i]], fat[i], 1e-4);
            eq("exact segMus" + i, b.segMuscleKg[seg[i]], mus[i], 1e-4);
        }

        // other profiles over the same impedances (sacoma PROFILES)
        double[] base = {20.7, 285.4, 280.9, 254.7, 268.5, 14.0, 247.0, 246.2, 224.2, 238.9};
        profile("tall_male", 82.0, base, 1.0, 180, 45, true, 25.3, 16.8, 4.6, 61.1, 77.7);
        profile("short_female", 55.0, base, 1.0, 158, 25, false, 22.0, 9.3, 3.3, 66.5, 84.6);
        profile("mid_female", 68.0, base, 1.18, 170, 55, false, 23.5, 17.9, 3.7, 60.1, 76.6);
        profile("tall_lean", 72.0, base, 1.18, 185, 35, true, 21.0, 10.4, 4.3, 65.7, 83.6);

        // encode: BA heartbeat and BB user list, byte for byte as captured
        List<byte[]> ba = ScaleProtocol.framesB(0, ScaleProtocol.syncB(0x6a2e4eaaL, 0x0605cf67L, 165, 64.90, true,
                30, true));
        eq("BA frame", hex(ba.get(0)), "001000ba6a2e4eaa00780605cf67a5995a9e0f08");
        eq("BB payload", hex(ScaleProtocol.usersB(0x0605cf67L, 165, 64.90, true, 30)), "bb010605cf67a5995a9e");
        // live weight + checksum gate
        ScaleProtocol.AssemblerB live = new ScaleProtocol.AssemblerB();
        ScaleProtocol.Reading w = ScaleProtocol.decodeB(live.add(hex("150700a2031900fae6000000000000000000001e")));
        ok("A2 decoded", w != null && !w.result && w.stable);
        eq("A2 weight", w.weightKg, 64.23, 1e-9);
        ok("bad checksum dropped", live.add(hex("150700a2031900fae6000000000000000000001f")) == null);
    }

    static void profile(String n, double w, double[] base, double k, int h, int age, boolean male, double bmi,
            double fat, double bone, double water, double muscle) {
        ScaleProtocol.Reading r = new ScaleProtocol.Reading();
        r.result = true;
        r.weightKg = w;
        for (int i = 0; i < 10; i++) {
            double z = Math.round(base[i] * k * 10) / 10.0;
            if (i < 5) {
                r.z20[i] = z;
            } else {
                r.z100[i - 5] = z;
            }
        }
        ScaleBody b = ScaleBody.of(r, male, age, h);
        eq(n + " bmi", b.bmi, bmi, 1e-4);
        eq(n + " fat%", b.fatPct, fat, 1e-4);
        eq(n + " bone", b.boneKg, bone, 1e-4);
        eq(n + " water%", b.waterPct, water, 1e-4);
        eq(n + " muscle%", b.musclePct, muscle, 1e-4);
    }

    // ---------------------------------------------------------------- generation A (Fitman)

    static void genA() {
        byte[] uid = hex("0a0b0c0d");
        eq("ack of hello", hex(ScaleProtocol.ackA(0, 3)), "00000300b0030013");
        eq("guest BE", hex(ScaleProtocol.guestA(1, 0x6AB11E59L, 120)),
                hex(hex("01 00 17 00 be 6a b1 1e 59 00 78 01 ac 17 70 98 13 88 13 88 2f 00 00 00 00 00 00 19")));
        eq("profile BF", hex(ScaleProtocol.profileA(2, 170, 72.50, true, 40, uid)),
                hex(seal("02 00 12 00 bf 01 01 aa 1c 52 a8 00 00 00 00 0f 0a 0b 0c 0d 01 01")));
        // the user record carries previous / target weight; ours sends the last weight for both
        byte[] user = ScaleProtocol.userA(3, 0x6AB11E59L, 120, 170, 72.50, true, 40, uid);
        ScaleProtocol.FrameA uf = ScaleProtocol.parseA(user);
        ok("user BE parses", uf != null && uf.type == 0xBE && uf.payload.length == 22);
        eq("BD", hex(ScaleProtocol.bdA(4)), "04000200bd0906");
        eq("BC", hex(ScaleProtocol.bcA(5, uid)),
                hex(seal("05 00 13 00 bc 01 00 00 00 04 62 00 00 04 62 ed de 0a 0b 0c 0d 19 15")));
        ok("hello parses", ScaleProtocol.parseA(hex("0a 00 1e 00 aa 93 79 1e 08 52 25 01 0a 00 00 00 00 00 00 00"
                + " 00 00 00 00 00 00 01 a0 01 01 00 00 ff ff 1f")).type == ScaleProtocol.A_HELLO);
        ok("bad check refused", ScaleProtocol.parseA(hex("04 00 03 00 a0 01 00 02")) == null);
        eq("handshake size", ScaleProtocol.handshakeA(1, 0, 0, 170, 72.5, true, 40, uid).size(), 5, 0);

        ScaleProtocol.FrameA f = ScaleProtocol.parseA(seal("11 00 26 00 a7 6a b1 1e b6 25 61 1b 34 00 0a 01"
                + " ac 0d 48 0d 28 0a f6 09 1e 00 80 0c 1c 0c 2e 09 fc 08 14 0a 0b 0c 0d 01 00 b9"));
        ScaleProtocol.Reading r = ScaleProtocol.decodeA(f);
        ok("A7 decoded", r != null && r.result && !r.stored && !r.hasTrunk());
        eq("A7 weight", r.weightKg, 72.5, 1e-9);
        eq("A7 fat", r.scaleFatPct, 18.5, 1e-9);
        eq("A7 time", r.scaleTime, 0x6AB11EB6L, 0);
        eq("A7 LA z20", r.z20[ScaleProtocol.LEFT_ARM], 350.0, 1e-9);
        eq("A7 RA z20", r.z20[ScaleProtocol.RIGHT_ARM], 340.0, 1e-9);
        eq("A7 RL z20", r.z20[ScaleProtocol.RIGHT_LEG], 260.0, 1e-9);
        eq("A7 LL z20", r.z20[ScaleProtocol.LEFT_LEG], 255.0, 1e-9);
        eq("A7 LA z100", r.z100[ScaleProtocol.LEFT_ARM], 320.0, 1e-9);
        eq("A7 LL z100", r.z100[ScaleProtocol.LEFT_LEG], 230.0, 1e-9);
        ScaleProtocol.Reading st = ScaleProtocol.decodeA(ScaleProtocol.parseA(seal("5e 00 26 00 a5 6a b1 24 0a 25"
                + " 61 1b 34 00 0a 01 ac 0d 48 0d 28 0a f6 09 1e 00 80 0c 1c 0c 2e 09 fc 08 14 00 00 00 00 01 01 b9")));
        ok("A5 stored", st != null && st.stored);

        // Fitman's formulas (Fitdays within rounding) for the same person: male, 40, 170 cm
        ScaleBody b = ScaleBody.of(r, true, 40, 170);
        ok("A body from the scale's fat", b != null && b.fatFromScale);
        eq("A fat kg", b.fatKg, 13.4, 1e-4);
        eq("A lean", b.leanKg, 59.1, 1e-4);
        eq("A water%", b.waterPct, 59.8, 1e-4);
        eq("A muscle kg", b.muscleKg, 55.1, 1e-4);
        eq("A bone", b.boneKg, 4.0, 1e-4);
        eq("A bmr", b.bmr, 1646, 0);
        eq("A visceral", b.visceral, 4, 0);
        eq("A subcut", b.subcutPct, 13.3, 1e-4);
        eq("A body age", b.bodyAge, 38, 0);
        eq("A LA fat", b.segFatKg[ScaleProtocol.LEFT_ARM], 0.81, 0.005);
        eq("A RA fat", b.segFatKg[ScaleProtocol.RIGHT_ARM], 0.79, 0.005);
        eq("A LL fat", b.segFatKg[ScaleProtocol.LEFT_LEG], 2.25, 0.005);
        eq("A RL fat", b.segFatKg[ScaleProtocol.RIGHT_LEG], 2.26, 0.005);
        eq("A LA muscle", b.segMuscleKg[ScaleProtocol.LEFT_ARM], 3.15, 0.005);
        eq("A RA muscle", b.segMuscleKg[ScaleProtocol.RIGHT_ARM], 3.18, 0.005);
        eq("A LL muscle", b.segMuscleKg[ScaleProtocol.LEFT_LEG], 9.74, 0.005);
        eq("A RL muscle", b.segMuscleKg[ScaleProtocol.RIGHT_LEG], 9.74, 0.005);
        eq("A trunk fat", b.segFatKg[ScaleProtocol.TRUNK], 7.73, 0.005);
        eq("A trunk muscle", b.segMuscleKg[ScaleProtocol.TRUNK], 25.78, 0.005);

        // live weight on FFB2 (12 bytes, bit 0 of byte 7 = weight bit 16)
        eq("A live", ScaleProtocol.liveWeightA(hex("000000000000000125610000")), 75.105, 1e-9);
    }

    static void misc() {
        ok("uid stable", hex(ScaleProtocol.uidBytes(42)).equals(hex(ScaleProtocol.uidBytes(42))));
        ok("uid differs", !hex(ScaleProtocol.uidBytes(42)).equals(hex(ScaleProtocol.uidBytes(43))));
        ok("uid never guest", !hex(ScaleProtocol.uidBytes(0)).equals("00000000"));
        ok("name P1", ScaleLink.looksLikeScale("Lescale P1"));
        ok("name band no", !ScaleLink.looksLikeScale("Xiaomi Smart Band 10"));
        ok("adv FFB0", ScaleLink.advertisesFfb0(hex("020106 0303b0ff 0509503120 00")));
        ok("adv other", !ScaleLink.advertisesFfb0(hex("020106 03030d18")));
        eq("adv name", String.valueOf(ScaleLink.advName(hex("020106 0509503131 00"))), "P11");
        ok("gate: no trunk, no scale fat", ScaleBody.of(noFat(), true, 30, 170) == null);
    }

    static ScaleProtocol.Reading noFat() {
        ScaleProtocol.Reading r = new ScaleProtocol.Reading();
        r.result = true;
        r.weightKg = 70;
        for (int i = 1; i < 5; i++) {
            r.z20[i] = 300;
            r.z100[i] = 280;
        }
        return r;
    }

    /** A stored measurement with limb impedances (LA, RA, LL, RL) and the A-generation segments. */
    static org.json.JSONObject meas(long t, double[] z20, double[] z100) throws Exception {
        ScaleProtocol.Reading r = new ScaleProtocol.Reading();
        r.result = true;
        r.weightKg = 72.5;
        r.scaleFatPct = 18.5;
        for (int i = 1; i < 5; i++) {
            r.z20[i] = z20[i - 1];
            r.z100[i] = z100[i - 1];
        }
        return ScaleStore.toJson(r, ScaleBody.of(r, true, 40, 170), t);
    }

    static void insight() throws Exception {
        long day = 24L * 3600 * 1000;
        double[] z20 = {350, 340, 255, 260};
        double[] z100 = {320, 310, 230, 235};
        org.json.JSONArray h = new org.json.JSONArray();
        h.put(meas(0, z20, z100));
        ScaleInsight.Readiness r0 = ScaleInsight.readiness(h, 0);
        ok("first: no baseline", !r0.known() && r0.factor == 1.0);
        // one earlier weigh-in is one contact: even a swollen-looking reading gives no verdict yet (audit F12)
        org.json.JSONArray one = new org.json.JSONArray();
        one.put(meas(0, z20, z100));
        one.put(meas(4 * day, new double[] {350, 340, 244, 249}, new double[] {320, 310, 229, 234}));
        ScaleInsight.Readiness r1b = ScaleInsight.readiness(one, 1);
        ok("one baseline: no verdict yet", !r1b.known() && r1b.factor == 1.0 && r1b.base == 1);
        h.put(meas(4 * day, z20, z100));
        h.put(meas(8 * day, new double[] {351, 339, 256, 259}, new double[] {321, 309, 231, 234}));
        ScaleInsight.Readiness same = ScaleInsight.readiness(h, 2);
        ok("as usual: full strength", same.known() && same.factor == 1.0 && same.score >= 95);
        eq("baseline count", same.base, 2, 0);
        // day 2 after a hard session: the legs swell — Z20 falls more than Z100, ρ rises ≈ +1.6 %
        h.put(meas(10 * day, new double[] {350, 340, 249, 254}, new double[] {320, 310, 228, 233}));
        ScaleInsight.Readiness sw = ScaleInsight.readiness(h, 3);
        ok("swollen legs: −15 %", sw.factor == 0.85);
        ok("worst is a leg", sw.worst == ScaleProtocol.LEFT_LEG || sw.worst == ScaleProtocol.RIGHT_LEG);
        ok("score drops", sw.score < 80 && sw.score > 40);
        h.put(meas(11 * day, new double[] {350, 340, 244, 249}, new double[] {320, 310, 229, 234}));
        ok("strong swelling: −30 %", ScaleInsight.readiness(h, 4).factor == 0.7);
        // drier: every impedance up ~6 %, ratio unchanged
        org.json.JSONArray d = new org.json.JSONArray();
        d.put(meas(0, z20, z100));
        d.put(meas(day * 5, z20, z100));
        d.put(meas(day * 9, new double[] {371, 360, 270, 276}, new double[] {339, 329, 244, 249}));
        ScaleInsight.Readiness dr = ScaleInsight.readiness(d, 2);
        ok("drier: −15 %", dr.factor == 0.85 && dr.dry > 5);
        // a measurement 2 h later does not count as its own baseline
        org.json.JSONArray q = new org.json.JSONArray();
        q.put(meas(0, z20, z100));
        q.put(meas(2 * 3600 * 1000L, z20, z100));
        ok("baseline ignores the same morning", !ScaleInsight.readiness(q, 1).known());
        // evening (+10 h) against morning baselines: the day's fluid in the legs is not a recovery verdict
        long eve = 10L * 3600 * 1000;
        org.json.JSONArray ev = new org.json.JSONArray();
        ev.put(meas(0, z20, z100));
        ev.put(meas(4 * day, z20, z100));
        ev.put(meas(8 * day + eve, new double[] {350, 340, 249, 254}, new double[] {320, 310, 228, 233}));
        ScaleInsight.Readiness re = ScaleInsight.readiness(ev, 2);
        ok("other time of day: wider thresholds, +1.6 % is no cut", re.known() && !re.sameTime && re.factor == 1.0);
        // the same evening reading against evening baselines is a verdict again
        org.json.JSONArray ev2 = new org.json.JSONArray();
        ev2.put(meas(eve, z20, z100));
        ev2.put(meas(4 * day + eve, z20, z100));
        ev2.put(meas(8 * day + eve, new double[] {350, 340, 249, 254}, new double[] {320, 310, 228, 233}));
        ok("same time of day: −15 %", ScaleInsight.readiness(ev2, 2).sameTime
                && ScaleInsight.readiness(ev2, 2).factor == 0.85);
        // 2.5 % lighter than the week's weigh-ins, impedances as usual → water lost, −15 %
        org.json.JSONArray wl = new org.json.JSONArray();
        wl.put(meas(0, z20, z100));
        wl.put(meas(3 * day, z20, z100));
        org.json.JSONObject light = meas(5 * day, z20, z100);
        light.put("w", 72.5 * 0.975);
        wl.put(light);
        ScaleInsight.Readiness rw = ScaleInsight.readiness(wl, 2);
        ok("weight −2.5 % in a week: water, −15 %", rw.factor == 0.85 && rw.water && rw.weight < -2);

        // % of normal: muscle and fat by segment, in a plausible band
        double[][] n = ScaleInsight.ofNormal(h.optJSONObject(0), true, 40, 170);
        for (int i = 0; i < 5; i++) {
            ok("muscle % of normal " + i + " = " + Math.round(n[0][i]), n[0][i] > 60 && n[0][i] < 160);
            ok("fat % of normal " + i + " = " + Math.round(n[1][i]), n[1][i] > 40 && n[1][i] < 250);
        }
        // fat per channel: averages near the whole body, glutes between trunk and legs
        double[] cf = ScaleInsight.channelFat(h.optJSONObject(0));
        ok("10 channels", cf != null && cf.length == 10);
        eq("arms channel ≠ trunk", Math.signum(cf[4] - cf[1]) != 0 ? 1 : 0, 1, 0);
        ok("glutes between", cf[8] >= Math.min(cf[1], cf[2]) - 1e-9 && cf[8] <= Math.max(cf[1], cf[2]) + 1e-9);
        double mean = 0;
        for (double v : cf) {
            mean += v;
        }
        eq("channel fat near the whole body", mean / 10, 18.5, 3.0);
        eq("asymmetry", ScaleInsight.asymmetry(new org.json.JSONArray("[0, 3.2, 3.0, 9, 9]"), 1, 2), 6.45, 0.01);
    }

    static org.json.JSONObject comp(double w, double fat, double skelPct) throws Exception {
        org.json.JSONObject o = new org.json.JSONObject();
        o.put("w", w);
        o.put("fat", fat);
        o.put("fatKg", w * fat / 100);
        o.put("lean", w - w * fat / 100);
        o.put("skel", skelPct);
        o.put("pa", 40);
        // limbs ≈ 45 % of the lean in muscle, split like the WLA25 regressions (arms 0.06 / legs 0.17 of lean)
        double lean = w - w * fat / 100;
        o.put("segMus", new org.json.JSONArray(new double[] {lean * 0.44, lean * 0.06, lean * 0.06, lean * 0.17,
                lean * 0.17}));
        return o;
    }

    static void bodyType() throws Exception {
        // muscular man, 180 cm, 90 kg, 14 % fat: BMI 27.8 "overweight" elsewhere — here athletic
        ScaleInsight.Body m = ScaleInsight.body(comp(90, 14, 50), true, 180);
        ok("muscular man = athletic", m.type == ScaleInsight.T_ATHLETIC);
        // lean woman, 165 cm, 54 kg, 19 %: not "in deficit"
        ScaleInsight.Body lw = ScaleInsight.body(comp(54, 19, 40), false, 165);
        ok("lean woman = balanced/athletic", lw.type == ScaleInsight.T_BALANCED || lw.type == ScaleInsight.T_ATHLETIC);
        // heavy woman, 165 cm, 88 kg, 41 %: obese, not "normal"
        ScaleInsight.Body hw = ScaleInsight.body(comp(88, 41, 30), false, 165);
        ok("heavy woman = obese", hw.fatCls == 3);
        // very lean (below essential fat)
        ok("very lean", ScaleInsight.body(comp(60, 12, 42), false, 165).type == ScaleInsight.T_VERY_LEAN);
        // body age = the age at which people usually have this body (1.1.642): years from the ageing rates
        double young = ScaleInsight.body(comp(75, 14, 50), true, 175).physicalAge;
        double older = ScaleInsight.body(comp(75, 26, 41), true, 175).physicalAge;
        ok("physical age: fitter body younger (" + Math.round(young) + " < " + Math.round(older) + ")",
                young + 8 < older);
        ok("physical age within 15 y", young >= 25 - 1e-9 && older <= 55 + 1e-9);
        eq("medians → passport", ScaleInsight.physicalAge(8.7, 8.0, true, 45), 45, 1e-9);
        eq("woman medians → passport", ScaleInsight.physicalAge(6.65, 10.5, false, 50), 50, 0.01);
        ok("no passport → no physical age", Double.isNaN(ScaleInsight.physicalAge(8.7, 8.0, true, 0)));
        // the owner's complaint: the same body must not just follow the passport
        double b25 = ScaleInsight.physicalAge(8.7, 8.0, true, 25), b65 = ScaleInsight.physicalAge(8.7, 8.0, true, 65);
        System.out.println("  body typical of 45: at passport 25 → " + r1(b25) + ", at 65 → " + r1(b65));
        ok("a 45-body at 25 reads clearly older (" + r1(b25) + ")", b25 > 35);
        ok("a 45-body at 65 reads younger (" + r1(b65) + ")", b65 < 64);  // fat plateaus after 55: 8.0 is near the 65-median
        eq("fat part of a 45-median at 25 ≈ 45", ScaleInsight.fatAge(8.0, true, 25), 45, 2.5);
        // fat matters: obesity at 35 (FMI 13), median muscle → many years, not +2
        double ob = ScaleInsight.physicalAge(9.1, 13, true, 35);
        System.out.println("  man 35, FMI 13, median muscle → " + r1(ob));
        ok("obese 35 → 44+ (" + r1(ob) + ")", ob >= 44);
        double lean35 = ScaleInsight.physicalAge(9.1, 4.0, true, 35);
        ok("lean 35 → younger (" + r1(lean35) + ")", lean35 < 31);
        ok("weak muscle → older", ScaleInsight.physicalAge(7.8, 6.8, true, 35) > 39);
        ok("never under 18", ScaleInsight.physicalAge(12, 2, true, 20) >= 18);
        ok("monotone in fat", ScaleInsight.physicalAge(9.1, 7, true, 40) < ScaleInsight.physicalAge(9.1, 8, true, 40));
        ok("monotone in muscle", ScaleInsight.physicalAge(9.5, 7, true, 40) < ScaleInsight.physicalAge(9.0, 7, true, 40));
        ok("older passport, fat past the plateau still counts",
                ScaleInsight.physicalAge(8.5, 12, true, 65) > ScaleInsight.physicalAge(8.5, 8.5, true, 65) + 4);
        // the noise of one step-on (ALMI ±0.12, FMI ±0.25) — the stored age is from the smoothed values and held
        double d = Math.abs(ScaleInsight.physicalAge(6.66, 9.95, false, 40) - ScaleInsight.physicalAge(6.54, 9.7, false, 40));
        ok("step-on noise < 2 y (" + r1(d) + ")", d < 2);
        // the heart: median resting HR for sex + age changes nothing; 10 bpm lower ≈ 1 SD → younger
        eq("median heart = body alone", ScaleInsight.physicalAge(8.7, 8.0, 68, true, 45), 45, 0.05);
        double fitHeart = ScaleInsight.physicalAge(8.7, 8.0, 58, true, 45);
        ok("pulse 58 at 45 → younger (" + r1(fitHeart) + ")", fitHeart < 44.5 && fitHeart > 42);
        ok("pulse 85 → older", ScaleInsight.physicalAge(8.7, 8.0, 85, true, 45) > 46);
        ok("woman's norm is higher (74 at 30 = median)",
                Math.abs(ScaleInsight.physicalAge(6.85, 8.1, 74, false, 30) - ScaleInsight.physicalAge(6.85, 8.1, false, 30)) < 0.3);
        ok("implausible pulse ignored", ScaleInsight.physicalAge(8.7, 8.0, 150, true, 45) == 45);
        // resting HR records: one per half hour, the median of the last five
        try {
            org.json.JSONArray hr = new org.json.JSONArray();
            long t0 = 1_700_000_000_000L;
            hr = RestHrStore.add(hr, t0, 80);
            hr = RestHrStore.add(hr, t0 + 600000L, 70);          // same half hour → replaces
            eq("same half hour replaces", hr.length(), 1, 0);
            int[] v = {64, 90, 66, 65};
            for (int i = 0; i < v.length; i++) {
                hr = RestHrStore.add(hr, t0 + (i + 1) * 86400000L, v[i]);
            }
            eq("typical = median (one high day does not move it)", RestHrStore.typical(hr, t0 + 5 * 86400000L), 66, 0);
            ok("old measurements expire", Double.isNaN(RestHrStore.typical(hr, t0 + 200 * 86400000L)));
        } catch (org.json.JSONException ex) {
            ok("rest HR store: " + ex, false);
        }
    }

    /** The owner's own Fitdays report (Lescale P1, 02.10.2026, male, 31, 175 cm): our chain from its body fat. */
    static ScaleProtocol.Reading reading(double w, double sfat, double[] z20, double[] z100) {
        ScaleProtocol.Reading r = new ScaleProtocol.Reading();
        r.result = true;
        r.weightKg = w;
        r.scaleFatPct = sfat;
        for (int i = 0; i < 5; i++) {
            r.z20[i] = z20[i];
            r.z100[i] = z100[i];
        }
        return r;
    }

    /** XEMS model: sex-aware fat, calibration on the owner, steadiness. */
    static void model() {
        double[] z20 = {17.3, 252.0, 234.0, 221.0, 232.0}, z100 = {15.7, 215.5, 199.5, 190.0, 200.0};
        ScaleProtocol.Reading owner = reading(81.4, Double.NaN, z20, z100);
        double wla = ScaleBody.of(owner, true, 31, 175).fatPct;
        double sun = 100 * (81.4 - ScaleModel.ffmSun(true, 175, 81.4, ScaleModel.r50(z20, z100))) / 81.4;
        System.out.println("  owner: WLA25 " + wla + " %, Sun 2003 " + Math.round(sun * 10) / 10.0 + " %, R50 "
                + Math.round(ScaleModel.r50(z20, z100)));
        eq("model calibrated: Sun(man) = WLA25 on the owner", sun, wla, 0.15);
        ScaleBody ob = ScaleModel.body(owner, true, 40, 175, ScaleModel.fatPct(owner, true, 40, 175));
        System.out.println("  owner model: water " + ob.waterPct + " % · skeletal " + ob.skeletalPct + " % · protein "
                + ob.proteinPct + " % · muscle " + ob.muscleKg + " · visceral " + ob.visceral);
        eq("owner water ≈ Fitdays 60.8 %", ob.waterPct, 60.8, 0.6);
        eq("owner protein ≈ Fitdays 16.6 %", ob.proteinPct, 16.6, 0.3);
        ok("owner skeletal muscle plausible (40–50 %)", ob.skeletalPct > 40 && ob.skeletalPct < 50);

        // the same impedances on a woman read more fat than on a man — WLA25 alone gives both the same
        double[] fz20 = {24, 385, 380, 335, 330}, fz100 = {21, 335, 330, 292, 288};
        ScaleProtocol.Reading wr = reading(53.3, Double.NaN, fz20, fz100);
        double wW = ScaleBody.of(wr, false, 38, 168).fatPct, wM = ScaleBody.of(wr, true, 38, 168).fatPct;
        double mF = ScaleModel.fatPct(wr, false, 38, 168), mM = ScaleModel.fatPct(wr, true, 38, 168);
        System.out.println("  lean woman 168/53.3: WLA25 " + wW + " % (as a man " + wM + " %) · model " + r1(mF)
                + " % (as a man " + r1(mM) + " %)");
        eq("WLA25 has no sex term (the bias)", wW, wM, 0.01);
        ok("model: a woman reads more fat than a man at the same impedances", mF > mM + 3);
        ok("model: lean woman 168/53.3 in the female range (16–30 %)", mF > 16 && mF < 30);

        // steadiness: the same body, impedance noise ±4 % between steps → the shown fat moves far less
        java.util.Random rnd = new java.util.Random(7);
        ScaleModel.State st = new ScaleModel.State();
        double minRaw = 99, maxRaw = 0, minS = 99, maxS = 0;
        long t = 1790000000000L;
        for (int k = 0; k < 20; k++) {
            double f = 1 + (rnd.nextDouble() - 0.5) * 0.08;
            double[] a = new double[5], b = new double[5];
            for (int i = 0; i < 5; i++) {
                a[i] = z20[i] * f;
                b[i] = z100[i] * f;
            }
            double w = 81.4 + (rnd.nextDouble() - 0.5) * 0.6;
            ScaleProtocol.Reading rr = reading(w, Double.NaN, a, b);
            double raw = ScaleModel.fatPct(rr, true, 40, 175);
            double lean = ScaleModel.step(st, t, w, w * (1 - raw / 100));
            double shown = 100 * (1 - lean / w);
            if (k >= 3) {
                minRaw = Math.min(minRaw, raw);
                maxRaw = Math.max(maxRaw, raw);
                minS = Math.min(minS, shown);
                maxS = Math.max(maxS, shown);
            }
            t += k % 2 == 0 ? 60000 : 86400000L * 2;
        }
        System.out.println("  20 steps, ±4 % impedance noise: raw fat " + r1(minRaw) + "…" + r1(maxRaw) + " %, shown "
                + r1(minS) + "…" + r1(maxS) + " %");
        ok("smoothed spread ≤ 1/3 of the raw one", (maxS - minS) <= (maxRaw - minRaw) / 3);
        ok("smoothed spread ≤ 1.5 points", maxS - minS <= 1.5);

        // two steps a minute apart → their average
        ScaleModel.State s2 = new ScaleModel.State();
        ScaleModel.step(s2, t, 80, 64);
        // 2 kg of lean in a minute is not a body: the reading is cut to the allowance (0.5 pt of the weight), the filter takes half
        eq("two steps a minute apart: a 2 kg jump is cut to the physiological limit", ScaleModel.step(s2, t + 60000, 80, 66), 64.2, 0.05);
        // a day later the limit is 0.72 kg: even a 3 kg lean "change" moves the shown value <= 0.5*0.72
        ScaleModel.State s6 = new ScaleModel.State();
        ScaleModel.step(s6, t, 80, 64);
        ok("a day later, 3 kg lean off: shown moves <= 0.4 kg", Math.abs(ScaleModel.step(s6, t + 86400000L, 80, 61) - 64) <= 0.4);
        // a real change: 4 kg of fat off over 8 weeks (lean flat) → shown follows the weight
        ScaleModel.State s3 = new ScaleModel.State();
        double l = 0;
        for (int d = 0; d <= 56; d += 4) {
            double w = 84 - 4.0 * d / 56;
            l = ScaleModel.step(s3, t + d * 86400000L, w, 66);
        }
        eq("8 weeks −4 kg fat: lean stays", l, 66, 1.0);
        ok("8 weeks −4 kg fat: shown fat within 1 point of real (" + r1(100 * (1 - l / 80)) + " vs 17.5)", Math.abs(100 * (1 - l / 80) - 17.5) <= 1.0);
        // a weight the client cannot reach → restart, not a blend
        ScaleModel.State s4 = new ScaleModel.State();
        ScaleModel.step(s4, t, 53, 42);
        eq("someone else's 81 kg on the profile: no blend", ScaleModel.step(s4, t + 60000, 81.6, 67), 67, 0.01);
        // a big day-to-day hydration swing (+1.5 kg drink) goes mostly to lean, not fat
        ScaleModel.State s5 = new ScaleModel.State();
        ScaleModel.step(s5, t, 80, 66);
        double l5 = ScaleModel.step(s5, t + 3600000, 81.5, 67.1);
        ok("+1.5 kg within an hour: fat up < 0.8 kg (" + r1(81.5 - l5 - 14) + ")", 81.5 - l5 - 14 < 0.8);

        // the same woman stepping on 6 times in 2 hours (±4 % impedance, ±0.8 kg drink / food): physical age
        // per step-on (v2: the step's own limbs) vs the held trait (v3)
        try {
            java.util.Random rw = new java.util.Random(11);
            ScaleModel.State sw = new ScaleModel.State();
            double oldLo = 99, oldHi = 0, newLo = 99, newHi = 0, oldFat = 0;
            for (int i = 0; i < 6; i++) {
                double[] a = new double[5], b = new double[5];
                for (int k = 0; k < 5; k++) {
                    double f = 1 + 0.04 * rw.nextGaussian();
                    a[k] = z20[k] * 1.5 * f;
                    b[k] = z100[k] * 1.5 * f * (1 + 0.01 * rw.nextGaussian());
                }
                ScaleProtocol.Reading rr = reading(61 + 0.8 * rw.nextGaussian(), Double.NaN, a, b);
                org.json.JSONObject e = ScaleModel.entry(rr, false, 40, 168, t + i * 1200000L, sw);
                double h2 = 1.68 * 1.68;
                org.json.JSONArray sm = e.getJSONArray("segMus");
                double almiRaw = (sm.getDouble(1) + sm.getDouble(2) + sm.getDouble(3) + sm.getDouble(4)) / h2;
                double old = ScaleInsight.physicalAge(almiRaw, e.getDouble("fatKg") / h2, false, 40);
                double now = ScaleInsight.body(e, false, 168).physicalAge;
                oldLo = Math.min(oldLo, old); oldHi = Math.max(oldHi, old); oldFat = e.getDouble("fat"); oldFat = e.getDouble("fat"); oldFat = e.getDouble("fat");
                newLo = Math.min(newLo, now); newHi = Math.max(newHi, now);
            }
            System.out.println("  woman (" + r1(oldFat) + " % fat), 6 step-ons in 2 h: physical age per step " + r1(oldLo) + "…" + r1(oldHi)
                    + ", held " + r1(newLo) + "…" + r1(newHi));
            ok("physical age the same within 2 hours", newHi - newLo < 0.01);
        } catch (org.json.JSONException ex) {
            ok("held age: " + ex, false);
        }

        // a real change still shows: weeks later, much more fat → the held age moves; the same day it would not
        {
            ScaleModel.State sh = new ScaleModel.State();
            sh.ash = 0.45; sh.asv = ScaleModel.RA; sh.age = 40; sh.ageT = t; sh.lean = 40; sh.t = t;
            ScaleBody hb = ScaleBody.withFat(owner, false, 40, 168, 30);
            hb.leanKg = 40; hb.fatKg = 38;
            for (int k = 0; k < 5; k++) hb.segMuscleKg[k] = k == 0 ? 20 : 4.5;
            ScaleModel.trait(sh, hb, t + 3600000L, 0.04, false, 40, 168, Double.NaN);
            eq("an hour later: held", sh.age, 40, 1e-9);
            ScaleModel.trait(sh, hb, t + 28 * 86400000L, 28, false, 40, 168, Double.NaN);
            ok("four weeks later: moved (" + sh.age + ")", sh.age >= 42);
        }

        // rebuild: stored v1 history → v2, smoothed, with the passport age
        try {
            org.json.JSONArray h = new org.json.JSONArray();
            h.put(ScaleStore.toJson(owner, ScaleBody.of(owner, true, 40, 175), t));
            h.put(ScaleStore.toJson(owner, ScaleBody.of(owner, true, 40, 175), t + 60000));
            ok("v1 history is stale", ScaleModel.stale(h, true, 40, 175));
            org.json.JSONArray v2 = ScaleModel.rebuild(h, true, 40, 175);
            ok("rebuilt is current", !ScaleModel.stale(v2, true, 40, 175));
            ok("sex change → stale", ScaleModel.stale(v2, false, 40, 175));
            eq("rebuilt fat = model", v2.getJSONObject(1).getDouble("fat"), ScaleModel.fatPct(owner, true, 40, 175),
                    0.11);
            ScaleInsight.Body pb = ScaleInsight.body(v2.getJSONObject(1), true, 175);
            System.out.println("  owner physical age " + Math.round(pb.physicalAge) + " (passport 40)");
            ok("physical age within 15 y of the passport", Math.abs(pb.physicalAge - 40) <= 15.001);
            org.json.JSONObject e = v2.getJSONObject(1);
            java.util.List<ScaleDetail.Row> rows = ScaleDetail.rows(e, true, 40, 175);
            StringBuilder sb = new StringBuilder("  detail:");
            for (ScaleDetail.Row r : rows) {
                sb.append(" ").append(r.bg).append(" ").append(r.value()).append(r.unit)
                        .append(r.status >= 0 ? " [" + ScaleDetail.statusBg(r.status) + "]" : "").append(";");
            }
            System.out.println(sb);
            ok("detail has the apps' values (≥ 19 rows)", rows.size() >= 19);
            ScaleDetail.Zone[] zs = ScaleDetail.zones(e, true, 40, 175);
            StringBuilder zb = new StringBuilder("  zones fat % of own standard (Fitdays BMI-22: 168 95 92 133 132):");
            for (int i = 0; i < 5; i++) {
                zb.append(" ").append(Math.round(zs[i].fatPct)).append(" ×").append(r1(zs[i].fatShare));
            }
            System.out.println(zb + " · band " + Math.round(zs[0].fatLo) + "–" + Math.round(zs[0].fatHi));
            ok("owner at normal fat: trunk not 'high' against his own body (Fitdays 168 %)",
                    zs[ScaleProtocol.TRUNK].fatStatus == ScaleDetail.S_STD && zs[ScaleProtocol.TRUNK].fatPct < 120);
            ok("zone band from Gallagher: 100 % inside, top > 130 %", zs[0].fatLo < 100 && zs[0].fatHi > 130);
            ScaleDetail.Control c = ScaleDetail.control(e, true, 40, 175);
            System.out.println("  control: healthy " + r1(c.target) + " kg · total " + r1(c.total) + " · fat "
                    + r1(c.fat) + " · muscle " + r1(c.muscle) + " (Fitdays 77.7 / −3.7 by BMI 22)");
            ok("athletic owner: healthy weight above the BMI-22 one", c.target > 77.7);
            eq("muscle control 0 for an athletic man", c.muscle, 0, 0.001);
            java.util.List<ScaleDetail.Metric> ms = ScaleDetail.metrics(e, true, 40, 175, true);
            StringBuilder nk = new StringBuilder("  vendor extras:");
            java.util.Set<String> keys = new java.util.HashSet<String>();
            for (ScaleDetail.Metric x : ms) {
                keys.add(x.key);
                if (java.util.Arrays.asList("ecw", "bal", "dci", "obes", "score").contains(x.key)) {
                    nk.append(" ").append(x.key).append(" ").append(x.text()).append(x.unit).append(" (")
                            .append(x.subBg).append(") [").append(ScaleDetail.statusBg(x.status)).append("];");
                }
            }
            System.out.println(nk);
            ok("analysis: 20 tiles in 4 groups (+ ECW, ICW, balance, daily kcal, weight vs standard, score)", ms.size() == 20
                    && keys.containsAll(java.util.Arrays.asList("ecw", "bal", "dci", "obes", "score")));
            double ecw = ScaleDetail.ecwPct(e);
            ok("ECW/TBW of a healthy reading inside 34–41 %", ecw > 34 && ecw < 41);
            org.json.JSONObject sw = new org.json.JSONObject(e.toString());
            org.json.JSONArray z1 = sw.getJSONArray("z100");
            for (int i = 1; i < 5; i++) {
                z1.put(i, z1.getDouble(i) * 1.04);   // swelling: ρ up 4 %
            }
            ok("ECW rises with ρ (swelling)", ScaleDetail.ecwPct(sw) > ecw + 0.8);
            sw.put("f1", 1);
            ok("ECW only from two real frequencies", Double.isNaN(ScaleDetail.ecwPct(sw)));
            for (ScaleDetail.Metric x : ms) {
                if (x.key.equals("obes")) {
                    System.out.println("  obes " + Math.round(x.value) + " % · " + x.subBg);
                    ok("athletic owner: weight ≈ his own standard (85–115 %), normal, bar agrees", x.value > 85
                            && x.value < 115 && x.status == ScaleDetail.S_STD && x.norm != null
                            && x.norm.sector() == 2);
                }
            }
            try {   // Unique Health's sheet of the owner's PS577 weigh-in, 02.12.2026 20:05 (male 40, 175 cm, 81.85 kg)
                org.json.JSONObject uh = new org.json.JSONObject().put("w", 81.85);
                eq("obesity degree = Unique Health 121 %", ScaleDetail.obesity(uh, true, 40, 175), 121, 0.6);
                eq("standard weight = their ideal 67.4 kg", ScaleBody.stdWeight(175, true), 67.4, 0.05);
                eq("their BMR 1992 = Katch–McArdle on their FFM 75.1", 370 + 21.6 * 75.1, 1992, 1);
            } catch (org.json.JSONException x) {
                ok("UH " + x, false);
            }
            ok("body score 0–100", ScaleDetail.score(e, true, 40, 175) >= 0 && ScaleDetail.score(e, true, 40, 175) <= 100);
            boolean match = true;
            for (ScaleDetail.Metric x : ms) {
                if (x.norm != null && x.status == ScaleDetail.S_NONE && !Double.isNaN(x.value)) {
                    match = false;
                }
            }
            ok("every tile with a norm has its status word", match);
            ok("athletic owner: the first focus is not BMI", !ms.get(ScaleDetail.focusOf(ms)).key.equals("bmi"));
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    static double r1(double v) {
        return Math.round(v * 10) / 10.0;
    }

    /** Measuring session: one standing, every new sweep merged, repeats ignored, nobody asked to step off. */
    static void session() {
        double[] z20 = {17.3, 252.0, 234.0, 221.0, 232.0}, z100 = {15.7, 215.5, 199.5, 190.0, 200.0};
        ScaleProtocol.Reading good = reading(81.4, Double.NaN, z20, z100);
        ok("owner's reading: good contact", ScaleSession.quality(good).ok());
        double[] bad20 = {17.3, 252.0, 380.0, 221.0, 232.0}, bad100 = {15.7, 215.5, 330.0, 190.0, 200.0};
        ok("one hand loose (+60 %): arms flagged", !ScaleSession.quality(reading(81.4, Double.NaN, bad20, bad100)).arms);
        ScaleProtocol.Reading wOnly = new ScaleProtocol.Reading();
        wOnly.result = true;
        wOnly.weightKg = 81.4;
        ok("weight only: not full", !ScaleSession.quality(wOnly).full);

        ScaleSession s = new ScaleSession(true, 40, 175);
        eq("first sweep: new", s.add(good), ScaleSession.NEW, 0);
        ok("one good sweep is the reading (no second step asked)", s.merged() == good);
        eq("the same sweep again (only the weight moved): repeat", s.add(reading(81.6, Double.NaN, z20, z100)),
                ScaleSession.REPEAT, 0);
        double[] n20 = new double[5], n100 = new double[5];
        for (int i = 0; i < 5; i++) {
            n20[i] = z20[i] * 1.01;
            n100[i] = z100[i] * 1.01;
        }
        eq("a re-measure while standing: new", s.add(reading(81.5, Double.NaN, n20, n100)), ScaleSession.NEW, 0);
        ScaleProtocol.Reading m = s.merged();
        eq("merged = mean of the two (LA 20 kHz)", m.z20[1], (252.0 + 252.0 * 1.01) / 2, 1e-6);
        eq("merged weight = mean", m.weightKg, 81.45, 0.006);
        ok("two sweeps 1 % apart: no spread", !s.spread());

        ScaleSession s2 = new ScaleSession(true, 40, 175);
        s2.add(reading(81.4, Double.NaN, bad20, bad100));
        s2.add(good);
        for (int i = 0; i < 5; i++) {
            n20[i] = z20[i] * 1.08;
            n100[i] = z100[i] * 1.08;
        }
        s2.add(reading(81.4, Double.NaN, n20, n100));
        eq("the loose one is out of the merge (RA)", s2.merged().z20[2], (234.0 + 234.0 * 1.08) / 2, 1e-6);
        ok("8 % apart: spread said", s2.spread());
        eq("two good of three", s2.full(), 2, 0);

        ScaleSession s3 = new ScaleSession(true, 40, 175);
        s3.add(good);
        double[] t20 = new double[5], t100 = new double[5];
        for (int i = 0; i < 5; i++) {
            n20[i] = z20[i] * 1.07;
            n100[i] = z100[i] * 1.07;
            t20[i] = z20[i] * 1.005;
            t100[i] = z100[i] * 1.005;
        }
        s3.add(reading(81.4, Double.NaN, n20, n100));
        s3.add(reading(81.4, Double.NaN, t20, t100));
        eq("three → the median", s3.merged().z20[1], 252.0 * 1.005, 1e-6);

        ScaleSession s4 = new ScaleSession(true, 40, 175);
        s4.add(wOnly);
        eq("weight only then a full sweep: the full one counts", s4.add(good), ScaleSession.NEW, 0);
        ok("merged = the full sweep", s4.merged() == good);
        ok("same(): equal impedances", ScaleSession.same(good, reading(80.0, Double.NaN, z20, z100)));
    }

    /** Sources: every one says what it is used for and where it comes from; studies carry who was measured. */
    static void sources() {
        int[] c = ScaleSources.counts();
        System.out.println("  sources: " + ScaleSources.all().size() + " (" + c[0] + " studies, " + c[1] + " people)");
        boolean ok = true;
        for (ScaleSources.Source x : ScaleSources.all()) {
            ok &= x.useBg.length() > 0 && x.useEn.length() > 0 && x.cite.length() > 0
                    && (x.tier != ScaleSources.T_STUDY || x.whoBg.length() > 0);
        }
        ok("every source: use + citation (+ sample for studies)", ok);
        ok("over 13 000 people in the studies", c[1] > 13000);
    }

    static void ownerReport() {
        ScaleProtocol.Reading r = new ScaleProtocol.Reading();
        r.result = true;
        r.weightKg = 81.4;
        r.scaleFatPct = 17.8;
        double[] z20 = {17.3, 252.0, 234.0, 221.0, 232.0}, z100 = {15.7, 215.5, 199.5, 190.0, 200.0};
        for (int i = 0; i < 5; i++) {
            r.z20[i] = z20[i];
            r.z100[i] = z100[i];
        }
        ScaleBody b = ScaleBody.of(r, true, 31, 175);
        eq("P1 fat kg", b.fatKg, 14.5, 0.05);
        eq("P1 muscle", b.muscleKg, 62.3, 0.11);
        eq("P1 bone", b.boneKg, 4.5, 0.05);
        eq("P1 water %", b.waterPct, 60.2, 0.11);
        eq("P1 protein %", b.proteinPct, 16.4, 0.11);
        eq("P1 skeletal %", b.skeletalPct, 47.0, 0.11);
        eq("P1 bmr", b.bmr, 1815, 1);
        eq("P1 visceral", b.visceral, 4, 0);
        eq("P1 body age", b.bodyAge, 29, 0);
        eq("P1 bmi", b.bmi, 26.6, 0.05);
        double[] fat = {7.5, 0.7, 0.7, 2.3, 2.3}, mus = {29.1, 3.9, 4.0, 11.0, 11.0};
        for (int i = 0; i < 5; i++) {
            eq("P1 seg fat " + i, b.segFatKg[i], fat[i], 0.15);
            eq("P1 seg muscle " + i, b.segMuscleKg[i], mus[i], 0.1);
        }
        // Fitdays: BMI 26.6 "high", target −4.3 kg; here: athletic
        org.json.JSONObject m;
        try {
            m = ScaleStore.toJson(r, b, 0);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
        try {
            m.put("pa", 31);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
        ScaleInsight.Body t = ScaleInsight.body(m, true, 175);
        ok("P1 owner = athletic (FFMI " + Math.round(t.ffmi * 10) / 10.0 + ", FMI " + Math.round(t.fmi * 10) / 10.0
                + ")", t.type == ScaleInsight.T_ATHLETIC);
        eq("P1 ASMI as Fitdays", t.almi, 9.8, 0.1);
        String[] n5 = {"a", "b", "c", "d", "e"};
        eq("P1 fat 17.8 % = norm sector", ScaleInsight.fatNorm(17.8, true, 31, n5).sector(), 2, 0);
        eq("P1 FFMI = athletic sector", ScaleInsight.muscleNorm(t.ffmi, true, n5).sector(), 3, 0);
        eq("P1 water = norm", ScaleInsight.waterNorm(m, true, n5).sector(), 2, 0);
        eq("P1 BMI 26.6 = above (weight only)", ScaleInsight.bmiNorm(26.6, n5).sector(), 3, 0);
        eq("P1 visceral 4 = norm", ScaleInsight.visceralNorm(4, n5).sector(), 2, 0);
        eq("woman 41 % at 45 = obese", ScaleInsight.fatNorm(41, false, 45, n5).sector(), 4, 0);
        eq("lean woman 19 % = lean, not deficit", ScaleInsight.fatNorm(19, false, 30, n5).sector(), 1, 0);
        eq("age as the years", ScaleInsight.ageNorm(33, 31, n5).sector(), 2, 0);
        System.out.println("  P1 physical age " + Math.round(t.physicalAge) + " (muscle " + Math.round(t.ageFromMuscle)
                + ", fat " + Math.round(t.ageFromFat) + "; Fitdays 29, passport 31)");
    }

    /** The owner's report as the newest of five, the left leg swollen today — what the summary recommends. */
    static void advice() throws Exception {
        long d = 24L * 3600 * 1000, t0 = 1754000000000L;
        double[] z20 = {17.3, 252.0, 234.0, 221.0, 232.0}, z100 = {15.7, 215.5, 199.5, 190.0, 200.0};
        double[] kg = {82.9, 82.4, 82.0, 81.7, 81.4}, fat = {20.1, 19.4, 18.9, 18.3, 17.8};
        double[] zk = {1.035, 1.026, 1.018, 1.009, 1.0};
        org.json.JSONArray h = new org.json.JSONArray();
        for (int i = 0; i < 5; i++) {
            ScaleProtocol.Reading r = new ScaleProtocol.Reading();
            r.result = true;
            r.weightKg = kg[i];
            r.scaleFatPct = fat[i];
            for (int s = 0; s < 5; s++) {
                r.z20[s] = z20[s] * zk[i];
                r.z100[s] = z100[s] * zk[i] * (i == 4 && s == 3 ? 1.016 : 1);
            }
            h.put(ScaleStore.toJson(r, ScaleBody.of(r, true, 31, 175), t0 + i * 14 * d));
        }
        java.util.List<ScaleInsight.Advice> adv = ScaleInsight.advice(h, 4, true, 31, 175);
        StringBuilder all = new StringBuilder();
        for (ScaleInsight.Advice x : adv) {
            System.out.println("  [" + x.prio + "] " + x.titleBg + " — " + x.textBg);
            all.append(x.titleBg).append('|');
        }
        ok("first = softer today", adv.get(0).titleBg.startsWith("Интензитет днес"));
        ok("athletic noted", all.indexOf("Атлетично телосложение") >= 0);
        ok("recomposition noted", all.indexOf("Подобрен състав") >= 0);
        ok("no fat warning for 17.8 %", all.indexOf("Повишени мазнини") < 0);
        // a heavy woman with little muscle and low water
        org.json.JSONObject o = comp(88, 41, 30);
        o.put("water", 41.0);
        o.put("visc", 12);
        o.put("bmi", 32.3);
        org.json.JSONArray one = new org.json.JSONArray();
        one.put(o);
        StringBuilder w = new StringBuilder();
        for (ScaleInsight.Advice x : ScaleInsight.advice(one, 0, false, 45, 165)) {
            w.append(x.titleBg).append('|');
        }
        ok("woman: obese + kg to normal (" + w + ")", w.indexOf("Високи мазнини: −") >= 0);
        // 88 kg at 41 %, the norm's edge at 45 (Gallagher's equation, BMI 25) 34.1 %: the weight falls with the fat →
        // (36.08 − 30.04) / 0.659 = 9.2 kg (not F − p·W = 6.0)
        ok("woman: kg to normal counts the weight falling too (9.2, not 6.0)", w.indexOf("−9.2 кг") >= 0);
        ok("woman: water % low from fat alone is not 'dehydrated'", w.indexOf("Хидратация") < 0);
        ok("woman: visceral", w.indexOf("Висцерални мазнини: 12") >= 0);
        ok("woman: baseline hint", w.indexOf("Измерване преди всяка") >= 0);
    }

    /** The scale's numbers reach the algorithms: energy (muscle, resting burn), channels, focus. */
    static void algorithms() throws Exception {
        com.isaigu.gymapp.ai.AiModel.Sex M = com.isaigu.gymapp.ai.AiModel.Sex.MALE;
        // owner: 81.4 kg, skeletal 47 % = 38.3 kg, lean 66.9 kg
        double est = com.isaigu.gymapp.ai.AiEnergy.muscleScale(M, 81.4, -1);
        double meas = com.isaigu.gymapp.ai.AiEnergy.muscleScale(M, 81.4, 38.3);
        ok("muscle scale from the scale (" + Math.round(meas * 100) / 100.0 + " vs estimate "
                + Math.round(est * 100) / 100.0 + ")", meas > est);
        double r0 = com.isaigu.gymapp.ai.AiEnergy.restingVo2(M, 31, 81.4);
        double r1 = com.isaigu.gymapp.ai.AiEnergy.restingVo2(M, 31, 81.4, 66.9);
        eq("resting VO2 by lean (Katch–McArdle 1815 kcal)", r1, (370 + 21.6 * 66.9) / 1440 / 4.83 * 1000 / 81.4, 1e-9);
        ok("resting VO2 changes with lean (" + Math.round(r0 * 100) / 100.0 + " → " + Math.round(r1 * 100) / 100.0 + ")",
                Math.abs(r1 - r0) > 0.01);
        ScaleProtocol.Reading r = new ScaleProtocol.Reading();
        r.result = true;
        r.weightKg = 81.4;
        r.scaleFatPct = 17.8;
        double[] z20 = {17.3, 252.0, 234.0, 221.0, 232.0}, z100 = {15.7, 215.5, 199.5, 190.0, 200.0};
        for (int i = 0; i < 5; i++) {
            r.z20[i] = z20[i];
            r.z100[i] = z100[i];
        }
        org.json.JSONObject m = ScaleStore.toJson(r, ScaleBody.of(r, true, 31, 175), 0);
        double[] cm = ScaleInsight.channelMuscle(m, true, 175);
        double mean = 0;
        for (double v : cm) {
            mean += v;
        }
        eq("channel muscle mean ≈ 1", mean / cm.length, 1.0, 1e-9);
        ok("owner: no weak zone (all ≥ 90 %)", ScaleInsight.weakFocus(m, true, 175) == null);
        // a weak left leg → "legs"
        org.json.JSONObject w = new org.json.JSONObject(m.toString());
        org.json.JSONArray sm = w.getJSONArray("segMus");
        sm.put(ScaleProtocol.LEFT_LEG, 7.5);
        eq("weak leg → focus legs", ScaleInsight.weakFocus(w, true, 175).equals("legs") ? 1 : 0, 1, 0);
        ok("trunk asks for focus only under 85 %", ScaleInsight.TRUNK_WEAK == 85);
        // the scale's fat moves the depth of the advised impulse, never its strength (owner, 1.1.458)
        com.isaigu.gymapp.ai.PulseAdvice.Input pi = new com.isaigu.gymapp.ai.PulseAdvice.Input();
        int pw0 = com.isaigu.gymapp.ai.PulseAdvice.of(pi, 1).pw;
        pi.fatPct = 30;
        ok("fat 30 % (man) → a deeper advised impulse", com.isaigu.gymapp.ai.PulseAdvice.of(pi, 1).pw > pw0);
    }

    // ---------------------------------------------------------------- Senssun / MovingLife (openScale SenssunHandler)

    /** Frames built from openScale's layout (FF A5 v1 v2 T …); no published capture of a KB-7853 exists yet. */
    static void senssun() {
        eq("S user", hex(ScaleSenssun.user(true, 36, 180)), "a510f124b40000d900");
        eq("S user woman", hex(ScaleSenssun.user(false, 30, 165)), "a510011ea50000d400");
        eq("S date", hex(ScaleSenssun.date(2026, 276)), "a5301a011400005f00");
        eq("S time", hex(ScaleSenssun.time(14, 5, 9)), "a5310e050900004d00");
        ok("S names", ScaleSenssun.looksLike("SENSSUN FAT") && ScaleSenssun.looksLike("IF_B7")
                && ScaleSenssun.looksLike("Klausberg KB-7853") && !ScaleSenssun.looksLike("XEMS suit"));
        ok("S not ICOMON", ScaleSenssun.parse(hex("ac 02 ff ff cc 33 00 00 00 00")) == null);
        ScaleSenssun.Reader r = new ScaleSenssun.Reader();
        ok("S live", r.add(hex("ff a5 02 a8 00 00 a0 00")) == ScaleSenssun.Reader.LIVE);
        eq("S live kg", r.kg, 68.0, 1e-9);
        ok("S fat before settle: no result", r.add(hex("ff a5 00 d2 02 26 b0 00")) == ScaleSenssun.Reader.NONE);
        ok("S settled", r.add(hex("ff a5 03 2a 00 00 aa 00")) == ScaleSenssun.Reader.STABLE);
        ok("S settled again: live", r.add(hex("ff a5 03 2a 00 00 aa 00")) == ScaleSenssun.Reader.LIVE);
        eq("S kg", r.kg, 81.0, 1e-9);
        ok("S fat → result", r.add(hex("ff a5 00 d2 02 26 b0 00")) == ScaleSenssun.Reader.RESULT);
        eq("S fat", r.fatPct, 21.0, 1e-9);
        eq("S water", r.waterPct, 55.0, 1e-9);
        ok("S muscle", r.add(hex("ff a5 01 a4 1e 00 c0 00")) == ScaleSenssun.Reader.NONE);
        eq("S muscle %", r.musclePct, 42.0, 1e-9);
        eq("S bone (swapped)", r.boneKg, 3.0, 1e-9);
        ok("S fat again: one result", r.add(hex("ff a5 00 d2 02 26 b0 00")) == ScaleSenssun.Reader.NONE);
        ScaleProtocol.Reading m = r.reading();
        ok("S reading", m.result && !m.hasTrunk() && Double.isNaN(m.z20[ScaleProtocol.LEFT_ARM]));
        eq("S reading fat", m.scaleFatPct, 21.0, 1e-9);
        ok("S step off", r.add(hex("ff a5 00 00 00 00 a0 00")) == ScaleSenssun.Reader.LIVE && Double.isNaN(r.fatPct));
        r.add(hex("ff a5 02 bc 00 00 aa 00"));
        ok("S no contact → weight only", r.add(hex("ff a5 00 00 00 00 be 00")) == ScaleSenssun.Reader.ERROR
                && Double.isNaN(r.reading().scaleFatPct));
        eq("S weight-only kg", r.reading().weightKg, 70.0, 1e-9);
        ScaleSession ss = new ScaleSession(true, 40, 175);
        ok("S into the session", ss.add(r.reading()) == ScaleSession.NEW && ss.merged() != null);
        ok("S same weight again: repeat", ss.add(r.reading()) == ScaleSession.REPEAT);
        ok("S no body without impedances", ScaleBody.of(r.reading(), true, 40, 175) == null);
    }

    // ---------------------------------------------------------------- XS (MovingLife SDK, libprotocol.so layout)

    /** One impedance as the scale sends it: Ω×10 split low word first (the SDK's deImpedance read backwards). */
    static void imp(byte[] f, int at, double ohm) {
        long v = Math.round(ohm * 10);
        f[at] = (byte) (v >> 8);
        f[at + 1] = (byte) v;
        f[at + 2] = (byte) (v >> 24);
        f[at + 3] = (byte) (v >> 16);
    }

    /** A v11 0x81 result: weight, flags, then TLV 4 with the ten impedances (wire order RH LH T RF LF). */
    static byte[] xsResult(double kg, int flags, long ts, double[] z20, double[] z100) {
        int n = 22 + 2 + 40 + 1;
        byte[] f = new byte[n];
        f[0] = 0x33;
        f[1] = (byte) 0xCC;
        f[2] = (byte) n;
        f[3] = 0;
        f[4] = 7;
        f[6] = (byte) 0x81;
        f[7] = 1;
        f[8] = (byte) 0xFF;
        f[9] = (byte) 0xFF;
        int w = (int) Math.round(kg * 100);
        f[10] = (byte) (w >> 8);
        f[11] = (byte) w;
        f[14] = 1;
        f[15] = 1;
        f[16] = 1;
        f[17] = (byte) flags;
        f[18] = (byte) (ts >> 24);
        f[19] = (byte) (ts >> 16);
        f[20] = (byte) (ts >> 8);
        f[21] = (byte) ts;
        f[22] = 42;
        f[23] = 4;
        int[] wire = {ScaleProtocol.RIGHT_ARM, ScaleProtocol.LEFT_ARM, ScaleProtocol.TRUNK, ScaleProtocol.RIGHT_LEG,
                ScaleProtocol.LEFT_LEG};
        for (int k = 0; k < 10; k++) {
            double[] z = k < 5 ? z20 : z100;
            imp(f, 24 + 4 * k, z == null ? 0 : z[wire[k % 5]]);
        }
        int sum = 0;
        for (int i = 2; i < n - 1; i++) {
            sum += f[i] & 0xFF;
        }
        f[n - 1] = (byte) sum;
        return f;
    }

    static byte[] feed(ScaleSenssun.Assembler a, byte[] f) {
        byte[] out = null;
        for (int i = 0; i < f.length; i += 20) {
            byte[] c = java.util.Arrays.copyOfRange(f, i, Math.min(f.length, i + 20));
            byte[] r = a.add(c);
            if (r != null) {
                out = r;
            }
        }
        return out;
    }

    static void xs() {
        double[] z20 = {17.3, 252.0, 234.0, 221.0, 232.0}, z100 = {15.7, 215.5, 199.5, 190.0, 200.0};
        // the advert: company id, then vendor · version · model · own MAC
        byte[] adv = hex("02 01 06 0e ff f0 ff 01 02 11 03 19 a1 b2 c3 d4 e5 f6");
        int[] id = ScaleSenssun.xsAdvert(adv, "A1:B2:C3:D4:E5:F6");
        ok("XS advert", id != null && id[0] == 0x11 && id[1] == 0x0319 && ScaleSenssun.pro(id[1]));
        ok("XS advert of another MAC", ScaleSenssun.xsAdvert(adv, "A1:B2:C3:D4:E5:F7") == null);
        eq("XS time", hex(ScaleSenssun.syncTime(1, 180, 0x6A000000L)), "33cc0f0001001001" + "00b46a000000" + "3f");
        ScaleSenssun.Assembler asm = new ScaleSenssun.Assembler();
        long now = 1790000000L;
        byte[] f = feed(asm, xsResult(81.4, 0, now, z20, z100));
        ok("XS assembled over 4 notifications", f != null && f.length == 65);
        ScaleSenssun.XsFrame x = ScaleSenssun.parseXs(f);
        ok("XS result", x.kind == ScaleSenssun.XsFrame.RESULT && x.ackWanted && !x.finished && x.error == 0
                && !x.single() && !ScaleSenssun.stored(x, now + 30));
        eq("XS kg", x.kg, 81.4, 1e-9);
        for (int i = 0; i < 5; i++) {
            eq("XS z20 " + i, x.z20[i], z20[i], 1e-9);
            eq("XS z100 " + i, x.z100[i], z100[i], 1e-9);
        }
        eq("XS ack", hex(ScaleSenssun.ack(2, f)), "33cc0b000200ff810007" + "94");
        ScaleProtocol.Reading r = ScaleSenssun.reading(x);
        ScaleBody b = ScaleBody.of(r, true, 31, 175);
        ScaleBody p1 = ScaleBody.of(reading(81.4, Double.NaN, z20, z100), true, 31, 175);
        ok("XS → the same analysis as the P1 (" + (b == null ? "null" : b.fatKg + " kg fat") + ")", b != null
                && b.fatKg == p1.fatKg && b.muscleKg == p1.muscleKg && b.segMuscleKg[1] == p1.segMuscleKg[1]);
        ok("XS stored weigh-in", ScaleSenssun.stored(x, now + 3600));
        byte[] bad = xsResult(81.4, 0, now, z20, z100);
        bad[30] ^= 1;
        ok("XS bad sum refused", feed(new ScaleSenssun.Assembler(), bad) == null);
        ScaleSenssun.XsFrame nc = ScaleSenssun.parseXs(feed(asm, xsResult(81.4, 0x30, now, z20, z100)));
        ok("XS no contact → weight only", nc.error == 4 && Double.isNaN(ScaleSenssun.reading(nc).z20[1]));
        ScaleSenssun.XsFrame end = ScaleSenssun.parseXs(feed(asm, xsResult(0, 0x80, 0, null, null)));
        ok("XS history end", end.finished);
        byte[] live = hex("33 cc 11 00 05 00 80 00 1f cc 00 00 02 01 01 80 00");
        int sm = 0;
        for (int i = 2; i < live.length - 1; i++) {
            sm += live[i] & 0xFF;
        }
        live[live.length - 1] = (byte) sm;
        ScaleSenssun.XsFrame lv = ScaleSenssun.parseXs(asm.add(live));
        ok("XS live", lv.kind == ScaleSenssun.XsFrame.LIVE && lv.stable && Math.abs(lv.kg - 81.4) < 1e-9);

        // one frequency: the same body measured at 50 kHz only
        double[] z50 = new double[5];
        for (int i = 0; i < 5; i++) {
            z50[i] = z20[i] + (z100[i] - z20[i]) * ScaleModel.AT50;
        }
        ScaleSenssun.XsFrame s1 = ScaleSenssun.parseXs(feed(asm, xsResult(81.4, 0, now, z50, null)));
        ok("XS single frequency", s1.single() && s1.hasImpedance());
        ScaleProtocol.Reading one = ScaleSenssun.reading(s1);
        ok("single flagged", one.single && !Double.isNaN(one.z100[1]));
        ScaleProtocol.Reading two = reading(81.4, Double.NaN, z20, z100);
        eq("single: r50 = the measured 50 kHz", ScaleModel.r50(one.z20, one.z100), ScaleModel.r50(z20, z100), 0.2);   // 0.1 Ω on the wire
        double f1 = ScaleModel.fatPct(one, true, 31, 175), f2 = ScaleModel.fatPct(two, true, 31, 175);
        ok("single fat ≈ dual (" + r1(f1) + " vs " + r1(f2) + " %)", Math.abs(f1 - f2) < 1.0);
        ScaleBody b1 = ScaleModel.body(one, true, 31, 175, f1), b2 = ScaleModel.body(two, true, 31, 175, f2);
        ok("single: segments and the WLA25 chain", b1 != null && b2 != null);
        for (int i = 0; i < 5; i++) {
            ok("single seg muscle " + i + " (" + r1(b1.segMuscleKg[i]) + " vs " + r1(b2.segMuscleKg[i]) + ")",
                    Math.abs(b1.segMuscleKg[i] - b2.segMuscleKg[i]) <= Math.max(0.3, 0.05 * b2.segMuscleKg[i]));
        }
        System.out.println("  single vs dual (P1 owner): fat " + r1(f1) + " / " + r1(f2) + " %, muscle "
                + r1(b1.muscleKg) + " / " + r1(b2.muscleKg) + " kg, water " + r1(b1.waterPct) + " / "
                + r1(b2.waterPct) + " %");
        try {
            org.json.JSONObject m = ScaleStore.toJson(one, b1, 0);
            ok("single stored as f1", m.optInt("f1") == 1 && ScaleModel.reading(m).single);
            org.json.JSONArray h = new org.json.JSONArray();
            for (int d = 0; d < 3; d++) {
                org.json.JSONObject o = ScaleStore.toJson(one, b1, d * 86400000L);
                h.put(o);
            }
            ScaleInsight.Readiness rd = ScaleInsight.readiness(h, 2);
            ok("single: no swelling verdict from ρ", rd.known() && Double.isNaN(rd.swell[1]));
            org.json.JSONObject dryer = new org.json.JSONObject(h.getJSONObject(2).toString());
            org.json.JSONArray zz = dryer.getJSONArray("z20");
            for (int i = 1; i < 5; i++) {
                zz.put(i, zz.getDouble(i) * 1.07);
            }
            h.put(2, dryer);
            ok("single: drier feet alone do not cut", ScaleInsight.readiness(h, 2).factor == 1.0);
            org.json.JSONArray mix = new org.json.JSONArray();
            mix.put(ScaleStore.toJson(two, b2, 0));
            mix.put(ScaleStore.toJson(one, b1, 86400000L));
            ok("single: P1 weigh-ins are not its baseline", !ScaleInsight.readiness(mix, 1).known());
        } catch (Exception e) {
            throw new RuntimeException(e);
        }

        // v1: 10 00 00 C5, 0x8C with TLV id-first, id 5 = weight (kg×10) + ten impedances
        int n = 10 + 2 + 2 + 40 + 1;
        byte[] v = new byte[n];
        v[0] = 0x10;
        v[3] = (byte) 0xC5;
        v[4] = (byte) n;
        v[6] = (byte) 0x8C;
        v[10] = 5;
        v[11] = 44;
        v[12] = (byte) (814 >> 8);
        v[13] = (byte) 814;
        int[] wire = {ScaleProtocol.RIGHT_ARM, ScaleProtocol.LEFT_ARM, ScaleProtocol.TRUNK, ScaleProtocol.RIGHT_LEG,
                ScaleProtocol.LEFT_LEG};
        for (int k = 0; k < 10; k++) {
            imp(v, 14 + 4 * k, (k < 5 ? z20 : z100)[wire[k % 5]]);
        }
        int s4 = 0;
        for (int i = 4; i < n - 1; i++) {
            s4 += v[i] & 0xFF;
        }
        v[n - 1] = (byte) s4;
        ScaleSenssun.XsFrame x1 = ScaleSenssun.parseXs(feed(new ScaleSenssun.Assembler(), v));
        ok("XS v1 8C", x1.kind == ScaleSenssun.XsFrame.RESULT && !x1.finished && Math.abs(x1.kg - 81.4) < 1e-9
                && Math.abs(x1.z20[ScaleProtocol.LEFT_ARM] - 252.0) < 1e-9
                && Math.abs(x1.z100[ScaleProtocol.TRUNK] - 15.7) < 1e-9);

        // the owner's real KB-7853 capture (1.1.328-ai): v1 0x8C, floats in 0.1 Ω after kg + 0x4000; three
        // notifications of 20 bytes, the checksum '*' last
        String[] cap = {"100000C53D038C221200052C0341400045291000", "450E0000435B6000450A0000450D900045170000",
                "44E900004348800044EC600044F6110600000000", "2A"};
        ScaleSenssun.Assembler rasm = new ScaleSenssun.Assembler();
        byte[] whole = null;
        for (String c : cap) {
            byte[] cb = new byte[c.length() / 2];
            for (int i = 0; i < cb.length; i++) {
                cb[i] = (byte) Integer.parseInt(c.substring(2 * i, 2 * i + 2), 16);
            }
            byte[] rr = rasm.add(cb);
            if (rr != null) {
                whole = rr;
            }
        }
        ScaleSenssun.XsFrame xr = ScaleSenssun.parseXs(whole);
        ok("XS v1 real capture", xr.kind == ScaleSenssun.XsFrame.RESULT && !xr.finished && !xr.single()
                && Math.abs(xr.kg - 83.3) < 1e-9 && xr.hasImpedance()
                && Math.abs(xr.z20[ScaleProtocol.RIGHT_ARM] - 270.5) < 1e-9
                && Math.abs(xr.z20[ScaleProtocol.TRUNK] - 21.9375) < 1e-9
                && Math.abs(xr.z100[ScaleProtocol.LEFT_LEG] - 196.85) < 0.01);
    }

    /** Exact frames of the MovingLife SDK's own generators (libprotocol.so run in an emulator, 1.1.308-ai). */
    static void xsCommands() {
        // emulator output: sex 1, height 175, unit 1, activity 3, weight 81.4, age 40, pin 1 (SN as the SDK counted)
        eq("XS user v11", hex(ScaleSenssun.userAdd(0x11, 2, true, 175, 40, false)), "33cc11000200010100000101af280301f2");
        eq("XS user v12", hex(ScaleSenssun.userAdd(0x12, 3, true, 175, 40, false)),
                "33cc1a000300010100000101af280301000000000000000000fc");
        eq("XS user v13", hex(ScaleSenssun.userAdd(0x13, 4, true, 175, 40, false)),
                "33cc21000400010100000101af2803010000000000000000000000000003010008");
        eq("XS user v15 = v13", hex(ScaleSenssun.userAdd(0x15, 6, true, 175, 40, false)),
                "33cc21000600010100000101af280301000000000000000000000000000301000a");
        eq("XS guest v11", hex(ScaleSenssun.userAdd(0x11, 7, true, 175, 40, true)), "33cc11000700010102000101af280301f9");
        eq("XS user v1", hex(ScaleSenssun.userAddV1(true, 175, 40, 81.4)), "100000c51303010001000101af280300032e25");
        eq("XS time v2", hex(ScaleSenssun.syncTimeV2(120, 0x6A000000L)), "100000c50e030a00786a000000fd");
        ok("XS hello v11", ScaleSenssun.hello(0x11, true, 0, 120, 0, true, 175, 40, 80).size() == 2);
        ok("XS hello unknown 33CC: all three", ScaleSenssun.hello(-1, true, 0, 120, 0, true, 175, 40, 80).size() == 4);
        ok("XS hello v1", ScaleSenssun.hello(0x01, false, 0, 120, 0, true, 175, 40, 80).size() == 1);
        ok("XS hello v30: nothing", ScaleSenssun.hello(0x30, true, 0, 120, 0, true, 175, 40, 80).isEmpty());
        byte[] adv = hex("02 01 06 0e ff f0 ff 01 02 11 03 19 f6 e5 d4 c3 b2 a1");
        ok("XS advert, MAC backwards", ScaleSenssun.xsAdvert(adv, "A1:B2:C3:D4:E5:F6") != null);
    }

    /**
     * The 20-byte family behind FFB4 (FG2001ULB / Lescale P1; openScale RunstarR6 captures of the Lescale F4P):
     * the trailer's top bits are flags (0x20 = lb), state 04 = locked, and such frames switch A → B.
     */
    static void genB20() {
        byte[] lb = hex("ff0700a20100011f4e000000000000000000003" + "1");
        ok("B20 lb-flag frame valid", ScaleProtocol.validB(lb));
        ok("B20 looks like B", ScaleProtocol.looksLikeB(lb));
        ScaleProtocol.Reading w = ScaleProtocol.decodeB(new ScaleProtocol.AssemblerB().add(lb));
        eq("B20 live kg", w == null ? Double.NaN : w.weightKg, 73.55, 0.001);
        byte[] locked = hex("ff0700a20400011f4e0000000000000000000014");
        w = ScaleProtocol.decodeB(new ScaleProtocol.AssemblerB().add(locked));
        ok("B20 state 04 stable", w != null && w.stable);
        ok("B20 bad check rejected", !ScaleProtocol.validB(hex("ff0700a20400011f4e0000000000000000000015")));
        byte[] a = ScaleProtocol.frameA(1, ScaleProtocol.A_HELLO, new byte[14]);
        ok("A frame is not B", !ScaleProtocol.looksLikeB(a));
        ok("name F8 (owner's P1 in Fitdays) is a scale", ScaleLink.looksLikeScale("F8"));
        ok("name Lescale F4P is a scale", ScaleLink.looksLikeScale("Lescale F4P"));
        ok("name F4P is a scale", ScaleLink.looksLikeScale("F4P"));
        ok("name Fenix 7 is not a scale", !ScaleLink.looksLikeScale("Fenix 7"));
        ok("name F123 is not a scale", !ScaleLink.looksLikeScale("F123"));
    }

    /** Lefu Torre (Webber PS577 / CF577): the vendor demo's encoded words, the obfuscation, FFF3 frames. */
    static void lefu() {
        // PPBluetoothKit demo Calculate8Activity defaults → Bh25DecodeImpedance (x86_64 lib, by hand) in Ω×10
        long[] enc = {14200484L, 545066830L, 851983L, 553539492L, 837002708L};       // z20 T LA RA LL RL
        long[] enc100 = {1075846655L, 1349413202L, 1346232012L, 537449894L, 1088032976L};
        int[] want100 = {190, 3153, 2948, 2188, 2202};
        int[] want20 = {232, 3558, 3343, 2420, 2419};
        for (int i = 0; i < 5; i++) {
            eq("L decode z20 " + i, ScaleLefu.decode(enc[i]), want20[i], 0);
        }
        for (int i = 0; i < 5; i++) {
            eq("L decode z100 " + i, ScaleLefu.decode(enc100[i]), want100[i], 0);
        }
        boolean round = true;
        for (int ohm = 5; ohm < 9000; ohm += 37) {
            for (int rnd = 0; rnd < 0x10000; rnd += 4093) {
                round &= ScaleLefu.decode(ScaleLefu.encode(ohm, rnd)) == ohm;
            }
        }
        ok("L encode/decode round trip", round);
        eq("L time", hex(ScaleLefu.time(1790000000123L, 2 * 3600000)), "0406" + "803bb16a" + "02" + "01");
        eq("L time west, half hour", hex(ScaleLefu.time(1790000000000L, -(3 * 3600000 + 1800000))),
                "0406" + "7834b16a" + "83" + "01");
        lefuAuth();
        lefuReal();
        lefuMemory();
        healthyAim();
        explain();
        ok("L generic names are not Lefu", !ScaleLefu.looksLike("SmartScale") && !ScaleLefu.looksLike("Body Pro")
                && !ScaleLefu.looksLike("Balance Pro") && !ScaleLefu.looksLike("OnPoint") && !ScaleLefu.looksLike("IF_B7")
                && !ScaleLefu.looksLike("Body Fat Scale") && !ScaleLefu.looksLike("FG2001ULB"));
        // the calibration from the advert, as Lefu's DeviceFilterHelper: manufacturer data's last byte, bits 4-3
        eq("L variant 00", ScaleLefu.variant(hex("02 01 06 0a ff c0 ff 11 22 33 44 55 66 01")), 1, 0);
        eq("L variant 01", ScaleLefu.variant(hex("02 01 06 0a ff c0 ff 11 22 33 44 55 66 09")), 5, 0);
        eq("L variant other", ScaleLefu.variant(hex("02 01 06 0a ff c0 ff 11 22 33 44 55 66 18")), 0, 0);
        eq("L variant none", ScaleLefu.variant(hex("02 01 06 05 09 43 46 35 37")), 0, 0);
        ok("L names", ScaleLefu.looksLike("CF577") && ScaleLefu.looksLike("LEFU-CF577") && ScaleLefu.looksLike("Webber PS577")
                && ScaleLefu.looksLike("Liora") && ScaleLefu.looksLike("CF636_BG") && !ScaleLefu.looksLike("XEMS suit")
                && !ScaleLefu.looksLike("Klausberg KB-7853"));
        // a weigh-in: live, settled, three impedance frames, complete
        double[] z20 = {21.6, 352.0, 331.5, 241.0, 238.8}, z100 = {19.4, 312.2, 294.0, 218.0, 216.5};
        ScaleLefu.Reader r = new ScaleLefu.Reader();
        ok("L live", r.add(hex("11 00 00 00 a4 1f 00 00 00 00 00 00 00 00 00 00")) == ScaleLefu.Reader.LIVE && !r.stable);
        eq("L live kg", r.kg, 81.0, 1e-9);
        ok("L settled", r.add(hex("11 00 05 00 b2 1f 00 00 00 00 00 00 00 00 00 00")) == ScaleLefu.Reader.LIVE && r.stable);
        ok("L arms", r.add(lefuZ(0x03, z20[2], z100[2], z20[1], z100[1])) == ScaleLefu.Reader.IMPEDANCE);
        ok("L trunk + right leg", r.add(lefuZ(0x0C, z20[0], z100[0], z20[4], z100[4])) == ScaleLefu.Reader.IMPEDANCE);
        ok("L left leg", r.add(lefuZ(0x10, z20[3], z100[3], 0, 0)) == ScaleLefu.Reader.IMPEDANCE && r.complete8());
        ok("L complete", r.add(hex("11 00 a5 80 b2 1f 00 48 00 00 00 00 00 00 00 00")) == ScaleLefu.Reader.DONE);
        ScaleProtocol.Reading m = r.reading();
        eq("L kg", m.weightKg, 81.14, 1e-9);
        for (int i = 0; i < 5; i++) {
            eq("L z20 " + i, m.z20[i], z20[i], 1e-9);
            eq("L z100 " + i, m.z100[i], z100[i], 1e-9);
        }
        ScaleBody b = ScaleBody.of(m, true, 43, 180);
        ScaleBody p1 = ScaleBody.of(reading(81.14, Double.NaN, z20, z100), true, 43, 180);
        ok("L → the same analysis as the P1 (" + (b == null ? "null" : b.fatKg + " kg fat") + ")", b != null
                && b.fatKg == p1.fatKg && b.muscleKg == p1.muscleKg);
        // the vendor's body model (BH270, libbh2BodyComposition.so) — checked against a separate Python port
        int[] tr = ScaleLefu.trim(new int[] {3343, 3558, 232, 2419, 2420}, 0);
        ok("L CF577 trim " + java.util.Arrays.toString(tr), java.util.Arrays.equals(tr, new int[] {3020, 3209, 235, 2263, 2275}));
        int[] tr100 = ScaleLefu.trim(new int[] {2948, 3153, 190, 2202, 2188}, 6);
        ok("L CF577 trim 100 " + java.util.Arrays.toString(tr100), java.util.Arrays.equals(tr100, new int[] {2704, 2887, 180, 2025, 2026}));
        eq("L BH270 water", ScaleLefu.tbw(m, 180), 46.2, 1e-9);
        eq("L BH270 fat %", ScaleLefu.fatPct(m, 180), 100 * (81.14 - 46.2 / 0.733) / 81.14, 1e-9);
        ok("L BH270 refuses a bad trunk", Double.isNaN(ScaleLefu.tbw(reading(81.14, Double.NaN,
                new double[] {200, 355.8, 334.3, 242, 241.9}, z100), 180)));
        ok("L flagged", m.lefu == 1 && m.bpm == 72);
        r.product = 5;
        ScaleProtocol.Reading m5 = r.reading();
        r.product = 1;
        int[] t5 = ScaleLefu.trim(new int[] {3343, 3558, 232, 2419, 2420}, 0, 5);
        ok("L CF577_2 trim differs " + java.util.Arrays.toString(t5), m5.lefu == 5 && t5[0] != tr[0]);
        double w5 = ScaleLefu.tbw(m5, 180);
        ok("L CF577_2 water " + w5 + " kg (product 1: 46.2)", Math.abs(w5 - 46.2) < 1.5 && w5 != 46.2);
        double sun = ScaleModel.fatPct(reading(81.14, Double.NaN, z20, z100), true, 43, 180);
        double lf = ScaleModel.fatPct(m, true, 43, 180);
        System.out.println("   L model fat: P1 path " + Math.round(sun * 10) / 10.0 + " %, Lefu (Sun + BH270) "
                + Math.round(lf * 10) / 10.0 + " %, BH270 alone " + Math.round(ScaleLefu.fatPct(m, 180) * 10) / 10.0 + " %");
        // 1.1.644: BH270 (no sex term) counts only for men below FFMI 21; women = Sun on the P1-mapped reading
        ScaleProtocol.Reading hm = ScaleModel.harmonised(m);
        hm.lefu = 0;
        ok("L woman = Sun on the mapped reading", Math.abs(ScaleModel.fatPct(m, false, 43, 180)
                - ScaleModel.fatPct(hm, false, 43, 180)) < 1e-9 && !Double.isNaN(lf));
        try {
            org.json.JSONObject st = ScaleModel.entry(m, true, 43, 180, 1700000000000L, new ScaleModel.State());
            ScaleProtocol.Reading back = ScaleModel.reading(st);
            ok("L stored: lf + hr survive", st.optInt("lf") == 1 && st.optInt("hr") == 72 && back.lefu == 1 && back.bpm == 72);
            st.put("hc", 180);
            boolean al = false, hr = false;
            for (ScaleDetail.Metric x : ScaleDetail.metrics(st, true, 43, 180, true)) {
                al |= x.key.equals("almi") && x.value > 5 && x.value < 13 && x.status >= 0;
                hr |= x.key.equals("hr") && x.value == 72 && x.status == ScaleDetail.S_STD;
            }
            ok("L tiles: limb muscle index + heart rate", al && hr);
        } catch (org.json.JSONException e) {
            ok("L stored " + e, false);
        }
        ScaleLefu.Reader f = new ScaleLefu.Reader();
        f.add(lefuZ(0x03, z20[2], z100[2], z20[1], z100[1]));
        ok("L failed segment", f.add(hex("16 00 00 00 08")) == ScaleLefu.Reader.FAILED);
        f.add(hex("11 00 35 80 b2 1f 00 00 00 00 00 00 00 00 00 00"));
        ok("L failed → weight only", f.reading().result && !f.reading().hasTrunk());
    }

    /** The handshake against a simulated unit that does what the SDK expects of it. */
    /** The first real PS577 weigh-in (owner's log, 2026-12-02 20:48): weight frames are type 01, impedances type 02. */
    /** Owner 2026-12-03: 42 y, 175 cm, 82.3 kg, 13.8 % fat, athletic — the page said "fat +2.6 kg". */
    static void healthyAim() {
        try {
            org.json.JSONObject m = new org.json.JSONObject();
            m.put("w", 82.3);
            m.put("fatKg", 82.3 * 0.138);
            m.put("lean", 82.3 * 0.862);
            ScaleDetail.Control c = ScaleDetail.control(m, true, 42, 175);
            eq("aim: healthy fat → no fat to gain", c.fat, 0, 0.05);
            eq("aim: healthy body → weight on target", c.total, 0, 0.05);
            m.put("fatKg", 82.3 * 0.08);
            m.put("lean", 82.3 * 0.92);
            c = ScaleDetail.control(m, true, 42, 175);
            ok("aim: 8 % (under 11) → gain only to the lower edge, " + c.fat, c.fat > 0 && c.fat < 3.5);
            m.put("fatKg", 82.3 * 0.28);
            m.put("lean", 82.3 * 0.72);
            c = ScaleDetail.control(m, true, 42, 175);
            ok("aim: 28 % → lose, " + c.fat, c.fat < -8);
        } catch (Exception e) {
            ok("aim: " + e, false);
        }
    }

    /** The weigh-in read back from the unit's memory (1.1.629-ai): users → one user's history → the fresh record. */
    static void lefuMemory() {
        long now = 1796000000000L;
        ScaleLefu.Pull p = new ScaleLefu.Pull(now, 7200000, 82.45);
        java.util.List<byte[]> o = p.start();
        eq("L mem: asks the users", ScaleLink.hexAll(o.get(0)), "05 02 05 00");
        byte[] id = new byte[64];
        byte[] name = "Xbody".getBytes();
        System.arraycopy(name, 0, id, 0, name.length);
        byte[] list = new byte[2 + 1 + 64];
        list[2] = 1;
        System.arraycopy(id, 0, list, 3, 64);
        eq("L mem: list data waits", p.add(list), ScaleLefu.Pull.WAIT, 0);
        eq("L mem: list end → first user", p.add(hex("05 02 05 00")), ScaleLefu.Pull.SEND, 0);
        eq("L mem: one user", p.users.size(), 1, 0);
        eq("L mem: list confirmed", ScaleLink.hexAll(p.out.get(0)), "05 02 05 01");
        eq("L mem: history start", ScaleLink.hexAll(p.out.get(1)), "02 03 07 40 00");
        eq("L mem: id sent", p.add(hex("02 02 07 00")), ScaleLefu.Pull.SEND, 0);
        eq("L mem: id frame", p.out.get(0).length, 66, 0);
        eq("L mem: id end", ScaleLink.hexAll(p.out.get(1)), "02 01 08");
        p.add(hex("02 02 08 00"));
        eq("L mem: read", ScaleLink.hexAll(p.out.get(0)), "02 01 09");
        // two records: an old one (yesterday) and this weigh-in (40 s ago)
        int[] z20 = {126, 2690, 2501, 2223, 2292}, z100 = {62, 2354, 2172, 1972, 2042};
        byte[] batch = new byte[64 + 48 * 2];
        System.arraycopy(id, 0, batch, 0, 64);
        put(batch, 64, now / 1000 - 86400, 8150, z20, z100);
        int[] y20 = {130, 2700, 2510, 2230, 2300}, y100 = {64, 2360, 2180, 1980, 2050};
        put(batch, 64 + 48, now / 1000 - 40, 8245, y20, y100);
        for (int i = 0; i * 100 < batch.length; i++) {      // in 100-byte pieces, the second one sent twice
            int n = Math.min(100, batch.length - i * 100);
            byte[] f = new byte[2 + n];
            f[1] = (byte) i;
            System.arraycopy(batch, i * 100, f, 2, n);
            p.add(f);
            if (i == 1) {
                p.add(f);
            }
        }
        eq("L mem: end of the user → done", p.add(hex("02 02 0a 01")), ScaleLefu.Pull.DONE, 0);
        eq("L mem: end answered", ScaleLink.hexAll(p.out.get(0)), "02 02 0a 00");
        eq("L mem: two records", p.records, 2, 0);
        ok("L mem: this weigh-in found", p.best != null);
        eq("L mem: its trunk 20 kHz", p.best.z20[ScaleProtocol.TRUNK], 130, 0);
        eq("L mem: its right arm 100 kHz", p.best.z100[ScaleProtocol.RIGHT_ARM], 2180, 0);
        eq("L mem: its left leg 20 kHz", p.best.z20[ScaleProtocol.LEFT_LEG], 2230, 0);
        eq("L mem: its weight", p.best.kg, 82.45, 0.001);
        ScaleLefu.Reader r = new ScaleLefu.Reader();
        r.kg = 82.45;
        r.take(p.best);
        ok("L mem: reading carries the segments", r.reading().z20[ScaleProtocol.TRUNK] > 0);
        // only an old record → nothing
        ScaleLefu.Pull q = new ScaleLefu.Pull(now, 0, 82.45);
        q.start();
        q.add(list);
        q.add(hex("05 02 05 00"));
        q.add(hex("02 02 07 00"));
        q.add(hex("02 02 08 00"));
        byte[] old = new byte[64 + 48];
        put(old, 64, now / 1000 - 3600, 8245, z20, z100);
        byte[] f = new byte[2 + old.length];
        System.arraycopy(old, 0, f, 2, old.length);
        q.add(f);
        q.add(hex("02 02 0a 01"));
        ok("L mem: an hour-old record is not this weigh-in", q.best == null);
        // no users on the unit → done at once
        ScaleLefu.Pull e = new ScaleLefu.Pull(now, 0, 82);
        e.start();
        e.add(new byte[] {0, 0, 0});
        eq("L mem: no users → done", e.add(hex("05 02 05 00")), ScaleLefu.Pull.DONE, 0);
        // a replay is caught by the signature
        ScaleLefu.Reader a = new ScaleLefu.Reader(), b = new ScaleLefu.Reader();
        a.take(p.best);
        b.take(p.best);
        eq("L mem: same impedances → same signature", a.signature(), b.signature());
    }

    static void put(byte[] b, int at, long time, int kg100, int[] z20, int[] z100) {
        for (int i = 0; i < 4; i++) {
            b[at + i] = (byte) (time >> (8 * i));
        }
        b[at + 4] = (byte) kg100;
        b[at + 5] = (byte) (kg100 >> 8);
        b[at + 6] = 80;
        b[at + 7] = 0;
        int[] seg = {ScaleProtocol.RIGHT_ARM, ScaleProtocol.LEFT_ARM, ScaleProtocol.TRUNK, ScaleProtocol.RIGHT_LEG,
                ScaleProtocol.LEFT_LEG};
        for (int k = 0; k < 5; k++) {
            long w20 = ScaleLefu.encode(z20[seg[k]], 0x5A3 + k), w100 = ScaleLefu.encode(z100[seg[k]], 0x2C7 + k);
            for (int i = 0; i < 4; i++) {
                b[at + 8 + k * 8 + i] = (byte) (w20 >> (8 * i));
                b[at + 12 + k * 8 + i] = (byte) (w100 >> (8 * i));
            }
        }
    }

    static void lefuReal() {
        ScaleLefu.Reader r = new ScaleLefu.Reader();
        r.product = 5;
        String[] fr = {
            "01 0d 01 00 0d 20 00 00 00 00 00 00 00 00 00", "01 0d 01 00 f9 1f 00 00 00 00 00 00 00 00 00",
            "01 0d 05 00 f9 1f 00 00 00 00 00 00 00 00 00", "01 0d 15 00 f9 1f 00 00 00 00 00 00 00 00 00",
            "02 12 03 00 67 01 ea 00 64 bc 7d 40 2e 69 f0 21 e6 2a 39 10",
            "02 12 0c 00 fb dd 65 60 ce 31 92 00 97 fc a1 01 5c 3a 99 10",
            "02 0a 10 00 dc f4 2a 70 b1 4c 69 40", "01 0d 65 00 f9 1f 00 00 00 14 06 03 64 00 00",
            "01 0d a5 00 f9 1f 00 55 00 14 06 03 64 00 00"};
        int last = 0;
        for (String f : fr) {
            last = r.add(hex(f));
        }
        eq("L real: weight kg", (int) Math.round(r.kg * 100), 8185, 0);
        ok("L real: five segments", r.complete8());
        eq("L real: heart rate", r.bpm, 85, 0);
        eq("L real: trunk 20 kHz", r.z20[ScaleProtocol.TRUNK], 126, 0);
        eq("L real: right arm 20 kHz", r.z20[ScaleProtocol.RIGHT_ARM], 2501, 0);
        eq("L real: left leg 100 kHz", r.z100[ScaleProtocol.LEFT_LEG], 1972, 0);
        eq("L real: complete frame → done", r.add(hex("01 0d a5 80 f9 1f 00 55 00 14 06 03 64 00 00")),
                ScaleLefu.Reader.DONE, 0);
        ok("L real: last state " + last, last == ScaleLefu.Reader.LIVE || last == ScaleLefu.Reader.NONE);
        // the same body on Unique Health's sheet (owner, male 40, 175 cm, 81.85 kg): TBW 55.0 kg, fat 9.9–11.1 %
        ScaleProtocol.Reading m = r.reading();
        eq("L real: BH270 water = Unique Health 55.0 kg", ScaleLefu.tbw(m, 175), 55.0, 0.15);
        java.util.List<Double> lr = new java.util.ArrayList<Double>();
        for (int i : new int[] {ScaleProtocol.LEFT_ARM, ScaleProtocol.RIGHT_ARM, ScaleProtocol.LEFT_LEG,
                ScaleProtocol.RIGHT_LEG}) {
            lr.add(m.z100[i] / m.z20[i]);
        }
        ok("L real: limbs' ρ 0.85–0.90 (decode right) " + lr, java.util.Collections.min(lr) > 0.85
                && java.util.Collections.max(lr) < 0.90);
        try {
            org.json.JSONObject e = ScaleModel.entry(m, true, 40, 175, 1764700000000L, new ScaleModel.State());
            ScaleDetail.Zone[] z = ScaleDetail.zones(e, true, 40, 175);
            System.out.println("  L real zones: trunk " + Math.round(z[0].fatPct) + " % arms " + Math.round(z[1].fatPct)
                    + "/" + Math.round(z[2].fatPct) + " legs " + Math.round(z[3].fatPct) + "/" + Math.round(z[4].fatPct));
            ok("L real: 14 % body fat, visceral 3 → no zone high (was trunk 157 %)",
                    (z[ScaleProtocol.TRUNK].fatStatus == ScaleDetail.S_STD
                    || z[ScaleProtocol.TRUNK].fatStatus == ScaleDetail.S_GOOD)
                    && z[ScaleProtocol.LEFT_LEG].fatStatus != ScaleDetail.S_HIGH
                    && z[ScaleProtocol.LEFT_LEG].fatStatus != ScaleDetail.S_VERY_HIGH);
            boolean alarm = false;
            for (ScaleDetail.Row x : ScaleDetail.rows(e, true, 40, 175)) {
                alarm |= (x.key.equals("bmi") || x.key.equals("obes") || x.key.equals("w"))
                        && x.status != ScaleDetail.S_STD;
                alarm |= x.bg.contains("затлъст");
            }
            ok("L real: normal fat → no overweight / obesity anywhere (BMI 26.7 by muscle)", !alarm);
        } catch (org.json.JSONException x) {
            ok("L real entry " + x, false);
        }
    }

    /** Explanations per value: water retention found where it sits, against the client's own baseline. */
    static void explain() {
        double[] z20 = {12.6, 269.0, 250.1, 222.3, 229.2}, z100 = {6.2, 235.4, 217.2, 197.2, 204.2};
        try {
            long t0 = 1764662400000L;   // mornings, same hour
            org.json.JSONArray h = new org.json.JSONArray();
            ScaleModel.State st = new ScaleModel.State();
            for (int d = 0; d < 3; d++) {
                h.put(ScaleModel.entry(reading(81.8, Double.NaN, z20, z100), true, 40, 175, t0 + d * 86400000L, st));
            }
            double[] legs = z100.clone();
            legs[ScaleProtocol.LEFT_LEG] *= 1.035;
            legs[ScaleProtocol.RIGHT_LEG] *= 1.035;
            h.put(ScaleModel.entry(reading(81.9, Double.NaN, z20, legs), true, 40, 175, t0 + 3 * 86400000L, st));
            String e = ScaleExplain.plain(ScaleExplain.of("ecw", h, 3, true, 40, 175, true));
            ok("explain: legs only → gravity / standing", e.contains("само в краката"));
            double[] all = z100.clone();
            for (int i = 0; i < 5; i++) {
                all[i] *= 1.035;
            }
            h.put(ScaleModel.entry(reading(82.6, Double.NaN, z20, all), true, 40, 175, t0 + 4 * 86400000L, st));
            e = ScaleExplain.plain(ScaleExplain.of("ecw", h, 4, true, 40, 175, true));
            ok("explain: whole body → salt, sleep, illness; inflammation not diagnosed",
                    e.contains("цялото тяло") && e.contains("не може да каже"));
            double[] arm = z100.clone();
            arm[ScaleProtocol.RIGHT_ARM] *= 1.04;
            h.put(ScaleModel.entry(reading(81.8, Double.NaN, z20, arm), true, 40, 175, t0 + 5 * 86400000L, st));
            e = ScaleExplain.plain(ScaleExplain.of("icw", h, 5, true, 40, 175, true));
            ok("explain: one arm → local (load, knock, inflammation)", e.contains("локално") && e.contains("дясната ръка"));
            String[] keys = {"fat", "subc", "visc", "muscle", "skel", "lean", "almi", "bal", "water", "prot", "bone",
                "w", "bmi", "obes", "bmr", "dci", "page", "score", "hr"};
            boolean all9 = true;
            for (String k : keys) {
                all9 &= !ScaleExplain.of(k, h, 5, true, 40, 175, true).isEmpty()
                        && !ScaleExplain.of(k, h, 5, true, 40, 175, false).isEmpty();
            }
            ok("explain: every value has a personal text (bg + en)", all9);
            String pg = ScaleExplain.plain(ScaleExplain.of("page", h, 5, true, 40, 175, true));
            System.out.println("  explain page: " + pg.replace('\n', ' ').substring(0, Math.min(260, pg.length())));
            ok("explain: body age lists its parts", pg.contains("По мазнините") && pg.contains("По мускулите"));
        } catch (Exception x) {
            ok("explain " + x, false);
        }
    }

    static void lefuAuth() {
        String mac = "88:4A:18:80:31:49";
        byte[] raw = new byte[40];
        new java.util.Random(7).nextBytes(raw);
        eq("L base64 = java.util.Base64", ScaleLefu.b64(raw), java.util.Base64.getEncoder().encodeToString(raw));
        ok("L base64 back", java.util.Arrays.equals(ScaleLefu.unb64(ScaleLefu.b64(raw)), raw));
        String key = ScaleLefu.key(mac);
        ok("L key = MD5(MAC) hex", key.length() == 32 && key.equals(key.toLowerCase()));
        eq("L needs auth bit 5", ScaleLefu.needsAuth(hex("02 01 06 0a ff c0 ff 11 22 33 44 55 66 21")), 1, 0);
        eq("L no auth", ScaleLefu.needsAuth(hex("02 01 06 0a ff c0 ff 11 22 33 44 55 66 01")), 0, 0);
        eq("L auth unknown", ScaleLefu.needsAuth(hex("02 01 06")), -1, 0);
        ScaleLefu.Auth a = new ScaleLefu.Auth(mac, "0123456789abcde");
        // the unit: reassemble C0, decrypt, answer C1 with its token
        String c0 = join(a.start(), 0xC0);
        String got = ScaleLefu.decrypt(c0, key);
        eq("L unit reads C0", got, "0123456789abcde");
        java.util.List<byte[]> c1 = ScaleLefu.packets(ScaleLefu.encrypt("unit-token-42xx", key), 0xC1);
        ok("L C1 is several packets ≤ 20 B", c1.size() >= 2 && c1.get(0).length <= 20);
        int r = ScaleLefu.Auth.WAIT;
        for (byte[] p : c1) {
            r = a.add(p);
        }
        ok("L C1 → send C2", r == ScaleLefu.Auth.SEND && a.out != null);
        eq("L unit reads C2", ScaleLefu.decrypt(join(a.out, 0xC2), key), "0123456789abcde_unit-token-42xx");
        boolean xor = true;
        for (byte[] p : a.out) {
            byte x = 0;
            for (int i = 0; i < p.length - 1; i++) {
                x ^= p[i];
            }
            xor &= x == p[p.length - 1] && (p[0] & 0xFF) == 0xC2 && (p[3] & 0xFF) == ScaleLefu.bytesOf(ScaleLefu.encrypt(
                    "0123456789abcde_unit-token-42xx", key)).length;
        }
        ok("L packet head / total / XOR", xor);
        eq("L C3 accepted", a.add(hex("c3 01 00 01 00 c3")), ScaleLefu.Auth.OK, 0);
        eq("L C3 refused", a.add(hex("c3 01 00 01 01 c2")), ScaleLefu.Auth.REFUSED, 0);
    }

    static String join(java.util.List<byte[]> ps, int head) {
        StringBuilder b = new StringBuilder();
        for (byte[] p : ps) {
            if ((p[0] & 0xFF) == head) {
                b.append(ScaleLefu.hexOf(p, 4, p.length - 1));
            }
        }
        return b.toString();
    }

    static byte[] lefuZ(int mask, double a20, double a100, double b20, double b100) {
        byte[] f = new byte[20];
        f[0] = 0x02;
        f[1] = 0x12;
        f[2] = (byte) mask;
        f[3] = 0x05;
        double[] v = {a20, a100, b20, b100};
        for (int i = 0; i < 4; i++) {
            long w = ScaleLefu.encode((int) Math.round(v[i] * 10), 0x5A3C + i * 977);
            for (int k = 0; k < 4; k++) {
                f[4 + i * 4 + k] = (byte) (w >> (8 * k));
            }
        }
        return f;
    }


    /** The owner's real PS577 weigh-in (175 cm, 81.85 kg) — the base the population is scaled from. */
    static ScaleProtocol.Reading ownerLefu() {
        ScaleLefu.Reader r = new ScaleLefu.Reader();
        r.product = 5;
        for (String f : new String[] {"01 0d 15 00 f9 1f 00 00 00 00 00 00 00 00 00",
                "02 12 03 00 67 01 ea 00 64 bc 7d 40 2e 69 f0 21 e6 2a 39 10",
                "02 12 0c 00 fb dd 65 60 ce 31 92 00 97 fc a1 01 5c 3a 99 10",
                "02 0a 10 00 dc f4 2a 70 b1 4c 69 40"}) {
            r.add(hex(f));
        }
        return r.reading();
    }

    /**
     * 1.1.633-ai, owner: "every value must have a medical / physiological logic — no strange cases for other people,
     * ages, sexes". A population scaled from a real weigh-in (Z ∝ h² / FFM per zone; the limbs' own factor), each
     * through the whole chain, and the rules that must hold between the values.
     */
    static void population() {
        ScaleProtocol.Reading base = ownerLefu();
        // name, male, age, h, w, FFMI, arms ×, legs ×  (× > 1 = more muscle in that zone than typical)
        Object[][] ps = {
            {"♂ 22 average", true, 22, 180, 76.0, 19.0, 1.0, 1.0},
            {"♂ 45 average", true, 45, 176, 80.0, 18.8, 1.0, 1.0},
            {"♂ 75 average", true, 75, 172, 76.0, 17.8, 0.95, 0.95},
            {"♂ 30 athlete", true, 30, 182, 92.0, 22.5, 1.1, 1.0},
            {"♂ 35 lean runner", true, 35, 178, 64.0, 17.6, 0.85, 1.1},
            {"♂ 50 obese", true, 50, 175, 115.0, 20.5, 1.0, 1.0},
            {"♂ 80 sarcopenic", true, 80, 170, 64.0, 15.8, 0.9, 0.85},
            {"♀ 22 average", false, 22, 166, 58.0, 15.3, 1.0, 1.0},
            {"♀ 45 average", false, 45, 164, 66.0, 15.6, 1.0, 1.0},
            {"♀ 70 average", false, 70, 160, 66.0, 15.2, 0.95, 0.95},
            {"♀ 28 fit", false, 28, 168, 61.0, 16.6, 1.05, 1.05},
            {"♀ 25 thin", false, 25, 170, 50.0, 14.2, 0.95, 0.95},
            {"♀ 55 obese", false, 55, 162, 98.0, 17.3, 1.0, 1.0},
            {"♀ 78 sarcopenic", false, 78, 156, 50.0, 12.8, 0.9, 0.85},
        };
        double ffm0 = 70.8;
        for (Object[] p : ps) {
            String n = (String) p[0];
            boolean male = (Boolean) p[1];
            int age = (Integer) p[2], h = (Integer) p[3];
            double w = (Double) p[4], ffmi = (Double) p[5], fa = (Double) p[6], fl = (Double) p[7];
            double ffm = ffmi * h * h / 10000.0;
            ScaleProtocol.Reading r = new ScaleProtocol.Reading();
            r.result = true;
            r.weightKg = w;
            r.scaleFatPct = Double.NaN;
            for (int i = 0; i < 5; i++) {
                double k = (h / 175.0) * (h / 175.0) * ffm0 / ffm;
                k /= i == ScaleProtocol.LEFT_ARM || i == ScaleProtocol.RIGHT_ARM ? fa
                        : i == ScaleProtocol.TRUNK ? 1 : fl;
                r.z20[i] = base.z20[i] * k;
                r.z100[i] = base.z100[i] * k;
            }
            try {
                org.json.JSONObject e = ScaleModel.entry(r, male, age, h, 1764700000000L, new ScaleModel.State());
                java.util.Map<String, Integer> st = new java.util.HashMap<String, Integer>();
                StringBuilder sb = new StringBuilder("  " + n + ": ");
                for (ScaleDetail.Row x : ScaleDetail.rows(e, male, age, h)) {
                    st.put(x.key, x.status);
                    if (java.util.Arrays.asList("fat", "obes", "bmi", "muscle", "skel", "visc", "almi", "water", "prot", "bone",
                            "w")
                            .contains(x.key)) {
                        sb.append(x.key).append(" ").append(x.value()).append(x.status >= 0
                                ? "[" + ScaleDetail.statusBg(x.status) + "] " : " ");
                    }
                }
                ScaleDetail.Zone[] z = ScaleDetail.zones(e, male, age, h);
                sb.append("\n      zones fat");
                for (int i : ScaleDetail.ORDER) {
                    sb.append(" ").append(Math.round(z[i].fatPct)).append(ScaleDetail.statusBg(z[i].fatStatus)
                            .substring(0, 2));
                }
                sb.append(" · muscle");
                for (int i : ScaleDetail.ORDER) {
                    sb.append(" ").append(Math.round(z[i].musPct)).append(ScaleDetail.statusBg(z[i].musStatus)
                            .substring(0, 2));
                }
                System.out.println(sb);
                int fs = st.containsKey("fat") ? st.get("fat") : -1;
                boolean fatNormal = fs == ScaleDetail.S_STD || fs == ScaleDetail.S_GOOD || fs == ScaleDetail.S_LOW;
                boolean fatHigh = fs == ScaleDetail.S_HIGH || fs == ScaleDetail.S_VERY_HIGH;
                int zoneFatHigh = 0, musLow = 0, musGood = 0;
                for (int i = 0; i < 5; i++) {
                    zoneFatHigh += z[i].fatStatus == ScaleDetail.S_HIGH || z[i].fatStatus == ScaleDetail.S_VERY_HIGH
                            ? 1 : 0;
                    musLow += z[i].musStatus == ScaleDetail.S_LOW ? 1 : 0;
                    musGood += z[i].musStatus == ScaleDetail.S_GOOD ? 1 : 0;
                }
                Integer ob = st.get("obes");
                if (fatNormal) {
                    ok(n + ": normal body fat → no zone fat high", zoneFatHigh == 0);
                    ok(n + ": normal body fat → weight vs standard not high", ob != null
                            && ob != ScaleDetail.S_HIGH && ob != ScaleDetail.S_VERY_HIGH);
                }
                if (fatHigh) {
                    ok(n + ": high body fat → the trunk shows it", z[ScaleProtocol.TRUNK].fatStatus
                            == ScaleDetail.S_HIGH || z[ScaleProtocol.TRUNK].fatStatus == ScaleDetail.S_VERY_HIGH);
                    ok(n + ": high body fat → weight vs standard above normal", ob != null
                            && (ob == ScaleDetail.S_HIGH || ob == ScaleDetail.S_VERY_HIGH));
                }
                ok(n + ": skeletal / protein / bone / water never contradict the muscle", st.get("skel").equals(
                        st.get("muscle")) && st.get("prot").equals(st.get("muscle"))
                        && st.get("bone") == ScaleDetail.S_NONE && (st.get("water") == ScaleDetail.S_STD
                        || st.get("water") == ScaleDetail.S_NONE));
                for (ScaleDetail.Metric x : ScaleDetail.metrics(e, male, age, h, true)) {
                    if (x.norm != null && x.status >= 0 && java.util.Arrays.asList("muscle", "skel", "lean", "prot",
                            "bone", "water", "obes").contains(x.key)) {
                        int sec = x.norm.sector();
                        boolean agree = x.key.equals("water") ? new int[] {ScaleDetail.S_GOOD, ScaleDetail.S_GOOD,
                                ScaleDetail.S_STD, ScaleDetail.S_HIGH, ScaleDetail.S_VERY_HIGH}[sec] == x.status
                                : x.key.equals("obes") ? ScaleDetail.M_BOTH[sec] == x.status
                                : ScaleDetail.M_MORE[sec] == x.status;
                        ok(n + ": tile " + x.key + " bar agrees with its status", agree);
                    }
                }
                double lean = e.optDouble("lean"), fmi = lean / Math.pow(h / 100.0, 2);
                if (fmi >= (male ? 18.3 : 14.9) && !n.contains("obese") && fa >= 1 && fl >= 1) {
                    ok(n + ": normal lean (FFMI " + r1(fmi) + "), typical spread → no zone muscle low", musLow == 0);
                }
                if (fmi < (male ? 16.5 : 13.5)) {
                    ok(n + ": low lean (FFMI " + r1(fmi) + ") → muscle low in the zones", musLow >= 3);
                    ok(n + ": low lean → no zone 'excellent' muscle", musGood == 0);
                }
            } catch (org.json.JSONException x) {
                ok(n + " " + x, false);
            }
        }
    }

    /** Each scale in its own terms (1.1.644-ai): the PS577 mapped into the P1's, kinds kept apart. */
    static void devices644() throws Exception {
        double[] p20 = {17.3, 252.0, 234.0, 221.0, 232.0}, p100 = {15.7, 215.5, 199.5, 190.0, 200.0};
        double[] l20 = {12.6, 269.0, 250.1, 222.3, 229.2}, l100 = {6.2, 235.4, 217.2, 197.2, 204.2};
        ScaleProtocol.Reading p1 = reading(81.4, Double.NaN, p20, p100);
        ScaleProtocol.Reading lf = reading(81.85, Double.NaN, l20, l100);
        lf.lefu = 5;
        double fp = ScaleModel.fatPct(p1, true, 40, 175), fl = ScaleModel.fatPct(lf, true, 40, 175);
        System.out.println("  owner on two scales: P1 " + r1(fp) + " %, PS577 " + r1(fl) + " % (BH270 alone "
                + r1(ScaleLefu.fatPct(lf, 175)) + " %)");
        ok("owner: the PS577 agrees with the P1 within 1 point", Math.abs(fp - fl) < 1);
        ScaleProtocol.Reading h = ScaleModel.harmonised(lf);
        eq("PS577 trunk ρ mapped to the P1's", h.z100[0] / h.z20[0], 15.7 / 17.3, 1e-9);
        ok("P1 reading untouched", ScaleModel.harmonised(p1) == p1);
        ok("BH270 keeps the native trunk", Math.abs(ScaleLefu.fatPct(lf, 175) - 8.2) < 0.3);
        // ECW: the same body reads the same share on both
        org.json.JSONObject ep = ScaleModel.entry(p1, true, 40, 175, 1764662400000L, new ScaleModel.State());
        org.json.JSONObject el = ScaleModel.entry(lf, true, 40, 175, 1764662400000L, new ScaleModel.State());
        System.out.println("  ECW: P1 " + r1(ScaleDetail.ecwPct(ep)) + " %, PS577 " + r1(ScaleDetail.ecwPct(el)) + " %");
        ok("ECW within 1 point across the scales", Math.abs(ScaleDetail.ecwPct(ep) - ScaleDetail.ecwPct(el)) < 1);
        eq("kind stored", el.getString("dev").charAt(0), 'L', 0);
        // a change of scale restarts the filter (no smoothing across two devices)
        ScaleModel.State st = new ScaleModel.State();
        long t = 1764662400000L;
        ScaleModel.entry(p1, true, 40, 175, t, st);
        ScaleModel.entry(p1, true, 40, 175, t + 86400000L, st);
        ok("same scale: smoothing goes on", !st.restarted);
        ScaleModel.entry(lf, true, 40, 175, t + 2 * 86400000L, st);
        ok("another scale: the filter restarts", st.restarted && st.dev == 'L');
        // readiness: the PS577's baseline only from PS577 weigh-ins
        org.json.JSONArray hist = new org.json.JSONArray();
        ScaleModel.State s2 = new ScaleModel.State();
        for (int d = 0; d < 3; d++) {
            hist.put(ScaleModel.entry(p1, true, 40, 175, t + d * 86400000L, s2));
        }
        hist.put(ScaleModel.entry(lf, true, 40, 175, t + 3 * 86400000L, s2));
        ok("readiness: no baseline from the other scale", ScaleInsight.readiness(hist, 3).base == 0);
    }

    /** The principles by sex, age and input (1.1.643-ai). */
    static void audit643() throws Exception {
        String[] n5 = {"a", "b", "c", "d", "e"};
        double[] z20 = {17.3, 252.0, 234.0, 221.0, 232.0}, z100 = {15.7, 215.5, 199.5, 190.0, 200.0};
        // 1. visceral: the same fat, a woman ≈ half the man's grade before 45, ¾ after 55
        ScaleProtocol.Reading r = reading(70, Double.NaN, z20, z100);
        ScaleBody vm = ScaleBody.withFat(r, true, 35, 165, 35), vf = ScaleBody.withFat(r, false, 35, 165, 35),
                vo = ScaleBody.withFat(r, false, 60, 165, 35);
        System.out.println("  visceral at 70 kg / 35 %: man " + vm.visceral + ", woman 35 " + vf.visceral + ", woman 60 "
                + vo.visceral);
        ok("visceral: a woman of 35 with 35 % is not 'high' (" + vf.visceral + ")", vf.visceral < 10);
        ok("visceral: woman ≈ half the man's", Math.abs(vf.visceral - vm.visceral * 0.5) <= 1);
        ok("visceral: after menopause more", vo.visceral > vf.visceral);
        eq("visceral factor 50", ScaleBody.visceralSex(false, 50), 0.625, 1e-9);
        // 2. water: judged by the measured split
        org.json.JSONObject wm = new org.json.JSONObject();
        wm.put("water", 50.0);
        org.json.JSONArray a20 = new org.json.JSONArray(), a100 = new org.json.JSONArray();
        for (int i = 0; i < 5; i++) {
            a20.put(z20[i]);
            a100.put(z100[i]);
        }
        wm.put("z20", a20);
        wm.put("z100", a100);
        double ecw = ScaleDetail.ecwPct(wm);
        ScaleInsight.Norm wn = ScaleInsight.waterNorm(wm, true, n5);
        ok("water: typical split → balanced (ECW " + r1(ecw) + ")", wn.sector() == 2 && ecw >= 36 && ecw <= 39);
        org.json.JSONObject wx = new org.json.JSONObject(wm.toString());
        org.json.JSONArray hi100 = new org.json.JSONArray();
        for (int i = 0; i < 5; i++) {
            hi100.put(z20[i] * 0.97);
        }
        wx.put("z100", hi100);
        ok("water: swelling → raised (" + r1(ScaleDetail.ecwPct(wx)) + ")", ScaleInsight.waterNorm(wx, true, n5).sector() >= 3);
        wx.put("f1", 1);
        ok("water: one frequency → no verdict", ScaleInsight.waterNorm(wx, true, n5).sector() < 0);
        // 3. subcutaneous follows the fat's verdict (65-year-old man at 24 %: fat normal → subc normal)
        org.json.JSONObject sm = comp(80, 24, 40);
        sm.put("subc", (24 * -0.0002 + 0.72) * 24);
        int fatSt = -1, subSt = -2;
        for (ScaleDetail.Row x : ScaleDetail.rows(sm, true, 65, 175)) {
            if (x.key.equals("fat")) fatSt = x.status;
            if (x.key.equals("subc")) subSt = x.status;
        }
        ok("subc = fat's verdict (65 y man, 24 %)", fatSt == subSt && fatSt == ScaleDetail.S_STD);
        for (ScaleDetail.Metric x : ScaleDetail.metrics(sm, true, 65, 175, true)) {
            if (x.key.equals("subc")) ok("subc tile = fat's verdict", x.status == ScaleDetail.S_STD);
        }
        // 4. Gallagher by equation: the table to ±0.6, no jump on a birthday
        eq("Gallagher ♂30 BMI 25", ScaleInsight.gallagher(true, 30, 25), 20, 0.6);
        eq("Gallagher ♂50 BMI 30", ScaleInsight.gallagher(true, 50, 30), 28, 0.6);
        eq("Gallagher ♀70 BMI 18.5", ScaleInsight.gallagher(false, 70, 18.5), 24, 0.6);
        eq("Gallagher ♀30 BMI 30", ScaleInsight.gallagher(false, 30, 30), 39, 0.6);
        double j = ScaleInsight.fatNorm(21, true, 40, n5).edges[3] - ScaleInsight.fatNorm(21, true, 39, n5).edges[3];
        ok("fat norm: no jump on the 40th birthday (" + r1(j) + ")", j > 0 && j < 0.2);
        // 6. under 18: values, no verdicts
        org.json.JSONObject km = comp(60, 30, 40);
        boolean none = true;
        for (ScaleDetail.Row x : ScaleDetail.rows(km, false, 15, 165)) none &= x.status == ScaleDetail.S_NONE;
        ok("under 18: no verdicts in the report", none);
        boolean noBars = true;
        for (ScaleDetail.Metric x : ScaleDetail.metrics(km, false, 15, 165, true)) noBars &= x.norm == null;
        ok("under 18: no bars in the analysis", noBars);
        ok("under 18: fat not placed", ScaleInsight.fatNorm(30, false, 15, n5).sector() < 0);
        ok("under 18: no healthy-weight target", Double.isNaN(ScaleDetail.control(km, false, 15, 165).target));
        org.json.JSONArray kh = new org.json.JSONArray();
        kh.put(km);
        boolean noBody = true;
        for (ScaleInsight.Advice x : ScaleInsight.advice(kh, 0, false, 15, 165)) noBody &= x.kind != ScaleInsight.K_BODY;
        ok("under 18: no body advice", noBody);
        ok("adult 18", ScaleInsight.fatNorm(30, false, 18, n5).sector() >= 0);
        // 7. men: a lean-rich body is judged by the impedance, not by its weight
        ScaleProtocol.Reading heavy = reading(95, Double.NaN, z20, z100);
        double res = ScaleModel.r50(z20, z100);
        double sun = 100 * (95 - ScaleModel.ffmSun(true, 180, 95, res)) / 95;
        double ffmi = ScaleModel.ffmSun(true, 180, 95, res) / (1.8 * 1.8);
        double got = ScaleModel.fatPct(heavy, true, 35, 180);
        System.out.println("  man 180 cm / 95 kg, FFMI " + r1(ffmi) + ": Sun " + r1(sun) + " %, WLA25 "
                + r1(ScaleBody.of(heavy, true, 35, 180).fatPct) + " %, model " + r1(got) + " %");
        ok("muscular man: model = Sun (FFMI ≥ 21)", ffmi < 21 || Math.abs(got - sun) < 1e-9);
    }

    public static void main(String[] a) throws Exception {
        lefu();
        xsCommands();
        xs();
        senssun();
        algorithms();
        advice();
        ownerReport();
        model();
        session();
        sources();
        bodyType();
        genB();
        genA();
        genB20();
        misc();
        insight();
        population();
        audit643();
        devices644();
        System.out.println((fails == 0 ? "OK" : "FAILED") + " scale-sim: " + (checks - fails) + "/" + checks);
        if (fails > 0) {
            System.exit(1);
        }
    }
}
