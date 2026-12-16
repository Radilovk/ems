package com.isaigu.gymapp.wearable.vr;

import java.util.ArrayList;
import java.util.List;

/** The notes of a session, off-device: the ladder, the walking, the summary, the pace; the movement's MET. */
public class CheerSim {
    static int fails;

    static void check(boolean ok, String what) {
        System.out.println((ok ? "  ok   " : "  FAIL ") + what);
        if (!ok) fails++;
    }

    static List<String> run(double kcalPerMin, int minutes, double weight, boolean stopAtEnd) {
        VrCheer.Core c = new VrCheer.Core();
        List<String> out = new ArrayList<String>();
        long t0 = 1_000_000L;
        for (int s = 0; s <= minutes * 60; s++) {
            String n = c.step(t0 + s * 1000L, kcalPerMin * s / 60.0, weight, true);
            if (n != null) out.add(String.format("%5.1f min  %s", s / 60.0, n));
        }
        long t = t0 + minutes * 60_000L;
        if (stopAtEnd) {
            String e = c.end(weight);
            if (e != null) out.add("  end      " + e);
        } else {
            for (int s = 1; s <= 120; s++) {
                String n = c.step(t + s * 1000L, kcalPerMin * minutes, weight, true);
                if (n != null) out.add(String.format("%5.1f min  %s", minutes + s / 60.0, n));
            }
        }
        return out;
    }

    public static void main(String[] a) {
        System.out.println("Ladder: 1..12");
        for (int n = 1; n <= 12; n++) System.out.println("  " + VrCheer.milestone(n) + " kcal = " + VrCheer.sweet(n));
        check(VrCheer.sweet(6).contains("1 парче пица") && VrCheer.milestone(6) == 270, "270 = 1 slice of pizza");
        check(VrCheer.sweet(8).equals("цял шоколад 🍫") && VrCheer.milestone(8) == 540, "540 = a whole chocolate");
        check(VrCheer.sweet(12).equals("2 шоколада 🍫"), "1080 = 2 chocolates");

        System.out.println("\n25 min EMS + boxing, 14 kcal/min, 80 kg (training stopped at the end):");
        List<String> l = run(14, 25, 80, true);
        for (String s : l) System.out.println("  " + s);
        check(l.size() >= 8 && l.size() <= 16, "8–16 notes in 25 min (" + l.size() + ")");
        check(l.get(l.size() - 1).contains("Днес: 350 kcal"), "summary with the total");
        long walks = 0;
        for (String s : l) if (s.contains("ходене") && !s.contains("Днес")) walks++;
        check(walks >= 1 && walks <= 4, "walking now and then (" + walks + ")");

        System.out.println("\n20 min, 8 kcal/min, 60 kg (the kcal stop rising → summary by itself):");
        l = run(8, 20, 60, false);
        for (String s : l) System.out.println("  " + s);
        check(l.get(l.size() - 1).contains("Днес: 160 kcal"), "summary after 90 s quiet");

        // pace: never two notes within a minute
        l = run(40, 15, 80, true);
        double prev = -9;
        boolean gap = true;
        for (String s : l) {
            if (s.trim().startsWith("end")) continue;
            double m = Double.parseDouble(s.trim().split(" ")[0]);
            if (m - prev < 0.99) gap = false;
            prev = m;
        }
        check(gap, "≥ 1 min between notes even at 40 kcal/min");

        // not linked: nothing is spent, the largest reached comes once linked
        VrCheer.Core c = new VrCheer.Core();
        for (int s = 0; s <= 600; s++) c.step(s * 1000L, s * 0.25, 80, false);
        String first = c.step(601_000L, 150.5, 80, true);
        check(first != null && first.contains("135 kcal (3 бисквити"), "after the link: the largest reached (" + first + ")");

        System.out.println("\nMovement (MET):");
        double[] sp = {0, 0.5, 1.5, 2.5, 5};
        for (double v : sp) System.out.println("  hands " + v + " m/s → " + VrMotion.fromSpeed(v));
        int[] pm = {0, 30, 60, 120, 200};
        for (int p : pm) System.out.println("  " + p + " punches/min → " + VrMotion.fromPunches(p));
        check(VrMotion.met(false, 0, false, 0, true) == VrMotion.MET_GAME_ONLY, "a game in front, nothing else → light play");
        check(VrMotion.met(false, 0, false, 0, false) == 0, "no game → 0");
        check(VrMotion.met(true, 2.0, true, 120, true) >= 6, "boxing hard ≥ 6 MET");
        // a pose stream: hands swing 60 cm back and forth at 1 Hz
        VrView v = new VrView();
        for (int i = 0; i < 300; i++) {
            v.atMs = i * 66L;
            int x = (int) Math.round(30 * Math.sin(2 * Math.PI * i * 0.066));
            v.handL[0] = x; v.handR[0] = -x; v.head[1] = 170;
            v.srcL = VrView.SRC_CONTROLLER; v.srcR = VrView.SRC_CONTROLLER;
            VrMotion.onView(v);
        }
        VrCoach.now = 300 * 66L;
        double m = VrMotion.now(false);
        System.out.println("  pose: hands 60 cm at 1 Hz → " + String.format("%.1f", m) + " MET");
        check(m > 3 && m < 6, "a steady swing reads as moderate");

        System.out.println(fails == 0 ? "\nCHEER OK" : "\nCHEER FAILED: " + fails);
        if (fails > 0) System.exit(1);
    }
}
