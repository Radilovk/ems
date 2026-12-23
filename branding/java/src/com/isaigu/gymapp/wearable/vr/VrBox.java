package com.isaigu.gymapp.wearable.vr;

/**
 * The boxing round for the trainer (owner, 2026-12: "the boxing game too — we made a very good haptic sync there").
 * From what already comes in: the zone hits (bhaptics-spy) — the client's own punches are the hand dots, the hits
 * taken are vest / head / forearm — and the head + hands of the layer's pose (the guard). Counts since "↺ Нов рунд".
 * Receiver thread writes, the pult reads; plain volatile counters.
 */
public final class VrBox {
    /** Hands below the chin this long while the client boxes = "guard down". */
    static final long GUARD_MS = 1500L;
    /** The client boxes: a punch or a hit in the last this long. */
    static final long ACTIVE_MS = 8000L;
    /** A hand counts as "down" this far below the head, cm. */
    static final int GUARD_DROP_CM = 35;
    private static final int RING = 128;

    static volatile int punchL;
    static volatile int punchR;
    static volatile int powerSum;
    static volatile int head;
    static volatile int body;
    static volatile int blocked;
    static volatile long startMs = VrCoach.nowMs();
    /** For the twin's flashes. */
    static volatile long punchLAt;
    static volatile long punchRAt;
    static volatile long takenAt;
    static volatile int takenRegion;
    private static volatile long lowSince;
    private static final long[] punches = new long[RING];
    private static int pi;

    private VrBox() {}

    /** Every zone hit as it arrives (VrZoneRouter), before the suit's filters. */
    static void onHit(int region, int level) {
        long now = VrCoach.nowMs();
        switch (region) {
            case VrWire.ZR_HAND_L:
            case VrWire.ZR_HAND_R:
                if (region == VrWire.ZR_HAND_L) {
                    punchL++;
                    punchLAt = now;
                } else {
                    punchR++;
                    punchRAt = now;
                }
                powerSum += Math.max(0, Math.min(100, level));
                synchronized (punches) {
                    punches[pi++ % RING] = now;
                }
                return;
            case VrWire.ZR_HEAD:
                head++;
                break;
            case VrWire.ZR_FOREARM_L:
            case VrWire.ZR_FOREARM_R:
                blocked++;
                break;
            case VrWire.ZR_VEST_FRONT:
            case VrWire.ZR_VEST_BACK:
                body++;
                break;
            default:
                return;
        }
        takenRegion = region;
        takenAt = now;
    }

    /** "↺ Нов рунд". */
    public static void reset() {
        punchL = 0;
        punchR = 0;
        powerSum = 0;
        head = 0;
        body = 0;
        blocked = 0;
        lowSince = 0;
        synchronized (punches) {
            java.util.Arrays.fill(punches, 0);
            pi = 0;
        }
        startMs = VrCoach.nowMs();
    }

    public static int punches() {
        return punchL + punchR;
    }

    public static boolean any() {
        return punches() + head + body + blocked > 0;
    }

    /** Average punch power, % of the game's strongest dot; −1 none. */
    public static int power() {
        int n = punches();
        return n > 0 ? Math.round(powerSum / (float) n) : -1;
    }

    /** Punches in the last minute. */
    public static int perMinute() {
        long from = VrCoach.nowMs() - 60000L;
        int n = 0;
        synchronized (punches) {
            for (long t : punches) {
                if (t > 0 && t >= from) n++;
            }
        }
        return n;
    }

    static boolean active() {
        long now = VrCoach.nowMs();
        long last = Math.max(Math.max(punchLAt, punchRAt), takenAt);
        return last > 0 && now - last < ACTIVE_MS;
    }

    /** Every layer pose: are both hands well below the head? */
    static void onPose(VrView v) {
        boolean low = v.srcL != VrView.SRC_NONE && v.srcR != VrView.SRC_NONE
                && v.handL[1] < v.head[1] - GUARD_DROP_CM && v.handR[1] < v.head[1] - GUARD_DROP_CM;
        if (!low) {
            lowSince = 0;
        } else if (lowSince == 0) {
            lowSince = v.atMs;
        }
    }

    /** The guard is down now (hands low > 1.5 s while the client boxes). */
    public static boolean guardDown() {
        long s = lowSince;
        return s > 0 && VrCoach.nowMs() - s > GUARD_MS && active();
    }
}
