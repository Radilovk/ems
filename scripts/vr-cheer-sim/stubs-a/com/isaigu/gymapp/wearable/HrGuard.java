package com.isaigu.gymapp.wearable;
/** Sim stand-in: the session's kcal as the sim sets it. */
public final class HrGuard {
    public static volatile double kcal;
    public static double liveKcal() { return kcal; }
}
