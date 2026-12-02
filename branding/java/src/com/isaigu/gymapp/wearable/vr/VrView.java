package com.isaigu.gymapp.wearable.vr;

import java.nio.ByteBuffer;

/**
 * One VIEW from XEMS Studio (vr-workout/scripts/game/coach.gd view_body): what the client does now, for the trainer's
 * picture ({@link VrTwinView}). Game frame: the spot the client was centred on, floor = 0, −Z ahead; centimetres.
 * <pre>
 * 24 st u8 · flags u8 · level u8 · combo u8 · score i32 · played s u16 · left s u16 (0xFFFF none) · ack u32
 * 40 head x,y,z i16 · yaw i16 (0.1°, 0 = ahead, + right) · pitch i16 (0.1°)
 * 50 left hand x,y,z i16 · 56 right hand x,y,z i16 · 62 src u8 (low nibble left, high right: 0 none 1 ctrl 2 hand)
 * 63 n u8 · 64 res · 68 standing height u16 cm · 70 res · 72 n × {kind u8, flags u8 (bonus, side), x,y,z i16}
 * </pre>
 */
public final class VrView {
    /** coach.gd / game.gd Game.St. */
    public static final int ST_IDLE = 0, ST_MENU = 1, ST_TUTORIAL = 2, ST_PRACTICE = 3, ST_COUNTDOWN = 4, ST_PLAY = 5,
            ST_SUMMARY = 6;
    public static final int F_PAUSED = 1, F_CHEF = 2, F_MENU = 4, F_LEGS = 8, F_XR = 16;
    public static final int SRC_NONE = 0, SRC_CONTROLLER = 1, SRC_HAND = 2;
    /** Defs.Kind: HAND, KNEE, FOOT, LOW, BLOCK, DUCK, LEAN_L, LEAN_R, WALL_L, WALL_R, FOOD, APPLE. */
    public static final int K_HAND = 0, K_KNEE = 1, K_FOOT = 2, K_LOW = 3, K_BLOCK = 4, K_FOOD = 10, K_APPLE = 11;
    public static final int MAX_ELEMS = 12;

    public int st;
    public int flags;
    public int level;
    public int combo;
    public int score;
    public int playedS;
    public int leftS = -1;
    public long ack;
    public final int[] head = new int[3];
    public int yawDeci;
    public int pitchDeci;
    public final int[] handL = new int[3];
    public final int[] handR = new int[3];
    public int srcL;
    public int srcR;
    public int standCm;
    public int n;
    public final int[] kind = new int[MAX_ELEMS];
    public final int[] eflags = new int[MAX_ELEMS];
    public final int[][] elem = new int[MAX_ELEMS][3];
    /** Built from the layer's pose (a game without our VIEW, e.g. boxing): no game commands, no things flying. */
    public boolean layer;
    /** System.nanoTime() / 1e6 when it arrived. */
    public long atMs;

    public static VrView parse(ByteBuffer b, long atMs) {
        VrView v = new VrView();
        v.st = b.get(24) & 0xFF;
        v.flags = b.get(25) & 0xFF;
        v.level = b.get(26) & 0xFF;
        v.combo = b.get(27) & 0xFF;
        v.score = b.getInt(28);
        v.playedS = b.getShort(32) & 0xFFFF;
        int left = b.getShort(34) & 0xFFFF;
        v.leftS = left == 0xFFFF ? -1 : left;
        v.ack = b.getInt(36) & 0xFFFFFFFFL;
        v3(b, 40, v.head);
        v.yawDeci = b.getShort(46);
        v.pitchDeci = b.getShort(48);
        v3(b, 50, v.handL);
        v3(b, 56, v.handR);
        int src = b.get(62) & 0xFF;
        v.srcL = src & 0x0F;
        v.srcR = src >> 4;
        v.n = Math.min(MAX_ELEMS, b.get(63) & 0xFF);
        v.standCm = b.getShort(68) & 0xFFFF;
        for (int i = 0; i < v.n; i++) {
            int o = 72 + i * 8;
            v.kind[i] = b.get(o) & 0xFF;
            v.eflags[i] = b.get(o + 1) & 0xFF;
            v3(b, o + 2, v.elem[i]);
        }
        v.atMs = atMs;
        return v;
    }

    private static void v3(ByteBuffer b, int o, int[] out) {
        out[0] = b.getShort(o);
        out[1] = b.getShort(o + 2);
        out[2] = b.getShort(o + 4);
    }

    public boolean paused() {
        return (flags & F_PAUSED) != 0;
    }

    public boolean playing() {
        return st == ST_PLAY || st == ST_COUNTDOWN || st == ST_PRACTICE || st == ST_TUTORIAL;
    }

    /** Centimetres the head is from the middle (floor plane). */
    public int offCentreCm() {
        return (int) Math.round(Math.hypot(head[0], head[2]));
    }

    /** Degrees the head looks away from ahead: − left, + right, −180..180. */
    public int yawDeg() {
        return Math.round(yawDeci / 10f);
    }

    /** Head height now / standing height, % (100 = tall, ~60 = deep squat); −1 unknown. */
    public int heightPct() {
        return standCm > 50 ? Math.round(head[1] * 100f / standCm) : -1;
    }
}
