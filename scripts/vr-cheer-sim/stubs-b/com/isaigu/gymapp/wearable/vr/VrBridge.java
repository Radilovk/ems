package com.isaigu.gymapp.wearable.vr;
/** Sim stand-in: the receiver the test runs. */
public final class VrBridge {
    static volatile VrTelemetryReceiver r;
    static VrTelemetryReceiver receiver() { return r; }
}
