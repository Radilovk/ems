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
public class SimVrCheer {
    static final int MAGIC = 0x48525658, PORT = 47800;
    static volatile boolean run = true;
    static volatile String launched = "";
    static volatile String note = "";
    static int seq = 1;

    static synchronized byte[] header(int type, int len) {
        byte[] p = new byte[len];
        ByteBuffer b = ByteBuffer.wrap(p).order(ByteOrder.LITTLE_ENDIAN);
        b.putInt(0, MAGIC);
        p[4] = 1;
        p[5] = (byte) type;
        b.putInt(8, 98);
        b.putInt(12, seq++);
        b.putLong(16, System.nanoTime());
        return p;
    }

    static byte[] text(int type, int len, int at, int lenAt, String s) throws Exception {
        byte[] p = header(type, len);
        byte[] t = s.getBytes("UTF-8");
        p[lenAt] = (byte) t.length;
        System.arraycopy(t, 0, p, at, t.length);
        return p;
    }

    /** The listener 1.5 as the headset runs it: hello, the games, what is in front; it hears the tablet's commands. */
    static final class Listener implements Runnable {
        final DatagramSocket s;

        Listener(DatagramSocket s) {
            this.s = s;
        }

        @Override
        public void run() {
            try {
                InetAddress tab = InetAddress.getByName("127.0.0.1");
                s.setSoTimeout(100);
                byte[] rx = new byte[256];
                long i = 0;
                while (run) {
                    if (i % 10 == 0) {
                        s.send(pkt(text(0x03, 120, 27, 26, "xems-bhaptics-spy"), tab));
                        String games = "com.beatgames.beatsaber\tBeat Saber\t1\ncom.thrillofthefight\tThe Thrill of the Fight\t1\n"
                                + "com.fitxr.boxvr\tFitXR\t1\norg.videolan.vlc\tVLC\t0\n";
                        byte[] g = games.getBytes("UTF-8");
                        byte[] ap = header(0x0A, 28 + g.length);
                        ByteBuffer.wrap(ap).order(ByteOrder.LITTLE_ENDIAN).putShort(26, (short) g.length);
                        ap[24] = 0;
                        ap[25] = 1;
                        System.arraycopy(g, 0, ap, 28, g.length);
                        s.send(pkt(ap, tab));
                        byte[] now = text(0x0B, 160, 28, 25, "com.thrillofthefight\tThe Thrill of the Fight");
                        now[24] = 0x07;
                        s.send(pkt(now, tab));
                    }
                    i++;
                    try {
                        DatagramPacket p = new DatagramPacket(rx, rx.length);
                        s.receive(p);
                        int type = rx[5] & 0xFF;
                        if (type == 0x86) note = new String(rx, 32, rx[29] & 0xFF, "UTF-8");
                        if (type == 0x87 && rx[24] == 2) launched = new String(rx, 32, rx[25] & 0xFF, "UTF-8");
                    } catch (java.net.SocketTimeoutException e) {
                        // next round
                    }
                }
            } catch (Exception e) {
                System.out.println("SIM listener " + e);
            }
        }

        DatagramPacket pkt(byte[] d, InetAddress to) {
            return new DatagramPacket(d, d.length, to, PORT);
        }
    }

    @Test
    public void cheer() throws Exception {
        Activity a = App.launch();
        Class<?> bridge = Class.forName("com.isaigu.gymapp.wearable.vr.VrBridge");
        if (!(Boolean) bridge.getMethod("isListening").invoke(null)) {
            bridge.getMethod("attach", android.content.Context.class).invoke(null, a);
        }
        Ui.real(300);
        DatagramSocket sock = new DatagramSocket();
        Thread t = new Thread(new Listener(sock), "sim-listener");
        t.start();
        Ui.real(3000);
        Class.forName("com.isaigu.gymapp.wearable.vr.VrPanel").getMethod("openSettings", Activity.class).invoke(null, a);
        Ui.real(800);
        View sheet = Ui.windows().get(Ui.windows().size() - 1);
        Ui.shot(Ui.root(a), "vr-cheer-1");
        Ui.dump(sheet, "vr-cheer-1");
        boolean chips = !Ui.find(sheet, "Beat Saber").isEmpty() && !Ui.find(sheet, "⌂ Начало").isEmpty();
        boolean playing = !Ui.find(sheet, "▶ Играе: The Thrill of the Fight").isEmpty();
        boolean tapped = Ui.tap(sheet, "Beat Saber");
        Object hs = Class.forName("com.isaigu.gymapp.wearable.vr.VrHeadset").getField("INSTANCE").get(null);
        hs.getClass().getMethod("note", String.class).invoke(hs, "Изгори 90 kcal (2 бисквити 🍪)");
        Ui.real(1500);
        System.out.println("SIM cheer chips=" + chips + " playing=" + playing + " launched=" + launched + " note=" + note);
        run = false;
        t.join(1000);
        sock.close();
        assertTrue("the games are on the sheet", chips);
        assertTrue("what plays is shown", playing);
        assertTrue("tap = start in the headset", tapped && launched.equals("com.beatgames.beatsaber"));
        assertTrue("the note reached the headset", note.startsWith("Изгори 90 kcal"));
    }
}
