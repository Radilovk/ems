package com.isaigu.gymapp.widget;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.security.MessageDigest;
import java.util.Map;

/**
 * Talks to the XEMS license / update server (HTTPS, JSON). The server is built later; until its
 * address is set every call answers "no_server" and the app stays offline (base app, or the
 * offline code). Contract: docs/xems-license-api.md.
 *
 * <pre>
 * POST {server}/v1/license/activate   {key, device_id, device_model, android, app_version, app_code, lang}
 *                                     → {ok:true, token} | {ok:false, error, message}
 * POST {server}/v1/license/refresh    {token, device_id, app_version, app_code}
 *                                     → {ok:true, token} | {ok:false, error:"revoked"|…}
 * GET  {server}/v1/app/update?app=xems&amp;code=&lt;versionCode&gt;&amp;device_id=…&amp;channel=stable
 *                                     → {ok:true, version_code, version_name, url, sha256, size, notes, mandatory}
 * </pre>
 * All calls run on a background thread; callbacks come back on the main thread.
 */
public final class XemsLicenseClient {
    public interface Done {
        /** ok: accepted / newer version found; msg: short reason code or version text. */
        void done(boolean ok, String msg);
    }

    public static final class Update {
        public int versionCode;
        public String versionName = "";
        public String url = "";
        public String sha256 = "";
        public String notes = "";
        public boolean mandatory;
    }

    public interface UpdateDone {
        void done(Update update, String error);
    }

    static final int TIMEOUT_MS = 10000;
    private static final Handler main = new Handler(Looper.getMainLooper());
    private static volatile boolean refreshing;
    private static volatile boolean autoRunning;
    static final String K_AUTO_NEXT = "auto_next";
    static final long AUTO_RETRY_MS = 10L * 60L * 1000L;      // offline: ask again soon
    static final long AUTO_NO_MS = 6L * 60L * 60L * 1000L;     // the server said no: ask again later
    static final long AUTO_PENDING_MS = 2L * 60L * 1000L;      // waiting for the admin: the approval shows up soon
    private static volatile Update lastUpdate;

    private XemsLicenseClient() {}

    public static boolean serverConfigured() {
        return XemsLicense.server().length() > 0;
    }

    // ================================================================ license

    /**
     * Key typed in Settings → the server (no codes in the app): a licence key, or the admin's setup code, which
     * the server checks and answers with phase "setup". Empty key = back to the base app.
     */
    public static void activate(final Context c, final String key, final Done cb) {
        final String k = key == null ? "" : key.trim();
        if (k.length() == 0) {
            XemsLicense.reset();
            post(cb, true, "reset");
            return;
        }
        if (!serverConfigured()) {
            post(cb, false, "no_server");
            return;
        }
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    String body = "{" + common(c) + ",\"key\":" + XemsLicenseToken.quote(k) + "}";
                    Map<String, Object> r = XemsLicenseToken.parseFlat(http("POST", "/v1/license/activate", body));
                    if (Boolean.TRUE.equals(r.get("ok")) && r.get("token") != null) {
                        boolean setupCode = "setup".equals(r.get("phase")) && Boolean.TRUE.equals(r.get("setup_code"));
                        // the setup code opens the setup with the tablet's own licence; it is never kept as the key
                        String why = XemsLicense.applyToken(setupCode ? null : k, String.valueOf(r.get("token")));
                        if (why == null) {
                            XemsLicense.applyPhase(r.get("phase"));
                            saveStudio(c, r.get("studio"));
                            // the studio code: the studio's tablet at once, not at the next daily refresh (1.1.685)
                            if (r.get("deepwave") != null) XemsDwMode.onRefresh(c, r.get("deepwave"));
                        }
                        post(cb, why == null, why == null ? (setupCode ? "setup" : "server") : why);
                    } else {
                        post(cb, false, XemsLicenseToken.str(r.get("error")));
                    }
                } catch (Throwable t) {
                    post(cb, false, "offline");
                }
            }
        }, "xems-license").start();
    }

    /** Fetch a fresh token now (e.g. suits the server just added), not waiting for the daily check. */
    public static void refreshNow(Context c) {
        XemsLicense.prefs().edit().remove(XemsLicense.K_CHECKED).apply();
        refreshIfDue(c);
    }

    /** Once a day, when a server license is held: fresh token, or back to base when revoked. */
    static void refreshIfDue(final Context c) {
        if (refreshing || !serverConfigured() || !"server".equals(XemsLicense.source())) {
            return;
        }
        if (System.currentTimeMillis() - XemsLicense.lastCheckMs() < XemsLicense.REFRESH_MS) {
            return;
        }
        refreshing = true;
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    String body = "{" + common(c) + ",\"token\":" + XemsLicenseToken.quote(XemsLicense.token()) + "}";
                    Map<String, Object> r = XemsLicenseToken.parseFlat(http("POST", "/v1/license/refresh", body));
                    if (Boolean.TRUE.equals(r.get("ok")) && r.get("token") != null) {
                        XemsLicense.applyToken(null, String.valueOf(r.get("token")));
                        XemsLicense.applyPhase(r.get("phase"));
                        saveStudio(c, r.get("studio"));
                        saveLatest(r.get("app_latest"));
                        XemsUsageLog.onRefresh(c, r.get("reporting"));
                        XemsDwMode.onRefresh(c, r.get("deepwave"));
                        try {
                            // the whole tablet on the server when something changed (XemsSnapshot, compiled apart)
                            Class.forName("com.isaigu.gymapp.widget.XemsSnapshot").getMethod("auto", Context.class)
                                    .invoke(null, c);
                        } catch (Throwable ignored) {
                        }
                    } else if ("revoked".equals(r.get("error")) || "unknown".equals(r.get("error"))) {
                        XemsLicense.revoke();
                    } else {
                        XemsLicense.markChecked();
                    }
                } catch (Throwable ignored) {
                    // offline: the saved token keeps working until its end date + grace
                } finally {
                    refreshing = false;
                }
            }
        }, "xems-license-refresh").start();
    }

    static final String K_LATEST = "app_latest";
    static final String K_LATEST_AT = "app_latest_at";

    /** The licence answer says the newest XEMS for this tablet (0 none newer, −1 / missing unknown). */
    static void saveLatest(Object v) {
        if (v == null) {
            return;
        }
        long n = XemsLicenseToken.num(v);
        if (n < 0) {
            return;
        }
        XemsLicense.prefs().edit().putInt(K_LATEST, (int) n).putLong(K_LATEST_AT, System.currentTimeMillis()).apply();
    }

    /** The studio code (random 8 chars, or a readable one the admin set, e.g. "xbody"). */
    static void saveStudio(Context c, Object studio) {
        if (studio != null && String.valueOf(studio).matches("[a-z0-9][a-z0-9-]{3,23}")) {
            c.getApplicationContext().getSharedPreferences("xems_client_sync", Context.MODE_PRIVATE)
                    .edit().putString("studio", String.valueOf(studio)).apply();
        }
    }

    /**
     * No license on this tablet (a new install or a reinstall): ask the server by the tablet's own id.
     * An active tablet gets its license back (and its studio, and its phase), a new one waits until the admin
     * approves it (asked again every 2 min meanwhile), a tablet the admin removed stays locked. Nothing to type.
     */
    static void autoIfNone(Context c) {
        if (c == null || autoRunning || !serverConfigured() || XemsLicense.source().length() > 0) {
            return;
        }
        if (System.currentTimeMillis() < XemsLicense.prefs().getLong(K_AUTO_NEXT, 0)) {
            return;
        }
        autoRunning = true;
        new Thread(new AutoRun(c.getApplicationContext()), "xems-license-auto").start();
    }

    static final class AutoRun implements Runnable {
        private final Context c;

        AutoRun(Context c) {
            this.c = c;
        }

        @Override
        public void run() {
            long wait = AUTO_NO_MS;
            try {
                Map<String, Object> r = XemsLicenseToken.parseFlat(http("POST", "/v1/license/auto", "{" + common(c) + "}"));
                if (Boolean.TRUE.equals(r.get("ok")) && r.get("token") != null
                        && XemsLicense.source().length() == 0
                        && XemsLicense.applyToken(null, String.valueOf(r.get("token"))) == null) {
                    saveStudio(c, r.get("studio"));
                    saveLatest(r.get("app_latest"));
                    XemsLicense.applyPhase(r.get("phase"));   // the server's phase (setup / handed over)
                    wait = 0;
                    main.post(new LicenseChanged());
                } else if ("pending".equals(r.get("error"))) {
                    XemsLicense.setPending(true);
                    wait = AUTO_PENDING_MS;
                    main.post(new LicenseChanged());
                }
            } catch (Throwable t) {
                wait = AUTO_RETRY_MS;
            } finally {
                XemsLicense.prefs().edit().putLong(K_AUTO_NEXT, wait > 0 ? System.currentTimeMillis() + wait : 0).apply();
                autoRunning = false;
            }
        }
    }

    /** The module tiles redraw (XemsNav is compiled after this class: by name). */
    static final class LicenseChanged implements Runnable {
        @Override
        public void run() {
            try {
                Class.forName("com.isaigu.gymapp.widget.XemsNav").getMethod("onLicenseChanged").invoke(null);
            } catch (Throwable ignored) {
            }
        }
    }

    // ================================================================ updates

    public static Update lastUpdate() {
        return lastUpdate;
    }

    /** Is there a newer XEMS? update = null when this one is current. */
    public static void checkUpdate(final Context c, final UpdateDone cb) {
        if (!serverConfigured()) {
            postUpdate(cb, null, "no_server");
            return;
        }
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    int code = appCode(c);
                    String q = "/v1/app/update?app=xems&channel=stable&code=" + code
                            + "&device_id=" + URLEncoder.encode(XemsLicense.deviceId(), "UTF-8");
                    Map<String, Object> r = XemsLicenseToken.parseFlat(http("GET", q, null));
                    Update u = new Update();
                    u.versionCode = (int) XemsLicenseToken.num(r.get("version_code"));
                    u.versionName = XemsLicenseToken.str(r.get("version_name"));
                    u.url = XemsLicenseToken.str(r.get("url"));
                    u.sha256 = XemsLicenseToken.str(r.get("sha256")).toLowerCase();
                    u.notes = XemsLicenseToken.str(r.get("notes"));
                    u.mandatory = Boolean.TRUE.equals(r.get("mandatory"));
                    boolean newer = u.versionCode > code && u.url.startsWith("https://");
                    lastUpdate = newer ? u : null;
                    postUpdate(cb, newer ? u : null, null);
                } catch (Throwable t) {
                    postUpdate(cb, null, "offline");
                }
            }
        }, "xems-update").start();
    }

    /** The automatic check: once per 24 h (owner, 2026-11-26). */
    static final long AUTO_CHECK_MS = 24L * 60 * 60 * 1000;
    static final String K_UPDATE_CHECKED = "update_checked";
    static final String K_UPDATE_SKIPPED = "update_skipped";
    /** A mandatory update found by a check stays pending here until the app is that version (or newer). */
    static final String K_MAND_CODE = "mand_code";
    static final String K_MAND_NAME = "mand_name";
    static final String K_MAND_URL = "mand_url";
    static final String K_MAND_SHA = "mand_sha";
    static final String K_MAND_NOTES = "mand_notes";
    private static volatile boolean forcing;

    /**
     * Every time the main screen is built (app start, back to it): (1) a mandatory update found earlier and not yet
     * installed is put in front of the user again — a dialog that cannot be closed; (2) at most once per 24 h the server
     * is asked for a newer XEMS (the licence answer already says whether there is one: no request of its own when there
     * is nothing new); a found mandatory update is remembered and forced, an optional one is offered ("По-късно"
     * skips that version). While the screen stays open the check repeats every 24 h. Nothing happens without a server.
     */
    public static void autoCheck(final android.app.Activity a) {
        try {
            if (a == null) {
                return;
            }
            enforce(a);
            if (!serverConfigured()) {
                return;
            }
            final android.content.SharedPreferences p = XemsLicense.prefs();
            long now = System.currentTimeMillis();
            long last = p.getLong(K_UPDATE_CHECKED, 0);
            if (last > 0 && last <= now && now - last < AUTO_CHECK_MS) {
                scheduleRecheck(a, AUTO_CHECK_MS - (now - last));
                return;
            }
            long knownAt = p.getLong(K_LATEST_AT, 0);
            if (knownAt > 0 && knownAt <= now && now - knownAt < 2 * XemsLicense.REFRESH_MS
                    && p.getInt(K_LATEST, 0) <= appCode(a)) {
                return;
            }
            checkUpdate(a.getApplicationContext(), new AutoDone(a));
            scheduleRecheck(a, AUTO_CHECK_MS);
        } catch (Throwable ignored) {
        }
    }

    private static void scheduleRecheck(android.app.Activity a, long delayMs) {
        main.removeCallbacksAndMessages(RECHECK_TOKEN);
        main.postAtTime(new Recheck(new java.lang.ref.WeakReference<android.app.Activity>(a)),
                RECHECK_TOKEN, android.os.SystemClock.uptimeMillis() + Math.max(60000L, delayMs));
    }

    private static final Object RECHECK_TOKEN = new Object();

    static final class Recheck implements Runnable {
        private final java.lang.ref.WeakReference<android.app.Activity> ref;

        Recheck(java.lang.ref.WeakReference<android.app.Activity> ref) {
            this.ref = ref;
        }

        @Override
        public void run() {
            android.app.Activity a = ref.get();
            if (a != null && !a.isFinishing()) {
                XemsLicense.prefs().edit().putLong(K_UPDATE_CHECKED, 0).apply();    // 24 h are over
                autoCheck(a);
            }
        }
    }

    static final class AutoDone implements UpdateDone {
        private final android.app.Activity a;

        AutoDone(android.app.Activity a) {
            this.a = a;
        }

        @Override
        public void done(Update u, String error) {
            if (error != null) {
                return;                                       // offline: tried again at the next screen
            }
            android.content.SharedPreferences p = XemsLicense.prefs();
            p.edit().putLong(K_UPDATE_CHECKED, System.currentTimeMillis()).apply();
            if (u == null) {
                clearMandatory(p);
                return;
            }
            if (u.mandatory) {
                rememberMandatory(p, u);
            } else {
                clearMandatory(p);                            // it is not mandatory any more
            }
            if (a.isFinishing()) {
                return;
            }
            if (!u.mandatory && p.getInt(K_UPDATE_SKIPPED, 0) == u.versionCode) {
                return;
            }
            offer(a, u, false);
        }
    }

    private static void rememberMandatory(android.content.SharedPreferences p, Update u) {
        p.edit().putInt(K_MAND_CODE, u.versionCode).putString(K_MAND_NAME, u.versionName).putString(K_MAND_URL, u.url)
                .putString(K_MAND_SHA, u.sha256).putString(K_MAND_NOTES, u.notes).apply();
    }

    private static void clearMandatory(android.content.SharedPreferences p) {
        p.edit().remove(K_MAND_CODE).remove(K_MAND_NAME).remove(K_MAND_URL).remove(K_MAND_SHA).remove(K_MAND_NOTES).apply();
    }

    /** A mandatory update found earlier and still not installed: the dialog again, no network needed. */
    static void enforce(android.app.Activity a) {
        try {
            android.content.SharedPreferences p = XemsLicense.prefs();
            int need = p.getInt(K_MAND_CODE, 0);
            if (need == 0) {
                return;
            }
            if (need <= appCode(a)) {
                clearMandatory(p);
                return;
            }
            Update u = new Update();
            u.versionCode = need;
            u.versionName = p.getString(K_MAND_NAME, "");
            u.url = p.getString(K_MAND_URL, "");
            u.sha256 = p.getString(K_MAND_SHA, "");
            u.notes = p.getString(K_MAND_NOTES, "");
            u.mandatory = true;
            if (u.url.startsWith("https://") && !a.isFinishing()) {
                offer(a, u, false);
            }
        } catch (Throwable ignored) {
        }
    }

    /**
     * Settings → "Check for Update": asks the server now, whatever the 24 h say, and offers whatever is newer (a version
     * skipped with "По-късно" too). {@code status} shows what is happening.
     */
    public static void manualCheck(final android.app.Activity a, final android.widget.TextView status) {
        try {
            status.setText("Проверявам…");
            if (!serverConfigured()) {
                status.setText("Няма сървър за обновления.");
                return;
            }
            checkUpdate(a.getApplicationContext(), new ManualDone(a, status));
        } catch (Throwable t) {
            status.setText("Проверката не успя.");
        }
    }

    static final class ManualDone implements UpdateDone {
        private final android.app.Activity a;
        private final android.widget.TextView status;

        ManualDone(android.app.Activity a, android.widget.TextView status) {
            this.a = a;
            this.status = status;
        }

        @Override
        public void done(Update u, String error) {
            android.content.SharedPreferences p = XemsLicense.prefs();
            if (error != null) {
                status.setText("Няма връзка със сървъра — провери интернета и опитай пак.");
                return;
            }
            p.edit().putLong(K_UPDATE_CHECKED, System.currentTimeMillis()).apply();
            if (u == null) {
                clearMandatory(p);
                status.setText("Имаш последната версия: " + appName(a) + ".");
                return;
            }
            if (u.mandatory) {
                rememberMandatory(p, u);
            }
            status.setText("Налична е версия " + u.versionName + (u.mandatory ? " (задължителна)" : "") + ".");
            if (!a.isFinishing()) {
                offer(a, u, true);
            }
        }
    }

    public static String appName(Context c) {
        try {
            return c.getPackageManager().getPackageInfo(c.getPackageName(), 0).versionName;
        } catch (Throwable t) {
            return "";
        }
    }

    static void offer(final android.app.Activity a, final Update u, final boolean manual) {
        try {
            if (u.mandatory && forcing) {
                return;                                       // the one dialog is already there
            }
            String msg = (u.mandatory ? "Задължително обновление. Приложението не може да се ползва, докато не го инсталираш.\n\n" : "")
                    + "Налична е версия " + u.versionName + "." + (u.notes.length() > 0 ? "\n\n" + u.notes : "");
            android.app.AlertDialog.Builder b = new android.app.AlertDialog.Builder(a)
                    .setTitle(u.mandatory ? "Задължително обновление" : "Ново обновление")
                    .setMessage(msg)
                    .setCancelable(!u.mandatory)
                    .setPositiveButton("Изтегли и инсталирай", new OfferGo(a, u));
            if (!u.mandatory) {
                b.setNegativeButton("По-късно", new OfferLater(u, manual));
            } else {
                forcing = true;
            }
            android.app.AlertDialog d = b.create();
            d.setCanceledOnTouchOutside(!u.mandatory);
            if (u.mandatory) {
                d.setOnDismissListener(new ForceWatch());
            }
            d.show();
        } catch (Throwable ignored) {
            forcing = false;
        }
    }

    static final class ForceWatch implements android.content.DialogInterface.OnDismissListener {
        @Override
        public void onDismiss(android.content.DialogInterface d) {
            forcing = false;
        }
    }

    static final class OfferLater implements android.content.DialogInterface.OnClickListener {
        private final Update u;
        private final boolean manual;

        OfferLater(Update u, boolean manual) {
            this.u = u;
            this.manual = manual;
        }

        @Override
        public void onClick(android.content.DialogInterface d, int w) {
            if (!manual) {
                XemsLicense.prefs().edit().putInt(K_UPDATE_SKIPPED, u.versionCode).apply();
            }
        }
    }

    /** "Изтегли и инсталирай": a progress dialog (a mandatory one cannot be closed) → the system installer. */
    static final class OfferGo implements android.content.DialogInterface.OnClickListener {
        private final android.app.Activity a;
        private final Update u;

        OfferGo(android.app.Activity a, Update u) {
            this.a = a;
            this.u = u;
        }

        @Override
        public void onClick(android.content.DialogInterface d, int w) {
            android.app.AlertDialog prog = new android.app.AlertDialog.Builder(a)
                    .setTitle("Изтегляне…")
                    .setMessage("Версия " + u.versionName + " се изтегля. Не затваряй приложението.")
                    .setCancelable(!u.mandatory)
                    .create();
            prog.show();
            downloadAndInstall(a.getApplicationContext(), u, new GoDone(a, u, prog));
        }
    }

    static final class GoDone implements Done {
        private final android.app.Activity a;
        private final Update u;
        private final android.app.AlertDialog prog;

        GoDone(android.app.Activity a, Update u, android.app.AlertDialog prog) {
            this.a = a;
            this.u = u;
            this.prog = prog;
        }

        @Override
        public void done(boolean ok, String m) {
            try {
                prog.dismiss();
            } catch (Throwable ignored) {
            }
            if (a.isFinishing()) {
                return;
            }
            if (ok) {
                if (u.mandatory) {
                    // the system installer is open; if it was cancelled the dialog is here again at once
                    offerRetry(a, u, "Инсталирането е в системния екран. Ако си го отказал, натисни „Опитай пак“.");
                }
                return;
            }
            if (u.mandatory) {
                offerRetry(a, u, "Не стана (" + m + "). Провери интернета и опитай пак.");
            } else {
                android.widget.Toast.makeText(a, "Неуспешно: " + m, android.widget.Toast.LENGTH_LONG).show();
            }
        }
    }

    static void offerRetry(final android.app.Activity a, final Update u, String message) {
        try {
            forcing = true;
            android.app.AlertDialog d = new android.app.AlertDialog.Builder(a)
                    .setTitle("Задължително обновление")
                    .setMessage(message)
                    .setCancelable(false)
                    .setPositiveButton("Опитай пак", new OfferGo(a, u))
                    .create();
            d.setCanceledOnTouchOutside(false);
            d.setOnDismissListener(new ForceWatch());
            d.show();
        } catch (Throwable ignored) {
            forcing = false;
        }
    }

    /** Download the APK (checked against its SHA-256) and hand it to the system installer. */
    public static void downloadAndInstall(final Context c, final Update u, final Done cb) {
        new Thread(new Runnable() {
            @Override
            public void run() {
                File f = new File(c.getCacheDir(), "xems-update.apk");
                try {
                    HttpURLConnection con = (HttpURLConnection) new URL(u.url).openConnection();
                    con.setConnectTimeout(TIMEOUT_MS);
                    con.setReadTimeout(60000);
                    MessageDigest sha = MessageDigest.getInstance("SHA-256");
                    InputStream in = con.getInputStream();
                    OutputStream out = new FileOutputStream(f);
                    byte[] buf = new byte[65536];
                    int n;
                    while ((n = in.read(buf)) > 0) {
                        out.write(buf, 0, n);
                        sha.update(buf, 0, n);
                    }
                    out.close();
                    in.close();
                    String got = hex(sha.digest());
                    if (u.sha256.length() > 0 && !u.sha256.equals(got)) {
                        f.delete();
                        post(cb, false, "bad_checksum");
                        return;
                    }
                    main.post(new Install(c, f, cb));
                } catch (Throwable t) {
                    f.delete();
                    post(cb, false, "download_failed");
                }
            }
        }, "xems-update-download").start();
    }

    static final class Install implements Runnable {
        private final Context c;
        private final File f;
        private final Done cb;

        Install(Context c, File f, Done cb) {
            this.c = c;
            this.f = f;
            this.cb = cb;
        }

        @Override
        public void run() {
            try {
                Uri uri = android.support.v4.content.FileProvider.getUriForFile(
                        c, c.getPackageName() + ".updateFileProvider", f);
                Intent i = new Intent(Intent.ACTION_VIEW);
                i.setDataAndType(uri, "application/vnd.android.package-archive");
                i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION | Intent.FLAG_ACTIVITY_NEW_TASK);
                c.startActivity(i);
                if (cb != null) {
                    cb.done(true, "installing");
                }
            } catch (Throwable t) {
                if (cb != null) {
                    cb.done(false, "install_failed");
                }
            }
        }
    }

    // ================================================================ AI brief

    /**
     * The AI layer over the planner (POST /v1/ai/brief, docs/xems-ai-brief.md): {@code fieldsJson} are the request
     * fields (text, context, menu — ai/AiBrief.requestFields). Returns the raw answer. Off the main thread.
     */
    public static String postBrief(Context c, String fieldsJson) throws Exception {
        String token = XemsLicense.token();
        if (!serverConfigured() || token == null || token.length() == 0) {
            throw new IllegalStateException("no license server");
        }
        String body = "{" + common(c) + ",\"token\":" + XemsLicenseToken.quote(token) + "," + fieldsJson + "}";
        // the model needs 5–15 s (a retry inside the server more): the licence's 10 s cut it off now and then —
        // "no AI connection" one time, an answer the next (owner, 1.1.546). 30 s, and once more on a failure.
        try {
            return http("POST", "/v1/ai/brief", body, AI_TIMEOUT_MS);
        } catch (Exception first) {
            android.util.Log.w("xems_ai", "brief retry after " + first);
            return http("POST", "/v1/ai/brief", body, AI_TIMEOUT_MS);
        }
    }

    static final int AI_TIMEOUT_MS = 30000;

    /** The voice's characters this month (the settings card): {"used":…, "limit":…}; null = no server / licence. */
    public static String ttsUsage(Context c) throws Exception {
        String token = XemsLicense.token();
        if (!serverConfigured() || token == null || token.length() == 0) {
            return null;
        }
        return http("POST", "/v1/tts", "{" + common(c) + ",\"token\":" + XemsLicenseToken.quote(token)
                + ",\"usage\":true}", TIMEOUT_MS);
    }

    /**
     * The coach's voice (1.1.559, ai/CloudVoice): POST /v1/tts with the licence → the open connection, its body raw
     * 24 kHz PCM as the server makes it. Null = no server or licence. firstMs: connect and each read at most.
     */
    public static HttpURLConnection openTts(Context c, String text, String voice, String rate, int firstMs)
            throws Exception {
        String token = XemsLicense.token();
        if (!serverConfigured() || token == null || token.length() == 0) {
            return null;
        }
        String base = XemsLicense.server();
        while (base.endsWith("/")) {
            base = base.substring(0, base.length() - 1);
        }
        String body = "{" + common(c) + ",\"token\":" + XemsLicenseToken.quote(token) + ",\"text\":"
                + XemsLicenseToken.quote(text) + ",\"voice\":" + XemsLicenseToken.quote(voice)
                + ",\"rate\":" + XemsLicenseToken.quote(rate) + "}";
        HttpURLConnection con = (HttpURLConnection) new URL(base + "/v1/tts").openConnection();
        con.setRequestMethod("POST");
        con.setConnectTimeout(firstMs);
        con.setReadTimeout(firstMs);
        con.setRequestProperty("User-Agent", "XEMS-Android");
        con.setRequestProperty("Content-Type", "application/json; charset=utf-8");
        con.setDoOutput(true);
        OutputStream o = con.getOutputStream();
        o.write(body.getBytes("UTF-8"));
        o.close();
        return con;
    }

    // ================================================================ client card

    /**
     * The client card on the server (POST /v1/card): returns its link. The same client always keeps
     * the same link; this call only refreshes its data. Call it off the main thread.
     */
    public static String postCard(Context c, String clientKey, String dataJson) throws Exception {
        return postCard(c, clientKey, dataJson, "");
    }

    /** {@code extraFields}: more top-level JSON fields, each starting with a comma (e.g. the lookup hashes). */
    public static String postCard(Context c, String clientKey, String dataJson, String extraFields) throws Exception {
        String token = XemsLicense.token();
        if (!serverConfigured() || token == null || token.length() == 0) {
            throw new IllegalStateException("no license server");
        }
        if (dataJson == null || !dataJson.trim().startsWith("{")) {
            throw new IllegalArgumentException("card data");
        }
        String body = "{" + common(c) + ",\"token\":" + XemsLicenseToken.quote(token)
                + ",\"client_key\":" + XemsLicenseToken.quote(clientKey)
                + ",\"data\":" + dataJson + (extraFields != null ? extraFields : "") + "}";
        Map<String, Object> r = XemsLicenseToken.parseFlat(http("POST", "/v1/card", body));
        Object url = r.get("url");
        if (Boolean.TRUE.equals(r.get("ok")) && url != null && String.valueOf(url).startsWith("https://")) {
            return String.valueOf(url);
        }
        throw new Exception("card: " + r.get("error"));
    }

    /**
     * The day's procedures (XemsUsageLog → POST /v1/usage): {@code rowsJson} a JSON array of entries. Call it off
     * the main thread. Returns the server's answer ({ok, stored, reporting}).
     */
    static Map<String, Object> postUsage(Context c, String rowsJson) throws Exception {
        String token = XemsLicense.token();
        if (!serverConfigured() || token == null || token.length() == 0) {
            throw new IllegalStateException("no license server");
        }
        String body = "{" + common(c) + ",\"token\":" + XemsLicenseToken.quote(token) + ",\"rows\":" + rowsJson + "}";
        return XemsLicenseToken.parseFlat(http("POST", "/v1/usage", body));
    }

    /**
     * One training for the client's analysis (POST /v1/session, kept in D1): {@code sumJson} is its summary,
     * {@code dataJson} the per-second record — sent gzip-compressed (base64), opened only in the client's
     * browser. Call it off the main thread.
     */
    public static void postSession(Context c, String clientKey, long id, String sumJson, String dataJson)
            throws Exception {
        String token = XemsLicense.token();
        if (!serverConfigured() || token == null || token.length() == 0) {
            throw new IllegalStateException("no license server");
        }
        if (sumJson == null || !sumJson.trim().startsWith("{") || dataJson == null || !dataJson.trim().startsWith("{")) {
            throw new IllegalArgumentException("session data");
        }
        java.io.ByteArrayOutputStream raw = new java.io.ByteArrayOutputStream(dataJson.length() / 6 + 64);
        java.util.zip.GZIPOutputStream gz = new java.util.zip.GZIPOutputStream(raw);
        gz.write(dataJson.getBytes("UTF-8"));
        gz.close();
        String z = android.util.Base64.encodeToString(raw.toByteArray(), android.util.Base64.NO_WRAP);
        String body = "{" + common(c) + ",\"token\":" + XemsLicenseToken.quote(token)
                + ",\"client_key\":" + XemsLicenseToken.quote(clientKey)
                + ",\"id\":" + id + ",\"sum\":" + sumJson + ",\"z\":\"" + z + "\"}";
        Map<String, Object> r = XemsLicenseToken.parseFlat(http("POST", "/v1/session", body));
        if (!Boolean.TRUE.equals(r.get("ok"))) {
            throw new Exception("session: " + r.get("error"));
        }
    }

    /**
     * The client's scale measurements (compact results, a JSON array of weigh-ins) → POST /v1/measures, filed
     * under the client's dossier id like the trainings; the client's card shows them.
     */
    public static void postMeasures(Context c, String clientKey, String itemsJson) throws Exception {
        String token = XemsLicense.token();
        if (!serverConfigured() || token == null || token.length() == 0) {
            throw new IllegalStateException("no license server");
        }
        if (itemsJson == null || !itemsJson.trim().startsWith("[")) {
            throw new IllegalArgumentException("measures");
        }
        String body = "{" + common(c) + ",\"token\":" + XemsLicenseToken.quote(token)
                + ",\"client_key\":" + XemsLicenseToken.quote(clientKey) + ",\"items\":" + itemsJson + "}";
        Map<String, Object> r = XemsLicenseToken.parseFlat(http("POST", "/v1/measures", body));
        if (!Boolean.TRUE.equals(r.get("ok"))) {
            throw new Exception("measures: " + r.get("error"));
        }
    }

    /** The detailed body analysis of the newest weigh-in (an HTML page, no script) → POST /v1/measures/report. */
    public static void postBodyReport(Context c, String clientKey, long t, String html) throws Exception {
        String token = XemsLicense.token();
        if (!serverConfigured() || token == null || token.length() == 0) {
            throw new IllegalStateException("no license server");
        }
        String body = "{" + common(c) + ",\"token\":" + XemsLicenseToken.quote(token)
                + ",\"client_key\":" + XemsLicenseToken.quote(clientKey) + ",\"t\":" + t
                + ",\"html\":" + XemsLicenseToken.quote(html) + "}";
        Map<String, Object> r = XemsLicenseToken.parseFlat(http("POST", "/v1/measures/report", body));
        if (!Boolean.TRUE.equals(r.get("ok"))) {
            throw new Exception("report: " + r.get("error"));
        }
    }

    /** A guest's weigh-in (no client): the page + the numbers → POST /v1/guest/report → the page's link (/g/<id>). */
    public static String postGuest(Context c, long t, String html, String dataJson) throws Exception {
        String token = XemsLicense.token();
        if (!serverConfigured() || token == null || token.length() == 0) {
            throw new IllegalStateException("no license server");
        }
        String body = "{" + common(c) + ",\"token\":" + XemsLicenseToken.quote(token) + ",\"t\":" + t
                + ",\"html\":" + XemsLicenseToken.quote(html) + ",\"data\":" + dataJson + "}";
        Map<String, Object> r = XemsLicenseToken.parseFlat(http("POST", "/v1/guest/report", body));
        Object u = r.get("url");
        if (!Boolean.TRUE.equals(r.get("ok")) || !(u instanceof String) || !((String) u).startsWith("https://")) {
            throw new Exception("guest: " + r.get("error"));
        }
        return (String) u;
    }

    // ================================================================ plumbing

    /** Fields every request carries (the server's input data). */
    static String common(Context c) {
        return "\"device_id\":" + XemsLicenseToken.quote(XemsLicense.deviceId())
                + ",\"device_model\":" + XemsLicenseToken.quote(Build.MANUFACTURER + " " + Build.MODEL)
                + ",\"android\":" + Build.VERSION.SDK_INT
                + ",\"app_version\":" + XemsLicenseToken.quote(appVersion(c))
                + ",\"app_code\":" + appCode(c)
                + ",\"lang\":" + XemsLicenseToken.quote(XemsLang.isBg() ? "bg" : "en")
                + ",\"setup\":" + XemsLicense.isSetupMode()
                + (XemsLicense.setupDoneUntold() ? ",\"setup_done\":true" : "")
                + ",\"ems_local\":" + pairedSuits(c);
    }

    /** Suits paired on this tablet in the admin setup (XemsLocalStore keeps them), as a JSON array. */
    static String pairedSuits(Context c) {
        StringBuilder b = new StringBuilder("[");
        try {
            String csv = c.getApplicationContext()
                    .getSharedPreferences("xems_local_store", Context.MODE_PRIVATE)
                    .getString("paired_macs", "");
            for (String m : csv.split(",")) {
                if (m.trim().length() > 0) {
                    if (b.length() > 1) {
                        b.append(',');
                    }
                    b.append(XemsLicenseToken.quote(m.trim()));
                }
            }
        } catch (Throwable ignored) {
        }
        return b.append(']').toString();
    }

    /** A GET to the XEMS server (the same base as the licence), body as text. */
    public static String get(String path) throws Exception {
        return http("GET", path, null);
    }

    static String http(String method, String path, String body) throws Exception {
        return http(method, path, body, TIMEOUT_MS);
    }

    static String http(String method, String path, String body, int timeoutMs) throws Exception {
        String base = XemsLicense.server();
        while (base.endsWith("/")) {
            base = base.substring(0, base.length() - 1);
        }
        HttpURLConnection con = (HttpURLConnection) new URL(base + path).openConnection();
        con.setRequestMethod(method);
        con.setConnectTimeout(Math.min(TIMEOUT_MS, timeoutMs));
        con.setReadTimeout(timeoutMs);
        con.setRequestProperty("Accept", "application/json");
        con.setRequestProperty("User-Agent", "XEMS-Android");
        if (body != null) {
            con.setDoOutput(true);
            con.setRequestProperty("Content-Type", "application/json; charset=utf-8");
            OutputStream o = con.getOutputStream();
            o.write(body.getBytes("UTF-8"));
            o.close();
        }
        int code = con.getResponseCode();
        InputStream in = code < 400 ? con.getInputStream() : con.getErrorStream();
        if (in == null) {
            throw new Exception("http " + code);
        }
        ByteArrayOutputStream b = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        int n;
        while ((n = in.read(buf)) > 0) {
            b.write(buf, 0, n);
        }
        in.close();
        return new String(b.toByteArray(), "UTF-8");
    }

    static int appCode(Context c) {
        try {
            PackageInfo pi = c.getPackageManager().getPackageInfo(c.getPackageName(), 0);
            return pi.versionCode;
        } catch (Throwable t) {
            return 0;
        }
    }

    static String appVersion(Context c) {
        try {
            PackageInfo pi = c.getPackageManager().getPackageInfo(c.getPackageName(), 0);
            return pi.versionName;
        } catch (Throwable t) {
            return "";
        }
    }

    static String hex(byte[] d) {
        StringBuilder b = new StringBuilder();
        for (byte x : d) {
            b.append(String.format("%02x", x & 0xFF));
        }
        return b.toString();
    }

    private static void post(final Done cb, final boolean ok, final String msg) {
        if (cb == null) {
            return;
        }
        main.post(new Runnable() {
            @Override
            public void run() {
                cb.done(ok, msg);
            }
        });
    }

    private static void postUpdate(final UpdateDone cb, final Update u, final String err) {
        if (cb == null) {
            return;
        }
        main.post(new Runnable() {
            @Override
            public void run() {
                cb.done(u, err);
            }
        });
    }
}
