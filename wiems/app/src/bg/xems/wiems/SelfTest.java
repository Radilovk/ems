package bg.xems.wiems;

/**
 * v1.47 — the automatic, zero-current program-shape self-test.
 *
 * <p>Field finding (reports #56–#63): our app only ever started this WiEMS unit with low-frequency, long-work
 * programs (7 Hz, 20 s work = Кардио / passive), and the unit refuses exactly those with "02"; the vendor app only
 * ever ran it at 84–92 Hz / 4 s. The unit accepts every arm write and refuses only the run, so it is not the counter,
 * the start sequence or our encoding — it is the shape. But we could never isolate WHICH part of the shape (the low
 * frequency, the long work phase, or their combination), because the trainer kept launching 7 Hz programs and never
 * the vendor-proven 80 Hz / 4 s.
 *
 * <p>This orchestrator settles it without the trainer. On link (first time per unit, and again after an app update)
 * it drives the unit through four program shapes — the 2×2 of {7, 80} Hz × {4, 20} s work, plus the vendor control —
 * each armed with the vendor's exact double-arm recipe but at ZERO current (nothing reaches the body), and records
 * whether the unit ran ("01") or refused ("02") each. From the 2×2 it states the cause. The host logs the result and
 * sends the report automatically; the trainer only sees a short note.
 *
 * <p>The rest characteristic is held constant across all four shapes (5 Hz, 100 % — the vendor's rest shape), so the
 * ONLY thing that changes between shapes is the program bytes (Hz / work). It drives {@link Session}'s real start
 * machinery (so the recipe is identical to a real start) — {@link Session#selfTestShape} arms one shape, and the
 * unit's first answer is the verdict.
 */
final class SelfTest {

    static final class Shape {
        final String name;
        final Session.Program p;

        Shape(String name, int hz, int on, int off) {
            this.name = name;
            Session.Program q = new Session.Program();
            q.hz = hz;
            q.onS = on;
            q.offS = off;
            q.cont = false;
            q.dbl = true;           // rest char = 5 Hz, 100 % (the vendor's rest shape) — the same for every shape
            q.dblHz = 5;
            q.dblPct = 100;
            q.rampMs = 0;
            q.downS = 0;
            q.totalS = 60;
            this.p = q;
        }
    }

    /** A = the vendor's proven shape (control), then the 2×2 that isolates frequency vs. work length. */
    private final Shape[] shapes = {
            new Shape("вендор 80 Hz · 4 s", 80, 4, 2),
            new Shape("80 Hz · 20 s работа", 80, 20, 4),
            new Shape("7 Hz · 4 s работа", 7, 4, 8),
            new Shape("Кардио 7 Hz · 20 s", 7, 20, 10),
    };
    private final int[] code = new int[shapes.length];   // −1 pending, 0 silent, 1 ran, ≥ 2 refused with that code
    private int idx = -1;
    private boolean active, done, waiting;
    private long gapUntil;

    /** The settle between one shape stopping and the next arming (let the stop drain). */
    static final long GAP_MS = 1200;

    boolean active() {
        return active;
    }

    /** Begin: arm the first shape. The host has checked this is a WiEMS unit, linked, idle, run notifications on. */
    void start(Session s, long now) {
        if (active) return;
        for (int i = 0; i < code.length; i++) code[i] = -1;
        idx = 0;
        active = true;
        done = false;
        waiting = false;
        s.selfTestShape(shapes[0].p, now);
    }

    /** A ▶ tap, a lost link or a pause took over — drop the test (the host leaves the unit stopped). */
    void cancel() {
        active = false;
        waiting = false;
    }

    /** Ticked by the host after {@link Session#tick}: take the resolved verdict, arm the next shape after a settle. */
    void tick(Session s, long now) {
        if (!active) return;
        if (waiting) {                                   // between shapes: let the stop drain, then arm the next
            if (now < gapUntil || s.busy() || s.inFlight()) return;
            waiting = false;
            s.selfTestShape(shapes[idx].p, now);
            return;
        }
        int v = s.takeSelfTestVerdict();
        if (v < 0) return;                               // still trying this shape
        code[idx] = v;
        idx++;
        if (idx >= shapes.length) {                      // all shapes done — stop the unit, the host reports
            s.endSelfTest();
            active = false;
            done = true;
            return;
        }
        waiting = true;
        gapUntil = now + GAP_MS;
    }

    /** True once, right after the last shape resolved. */
    boolean takeDone() {
        if (!done) return false;
        done = false;
        return true;
    }

    private boolean ran(int i) {
        return code[i] == 1;
    }

    private String line(int i) {
        int c = code[i];
        return shapes[i].name + " → "
                + (c == 1 ? "тръгна ✓" : c == 0 ? "мълчи" : c < 0 ? "?" : "код " + Integer.toHexString(c));
    }

    /** The whole result as lines for the trace and the auto-report. */
    String summary() {
        StringBuilder b = new StringBuilder("WiEMS self-test (zero current):");
        for (int i = 0; i < shapes.length; i++) b.append("\n  ").append(line(i));
        b.append("\n").append(conclusion());
        return b.toString();
    }

    /** One short line naming the cause, from the 2×2: A = 80/4, B = 80/20, C = 7/4, D = 7/20. */
    String conclusion() {
        boolean a = ran(0), b = ran(1), c = ran(2), d = ran(3);
        if (!a && !b && !c && !d)
            return "→ модулът не прие нито една програма — проблемът НЕ е формата (връзка / модул). Изпрати дневника.";
        if (!a)
            return "→ модулът отказа дори вендорската форма (80 Hz / 4 s) — не е програмата, а връзката / модулът.";
        if (d)
            return "→ модулът прие и Кардио формата (7 Hz / 20 s) — „02“ на терен е непостоянно, не е формата.";
        if (b && c)
            return "→ пречи само комбинацията 7 Hz + 20 s работа (поотделно и двете тръгнаха).";
        if (c)
            return "→ пречи дългата (20 s) работна фаза — 7 Hz и 80 Hz тръгнаха с 4 s, отказаха с 20 s.";
        if (b)
            return "→ пречи ниската честота (7 Hz) — 80 Hz тръгна и с 4 s, и с 20 s.";
        return "→ пречат и дългата работа, и ниската честота — всяка поотделно разваля старта (само 80 Hz / 4 s тръгна).";
    }
}
