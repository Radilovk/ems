package com.xems.bhspy;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.os.Build;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * The trainer's hands on the headset (1.5, docs/xems-vr-cheer.md): the games installed (for the tablet's "Игри" row),
 * start one / back to the start screen, which app is in front, and the encouraging notes as system notifications —
 * the one thing Horizon OS draws over a running immersive game.
 *
 * <p>Starting an app from the background needs "display over other apps" (the Launcher grants it with adb at
 * install); which app is in front needs usage access (same). Without them the row still lists the games and says why
 * a start did not happen.
 */
final class Agent {
    static final String CATEGORY_VR = "com.oculus.intent.category.VR";
    static final String CHANNEL = "xems_cheer";
    /** Flags of T_NOW. */
    static final int F_LAUNCH = 0x01, F_USAGE = 0x02, F_NOTES = 0x04;

    private final Context ctx;
    private int lastNoteId = -1;
    private int shown;
    volatile String lastNote = "";
    volatile String lastError = "";

    Agent(Context c) {
        ctx = c.getApplicationContext();
    }

    /** Packages nobody plays: the system, Meta's own apps, this listener. Pure. */
    static boolean hidden(String pkg) {
        return pkg == null || pkg.equals("com.bhaptics.player") || pkg.equals("android")
            || pkg.startsWith("com.oculus.") || pkg.startsWith("com.meta.") || pkg.startsWith("com.android.")
            || pkg.startsWith("com.facebook.") || pkg.startsWith("com.google.android.")
            || pkg.startsWith("horizonos.") || pkg.startsWith("com.qualcomm.");
    }

    /** "pkg \t label \t 1|0 (VR)" per game, VR first, then by name. */
    List<String> games() {
        PackageManager pm = ctx.getPackageManager();
        Map<String, String[]> out = new HashMap<String, String[]>();
        collect(pm, new Intent(Intent.ACTION_MAIN).addCategory(CATEGORY_VR), "1", out);
        collect(pm, new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER), "0", out);
        List<String[]> l = new ArrayList<String[]>(out.values());
        Collections.sort(l, new ByVrThenName());
        List<String> lines = new ArrayList<String>();
        for (String[] e : l) lines.add(clean(e[0]) + "\t" + clean(e[1]) + "\t" + e[2]);
        return lines;
    }

    private static String clean(String s) {
        return s == null ? "" : s.replace('\t', ' ').replace('\n', ' ');
    }

    private static void collect(PackageManager pm, Intent q, String vr, Map<String, String[]> out) {
        List<ResolveInfo> l;
        try {
            l = pm.queryIntentActivities(q, 0);
        } catch (Throwable t) {
            return;
        }
        for (ResolveInfo r : l) {
            if (r.activityInfo == null) continue;
            String pkg = r.activityInfo.packageName;
            if (hidden(pkg) || out.containsKey(pkg)) continue;
            ApplicationInfo ai = r.activityInfo.applicationInfo;
            if (ai != null && (ai.flags & ApplicationInfo.FLAG_SYSTEM) != 0) continue;
            CharSequence lab = r.loadLabel(pm);
            out.put(pkg, new String[] {pkg, lab == null ? pkg : lab.toString(), vr});
        }
    }

    static final class ByVrThenName implements Comparator<String[]> {
        @Override
        public int compare(String[] a, String[] b) {
            int v = b[2].compareTo(a[2]);
            return v != 0 ? v : a[1].compareToIgnoreCase(b[1]);
        }
    }

    /** Start a game (its VR entry if it has one). */
    boolean launch(String pkg) {
        PackageManager pm = ctx.getPackageManager();
        Intent i = null;
        try {
            List<ResolveInfo> vr = pm.queryIntentActivities(
                new Intent(Intent.ACTION_MAIN).addCategory(CATEGORY_VR).setPackage(pkg), 0);
            if (!vr.isEmpty()) {
                i = new Intent(Intent.ACTION_MAIN).addCategory(CATEGORY_VR)
                    .setClassName(pkg, vr.get(0).activityInfo.name);
            }
            if (i == null) i = pm.getLaunchIntentForPackage(pkg);
            if (i == null) {
                lastError = "няма как да се пусне " + pkg;
                return false;
            }
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED);
            ctx.startActivity(i);
            lastError = canLaunch() ? "" : "пуснато, но без „над другите приложения“ системата може да го спре";
            return true;
        } catch (Throwable t) {
            lastError = t.getClass().getSimpleName() + ": " + t.getMessage();
            return false;
        }
    }

    /** Back to the start screen (the running game goes to the background; Horizon closes it). */
    boolean home() {
        try {
            ctx.startActivity(new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
            return true;
        } catch (Throwable t) {
            lastError = t.getClass().getSimpleName();
            return false;
        }
    }

    boolean canLaunch() {
        try {
            return Build.VERSION.SDK_INT < 23 || android.provider.Settings.canDrawOverlays(ctx);
        } catch (Throwable t) {
            return false;
        }
    }

    boolean usageAccess() {
        try {
            android.app.AppOpsManager ops = (android.app.AppOpsManager) ctx.getSystemService(Context.APP_OPS_SERVICE);
            int m = ops.checkOpNoThrow("android:get_usage_stats", android.os.Process.myUid(), ctx.getPackageName());
            return m == android.app.AppOpsManager.MODE_ALLOWED;
        } catch (Throwable t) {
            return false;
        }
    }

    boolean notesOn() {
        try {
            NotificationManager nm = (NotificationManager) ctx.getSystemService(Context.NOTIFICATION_SERVICE);
            return Build.VERSION.SDK_INT < 24 || nm.areNotificationsEnabled();
        } catch (Throwable t) {
            return false;
        }
    }

    int flags() {
        return (canLaunch() ? F_LAUNCH : 0) | (usageAccess() ? F_USAGE : 0) | (notesOn() ? F_NOTES : 0);
    }

    private String fgPkg = "";
    private long fgCheckedMs;

    /** "pkg \t label" of the app in front (usage access), "" when unknown or the start screen. */
    String foreground() {
        long now = System.currentTimeMillis();
        if (!usageAccess()) return "";
        try {
            android.app.usage.UsageStatsManager um = (android.app.usage.UsageStatsManager)
                ctx.getSystemService(Context.USAGE_STATS_SERVICE);
            long from = fgCheckedMs > 0 ? Math.max(fgCheckedMs - 1000, now - 3_600_000L) : now - 3_600_000L;
            android.app.usage.UsageEvents ev = um.queryEvents(from, now);
            android.app.usage.UsageEvents.Event e = new android.app.usage.UsageEvents.Event();
            while (ev.hasNextEvent()) {
                ev.getNextEvent(e);
                if (e.getEventType() == android.app.usage.UsageEvents.Event.MOVE_TO_FOREGROUND) {
                    fgPkg = e.getPackageName();
                }
            }
            fgCheckedMs = now;
        } catch (Throwable t) {
            return "";
        }
        if (hidden(fgPkg)) return "";
        String label = fgPkg;
        try {
            PackageManager pm = ctx.getPackageManager();
            label = pm.getApplicationLabel(pm.getApplicationInfo(fgPkg, 0)).toString();
        } catch (Throwable ignored) {
        }
        return clean(fgPkg) + "\t" + clean(label);
    }

    /** An encouraging note from the tablet: a short system notification (the same id twice = once). */
    void note(int id, String text) {
        if (id == lastNoteId || text == null || text.isEmpty()) return;
        lastNoteId = id;
        lastNote = text;
        try {
            NotificationManager nm = (NotificationManager) ctx.getSystemService(Context.NOTIFICATION_SERVICE);
            Notification.Builder b;
            if (Build.VERSION.SDK_INT >= 26) {
                if (nm.getNotificationChannel(CHANNEL) == null) {
                    NotificationChannel ch = new NotificationChannel(CHANNEL, "Насърчаване в тренировката",
                        NotificationManager.IMPORTANCE_HIGH);
                    ch.setSound(null, null);
                    ch.enableVibration(false);
                    nm.createNotificationChannel(ch);
                }
                b = new Notification.Builder(ctx, CHANNEL).setTimeoutAfter(12_000);
            } else {
                b = new Notification.Builder(ctx).setPriority(Notification.PRIORITY_HIGH);
            }
            b.setSmallIcon(android.R.drawable.star_big_on).setContentTitle("XEMS 💪").setContentText(text)
                .setAutoCancel(true).setShowWhen(false);
            int slot = 100 + (shown++ & 1);                 // two slots: the new note pops, the old one goes
            nm.cancel(100 + (shown & 1));
            nm.notify(slot, b.build());
        } catch (Throwable t) {
            lastError = "известие: " + t.getClass().getSimpleName();
        }
    }
}
