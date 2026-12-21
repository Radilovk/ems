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

/** The studio's Deep Wave tablet (admin: «Само Deep Wave»): the app opens into Deep Wave, no ✕, the bar = Deep Wave. */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 30, qualifiers = "w1280dp-h800dp-land-mdpi", instrumentedPackages = {"com.isaigu"})
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class SimDwKiosk {
    @Test
    public void kiosk() throws Exception {
        Context c = RuntimeEnvironment.getApplication();
        c.getSharedPreferences("xems_deepwave_mode", Context.MODE_PRIVATE).edit().putInt("mode", 2).commit();
        Activity a = App.launch();
        Ui.real(1500);
        DwScreen s = SimDeepWave.currentScreen();
        System.out.println("SIM kiosk open=" + (s != null && s.d != null && s.d.isShowing()) + " bodytech=" + SuitStandard.bodytech()
                + " unlocked=" + SuitStandard.unlocked());
        Ui.shot(Ui.root(a), "kiosk-1-start");
        Ui.dump(SimDeepWave.top(), "kiosk-1-start");
        // back: nothing closes
        s.closeTapped();
        Ui.real(400);
        System.out.println("SIM kiosk after back open=" + s.d.isShowing() + " closed=" + s.closed);
        // to the training page (connect the suit): the bar holds Deep Wave alone
        s.hide();
        Ui.real(600);
        Ui.shot(Ui.root(a), "kiosk-2-training");
        // the owner's service: the whole app
        DwScreen.open(a);
        Ui.real(600);
        s = SimDeepWave.currentScreen();
        s.service();
        Ui.real(800);
        Ui.shot(Ui.root(a), "kiosk-3-service");
        System.out.println("SIM service open=" + (DwScreen.running()) + " only=" + com.isaigu.gymapp.widget.XemsDwMode.only(a));
    }

}
