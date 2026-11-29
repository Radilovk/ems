package sim;

import android.app.Activity;
import android.view.View;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;

/**
 * The admin's suit standard (2026-11-29): Demo first in the picker, the XEMS | X-Body switch in the row's
 * parameters dialog (one tap changes the suit's standard).
 */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 30, qualifiers = "w1280dp-h800dp-land-mdpi", instrumentedPackages = {"com.isaigu"})
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class SimStandard {
    static final String MAC = "C0:00:00:00:00:01";

    @Test
    public void standard() throws Exception {
        Suit.enableBluetooth();
        Activity a = App.launch();
        System.out.println("SIM admin " + com.isaigu.gymapp.bodytech.SuitStandard.unlocked());
        Ui.tap(Ui.root(a), "Добави");
        Ui.real(1500);
        for (int i = 0; i < 12; i++) {
            Suit.advertise(MAC, "XEMS-SIM1");
            Ui.real(1000);
        }
        View top = Ui.windows().get(Ui.windows().size() - 1);
        Ui.shot(top, "std-picker");
        Ui.dump(top, "std-picker");
        Ui.tap(top, "Demo");
        Ui.tap(top, "XEMS-SIM1");
        Ui.real(500);
        Ui.tap(Ui.windows().get(Ui.windows().size() - 1), "OK");
        Ui.real(1500);
        Suit.connect(MAC);
        Ui.real(3000);
        boolean gear = Ui.tapId(Ui.root(a), "setting");
        Ui.real(1500);
        View dlg = Ui.windows().get(Ui.windows().size() - 1);
        System.out.println("SIM gear " + gear + " switch " + !Ui.find(dlg, "X-Body").isEmpty()
                + " std " + com.isaigu.gymapp.bodytech.SuitStandard.get(MAC));
        Ui.shot(dlg, "std-dialog");
        Ui.tap(dlg, "X-Body");
        Ui.real(500);
        System.out.println("SIM after tap std " + com.isaigu.gymapp.bodytech.SuitStandard.get(MAC));
        Ui.shot(dlg, "std-dialog-xbody");
    }
}
