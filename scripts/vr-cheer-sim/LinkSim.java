package com.isaigu.gymapp.wearable.vr;

import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * The listener 1.5 ↔ the tablet over real UDP (loopback): a patched game's layer is paired first, the listener runs
 * beside it (aux), its games and what is in front reach VrHeadset, the tablet's note and "start this game" reach the
 * listener — and the layer's link never flaps.
 */
public class LinkSim {
    static int fails;

    static void check(boolean ok, String what) {
        System.out.println((ok ? "  ok   " : "  FAIL ") + what);
        if (!ok) fails++;
    }

    static final class Links implements VrHapticSink {
        final List<String> ev = new ArrayList<String>();

        @Override
        public synchronized void onVrLink(boolean up, String app) {
            ev.add((up ? "up " : "down ") + app);
        }

        @Override
        public void onVrHaptic(VrHapticEvent e) {
        }

        @Override
        public void onVrStop(int hand, int reason, long tNs) {
        }
    }

    static final class Got implements com.xems.bhspy.TestHook.Commands {
        volatile String note = "";
        volatile String launch = "";
        volatile int notes;

        @Override
        public void onNote(int id, int kind, String text) {
            note = text;
            notes++;
        }

        @Override
        public void onAppCmd(int op, int id, String arg) {
            if (op == VrWire.APP_LAUNCH) launch = arg;
        }
    }

    static byte[] hello(String name, int session, int seq) {
        ByteBuffer b = ByteBuffer.allocate(VrWire.LEN_HELLO).order(ByteOrder.LITTLE_ENDIAN);
        b.putInt(0, VrWire.MAGIC);
        b.put(4, (byte) 1);
        b.put(5, (byte) VrWire.T_HELLO);
        b.putInt(8, session);
        b.putInt(12, seq);
        byte[] n = name.getBytes();
        b.put(26, (byte) n.length);
        for (int i = 0; i < n.length; i++) b.put(27 + i, n[i]);
        return b.array();
    }

    public static void main(String[] a) throws Exception {
        int port = Integer.parseInt(a[0]);
        Links links = new Links();
        VrTelemetryReceiver r = new VrTelemetryReceiver(null, links, port, 60);
        r.setHeadsetSink(VrHeadset.INSTANCE);
        r.start();
        VrBridge.r = r;
        InetAddress lo = InetAddress.getByName("127.0.0.1");

        // a patched game's layer pairs first and keeps saying hello
        DatagramSocket layer = new DatagramSocket();
        for (int i = 0; i < 3; i++) {
            layer.send(new DatagramPacket(hello("com.some.game", 77, i + 1), VrWire.LEN_HELLO, lo, port));
            Thread.sleep(100);
        }

        // the listener (the real TabletLink of bhaptics-spy) finds the tablet
        Got got = new Got();
        Object link = com.xems.bhspy.TestHook.start(lo, port, got);
        long until = System.currentTimeMillis() + 8000;
        int seq = 10;
        while (System.currentTimeMillis() < until && !(VrHeadset.INSTANCE.linked() && !VrHeadset.INSTANCE.games().isEmpty())) {
            layer.send(new DatagramPacket(hello("com.some.game", 77, seq++), VrWire.LEN_HELLO, lo, port));
            com.xems.bhspy.TestHook.tick(link, Arrays.asList("com.beatgames.beatsaber\tBeat Saber\t1",
                    "com.thrillofthefight\tThe Thrill of the Fight\t1", "org.videolan.vlc\tVLC\t0"),
                    "com.thrillofthefight\tThe Thrill of the Fight");
            Thread.sleep(300);
        }
        check(com.xems.bhspy.TestHook.linked(link), "the listener is linked (ACKed beside the layer)");
        check(r.listener() != null, "the tablet knows where the listener answers");
        check(VrHeadset.INSTANCE.games().size() == 3, "3 games reached the tablet (" + VrHeadset.INSTANCE.games().size() + ")");
        check(VrHeadset.INSTANCE.playingLabel().equals("The Thrill of the Fight"), "what is in front: " + VrHeadset.INSTANCE.playingLabel());

        VrHeadset.INSTANCE.note("Изгори 90 kcal (2 бисквити 🍪)");
        VrHeadset.INSTANCE.launch("com.beatgames.beatsaber");
        until = System.currentTimeMillis() + 3000;
        while (System.currentTimeMillis() < until && (got.note.isEmpty() || got.launch.isEmpty())) {
            layer.send(new DatagramPacket(hello("com.some.game", 77, seq++), VrWire.LEN_HELLO, lo, port));
            Thread.sleep(100);
        }
        check(got.note.equals("Изгори 90 kcal (2 бисквити 🍪)"), "the note reached the listener: " + got.note);
        check(got.launch.equals("com.beatgames.beatsaber"), "\"start Beat Saber\" reached the listener");
        // a long note is cut on a character, never in the middle of a Cyrillic letter
        StringBuilder lng = new StringBuilder();
        for (int i = 0; i < 100; i++) lng.append('ш');
        byte[] p = VrHeadset.notePacket(1, 0, lng.toString());
        check((p[29] & 0xFF) == 128 && new String(p, 32, 128, "UTF-8").equals(lng.substring(0, 64)), "128 B = 64 Cyrillic letters, clean cut");

        synchronized (links) {
            System.out.println("  links: " + links.ev);
            check(links.ev.size() == 1 && links.ev.get(0).equals("up com.some.game"), "the layer's link never flapped");
        }
        com.xems.bhspy.TestHook.stop(link);
        r.stop();
        layer.close();
        System.out.println(fails == 0 ? "LINK OK" : "LINK FAILED: " + fails);
        System.exit(fails == 0 ? 0 : 1);
    }
}
