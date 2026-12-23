package eu.xems.vrreport;

import android.app.Activity;
import android.os.Bundle;

/** Started once by the Launcher's install (adb am start): the package leaves the stopped state, the job is set. */
public final class Hello extends Activity {
    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        ReportJob.schedule(this, true);
        finish();
    }
}
