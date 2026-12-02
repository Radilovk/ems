package sim;

import android.app.Activity;
import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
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
import java.util.Map;
import java.util.Random;

/**
 * The "Ритъм" page (Bluetens music & YouTube clips): preparing (sources | playlist + readiness), ⚙, and the session
 * (stage | people) with three pads. Curves are injected (the JVM decodes no audio, plays no YouTube).
 * Shots: rhythm-prep-yt, rhythm-prep-tablet, rhythm-settings, rhythm-run-song, rhythm-run-yt (+ .tree.txt).
 */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 30, qualifiers = "w1280dp-h800dp-land-mdpi", instrumentedPackages = {"com.isaigu"})
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class SimBluetensMusic {
    static final String PKG = "com.isaigu.gymapp.wearable.bluetens.";

    @Test
    public void rhythmPage() throws Exception {
        Activity a = App.launch();
        Class<?> entry = Class.forName("com.isaigu.gymapp.dialog.MusicPlaylistEntry");
        Constructor<?> ec = entry.getConstructor(Uri.class, String.class);
        List<Object> lib = new ArrayList<Object>();
        lib.add(ec.newInstance(Uri.parse("content://sim/1"), "Daft Punk — Around the World"));
        lib.add(ec.newInstance(Uri.parse("content://sim/2"), "Тренировка за седалище · 140 BPM"));
        Class.forName("com.isaigu.gymapp.dialog.MusicPlaylistStorage").getMethod("save", Context.class, List.class)
                .invoke(null, a, lib);
        a.getSharedPreferences("xems_bluetens", Context.MODE_PRIVATE).edit()
                .putString("yt_items", "dQw4w9WgXcQ\tHIIT кардио с музика · 30 мин\nM7lc1UVf-VE\tGlute workout 140 BPM\n")
                .putString("music_list", "yt:dQw4w9WgXcQ\ncontent://sim/1\nyt:M7lc1UVf-VE\n").commit();

        Class<?> pc = Class.forName(PKG + "BluetensScreen$Page");
        Constructor<?> c = pc.getDeclaredConstructor(Activity.class, boolean.class);
        c.setAccessible(true);
        Object page = c.newInstance(a, true);
        Object music = call(page, "music");
        // three items read (maps): two YouTube clips and a song
        @SuppressWarnings("unchecked")
        Map<String, Object> tracks = (Map<String, Object>) get(music, "tracks");
        Class<?> tc = Class.forName(PKG + "BluetensMusicTab$Track");
        Constructor<?> tk = tc.getDeclaredConstructor();
        tk.setAccessible(true);
        String[][] items = {{"yt:dQw4w9WgXcQ", "HIIT кардио с музика · 30 мин", "1800", "128"},
                {"content://sim/1", "Daft Punk — Around the World", "240", "121"},
                {"yt:M7lc1UVf-VE", "Glute workout 140 BPM", "900", "140"},
                {"content://sim/2", "Тренировка за седалище · 140 BPM", "600", "140"}};
        for (String[] it : items) {
            Object tr = tk.newInstance();
            Uri u = Uri.parse(it[0]);
            set(tr, "uri", u);
            set(tr, "name", it[1]);
            if (it[0].startsWith("yt:")) {
                set(tr, "yt", it[0].substring(3));
            }
            set(tr, "song", song(Integer.parseInt(it[2]), Integer.parseInt(it[3])));
            tracks.put(u.toString(), tr);
        }
        call(music, "rebuild");
        Ui.real(4000);                                   // the parts are rendered in the background
        call(page, "show");
        // three people
        BluetoothAdapter ad = BluetoothAdapter.getDefaultAdapter();
        Method onPad = pc.getMethod("onPad", BluetoothDevice.class, int.class);
        onPad.setAccessible(true);
        String[] macs = {"C0:11:22:33:44:01", "C0:11:22:33:44:02", "C0:11:22:33:44:03"};
        for (String mac : macs) {
            try {
                onPad.invoke(page, ad.getRemoteDevice(mac), 0);
            } catch (Throwable t) {
                System.out.println("SIM pad: " + t);
            }
        }
        Ui.real(1500);
        call(page, "render");
        Ui.real(500);
        Ui.shot(Ui.root(a), "rhythm-prep-yt");
        Ui.dump(Ui.root(a), "rhythm-prep-yt");

        // learning the second clip (its map not there yet)
        Object glute = tracks.get("yt:M7lc1UVf-VE");
        set(glute, "song", null);
        set(music, "learnTrack", glute);
        set(music, "learnWaiting", false);
        call(music, "rebuild");
        Ui.real(2000);
        call(page, "fillPrograms");
        call(page, "render");
        Ui.real(300);
        Ui.shot(Ui.root(a), "rhythm-learn");
        set(music, "learnTrack", null);
        set(glute, "song", song(900, 140));
        call(music, "rebuild");
        Ui.real(2000);
        call(page, "fillPrograms");

        Method src = music.getClass().getDeclaredMethod("source", int.class);
        src.setAccessible(true);
        src.invoke(music, 1);
        Ui.real(500);
        Ui.shot(Ui.root(a), "rhythm-prep-tablet");
        src.invoke(music, 0);

        call(music, "logDialog");
        Ui.real(500);
        Ui.shot(Ui.root(a), "rhythm-log");
        List<android.view.View> ws = Ui.windows();
        ws.get(ws.size() - 1).setVisibility(android.view.View.GONE);
        call(music, "settings");
        Ui.real(500);
        Ui.shot(Ui.root(a), "rhythm-settings");
        ((android.app.Dialog) get(music, "settingsDialog")).dismiss();
        Ui.real(300);

        // the session: the song first (its hits are the picture), then a YouTube clip
        set(page, "running", true);
        @SuppressWarnings("unchecked")
        List<Object> pads = (List<Object>) get(page, "pads");
        int[] str = {24, 31, 18};
        int k = 0;
        for (Object p : pads) {
            Object link = get(p, "link");
            Object sh = get(link, "shell");
            set(sh, "running", true);
            set(sh, "strength", str[k % 3]);
            if (k == 1) {
                set(p, "ceiling", 31);
            }
            k++;
        }
        set(music, "song", 1);
        set(page, "lengthMs", 2940000L);
        set(page, "startedAt", System.currentTimeMillis() - 600000L);
        call(page, "fillPrograms");
        call(page, "render");
        call(music, "renderClock");
        pulseAt(music, 0, 35);
        Object all = get(music, "strip");
        all.getClass().getMethod("head", float.class).invoke(all, 0.35f);
        Ui.real(500);
        Ui.shot(Ui.root(a), "rhythm-run-song");
        Ui.dump(Ui.root(a), "rhythm-run-song");
        set(music, "song", 0);
        call(page, "fillPrograms");
        call(page, "render");
        call(music, "renderClock");
        pulseAt(music, 2, -60);
        Ui.real(500);
        Ui.shot(Ui.root(a), "rhythm-run-yt");
        Ui.dump(Ui.root(a), "rhythm-run-yt");
    }

    /** The impulse picture frozen on a hit of {@code kind}, ~20 s in; the sound {@code sound} ms off. */
    static void pulseAt(Object music, int kind, int sound) throws Exception {
        Object pulse = get(music, "pulse");
        Object r = get(pulse, "result");
        int at = 20000;
        if (r != null) {
            for (Object h : (List<?>) get(r, "hits")) {
                int s = (Integer) get(h, "startMs");
                if (s >= 20000 && (Integer) get(h, "kind") == kind) {
                    at = s + 15;
                    break;
                }
            }
        }
        pulse.getClass().getMethod("frame", int.class, boolean.class, int.class).invoke(pulse, at, false, sound);
    }

    /** A song the way BluetensMusic.analyse makes it: live-played beat, a quiet intro, chorus every 30 s. */
    static Object song(int seconds, int bpm) throws Exception {
        int n = seconds * 50;
        float[] db = new float[n], rh = new float[n], tn = new float[n];
        Random r = new Random(seconds + bpm);
        float beat = 60000f / bpm / 20f;
        float held = 0f, tone = 0.5f;
        int next = 0, k = 0;
        for (int i = 0; i < n; i++) {
            float sec = i / 50f;
            float lvl = sec < 15 ? 0.25f : (sec / 30) % 2 < 1 ? 0.55f : 0.95f;
            db[i] = (float) (20 * Math.log10(Math.max(1e-4, lvl + 0.04 * r.nextGaussian())));
            float on = 0f;
            if (i >= next) {
                on = k % 2 == 0 ? 0.6f + 0.4f * r.nextFloat() : 0.25f + 0.4f * r.nextFloat();
                tone = k % 2 == 1 ? 0.8f : k % 4 == 0 ? 0.15f : 0.5f;
                k++;
                next = Math.round(k * beat / 2) + r.nextInt(3) - 1;
            }
            held = Math.max(on, held * 0.72f);
            rh[i] = held < 0.15f ? 0f : held;
            tn[i] = tone;
        }
        return Class.forName(PKG + "BluetensMusic").getMethod("analyse", float[].class, float[].class, float[].class,
                int.class).invoke(null, db, rh, tn, n);
    }

    static Object call(Object o, String m) throws Exception {
        Method x = find(o.getClass(), m);
        x.setAccessible(true);
        return x.invoke(o);
    }

    static Method find(Class<?> c, String m) throws Exception {
        for (Class<?> k = c; k != null; k = k.getSuperclass()) {
            try {
                return k.getDeclaredMethod(m);
            } catch (NoSuchMethodException ignored) {
            }
        }
        throw new NoSuchMethodException(m);
    }

    static Object get(Object o, String f) throws Exception {
        Field x = field(o.getClass(), f);
        return x.get(o);
    }

    static void set(Object o, String f, Object v) throws Exception {
        field(o.getClass(), f).set(o, v);
    }

    static Field field(Class<?> c, String f) throws Exception {
        for (Class<?> k = c; k != null; k = k.getSuperclass()) {
            try {
                Field x = k.getDeclaredField(f);
                x.setAccessible(true);
                return x;
            } catch (NoSuchFieldException ignored) {
            }
        }
        throw new NoSuchFieldException(f);
    }
}
