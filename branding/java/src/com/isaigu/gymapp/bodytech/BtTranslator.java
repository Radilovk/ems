package com.isaigu.gymapp.bodytech;

import java.util.ArrayList;
import java.util.List;

/**
 * XEMS suit commands → bodytech frames (bodytech/PROTOCOL.md) for ONE suit. Pure logic, no Android: the glue
 * (BtBridge) feeds it what CommandSender writes and sends the frames it returns.
 * <p>
 * XEMS side (train.utils.CommandUtil): cmd 1 = strength of the 10 sliders (pdu[1..10], always followed by a cmd 3); cmd 3 = run: pdu[1..2]
 * seconds left, pdu[3] Hz, pdu[4] width/50 µs, pdu[5] impulse s, pdu[6] pause s, pdu[10] 1 = output on, 0 = off;
 * F2 = stop; 5 = battery. The tablet runs the phases itself (impulse → pause → …), the ramp too (SoftRamp), so the
 * suit is programmed as one continuous burst (T1 = T3 = T4 = 0) and every phase is an intensity change; with
 * {@link BtSettings#hold} the channels are switched on (SEL) once per start and a pause is strength 0, without it
 * every pause is SEL off and every impulse SEL on again (a knock at each impulse start, owner 1.1.450).
 * <p>
 * Safety: intensity ≤ {@link #MAX_PCT}; a channel gives output only when its slider gives it strength; an output that
 * nobody renewed for its phase length + 3 s is switched off by {@link #heartbeat}; after a write failure
 * ({@link #forget}) the next frame is SEL all off and the suit is programmed again.
 */
public final class BtTranslator {
    public static final int PAUSE = 0, MAIN = 1, SECOND = 2;
    public static final int MAX_PCT = 99;
    /** The suit's own cycle: one burst of 100 s (its register is at most ~104 s), no ramps, no pause. */
    static final int CYCLE_ON_MS = 100000;
    static final int DEF_HZ = 85, DEF_US = 360;
    static final int MIN_US = 50, MAX_US = 511;
    static final long GRACE_MS = 3000L;
    /**
     * Pulse slots ({@link BtSettings#slots}): below this Hz the period is so long that pulses hardly ever meet (2nd
     * impulse ≤ 10 Hz) — channels then run as without slots. The slide that spreads the channels lasts SLIDE_MS.
     */
    static final int SLOT_MIN_HZ = 30;
    static final int SLIDE_MS = 2000;

    static final int CMD_SETTING = 1, CMD_RUN = 3, CMD_BATTERY = 5, CMD_START = 0xF1, CMD_STOP = 0xF2;

    private final int[] parts = new int[10];
    /** XEMS slider of the arms (PartStrenthBean.buwei index 4) and the value it came with in the last setting. */
    static final int ARMS_SLIDER = 4;
    private int seenArms = -1;
    /** The last 10 sliders the row sent, per phase (PAUSE / MAIN / SECOND): a change of one slider alone is a hand. */
    private final int[][] seen = new int[3][];
    /**
     * The legs (owner, 1.1.377): until a hand moves one leg, both legs get the same strength — the higher of the two
     * ({@link #legValue}). A hand on one leg sets that leg to what the finger shows and keeps the other where it is;
     * from then on (until the stop) each leg is its row value × its own factor, so a program step or ± moves both in
     * proportion and 0 stays 0.
     */
    private boolean legsOwn;
    private final float[] legK = new float[10];
    {
        for (int i = 0; i < 10; i++) legK[i] = 1f;
    }
    private int phase = MAIN;
    private int hz = DEF_HZ, widthUs = DEF_US;
    private boolean on;
    private long deadlineMs;
    private int testCh, testPct;           // the owner holds "test" on one channel (settings sheet); 0 = none
    private int testOnMs, testOffMs, testStep = 1;   // the test's burst (0 = continuous) and STEP_NOR byte
    /** The suit takes 0..99 % (100 would read as 0, bodytech/PROTOCOL.md). */
    static final int TEST_MAX_PCT = MAX_PCT;
    static final long TEST_MS = 1500L;
    /** Hz the test (and the owner's per-channel values) may send: 1..10000 (register = 1 MHz / Hz). */
    public static final int TEST_HZ_MAX = 10000;
    /** Test width: up to the register's 13 bits (BtProto.widthRaw), past the vendor's 511 µs. */
    public static final int TEST_US_MAX = BtProto.WIDTH_RAW_MAX;
    /** Test burst on / off, ms (T2 / T4 of the suit's own cycle); STEP_NOR byte 1..31. */
    public static final int BURST_MAX_MS = 1000, STEP_MAX = 31;
    private int waveMask, waveVal;           // channels (bit ch−1) whose waveform the test changed (0 = none)
    private final int[] testPcts = new int[BtSettings.CHANNELS + 1];   // strength per channel of a test / Australian program
    private final int[] testHzs = new int[BtSettings.CHANNELS + 1];    // Hz per channel of a test / program
    private final int[] devWaveCh = new int[BtSettings.CHANNELS + 1];   // last waveform sent per channel (−1 = none yet)

    // what the suit holds now (as far as we know)
    private boolean programmed;
    /**
     * The row's run gate: F1 (start) opens it, F2 (pause / stop) closes it. A closed gate lets no output out — a
     * parameter change in pause or after stop (the stock row then re-sends its impulse: TrainItem.onParamsChange →
     * sendPulse, cmd 3 with flag 1) is only remembered. The XEMS suit has this gate in itself; bodytech has not.
     */
    private boolean armed;
    private boolean used;                   // an output was on since the suit was last programmed
    private boolean unsafe = true;          // state unknown → next command starts with SEL all off
    private int devMask;
    private final int[] devInt = new int[BtSettings.CHANNELS + 1];
    private final int[] devHz = new int[BtSettings.CHANNELS + 1];
    private final int[] devUs = new int[BtSettings.CHANNELS + 1];
    private final int[] devOn = new int[BtSettings.CHANNELS + 1];     // T2 ms the suit holds (CYCLE_ON_MS = continuous)
    private final int[] devOff = new int[BtSettings.CHANNELS + 1];    // T4 ms
    private final int[] devStep = new int[BtSettings.CHANNELS + 1];   // STEP_NOR byte
    /**
     * Pulse slots. One SEL from all-off starts the channels in step; then channel k of n runs a little slower
     * (period + d_k µs) for {@link #SLIDE_MS} and so falls k/n of a period behind the first — the bridge sends the
     * frames that bring it back ({@link #slideEnd}). Same period on the suit's one clock keeps the places (probe 0.7:
     * 62 s clean, a strength write does not move them). slideMask = channels still slow; slideGen tells a stale end.
     * Every slow channel must be slow for the same SLIDE_MS (1.1.455): the slow frames go out C2 → C8 one ACK apart, the
     * clock starts at the ACK of the FIRST of them (slideFrames = how many there are, the last frames of the command)
     * and the frames back go in the same order C2 → C8. Before, the clock started after the last slow frame and the
     * frames back went C8 → C2: C2..C7 stayed slow 2–12 ACKs too long — ≈ 270–550 µs off their place at 31 ms per
     * ACK, more than the whole place (1 470 µs at 85 Hz, 8 channels) on a slow link.
     */
    private int slideMask, slideGen, slideFrames;
    private long slidePending = -1;
    /**
     * The suit's own cycle (BtSettings#cycle, 1.1.462): T1 rise, T2 work, T3 fall, T4 pause (ms) the suit holds; the
     * plain program is one 100 s burst. T registers take effect only after RESET + the program (probe 0.4 / 0.5), so a
     * new cycle is a program load (~3 s), done in the pause. cycleOk / cycUp / cycDown come from the tablet's ramp
     * (train.model.SoftRamp → BtBridge.cycle): false with the double impulse or Smart / Auto. lastRun = the phase of the
     * last run command: an ON command after a pause starts the impulse (the suit's cycle is restarted on it).
     */
    static final int[] PLAIN_T = {0, CYCLE_ON_MS, 0, 0};
    private int[] progT = PLAIN_T.clone();
    private boolean cycleOk;
    private int cycUp, cycDown;
    private int lastRun = PAUSE;
    /**
     * The 2nd impulse as the owner made it on EMSFIT (1.1.463): a script pressed the vendor app's pause N times a second
     * — SEL off / on, the Hz never changed — and it worked perfectly. Here: in the 2nd impulse every channel stays on the
     * MAIN impulse's Hz (the carrier) at the 2nd impulse's strength, and the bridge opens the channels for one short
     * burst (SEL on → its ACK → SEL off, ≈ 2–3 carrier pulses) gateHz times a second ({@link #gateOn} / {@link #gateOff}).
     * No period register is written at either switch. Up to {@link #GATE_MAX_HZ} (2 frames per burst on the link);
     * above it the 2nd impulse's own Hz as before.
     */
    public static final int GATE_MAX_HZ = 12;
    private boolean gating, gateFresh;
    private int gateHz, gateMask, gateGen, mainHz = DEF_HZ;

    /** Hook: CommandSender.sendDuration (MAIN) / sendActivePause (SECOND) / sendPause (PAUSE) begins. */
    public synchronized void phase(int p) {
        phase = p;
    }

    /** The tablet's ramp of this row and whether the suit may run the cycle itself (SoftRamp, every phase start). */
    public synchronized void cycle(int upMs, int downMs, boolean ok) {
        cycUp = Math.max(0, Math.min(3000, upMs));
        cycDown = Math.max(0, Math.min(3000, downMs));
        cycleOk = ok;
    }

    /** The 2nd impulse is being gated now: {gen, Hz}; null = not gating. */
    public synchronized int[] gate() {
        return gating && on && armed ? new int[] {gateGen, gateHz} : null;
    }

    /** One burst of the gated 2nd impulse begins: the channels on (empty when gen is stale). */
    public synchronized List<byte[]> gateOn(int gen) {
        List<byte[]> out = new ArrayList<byte[]>();
        if (!gating || gen != gateGen || !on || !armed || gateMask == 0) return out;
        out.add(BtProto.enable(gateMask));
        devMask = gateMask;
        used = true;
        return out;
    }

    /** The burst ends: the channels off (empty when the 2nd impulse is over — the main one keeps its SEL). */
    public synchronized List<byte[]> gateOff(int gen) {
        List<byte[]> out = new ArrayList<byte[]>();
        if (!gating || gen != gateGen || devMask == 0) return out;
        out.add(BtProto.allOff());
        devMask = 0;
        return out;
    }

    /** The cycle the suit holds: {T1, T2, T3, T4} ms. */
    public synchronized int[] cycleNow() {
        return progT.clone();
    }

    /** T1..T4 for an impulse of onS and a pause of offS seconds with this row's ramp (each ≤ 3 s, together ≤ the ON). */
    int[] cycleT(int onS, int offS) {
        int on = onS * 1000, up = cycUp, down = cycDown;
        if (up + down > on) {
            up = Math.min(up, on);
            down = Math.max(0, on - up);
        }
        int work = Math.max(10, on - up - down);           // T2 = 0 would read as 1 s (BtProto.t)
        return new int[] {up, work, down, offS * 1000};
    }

    /** The phase of the command being written now (the one in flight on the link). */
    public synchronized int phaseNow() {
        return phase;
    }

    /**
     * The bridge dropped a queued strength frame of this channel (a ramp step overtaken by the next phase, 1.1.460):
     * what the suit holds is unknown, so the next command writes the channel's strength whatever it is.
     */
    public synchronized void lost(int ch) {
        if (ch >= 1 && ch <= BtSettings.CHANNELS) devInt[ch] = -1;
    }

    /** The run gate is open (started, not paused / stopped). */
    public synchronized boolean armed() {
        return armed;
    }

    /** An output was on since the suit was last programmed (so a reset is a real stop). */
    public synchronized boolean ran() {
        return used;
    }

    /** The suit holds the program (false = the next command writes it first, ~3 s). */
    public synchronized boolean programmed() {
        return programmed;
    }

    public synchronized boolean isOn() {
        return on;
    }

    /** Write failed / link dropped: the suit state is unknown. */
    public synchronized void forget() {
        slideMask = 0;
        slideGen++;
        slidePending = -1;
        programmed = false;
        waveMask = 0;
        unsafe = true;
        on = false;
        armed = false;
    }

    /**
     * Stop (TrainItem.reset): everything off and the suit programmed afresh now, as after a new connect — the next
     * start finds a clean suit. Returns the frames (SEL off, strengths 0, the full program).
     */
    public synchronized List<byte[]> reset() {
        List<byte[]> out = new ArrayList<byte[]>();
        armed = false;
        lastRun = PAUSE;
        legsOwn = false;                    // a new session: the legs are equal again until a hand moves one
        for (int i = 0; i < 10; i++) legK[i] = 1f;
        seen[0] = seen[1] = seen[2] = null;
        testCh = 0;
        zero(out);
        if (used) programmed = false;       // a suit that never ran since its program (connect) is not done twice
        prepare(out);
        return out;
    }

    /** One XEMS command (the 0x53 frame's cmd and pdu). Returns the bodytech frames, in order; may be empty. */
    public synchronized List<byte[]> command(int cmd, byte[] pdu, long nowMs) {
        List<byte[]> out = new ArrayList<byte[]>();
        if (testCh != 0 && cmd != CMD_BATTERY) {      // the row speaks: the test is over
            testCh = 0;
            off(out);
        }
        prepare(out);
        if (cmd == CMD_SETTING) {
            // kept; the cmd 3 that always follows it (CommandSender: sendDuration / sendActivePause) applies it, so
            // strength, Hz and width reach the suit as one coherent step
            int[] raw = new int[10];
            for (int i = 0; i < 10; i++) raw[i] = at(pdu, 1 + i);
            int[] legs = BtSettings.legSliders();
            int ph = phase < 0 || phase > 2 ? MAIN : phase;
            int hand = byHand(seen[ph], raw, legs);
            if (hand >= 0) {
                // the other legs stay at what they get now; the moved one at the finger's value
                for (int s : legs) {
                    int want = s == hand ? raw[s] : legValue(seen[ph], s);
                    legK[s] = raw[s] > 0 ? want / (float) raw[s] : 1f;
                }
                legsOwn = true;
            }
            seen[ph] = raw;
            for (int i = 0; i < 10; i++) parts[i] = legValue(raw, i);
            seenArms = raw[ARMS_SLIDER];
        } else if (cmd == CMD_RUN) {
            int workLen = (at(pdu, 1) << 8) | at(pdu, 2);
            int h = at(pdu, 3);
            int us = at(pdu, 4) * 50;
            boolean flag = at(pdu, 10) == 1;
            boolean run = flag && h > 0;
            if (!(run && phase == SECOND && BtSettings.gate() && h <= GATE_MAX_HZ && armed) && gating) {
                gating = false;                             // a pause, the main impulse, a stop: the gate is over
                gateGen++;
            }
            int onS = at(pdu, 5), offS = at(pdu, 6);
            boolean cyc = BtSettings.cycle() && cycleOk && testCh == 0 && onS > 0 && offS > 0 && phase != SECOND;
            int[] wantT = cyc ? cycleT(onS, offS) : PLAIN_T;
            if (armed && !java.util.Arrays.equals(wantT, progT) && (cyc || !java.util.Arrays.equals(progT, PLAIN_T))) {
                // another cycle (or back to the plain burst): RESET + the program, outputs off; the next ON starts it
                off(out);
                progT = wantT;
                programmed = false;
                prepare(out);
                lastRun = PAUSE;
            }
            if (cyc && armed && !run) {
                // the suit pauses by itself (T4): nothing to send, the output stays renewed
                lastRun = PAUSE;
                if (on) deadlineMs = nowMs + keepMs(pdu, workLen);
                else off(out);
                return out;
            }
            if (cyc && armed && run) {
                hz = h;
                widthUs = us < MIN_US ? MIN_US : (us > MAX_US ? MAX_US : us);
                deadlineMs = nowMs + keepMs(pdu, workLen);
                if (lastRun != MAIN) {
                    // the impulse begins: the suit's cycle starts again from its rise (SEL off → registers → SEL on),
                    // so the suit and the tablet's clock agree at every impulse
                    stopSlide(out);
                    if (devMask != 0) out.add(BtProto.allOff());
                    devMask = 0;
                }
                lastRun = MAIN;
                on = true;
                reconcile(out);
                return out;
            }
            lastRun = run ? phase : PAUSE;
            if ((!flag || h <= 0) && armed && on && devMask != 0 && testCh == 0 && BtSettings.hold()) {
                // pause: the channels stay on, only silent — no new start (and no knock) at the next impulse
                quiet(out);
                deadlineMs = nowMs + keepMs(pdu, workLen);
            } else if (!flag || h <= 0) {
                off(out);
            } else if (!armed) {
                // paused / stopped: the new values are kept for the next start, nothing goes out
                hz = h;
                widthUs = us < MIN_US ? MIN_US : (us > MAX_US ? MAX_US : us);
                zero(out);
            } else if (phase == SECOND && BtSettings.gate() && h <= GATE_MAX_HZ && testCh == 0) {
                // the 2nd impulse gated on the main impulse's Hz (as the owner's EMSFIT pause script)
                gateFresh = !gating || gateHz != h;
                if (gateFresh) gateGen++;
                gating = true;
                gateHz = h;
                hz = mainHz;
                widthUs = us < MIN_US ? MIN_US : (us > MAX_US ? MAX_US : us);
                deadlineMs = nowMs + keepMs(pdu, workLen);
                on = true;
                reconcile(out);
            } else {
                if (gating) gateGen++;
                gating = false;
                hz = h;
                if (phase == MAIN) mainHz = h;
                widthUs = us < MIN_US ? MIN_US : (us > MAX_US ? MAX_US : us);
                // the longer of impulse / pause: the second impulse's setup (DoubleImpulse) sends it in the ON phase too,
                // and the pause's length then cut it off mid-phase (1.1.386); the keep-alive only needs an upper bound
                deadlineMs = nowMs + keepMs(pdu, workLen);
                on = true;
                reconcile(out);
            }
        } else if (cmd == CMD_START) {
            armed = true;
        } else if (cmd == CMD_STOP) {
            armed = false;
            zero(out);
        } else if (cmd == CMD_BATTERY) {
            out.add(BtProto.batterySync());
        }
        return out;
    }

    /** How long an output stays on without a renewal: the longer of impulse / pause (or what is left) + grace. */
    private static long keepMs(byte[] pdu, int workLen) {
        int sec = Math.max(at(pdu, 5), at(pdu, 6));
        if (sec <= 0) sec = workLen;
        if (workLen > 0 && workLen < sec) sec = workLen;
        return (sec > 0 ? sec * 1000L : 7000L) + GRACE_MS;
    }

    /** A real training is running (not just a held test). */
    public synchronized boolean training() {
        return on && testCh == 0;
    }

    /** Strength of a held test: no cap (owner, 1.1.360) — the suit's own 99 % at any Hz / width. */
    public static int testCap(int hz, int us) {
        return TEST_MAX_PCT;
    }


    /**
     * What slider i of the row (raw 0..100) gives the suit: not a leg → as is; a leg → the higher of the legs while
     * they are kept equal, else its value × its own factor. PartLook shows the row with this too.
     */
    public synchronized int legValue(int[] raw, int i) {
        if (raw == null || i < 0 || i >= raw.length) return 0;
        int[] legs = BtSettings.legSliders();
        boolean leg = false;
        for (int s : legs) leg |= s == i;
        if (!leg) return raw[i];
        if (!legsOwn) {
            int max = 0;
            for (int s : legs) if (s < raw.length && raw[s] > max) max = raw[s];
            return max;
        }
        int v = Math.round(raw[i] * legK[i]);
        return v < 0 ? 0 : (v > 100 ? 100 : v);
    }

    /** One slider alone changed and it is a leg: that slider (the owner's hand; a program or ± moves several), else −1. */
    static int byHand(int[] prev, int[] now, int[] legs) {
        if (prev == null || legs.length == 0) return -1;
        int changed = -1, n = 0;
        for (int i = 0; i < 10; i++) {
            if (prev[i] != now[i]) {
                changed = i;
                n++;
            }
        }
        if (n != 1) return -1;
        for (int s : legs) if (s == changed) return s;
        return -1;
    }

    /** Widest pulse at hz: half the period (a longer one fills the period — steady current), at most the register's. */
    public static int maxUsAt(int hz) {
        int half = 500000 / clampHz(hz);
        return half < MIN_US ? MIN_US : (half > TEST_US_MAX ? TEST_US_MAX : half);
    }

    static int clampHz(int h) {
        return h < 1 ? 1 : (h > TEST_HZ_MAX ? TEST_HZ_MAX : h);
    }

    static int clampUs(int u) {
        return u < MIN_US ? MIN_US : (u > MAX_US ? MAX_US : u);
    }

    static int clampMs(int ms) {
        return ms < 0 ? 0 : (ms > BURST_MAX_MS ? BURST_MAX_MS : ms);
    }

    /** {@link #testOn(int, int, int, int, int, long)} with the program's default 85 Hz, 360 µs and the suit's own waveform. */
    public synchronized List<byte[]> testOn(int ch, int pct, long nowMs) {
        return testOn(ch, pct, DEF_HZ, DEF_US, -1, nowMs);
    }

    /**
     * The owner holds "test" on channel ch: only that channel, at hz (1..1000), width us (50..511) and waveform
     * wave (0 square, 1 sine, 2 / 3 trapezoid, −1 the suit's own), strength pct held to {@link #testCap} (1..99), until
     * {@link #testOff} or {@link #TEST_MS} without a renewal. Refused (empty) while a training runs. The waveform goes
     * back to the owner's setting when the test ends (square when "the suit's own").
     */
    public synchronized List<byte[]> testOn(int ch, int pct, int h, int us, int wave, long nowMs) {
        return testOn(ch, pct, h, us, wave, false, nowMs);
    }

    /** As above (uncapped is kept for old callers: there is no cap any more). */
    public synchronized List<byte[]> testOn(int ch, int pct, int h, int us, int wave, boolean uncapped, long nowMs) {
        return testOn(ch, pct, h, us, wave, 0, 0, 1, nowMs);
    }

    /**
     * Full test: Hz 1..{@link #TEST_HZ_MAX}, width 50..{@link #maxUsAt} µs, waveform, burst onMs / offMs (the suit's
     * T2 / T4; 0 = continuous — Australian 4 / 16 ms, Russian 10 / 10 ms) and the STEP_NOR byte (1 = the vendor's).
     */
    public synchronized List<byte[]> testOn(int ch, int pct, int h, int us, int wave, int onMs, int offMs, int step,
                                            long nowMs) {
        List<byte[]> out = new ArrayList<byte[]>();
        if (ch < 1 || ch > BtSettings.CHANNELS) return out;
        int[] pcts = new int[BtSettings.CHANNELS + 1];
        int[] hzs = new int[BtSettings.CHANNELS + 1];
        pcts[ch] = pct;
        hzs[ch] = h;
        return programOn(pcts, hzs, us, wave, onMs, offMs, step, nowMs);
    }

    /**
     * Australian-current program (BtAusRun): several channels at once, each with its own strength pcts[ch] (0 = silent,
     * index 1..8) and its own Hz hzs[ch] (the carrier; two channels may differ by the beat of an interferential
     * program), a common width, waveform, burst and STEP_NOR byte. Held like a test: renewed by the runner, off after
     * {@link #TEST_MS} without a renewal. Refused (empty) while a training runs.
     */
    public synchronized List<byte[]> programOn(int[] pcts, int[] hzs, int us, int wave, int onMs, int offMs, int step,
                                               long nowMs) {
        return programOn(pcts, hzs, us, wave, onMs, offMs, step, 0, nowMs);
    }

    /**
     * {@code owned}: every channel of the program, working or resting now (bit ch − 1). Deep Wave runs one zone at a
     * time (owner, 1.1.647): the zones take turns, so the channels that work change every few seconds — a channel of
     * the program keeps the program's waveform while it rests; only a channel outside it is put back.
     */
    public synchronized List<byte[]> programOn(int[] pcts, int[] hzs, int us, int wave, int onMs, int offMs, int step,
                                               int owned, long nowMs) {
        List<byte[]> out = new ArrayList<byte[]>();
        if (training() || pcts == null || hzs == null) return out;
        int first = 0;
        for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) {
            if (ch < pcts.length && pcts[ch] > 0) {
                first = ch;
                break;
            }
        }
        if (first == 0) {
            if (testCh != 0) off(out);
            return out;
        }
        if (!java.util.Arrays.equals(progT, PLAIN_T)) {
            // the suit holds a training cycle (BtSettings#cycle): a test / «Модулация» runs on the plain program
            progT = PLAIN_T.clone();
            programmed = false;
        }
        prepare(out);
        int bits = 0;
        for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) if (ch < pcts.length && pcts[ch] > 0) bits |= 1 << (ch - 1);
        // a new waveform, or another set of channels altogether (a test moved to another channel), puts the owner's
        // back first; a channel that only rests while others go on (Deep Wave's wave from the knee up) keeps the
        // program's until the end (off) — no waveform frames on every zone change
        if (waveMask != 0 && (wave != waveVal || ((waveMask & bits) == 0 && (waveMask & owned) == 0)
                || (owned != 0 && (waveMask & ~owned) != 0))) {
            restoreWave(out);
        }
        for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) {
            int v = ch < pcts.length ? pcts[ch] : 0;
            testPcts[ch] = v < 0 ? 0 : (v > TEST_MAX_PCT ? TEST_MAX_PCT : v);
            testHzs[ch] = clampHz(ch < hzs.length && hzs[ch] > 0 ? hzs[ch] : DEF_HZ);
            if (testPcts[ch] > 0) sendWave(out, ch, wave);
        }
        if (wave >= 0 && wave <= 3) {
            waveMask |= bits;
            waveVal = wave;
        }
        testCh = first;
        hz = testHzs[first];
        int wmax = maxUsAt(hz);
        for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) {
            if (testPcts[ch] > 0 && maxUsAt(testHzs[ch]) < wmax) wmax = maxUsAt(testHzs[ch]);
        }
        widthUs = us < MIN_US ? MIN_US : (us > wmax ? wmax : us);
        testOnMs = clampMs(onMs);
        testOffMs = testOnMs > 0 ? clampMs(offMs) : 0;
        testStep = step < 1 ? 1 : (step > STEP_MAX ? STEP_MAX : step);
        testPct = testPcts[first];
        on = true;
        deadlineMs = nowMs + TEST_MS;
        reconcile(out);
        return out;
    }

    public synchronized List<byte[]> testOff() {
        List<byte[]> out = new ArrayList<byte[]>();
        if (testCh != 0) off(out);
        return out;
    }

    /** The waveform the test changed goes back: the owner's, or square when the owner leaves it to the suit. */
    private void restoreWave(List<byte[]> out) {
        if (waveMask == 0) return;
        for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) {
            if ((waveMask & (1 << (ch - 1))) != 0) sendWave(out, ch, BtSettings.waveFor(ch, false));
        }
        waveMask = 0;
    }

    /** Once a second: an output nobody renewed in time goes off. */
    public synchronized List<byte[]> heartbeat(long nowMs) {
        List<byte[]> out = new ArrayList<byte[]>();
        if (on && nowMs > deadlineMs) off(out);
        return out;
    }

    // ------------------------------------------------------------------ internals

    private static int at(byte[] p, int i) {
        return p != null && i < p.length ? p[i] & 0xFF : 0;
    }

    /** First command after (re)connect: SEL all off, then the vendor's program (outputs stay at 0). */
    private void prepare(List<byte[]> out) {
        if (unsafe) {
            out.add(BtProto.allOff());
            devMask = 0;
            unsafe = false;
        }
        if (programmed) return;
        out.add(BtProto.batteryInit());
        out.add(BtProto.batteryInit2());
        out.add(BtProto.reset());
        for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) {
            out.add(BtProto.hz(ch, DEF_HZ));
            out.add(BtProto.stepNor(ch, BtProto.STEP_NOR_DEFAULT));
            out.add(BtProto.intensity(ch, 0));
            out.add(BtProto.width(ch, DEF_US));
            out.add(BtProto.tPeriod(ch, 0));
            out.add(BtProto.t(ch, 1, progT[0]));
            out.add(BtProto.t(ch, 2, progT[1]));
            out.add(BtProto.t(ch, 3, progT[2]));
            out.add(BtProto.t(ch, 4, progT[3]));
            out.add(BtProto.t1IntStep(ch, 1));
            out.add(BtProto.t1WidthStep(ch, 0));
            out.add(BtProto.t3IntStep(ch, 1));
            out.add(BtProto.t3WidthStep(ch, 0));
            if (devWaveCh[ch] > 0) out.add(BtProto.waveform(ch, 0));   // a test or a training had set one
            devWaveCh[ch] = -1;
            devInt[ch] = 0;
            devHz[ch] = DEF_HZ;
            devUs[ch] = DEF_US;
            devOn[ch] = progT[1];
            devOff[ch] = progT[3];
            devStep[ch] = 1;
        }
        out.add(BtProto.allOff());
        devMask = 0;
        programmed = true;
        used = false;
    }

    /** Pause / stop: SEL all off and every channel's strength to 0 (nothing left in the suit to come back). */
    private void zero(List<byte[]> out) {
        off(out);
        for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) {
            if (devInt[ch] != 0) {
                out.add(BtProto.intensity(ch, 0));
                devInt[ch] = 0;
            }
        }
    }

    /** Pause with the channels kept on ({@link BtSettings#hold}): every strength 0, SEL and the places stay. */
    private void quiet(List<byte[]> out) {
        for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) {
            if (devInt[ch] != 0) {
                out.add(BtProto.intensity(ch, 0));
                devInt[ch] = 0;
            }
        }
    }

    private void off(List<byte[]> out) {
        stopSlide(out);
        on = false;
        testCh = 0;
        if (devMask != 0) out.add(BtProto.allOff());
        devMask = 0;
        restoreWave(out);
    }

    /** Waveform of a channel: w 0..3 sent when it differs from what the suit holds; −1 (the suit's own) puts back square. */
    private void sendWave(List<byte[]> out, int ch, int w) {
        if (w >= 0 && w <= 3) {
            if (devWaveCh[ch] != w) {
                out.add(BtProto.waveform(ch, w));
                devWaveCh[ch] = w;
            }
        } else if (devWaveCh[ch] > 0) {
            out.add(BtProto.waveform(ch, 0));
            devWaveCh[ch] = 0;
        }
    }

    /** Hz of a channel in the current impulse: the owner's (as it is when unlimited, else only below the program's). */
    private int effHz(int ch, int program) {
        int own = BtSettings.chHz(ch, phase == SECOND && !gating);   // gated 2nd impulse: the main carrier
        if (own <= 0) return program;
        if (BtSettings.unlimited()) return clampHz(own);
        return own < program ? own : program;
    }

    private int effUs(int ch, int program) {
        int own = BtSettings.chWidth(ch, phase == SECOND);
        if (own <= 0) return program;
        if (BtSettings.unlimited()) return clampUs(own);
        return own < program ? own : program;
    }

    /** Strength (0..99 %) the owner's map gives channel ch in the current phase. */
    private int target(int ch) {
        if (testCh != 0) return testPcts[ch];
        int s = BtSettings.slider(ch);
        if (s < 0 || s >= 10) return 0;
        int g = BtSettings.group(ch);
        if (phase == SECOND && g == BtSettings.GROUP_MAIN) return 0;
        if (phase == MAIN && g == BtSettings.GROUP_SECOND) return 0;
        float v = parts[s];
        if (s == ARMS_SLIDER && parts[s] == seenArms) {
            // the arms come reduced and rounded to a whole step: take the exact value, so the gains below multiply
            // the strength and not the rounding; a width of the channel's own moves the reduction to that width
            int u = BtSettings.chWidth(ch, phase == SECOND) > 0 ? effUs(ch, widthUs) : 0;
            if (u == widthUs) u = 0;
            v = com.isaigu.gymapp.train.utils.ChannelStrengthScale.armsExact(parts[s], u);
        }
        int t = Math.round(v * BtSettings.gain() * BtSettings.chGain(ch) / 10000f);
        return t < 0 ? 0 : (t > MAX_PCT ? MAX_PCT : t);
    }

    /** The channel has a slider (it may give strength in some phase). */
    private static boolean mapped(int ch) {
        int s = BtSettings.slider(ch);
        return s >= 0 && s < 10;
    }

    /** The channel works in the current phase (by the owner's map), whatever its strength now. */
    private boolean works(int ch) {
        if (!mapped(ch)) return false;
        int g = BtSettings.group(ch);
        return !(phase == SECOND && g == BtSettings.GROUP_MAIN) && !(phase == MAIN && g == BtSettings.GROUP_SECOND);
    }

    /**
     * Bring the suit to the wanted Hz / width / strength; the channel mask (SEL) goes last. With {@link BtSettings#hold}
     * every mapped channel is in the mask from the first impulse on (silent ones at strength 0), so a ramp that lifts
     * the channels from 0 one by one, a pause or the switch to the 2nd impulse never starts a channel again.
     */
    private void reconcile(List<byte[]> out) {
        int[] want = new int[BtSettings.CHANNELS + 1];
        boolean hold = testCh == 0 && BtSettings.hold();
        int common = 0, n = 0;
        for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) {
            want[ch] = target(ch);
            if (want[ch] > 0 || (hold && works(ch))) {
                n++;
                int e = testCh != 0 ? testHzs[ch] : effHz(ch, hz);
                if (common == 0 || e < common) common = e;
            }
        }
        // slots: a real training, two channels or more, one Hz for all of them (the lowest any channel is held to)
        boolean slots = testCh == 0 && BtSettings.slots() && n >= 2 && common >= SLOT_MIN_HZ;
        // a channel that is on and gets another Hz (the 2nd impulse and back) — the switch is done as EMSFIT starts the
        // suit (owner, 1.1.461): SEL all off FIRST, the new registers while every output is off, then SEL on. The dead
        // pause at the return to impulse 1 (owner): the period went from the 2nd impulse's long one (100–200 ms) to the
        // main one's short one (12 ms) on a running channel; a period counter already past the new period does not
        // meet it and runs on until it wraps — no pulse meanwhile. 1.1.452–1.1.460 wrote the new Hz while the channel
        // ran and only then SEL off → on, which did not cure it. Now no period is ever written to a running channel at
        // a switch; the old impulse stops on the switch's first frame and the new one starts on its SEL.
        int restart = 0;
        for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) {
            if ((devMask & (1 << (ch - 1))) == 0) continue;
            if (want[ch] > 0) {
                if (devHz[ch] != (slots ? common : effHz(ch, hz))) restart |= 1 << (ch - 1);
            } else if (hold && mapped(ch) && slots && devHz[ch] != common) {
                restart |= 1 << (ch - 1);
            }
        }
        // every strength that goes DOWN first, live (1.1.460): the impulse that ends is weaker at once, and the off
        // gap of a switch below holds only the Hz / width frames (≈ 0.3 s)
        for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) {
            if (want[ch] < devInt[ch]) {
                out.add(BtProto.intensity(ch, want[ch]));
                devInt[ch] = want[ch];
            }
        }
        if (restart != 0) {
            out.add(BtProto.allOff());
            devMask = 0;
            stopSlide(out);                                  // a slide still running ends while everything is off
        }
        if (!slots) stopSlide(out);
        int mask = 0;
        boolean hzNew = false;
        for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) {
            int t = want[ch];
            if (t == 0 && hold && mapped(ch)) {
                // silent but kept on: in slots on the common period, so it keeps its place for when it gets strength
                if (slots && devHz[ch] != common) {
                    out.add(BtProto.hz(ch, common));
                    devHz[ch] = common;
                    slideMask &= ~(1 << (ch - 1));
                    hzNew = true;
                }
                mask |= 1 << (ch - 1);
            } else if (t > 0) {
                int h = slots ? common : (testCh != 0 ? testHzs[ch] : effHz(ch, hz));
                int u = testCh != 0 ? widthUs : effUs(ch, widthUs);
                if (u < MIN_US) u = MIN_US;
                if (testCh == 0) sendWave(out, ch, BtSettings.waveFor(ch, phase == SECOND));
                if (devHz[ch] != h) {
                    out.add(BtProto.hz(ch, h));
                    devHz[ch] = h;
                    slideMask &= ~(1 << (ch - 1));      // back on the plain period
                    hzNew = true;
                }
                if (devUs[ch] != u) {
                    out.add(u > MAX_US ? BtProto.widthRaw(ch, u) : BtProto.width(ch, u));
                    devUs[ch] = u;
                }
                boolean tc = testCh != 0 && testOnMs > 0;
                int onMs = tc ? testOnMs : (testCh != 0 ? CYCLE_ON_MS : progT[1]);
                int offMs = tc ? testOffMs : (testCh != 0 ? 0 : progT[3]);
                if (devOn[ch] != onMs) {
                    out.add(BtProto.t(ch, 2, onMs));
                    devOn[ch] = onMs;
                }
                if (devOff[ch] != offMs) {
                    out.add(BtProto.t(ch, 4, offMs));
                    devOff[ch] = offMs;
                }
                int st = testCh != 0 ? testStep : 1;
                if (devStep[ch] != st) {
                    out.add(BtProto.stepNorByte(ch, st));
                    devStep[ch] = st;
                }
                mask |= 1 << (ch - 1);
            }
            if (t != devInt[ch] && !(restart != 0 && t > devInt[ch] && devInt[ch] >= 0)) {
                out.add(BtProto.intensity(ch, t));
                devInt[ch] = t;
            }
        }
        if (gating) {
            // the gated 2nd impulse: the bridge's bursts own the SEL; the switch into it leaves every channel off
            gateMask = mask;
            stopSlide(out);
            if (gateFresh && devMask != 0) {
                out.add(BtProto.allOff());
                devMask = 0;
            }
            gateFresh = false;
            for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) {
                if (want[ch] != devInt[ch]) {
                    out.add(BtProto.intensity(ch, want[ch]));
                    devInt[ch] = want[ch];
                }
            }
            return;
        }
        if (mask != 0) used = true;
        if (slots && !(restart != 0 && hold) && (mask != devMask || (hzNew && !hold))) {
            // every impulse start (pause = SEL off), a channel added / dropped or a new Hz: the places are laid again;
            // channels kept on are laid at their start only (a new Hz — 2nd impulse and back — keeps them on, the
            // places may then meet: a knock-free start goes first, owner 1.1.450)
            stopSlide(out);
            if (devMask != 0) out.add(BtProto.allOff());
            out.add(BtProto.enable(mask));
            devMask = mask;
            startSlide(out, mask, common);
        } else if (mask != devMask) {
            out.add(BtProto.enable(mask));
            devMask = mask;
        }
        if (restart != 0) {
            // the strengths that rise go after the start (live strength writes are safe, probe 0.6): the gap holds only
            // the Hz / width frames, ≈ 0.3 s; a channel starts at the lower of its two strengths and is up a few frames later
            for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) {
                if (want[ch] != devInt[ch]) {
                    out.add(BtProto.intensity(ch, want[ch]));
                    devInt[ch] = want[ch];
                }
            }
        }
    }

    /** Channels of mask 2nd..nth slower by d_k µs for SLIDE_MS: channel k falls k/n of the period behind the first. */
    private void startSlide(List<byte[]> out, int mask, int h) {
        int p = 1000000 / h;
        int n = Integer.bitCount(mask);
        double win = SLIDE_MS * 1000.0;
        int k = 0;
        slideFrames = 0;
        for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) {
            if ((mask & (1 << (ch - 1))) == 0) continue;
            if (k > 0) {
                // slower by d per own period, for win µs: slip = d · win / (p + d) = k·p/n
                double off = (double) k * p / n;
                int d = (int) Math.round(off * p / (win - off));
                if (d < 1) d = 1;
                out.add(BtProto.period(ch, p + d));
                slideMask |= 1 << (ch - 1);
                slideFrames++;
            }
            k++;
        }
        if (slideMask != 0) {
            slideGen++;
            slidePending = SLIDE_MS;
        }
    }

    /** The slide is cut short (pause, stop, new Hz, slots off): the slow channels back on the plain period now. */
    private void stopSlide(List<byte[]> out) {
        if (slideMask == 0) return;
        for (int ch = 1; ch <= BtSettings.CHANNELS; ch++) {        // the order they went slow: equal time for each
            if ((slideMask & (1 << (ch - 1))) != 0) out.add(BtProto.hz(ch, devHz[ch]));
        }
        slideMask = 0;
        slideGen++;
        slidePending = -1;
    }

    /**
     * Bridge: a slide was laid by the last command → {ms, gen, n}: its last n frames are the slow ones; from the ACK of
     * the first of them wait ms and call {@link #slideEnd}(gen). null = none. Taken once.
     */
    public synchronized long[] takeSlide() {
        if (slidePending < 0) return null;
        long[] r = {slidePending, slideGen, slideFrames};
        slidePending = -1;
        return r;
    }

    /** The slide's time is up: the slow channels back on the plain period, in the order they went slow (C2 → C8). */
    public synchronized List<byte[]> slideEnd(long gen) {
        List<byte[]> out = new ArrayList<byte[]>();
        if (gen != slideGen) return out;
        stopSlide(out);
        return out;
    }
}
