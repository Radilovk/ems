package sim;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;

/** {@link SimDay} in the light theme. */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 30, qualifiers = "w1280dp-h800dp-land-mdpi", instrumentedPackages = {"com.isaigu"})
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class SimDayLight {
    @Test
    public void light() throws Exception {
        RuntimeEnvironment.getApplication().getSharedPreferences("setting_share", 0).edit()
                .putBoolean("dark_mode", false).commit();
        new SimDay().run("day_light");
    }
}
