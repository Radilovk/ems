package sim;

import android.app.Activity;
import android.content.Context;
import android.net.Uri;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/**
 * The Bluetens page's "Музика" tab: a playlist, a song analysed (curves injected — the JVM has no audio decoder),
 * the strip of hits. Shots: bluetens-music.png (ready) and bluetens-music-run.png (play head at 40 %).
 */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 30, qualifiers = "w1280dp-h800dp-land-mdpi", instrumentedPackages = {"com.isaigu"})
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class SimBluetensMusic {
    @Test
    public void musicTab() throws Exception {
        Activity a = App.launch();
        a.getSharedPreferences("xems_bluetens", Context.MODE_PRIVATE).edit().putBoolean("music", true).commit();
        Class<?> entry = Class.forName("com.isaigu.gymapp.dialog.MusicPlaylistEntry");
        Constructor<?> ec = entry.getConstructor(Uri.class, String.class);
        List<Object> list = new ArrayList<Object>();
        list.add(ec.newInstance(Uri.parse("content://sim/1"), "Daft Punk — Around the World"));
        list.add(ec.newInstance(Uri.parse("content://sim/2"), "Imagine Dragons — Believer"));
        list.add(ec.newInstance(Uri.parse("content://sim/3"), "Hans Zimmer — Time"));
        Class.forName("com.isaigu.gymapp.dialog.MusicPlaylistStorage").getMethod("save", Context.class, List.class)
                .invoke(null, a, list);

        Class<?> pc = Class.forName("com.isaigu.gymapp.wearable.bluetens.BluetensScreen$Page");
        Constructor<?> c = pc.getDeclaredConstructor(Activity.class);
        c.setAccessible(true);
        Object page = c.newInstance(a);
        Object music = call(page, "music");
        // an analysed song: 3:24, 128 bpm, quiet intro, a chorus every 30 s
        int n = 204 * 50;
        float[] loud = new float[n], rhythm = new float[n], tone = new float[n];
        Random rnd = new Random(7);
        float held = 0f;
        float beat = 60000f / 128 / 20f;
        int k = 0, next = 0;
        float tn = 0.5f;
        for (int i = 0; i < n; i++) {
            float sec = i / 50f;
            loud[i] = Math.min(1f, (sec < 16 ? 0.3f : (sec / 30) % 2 < 1 ? 0.6f : 0.95f) + 0.05f * (float) rnd.nextGaussian());
            float on = 0f;
            if (i >= next) {
                on = k % 2 == 0 ? 0.6f + 0.4f * rnd.nextFloat() : 0.25f + 0.4f * rnd.nextFloat();
                tn = k % 2 == 1 ? 0.8f : k % 4 == 0 ? 0.15f : 0.5f;
                k++;
                next = Math.round(k * beat / 2) + rnd.nextInt(3) - 1;
            }
            if (sec < 16 && k % 4 != 1) {
                on *= 0.5f;
            }
            held = Math.max(on, held * 0.72f);
            rhythm[i] = held < 0.15f ? 0f : held;
            tone[i] = tn;
        }
        float[] db = new float[n];
        for (int i = 0; i < n; i++) {
            db[i] = (float) (20 * Math.log10(Math.max(1e-5, loud[i])));
        }
        Class<?> tc = Class.forName("com.isaigu.gymapp.wearable.bluetens.BluetensMusicTab$Track");
        Constructor<?> tk = tc.getDeclaredConstructor();
        tk.setAccessible(true);
        @SuppressWarnings("unchecked")
        java.util.Map<String, Object> tracks = (java.util.Map<String, Object>) get(music, "tracks");
        @SuppressWarnings("unchecked")
        List<Uri> order = (List<Uri>) get(music, "list");
        order.clear();
        for (int s = 1; s <= 3; s++) {
            Object tr = tk.newInstance();
            Uri u = Uri.parse("content://sim/" + s);
            set(tr, "uri", u);
            set(tr, "name", "Песен " + s);
            Object song = Class.forName("com.isaigu.gymapp.wearable.bluetens.BluetensMusic")
                    .getMethod("analyse", float[].class, float[].class, float[].class, int.class)
                    .invoke(null, db, rhythm, tone, n);
            set(tr, "song", song);
            tracks.put(u.toString(), tr);
            order.add(u);
        }
        call(music, "rebuild");
        Ui.real(3000);                                   // the parts are rendered in the background
        call(page, "show");
        Ui.real(800);
        Ui.shot(Ui.root(a), "bluetens-music");
        Ui.dump(Ui.root(a), "bluetens-music");
        Object strip = get(music, "strip");
        strip.getClass().getMethod("head", float.class).invoke(strip, 0.4f);
        Ui.real(300);
        Ui.shot(Ui.root(a), "bluetens-music-run");
        Object res = get(((List<?>) get(music, "parts")).get(0), "r");
        System.out.println("SIM music " + get(res, "bass") + " bass, " + get(res, "mid") + " mid, " + get(res, "high")
                + " high, " + get(res, "melody") + " melody, " + ((String) get(res, "text")).length() + " B, coarse "
                + get(res, "coarse"));
    }

    static Object call(Object o, String m) throws Exception {
        Method x = o.getClass().getDeclaredMethod(m);
        x.setAccessible(true);
        return x.invoke(o);
    }

    static Object get(Object o, String f) throws Exception {
        Field x = o.getClass().getDeclaredField(f);
        x.setAccessible(true);
        return x.get(o);
    }

    static void set(Object o, String f, Object v) throws Exception {
        Field x = o.getClass().getDeclaredField(f);
        x.setAccessible(true);
        x.set(o, v);
    }
}
