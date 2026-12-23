package com.isaigu.gymapp.wearable.vr;

import java.net.InetAddress;

/** Where a T_POSE from the layer leaves the network layer (receiver thread): {@link VrCoach}. */
public interface VrPoseSink {
    void onVrPose(VrPose p, InetAddress from, int port);
}
