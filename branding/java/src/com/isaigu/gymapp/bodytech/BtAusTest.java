package com.isaigu.gymapp.bodytech;

import android.app.Activity;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.isaigu.gymapp.widget.XemsUi;

/**
 * Aussie test on a bodytech suit for the face (owner, 2026-12-06 — docs/xems-bodytech.md, "Aussie face test"): the simplest feel test.
 * One channel at a time and never two: a tap on a channel runs only it (any other stops first), a tap again or ■ stops
 * it. The owner only raises the strength and changes the depth; the rest is fixed to the Australian current:
 * a kHz sine carrier (pulse = half its period) in bursts at 50 per second.
 * <ul>
 * <li><b>Depth</b> = the burst length, 1–10 ms (T2 of the suit's cycle, T4 = 20 ms − burst): more ms = more charge
 * per burst, the contraction reaches deeper. 2–4 ms the Australian current (Ward), 10 ms the Russian (1.1.641: the
 * owner felt 4 ms sine as a light superficial prickle).</li>
 * <li><b>Carrier</b> 500 Hz / 1 / 2.5 / 4 kHz (pulse 1000 / 500 / 200 / 125 µs) and 85 Hz = the plain impulse on the
 * same channel, to compare: if it contracts and the kHz bursts at the same strength do not, the suit is the limit.</li>
 * <li><b>Waveform</b> square (default, more charge) or sine.</li>
 * </ul>
 * Every start and every change of depth or carrier begins again from 0 and rises to the set strength over
 * {@link #RAMP_MS} — no jump on the face. Held like {@link BtTest}: renewed every {@link #TICK_MS}, the suit stops by
 * itself 1.5 s after the last renewal (the app gone, the link lost). Each run is written to a short log (channel,
 * carrier, depth, the highest strength) so the trials can be compared afterwards.
 */
public final class BtAusTest {
    static final int BURST_RATE = 50;
    static final int PERIOD_MS = 1000 / BURST_RATE;
    /** 85 = the plain impulse (85 Hz · 360 µs, no bursts) on the same channel, to compare. */
    static final int PLAIN = 85;
    static final int[] CARRIERS = {PLAIN, 500, 1000, 2500, 4000};
    /** Burst lengths, ms: 2–4 the Australian current, 10 the Russian (50 % of the 20 ms period). */
    static final int[] DEPTHS = {1, 2, 3, 4, 6, 8, 10};
    static final long RAMP_MS = 1500, TICK_MS = 200;
    static final int[] LEVELS = {1, 3, 5, 8, 12, 16, 20, 25, 30, 40, 60};
    static final String PREFS = "xems_bodytech", LOG = "aus_face_log";
    static final int LOG_MAX = 40;

    /** Recommended points: name, carrier Hz, depth ms, waveform. */
    static final String[] PRESET_NAMES = {"Сравнение · обикновен", "Aussie · комфорт", "⚡ Aussie · максимум", "Руски ток",
            "Дълбоко · 500 Hz", "Меко · 4 kHz"};
    static final int[][] PRESETS = {{PLAIN, 0, BtAus.SQUARE}, {1000, 2, BtAus.SINE}, {1000, 4, BtAus.SQUARE},
            {2500, 10, BtAus.SQUARE}, {500, 4, BtAus.SQUARE}, {4000, 4, BtAus.SQUARE}};

    final Activity a;
    final String mac;
    final XemsUi.Shell sh;
    final Handler handler = new Handler(Looper.getMainLooper());
    final SharedPreferences prefs;
    int carrier = 1000;
    int depth = 4;
    /** Square gives more charge than sine at the same strength (owner 1.1.640: sine 4 ms felt weak). */
    int wave = BtAus.SQUARE;
    int level = 1;
    /** The channel running now (0 = none). */
    int running;
    long rampFrom;
    int peak;
    Tick tick;
    TextView status;

    BtAusTest(Activity a, String mac) {
        this.a = a;
        this.mac = mac;
        XemsUi.init(a);
        prefs = a.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        sh = XemsUi.shell(a, "Aussie тест · лице", "Един канал наведнъж · сила и дълбочина", 1180);
        sh.dialog.setOnDismissListener(new Dismiss(this));
        TextView stop = XemsUi.button(a, "■  Стоп", XemsUi.SECONDARY);
        stop.setOnClickListener(new Stop(this));
        TextView done = XemsUi.button(a, "Готово", XemsUi.PRIMARY);
        done.setOnClickListener(new Close(this));
        sh.footer.addView(stop);
        sh.footer.addView(XemsUi.spacer(a));
        sh.footer.addView(done);
        render();
    }

    /** From Settings → Костюм bodytech. mac = null: the first connected bodytech suit. */
    public static void open(Activity a, String mac) {
        BtAusTest t = new BtAusTest(a, mac);
        t.sh.dialog.show();
        XemsUi.fitHeight(a, t.sh, 0.94f);
    }

    static int us(int carrier) {
        return carrier == PLAIN ? 360 : Math.min(BtTranslator.TEST_US_MAX, 500000 / carrier);
    }

    static String hz(int carrier) {
        return carrier >= 1000 ? (carrier % 1000 == 0 ? String.valueOf(carrier / 1000) : String.valueOf(carrier / 1000f)) + " kHz"
                : carrier + " Hz";
    }

    String waveName() {
        return wave == BtAus.SINE ? "синус" : "правоъгълен";
    }

    String params() {
        if (carrier == PLAIN) return "обикновен импулс 85 Hz · 360 µs · " + waveName();
        return hz(carrier) + " · пакет " + depth + " ms × " + BURST_RATE + "/s · " + us(carrier) + " µs " + waveName();
    }

    /**
     * Charge per second against the plain impulse (85 Hz · 360 µs), from the parameters only (the suit reports no
     * current): pulses per burst × width × bursts per second; a sine carries ≈ 0.64 of a square's.
     */
    double charge() {
        double plain = 85.0 * 360;
        double q = carrier == PLAIN ? plain : Math.max(1, depth * carrier / 1000.0) * us(carrier) * BURST_RATE;
        return q * (wave == BtAus.SINE ? 0.64 : 1.0) / plain;
    }

    // ---------------------------------------------------------------- the page (landscape: channels | controls)

    void render() {
        sh.body.removeAllViews();
        LinearLayout row = XemsUi.horizontal(a);
        row.setGravity(Gravity.TOP);

        // left: the eight channels — a tap runs that one only
        LinearLayout left = XemsUi.vertical(a);
        left.addView(XemsUi.label(a, "Канал — докосни, за да тръгне само той"));
        for (int r = 0; r < 4; r++) {
            LinearLayout pair = XemsUi.horizontal(a);
            for (int k = 0; k < 2; k++) {
                int ch = r * 2 + k + 1;
                boolean on = ch == running;
                TextView b = XemsUi.button(a, (on ? "■  " : "▶  ") + "C" + ch + " · " + BtSettings.name(ch),
                        on ? XemsUi.PRIMARY : XemsUi.SECONDARY);
                b.setOnClickListener(new Channel(this, ch));
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, XemsUi.dp(a, 64), 1f);
                if (k == 1) lp.leftMargin = XemsUi.dp(a, 10);
                pair.addView(b, lp);
            }
            left.addView(pair, XemsUi.matchWrap(a, r == 0 ? 8 : 10));
        }
        status = XemsUi.text(a, "", 15, XemsUi.TEXT, true);
        status.setPadding(0, XemsUi.dp(a, 14), 0, 0);
        left.addView(status);
        showStatus();
        row.addView(left, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        // right: strength (biggest), depth, carrier, the recommended presets
        LinearLayout right = XemsUi.vertical(a);
        LinearLayout two = XemsUi.horizontal(a);
        LinearLayout str = XemsUi.vertical(a);
        str.addView(XemsUi.label(a, "Сила"));
        str.addView(XemsUi.stepper(a, level + " %", null, 30, new Level(this)).view);
        two.addView(str, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        LinearLayout dep = XemsUi.vertical(a);
        dep.addView(XemsUi.label(a, "Дълбочина"));
        dep.addView(XemsUi.stepper(a, carrier == PLAIN ? "—" : depth + " ms", carrier == PLAIN ? "без пакети" : "пакет", 30,
                new Depth(this)).view);
        two.addView(dep, XemsUi.weight(1f, 12, a));
        right.addView(two);

        LinearLayout[] lh = new LinearLayout[1];
        android.widget.HorizontalScrollView ls = XemsUi.chipRow(a, lh);
        for (int v : LEVELS) {
            TextView c = XemsUi.chip(a, v + " %", v == level, XemsUi.ACCENT);
            c.setOnClickListener(new LevelPick(this, v));
            XemsUi.addChip(a, lh[0], c);
        }
        right.addView(ls, XemsUi.matchWrap(a, 8));

        right.addView(XemsUi.label(a, "Носеща честота"), XemsUi.matchWrap(a, 14));
        LinearLayout cr = XemsUi.horizontal(a);
        String[] cn = {"85 Hz\nобикновен", "500 Hz\nнай-дълбоко", "1 kHz\nAussie", "2,5 kHz\nруски", "4 kHz\nнай-меко"};
        for (int i = 0; i < CARRIERS.length; i++) {
            TextView c = XemsUi.chip(a, cn[i], CARRIERS[i] == carrier, XemsUi.ACCENT);
            c.setPadding(XemsUi.dp(a, 4), XemsUi.dp(a, 8), XemsUi.dp(a, 4), XemsUi.dp(a, 8));
            c.setOnClickListener(new Carrier(this, CARRIERS[i]));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            if (i > 0) lp.leftMargin = XemsUi.dp(a, 6);
            cr.addView(c, lp);
        }
        right.addView(cr, XemsUi.matchWrap(a, 6));

        right.addView(XemsUi.label(a, "Форма"), XemsUi.matchWrap(a, 14));
        LinearLayout wr = XemsUi.horizontal(a);
        String[] wn = {"Правоъгълен · повече заряд", "Синус · по-меко"};
        int[] wv = {BtAus.SQUARE, BtAus.SINE};
        for (int i = 0; i < 2; i++) {
            TextView c = XemsUi.chip(a, wn[i], wave == wv[i], XemsUi.ACCENT);
            c.setOnClickListener(new Wave(this, wv[i]));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            if (i > 0) lp.leftMargin = XemsUi.dp(a, 8);
            wr.addView(c, lp);
        }
        right.addView(wr, XemsUi.matchWrap(a, 6));
        TextView q = XemsUi.text(a, String.format(java.util.Locale.US, "Заряд ≈ ×%.1f спрямо обикновения импулс (по параметрите)",
                charge()), 13, XemsUi.TEXT, true);
        q.setPadding(0, XemsUi.dp(a, 8), 0, 0);
        right.addView(q);

        right.addView(XemsUi.label(a, "Препоръчани"), XemsUi.matchWrap(a, 14));
        for (int r = 0; r < 3; r++) {
            LinearLayout pr = XemsUi.horizontal(a);
            for (int k = 0; k < 2; k++) {
                int i = r * 2 + k;
                boolean sel = PRESETS[i][0] == carrier && (carrier == PLAIN || PRESETS[i][1] == depth) && PRESETS[i][2] == wave;
                TextView c = XemsUi.chip(a, PRESET_NAMES[i] + "\n" + hz(PRESETS[i][0])
                                + (PRESETS[i][0] == PLAIN ? " · 360 µs" : " · " + PRESETS[i][1] + " ms"),
                        sel, XemsUi.GO_TEXT);
                c.setOnClickListener(new Preset(this, i));
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                if (k > 0) lp.leftMargin = XemsUi.dp(a, 8);
                pr.addView(c, lp);
            }
            right.addView(pr, XemsUi.matchWrap(a, r == 0 ? 6 : 8));
        }
        TextView why = XemsUi.text(a, "Дълбочина = дължина на пакета: повече ms — повече заряд, по-дълбоко съкращение "
                + "(2–4 ms австралийски, 10 ms руски). Боцкане без съкращение = лош контакт: сух метал допира кожата в "
                + "няколко точки и токът се събира в тях — навлажни кожата или тънък слой гел. „Сравнение“ пуска "
                + "обикновения импулс на същия канал: ако той свива, а Aussie при същата сила не — границата е в костюма. "
                + "При смяна силата тръгва пак от 0 и се качва за 1,5 s.",
                12, XemsUi.HINT, false);
        why.setPadding(0, XemsUi.dp(a, 10), 0, 0);
        right.addView(why);
        row.addView(right, XemsUi.weight(1.1f, 24, a));
        sh.body.addView(row, XemsUi.matchWrap(a, 0));

        String log = prefs.getString(LOG, "");
        if (log.length() > 0) {
            sh.body.addView(XemsUi.label(a, "Проби (последната отгоре)"), XemsUi.matchWrap(a, 16));
            TextView l = XemsUi.text(a, log, 13, XemsUi.MUTED, false);
            l.setTypeface(android.graphics.Typeface.MONOSPACE);
            sh.body.addView(l, XemsUi.matchWrap(a, 4));
        }
    }

    void showStatus() {
        if (status == null) return;
        if (running == 0) {
            status.setText("Нищо не работи · " + params());
            status.setTextColor(XemsUi.MUTED);
        } else {
            status.setText("C" + running + " · " + BtSettings.name(running) + " — " + shown() + " %  ·  " + params());
            status.setTextColor(XemsUi.GO_TEXT);
        }
    }

    /** The strength sent now: the set one, reached over RAMP_MS after a start or a change. */
    int shown() {
        long t = SystemClock.elapsedRealtime() - rampFrom;
        if (t >= RAMP_MS) return level;
        return Math.max(1, Math.round(level * (t / (float) RAMP_MS)));
    }

    // ---------------------------------------------------------------- running

    void start(int ch) {
        if (running != 0) stop();
        running = ch;
        peak = 0;
        rampFrom = SystemClock.elapsedRealtime();
        tick = new Tick(this);
        tick.run();
        render();
    }

    void stop() {
        if (tick != null) {
            tick.live = false;
            handler.removeCallbacks(tick);
            tick = null;
        }
        if (running != 0) {
            BtBridge.test(mac, 0, 0, 0, 0, -1, 0, 0, 1, false);
            note();
        }
        running = 0;
    }

    /** Carrier or depth changed while running: from 0 again (more charge per burst must not jump on the face). */
    void changed() {
        if (running != 0) rampFrom = SystemClock.elapsedRealtime();
        render();
    }

    /** "C3 ARM  1 kHz · 2 ms · до 14 %" at the top of the log. */
    void note() {
        if (peak <= 0) return;
        String line = "C" + running + " " + BtSettings.name(running) + "  " + hz(carrier)
                + (carrier == PLAIN ? "" : " · " + depth + " ms") + " · " + waveName() + " · до " + peak + " %";
        String old = prefs.getString(LOG, "");
        String[] rows = old.length() == 0 ? new String[0] : old.split("\n");
        StringBuilder sb = new StringBuilder(line);
        for (int i = 0; i < rows.length && i < LOG_MAX - 1; i++) {
            sb.append('\n').append(rows[i]);
        }
        prefs.edit().putString(LOG, sb.toString()).apply();
    }

    /** Renew the running channel (only it) every TICK_MS; the burst = depth ms of every 20 ms. */
    static final class Tick implements Runnable {
        final BtAusTest t;
        boolean live = true;

        Tick(BtAusTest t) {
            this.t = t;
        }

        @Override
        public void run() {
            if (!live || t.running == 0) return;
            int pct = t.shown();
            boolean plain = t.carrier == PLAIN;
            String r = BtBridge.test(t.mac, t.running, pct, t.carrier, us(t.carrier), t.wave,
                    plain ? 0 : t.depth, plain ? 0 : PERIOD_MS - t.depth, 1, true);
            if ("ok".equals(r)) {
                t.peak = Math.max(t.peak, pct);
                t.showStatus();
                t.handler.postDelayed(this, TICK_MS);
            } else {
                live = false;
                t.running = 0;
                t.render();
                t.status.setText("no_suit".equals(r)
                        ? "Няма свързан bodytech костюм — свържи го от екрана Тренировка"
                        : "Тренировка върви на костюма — спри я, за да тестваш");
                t.status.setTextColor(XemsUi.AMBER);
            }
        }
    }

    // ---------------------------------------------------------------- taps (named classes: dx-safe)

    static final class Channel implements View.OnClickListener {
        final BtAusTest t;
        final int ch;

        Channel(BtAusTest t, int ch) {
            this.t = t;
            this.ch = ch;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            if (t.running == ch) {
                t.stop();
                t.render();
            } else {
                t.start(ch);
            }
        }
    }

    static final class Level implements XemsUi.OnStep {
        final BtAusTest t;

        Level(BtAusTest t) {
            this.t = t;
        }

        @Override
        public void onStep(int dir) {
            int step = t.level < 10 ? 1 : (t.level < 40 ? 2 : 5);
            if (dir < 0 && t.level > 1) step = Math.min(step, t.level - 1);
            t.level = Math.max(1, Math.min(BtTranslator.MAX_PCT, t.level + dir * step));
            t.render();
        }
    }

    static final class LevelPick implements View.OnClickListener {
        final BtAusTest t;
        final int v;

        LevelPick(BtAusTest t, int v) {
            this.t = t;
            this.v = v;
        }

        @Override
        public void onClick(View view) {
            XemsUi.haptic(view);
            if (v > t.level && t.running != 0) t.rampFrom = SystemClock.elapsedRealtime() - RAMP_MS * t.level / v;
            t.level = v;
            t.render();
        }
    }

    static final class Depth implements XemsUi.OnStep {
        final BtAusTest t;

        Depth(BtAusTest t) {
            this.t = t;
        }

        @Override
        public void onStep(int dir) {
            if (t.carrier == PLAIN) return;
            int i = 0;
            while (i < DEPTHS.length - 1 && DEPTHS[i] < t.depth) i++;
            int d = DEPTHS[Math.max(0, Math.min(DEPTHS.length - 1, i + dir))];
            if (d == t.depth) return;
            t.depth = d;
            t.changed();
        }
    }

    static final class Carrier implements View.OnClickListener {
        final BtAusTest t;
        final int hz;

        Carrier(BtAusTest t, int hz) {
            this.t = t;
            this.hz = hz;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            if (hz == t.carrier) return;
            t.carrier = hz;
            t.changed();
        }
    }

    static final class Wave implements View.OnClickListener {
        final BtAusTest t;
        final int w;

        Wave(BtAusTest t, int w) {
            this.t = t;
            this.w = w;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            if (w == t.wave) return;
            t.wave = w;
            t.changed();
        }
    }

    static final class Preset implements View.OnClickListener {
        final BtAusTest t;
        final int i;

        Preset(BtAusTest t, int i) {
            this.t = t;
            this.i = i;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            t.carrier = PRESETS[i][0];
            if (PRESETS[i][1] > 0) t.depth = PRESETS[i][1];
            t.wave = PRESETS[i][2];
            t.changed();
        }
    }

    static final class Stop implements View.OnClickListener {
        final BtAusTest t;

        Stop(BtAusTest t) {
            this.t = t;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            t.stop();
            t.render();
        }
    }

    static final class Close implements View.OnClickListener {
        final BtAusTest t;

        Close(BtAusTest t) {
            this.t = t;
        }

        @Override
        public void onClick(View v) {
            t.sh.dialog.dismiss();
        }
    }

    static final class Dismiss implements DialogInterface.OnDismissListener {
        final BtAusTest t;

        Dismiss(BtAusTest t) {
            this.t = t;
        }

        @Override
        public void onDismiss(DialogInterface d) {
            t.stop();
        }
    }
}
