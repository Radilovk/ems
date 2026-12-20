package eu.xems.vrreport;

import java.util.ArrayList;
import java.util.List;

/** java test: the event → interval rules (vr-report/test/run.sh). */
public final class IntervalsTest {
    static int fails;

    static void eq(Object a, Object b, String what) {
        if (!String.valueOf(a).equals(String.valueOf(b))) {
            fails++;
            System.out.println("FAIL " + what + ": " + a + " != " + b);
        }
    }

    static List<Intervals.Ev> evs(Object... x) {
        List<Intervals.Ev> l = new ArrayList<Intervals.Ev>();
        for (int i = 0; i < x.length; i += 3) l.add(new Intervals.Ev((Long) x[i], (Integer) x[i + 1], (String) x[i + 2]));
        return l;
    }

    static String dump(Intervals.Result r) {
        StringBuilder b = new StringBuilder();
        for (Intervals.Span s : r.spans) b.append(s.kind).append(':').append(s.pkg).append(':').append(s.start).append('-').append(s.end).append(' ');
        return b.toString().trim();
    }

    public static void main(String[] a) {
        // screen on, a game 10 min, another, screen off
        Intervals.Result r = Intervals.build(evs(1000L, 15, null, 2000L, 1, "beat", 602000L, 1, "box", 900000L, 16, null),
                1000000L, "self");
        eq(dump(r), "app:beat:2000-602000 app:box:602000-900000 screen::1000-900000", "plain");
        eq(r.openFrom, 1000000L, "nothing open");
        // still playing at the end: not sent, next run starts at its start
        r = Intervals.build(evs(1000L, 15, null, 2000L, 1, "beat"), 50000L, "self");
        eq(dump(r), "", "open");
        eq(r.openFrom, 1000L, "open from the screen's start");
        // a flicker under 3 s and our own app are left out; BG of another app is ignored
        r = Intervals.build(evs(0L, 1, "a", 1000L, 1, "self", 2000L, 2, "x", 9000L, 2, "self"), 10000L, "self");
        eq(dump(r), "", "short + self");
        // a start without a shutdown: what was open ends at the last event
        r = Intervals.build(evs(0L, 27, null, 10L, 15, null, 20L, 1, "g", 5000L, 2, "g", 9000L, 27, null), 20000L, "self");
        eq(dump(r), "app:g:20-5000 screen::10-5000 power::0-5000", "crash");
        // longer than a day is split
        r = Intervals.build(evs(0L, 15, null, 30L * 3600000L, 16, null), 31L * 3600000L, "self");
        eq(r.spans.size(), 2, "split");
        System.out.println(fails == 0 ? "OK intervals" : fails + " failed");
        if (fails > 0) System.exit(1);
    }
}
