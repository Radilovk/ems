package com.isaigu.gymapp.wearable.vr;

/**
 * A game without our own VIEW (the boxing game, any patched game): the layer's T_POSE → a {@link VrView} the twin can
 * draw. The game's space has its own origin and its own "ahead"; the tablet keeps its own middle + ahead instead —
 * the first pose sets them, the trainer's ⌖ sets them again (where the client stands and looks now). Standing height
 * = the highest head seen since then (a squat / a duck shows on the gauge). Pure Java; the receiver thread calls it.
 */
public final class VrPoseTwin {
    private boolean haveOrigin;
    private float ox;
    private float oz;
    private float yaw0;
    private float standM;
    private volatile boolean recentre;

    /** ⌖ on the pult: the next pose is the new middle and the new ahead. */
    public void recentre() {
        recentre = true;
    }

    public synchronized VrView toView(VrPose p) {
        VrView v = new VrView();
        v.layer = true;
        v.st = VrView.ST_PLAY;
        v.flags = VrView.F_XR;
        v.atMs = p.atMs;
        if (!p.has(VrPose.F_HEAD)) {
            v.srcL = VrView.SRC_NONE;
            v.srcR = VrView.SRC_NONE;
            return haveOrigin ? v : null;
        }
        float yaw = p.yaw();
        if (!haveOrigin || recentre) {
            haveOrigin = true;
            recentre = false;
            ox = p.head[0];
            oz = p.head[2];
            yaw0 = yaw;
            standM = 0;
        }
        standM = Math.max(standM, p.head[1]);
        local(p.head, v.head);
        float dy = yaw - yaw0;
        while (dy > Math.PI) dy -= 2 * Math.PI;
        while (dy < -Math.PI) dy += 2 * Math.PI;
        v.yawDeci = Math.round((float) Math.toDegrees(dy) * 10f);
        v.pitchDeci = Math.round((float) Math.toDegrees(p.pitch()) * 10f);
        if (p.has(VrPose.F_LEFT)) {
            local(p.left, v.handL);
            v.srcL = VrView.SRC_CONTROLLER;
        }
        if (p.has(VrPose.F_RIGHT)) {
            local(p.right, v.handR);
            v.srcR = VrView.SRC_CONTROLLER;
        }
        v.standCm = Math.round(standM * 100f);
        return v;
    }

    /** Game metres → the tablet's frame: around the middle, −Z = the trainer's ahead, centimetres. */
    private void local(float[] w, int[] out) {
        float dx = w[0] - ox;
        float dz = w[2] - oz;
        double c = Math.cos(yaw0);
        double s = Math.sin(yaw0);
        out[0] = (int) Math.round((dx * c + dz * s) * 100);
        out[1] = Math.round(w[1] * 100f);
        out[2] = (int) Math.round((-dx * s + dz * c) * 100);
    }
}
