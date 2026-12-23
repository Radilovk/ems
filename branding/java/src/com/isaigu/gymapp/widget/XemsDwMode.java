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
 * <p>Set from either side (owner, 1.1.683): the admin's Таблети or the tablet's own Settings → «Таблет и данни»
 * ({@link #set}). The last change wins: a refresh changes the mode only when the server's value itself changed.
 * On an {@link #ONLY} tablet every suit connected is paired at once (XemsLocalStore) — no MAC on the server.
 */
public final class XemsDwMode {
    public static final int OFF = 0, MENU = 1, ONLY = 2;
    /**
     * The studio's tablet (owner, 1.1.685 — set by the studio code, e.g. ergoline): Клиенти · Deep Wave · Настройки,
     * the clients and the scale with Deep Wave, the rest hidden; it opens into Deep Wave and pairs any suit.
     */
    public static final int STUDIO = 3;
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

    /** The studio's Deep Wave tablet: Клиенти · Deep Wave · Настройки (not in service). */
    public static boolean studio(Context c) {
        return mode(c) == STUDIO && !service;
    }

    /** Deep Wave is what this tablet is for («Само Deep Wave» or the studio's tablet), not in service. */
    public static boolean focused(Context c) {
        int m = mode(c);
        return (m == ONLY || m == STUDIO) && !service;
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
        if (m != MENU && m != ONLY && m != STUDIO) m = OFF;
        int srv;
        try {
            srv = prefs(c).getInt("srv", -1);
            if (m == srv) return;                   // the server's value is the same: a choice on the tablet stays
            prefs(c).edit().putInt("srv", m).apply();
        } catch (Throwable ignored) {
            return;
        }
        apply(c, m);
    }

    /** The tablet's own choice (Settings → «Таблет и данни»). */
    public static void set(Context c, int m) {
        if (m != MENU && m != ONLY && m != STUDIO) m = OFF;
        try {
            // never heard from the server yet: its value is the default (Deep Wave hidden) — the first refresh must
            // not take the tablet's choice back
            if (prefs(c).getInt("srv", -1) < 0) prefs(c).edit().putInt("srv", OFF).apply();
        } catch (Throwable ignored) {
        }
        apply(c, m);
    }

    private static void apply(Context c, int m) {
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
