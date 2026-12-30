package com.isaigu.gymapp.bodytech;

import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;

/**
 * Runs one Deep Wave program ({@link DwModel}) on a bodytech suit: every {@link #TICK_MS} it works out the phase, each
 * zone's envelope (together / the wave from the ankle up / steady) and sends every channel of a chosen zone its strength
 * — the zone's level × the envelope × the channel's own gain (Settings → Костюм bodytech) — through
 * {@link BtBridge#program}, held like a test (renewed each tick; the suit switches off by itself 1.5 s after the
 * tablet stops renewing). A new phase starts soft at the strength carried from the phase before
 * ({@link DwModel#carry}: the client's felt strength, re-weighed for the new kind and by the client's own remembered
 * levels, {@link DwStore}); every + / − is remembered at once. Pause = off, a resume ramps up again.
 */
final class DwRun implements Runnable {
    static final int IDLE = 0, RUN = 1, PAUSE = 2, DONE = 3;
    static final long TICK_MS = 150L, SOFT_MS = 2500L;

    String mac;
    final Handler handler = new Handler(Looper.getMainLooper());
    final Runnable ui;
    final DwStore store;
    long uid;

    DwModel.Program prog;
    int n;
    int[] minutes;
    final boolean[] zoneOn = new boolean[DwModel.ZONES];
    /** The running phase's level per zone; the highest of the motor phases (for the record). */
    final int[] level = new int[DwModel.ZONES];
    final int[] top = new int[DwModel.ZONES];
    /** Levels set in this session per kind and zone (−1 = not yet): a kind that comes again keeps them. */
    private final int[][] session = new int[DwModel.KINDS][DwModel.ZONES];
    /** The envelope of each zone now (0..1, with the soft start) — for the picture and the meters. */
    final float[] live = new float[DwModel.ZONES];
    /** The pause twitches now, 0..PAUSE_SHARE per zone (DwModel «active pause»); never with a contraction. */
    final float[] twitch = new float[DwModel.ZONES];
    boolean pauseMassage = true;
    /** The 2nd impulse's share of each twitching zone's level, % (per client, DwStore.pausePct). */
    int pausePct = DwModel.PAUSE_PCT;
    final int[] pcts = new int[BtSettings.CHANNELS + 1];
    private final int[] hzs = new int[BtSettings.CHANNELS + 1];

    int cur = -1;
    int state = IDLE;
    double elapsed;
    double phaseStart;
    String error;
    boolean recorded;
    int wave = DwModel.SINE;
    /** The smooth wave (DwModel «the envelope»). */
    boolean smooth = true;
    private long last, softFrom;
    private boolean sentOff;
    /** For the studio's accounting (XemsUsageLog): when this session started (wall clock), the client's name. */
    long wallStart;
    String who = "";
    private boolean logged;

    DwRun(DwStore store, Runnable ui) {
        this.store = store;
        this.ui = ui;
    }

    void load(DwModel.Program p, long uid) {
        prog = p;
        this.uid = uid;
        n = p.ph.length;
        minutes = p.minutesArray();
        for (int z = 0; z < DwModel.ZONES; z++) {
            zoneOn[z] = p.zones[z] && hasChannel(z);
            level[z] = 0;
            top[z] = 0;
            live[z] = 0;
            twitch[z] = 0;
        }
        for (int[] row : session) java.util.Arrays.fill(row, -1);
        cur = -1;
        state = IDLE;
        elapsed = 0;
        recorded = false;
        error = null;
        wave = DwModel.SINE;
        smooth = store.smooth();
        pauseMassage = store.pauseMassage();
        pausePct = store.pausePct(uid);
    }

    // ------------------------------------------------------------------ zones ↔ channels

    /** The bodytech channels of a zone (by the owner's map: each channel's XEMS slider). */
    static boolean inZone(int ch, int z) {
        return DwModel.zoneOfSlider(BtSettings.slider(ch)) == z;
    }

    static boolean hasChannel(int z) {
        for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) if (inZone(ch, z)) return true;
        return false;
    }

    /**
     * "C2" / "C1 ляво · C4 дясно" — where the pads go (owner, 1.1.676: a pair zone's first slider is the left side,
     * DwModel.ZONE_SLIDERS).
     */
    static String channels(int z) {
        return channels(z, true);
    }

    /** sides = false: "C1 · C4" (the run's cards: short, one line beside the level). */
    static String channels(int z, boolean sides) {
        StringBuilder sb = new StringBuilder();
        int[] sl = DwModel.ZONE_SLIDERS[z];
        for (int i = 0; i < sl.length; i++) {
            for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) {
                if (BtSettings.slider(ch) != sl[i]) continue;
                if (sb.length() > 0) sb.append(" · ");
                sb.append('C').append(ch);
                if (sides && sl.length == 2) sb.append(i == 0 ? " ляво" : " дясно");
            }
        }
        return sb.toString();
    }

    int zoneCount() {
        int c = 0;
        for (int z = 0; z < DwModel.ZONES; z++) if (zoneOn[z]) c++;
        return c;
    }

    // ------------------------------------------------------------------ time

    DwModel.Kind kind() {
        int i = cur < 0 ? 0 : cur;
        return prog.ph[i].k();
    }

    double totalSec() {
        double s = 0;
        for (int m : minutes) s += m * 60.0;
        return s;
    }

    double phaseLeft() {
        int i = cur < 0 ? 0 : cur;
        return Math.max(0, phaseStart + minutes[i] * 60.0 - elapsed);
    }

    double inPhase() {
        return Math.max(0, elapsed - phaseStart);
    }

    // ------------------------------------------------------------------ control

    void start() {
        if (state == RUN || prog == null || zoneCount() == 0) return;
        error = null;
        if (state == IDLE || state == DONE) {
            elapsed = 0;
            cur = -1;
            recorded = false;
            wallStart = System.currentTimeMillis();
            logged = false;
            try {
                BtBeep.start();
            } catch (Throwable ignored) {
            }
        }
        state = RUN;
        last = SystemClock.elapsedRealtime();
        softFrom = last;
        sentOff = false;
        handler.removeCallbacks(this);
        handler.post(this);
    }

    void pause() {
        if (state != RUN) return;
        state = PAUSE;
        handler.removeCallbacks(this);
        halt();
        ui.run();
    }

    /** Off; a session past {@link DwModel#COUNTS_FROM} of the plan is recorded. */
    void stop() {
        boolean was = state == RUN || state == PAUSE;
        handler.removeCallbacks(this);
        halt();
        if (was) {
            recordIfDone();
            logUse(true);
            try {
                BtBeep.stop();
            } catch (Throwable ignored) {
            }
        }
        state = was && recorded ? DONE : IDLE;
        if (state == IDLE) cur = -1;
    }

    /** The next phase now. */
    void skip() {
        if ((state != RUN && state != PAUSE) || cur < 0) return;
        int m = (int) Math.ceil((elapsed - phaseStart) / 60.0);
        if (m < minutes[cur]) minutes[cur] = Math.max(0, m);
        elapsed = phaseStart + minutes[cur] * 60.0;
        if (state == RUN) {
            handler.removeCallbacks(this);
            handler.post(this);
        } else {
            ui.run();
        }
    }

    /** + / − on a zone: the level of the running phase's kind, remembered for this client at once. */
    void adjust(int z, int dir) {
        if (z < 0 || z >= DwModel.ZONES || !zoneOn[z]) return;
        level[z] = DwModel.step(level[z], dir);
        remember(z);
    }

    /** + / − on every zone that works. */
    void adjustAll(int dir) {
        for (int z = 0; z < DwModel.ZONES; z++) if (zoneOn[z]) adjust(z, dir);
    }

    /** The levels now are the client's for this kind of phase (the "Приятно" of the feel card). */
    void keepAll() {
        for (int z = 0; z < DwModel.ZONES; z++) if (zoneOn[z]) remember(z);
    }

    private void remember(int z) {
        if (cur < 0) return;
        int k = prog.ph[cur].kind;
        session[k][z] = level[z];
        store.setLevel(uid, k, z, level[z]);
        if (DwModel.kind(k).motor() && level[z] > top[z]) top[z] = level[z];
    }

    void recordIfDone() {
        if (recorded || prog == null) return;
        if (elapsed >= totalSec() * DwModel.COUNTS_FROM) {
            store.record(uid, prog.id, (int) Math.round(elapsed / 60.0), top);
            recorded = true;
        }
    }

    /** Every session that ran goes to the machine's log (a short one is marked a test by the server). */
    private void logUse(boolean stoppedEarly) {
        if (logged || wallStart <= 0 || elapsed < 1 || prog == null) return;
        logged = true;
        try {
            com.isaigu.gymapp.widget.XemsUsageLog.record(null, wallStart, System.currentTimeMillis(),
                    (int) Math.round(elapsed), "deepwave", prog.name, uid, who, "bodytech",
                    stoppedEarly && elapsed < totalSec() - 30);
        } catch (Throwable ignored) {
        }
    }

    private void halt() {
        for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) pcts[ch] = 0;
        for (int z = 0; z < DwModel.ZONES; z++) {
            live[z] = 0;
            twitch[z] = 0;
        }
        BtBridge.program(mac, null, null, 0, 0, 0, 0, 1, false);
        sentOff = true;
    }

    /** The 2nd impulse's level as the trainer sees it: the strongest twitching zone's level × the share. */
    int pauseLevel() {
        int top = 0, t = DwModel.pauseTurn(zoneOn);
        for (int z = 0; z < DwModel.ZONES; z++) if (zoneOn[z] && DwModel.turn(z) == t) top = Math.max(top, level[z]);
        return Math.round(top * pausePct / 100f);
    }

    /** − / + on the 2nd impulse: a level step on the strongest side, the share follows (every side keeps its ratio). */
    void adjustPause(int dir) {
        int top = 0, t = DwModel.pauseTurn(zoneOn);
        for (int z = 0; z < DwModel.ZONES; z++) if (zoneOn[z] && DwModel.turn(z) == t) top = Math.max(top, level[z]);
        int p = pausePct;
        if (top > 0) {
            int want = DwModel.step(Math.round(top * p / 100f), dir);
            p = Math.round(want * 100f / top);
            if (p == pausePct) p += dir;
        } else {
            p += dir * 5;
        }
        pausePct = Math.max(DwModel.PAUSE_PCT_MIN, Math.min(DwModel.PAUSE_PCT_MAX, p));
        store.setPausePct(uid, pausePct);
    }

    private void enter(int i, double start, long now) {
        int from = cur >= 0 && cur < prog.ph.length ? prog.ph[cur].kind : -1;
        cur = i;
        phaseStart = start;
        softFrom = now;
        int k = prog.ph[i].kind;
        for (int z = 0; z < DwModel.ZONES; z++) {
            if (session[k][z] >= 0) {
                level[z] = session[k][z];                  // set for this kind today: as it was
            } else if (from >= 0 && from != k && level[z] > 0) {
                // the client's strength carried from the phase before (owner, 1.1.689): no + / − at every phase
                level[z] = DwModel.carry(level[z], from, k, store.level(uid, from, z), store.level(uid, k, z));
            } else {
                level[z] = DwModel.startLevel(store.level(uid, k, z), k);
            }
        }
        if (start > 0) {
            try {
                BtBeep.start();
            } catch (Throwable ignored) {
            }
        }
    }

    @Override
    public void run() {
        if (state != RUN) return;
        long now = SystemClock.elapsedRealtime();
        long dt = now - last;
        last = now;
        if (dt > 1000L) dt = 1000L;
        elapsed += dt / 1000.0;
        int[] at = DwModel.phaseAt(minutes, elapsed);
        if (at[0] < 0) {
            elapsed = totalSec();
            halt();
            recordIfDone();
            logUse(false);
            state = DONE;
            try {
                BtBeep.stop();
            } catch (Throwable ignored) {
            }
            ui.run();
            return;
        }
        if (at[0] != cur) enter(at[0], at[1], now);
        DwModel.Kind k = prog.ph[cur].k();
        double t = elapsed - phaseStart;
        float soft = Math.min(1f, (now - softFrom) / (float) SOFT_MS);
        // one zone at a time (DwModel «one zone at a time»): the others are 0 → SEL off on the suit
        for (int z = 0; z < DwModel.ZONES; z++) live[z] = zoneOn[z] ? DwModel.zoneFactor(k.id, z, zoneOn, t, smooth) * soft : 0f;
        boolean tw = false;
        for (int z = 0; z < DwModel.ZONES; z++) {
            twitch[z] = pauseMassage && zoneOn[z] ? DwModel.pauseFactor(k.id, z, zoneOn, t, smooth) * soft
                    * pausePct / 100f : 0f;
            tw |= twitch[z] > 0f;
        }
        int any = 0, owned = 0;
        for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) {
            pcts[ch] = 0;
            hzs[ch] = k.carrier;
            int z = DwModel.zoneOfSlider(BtSettings.slider(ch));
            if (z < 0 || !zoneOn[z]) continue;
            owned |= 1 << (ch - 1);
            pcts[ch] = DwModel.pct(level[z], tw ? twitch[z] : live[z], BtSettings.chGain(ch));
            any += pcts[ch];
        }
        if (any == 0) {
            if (!sentOff) {
                BtBridge.program(mac, null, null, 0, 0, 0, 0, 1, false);
                sentOff = true;
            }
        } else {
            int[] b = tw ? DwModel.pauseBurst() : k.burst();      // the twitches: 6 bursts a second
            String r = BtBridge.program(mac, pcts, hzs, BtAus.widthFor(k.carrier, k.us), wave, b[0], b[1], 1, owned,
                    true);
            sentOff = false;
            if (!"ok".equals(r)) {
                error = "no_suit".equals(r)
                        ? "Устройството не е свързано — „Свържи устройство“ горе"
                        : "На устройството върви тренировка — спри я, за да пуснеш Deep Wave";
                pause();
                return;
            }
        }
        ui.run();
        handler.postDelayed(this, TICK_MS);
    }
}
