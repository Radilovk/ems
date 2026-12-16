package com.isaigu.gymapp.wearable.vr;

/**
 * How hard the client moves in the VR game, as MET (docs/xems-vr-cheer.md) — goes into the energy of the session
 * (AiEnergy.vrMet, beside the EMS) so the kcal and the encouraging notes hold the game's movement too. With the HR
 * band the heart branch already sees the movement; AiEnergy takes the larger branch, nothing is counted twice.
 *
 * <ul>
 *   <li>hands + head speed from the layer's pose / our game's VIEW (patched games, XEMS Studio);</li>
 *   <li>punches per minute from the bHaptics listener's zone hits (Thrill of the Fight and the other bHaptics games);</li>
 *   <li>a game in front with neither: light play.</li>
 * </ul>
 * All [D] — tunable; Compendium anchors: standing ≈ 1.5, punching bag 5.5, sparring 7.8.
 */
final class VrMotion {
    static final double MET_GAME_ONLY = 2.5;
    static final double MET_MAX = 9.0;
    static final long POSE_FRESH_MS = 5000L;
    /** Time constant of the speed average (s). */
    static final double TAU_S = 8.0;

    private static long lastAt;
    private static final int[] lastL = new int[3];
    private static final int[] lastR = new int[3];
    private static final int[] lastH = new int[3];
    private static boolean lastHasL;
    private static boolean lastHasR;
    private static double speed;
    private static long poseAt;

    private VrMotion() {}

    /** Every view of the client (cm, VrCoach.nowMs clock): the game's VIEW or the layer's pose turned into one. */
    static synchronized void onView(VrView v) {
        boolean hasL = v.srcL != VrView.SRC_NONE;
        boolean hasR = v.srcR != VrView.SRC_NONE;
        if (lastAt > 0) {
            double dt = (v.atMs - lastAt) / 1000.0;
            if (dt > 0.02 && dt < 0.5) {
                double s = 0;
                int n = 0;
                if (hasL && lastHasL) {
                    s += dist(v.handL, lastL) / 100.0 / dt;
                    n++;
                }
                if (hasR && lastHasR) {
                    s += dist(v.handR, lastR) / 100.0 / dt;
                    n++;
                }
                double hand = n > 0 ? Math.min(6.0, s / n) : 0;
                double head = Math.min(2.0, dist(v.head, lastH) / 100.0 / dt);
                speed += (hand + 1.5 * head - speed) * Math.min(1.0, dt / TAU_S);
                poseAt = v.atMs;
            } else if (dt >= 0.5) {
                speed *= Math.exp(-dt / TAU_S);
            }
        }
        System.arraycopy(v.handL, 0, lastL, 0, 3);
        System.arraycopy(v.handR, 0, lastR, 0, 3);
        System.arraycopy(v.head, 0, lastH, 0, 3);
        lastHasL = hasL;
        lastHasR = hasR;
        lastAt = v.atMs;
    }

    private static double dist(int[] a, int[] b) {
        double x = a[0] - b[0], y = a[1] - b[1], z = a[2] - b[2];
        return Math.sqrt(x * x + y * y + z * z);
    }

    /** MET from the mean speed of hands (+ 1.5 × head), m/s. Pure. */
    static double fromSpeed(double v) {
        return Math.max(1.5, Math.min(MET_MAX, 1.5 + 2.2 * v));
    }

    /** MET from punches in the last minute (0 = none). Pure. */
    static double fromPunches(int perMinute) {
        return perMinute <= 0 ? 0 : Math.max(2.5, Math.min(MET_MAX, 2.5 + perMinute / 25.0));
    }

    /** The MET now from what is known. Pure. */
    static double met(boolean poseFresh, double speedMs, boolean punching, int perMinute, boolean gameInFront) {
        double m = 0;
        if (poseFresh) m = Math.max(m, fromSpeed(speedMs));
        if (punching) m = Math.max(m, fromPunches(perMinute));
        if (m == 0 && gameInFront) m = MET_GAME_ONLY;
        return m;
    }

    /** The MET now (0 = nothing moves / no game). */
    static double now(boolean gameInFront) {
        long t = VrCoach.nowMs();
        boolean fresh;
        double v;
        synchronized (VrMotion.class) {
            fresh = poseAt > 0 && t - poseAt < POSE_FRESH_MS;
            v = speed;
        }
        return met(fresh, v, VrBox.active(), VrBox.perMinute(), gameInFront);
    }
}
