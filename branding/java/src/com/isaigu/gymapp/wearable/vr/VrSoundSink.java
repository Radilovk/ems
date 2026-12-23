package com.isaigu.gymapp.wearable.vr;

/** The headset's sound, one 10 ms frame (receiver thread). Times: System.nanoTime() on the tablet. */
public interface VrSoundSink {
    void onVrSound(long captureNs, long arriveNs, int source, long index, float[] bands, float total, float peak);
}
