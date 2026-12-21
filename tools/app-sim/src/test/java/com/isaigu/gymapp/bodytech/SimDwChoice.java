package com.isaigu.gymapp.bodytech;

import android.app.Activity;
import android.content.Context;
import android.view.View;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;

import sim.App;
import sim.Ui;

/** The studio's Deep Wave tablet set on the tablet itself (Settings → «Таблет и данни»), not on the server. */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 30, qualifiers = "w1280dp-h800dp-land-mdpi", instrumentedPackages = {"com.isaigu"})
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class SimDwChoice {
    /** The tablet's own choice (Settings): Deep Wave opens, any suit pairs, a refresh with the same server value keeps it. */
    @Test
    public void tabletChoice() throws Exception {
        Context c = RuntimeEnvironment.getApplication();
        Activity a = App.launch();
        Ui.real(1500);
        Class<?> ls = Class.forName("com.isaigu.gymapp.widget.XemsLocalStore");
        java.lang.reflect.Method pa = ls.getDeclaredMethod("pairsAny");
        pa.setAccessible(true);
        System.out.println("SIM choice before mode=" + com.isaigu.gymapp.widget.XemsDwMode.mode(c) + " setup="
                + ls.getMethod("isAdminSession").invoke(null) + " pairsAny=" + pa.invoke(null) + " open=" + (SimDeepWave.currentScreen() != null));
        com.isaigu.gymapp.widget.XemsDwMode.set(c, com.isaigu.gymapp.widget.XemsDwMode.ONLY);
        Ui.real(1200);
        System.out.println("SIM choice after open=" + (SimDeepWave.currentScreen() != null) + " pairsAny=" + pa.invoke(null));
        com.isaigu.gymapp.widget.XemsDwMode.onRefresh(c, 0);
        System.out.println("SIM choice refresh 0 mode=" + com.isaigu.gymapp.widget.XemsDwMode.mode(c));
        com.isaigu.gymapp.widget.XemsDwMode.onRefresh(c, 1);
        System.out.println("SIM choice refresh 1 mode=" + com.isaigu.gymapp.widget.XemsDwMode.mode(c));
    }
}
