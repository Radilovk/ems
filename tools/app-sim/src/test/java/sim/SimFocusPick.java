package sim;

import android.app.Activity;
import android.view.View;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;

import java.util.List;

/**
 * Owner, 2026-12-03 (1.1.636): on the focus board (1) with 1 and 2 locked one tap on a muscle marks it for both
 * impulses, the next tap unmarks it — never yellow; (2) ▾ by the client's name opens the client menu (Demo first,
 * search, order chips) and a tap there puts that client on the suit.
 */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 30, qualifiers = "w1280dp-h800dp-land-mdpi", instrumentedPackages = {"com.isaigu"})
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class SimFocusPick {
    static Object call(String cls, String name, Class<?>[] types, Object... args) throws Exception {
        java.lang.reflect.Method m = Class.forName(cls).getDeclaredMethod(name, types);
        m.setAccessible(true);
        return m.invoke(null, args);
    }

    static Object current() throws Exception {
        return call("com.isaigu.gymapp.ai.FocusBoard", "current", new Class<?>[0]);
    }

    static boolean marked(int k) throws Exception {
        return (Boolean) call("com.isaigu.gymapp.wearable.PartPick", "isMarked", new Class<?>[] {int.class}, k);
    }

    static boolean yellow(int k) throws Exception {
        return (Boolean) call("com.isaigu.gymapp.wearable.PartPick", "tappedYellow", new Class<?>[] {int.class}, k);
    }

    static void chip(int k) throws Exception {
        call("com.isaigu.gymapp.ai.FocusBoard", "chipClick", new Class<?>[] {int.class}, k);
        Ui.idle(300);
    }

    @SuppressWarnings("unchecked")
    static void addUsers() throws Exception {
        Class<?> dm = Class.forName("com.isaigu.gymapp.mgr.DataMgr");
        Object mgr = dm.getMethod("getInstance").invoke(null);
        List<Object> users = (List<Object>) dm.getField("trainUsers").get(mgr);
        Class<?> tu = Class.forName("com.isaigu.gymapp.bean.TrainUser");
        String[] names = {"Мария Петрова", "Иван Георгиев", "Ани Колева"};
        for (int i = 0; i < names.length; i++) {
            Object u = tu.newInstance();
            tu.getField("id").setLong(u, 900 + i);
            tu.getField("name").set(u, names[i]);
            users.add(u);
        }
    }

    @Test
    public void focusPick() throws Exception {
        Suit.enableBluetooth();
        Activity a = App.launch();
        App.addClient(a, "C0:00:00:00:00:01", "XEMS-SIM1");
        Ui.real(800);
        Object it = current();
        Object b = call("com.isaigu.gymapp.ai.FocusBoard", "bean",
                new Class<?>[] {Class.forName("com.isaigu.gymapp.train.model.TrainItem")}, it);
        b.getClass().getField("activePause").setBoolean(b, true);
        b.getClass().getField("pauseHz").setInt(b, 7);
        Ui.idle(400);

        // unlocked: 1st tap = both, 2nd = yellow (the second alone)
        int k = 0;
        chip(k);
        boolean m1 = marked(k);
        chip(k);
        boolean y2 = yellow(k);
        chip(k);
        System.out.println("SIM unlocked: tap1 marked=" + m1 + " tap2 yellow=" + y2 + " tap3 marked=" + marked(k));
        org.junit.Assert.assertTrue("unlocked keeps the yellow step", m1 && y2 && !marked(k));

        // locked: one tap = both impulses, the next unmarks
        View root = Ui.root(a);
        Ui.layout(root);
        View lock;
        java.lang.reflect.Field lf = Class.forName("com.isaigu.gymapp.ai.FocusBoard").getDeclaredField("lockKey");
        lf.setAccessible(true);
        lock = (View) lf.get(null);
        lock.performClick();
        Ui.idle(300);
        chip(k);
        boolean lm1 = marked(k);
        boolean ly1 = yellow(k);
        Ui.shot(Ui.root(a), "focus-lock-picked");
        // the other material: anthracite (the head hold flips this pref)
        java.lang.reflect.Method tg = Class.forName("com.isaigu.gymapp.bodytech.FigureLook")
                .getDeclaredMethod("toggle", android.content.Context.class);
        tg.setAccessible(true);
        tg.invoke(null, a);
        relookAll(Ui.root(a));
        Ui.shot(Ui.root(a), "focus-lock-classic");
        tg.invoke(null, a);
        chip(k);
        System.out.println("SIM locked: tap1 marked=" + lm1 + " yellow=" + ly1 + " tap2 marked=" + marked(k)
                + " yellow=" + yellow(k));
        org.junit.Assert.assertTrue("locked: one tap marks for both", lm1 && !ly1);
        org.junit.Assert.assertTrue("locked: the 2nd tap unmarks", !marked(k) && !yellow(k));
        lock.performClick();                                     // back to unlocked for the next run's prefs
        Ui.idle(200);

        // the client menu
        addUsers();
        View more = null;
        for (View v : Ui.find(Ui.root(a), "▾")) {
            if ("Друг клиент".contentEquals(v.getContentDescription() != null ? v.getContentDescription() : "")) {
                more = v;
            }
        }
        org.junit.Assert.assertNotNull("▾ by the client's name", more);
        more.performClick();
        Ui.idle(500);
        Ui.shot(Ui.root(a), "focus-client-menu");
        Ui.dump(Ui.root(a), "focus-client-menu");
        org.junit.Assert.assertTrue("Demo in the menu", !Ui.find(Ui.root(a), "Демо").isEmpty());
        org.junit.Assert.assertTrue("a client in the menu", !Ui.find(Ui.root(a), "Иван Георгиев").isEmpty());
        Ui.tap(Ui.root(a), "Иван Георгиев");
        Ui.real(600);
        Object it2 = current();
        Object data = it2.getClass().getField("data").get(it2);
        Object user = data.getClass().getField("trainUser").get(data);
        String now = (String) user.getClass().getField("name").get(user);
        System.out.println("SIM swapped to " + now + " toast=" + org.robolectric.shadows.ShadowToast.getTextOfLatestToast());
        Ui.shot(Ui.root(a), "focus-client-swapped");
        org.junit.Assert.assertEquals("Иван Георгиев", now);
    }

    /** What the 3 s head hold does after the toggle: every body view reloads its figures. */
    static void relookAll(android.view.View v) {
        if (v.getClass().getName().endsWith("AutoViews$BodyHeat")) {
            try {
                java.lang.reflect.Method m = v.getClass().getDeclaredMethod("relook");
                m.setAccessible(true);
                m.invoke(v);
            } catch (Exception e) {
                System.out.println("SIM relook failed " + e);
            }
        }
        if (v instanceof android.view.ViewGroup) {
            android.view.ViewGroup g = (android.view.ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) relookAll(g.getChildAt(i));
        }
    }
}
