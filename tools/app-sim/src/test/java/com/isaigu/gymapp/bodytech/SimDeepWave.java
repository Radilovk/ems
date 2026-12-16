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

/** Deep Wave: every step of the screen (always dark), the men's abdomen, the material switch (head hold). */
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
        s.users = DwScreen.allUsers();
        s.clientsSheet();
        Ui.real(600);
        System.out.println("SIM clients sheet showing=" + (s.clientSheet != null && s.clientSheet.dialog.isShowing()) + " windows=" + Ui.windows().size());
        Ui.shot(s.clientSheet.dialog.getWindow().getDecorView(), "dw-1b-clients");
        if (s.clientSheet != null) s.clientSheet.dialog.dismiss();
        s.clientSheet = null;
        s.clientList = null;
        Ui.real(300);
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
        // a man (owner, 1.1.651): the abdomen only — straight from the client to its zones
        s.run.state = DwRun.IDLE;
        s.guestFemale = false;
        s.pickClient(null);
        Ui.real(600);
        System.out.println("SIM men step=" + s.step + " prog=" + s.prog.id);
        Ui.shot(Ui.root(act), "dw-9-men-zones");
        s.run.mac = "C0:00:00:00:00:01";
        s.run.state = DwRun.PAUSE;
        s.run.cur = 2;
        s.run.elapsed = 9 * 60 + 12;
        s.run.phaseStart = 6 * 60;
        s.run.level[DwModel.ABS] = 46;
        s.run.live[DwModel.ABS] = 0.9f;
        s.go(DwScreen.RUN);
        Ui.real(600);
        Ui.shot(Ui.root(act), "dw-10-men-run");
        Ui.dump(top(), "dw-10-men-run");
        // the material: a 3 s hold on the head of the front figure switches glass <-> anthracite
        int before = FigureLook.get(a);
        android.graphics.RectF fig = new android.graphics.RectF();
        s.body.figRect(0, fig);
        float hx = fig.centerX(), hy = fig.top + fig.height() * 0.07f;
        s.body.onTouchEvent(android.view.MotionEvent.obtain(0, 0, android.view.MotionEvent.ACTION_DOWN, hx, hy, 0));
        Ui.real(1500);
        Ui.shot(Ui.root(act), "dw-11-hold");
        Ui.real(1800);
        s.body.onTouchEvent(android.view.MotionEvent.obtain(0, 3300, android.view.MotionEvent.ACTION_UP, hx, hy, 0));
        Ui.real(600);
        System.out.println("SIM look " + FigureLook.name(before) + " -> " + FigureLook.name(FigureLook.get(a)));
        Ui.shot(Ui.root(act), "dw-12-men-run-classic");
        s.guestFemale = true;
        s.pickClient(null);
        s.prog = DwModel.byId("drain");
        s.toZones();
        Ui.real(600);
        Ui.shot(Ui.root(act), "dw-13-drain-classic");
        if (FigureLook.get(a) != before) FigureLook.toggle(a);
    }

    static DwScreen currentScreen() throws Exception {
        java.lang.reflect.Field f = DwScreen.class.getDeclaredField("current");
        f.setAccessible(true);
        return (DwScreen) f.get(null);
    }
}
