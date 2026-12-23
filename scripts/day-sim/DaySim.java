import com.isaigu.gymapp.wearable.DayCore;

/** wearable/DayCore: what is shown, the levels, and the easing (never harder, never a strength). */
public class DaySim {
    static int bad, n;
    static final long NOW = 1800000000000L, H = 3600000L;

    static void ok(boolean c, String w) {
        n++;
        if (!c) {
            bad++;
            System.out.println("FAIL " + w);
        }
    }

    static DayCore.In in() {
        DayCore.In i = new DayCore.In();
        i.now = NOW;
        i.at = NOW - H;
        i.today = true;
        return i;
    }

    static int lv(DayCore.In i, int k) {
        DayCore.Line l = DayCore.read(i).get(k);
        return l == null ? 0 : l.level;
    }

    public static void main(String[] a) {
        ok(DayCore.read(in()).lines.isEmpty() && DayCore.read(in()).overall == 0, "nothing known, nothing shown");
        DayCore.In i = in();
        i.rhr = 60;
        i.hrv = 45;
        i.steps = 9000;
        ok(DayCore.read(i).lines.isEmpty(), "no usual level to compare with: not shown");
        i.rhr14 = 55; i.hrv14 = 50; i.steps7 = 8000;
        ok(lv(i, DayCore.PULSE) == 3 && lv(i, DayCore.HRV) == 4 && lv(i, DayCore.STEPS) == 4, "levels against the usual");
        i.rhr = 95;
        ok(lv(i, DayCore.PULSE) == 0, "a pulse 40 above the usual is not believed");
        i = in(); i.sleep = 1.2;
        ok(lv(i, DayCore.SLEEP) == 0, "1.2 h: the tracking broke off");
        double[] s = {8, 6.5, 6, 5, 4};
        for (int k = 0; k < 5; k++) { i.sleep = s[k]; ok(lv(i, DayCore.SLEEP) == 5 - k, "sleep " + s[k]); }
        i.today = false;
        ok(lv(i, DayCore.SLEEP) == 0, "yesterday's night is not last night");
        i.today = true; i.at = NOW - 25 * H;
        ok(lv(i, DayCore.SLEEP) == 0, "older than 24 h");
        i = in(); i.workouts.add(new long[] {NOW - 30 * H, 60, 2});
        ok(lv(i, DayCore.WORKOUT) == 3 && (int) DayCore.read(i).get(DayCore.WORKOUT).before == 30, "a hard hour 30 h ago still counts");
        i.at = NOW - 26 * H; i.today = false;
        ok(lv(i, DayCore.WORKOUT) == 3, "known from the phone's yesterday summary too");
        i = in(); i.workouts.add(new long[] {NOW - 49 * H, 120, 2});
        ok(lv(i, DayCore.WORKOUT) == 0, "49 h ago: out");
        i = in(); i.workouts.add(new long[] {NOW - 20 * H, 25, 2}); i.emsEnd = NOW - 20 * H + 300000L;
        ok(lv(i, DayCore.WORKOUT) == 0 && lv(i, DayCore.EMS) == 2, "the EMS on the client's watch is not a second training");
        i = in(); i.workouts.add(new long[] {NOW - 5 * H, 50, 2});
        ok(lv(i, DayCore.WORKOUT) == 2 && DayCore.read(i).overall == 0, "a hard one: a line, no overall");
        i = in(); i.at = 0; i.emsEnd = NOW - 9 * H;
        ok(lv(i, DayCore.EMS) == 1 && DayCore.read(i).overall == 0, "EMS 9 h ago without a phone");
        i.emsEnd = NOW - 26 * H;
        ok(lv(i, DayCore.EMS) == 3 && DayCore.adapt(DayCore.read(i), 4, 85, 300, 4)[0] == 5, "EMS 26 h ago: a careful step");
        i.emsEnd = NOW - 49 * H;
        ok(lv(i, DayCore.EMS) == 0, "EMS 49 h ago");
        i = in(); i.sleep = 6.5; i.sleep1 = 4.8;
        ok(lv(i, DayCore.SLEEP) == 3, "a second short night weighs more");
        i.sleep1 = 8;
        ok(lv(i, DayCore.SLEEP) == 4, "a good one before does not hide or add");
        i = in(); i.steps = 60; i.steps1 = 21000; i.steps7 = 8000;
        ok(lv(i, DayCore.STEPS) == 2, "a morning hour: yesterday speaks");
        i.steps1 = -1;
        ok(lv(i, DayCore.STEPS) == 0, "60 steps alone say nothing");

        java.util.Random r = new java.util.Random(7);
        for (int t = 0; t < 200000; t++) {
            i = in();
            i.today = r.nextInt(5) > 0;
            i.sleep = r.nextInt(4) == 0 ? Double.NaN : r.nextDouble() * 15;
            i.sleep1 = r.nextInt(3) == 0 ? Double.NaN : r.nextDouble() * 15;
            i.steps1 = r.nextInt(3) == 0 ? -1 : r.nextInt(30000);
            i.rhr = r.nextInt(130); i.rhr14 = r.nextInt(3) == 0 ? 0 : 40 + r.nextInt(50);
            i.hrv = r.nextInt(200); i.hrv14 = r.nextInt(3) == 0 ? 0 : 10 + r.nextInt(120);
            i.steps = r.nextInt(30000); i.steps7 = r.nextInt(3) == 0 ? 0 : r.nextInt(15000);
            if (r.nextBoolean()) i.workouts.add(new long[] {NOW - (long) (r.nextDouble() * 48 * H), r.nextInt(150), r.nextInt(3)});
            if (r.nextInt(3) == 0) i.emsEnd = NOW - (long) (r.nextDouble() * 60 * H);
            DayCore.Out o = DayCore.read(i);
            for (DayCore.Line l : o.lines) if (l.level < 1 || l.level > 5) ok(false, "level " + l.level);
            if (o.overall < 0 || o.overall > 5) ok(false, "overall " + o.overall);
            for (DayCore.Line l : o.lines) if (o.overall > 0 && l.level == 1 && o.overall > 3) ok(false, "a very poor sign averaged away");
            int worst = 5;
            for (DayCore.Line l : o.lines) worst = Math.min(worst, l.level);
            if (o.overall > 0 && o.overall < worst) ok(false, "worse than the worst line");
            int off = 1 + r.nextInt(10), hz = 1 + r.nextInt(120), rise = r.nextInt(3001), on = 1 + r.nextInt(10);
            int[] v = DayCore.adapt(o, off, hz, rise, on);
            if (v.length != 4 || v[0] < off || v[0] > off + 2 || v[1] > hz || v[1] < Math.min(hz, 50) || v[2] < rise
                    || v[2] > 3000 || v[3] > on || v[3] < Math.min(on, 3)) ok(false, "harder: " + java.util.Arrays.toString(v));
            if ((o.lines.isEmpty() || hz < 20) && (v[0] != off || v[1] != hz || v[2] != rise || v[3] != on)) ok(false, "changed for nothing");
        }
        System.out.println("DaySim: " + n + " checks + 200000 random days, " + bad + " failed");
        System.exit(bad > 0 ? 1 : 0);
    }
}
