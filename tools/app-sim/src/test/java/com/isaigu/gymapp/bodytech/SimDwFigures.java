package com.isaigu.gymapp.bodytech;

import android.app.Activity;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;

import sim.App;
import sim.Ui;

/** Owner, 1.1.700: the figures front and back, woman and man, every zone contracting (peak and half) — both looks. */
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
        for (int look = 0; look < 2; look++) {
            for (int sex = 0; sex < 2; sex++) {
                s.run.state = DwRun.IDLE;
                s.guestFemale = sex == 0;
                s.pickClient(null);
                Ui.real(400);
                s.prog = DwModel.byId("drain");
                s.run.load(s.prog, 0);
                s.run.mac = "C0:00:00:00:00:01";
                for (int z = 0; z < DwModel.ZONES; z++) { s.run.zoneOn[z] = true; s.run.level[z] = 60; }
                s.run.state = DwRun.PAUSE;
                s.go(DwScreen.RUN);
                Ui.real(600);
                String who = (sex == 0 ? "f" : "m") + (look == 0 ? "-anthr" : "-glass");
                float[] lv = {1f, 0.5f, 0f};
                String[] nm = {"peak", "half", "rest"};
                for (int i = 0; i < 3; i++) {
                    for (int z = 0; z < DwModel.ZONES; z++) { s.run.live[z] = lv[i]; s.run.twitch[z] = 0f; }
                    Ui.real(400);
                    Ui.shotPx(SimDeepWave.top(), "dwfig-" + who + "-" + nm[i], 1920, 1200);
                }
            }
            FigureLook.toggle(a);
            Ui.real(300);
        }
        s.run.state = DwRun.IDLE;
    }
}
