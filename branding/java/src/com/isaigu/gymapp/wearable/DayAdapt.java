package com.isaigu.gymapp.wearable;

import com.isaigu.gymapp.bean.ProgramDataBean;
import com.isaigu.gymapp.bean.TrainProgram;
import com.isaigu.gymapp.train.model.TrainItem;
import com.isaigu.gymapp.widget.XemsGuard;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * The day's easing of one client's impulse (DayScreen): pause, frequency, soft rise, impulse length — for this visit
 * only. It never writes a strength or the depth. What was there before is kept, so "Върни" puts it back, and the client's
 * own program and the "last time" settings keep the values from before it (ProgramFit.onEdit, NextPlan.remember).
 */
final class DayAdapt {
    static final long KEEP_MS = 12 * 3600000L;

    /** One mode of one client's row. */
    static final class Rec {
        final long user;
        final String program;
        final int mode;
        final int[] base;
        final int[] written;
        final boolean[] on = new boolean[DayCore.N];
        final long at = System.currentTimeMillis();
        WeakReference<TrainProgram> where;

        Rec(long user, String program, int mode, int[] base) {
            this.user = user;
            this.program = program != null ? program : "";
            this.mode = mode;
            this.base = base;
            this.written = base.clone();
        }

        boolean of(long u, TrainProgram p) {
            return user == u && p != null && program.equals(p.name != null ? p.name : "");
        }
    }

    private static final Map<TrainItem, List<Rec>> RECS = new WeakHashMap<TrainItem, List<Rec>>();

    private DayAdapt() {}

    static int[] values(ProgramDataBean b) {
        return new int[] {b.pulsePause, b.hz, b.inputRamp, b.pulseContinue};
    }

    private static void put(ProgramDataBean b, int k, int v) {
        if (k == DayCore.OFF) {
            b.pulsePause = v;
        } else if (k == DayCore.HZ) {
            b.hz = v;
        } else if (k == DayCore.RISE) {
            b.inputRamp = v;
        } else if (k == DayCore.ON) {
            b.pulseContinue = v;
        }
    }

    /** The record for what the row runs now, or null. */
    static Rec rec(TrainItem it) {
        TrainProgram p = it != null && it.data != null ? it.data.trainProgram : null;
        List<Rec> l = p != null && it.data.trainUser != null ? RECS.get(it) : null;
        for (int i = 0; l != null && i < l.size(); i++) {
            Rec r = l.get(i);
            if (r.mode == p.useType && r.of(it.data.trainUser.id, p)) {
                return r;
            }
        }
        return null;
    }

    /** The row's values without the day's easing (a value the trainer moved since then is the trainer's). */
    static int[] base(TrainItem it) {
        int[] v = values(it.data.trainProgram.matchProgram());
        Rec r = rec(it);
        for (int k = 0; r != null && k < DayCore.N; k++) {
            if (r.on[k] && v[k] == r.written[k]) {
                v[k] = r.base[k];
            }
        }
        return v;
    }

    /** This one is eased now. */
    static boolean eased(TrainItem it, int k) {
        Rec r = rec(it);
        return r != null && r.on[k] && values(it.data.trainProgram.matchProgram())[k] == r.written[k];
    }

    static boolean any(TrainItem it) {
        for (int k = 0; k < DayCore.N; k++) {
            if (eased(it, k)) {
                return true;
            }
        }
        return false;
    }

    /** Writes the picked ones of {@code to}; the strength and the depth are not in it at all. */
    static void apply(TrainItem it, int[] to, boolean[] pick) {
        int[] base = base(it);
        TrainProgram own = ProgramFit.own(it);                 // never into the saved program itself
        ProgramDataBean b = own.matchProgram();
        Rec r = rec(it);
        if (r == null) {
            r = new Rec(it.data.trainUser.id, own.name, own.useType, base);
            List<Rec> l = RECS.get(it);
            if (l == null) {
                l = new ArrayList<Rec>();
                RECS.put(it, l);
            }
            l.add(r);
        }
        r.where = new WeakReference<TrainProgram>(own);
        for (int k = 0; k < DayCore.N; k++) {
            if (pick[k] && to[k] != base[k]) {
                r.base[k] = base[k];
                r.written[k] = to[k];
                r.on[k] = true;
                put(b, k, to[k]);
            }
        }
        DoubleImpulse.changed(it);
        WearableBleDiagLog.log("day", "eased user " + r.user + " " + java.util.Arrays.toString(base) + " -> "
                + java.util.Arrays.toString(values(b)));
    }

    static void undo(TrainItem it) {
        Rec r = rec(it);
        if (r != null) {
            restore(it.data.trainProgram, r);
            RECS.get(it).remove(r);
            DoubleImpulse.changed(it);
        }
    }

    /** Only what is still ours goes back. */
    private static boolean restore(TrainProgram p, Rec r) {
        ProgramDataBean b = ProgramFit.bean(p, r.mode);
        if (b == null) {
            return false;
        }
        int[] v = values(b);
        boolean any = false;
        for (int k = 0; k < DayCore.N; k++) {
            if (r.on[k] && v[k] == r.written[k]) {
                put(b, k, r.base[k]);
                any = true;
            }
        }
        return any;
    }

    /** ProgramFit.tick, every second: another client on the suit, or another day — the easing does not stay. */
    static void tick(TrainItem it) {
        List<Rec> l = RECS.get(it);
        if (l == null || l.isEmpty()) {
            return;
        }
        try {
            TrainProgram p = it.data != null ? it.data.trainProgram : null;
            long u = it.data != null && it.data.trainUser != null ? it.data.trainUser.id : Long.MIN_VALUE;
            boolean back = false;
            for (Iterator<Rec> i = l.iterator(); i.hasNext();) {
                Rec r = i.next();
                boolean old = System.currentTimeMillis() - r.at > KEEP_MS;
                if (r.of(u, p) && !old) {
                    r.where = new WeakReference<TrainProgram>(p);    // ⚙ puts a new object with the same values
                    continue;
                }
                if (r.user == u && !old) {
                    continue;                                         // the same client on another program: kept for the way back
                }
                // the same program object went to the next client → their values, not the previous one's day
                if (p != null && r.where != null && r.where.get() == p) {
                    back |= restore(p, r);
                }
                i.remove();
            }
            if (back) {
                DoubleImpulse.changed(it);
            }
        } catch (Throwable t) {
            XemsGuard.report("DayAdapt.tick", t);
        }
    }

    /** ⚙ saved the row's program as the client's own: a copy without the day's easing (the same one when none). */
    static TrainProgram clean(TrainItem it, TrainProgram now) {
        List<Rec> l = RECS.get(it);
        if (l == null || now == null || it.data == null || it.data.trainUser == null) {
            return now;
        }
        TrainProgram out = now;
        for (int i = 0; i < l.size(); i++) {
            Rec r = l.get(i);
            if (r.of(it.data.trainUser.id, now)) {
                if (out == now) {
                    out = (TrainProgram) com.isaigu.gymapp.utils.BeanUtils.cloneObject(now);
                    if (out == null) {
                        return now;
                    }
                }
                restore(out, r);
            }
        }
        return out;
    }

    /** The settings kept for the next time are the ones from before the easing. */
    static void clean(long user, NextPlan.Snap s) {
        for (List<Rec> l : RECS.values()) {
            for (int i = 0; i < l.size(); i++) {
                Rec r = l.get(i);
                if (r.user != user || r.mode != s.type || !r.program.equals(s.program)) {
                    continue;
                }
                if (r.on[DayCore.OFF] && s.off == r.written[DayCore.OFF]) {
                    s.off = r.base[DayCore.OFF];
                }
                if (r.on[DayCore.HZ] && s.hz == r.written[DayCore.HZ]) {
                    s.hz = r.base[DayCore.HZ];
                }
                if (r.on[DayCore.ON] && s.on == r.written[DayCore.ON]) {
                    s.on = r.base[DayCore.ON];
                }
            }
        }
    }
}
