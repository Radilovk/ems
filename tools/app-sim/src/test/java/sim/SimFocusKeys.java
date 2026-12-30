package sim;

import android.app.Activity;
import android.view.View;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;

/** Owner, 1.1.698: the focus board's ▶ / ❚❚ / ■ keys in the Deep Wave family — before the start and while it runs. */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 30, qualifiers = "w1280dp-h800dp-land-hdpi", instrumentedPackages = {"com.isaigu"})
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class SimFocusKeys {
    @Test
    public void keys() throws Exception {
        Suit.enableBluetooth();
        Activity a = App.launch();
        App.addClient(a, "C0:00:00:00:00:01", "XEMS-SIM1");
        Ui.real(1200);
        Ui.shotPx(Ui.root(a), "focus-keys-idle", 1920, 1200);
        java.lang.reflect.Field f = Class.forName("com.isaigu.gymapp.ai.FocusBoard").getDeclaredField("startKey");
        f.setAccessible(true);
        ((View) f.get(null)).performClick();
        Ui.real(2500);
        Ui.shotPx(Ui.root(a), "focus-keys-run", 1920, 1200);
    }
}
