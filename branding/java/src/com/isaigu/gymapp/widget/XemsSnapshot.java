package com.isaigu.gymapp.widget;

import android.app.Activity;
import android.app.AlarmManager;
import android.app.AlertDialog;
import android.app.PendingIntent;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Base64;
import android.widget.Toast;

import com.isaigu.gymapp.mgr.DataMgr;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.security.MessageDigest;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;

/**
 * The whole tablet on the server (owner, 1.1.685 — docs/xems-tablet-transfer.md): clients, their history, programs,
 * Deep Wave, plans, settings, photos — everything the app keeps — as one zip under the licence. A tablet uploads it
 * by itself after a license refresh when something changed (at most every {@link #AUTO_MS}), or on «Качи копие
 * сега». A new tablet of the same studio (the same licence key) takes it over in its setup: Settings → «Таблет и
 * данни» → «Вземи всичко от друг таблет на студиото».
 * <p>Not carried: the tablet's own identity and role (licence, device id, Deep Wave mode), its accounting
 * (xems_usage — every procedure belongs to the tablet that ran it) and caches / diagnostics.
 */
public final class XemsSnapshot {
    static final String PREFS = "xems_snapshot";
    static final long AUTO_MS = 6L * 3600L * 1000L;
    static final int PART = 800000;                       // bytes of zip per request (≈ 1.07 MB base64)
    static final long MAX_ZIP = 60L * 1024L * 1024L;
    /** shared_prefs files that stay this tablet's own. */
    static final String[] OWN_PREFS = {"xems_license", "xems_deepwave_mode", PREFS, "xems_usage"};
    /** files/ entries that stay (caches, diagnostics, the accounting log). */
    static final String[] OWN_FILES = {"voice", "diag-logs", "xems_usage.json", "xems_snapshot.zip", "xems_restore"};

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static volatile boolean busy;

    private XemsSnapshot() {}

    // ------------------------------------------------------------------ what is carried

    static File dataDir(Context c) {
        return new File(c.getApplicationInfo().dataDir);
    }

    static boolean ownPref(String file) {
        String n = file.endsWith(".xml") ? file.substring(0, file.length() - 4) : file;
        for (String o : OWN_PREFS) if (o.equals(n)) return true;
        String l = n.toLowerCase(Locale.ROOT);
        return l.startsWith("webview") || l.contains("firebase") || l.startsWith("com.google");
    }

    static boolean ownFile(String top) {
        for (String o : OWN_FILES) if (o.equals(top)) return true;
        return false;
    }

    /** Every carried file with its name in the zip ("p/x.xml" for shared_prefs, "f/a/b" for files). */
    static List<Object[]> carried(Context c) {
        List<Object[]> out = new ArrayList<Object[]>();
        File[] ps = new File(dataDir(c), "shared_prefs").listFiles();
        for (int i = 0; ps != null && i < ps.length; i++) {
            if (ps[i].isFile() && ps[i].getName().endsWith(".xml") && !ownPref(ps[i].getName())) {
                out.add(new Object[]{"p/" + ps[i].getName(), ps[i]});
            }
        }
        File[] fs = c.getFilesDir().listFiles();
        for (int i = 0; fs != null && i < fs.length; i++) {
            if (!ownFile(fs[i].getName())) walk(fs[i], "f/" + fs[i].getName(), out);
        }
        return out;
    }

    private static void walk(File f, String name, List<Object[]> out) {
        if (f.isDirectory()) {
            File[] k = f.listFiles();
            for (int i = 0; k != null && i < k.length; i++) walk(k[i], name + "/" + k[i].getName(), out);
        } else if (f.isFile()) {
            out.add(new Object[]{name, f});
        }
    }

    /** Changes when any carried file changes. */
    static String fingerprint(List<Object[]> files) {
        long h = 1125899906842597L;
        for (Object[] o : files) {
            File f = (File) o[1];
            h = 31 * h + ((String) o[0]).hashCode();
            h = 31 * h + f.length();
            h = 31 * h + f.lastModified();
        }
        return Long.toHexString(h) + ":" + files.size();
    }

    static int clientCount() {
        try {
            List<?> us = DataMgr.getInstance().trainUsers;
            int n = 0;
            for (int i = 0; us != null && i < us.size(); i++) {
                Object u = us.get(i);
                if (u instanceof com.isaigu.gymapp.bean.TrainUser && ((com.isaigu.gymapp.bean.TrainUser) u).id >= 0) n++;
            }
            return n;
        } catch (Throwable t) {
            return 0;
        }
    }

    static SharedPreferences prefs(Context c) {
        return c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    /** "12.12, 18:40 · 143 клиента" or "" (never uploaded). */
    public static String lastLine(Context c) {
        long t = prefs(c).getLong("t", 0);
        if (t <= 0) return "";
        return new SimpleDateFormat("dd.MM, HH:mm", Locale.ROOT).format(new Date(t)) + " · "
                + prefs(c).getInt("n", 0) + " клиента";
    }

    // ------------------------------------------------------------------ upload

    /** After a license refresh (any thread, by reflection from XemsLicenseClient): upload when it is time. */
    public static void auto(Context c) {
        try {
            Context app = c.getApplicationContext();
            if (busy || XemsLicense.token() == null || XemsLicense.token().length() == 0) return;
            if (System.currentTimeMillis() - prefs(app).getLong("try", 0) < AUTO_MS) return;
            if (clientCount() == 0) return;                // an empty (new) tablet offers nothing
            busy = true;
            new Thread(new Upload(app, false, null), "xems-snapshot").start();
        } catch (Throwable t) {
            busy = false;
        }
    }

    /** «Качи копие сега». */
    public static void now(Activity a, Runnable done) {
        if (busy) {
            Toast.makeText(a, "Копието се качва в момента…", Toast.LENGTH_SHORT).show();
            return;
        }
        busy = true;
        Toast.makeText(a, "Качвам копие на всичко на сървъра…", Toast.LENGTH_SHORT).show();
        new Thread(new Upload(a.getApplicationContext(), true, new Done(a, done)), "xems-snapshot").start();
    }

    static final class Done implements Runnable {
        final Activity a;
        final Runnable then;
        String msg;

        Done(Activity a, Runnable then) {
            this.a = a;
            this.then = then;
        }

        @Override
        public void run() {
            try {
                Toast.makeText(a, msg, Toast.LENGTH_LONG).show();
                if (then != null) then.run();
            } catch (Throwable ignored) {
            }
        }
    }

    static final class Upload implements Runnable {
        final Context c;
        final boolean force;
        final Done done;

        Upload(Context c, boolean force, Done done) {
            this.c = c;
            this.force = force;
            this.done = done;
        }

        @Override
        public void run() {
            String msg;
            try {
                msg = upload(c, force);
            } catch (Throwable t) {
                android.util.Log.w("xems_snapshot", "upload", t);
                msg = "Копието не е качено: " + t.getMessage();
            } finally {
                busy = false;
            }
            if (done != null) {
                done.msg = msg;
                MAIN.post(done);
            }
        }
    }

    static String upload(Context c, boolean force) throws Exception {
        SharedPreferences p = prefs(c);
        p.edit().putLong("try", System.currentTimeMillis()).apply();
        List<Object[]> files = carried(c);
        String fp = fingerprint(files);
        if (!force && fp.equals(p.getString("fp", ""))) return "Няма промени от последното копие.";
        File zip = new File(c.getFilesDir(), "xems_snapshot.zip");
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            ZipOutputStream z = new ZipOutputStream(new FileOutputStream(zip));
            byte[] buf = new byte[65536];
            try {
                for (Object[] o : files) {
                    File f = (File) o[1];
                    InputStream in;
                    try {
                        in = new FileInputStream(f);
                    } catch (Throwable gone) {
                        continue;                          // removed while we read
                    }
                    try {
                        z.putNextEntry(new ZipEntry((String) o[0]));
                        int n;
                        while ((n = in.read(buf)) > 0) z.write(buf, 0, n);
                        z.closeEntry();
                    } finally {
                        in.close();
                    }
                }
            } finally {
                z.close();
            }
            long size = zip.length();
            if (size > MAX_ZIP) return "Копието е твърде голямо (" + (size >> 20) + " MB).";
            byte[] all = readAll(zip);
            md.update(all);
            String sha = hex(md.digest());
            int parts = (int) ((all.length + PART - 1) / PART);
            String token = XemsLicense.token();
            int clients = clientCount();
            for (int i = 0; i < parts; i++) {
                int from = i * PART, len = Math.min(PART, all.length - from);
                String body = "{" + XemsLicenseClient.common(c) + ",\"token\":" + XemsLicenseToken.quote(token)
                        + ",\"part\":" + i + ",\"parts\":" + parts + ",\"sha\":\"" + sha + "\",\"clients\":" + clients
                        + ",\"data\":\"" + Base64.encodeToString(all, from, len, Base64.NO_WRAP) + "\"}";
                JSONObject r = new JSONObject(XemsLicenseClient.http("POST", "/v1/snapshot/put", body, 60000));
                if (!r.optBoolean("ok")) return "Копието не е качено: " + r.optString("message", r.optString("error"));
            }
            p.edit().putString("fp", fp).putLong("t", System.currentTimeMillis()).putInt("n", clients).apply();
            return "Копието е на сървъра: " + clients + " клиента, " + Math.max(1, size >> 20) + " MB.";
        } finally {
            zip.delete();
        }
    }

    // ------------------------------------------------------------------ take over

    /** «Вземи всичко от друг таблет на студиото»: the licence's copies, newest first → one tap → confirm. */
    public static void pick(Activity a) {
        Toast.makeText(a, "Търся копията на студиото…", Toast.LENGTH_SHORT).show();
        new Thread(new ListRun(a), "xems-snapshot").start();
    }

    static final class ListRun implements Runnable {
        final Activity a;

        ListRun(Activity a) {
            this.a = a;
        }

        @Override
        public void run() {
            ShowList s = new ShowList(a);
            try {
                String body = "{" + XemsLicenseClient.common(a) + ",\"token\":" + XemsLicenseToken.quote(XemsLicense.token()) + "}";
                JSONObject r = new JSONObject(XemsLicenseClient.http("POST", "/v1/snapshot/list", body, 30000));
                if (!r.optBoolean("ok")) {
                    s.error = r.optString("message", "сървърът отказа");
                } else {
                    JSONArray items = r.optJSONArray("items");
                    for (int i = 0; items != null && i < items.length(); i++) {
                        JSONObject o = items.getJSONObject(i);
                        if (!o.optBoolean("mine")) s.items.add(o);
                    }
                }
            } catch (Throwable t) {
                s.error = "няма връзка със сървъра";
            }
            MAIN.post(s);
        }
    }

    static final class ShowList implements Runnable {
        final Activity a;
        final List<JSONObject> items = new ArrayList<JSONObject>();
        String error;

        ShowList(Activity a) {
            this.a = a;
        }

        @Override
        public void run() {
            try {
                if (error != null || items.isEmpty()) {
                    new AlertDialog.Builder(a).setTitle("Няма копие")
                            .setMessage(error != null ? "Не стана: " + error + "."
                                    : "Никой друг таблет с този лиценз не е качил копие. На стария таблет: Настройки → "
                                    + "«Таблет и данни» → «Качи копие сега» (или изчакай — качва се сам).")
                            .setPositiveButton("Добре", null).show();
                    return;
                }
                String[] rows = new String[items.size()];
                SimpleDateFormat df = new SimpleDateFormat("dd.MM.yyyy, HH:mm", Locale.ROOT);
                for (int i = 0; i < rows.length; i++) {
                    JSONObject o = items.get(i);
                    String model = o.optString("model", "");
                    rows[i] = (model.length() > 0 ? model : "Таблет " + o.optString("device")) + "\n"
                            + o.optInt("clients") + " клиента · " + df.format(new Date(o.optLong("created_at") * 1000L))
                            + " · " + Math.max(1, o.optLong("size") >> 20) + " MB";
                }
                new AlertDialog.Builder(a).setTitle("От кой таблет?")
                        .setItems(rows, new Chosen(a, items))
                        .setNegativeButton("Отказ", null).show();
            } catch (Throwable t) {
                android.util.Log.w("xems_snapshot", "list", t);
            }
        }
    }

    static final class Chosen implements DialogInterface.OnClickListener {
        final Activity a;
        final List<JSONObject> items;

        Chosen(Activity a, List<JSONObject> items) {
            this.a = a;
            this.items = items;
        }

        @Override
        public void onClick(DialogInterface d, int which) {
            JSONObject o = items.get(which);
            new AlertDialog.Builder(a).setTitle("Да взема ли всичко?")
                    .setMessage("Клиентите (" + o.optInt("clients") + "), историята, програмите и настройките от този "
                            + "таблет заменят всичко на този. Приложението ще се отвори наново.")
                    .setPositiveButton("Вземи", new Take(a, o.optString("device")))
                    .setNegativeButton("Отказ", null).show();
        }
    }

    static final class Take implements DialogInterface.OnClickListener, Runnable {
        final Activity a;
        final String from;

        Take(Activity a, String from) {
            this.a = a;
            this.from = from;
        }

        @Override
        public void onClick(DialogInterface d, int which) {
            Toast.makeText(a, "Тегля всичко… остави таблета включен.", Toast.LENGTH_LONG).show();
            new Thread(this, "xems-snapshot").start();
        }

        @Override
        public void run() {
            Applied res = new Applied(a);
            try {
                res.tmp = download(a, from);
            } catch (Throwable t) {
                android.util.Log.w("xems_snapshot", "take", t);
                res.error = t.getMessage();
            }
            MAIN.post(res);
        }
    }

    /** All parts, checked, unpacked into files/xems_restore (nothing of the tablet touched yet). */
    static File download(Context c, String from) throws Exception {
        String head = "{" + XemsLicenseClient.common(c) + ",\"token\":" + XemsLicenseToken.quote(XemsLicense.token())
                + ",\"from\":" + XemsLicenseToken.quote(from) + ",\"part\":";
        File zip = new File(c.getFilesDir(), "xems_snapshot.zip");
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        String sha = null;
        OutputStream out = new FileOutputStream(zip);
        try {
            int parts = 1;
            for (int i = 0; i < parts; i++) {
                JSONObject r = new JSONObject(XemsLicenseClient.http("POST", "/v1/snapshot/get", head + i + "}", 60000));
                if (!r.optBoolean("ok")) throw new Exception(r.optString("message", "сървърът отказа"));
                parts = r.getInt("parts");
                sha = r.getString("sha");
                byte[] b = Base64.decode(r.getString("data"), Base64.NO_WRAP);
                md.update(b);
                out.write(b);
            }
        } finally {
            out.close();
        }
        if (sha == null || !sha.equals(hex(md.digest()))) {
            zip.delete();
            throw new Exception("копието пристигна повредено — опитай пак");
        }
        File tmp = new File(c.getFilesDir(), "xems_restore");
        deleteTree(tmp);
        tmp.mkdirs();
        ZipInputStream z = new ZipInputStream(new FileInputStream(zip));
        byte[] buf = new byte[65536];
        try {
            ZipEntry e;
            String root = tmp.getCanonicalPath() + File.separator;
            while ((e = z.getNextEntry()) != null) {
                if (e.isDirectory()) continue;
                File f = new File(tmp, e.getName());
                if (!f.getCanonicalPath().startsWith(root)) continue;          // no way out of the folder
                f.getParentFile().mkdirs();
                OutputStream o = new FileOutputStream(f);
                try {
                    int n;
                    while ((n = z.read(buf)) > 0) o.write(buf, 0, n);
                } finally {
                    o.close();
                }
            }
        } finally {
            z.close();
            zip.delete();
        }
        return tmp;
    }

    static final class Applied implements Runnable {
        final Activity a;
        File tmp;
        String error;

        Applied(Activity a) {
            this.a = a;
        }

        @Override
        public void run() {
            if (tmp == null) {
                new AlertDialog.Builder(a).setTitle("Не стана")
                        .setMessage("Копието не е взето: " + error + ". Нищо на този таблет не е променено.")
                        .setPositiveButton("Добре", null).show();
                return;
            }
            try {
                apply(a, tmp);
            } catch (Throwable t) {
                android.util.Log.e("xems_snapshot", "apply", t);
            }
            restart(a);
        }
    }

    /** The tablet's carried data out, the copy's in (then the process ends: nothing in memory writes it back). */
    static void apply(Context c, File tmp) throws Exception {
        File prefsDir = new File(dataDir(c), "shared_prefs");
        File[] ps = prefsDir.listFiles();
        for (int i = 0; ps != null && i < ps.length; i++) {
            if (ps[i].isFile() && !ownPref(ps[i].getName())) ps[i].delete();
        }
        File[] fs = c.getFilesDir().listFiles();
        for (int i = 0; fs != null && i < fs.length; i++) {
            if (!ownFile(fs[i].getName())) deleteTree(fs[i]);
        }
        File[] np = new File(tmp, "p").listFiles();
        for (int i = 0; np != null && i < np.length; i++) {
            if (!ownPref(np[i].getName())) move(np[i], new File(prefsDir, np[i].getName()));
        }
        File[] nf = new File(tmp, "f").listFiles();
        for (int i = 0; nf != null && i < nf.length; i++) {
            if (!ownFile(nf[i].getName())) move(nf[i], new File(c.getFilesDir(), nf[i].getName()));
        }
        deleteTree(tmp);
        prefs(c).edit().putString("fp", "").putLong("try", System.currentTimeMillis()).commit();
    }

    static void restart(Activity a) {
        try {
            Intent i = a.getPackageManager().getLaunchIntentForPackage(a.getPackageName());
            if (i != null) {
                i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK);
                int fl = PendingIntent.FLAG_CANCEL_CURRENT | (Build.VERSION.SDK_INT >= 23 ? 0x04000000 : 0);
                PendingIntent pi = PendingIntent.getActivity(a, 7301, i, fl);
                AlarmManager am = (AlarmManager) a.getSystemService(Context.ALARM_SERVICE);
                if (am != null) am.set(AlarmManager.RTC, System.currentTimeMillis() + 700L, pi);
            }
        } catch (Throwable ignored) {
        }
        try {
            Toast.makeText(a, "Готово. Ако приложението не се отвори само — отвори го.", Toast.LENGTH_LONG).show();
            a.finishAffinity();
        } catch (Throwable ignored) {
        }
        android.os.Process.killProcess(android.os.Process.myPid());
        System.exit(0);
    }

    // ------------------------------------------------------------------ helpers

    static void move(File from, File to) throws Exception {
        deleteTree(to);
        if (to.getParentFile() != null) to.getParentFile().mkdirs();
        if (from.renameTo(to)) return;
        if (from.isDirectory()) {
            to.mkdirs();
            File[] k = from.listFiles();
            for (int i = 0; k != null && i < k.length; i++) move(k[i], new File(to, k[i].getName()));
            return;
        }
        InputStream in = new FileInputStream(from);
        OutputStream out = new FileOutputStream(to);
        try {
            byte[] buf = new byte[65536];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
        } finally {
            in.close();
            out.close();
        }
    }

    static void deleteTree(File f) {
        if (f == null || !f.exists()) return;
        File[] k = f.listFiles();
        for (int i = 0; k != null && i < k.length; i++) deleteTree(k[i]);
        f.delete();
    }

    static byte[] readAll(File f) throws Exception {
        byte[] b = new byte[(int) f.length()];
        InputStream in = new FileInputStream(f);
        try {
            int off = 0, n;
            while (off < b.length && (n = in.read(b, off, b.length - off)) > 0) off += n;
        } finally {
            in.close();
        }
        return b;
    }

    static String hex(byte[] d) {
        StringBuilder sb = new StringBuilder();
        for (byte x : d) sb.append(String.format(Locale.ROOT, "%02x", x));
        return sb.toString();
    }
}
