package com.isaigu.gymapp.bodytech;

import android.app.Activity;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;

import sim.App;
import sim.Ui;

/** Owner, 1.1.700: the figures front and back, woman and man, every zone contracting (peak and half) — anthracite (the glass gone, 1.1.703). */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 30, qualifiers = "w1280dp-h800dp-land-hdpi", instrumentedPackages = {"com.isaigu"})
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class SimDwFigures {
    @Test
    public void figures() throws Exception {
        Activity a = App.launch();
        DwScreen.open(a);
        Ui.real(1200);
        DwScreen s = SimDeepWave.currentScreen();
        for (int look = 0; look < 1; look++) {   // one material since 1.1.703
            for (int sex = 0; sex < 2; sex++) {
                s.run.state = DwRun.IDLE;
                s.guestFemale = sex == 1;
                s.pickClient(null);
                Ui.real(400);
                s.prog = DwModel.byId("drain");
                s.run.load(s.prog, 0);
                s.run.mac = "C0:00:00:00:00:01";
                for (int z = 0; z < DwModel.ZONES; z++) { s.run.zoneOn[z] = true; s.run.level[z] = 60; }
                s.run.state = DwRun.PAUSE;
                s.go(DwScreen.RUN);
                Ui.real(600);
                String who = (sex == 1 ? "f" : "m") + (look == 0 ? "-anthr" : "-glass");
                float[] lv = {1f, 0.5f, 0f};
                String[] nm = {"peak", "half", "rest"};
                for (int i = 0; i < 3; i++) {
                    for (int z = 0; z < DwModel.ZONES; z++) { s.run.live[z] = lv[i]; s.run.twitch[z] = 0f; }
                    Ui.real(400);
                    Ui.shotPx(SimDeepWave.top(), "dwfig-" + who + "-" + nm[i], 1920, 1200);
                }
            }
            Ui.real(300);
        }
        s.body.invalidate();
        Ui.real(800);
        Ui.shotPx(SimDeepWave.top(), "dwfig-other", 1920, 1200);
        s.run.state = DwRun.IDLE;
        java.lang.reflect.Field cf = DwArt.Body.class.getDeclaredField("CACHE");
        cf.setAccessible(true);
        java.util.Map<?, ?> cache = (java.util.Map<?, ?>) cf.get(null);
        for (java.util.Map.Entry<?, ?> e : cache.entrySet()) {
            DwArt.Body.Fig f = (DwArt.Body.Fig) e.getValue();
            if (f.artS == null) continue;
            String n = String.valueOf(e.getKey()).replace('/', '-');
            java.io.FileOutputStream o = new java.io.FileOutputStream("out/artS-" + n + ".png");
            f.artS.compress(android.graphics.Bitmap.CompressFormat.PNG, 100, o);
            o.close();
            System.out.println("SIM artS " + n + " " + f.artS.getWidth() + "x" + f.artS.getHeight() + " premul=" + f.artS.isPremultiplied());
        }
    }
}
