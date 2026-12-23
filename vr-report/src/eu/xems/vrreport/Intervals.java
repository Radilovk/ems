package eu.xems.vrreport;

import java.util.ArrayList;
import java.util.List;

/**
 * The system's usage events → closed intervals (pure Java, tested on the JVM: vr-report/test). An app in front
 * (kind "app"), the display on ("screen"), the headset on ("power"). An interval still open at the end is not sent:
 * {@link Result#openFrom} is where the next run starts reading again, so it comes whole next time.
 */
final class Intervals {
    static final int FG = 1, BG = 2, SCREEN_ON = 15, SCREEN_OFF = 16, SHUTDOWN = 26, STARTUP = 27;
    static final long MIN_APP_MS = 3000L;
    static final long MAX_MS = 24L * 3600L * 1000L;

    static final class Ev {
        final long t;
        final int type;
        final String pkg;

        Ev(long t, int type, String pkg) {
            this.t = t;
            this.type = type;
            this.pkg = pkg;
        }
    }

    static final class Span {
        final String kind;
        final long start, end;
        final String pkg;

        Span(String kind, long start, long end, String pkg) {
            this.kind = kind;
            this.start = start;
            this.end = end;
            this.pkg = pkg;
        }
    }

    static final class Result {
        final List<Span> spans = new ArrayList<Span>();
        long openFrom;
    }

    private Intervals() {}

    static Result build(List<Ev> evs, long to, String self) {
        Result r = new Result();
        String fg = null;
        long fgAt = -1, scrAt = -1, pwrAt = -1, last = -1;
        for (int i = 0; i < evs.size(); i++) {
            Ev e = evs.get(i);
            if (e.t > to) break;
            switch (e.type) {
                case FG:
                    if (e.pkg == null || e.pkg.equals(fg)) break;
                    if (fg != null) add(r, "app", fgAt, e.t, fg, self);
                    fg = e.pkg;
                    fgAt = e.t;
                    break;
                case BG:
                    if (fg != null && fg.equals(e.pkg)) {
                        add(r, "app", fgAt, e.t, fg, self);
                        fg = null;
                    }
                    break;
                case SCREEN_ON:
                    if (scrAt < 0) scrAt = e.t;
                    break;
                case SCREEN_OFF:
                    if (fg != null) add(r, "app", fgAt, e.t, fg, self);
                    fg = null;
                    if (scrAt >= 0) add(r, "screen", scrAt, e.t, "", self);
                    scrAt = -1;
                    break;
                case SHUTDOWN:
                    if (fg != null) add(r, "app", fgAt, e.t, fg, self);
                    if (scrAt >= 0) add(r, "screen", scrAt, e.t, "", self);
                    if (pwrAt >= 0) add(r, "power", pwrAt, e.t, "", self);
                    fg = null;
                    scrAt = pwrAt = -1;
                    break;
                case STARTUP:
                    // no shutdown before (battery out, crash): what was open ends at the last thing seen
                    long cut = last >= 0 ? last : e.t;
                    if (fg != null) add(r, "app", fgAt, cut, fg, self);
                    if (scrAt >= 0) add(r, "screen", scrAt, cut, "", self);
                    if (pwrAt >= 0) add(r, "power", pwrAt, cut, "", self);
                    fg = null;
                    scrAt = -1;
                    pwrAt = e.t;
                    break;
                default:
                    break;
            }
            last = e.t;
        }
        long open = to;
        if (fg != null) open = Math.min(open, fgAt);
        if (scrAt >= 0) open = Math.min(open, scrAt);
        // an open "power" is not held back: the headset may stay on for days; it is sent at its end
        r.openFrom = open;
        return r;
    }

    private static void add(Result r, String kind, long a, long b, String pkg, String self) {
        if (b <= a) return;
        if ("app".equals(kind) && (b - a < MIN_APP_MS || pkg.equals(self))) return;
        for (long s = a; s < b; s += MAX_MS) r.spans.add(new Span(kind, s, Math.min(b, s + MAX_MS), pkg));
    }
}
