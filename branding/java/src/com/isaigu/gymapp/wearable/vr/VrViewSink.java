package com.isaigu.gymapp.wearable.vr;

import java.net.InetAddress;

/** Where a VIEW leaves the network layer (receiver thread): {@link VrCoach}. */
public interface VrViewSink {
    void onVrView(VrView v, InetAddress from, int port);
}
