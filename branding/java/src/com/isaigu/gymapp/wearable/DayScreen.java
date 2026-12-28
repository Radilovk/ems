package com.isaigu.gymapp.wearable;

import android.app.Activity;
import android.content.Context;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.isaigu.gymapp.ai.OutputOwner;
import com.isaigu.gymapp.bean.TrainUser;
import com.isaigu.gymapp.train.model.TrainItem;
import com.isaigu.gymapp.widget.XemsGuard;
import com.isaigu.gymapp.widget.XemsIcon;
import com.isaigu.gymapp.widget.XemsLang;
import com.isaigu.gymapp.widget.XemsPhoneActivity;
import com.isaigu.gymapp.widget.XemsUi;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * "Последните 48 часа" (owner, 2026-12-23): one tap at the client — every known indicator on five dots with one word,
 * and beside it the impulse eased for the day, each parameter by choice. The strength is never part of it. The levels:
 * {@link DayCore}; the row's values: {@link DayAdapt}; docs/xems-day.md.
 */
public final class DayScreen {
    private static final long COLOR_MS = 15000L;
    /** Client → {when read, colour}: the board asks every second. */
    private static final Map<Long, long[]> COLORS = new HashMap<Long, long[]>();

    private DayScreen() {}

    static String tr(String bg, String en) {
        return XemsLang.tr(bg, en);
    }

    // ---------------------------------------------------------------- what is known

    /** The client's phone has sent something in the last 48 h. */
    static boolean has(Context c, TrainUser u) {
        return u != null && XemsPhoneActivity.last(c, u.email, u.phone) != null;
    }

    static DayCore.In input(Context c, TrainUser u, JSONObject d) {
        DayCore.In in = new DayCore.In();
        in.now = System.currentTimeMillis();
        if (d != null) {
            JSONObject a = d.optJSONObject("a");
            if (a != null) {
                in.at = d.optLong("t") * 1000L;
                in.today = d.optBoolean("today");
                in.sleep = a.optDouble("sleep", Double.NaN);
                in.sleep1 = a.optDouble("sleep1", Double.NaN);
                in.steps1 = a.optInt("steps1", -1);
                in.rhr = a.optInt("rhr");
                in.rhr14 = a.optInt("rhr14");
                in.hrv = a.optInt("hrv");
                in.hrv14 = a.optInt("hrv14");
                in.steps = a.optInt("steps", -1);
                in.steps7 = a.optInt("steps7");
                JSONArray w = a.optJSONArray("workouts");
                for (int i = 0; w != null && i < w.length(); i++) {
                    JSONObject o = w.optJSONObject(i);
                    if (o != null) {
                        in.workouts.add(new long[] {o.optLong("end"), o.optInt("min"), kind(o.optString("type"))});
                    }
                }
            }
        }
        JSONArray s = ClientRow.sessions(c, u);
        for (int i = 0; i < s.length(); i++) {
            JSONObject o = s.optJSONObject(i);
            if (o != null && o.optInt("activeS") >= 300) {
                in.emsEnd = Math.max(in.emsEnd, o.optLong("end"));
            }
        }
        return in;
    }

    private static int kind(String type) {
        String t = type != null ? type.toLowerCase(Locale.US) : "";
        if (t.contains("walk") || t.contains("yoga") || t.contains("pilates") || t.contains("stretch")) {
            return 0;
        }
        return t.contains("run") || t.contains("hiit") || t.contains("interval") || t.contains("strength") ? 2 : 1;
    }

    /** The board's icon: the day's level as a colour, 0 = nothing from the phone. */
    public static int color(Context c, TrainItem it) {
        try {
            TrainUser u = it != null && it.data != null ? it.data.trainUser : null;
            if (u == null) {
                return 0;
            }
            long now = System.currentTimeMillis();
            long[] was = COLORS.get(Long.valueOf(u.id));
            if (was != null && now - was[0] < COLOR_MS && now >= was[0]) {
                return (int) was[1];
            }
            JSONObject d = XemsPhoneActivity.last(c, u.email, u.phone);
            int col = 0;
            if (d != null) {
                DayCore.Out o = DayCore.read(input(c, u, d));
                col = o.overall > 0 ? tint(o.overall) : o.lines.isEmpty() ? 0 : XemsUi.ACCENT;
            }
            COLORS.put(Long.valueOf(u.id), new long[] {now, col});
            return col;
        } catch (Throwable t) {
            return 0;
        }
    }

    static int tint(int level) {
        return level >= 4 ? XemsUi.GO_TEXT : level == 3 ? XemsUi.AMBER
                : level == 2 ? XemsUi.mix(XemsUi.AMBER, XemsUi.DANGER, 0.55f) : XemsUi.DANGER;
    }

    // ---------------------------------------------------------------- the words

    static int icon(int kind) {
        switch (kind) {
            case DayCore.HRV: return XemsIcon.PULSE;
            case DayCore.PULSE: return XemsIcon.HEART;
            case DayCore.SLEEP: return XemsIcon.MOON;
            case DayCore.STEPS: return XemsIcon.STEPS;
            case DayCore.EMS: return XemsIcon.HISTORY;
            default: return XemsIcon.DUMBBELL;
        }
    }

    static String name(int kind) {
        switch (kind) {
            case DayCore.HRV: return tr("Възстановяване", "Recovery");
            case DayCore.PULSE: return tr("Пулс в покой", "Resting pulse");
            case DayCore.SLEEP: return tr("Сън", "Sleep");
            case DayCore.STEPS: return tr("Крачки", "Steps");
            case DayCore.EMS: return tr("ЕМС тренировка", "EMS training");
            default: return tr("Друга тренировка", "Other training");
        }
    }

    static String value(DayCore.Line l) {
        int v = (int) Math.round(l.value);
        String usual = tr(" · обичайно ", " · usually ");
        switch (l.kind) {
            case DayCore.HRV: return "HRV " + v + usual + Math.round(l.usual);
            case DayCore.PULSE: return v + usual + Math.round(l.usual);
            case DayCore.SLEEP:
                return hours(l.value) + (l.before > 0 ? tr(" · предната нощ ", " · the night before ") + hours(l.before) : "");
            case DayCore.STEPS:
                return (v > 0 ? tr("днес ", "today ") + thousands(v) : "")
                        + (l.before > 0 ? (v > 0 ? " · " : "") + tr("вчера ", "yesterday ") + thousands((int) Math.round(l.before)) : "")
                        + usual + thousands((int) Math.round(l.usual));
            case DayCore.EMS:
                return ago(l.value);
            default: return v + tr(" мин · ", " min · ") + ago(l.before);
        }
    }

    private static String ago(double hours) {
        int h = (int) hours;
        return h < 1 ? tr("преди по-малко от час", "less than an hour ago")
                : tr("преди " + h + (h == 1 ? " час" : " часа"), h + " h ago");
    }

    private static String hours(double v) {
        int m = (int) Math.round(v * 60);
        return m / 60 + tr(" ч", " h") + (m % 60 > 0 ? " " + m % 60 + tr(" мин", " min") : "");
    }

    private static String thousands(int n) {
        return n < 1000 ? String.valueOf(n) : n / 1000 + " " + String.format(Locale.US, "%03d", n % 1000);
    }

    /** What the level means, in one or two words. */
    static String word(DayCore.Line l) {
        String[] bg;
        String[] en;
        switch (l.kind) {
            case DayCore.HRV:
                bg = new String[] {"много слабо", "слабо", "средно", "добро", "пълно"};
                en = new String[] {"very low", "low", "fair", "good", "full"};
                break;
            case DayCore.PULSE:
                bg = new String[] {"много над обичайния", "висок", "леко висок", "спокоен", "спокоен"};
                en = new String[] {"far above usual", "high", "slightly high", "calm", "calm"};
                break;
            case DayCore.SLEEP:
                bg = new String[] {"твърде малко", "малко", "недостатъчно", "добър", "достатъчно"};
                en = new String[] {"far too little", "little", "not enough", "good", "enough"};
                break;
            case DayCore.STEPS:
                bg = new String[] {"много над обичайното", "много", "повече", "обичайно", "обичайно"};
                en = new String[] {"far above usual", "a lot", "more", "as usual", "as usual"};
                break;
            case DayCore.EMS:
                bg = new String[] {"съвсем скоро", "скоро", "още се усеща", "", ""};
                en = new String[] {"very recent", "recent", "still felt", "", ""};
                break;
            default:
                bg = new String[] {"много натоварва", "натоварва", "умерено", "слабо", "слабо"};
                en = new String[] {"very heavy", "heavy", "moderate", "light", "light"};
        }
        return tr(bg[l.level - 1], en[l.level - 1]);
    }

    static String overall(int level) {
        switch (level) {
            case 5: return tr("Пълно възстановяване", "Fully recovered");
            case 4: return tr("Добро възстановяване", "Well recovered");
            case 3: return tr("Лека умора", "A little tired");
            case 2: return tr("Умора", "Tired");
            case 1: return tr("Силна умора", "Very tired");
            default: return tr("Само част от картината", "Only a part of the picture");
        }
    }

    static String advice(int level) {
        return level >= 4 ? tr("Тренирай по план", "Train as planned")
                : level == 3 ? tr("Малко по-дълга почивка между импулсите", "A little more rest between the impulses")
                : level > 0 ? tr("Днес по-леки импулси и повече почивка", "Easier impulses and more rest today")
                : tr("Гледай редовете поотделно", "Read each line on its own");
    }

    // ---------------------------------------------------------------- opening

    public static void open(Context c, TrainItem it) {
        Activity a = QuickStart.activity(c);
        if (a != null && it != null && it.data != null && it.data.trainUser != null) {
            open(a, it.data.trainUser);
        }
    }

    public static void open(Activity a, TrainUser u) {
        try {
            XemsUi.init(a);
            try {                                          // newer data for the next opening
                Class.forName("com.isaigu.gymapp.widget.XemsClientSync").getMethod("soon").invoke(null);
            } catch (Throwable ignored) {
            }
            COLORS.remove(Long.valueOf(u.id));
            XemsUi.Shell s = XemsUi.shell(a, tr("Последните 48 часа", "The last 48 hours"), ClientRow.twoNames(u), 940);
            s.footer.setVisibility(View.GONE);
            s.body.setPadding(XemsUi.dp(a, 22), XemsUi.dp(a, 6), XemsUi.dp(a, 22), XemsUi.dp(a, 22));
            View v = new Sheet(a, u, s).build();
            s.body.addView(v);
            XemsUi.fitHeight(a, s, 0.94f);
            s.dialog.show();
        } catch (Throwable t) {
            XemsGuard.report("DayScreen.open", t);
        }
    }

    /** The training row this client is on, or null. */
    static TrainItem row(TrainUser u) {
        List<TrainItem> l = QuickStart.items();
        for (int i = 0; l != null && i < l.size(); i++) {
            TrainItem it = l.get(i);
            if (it != null && !it.isEmpty() && it.data != null && it.data.trainUser != null && it.data.trainUser.id == u.id
                    && it.getTrainProgram() != null && it.getTrainProgram().matchProgram() != null) {
                return it;
            }
        }
        return null;
    }

    /** One opened sheet; rebuilt in place after a tap that changes it. */
    static final class Sheet {
        final Activity a;
        final TrainUser u;
        final XemsUi.Shell s;
        final boolean[] pick = {true, true, true, true};
        DayCore.Out out;
        int[] to;

        Sheet(Activity a, TrainUser u, XemsUi.Shell s) {
            this.a = a;
            this.u = u;
            this.s = s;
        }

        void rebuild() {
            try {
                s.body.removeAllViews();
                s.body.addView(build());
                XemsUi.fitHeight(a, s, 0.94f);
            } catch (Throwable t) {
                XemsGuard.report("DayScreen.rebuild", t);
            }
        }

        View build() {
            JSONObject d = XemsPhoneActivity.last(a, u.email, u.phone);
            DayCore.In in = input(a, u, d);
            out = DayCore.read(in);
            if (in.at > 0) {
                s.subtitle.setText(ClientRow.twoNames(u) + tr(" · от телефона в ", " · from the phone at ")
                        + ClientRow.hm(in.at));
            }
            if (out.lines.isEmpty()) {
                return empty();
            }
            LinearLayout cols = XemsUi.horizontal(a);
            cols.setGravity(Gravity.TOP);
            LinearLayout left = XemsUi.vertical(a);
            left.addView(head());
            for (int i = 0; i < out.lines.size(); i++) {
                left.addView(line(out.lines.get(i)), XemsUi.matchWrap(a, i == 0 ? 12 : 0));
            }
            cols.addView(left, XemsUi.weight(1.35f, 0, a));
            cols.addView(impulse(), XemsUi.weight(1f, 20, a));
            return cols;
        }

        private View empty() {
            LinearLayout v = XemsUi.vertical(a);
            v.setGravity(Gravity.CENTER_HORIZONTAL);
            v.setPadding(0, XemsUi.dp(a, 24), 0, XemsUi.dp(a, 24));
            ImageView i = new ImageView(a);
            i.setImageDrawable(new XemsIcon(XemsIcon.DAY, XemsUi.HINT));
            v.addView(i, new LinearLayout.LayoutParams(XemsUi.dp(a, 64), XemsUi.dp(a, 64)));
            TextView t = XemsUi.text(a, tr("Няма ясни данни от последните 48 часа", "Nothing clear from the last 48 hours"),
                    19, XemsUi.TEXT, true);
            t.setGravity(Gravity.CENTER);
            v.addView(t, XemsUi.matchWrap(a, 16));
            TextView h = XemsUi.text(a, tr("Клиентът ги включва в приложението XB-Studio: Профил → Биометрични данни.",
                    "The client turns them on in the XB-Studio app: Profile → Biometric data."), 15, XemsUi.MUTED, false);
            h.setGravity(Gravity.CENTER);
            v.addView(h, XemsUi.matchWrap(a, 6));
            return v;
        }

        private View head() {
            LinearLayout v = XemsUi.horizontal(a);
            v.setGravity(Gravity.CENTER_VERTICAL);
            int n = out.overall;
            LinearLayout t = XemsUi.vertical(a);
            t.addView(XemsUi.text(a, overall(n), 24, n > 0 ? tint(n) : XemsUi.TEXT, true));
            t.addView(XemsUi.text(a, advice(n), 15, XemsUi.MUTED, false), XemsUi.matchWrap(a, 2));
            v.addView(t, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            if (n > 0) {
                v.addView(dots(a, n, 20, 7));
            }
            return v;
        }

        private View line(DayCore.Line l) {
            LinearLayout v = XemsUi.horizontal(a);
            v.setGravity(Gravity.CENTER_VERTICAL);
            v.setPadding(0, XemsUi.dp(a, 8), 0, XemsUi.dp(a, 8));
            int c = tint(l.level);
            ImageView i = new ImageView(a);
            i.setImageDrawable(new XemsIcon(icon(l.kind), c));
            v.addView(i, new LinearLayout.LayoutParams(XemsUi.dp(a, 26), XemsUi.dp(a, 26)));
            LinearLayout t = XemsUi.vertical(a);
            t.setPadding(XemsUi.dp(a, 14), 0, XemsUi.dp(a, 10), 0);
            t.addView(XemsUi.text(a, name(l.kind), 17, XemsUi.TEXT, true));
            t.addView(XemsUi.text(a, value(l), 14, XemsUi.MUTED, false), XemsUi.matchWrap(a, 1));
            v.addView(t, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            LinearLayout r = XemsUi.vertical(a);
            r.setGravity(Gravity.END);
            LinearLayout.LayoutParams dl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            dl.gravity = Gravity.END;
            r.addView(dots(a, l.level, 14, 5), dl);
            TextView w = XemsUi.text(a, word(l), 14, c, true);
            w.setGravity(Gravity.END);
            LinearLayout.LayoutParams wl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            wl.topMargin = XemsUi.dp(a, 4);
            wl.gravity = Gravity.END;
            r.addView(w, wl);
            v.addView(r);
            v.setContentDescription(name(l.kind) + ", " + value(l) + ", " + word(l) + ", " + l.level + "/5");
            return v;
        }

        // ------------------------------------------------------------ the impulse

        private View impulse() {
            LinearLayout v = XemsUi.surface(a);
            int p = XemsUi.dp(a, 18);
            v.setPadding(p, p, p, p);
            v.addView(XemsUi.text(a, tr("Импулсите днес", "The impulse today"), 18, XemsUi.TEXT, true));
            TrainItem it = row(u);
            if (it == null) {
                boolean easier = DayCore.adapt(out, 4, 85, 300, 4)[DayCore.OFF] != 4;
                say(v, easier ? tr("Щом клиентът е на костюм, тук избираш какво да се облекчи.",
                        "Once the client is on a suit, choose here what to ease.")
                        : tr("Няма какво да се променя — тренирай по план.", "Nothing to change — train as planned."));
                if (easier && QuickStart.slotFor(u) >= 0) {
                    TextView go = XemsUi.button(a, tr("Сложи на костюм", "Put on a suit"), XemsUi.PRIMARY);
                    go.setOnClickListener(new Tap(this, null, Tap.SUIT));
                    v.addView(go, XemsUi.matchWrap(a, 14));
                }
                return v;
            }
            String h = OutputOwner.holder();
            if (h != null && !OutputOwner.MUSIC.equals(h)) {
                say(v, tr("Сега импулсите ги води програмата. Оттук се променят при ръчна тренировка.",
                        "The program drives the impulse now. It can be changed here in a manual training."));
                return v;
            }
            int[] base = DayAdapt.base(it);
            to = DayCore.adapt(out, base[DayCore.OFF], base[DayCore.HZ], base[DayCore.RISE], base[DayCore.ON]);
            boolean open = false;
            boolean eased = DayAdapt.any(it);
            DayAdapt.Rec rec = DayAdapt.rec(it);
            for (int k = 0; k < DayCore.N; k++) {
                if (DayAdapt.eased(it, k)) {
                    v.addView(done(k, rec.base[k], rec.written[k]), XemsUi.matchWrap(a, 8));
                } else if (to[k] != base[k] && !(rec != null && rec.on[k] && base[k] != rec.base[k])) {
                    open = true;                              // a value the trainer has moved since then is not offered again
                    v.addView(XemsUi.toggleRow(a, title(k, base[k], to[k]), why(k), pick[k], new Pick(this, k)),
                            XemsUi.matchWrap(a, 8));
                } else {
                    to[k] = base[k];
                }
            }
            if (!open && !eased) {
                say(v, base[DayCore.HZ] < 20 ? tr("Импулсът и без това е лек — няма какво да се променя.",
                        "The impulse is light already — nothing to change.")
                        : tr("Няма какво да се променя — тренирай по план.", "Nothing to change — train as planned."));
                return v;
            }
            if (open) {
                TextView go = XemsUi.button(a, tr("Адаптирай тренировката", "Adapt the training"), XemsUi.PRIMARY);
                go.setOnClickListener(new Tap(this, it, Tap.APPLY));
                v.addView(go, XemsUi.matchWrap(a, 14));
            }
            if (eased) {
                TextView back = XemsUi.button(a, tr("Върни както беше", "Put it back"), XemsUi.SECONDARY);
                back.setOnClickListener(new Tap(this, it, Tap.UNDO));
                v.addView(back, XemsUi.matchWrap(a, 10));
            }
            TextView n = XemsUi.text(a, tr("Силата остава твоя. Важи само за днес.",
                    "The strength stays yours. For today only."), 13, XemsUi.MUTED, false);
            n.setGravity(Gravity.CENTER);
            v.addView(n, XemsUi.matchWrap(a, 10));
            return v;
        }

        private void say(LinearLayout v, String t) {
            v.addView(XemsUi.text(a, t, 15, XemsUi.MUTED, false), XemsUi.matchWrap(a, 8));
        }

        private View done(int k, int from, int now) {
            LinearLayout v = XemsUi.horizontal(a);
            v.setGravity(Gravity.CENTER_VERTICAL);
            v.setPadding(0, XemsUi.dp(a, 6), 0, XemsUi.dp(a, 6));
            v.addView(XemsUi.text(a, title(k, from, now), 15, XemsUi.TEXT, true),
                    new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            v.addView(XemsUi.text(a, "✓", 18, XemsUi.GO_TEXT, true));
            return v;
        }
    }

    static String title(int k, int from, int to) {
        switch (k) {
            case DayCore.OFF: return tr("Пауза  ", "Pause  ") + from + " → " + to + " s";
            case DayCore.HZ: return tr("Честота  ", "Frequency  ") + from + " → " + to + " Hz";
            case DayCore.RISE: return tr("Плавно начало  ", "Soft rise  ") + sec(from) + " → " + sec(to) + " s";
            default: return tr("Импулс  ", "Impulse  ") + from + " → " + to + " s";
        }
    }

    private static String sec(int ms) {
        String s = String.format(Locale.US, "%.1f", ms / 1000.0);
        return XemsLang.tr(s.replace('.', ','), s);
    }

    static String why(int k) {
        switch (k) {
            case DayCore.OFF: return tr("повече почивка за мускула", "more rest for the muscle");
            case DayCore.HZ: return tr("мускулът се уморява по-бавно", "the muscle tires more slowly");
            case DayCore.RISE: return tr("импулсът идва по-меко", "the impulse comes softer");
            default: return tr("по-кратко стягане", "a shorter contraction");
        }
    }

    /** Five dots, {@code n} of them full. */
    static LinearLayout dots(Context c, int n, int sizeDp, int gapDp) {
        LinearLayout v = XemsUi.horizontal(c);
        for (int i = 0; i < 5; i++) {
            View d = new View(c);
            GradientDrawable g = new GradientDrawable();
            g.setShape(GradientDrawable.OVAL);
            if (i < n) {
                g.setColor(tint(n));
            } else {
                g.setColor(XemsUi.alpha(XemsUi.TEXT, 0x22));
            }
            d.setBackgroundDrawable(g);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(XemsUi.dp(c, sizeDp), XemsUi.dp(c, sizeDp));
            lp.leftMargin = i > 0 ? XemsUi.dp(c, gapDp) : 0;
            v.addView(d, lp);
        }
        return v;
    }

    static final class Pick implements XemsUi.OnToggle {
        private final Sheet s;
        private final int k;

        Pick(Sheet s, int k) {
            this.s = s;
            this.k = k;
        }

        @Override
        public void onToggle(boolean on) {
            s.pick[k] = on;
        }
    }

    static final class Tap implements View.OnClickListener {
        static final int APPLY = 0, UNDO = 1, SUIT = 2;
        private final Sheet s;
        private final TrainItem it;
        private final int what;

        Tap(Sheet s, TrainItem it, int what) {
            this.s = s;
            this.it = it;
            this.what = what;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            try {
                if (what == SUIT) {
                    QuickStart.start(s.a, s.u);
                } else if (it != row(s.u)) {
                    s.rebuild();                               // the client left the suit meanwhile
                    return;
                } else if (what == UNDO) {
                    DayAdapt.undo(it);
                } else {
                    DayAdapt.apply(it, s.to, s.pick);
                }
            } catch (Throwable t) {
                XemsGuard.report("DayScreen.tap", t);
            }
            s.rebuild();
        }
    }
}
