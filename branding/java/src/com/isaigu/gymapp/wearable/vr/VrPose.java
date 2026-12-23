package com.isaigu.gymapp.wearable.vr;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/**
 * One T_POSE from the XEMS OpenXR layer (vr-bridge/quest-layer, any patched game — the boxing game too): the head and
 * the two controllers as the game itself located them, in the game's space (metres, +Y up, −Z ahead). The tablet
 * turns it into a {@link VrView} around its own middle / ahead ({@link VrPoseTwin}). Pure Java (host tests).
 * <pre>24 flags u8 (1 head, 2 left, 4 right) · 3 res · 28 head xyz f32 · 40 head quat xyzw f32 · 56 left xyz · 68 right xyz</pre>
 */
public final class VrPose {
    public static final int F_HEAD = 1, F_LEFT = 2, F_RIGHT = 4;

    public int flags;
    public final float[] head = new float[3];
    public final float[] q = new float[4];
    public final float[] left = new float[3];
    public final float[] right = new float[3];
    public long atMs;

    public static VrPose parse(ByteBuffer b, long atMs) {
        VrPose p = new VrPose();
        p.flags = b.get(24) & 0xFF;
        for (int i = 0; i < 3; i++) {
            p.head[i] = b.getFloat(28 + i * 4);
            p.left[i] = b.getFloat(56 + i * 4);
            p.right[i] = b.getFloat(68 + i * 4);
        }
        for (int i = 0; i < 4; i++) {
            p.q[i] = b.getFloat(40 + i * 4);
        }
        p.atMs = atMs;
        return p;
    }

    public boolean has(int f) {
        return (flags & f) != 0;
    }

    /** Where the head looks on the floor plane: radians, 0 = −Z, + = to the right (+X). */
    public float yaw() {
        float x = q[0], y = q[1], z = q[2], w = q[3];
        // forward = rotate (0, 0, −1)
        float fx = -(2f * (x * z + w * y));
        float fz = -(1f - 2f * (x * x + y * y));
        return (float) Math.atan2(fx, -fz);
    }

    /** Pitch of the look, radians (+ up). */
    public float pitch() {
        float x = q[0], y = q[1], z = q[2], w = q[3];
        float fy = -(2f * (y * z - w * x));
        return (float) Math.asin(Math.max(-1f, Math.min(1f, fy)));
    }

    /** The trainer's cue to the layer: a controller vibrates (hand 1 left, 2 right, 3 both). */
    public static byte[] buzzPacket(int hand, int count, int pulseMs, int gapMs, float amplitude) {
        byte[] p = new byte[VrWire.LEN_BUZZ];
        ByteBuffer b = ByteBuffer.wrap(p).order(ByteOrder.LITTLE_ENDIAN);
        b.putInt(0, VrWire.MAGIC);
        p[4] = (byte) VrWire.VERSION;
        p[5] = (byte) VrWire.T_BUZZ;
        b.putLong(16, System.nanoTime());
        p[24] = (byte) hand;
        p[25] = (byte) count;
        b.putShort(26, (short) pulseMs);
        b.putShort(28, (short) gapMs);
        b.putFloat(32, amplitude);
        return p;
    }
}
