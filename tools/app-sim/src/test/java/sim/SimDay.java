package sim;

import android.app.Activity;
import android.view.View;

import org.junit.Assert;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;

import java.util.List;

/**
 * "Последните 48 часа" (owner, 2026-12-23): the icon at the client → five dots per known indicator; the impulse eased by
 * choice, never the strength; put back by one tap; another client on the suit does not inherit it.
 */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 30, qualifiers = "w1280dp-h800dp-land-mdpi", instrumentedPackages = {"com.isaigu"})
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class SimDay {
    static final String P = "com.isaigu.gymapp.";

    static Object call(String cls, String name, Class<?>[] types, Object... args) throws Exception {
        java.lang.reflect.Method m = Class.forName(P + cls).getDeclaredMethod(name, types);
        m.setAccessible(true);
        return m.invoke(null, args);
    }

    static Object get(Object o, String f) throws Exception {
        return o.getClass().getField(f).get(o);
    }

    static void phone(Activity a, String email, String data) throws Exception {
        String h = (String) call("widget.XemsDossier", "emailHash", new Class<?>[] {String.class}, email);
        String day = (String) call("widget.XemsPhoneActivity", "todayKey", new Class<?>[0]);
        long t = System.currentTimeMillis() / 1000L - 600;
        a.getSharedPreferences("xems_phone_activity", 0).edit().putString("e" + h,
                "{\"ek\":\"" + h + "\",\"day\":\"" + day + "\",\"t\":" + t + ",\"a\":" + data + "}").commit();
    }

    static Object user(long id, String name, String email) throws Exception {
        Class<?> tu = Class.forName(P + "bean.TrainUser");
        Object u = tu.newInstance();
        tu.getField("id").setLong(u, id);
        tu.getField("name").set(u, name);
        tu.getField("email").set(u, email);
        return u;
    }

    /** The open sheet: the newest window with its title. */
    static View top() {
        List<View> w = Ui.windows();
        for (int i = w.size() - 1; i >= 0; i--) {
            if (!Ui.find(w.get(i), "Последните 48 часа").isEmpty()) {
                return w.get(i);
            }
        }
        throw new AssertionError("the sheet is not open (" + w.size() + " windows)");
    }

    static String vals(Object b) throws Exception {
        return "off=" + get(b, "pulsePause") + " hz=" + get(b, "hz") + " rise=" + get(b, "inputRamp") + " on="
                + get(b, "pulseContinue");
    }

    static String power(Object b) throws Exception {
        return "st=" + get(b, "strenth") + " ps=" + get(b, "pauseStrenthPercent") + " pw=" + get(b, "pulseWidth");
    }

    void run(String theme) throws Exception {
        android.os.SystemClock.setCurrentTimeMillis(System.currentTimeMillis());   // the simulator starts in 1970
        Suit.enableBluetooth();
        Activity a = App.launch();
        App.addClient(a, "C0:00:00:00:00:01", "XEMS-SIM1");
        Ui.real(800);
        Object it = call("ai.FocusBoard", "current", new Class<?>[0]);
        Class<?> ti = Class.forName(P + "train.model.TrainItem");
        Object data = get(it, "data");
        Object u = user(901, "Мария Петрова", "maria@example.com");
        data.getClass().getField("trainUser").set(data, u);
        long now = System.currentTimeMillis();
        phone(a, "maria@example.com", "{\"sleep\":5.2,\"sleep1\":6.1,\"steps1\":9300,\"rhr\":63,\"rhr14\":56,\"hrv\":38,\"hrv14\":50,\"steps\":12400,"
                + "\"steps7\":7800,\"workouts\":[{\"type\":\"running\",\"min\":45,\"end\":" + (now - 30 * 3600000L) + "}]}");
        java.lang.reflect.Field cf = Class.forName(P + "wearable.DayScreen").getDeclaredField("COLORS");
        cf.setAccessible(true);
        ((java.util.Map<?, ?>) cf.get(null)).clear();
        Ui.real(1500);
        Object b = call("ai.FocusBoard", "bean", new Class<?>[] {ti}, it);
        b.getClass().getField("strenth").setInt(b, 34);
        b.getClass().getField("hz").setInt(b, 85);
        b.getClass().getField("pulsePause").setInt(b, 4);
        b.getClass().getField("inputRamp").setInt(b, 300);
        Ui.idle(600);
        Ui.shot(Ui.root(a), theme + "_board");
        List<View> icon = new java.util.ArrayList<View>();
        Ui.root(a).findViewsWithText((java.util.ArrayList<View>) icon, "Последните 48 часа",
                View.FIND_VIEWS_WITH_CONTENT_DESCRIPTION);
        Assert.assertEquals("one icon at the client", 1, icon.size());
        String was = vals(b), pow = power(b);
        icon.get(0).performClick();
        Ui.real(500);
        Ui.shot(Ui.root(a), theme + "_sheet");
        Assert.assertTrue(Ui.tap(top(), "Честота"));                 // the frequency stays
        Assert.assertTrue(Ui.tap(top(), "Адаптирай тренировката"));
        Ui.real(400);
        b = call("ai.FocusBoard", "bean", new Class<?>[] {ti}, it);
        System.out.println("SIM " + was + " -> " + vals(b) + " | " + pow + " -> " + power(b));
        Assert.assertEquals("the strength and the depth untouched", pow, power(b));
        Assert.assertEquals("the unpicked one stays", 85, get(b, "hz"));
        Assert.assertTrue((Integer) get(b, "pulsePause") > 4);
        Assert.assertTrue((Integer) get(b, "inputRamp") > 300);
        Ui.shot(Ui.root(a), theme + "_adapted");
        Assert.assertTrue(Ui.tap(top(), "Върни както беше"));
        Ui.real(300);
        Assert.assertEquals("put back", was, vals(b));
        // eased again, then the suit goes to another client with the same program
        Assert.assertTrue(Ui.tap(top(), "Адаптирай тренировката"));
        Ui.real(300);
        Assert.assertFalse(was.equals(vals(b)));
        Object own = data.getClass().getField("trainProgram").get(data);
        Object clean = call("wearable.DayAdapt", "clean", new Class<?>[] {ti, own.getClass()}, it, own);
        Assert.assertEquals("⚙ saves the client's own values", was, vals(clean.getClass().getMethod("matchProgram").invoke(clean)));
        data.getClass().getField("trainUser").set(data, user(902, "Иван Георгиев", "ivan@example.com"));
        call("wearable.DayAdapt", "tick", new Class<?>[] {ti}, it);
        Assert.assertEquals("the next client starts clean", was, vals(b));
        Assert.assertEquals(pow, power(b));
        call("wearable.DayScreen", "open", new Class<?>[] {Activity.class, u.getClass()}, a, data.getClass().getField("trainUser").get(data));
        Ui.real(300);
        Ui.shot(Ui.root(a), theme + "_empty");
        // rested, nothing to change
        phone(a, "ivan@example.com", "{\"sleep\":7.8,\"rhr\":54,\"rhr14\":55,\"steps\":4200,\"steps7\":7800}");
        call("wearable.DayScreen", "open", new Class<?>[] {Activity.class, u.getClass()}, a, data.getClass().getField("trainUser").get(data));
        Ui.real(300);
        Ui.shot(Ui.root(a), theme + "_rested");
        // the client list row
        android.widget.LinearLayout col = new android.widget.LinearLayout(a);
        col.setOrientation(android.widget.LinearLayout.VERTICAL);
        for (Object x : new Object[] {u, user(903, "Ани Колева", "ani@example.com")}) {
            android.view.View row = null;
            int id = a.getResources().getIdentifier("user_item_layout", "layout", a.getPackageName());
            for (String n : new String[] {"user_item_layout"}) {
                id = id != 0 ? id : a.getResources().getIdentifier(n, "layout", a.getPackageName());
            }
            if (id == 0) {
                System.out.println("SIM no row layout");
                return;
            }
            row = a.getLayoutInflater().inflate(id, col, false);
            Class.forName(P + "wearable.QuickStart").getMethod("bindRow", View.class, u.getClass()).invoke(null, row, x);
            col.addView(row);
        }
        Ui.shotPx(col, theme + "_list", 1160, 220);
    }

    /** The app starts in its own dark theme; {@link SimDayLight} is the light one (one launch per JVM). */
    @Test
    public void dark() throws Exception {
        run("day_dark");
    }
}
