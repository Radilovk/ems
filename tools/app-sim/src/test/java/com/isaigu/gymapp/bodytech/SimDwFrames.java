package com.isaigu.gymapp.bodytech;

import android.app.Activity;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;

import sim.App;
import sim.Ui;

/** Deep Wave at a 10" tablet's density (1920×1200): frames of the zones preview and of the wave in the run. */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 30, qualifiers = "w1280dp-h800dp-land-hdpi", instrumentedPackages = {"com.isaigu"})
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class SimDwFrames {
    @Test
    public void frames() throws Exception {
        Activity a = App.launch();
        DwScreen.open(a);
        Ui.real(1200);
        DwScreen s = SimDeepWave.currentScreen();
        s.pickClient(null);
        Ui.real(600);
        s.prog = DwModel.byId("drain");
        s.toZones();
        Ui.real(800);
        for (int i = 0; i < 6; i++) {
            Ui.shotPx(SimDeepWave.top(), "dwf-zones-" + i, 1920, 1200);
            Ui.real(700);
        }
        s.prog = DwModel.byId("drain");
        s.run.load(s.prog, 0);
        s.run.mac = "C0:00:00:00:00:01";
        s.run.state = DwRun.PAUSE;
        s.run.cur = 2;
        s.run.elapsed = 10 * 60;
        s.run.phaseStart = 6 * 60;
        for (int z = 0; z < DwModel.ZONES; z++) s.run.level[z] = 40;
        s.go(DwScreen.RUN);
        Ui.real(600);
        for (int i = 0; i < 8; i++) {
            double t = i * 2.0;
            for (int z = 0; z < DwModel.ZONES; z++) s.run.live[z] = DwModel.zoneFactor(DwModel.WAVE, z, s.run.zoneOn, t, true);
            for (int z = 0; z < DwModel.ZONES; z++) s.run.twitch[z] = DwModel.pauseFactor(DwModel.WAVE, z, s.run.zoneOn, t, true);
            Ui.real(300);
            Ui.shotPx(SimDeepWave.top(), "dwf-run-" + i, 1920, 1200);
        }
        // the legs only, before ▶ (IDLE) and in the lift's rest (the pause twitches)
        s.prog = DwModel.byId("lift");
        s.run.load(s.prog, 0);
        s.run.mac = "C0:00:00:00:00:01";
        for (int z = 0; z < DwModel.ZONES; z++) s.run.level[z] = 40;
        s.go(DwScreen.RUN);
        Ui.real(800);
        Ui.shotPx(SimDeepWave.top(), "dwf-legs-idle", 1920, 1200);
        s.run.state = DwRun.PAUSE;
        s.run.cur = 2;
        s.run.elapsed = 9 * 60;
        s.run.phaseStart = 7 * 60;
        s.go(DwScreen.RUN);
        Ui.real(600);
        for (int i = 0; i < 3; i++) {
            double t = 2 + i * 6.0;
            for (int z = 0; z < DwModel.ZONES; z++) s.run.live[z] = DwModel.zoneFactor(DwModel.LIFT, z, s.run.zoneOn, t, true);
            for (int z = 0; z < DwModel.ZONES; z++) s.run.twitch[z] = DwModel.pauseFactor(DwModel.LIFT, z, s.run.zoneOn, t, true);
            Ui.real(300);
            Ui.shotPx(SimDeepWave.top(), "dwf-legs-" + i, 1920, 1200);
        }
        // running (the words now / next in the middle), the runner not started: a frame as on the tablet
        s.run.state = DwRun.RUN;
        s.updateRun();
        Ui.real(400);
        Ui.shotPx(SimDeepWave.top(), "dwf-legs-run", 1920, 1200);
        // the legs contracting (the figure's work colour), running
        for (int z = 0; z < DwModel.ZONES; z++) s.run.live[z] = DwModel.zoneFactor(DwModel.LIFT, z, s.run.zoneOn, 4.0, true);
        for (int z = 0; z < DwModel.ZONES; z++) s.run.twitch[z] = 0f;
        s.run.phaseStart = s.run.elapsed - 4.0;
        s.updateRun();
        Ui.real(400);
        Ui.shotPx(SimDeepWave.top(), "dwf-legs-work", 1920, 1200);
        for (int z = 0; z < DwModel.ZONES; z++) s.run.live[z] = 0f;
        for (int z = 0; z < DwModel.ZONES; z++) s.run.twitch[z] = DwModel.pauseFactor(DwModel.LIFT, z, s.run.zoneOn, 14.0, true) * 0.5f;
        s.run.phaseStart = s.run.elapsed - 14.0;
        s.updateRun();
        Ui.real(400);
        Ui.shotPx(SimDeepWave.top(), "dwf-legs-rest", 1920, 1200);
        // the 2nd impulse off: «▶ Старт втори импулс», the graph back to cyan only
        s.impCard.performClick();                                  // on: the card itself does nothing
        System.out.println("SIM imp card tap while on → still on: " + s.run.pauseMassage);
        ((android.view.View) s.impName.getParent()).performClick();  // the middle turns it off
        Ui.real(400);
        System.out.println("SIM imp middle tap → on: " + s.run.pauseMassage);
        Ui.shotPx(SimDeepWave.top(), "dwf-legs-imp-off", 1920, 1200);
        s.impCard.performClick();
        s.run.state = DwRun.PAUSE;
    }
}
