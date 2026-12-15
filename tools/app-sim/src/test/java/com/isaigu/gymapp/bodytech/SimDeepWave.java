package com.isaigu.gymapp.bodytech;

import android.app.Activity;
import android.view.View;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;

import sim.App;
import sim.Ui;

/** Deep Wave: every step of the screen, shot (dark; -Ddw.light=1 → light). */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 30, qualifiers = "w1280dp-h800dp-land-mdpi", instrumentedPackages = {"com.isaigu"})
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class SimDeepWave {
    static Activity act;

    static View top() {
        java.util.List<View> w = Ui.windows();
        return w.get(w.size() - 1);
    }

    @Test
    public void steps() throws Exception {
        Activity a = App.launch();
        act = a;
        DwScreen.open(a);
        Ui.real(1200);
        Ui.shot(Ui.root(act), "dw-1-client");
        Ui.dump(top(), "dw-1-client");
        DwScreen s = currentScreen();
        s.pickClient(null);
        Ui.real(600);
        Ui.shot(Ui.root(act), "dw-2-goal");
        s.prog = DwModel.PROGRAMS[0];
        s.go(DwScreen.GOAL);
        Ui.real(600);
        Ui.shot(Ui.root(act), "dw-2-goal-picked");
        s.prog = DwModel.byId("shape");
        s.go(DwScreen.GOAL);
        Ui.real(600);
        Ui.shot(Ui.root(act), "dw-2-goal-shape");
        s.prog = DwModel.PROGRAMS[0];
        s.toZones();
        Ui.real(600);
        Ui.shot(Ui.root(act), "dw-3-zones");
        s.prog = DwModel.byId("drain");
        s.toZones();
        Ui.real(600);
        Ui.shot(Ui.root(act), "dw-3b-drain-zones");
        s.prog = DwModel.PROGRAMS[0];
        s.toZones();
        Ui.dump(top(), "dw-3-zones");
        // the run, without a suit: state set by hand
        s.run.mac = "C0:00:00:00:00:01";
        s.run.state = DwRun.PAUSE;
        s.run.cur = 2;
        s.run.elapsed = 9 * 60 + 12;
        s.run.phaseStart = 7 * 60;
        for (int z = 0; z < DwModel.ZONES; z++) { s.run.level[z] = 34 + 9 * z; s.run.live[z] = DwModel.zoneFactor(DwModel.LIFT, z, s.run.zoneOn, 3); }
        s.go(DwScreen.RUN);
        Ui.real(900);
        Ui.shot(Ui.root(act), "dw-4-run");
        Ui.dump(top(), "dw-4-run");
        s.run.state = DwRun.DONE;
        s.run.recorded = true;
        s.go(DwScreen.DONE);
        Ui.real(600);
        Ui.shot(Ui.root(act), "dw-5-done");
        s.info();
        Ui.real(600);
        Ui.shot(Ui.root(act), "dw-6-info");
        System.out.println("SIM sheet closed " + Ui.tap(top(), "✕"));
        Ui.real(800);
        // shape, all three zones, the wave: the glutes' turn
        s.prog = DwModel.byId("shape");
        s.run.load(s.prog, 0);
        s.run.mac = "C0:00:00:00:00:01";
        s.run.state = DwRun.PAUSE;
        s.run.cur = 3;
        s.run.elapsed = 19 * 60 + 5;
        s.run.phaseStart = 19 * 60;
        for (int z = 0; z < DwModel.ZONES; z++) { s.run.level[z] = 30 + 8 * z; s.run.live[z] = DwModel.zoneFactor(DwModel.WAVE, z, s.run.zoneOn, 5); }
        s.go(DwScreen.RUN);
        Ui.real(600);
        Ui.shot(Ui.root(act), "dw-4b-shape-wave");
        // after birth: the cue phase, the abdomen off
        s.prog = DwModel.PROGRAMS[5];
        s.run.load(s.prog, 0);
        s.run.zoneOn[DwModel.ABS] = false;
        s.go(DwScreen.ZONES);
        Ui.real(600);
        Ui.shot(Ui.root(act), "dw-7-mama-zones");
        s.run.mac = "C0:00:00:00:00:01";
        s.run.state = DwRun.RUN;
        s.run.cur = 1;
        s.run.elapsed = 3 * 60 + 3;
        s.run.phaseStart = 3 * 60;
        for (int z = 0; z < DwModel.ZONES; z++) { s.run.level[z] = 28 + 6 * z; s.run.live[z] = DwModel.zoneFactor(DwModel.HOLD, z, s.run.zoneOn, 3); }
        s.go(DwScreen.RUN);
        s.run.handler.removeCallbacksAndMessages(null);
        Ui.real(600);
        Ui.shot(Ui.root(act), "dw-8-mama-run");
        // light theme
        s.run.state = DwRun.PAUSE;
        DwArt.Theme light = new DwArt.Theme(false);
        for (java.lang.reflect.Field f : DwArt.Theme.class.getDeclaredFields()) {
            if (java.lang.reflect.Modifier.isStatic(f.getModifiers())) continue;
            f.setAccessible(true);
            java.lang.reflect.Field mod = null;
            f.set(s.th, f.get(light));
        }
        s.hide();
        s.prog = DwModel.PROGRAMS[0];
        s.step = DwScreen.GOAL;
        s.show();
        Ui.real(600);
        Ui.shot(Ui.root(act), "dw-l2-goal");
        s.toZones();
        Ui.real(600);
        Ui.shot(Ui.root(act), "dw-l3-zones");
        s.run.state = DwRun.PAUSE;
        s.run.cur = 2;
        s.run.elapsed = 9 * 60 + 12;
        s.run.phaseStart = 7 * 60;
        for (int z = 0; z < DwModel.ZONES; z++) { s.run.level[z] = 34 + 9 * z; s.run.live[z] = DwModel.zoneFactor(DwModel.LIFT, z, s.run.zoneOn, 3); }
        s.go(DwScreen.RUN);
        Ui.real(600);
        Ui.shot(Ui.root(act), "dw-l4-run");
        s.chosen = false;
        s.go(DwScreen.CLIENT);
        Ui.real(600);
        Ui.shot(Ui.root(act), "dw-l1-client");
    }

    static DwScreen currentScreen() throws Exception {
        java.lang.reflect.Field f = DwScreen.class.getDeclaredField("current");
        f.setAccessible(true);
        return (DwScreen) f.get(null);
    }
}
