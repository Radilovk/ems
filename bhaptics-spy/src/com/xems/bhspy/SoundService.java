package com.xems.bhspy;

import android.app.Activity;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ServiceInfo;
import android.media.projection.MediaProjection;
import android.media.projection.MediaProjectionManager;
import android.os.Build;
import android.os.IBinder;

/**
 * Keeps the sound running while the player is in the game (Android stops a capture that no foreground service holds).
 * Started by {@link MainActivity} with the system's "start capturing" answer (or none → the microphone).
 */
public class SoundService extends Service {
    static final String EXTRA_CODE = "code", EXTRA_DATA = "data", STOP = "stop";
    private static final String CH = "xems-sound";

    @Override
    public int onStartCommand(Intent i, int flags, int startId) {
        if (i == null || i.getBooleanExtra(STOP, false)) {
            Spy.get(this).stopSound();
            stopForeground(true);
            stopSelf();
            return START_NOT_STICKY;
        }
        int code = i.getIntExtra(EXTRA_CODE, 0);
        Intent data = i.getParcelableExtra(EXTRA_DATA);
        boolean capture = code == Activity.RESULT_OK && data != null;
        Notification n = note();
        if (Build.VERSION.SDK_INT >= 29) {
            startForeground(7, n, capture ? ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PROJECTION
                : ServiceInfo.FOREGROUND_SERVICE_TYPE_MICROPHONE);
        } else {
            startForeground(7, n);
        }
        MediaProjection p = null;
        if (capture) {
            try {
                MediaProjectionManager m = (MediaProjectionManager) getSystemService(Context.MEDIA_PROJECTION_SERVICE);
                p = m.getMediaProjection(code, data);
            } catch (Throwable t) {
                p = null;
            }
        }
        Spy.get(this).startSound(p);
        return START_NOT_STICKY;
    }

    private Notification note() {
        Notification.Builder b;
        if (Build.VERSION.SDK_INT >= 26) {
            NotificationManager nm = (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
            nm.createNotificationChannel(new NotificationChannel(CH, "XEMS звук", NotificationManager.IMPORTANCE_LOW));
            b = new Notification.Builder(this, CH);
        } else {
            b = new Notification.Builder(this);
        }
        return b.setContentTitle("XEMS: звукът върви към костюма").setSmallIcon(android.R.drawable.ic_lock_silent_mode_off)
            .setOngoing(true).build();
    }

    @Override
    public void onDestroy() {
        Spy.get(this).stopSound();
        super.onDestroy();
    }

    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }
}
