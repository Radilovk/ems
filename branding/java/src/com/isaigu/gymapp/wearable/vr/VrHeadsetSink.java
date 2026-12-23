package com.isaigu.gymapp.wearable.vr;

/** The bHaptics listener's agent on the headset (1.5): its games and what is in front. Receiver thread. */
public interface VrHeadsetSink {
    /** One part of the games list: UTF-8 lines "pkg\tlabel\tvr". */
    void onHeadsetApps(int part, int parts, String body);

    /** Every 2 s: VrWire.HS_* flags and "pkg\tlabel" of the app in front ("" = unknown / the start screen). */
    void onHeadsetNow(int flags, String now);
}
