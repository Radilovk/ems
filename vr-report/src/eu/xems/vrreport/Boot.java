package eu.xems.vrreport;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

/** After every start of the headset (and an update of this app): the job again, and one run soon. */
public final class Boot extends BroadcastReceiver {
    @Override
    public void onReceive(Context c, Intent i) {
        ReportJob.schedule(c, true);
    }
}
