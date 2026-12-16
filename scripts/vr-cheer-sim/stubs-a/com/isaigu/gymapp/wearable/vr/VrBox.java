package com.isaigu.gymapp.wearable.vr;
public final class VrBox {
    static volatile int perMin;
    static boolean active() { return perMin > 0; }
    public static int perMinute() { return perMin; }
}
