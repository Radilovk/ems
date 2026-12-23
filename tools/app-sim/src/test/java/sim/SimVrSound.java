package sim;

import android.app.Activity;
import android.view.View;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;

import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

import static org.junit.Assert.assertTrue;

/**
 * The headset's sound → the suit (docs/xems-vr-sound.md) in the real APK: a fake bHaptics listener on loopback pairs
 * (HELLO) and sends the sound of a 120 BPM track as T_AUDIO bands every 10 ms; the VR sheet must show it coming, the
 * beat caught, the Wi-Fi delay, and the one-tap mode + the sync stepper.
 */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 30, qualifiers = "w1280dp-h800dp-land-mdpi", instrumentedPackages = {"com.isaigu"})
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class SimVrSound {
    static final int MAGIC = 0x48525658, PORT = 47800;
    static volatile boolean run = true;
    static int seq = 1;

    static synchronized byte[] header(int type, int len, long t) {
        byte[] p = new byte[len];
        ByteBuffer b = ByteBuffer.wrap(p).order(ByteOrder.LITTLE_ENDIAN);
        b.putInt(0, MAGIC);
        p[4] = 1;
        p[5] = (byte) type;
        b.putInt(8, 99);
        b.putInt(12, seq++);
        b.putLong(16, t);
        return p;
    }

    /** 10 ms of a 120 BPM track as band powers: a kick (sub + kick + bass) on every beat, a bass line, hats. */
    static byte[] frame(long i) {
        byte[] p = header(0x09, 72, System.nanoTime() - 6000000L);
        ByteBuffer b = ByteBuffer.wrap(p).order(ByteOrder.LITTLE_ENDIAN);
        long inBeat = i % 50;
        float kick = inBeat < 12 ? (float) (0.08 * Math.exp(-inBeat / 4.0)) : 0f;
        float[] bands = {kick + 0.0005f, kick * 0.8f + 0.003f, kick * 0.3f + 0.004f, 0.002f, 0.001f, 0.0008f,
                (i % 25 < 2 ? 0.002f : 0.0002f), 0.0001f};
        float total = 0;
        p[24] = 1;
        p[25] = 8;
        b.putShort(26, (short) 10);
        b.putInt(28, (int) i);
        for (int k = 0; k < 8; k++) {
            b.putFloat(32 + k * 4, bands[k]);
            total += bands[k];
        }
        b.putFloat(64, total);
        b.putFloat(68, 0.8f);
        return p;
    }

    static final class Spy implements Runnable {
        final DatagramSocket s;

        Spy(DatagramSocket s) {
            this.s = s;
        }

        @Override
        public void run() {
            try {
                InetAddress tab = InetAddress.getByName("127.0.0.1");
                long i = 0;
                long next = System.nanoTime();
                while (run) {
                    if (i % 100 == 0) {
                        byte[] h = header(0x03, 120, System.nanoTime());
                        String n = "xems-bhaptics-spy";
                        h[26] = (byte) n.length();
                        System.arraycopy(n.getBytes("UTF-8"), 0, h, 27, n.length());
                        s.send(new DatagramPacket(h, h.length, tab, PORT));
                    }
                    byte[] f = frame(i++);
                    s.send(new DatagramPacket(f, f.length, tab, PORT));
                    next += 10000000L;
                    long w = (next - System.nanoTime()) / 1000000L;
                    if (w > 0) Thread.sleep(w);
                }
            } catch (Exception e) {
                System.out.println("SIM spy " + e);
            }
        }
    }

    @Test
    public void sound() throws Exception {
        Activity a = App.launch();
        Class<?> bridge = Class.forName("com.isaigu.gymapp.wearable.vr.VrBridge");
        if (!(Boolean) bridge.getMethod("isListening").invoke(null)) {
            bridge.getMethod("attach", android.content.Context.class).invoke(null, a);
        }
        Ui.real(300);
        DatagramSocket sock = new DatagramSocket();
        Thread t = new Thread(new Spy(sock), "sim-spy");
        t.start();
        Ui.real(9000);                                  // a few seconds of beats: the tempo locks
        Class.forName("com.isaigu.gymapp.wearable.vr.VrPanel").getMethod("openSettings", Activity.class).invoke(null, a);
        Ui.real(800);
        View sheet = Ui.windows().get(Ui.windows().size() - 1);
        Ui.shot(Ui.root(a), "vr-sound-1");
        Ui.dump(sheet, "vr-sound-1");
        Object snd = Class.forName("com.isaigu.gymapp.wearable.vr.VrSound").getField("INSTANCE").get(null);
        int bpm = (Integer) snd.getClass().getMethod("bpm").invoke(snd);
        java.lang.reflect.Method m = Class.forName("com.isaigu.gymapp.wearable.vr.VrPanel").getDeclaredMethod("soundText");
        m.setAccessible(true);
        String line = (String) m.invoke(null);
        System.out.println("SIM sound bpm=" + bpm + " line=" + line);
        assertTrue("+ sync", Ui.tap(sheet, "+"));
        run = false;
        t.join(1000);
        sock.close();
        assertTrue("tempo found", Math.abs(bpm - 120) <= 2);
        assertTrue("the sheet says the beat is caught", line.contains("в такт"));
        assertTrue("one-tap mode", !Ui.find(sheet, "Ритъм + акценти").isEmpty());
    }
}
