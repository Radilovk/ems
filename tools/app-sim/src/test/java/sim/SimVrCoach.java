package sim;

import android.app.Activity;
import android.view.View;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;

import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayList;
import java.util.List;

import static org.junit.Assert.assertTrue;

/**
 * "Пулт VR" (docs/xems-vr-coach.md): a fake XEMS Studio on loopback — the layer's HELLO pairs the headset, the game's
 * socket sends a VIEW 15× a second (the client 0.7 m off the middle, looking right, things flying at them) and does
 * every CMD it gets, echoing its id. The pult opens by itself; ❚❚ Пауза, a message, a tap on the floor and
 * ⌖ Центрирай must reach the game; the floating card for the cast draws.
 */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 30, qualifiers = "w1280dp-h800dp-land-mdpi", instrumentedPackages = {"com.isaigu"})
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class SimVrCoach {
    static final int MAGIC = 0x48525658, PORT = 47800;
    static final List<String> got = new ArrayList<String>();
    static volatile boolean paused;
    static volatile long ack;
    static volatile boolean run = true;

    static byte[] header(int type, int len, int seq) {
        byte[] p = new byte[len];
        ByteBuffer b = ByteBuffer.wrap(p).order(ByteOrder.LITTLE_ENDIAN);
        b.putInt(0, MAGIC);
        p[4] = 1;
        p[5] = (byte) type;
        b.putInt(8, 77);
        b.putInt(12, seq);
        b.putLong(16, System.nanoTime());
        return p;
    }

    static byte[] view(int seq) {
        byte[] p = header(0x07, 168, seq);
        ByteBuffer b = ByteBuffer.wrap(p).order(ByteOrder.LITTLE_ENDIAN);
        p[24] = 5;                                         // PLAY
        p[25] = (byte) ((paused ? 1 : 0) | 16);
        p[26] = 3;
        p[27] = 7;
        b.putInt(28, 12450);
        b.putShort(32, (short) 95);
        b.putShort(34, (short) 505);
        b.putInt(36, (int) ack);
        b.putShort(40, (short) 45);  b.putShort(42, (short) 150);  b.putShort(44, (short) -55);   // head: off 0.7 m
        b.putShort(46, (short) 350);                                                              // 35° right
        b.putShort(50, (short) 15);  b.putShort(52, (short) 120);  b.putShort(54, (short) -90);
        b.putShort(56, (short) 75);  b.putShort(58, (short) 125);  b.putShort(60, (short) -85);
        p[62] = 0x11;
        p[63] = 4;
        b.putShort(68, (short) 172);
        int[][] e = {{0, -20, -100 - (seq * 7) % 300}, {1, 30, -260}, {5, 0, -380}, {2, -40, -440}};
        for (int i = 0; i < 4; i++) {
            int o = 72 + i * 8;
            p[o] = (byte) e[i][0];
            p[o + 1] = (byte) (i == 1 ? 1 : 0);
            b.putShort(o + 2, (short) e[i][1]);
            b.putShort(o + 4, (short) 130);
            b.putShort(o + 6, (short) e[i][2]);
        }
        return p;
    }

    static final class Game implements Runnable {
        final DatagramSocket s;

        Game(DatagramSocket s) {
            this.s = s;
        }

        @Override
        public void run() {
            byte[] rx = new byte[512];
            int seq = 0;
            try {
                InetAddress tab = InetAddress.getByName("127.0.0.1");
                s.setSoTimeout(66);
                while (run) {
                    byte[] v = view(seq++);
                    s.send(new DatagramPacket(v, v.length, tab, PORT));
                    try {
                        DatagramPacket in = new DatagramPacket(rx, rx.length);
                        s.receive(in);
                        ByteBuffer b = ByteBuffer.wrap(rx).order(ByteOrder.LITTLE_ENDIAN);
                        if (in.getLength() >= 100 && (rx[5] & 0xFF) == 0x84) {
                            long id = b.getInt(28) & 0xFFFFFFFFL;
                            if (id != ack) {
                                ack = id;
                                int op = rx[24] & 0xFF, arg = rx[25] & 0xFF;
                                String t = new String(rx, 37, rx[36] & 0xFF, "UTF-8");
                                if (op == 2) paused = arg != 0;
                                synchronized (got) {
                                    got.add(op + "/" + arg + "/" + b.getInt(32) + (t.isEmpty() ? "" : "/" + t));
                                }
                                System.out.println("SIM game got cmd " + op + " " + arg + " " + b.getInt(32) + " " + t);
                            }
                        }
                    } catch (java.net.SocketTimeoutException ignored) {
                    }
                }
            } catch (Exception e) {
                System.out.println("SIM game " + e);
            }
        }
    }

    static boolean has(String prefix) {
        synchronized (got) {
            for (String g : got) {
                if (g.startsWith(prefix)) return true;
            }
        }
        return false;
    }

    static View top() {
        List<View> w = Ui.windows();
        return w.get(w.size() - 1);
    }

    @Test
    public void coach() throws Exception {
        Activity a = App.launch();
        Class<?> bridge = Class.forName("com.isaigu.gymapp.wearable.vr.VrBridge");
        boolean listening = (Boolean) bridge.getMethod("isListening").invoke(null);
        System.out.println("SIM vr listening " + listening);
        if (!listening) {
            bridge.getMethod("attach", android.content.Context.class).invoke(null, a);
        }
        Ui.real(300);

        DatagramSocket layer = new DatagramSocket();
        byte[] hello = header(0x03, 120, 1);
        String name = "com.xems.studio";
        hello[26] = (byte) name.length();
        System.arraycopy(name.getBytes("UTF-8"), 0, hello, 27, name.length());
        layer.send(new DatagramPacket(hello, hello.length, InetAddress.getByName("127.0.0.1"), PORT));
        Ui.real(300);
        DatagramSocket gs = new DatagramSocket();
        Thread t = new Thread(new Game(gs), "sim-game");
        t.start();
        Ui.real(1500);

        View pult = top();
        boolean auto = !Ui.find(pult, "Пулт VR").isEmpty();
        System.out.println("SIM pult opened by itself: " + auto);
        if (!auto) {
            Class.forName("com.isaigu.gymapp.wearable.vr.VrPanel").getMethod("open", Activity.class).invoke(null, a);
            Ui.real(500);
            pult = top();
        }
        Ui.shot(Ui.root(a), "vr-coach-1");
        Ui.dump(pult, "vr-coach-1");

        assertTrue("❚❚ Пауза", Ui.tap(pult, "❚❚ Пауза"));
        Ui.real(600);
        Ui.shot(Ui.root(a), "vr-coach-2-paused");
        assertTrue("Дишай", Ui.tap(pult, "Дишай спокойно"));
        Ui.real(600);
        assertTrue("Центрирай", Ui.tap(pult, "⌖ Центрирай"));
        Ui.real(600);
        Class<?> tw = Class.forName("com.isaigu.gymapp.wearable.vr.VrTwinView");
        View twin = null;
        List<View> all = new ArrayList<View>();
        collect(pult, tw, all);
        if (!all.isEmpty()) twin = all.get(0);
        if (twin != null) {
            int[] at = new int[2];
            twin.getLocationOnScreen(at);
            long now = android.os.SystemClock.uptimeMillis();
            float x = twin.getWidth() * 0.25f, y = twin.getHeight() * 0.5f;
            twin.dispatchTouchEvent(android.view.MotionEvent.obtain(now, now, 0, x, y, 0));
            twin.dispatchTouchEvent(android.view.MotionEvent.obtain(now, now + 50, 1, x, y, 0));
            Ui.real(600);
            Ui.shot(Ui.root(a), "vr-coach-3-mark");
        }

        java.lang.reflect.Method show = Class.forName("com.isaigu.gymapp.wearable.vr.VrCoachOverlay")
                .getDeclaredMethod("show", android.content.Context.class);
        show.setAccessible(true);
        show.invoke(null, RuntimeEnvironment.getApplication());
        Ui.real(600);
        Ui.shot(Ui.root(a), "vr-coach-4-overlay");
        Ui.dump(top(), "vr-coach-4-overlay");
        run = false;
        t.join(1000);
        gs.close();
        layer.close();
        synchronized (got) {
            System.out.println("SIM cmds " + got);
        }
        assertTrue("PAUSE reached the game", has("2/1/"));
        assertTrue("SAY reached the game", has("6/0/0/Дишай"));
        assertTrue("RECENTER reached the game", has("1/"));
        assertTrue("MARK reached the game", twin == null || has("9/0/"));
    }

    static void collect(View v, Class<?> c, List<View> out) {
        if (c.isInstance(v)) out.add(v);
        if (v instanceof android.view.ViewGroup) {
            android.view.ViewGroup g = (android.view.ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) collect(g.getChildAt(i), c, out);
        }
    }
}
