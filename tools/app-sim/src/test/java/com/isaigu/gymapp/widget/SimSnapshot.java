package com.isaigu.gymapp.widget;

import android.app.Activity;
import android.content.Context;

import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpHandler;
import com.sun.net.httpserver.HttpServer;

import org.json.JSONObject;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.InetSocketAddress;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.List;

import sim.App;
import sim.Ui;

/** The whole tablet to the server and back (XemsSnapshot) against a stand-in of /v1/snapshot/*. */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 30, qualifiers = "w1280dp-h800dp-land-mdpi", instrumentedPackages = {"com.isaigu"})
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class SimSnapshot {
    static final List<String> PARTS = new ArrayList<String>();
    static String sha = "";

    static final class Api implements HttpHandler {
        @Override
        public void handle(HttpExchange x) {
            try {
                InputStream in = x.getRequestBody();
                ByteArrayOutputStream b = new ByteArrayOutputStream();
                byte[] buf = new byte[65536];
                int n;
                while ((n = in.read(buf)) > 0) b.write(buf, 0, n);
                JSONObject q = new JSONObject(new String(b.toByteArray(), StandardCharsets.UTF_8));
                String path = x.getRequestURI().getPath();
                JSONObject r = new JSONObject().put("ok", true);
                if (path.endsWith("/put")) {
                    if (q.getInt("part") == 0) PARTS.clear();
                    PARTS.add(q.getString("data"));
                    sha = q.getString("sha");
                    r.put("done", PARTS.size() == q.getInt("parts"));
                } else if (path.endsWith("/get")) {
                    r.put("parts", PARTS.size()).put("sha", sha).put("data", PARTS.get(q.getInt("part")));
                }
                byte[] out = r.toString().getBytes(StandardCharsets.UTF_8);
                x.getResponseHeaders().add("Content-Type", "application/json");
                x.sendResponseHeaders(200, out.length);
                OutputStream o = x.getResponseBody();
                o.write(out);
                o.close();
            } catch (Throwable t) {
                t.printStackTrace();
            }
        }
    }

    static String read(File f) throws Exception {
        return f.exists() ? new String(Files.readAllBytes(f.toPath()), StandardCharsets.UTF_8) : "(none)";
    }

    @Test
    public void roundTrip() throws Exception {
        Context c = RuntimeEnvironment.getApplication();
        Activity a = App.launch();
        Ui.real(1500);
        HttpServer srv = HttpServer.create(new InetSocketAddress("127.0.0.1", 0), 0);
        srv.createContext("/v1/snapshot/", new Api());
        srv.start();
        c.getSharedPreferences("xems_license", Context.MODE_PRIVATE).edit()
                .putString("server", "http://127.0.0.1:" + srv.getAddress().getPort()).putString("token", "t.t").commit();
        c.getSharedPreferences("xems_user_profiles", Context.MODE_PRIVATE).edit().putString("marker", "OLD-TABLET").commit();
        c.getSharedPreferences("xems_usage", Context.MODE_PRIVATE).edit().putString("marker", "usage-1").commit();
        File sess = new File(c.getFilesDir(), "xems_sessions/s1.json");
        sess.getParentFile().mkdirs();
        FileOutputStream fo = new FileOutputStream(sess);
        fo.write("{\"session\":1}".getBytes(StandardCharsets.UTF_8));
        fo.close();
        File diag = new File(c.getFilesDir(), "diag-logs/x.log");
        diag.getParentFile().mkdirs();
        new FileOutputStream(diag).close();

        System.out.println("SIM carried=" + XemsSnapshot.carried(c).size());
        System.out.println("SIM upload: " + XemsSnapshot.upload(c, true) + " parts=" + PARTS.size());
        System.out.println("SIM again: " + XemsSnapshot.upload(c, false));

        // the "new tablet": other data, then the copy over it
        c.getSharedPreferences("xems_user_profiles", Context.MODE_PRIVATE).edit().putString("marker", "NEW-TABLET").commit();
        c.getSharedPreferences("xems_usage", Context.MODE_PRIVATE).edit().putString("marker", "usage-2").commit();
        sess.delete();
        File extra = new File(c.getFilesDir(), "only-new.txt");
        new FileOutputStream(extra).close();
        File tmp = XemsSnapshot.download(c, "AAAA");
        XemsSnapshot.apply(c, tmp);
        File prefs = new File(XemsSnapshot.dataDir(c), "shared_prefs");
        System.out.println("SIM profiles has OLD=" + read(new File(prefs, "xems_user_profiles.xml")).contains("OLD-TABLET"));
        System.out.println("SIM usage stays=" + read(new File(prefs, "xems_usage.xml")).contains("usage-2"));
        System.out.println("SIM licence stays=" + read(new File(prefs, "xems_license.xml")).contains("t.t"));
        System.out.println("SIM session back=" + read(sess));
        System.out.println("SIM new-only gone=" + !extra.exists() + " diag kept=" + diag.exists()
                + " tmp gone=" + !tmp.exists());
        srv.stop(0);
    }
}
