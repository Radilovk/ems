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
 * "Пулт VR" with the boxing game (docs/xems-vr-coach.md, layer mode): a fake patched game on loopback — the layer
 * pairs (HELLO), sends T_POSE 15× a second (the client 1 m off the game's origin, turned right, guard up, later the
 * hands drop) and zone hits (own punches L / R, a hit to the head now and then). No VIEW comes. The pult must show the
 * round (punches, hits taken), the twin around the tablet's own middle, "guard down", and the cue buttons must reach
 * the layer as T_BUZZ (left ×1, both ×2).
 */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 30, qualifiers = "w1280dp-h800dp-land-mdpi", instrumentedPackages = {"com.isaigu"})
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class SimVrBox {
    static final int MAGIC = 0x48525658, PORT = 47800;
    static final List<String> buzz = new ArrayList<String>();
    static volatile boolean run = true;
    static volatile boolean handsLow;
    static int seq = 1;

    static synchronized byte[] header(int type, int len) {
        byte[] p = new byte[len];
        ByteBuffer b = ByteBuffer.wrap(p).order(ByteOrder.LITTLE_ENDIAN);
        b.putInt(0, MAGIC);
        p[4] = 1;
        p[5] = (byte) type;
        b.putInt(8, 77);
        b.putInt(12, seq++);
        b.putLong(16, System.nanoTime());
        return p;
    }

    static byte[] pose() {
        byte[] p = header(0x08, 80);
        ByteBuffer b = ByteBuffer.wrap(p).order(ByteOrder.LITTLE_ENDIAN);
        p[24] = 7;
        float hx = 1.0f, hy = 1.72f, hz = 2.0f;                   // the game's own origin is elsewhere
        b.putFloat(28, hx); b.putFloat(32, hy); b.putFloat(36, hz);
        b.putFloat(40, 0f); b.putFloat(44, -0.70710677f); b.putFloat(48, 0f); b.putFloat(52, 0.70710677f);  // looks +X
        float y = handsLow ? 1.05f : 1.55f;
        b.putFloat(56, hx + 0.3f); b.putFloat(60, y); b.putFloat(64, hz - 0.2f);   // left hand (−Z = their left)
        b.putFloat(68, hx + 0.35f); b.putFloat(72, y); b.putFloat(76, hz + 0.2f);
        return p;
    }

    static byte[] zone(int region, int level) {
        byte[] p = header(0x06, 64);
        ByteBuffer b = ByteBuffer.wrap(p).order(ByteOrder.LITTLE_ENDIAN);
        p[24] = (byte) region;
        b.putShort(26, (short) 80);
        p[28] = 1;
        p[32] = (byte) level;
        return p;
    }

    static final class Layer implements Runnable {
        final DatagramSocket s;

        Layer(DatagramSocket s) {
            this.s = s;
        }

        @Override
        public void run() {
            byte[] rx = new byte[512];
            int tick = 0;
            try {
                InetAddress tab = InetAddress.getByName("127.0.0.1");
                s.setSoTimeout(66);
                while (run) {
                    send(tab, pose());
                    if (tick % 6 == 0) send(tab, zone(tick % 12 == 0 ? 1 : 2, 60 + tick % 40));   // own punches
                    if (tick % 25 == 0) send(tab, zone(5, 70));                                    // a hit to the head
                    if (tick % 15 == 0) send(tab, zone(6, 50));                                    // on the guard
                    tick++;
                    try {
                        DatagramPacket in = new DatagramPacket(rx, rx.length);
                        s.receive(in);
                        if (in.getLength() >= 36 && (rx[5] & 0xFF) == 0x85) {
                            synchronized (buzz) {
                                buzz.add((rx[24] & 0xFF) + "x" + (rx[25] & 0xFF));
                            }
                            System.out.println("SIM layer buzz hand " + (rx[24] & 0xFF) + " ×" + (rx[25] & 0xFF));
                        }
                    } catch (java.net.SocketTimeoutException ignored) {
                    }
                }
            } catch (Exception e) {
                System.out.println("SIM layer " + e);
            }
        }

        void send(InetAddress to, byte[] p) throws Exception {
            s.send(new DatagramPacket(p, p.length, to, PORT));
        }
    }

    static boolean got(String b) {
        synchronized (buzz) {
            return buzz.contains(b);
        }
    }

    static View top() {
        List<View> w = Ui.windows();
        return w.get(w.size() - 1);
    }

    @Test
    public void box() throws Exception {
        Activity a = App.launch();
        Class<?> bridge = Class.forName("com.isaigu.gymapp.wearable.vr.VrBridge");
        if (!(Boolean) bridge.getMethod("isListening").invoke(null)) {
            bridge.getMethod("attach", android.content.Context.class).invoke(null, a);
        }
        Ui.real(300);
        DatagramSocket layer = new DatagramSocket();
        byte[] hello = header(0x03, 120);
        String name = "com.fyian.TheThrillOfTheFight";
        hello[26] = (byte) name.length();
        System.arraycopy(name.getBytes("UTF-8"), 0, hello, 27, name.length());
        layer.send(new DatagramPacket(hello, hello.length, InetAddress.getByName("127.0.0.1"), PORT));
        Ui.real(300);
        Thread t = new Thread(new Layer(layer), "sim-layer");
        t.start();
        Ui.real(2500);

        View pult = top();
        boolean auto = !Ui.find(pult, "Пулт VR").isEmpty();
        System.out.println("SIM pult opened by itself: " + auto);
        if (!auto) {
            Class.forName("com.isaigu.gymapp.wearable.vr.VrPanel").getMethod("open", Activity.class).invoke(null, a);
            Ui.real(600);
            pult = top();
        }
        Ui.shot(Ui.root(a), "vr-box-1");
        Ui.dump(pult, "vr-box-1");
        assertTrue("the round shows", !Ui.find(pult, "Рундът").isEmpty());
        assertTrue("no game commands for boxing", Ui.find(pult, "Ниво +").isEmpty() || !Ui.find(pult, "Ниво +").get(0).isShown());

        assertTrue("📳 Лява", Ui.tap(pult, "📳 Лява"));
        Ui.real(500);
        assertTrue("⌖ Центрирай", Ui.tap(pult, "⌖ Центрирай"));
        Ui.real(500);
        handsLow = true;
        Ui.real(2200);
        Class<?> tw = Class.forName("com.isaigu.gymapp.wearable.vr.VrTwinView");
        Object view = Class.forName("com.isaigu.gymapp.wearable.vr.VrCoach").getMethod("view").invoke(null);
        String alert = (String) tw.getMethod("alert", view.getClass(), boolean.class).invoke(null, view, false);
        System.out.println("SIM alert " + alert);
        Ui.shot(Ui.root(a), "vr-box-2-guard");

        java.lang.reflect.Method show = Class.forName("com.isaigu.gymapp.wearable.vr.VrCoachOverlay")
                .getDeclaredMethod("show", android.content.Context.class);
        show.setAccessible(true);
        show.invoke(null, RuntimeEnvironment.getApplication());
        Ui.real(600);
        View card = top();
        Ui.shot(Ui.root(a), "vr-box-3-overlay");
        Ui.dump(card, "vr-box-3-overlay");
        assertTrue("📳 Двете", Ui.tap(card, "📳 Двете"));
        Ui.real(500);
        run = false;
        t.join(1000);
        layer.close();
        synchronized (buzz) {
            System.out.println("SIM buzz " + buzz);
        }
        assertTrue("left cue reached the layer", got("1x1"));
        assertTrue("both cue reached the layer", got("3x2"));
        assertTrue("guard down seen", alert != null && alert.startsWith("Гардът е долу"));
    }
}
