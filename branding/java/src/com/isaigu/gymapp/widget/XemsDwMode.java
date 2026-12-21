package com.isaigu.gymapp.widget;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;

/**
 * Deep Wave on this tablet (owner, 1.1.681 — docs/xems-deep-wave.md §Deep Wave per tablet): set per tablet in the
 * admin's Таблети, sent with every license refresh ({@code deepwave}), kept here.
 * <ul>
 * <li>{@link #OFF} — Deep Wave is not shown (every tablet by default);</li>
 * <li>{@link #MENU} — Deep Wave in the menu (the owner's tablet);</li>
 * <li>{@link #ONLY} — the studio's Deep Wave tablet: the app opens straight into Deep Wave, the bar holds only it,
 * the menu is gone, Deep Wave has no ✕. The trainer still reaches the training page from Deep Wave to connect the
 * suit, and Deep Wave comes back by itself when the suit is connected.</li>
 * </ul>
 * {@link #service}: the owner held the Deep Wave logo 5 s — the whole app until it restarts (setup, settings).
 */
public final class XemsDwMode {
    public static final int OFF = 0, MENU = 1, ONLY = 2;
    private static final String PREFS = "xems_deepwave_mode";
    private static int cached = -1;
    /** The owner's way out of {@link #ONLY} until the app restarts (in memory only). */
    public static boolean service;
    /** Set by XemsNav: run on the main thread when the mode changes (the bar rebuilt, Deep Wave opened). */
    public static Runnable onChange;

    private XemsDwMode() {}

    public static int mode(Context c) {
        if (cached < 0) {
            try {
                cached = prefs(c).getInt("mode", OFF);
            } catch (Throwable t) {
                cached = OFF;
            }
        }
        return cached;
    }

    /** Deep Wave may be opened on this tablet. */
    public static boolean visible(Context c) {
        return mode(c) >= MENU;
    }

    /** Deep Wave is all this tablet does now (not in service). */
    public static boolean only(Context c) {
        return mode(c) == ONLY && !service;
    }

    /** The refresh answer's {@code deepwave} (any thread). */
    public static void onRefresh(Context c, Object v) {
        int m = OFF;
        try {
            if (v instanceof Number) m = ((Number) v).intValue();
            else if (v != null) m = (int) Double.parseDouble(String.valueOf(v));
        } catch (Throwable ignored) {
            m = OFF;
        }
        if (m != MENU && m != ONLY) m = OFF;
        if (m == mode(c)) return;
        cached = m;
        try {
            prefs(c).edit().putInt("mode", m).apply();
        } catch (Throwable ignored) {
        }
        Runnable r = onChange;
        if (r != null) new Handler(Looper.getMainLooper()).post(r);
    }

    private static SharedPreferences prefs(Context c) {
        return c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }
}
