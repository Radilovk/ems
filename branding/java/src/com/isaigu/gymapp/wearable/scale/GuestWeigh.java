package com.isaigu.gymapp.wearable.scale;

import android.app.Activity;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.text.InputType;
import android.widget.EditText;
import android.graphics.Bitmap;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import com.isaigu.gymapp.bean.Gender;
import com.isaigu.gymapp.bean.TrainUser;
import com.isaigu.gymapp.widget.XemsGuard;
import com.isaigu.gymapp.widget.XemsLang;
import com.isaigu.gymapp.widget.XemsUi;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.Date;

/**
 * A guest on the scale (Потребители → "⚖ Гост"): sex, age, height and the goal — one tap each — then the scale
 * page as for a client (the trainer explains the full analysis on the tablet). Closing it opens "Анализът за
 * клиента": the same detailed page a client gets on /b/ goes to the server (POST /v1/guest/report) and its link
 * shows as a big QR code (+ "Сподели"); on the phone the page carries "Създай безплатен профил" into the studio,
 * with these numbers filled in. Nothing stays on the tablet: the guest's weigh-in is wiped when the sheet closes.
 */
public final class GuestWeigh {
    private GuestWeigh() {}

    /** The guest's id on the tablet (the AI intake's guest is −7; no real client has a negative id). */
    static final long ID = -8;
    static final String[] GOALS = {"fat", "tone", "belly", "cellulite", "drain", "muscle", "back", "massage", "energy", "antiage"};
    static final String[] GOAL_BG = {"Отслабване", "Стягане и тонус", "Плосък корем", "Антицелулитен ефект", "Отводняване",
            "Мускулна маса и сила", "Здрав гръб и стойка", "Възстановяване", "Енергия и по-малко стрес", "Стегната кожа"};
    static final String[] GOAL_EN = {"Fat loss", "Tone", "Flat belly", "Cellulite", "Drainage", "Muscle and strength",
            "Back and posture", "Recovery", "Energy, less stress", "Firm skin"};

    static String tr(String bg, String en) {
        return XemsLang.tr(bg, en);
    }

    /* the studio this tablet stands in (its id in XB-Studio, e.g. "ergoline"): typed once on the tablet — one license can
       serve tablets in several studios, so the guest's "Създай безплатен профил" must not guess it from the license */
    static final String PREFS = "xems_guest";

    static String studio(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getString("studio", "");
    }

    static void setStudio(Context c, String v) {
        SharedPreferences.Editor e = c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit();
        e.putString("studio", v);
        e.apply();
    }

    /** The "⚖ Гост" chip's tap. */
    public static final class Open implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            Context c = v.getContext();
            while (c instanceof android.content.ContextWrapper && !(c instanceof Activity)) {
                c = ((android.content.ContextWrapper) c).getBaseContext();
            }
            if (c instanceof Activity) {
                new Ask((Activity) c).show();
            }
        }
    }

    // ------------------------------------------------------------------ before: who and what for

    static final class Ask {
        final Activity a;
        boolean male;
        int age = 35, height = 166, goal = -1;
        XemsUi.Shell s;
        XemsUi.Stepper ageS, heightS;
        LinearLayout goals;
        EditText studioF;

        Ask(Activity a) {
            this.a = a;
        }

        void show() {
            try {
                XemsUi.init(a);
                s = XemsUi.shell(a, tr("Гост на кантара", "Guest on the scale"),
                        tr("Без профил · анализът се праща на телефона с QR код", "No profile · the analysis goes to the phone by QR code"), 640);
                String sc = studio(a);
                if (sc.length() == 0) {
                    s.body.addView(XemsUi.label(a, tr("Студио в XB-Studio — веднъж за този таблет", "Studio in XB-Studio — once for this tablet")), XemsUi.matchWrap(a, 0));
                    studioF = new EditText(a);
                    studioF.setHint(tr("кодът на студиото, напр. ergoline", "the studio's code, e.g. ergoline"));
                    studioF.setSingleLine(true);
                    studioF.setTextSize(16);
                    studioF.setTextColor(XemsUi.TEXT);
                    studioF.setHintTextColor(XemsUi.HINT);
                    studioF.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS | InputType.TYPE_TEXT_VARIATION_URI);
                    studioF.setBackgroundDrawable(XemsUi.rounded(XemsUi.SURFACE, XemsUi.dp(a, 14), XemsUi.STROKE, XemsUi.dp(a, 1)));
                    studioF.setPadding(XemsUi.dp(a, 16), XemsUi.dp(a, 10), XemsUi.dp(a, 16), XemsUi.dp(a, 10));
                    s.body.addView(studioF, XemsUi.matchWrap(a, 0));
                } else {
                    TextView st = XemsUi.text(a, tr("Студио: ", "Studio: ") + sc + "   ·   " + tr("Смени", "Change"), 13f, XemsUi.MUTED, false);
                    st.setPadding(0, 0, 0, XemsUi.dp(a, 10));
                    st.setOnClickListener(new Change(this));
                    s.body.addView(st, XemsUi.matchWrap(a, 0));
                }
                LinearLayout row = XemsUi.horizontal(a);
                row.setGravity(Gravity.CENTER_VERTICAL);
                row.addView(XemsUi.segmented(a, new String[] {tr("Жена", "Woman"), tr("Мъж", "Man")}, 0, new Sex(this)),
                        XemsUi.weight(1, 0, a));
                ageS = XemsUi.stepper(a, String.valueOf(age), tr("г.", "y"), 24, new Step(this, 0));
                heightS = XemsUi.stepper(a, String.valueOf(height), tr("см", "cm"), 24, new Step(this, 1));
                row.addView(ageS.view, XemsUi.weight(1, 14, a));
                row.addView(heightS.view, XemsUi.weight(1, 14, a));
                s.body.addView(row, XemsUi.matchWrap(a, studioF != null ? 16 : 4));
                s.body.addView(XemsUi.label(a, tr("Целта", "The goal")), XemsUi.matchWrap(a, 18));
                goals = new LinearLayout(a);
                goals.setOrientation(LinearLayout.VERTICAL);
                s.body.addView(goals, XemsUi.matchWrap(a, 6));
                paintGoals();
                TextView go = XemsUi.button(a, "⚖  " + tr("Към кантара", "To the scale"), XemsUi.PRIMARY);
                go.setOnClickListener(new Go(this));
                s.body.addView(go, XemsUi.matchWrap(a, 18));
                s.dialog.show();
            } catch (Throwable t) {
                XemsGuard.report("GuestWeigh.ask", t);
            }
        }

        /** Ten goals in rows of four: one tap, the chosen one green. */
        void paintGoals() {
            goals.removeAllViews();
            LinearLayout line = null;
            boolean bg = XemsLang.isBg();
            for (int i = 0; i < GOALS.length; i++) {
                if (i % 4 == 0) {
                    line = XemsUi.horizontal(a);
                    goals.addView(line, XemsUi.matchWrap(a, i == 0 ? 0 : 8));
                }
                TextView ch = XemsUi.chip(a, bg ? GOAL_BG[i] : GOAL_EN[i], i == goal, XemsUi.GO_TEXT);
                ch.setGravity(Gravity.CENTER);
                ch.setMinHeight(XemsUi.dp(a, 52));
                ch.setOnClickListener(new Pick(this, i));
                line.addView(ch, XemsUi.weight(1, i % 4 == 0 ? 0 : 8, a));
            }
            for (int i = GOALS.length % 4; i > 0 && i < 4; i++) {
                line.addView(new View(a), XemsUi.weight(1, 8, a));
            }
        }

        void go() {
            if (studioF != null) {
                String v = studioF.getText().toString().trim().toLowerCase(java.util.Locale.ROOT);
                if (v.length() > 0 && !v.matches("[a-z0-9-]{2,40}")) {
                    Toast.makeText(a, tr("Кодът на студиото: малки латински букви, цифри, тире", "The studio's code: small latin letters, digits, dash"), Toast.LENGTH_LONG).show();
                    return;
                }
                if (v.length() > 0) {
                    setStudio(a, v);
                }
            }
            if (goal < 0) {
                Toast.makeText(a, tr("Изберете целта", "Choose the goal"), Toast.LENGTH_SHORT).show();
                return;
            }
            try {
                s.dialog.dismiss();
                ScaleStore.forget(a, ID);
                TrainUser u = new TrainUser();
                u.id = ID;
                u.name = "";
                u.gender = male ? Gender.Male : Gender.Female;
                u.birtyday = new Date(System.currentTimeMillis() - (long) ((age + 0.5) * 365.25 * 24 * 3600 * 1000L));
                u.height = height;
                ScaleScreen.open(a, u, new Done(a, male, age, height, GOALS[goal]));
            } catch (Throwable t) {
                XemsGuard.report("GuestWeigh.go", t);
            }
        }
    }

    /** "Студио: … · Смени": the code typed again (the sheet opens anew with the field). */
    static final class Change implements View.OnClickListener {
        final Ask k;

        Change(Ask k) {
            this.k = k;
        }

        @Override
        public void onClick(View v) {
            setStudio(k.a, "");
            k.s.dialog.dismiss();
            new Ask(k.a).show();
        }
    }

    static final class Sex implements XemsUi.OnIndex {
        final Ask k;

        Sex(Ask k) {
            this.k = k;
        }

        @Override
        public void onIndex(int i) {
            k.male = i == 1;
            k.height = k.male ? 178 : 166;
            k.heightS.set(String.valueOf(k.height), tr("см", "cm"));
        }
    }

    static final class Step implements XemsUi.OnStep {
        final Ask k;
        final int which;

        Step(Ask k, int which) {
            this.k = k;
            this.which = which;
        }

        @Override
        public void onStep(int d) {
            if (which == 0) {
                k.age = Math.max(14, Math.min(90, k.age + d));
                k.ageS.set(String.valueOf(k.age), tr("г.", "y"));
            } else {
                k.height = Math.max(130, Math.min(215, k.height + d));
                k.heightS.set(String.valueOf(k.height), tr("см", "cm"));
            }
        }
    }

    static final class Pick implements View.OnClickListener {
        final Ask k;
        final int i;

        Pick(Ask k, int i) {
            this.k = k;
            this.i = i;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            k.goal = i;
            k.paintGoals();
        }
    }

    static final class Go implements View.OnClickListener {
        final Ask k;

        Go(Ask k) {
            this.k = k;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            k.go();
        }
    }

    // ------------------------------------------------------------------ after: the QR for the phone

    /** The scale page closed: a weigh-in → the sheet with the QR; none → nothing left behind. */
    static final class Done implements Runnable {
        final Activity a;
        final boolean male;
        final int age, height;
        final String goal;

        Done(Activity a, boolean male, int age, int height, String goal) {
            this.a = a;
            this.male = male;
            this.age = age;
            this.height = height;
            this.goal = goal;
        }

        @Override
        public void run() {
            if (ScaleStore.fresh(a, ID) == null) {
                ScaleStore.forget(a, ID);
                return;
            }
            new Send(this).show();
        }
    }

    static final class Send {
        final Done d;
        final Activity a;
        XemsUi.Shell s;
        ImageView qr;
        TextView state, link;
        LinearLayout acts;
        String url;

        Send(Done d) {
            this.d = d;
            this.a = d.a;
        }

        void show() {
            try {
                XemsUi.init(a);
                s = XemsUi.shell(a, tr("Анализът за клиента", "The analysis for the client"),
                        tr("Насочете камерата на телефона към кода", "Point the phone's camera at the code"), 560);
                LinearLayout col = XemsUi.vertical(a);
                col.setGravity(Gravity.CENTER_HORIZONTAL);
                qr = new ImageView(a);
                qr.setBackgroundColor(0xFFFFFFFF);
                int side = XemsUi.dp(a, 300);
                col.addView(qr, new LinearLayout.LayoutParams(side, side));
                state = XemsUi.text(a, tr("Качва се…", "Uploading…"), 15, XemsUi.MUTED, false);
                state.setGravity(Gravity.CENTER);
                col.addView(state, XemsUi.matchWrap(a, 12));
                link = XemsUi.text(a, "", 13, XemsUi.HINT, false);
                link.setGravity(Gravity.CENTER);
                col.addView(link, XemsUi.matchWrap(a, 4));
                acts = XemsUi.horizontal(a);
                col.addView(acts, XemsUi.matchWrap(a, 16));
                s.body.addView(col, XemsUi.matchWrap(a, 4));
                s.dialog.setOnDismissListener(new Wipe(a));
                s.dialog.show();
                upload();
            } catch (Throwable t) {
                XemsGuard.report("GuestWeigh.send", t);
            }
        }

        void upload() {
            state.setText(tr("Качва се…", "Uploading…"));
            acts.removeAllViews();
            new Thread(new Up(this), "xems-guest-up").start();
        }

        /** The server answered: the QR and the actions; or the failure and "Опитай пак". */
        void shown(String u, String error) {
            acts.removeAllViews();
            if (u == null) {
                state.setText(tr("Няма връзка със сървъра.", "No connection to the server."));
                TextView again = XemsUi.button(a, tr("Опитай пак", "Try again"), XemsUi.PRIMARY);
                again.setOnClickListener(new Again(this));
                acts.addView(again, XemsUi.weight(1, 0, a));
                return;
            }
            url = u;
            boolean[][] m = QrCode.encode(u);
            if (m != null) {
                qr.setImageBitmap(bitmap(m, XemsUi.dp(a, 300)));
            }
            state.setText(tr("Анализът се пази 30 дни. В него е бутонът за безплатен профил.",
                    "The analysis is kept for 30 days. It has the button for a free profile."));
            link.setText(u.replaceFirst("^https://", ""));
            TextView share = XemsUi.button(a, tr("Сподели връзката", "Share the link"), XemsUi.SECONDARY);
            share.setOnClickListener(new Share(this));
            TextView done = XemsUi.button(a, tr("Готово", "Done"), XemsUi.PRIMARY);
            done.setOnClickListener(new Close(this));
            acts.addView(share, XemsUi.weight(1, 0, a));
            acts.addView(done, XemsUi.weight(1, 12, a));
        }
    }

    /** The page and the numbers to the server (background); the answer back on the main thread. */
    static final class Up implements Runnable {
        final Send s;

        Up(Send s) {
            this.s = s;
        }

        @Override
        public void run() {
            String u = null, e = null;
            try {
                Done d = s.d;
                JSONArray hist = ScaleStore.list(s.a, ID);
                int at = -1;
                for (int i = hist.length() - 1; i >= 0; i--) {
                    JSONObject m = hist.optJSONObject(i);
                    if (m != null && m.has("fat")) {
                        at = i;
                        break;
                    }
                }
                if (at < 0) {
                    throw new IllegalStateException("no weigh-in");
                }
                String html = ScaleUploader.noScript(ScaleShare.page("", hist, at, d.male, d.age, d.height, null, true));
                JSONObject data = new JSONObject();
                data.put("male", d.male).put("age", d.age).put("h", d.height).put("goal", d.goal)
                        .put("m", ScaleUploader.item(hist, at, d.male, d.age, d.height));
                String sc = studio(s.a);
                if (sc.length() > 0) {
                    data.put("studio", sc);   // the sign-up goes to this studio, not to the license's
                }
                u = com.isaigu.gymapp.widget.XemsLicenseClient.postGuest(s.a, hist.optJSONObject(at).optLong("t"), html, data.toString());
            } catch (Throwable t) {
                e = String.valueOf(t);
                com.isaigu.gymapp.wearable.WearableBleDiagLog.log("scale", "guest upload: " + t);
            }
            new Handler(Looper.getMainLooper()).post(new Shown(s, u, e));
        }
    }

    static final class Shown implements Runnable {
        final Send s;
        final String u, e;

        Shown(Send s, String u, String e) {
            this.s = s;
            this.u = u;
            this.e = e;
        }

        @Override
        public void run() {
            try {
                if (s.s.dialog.isShowing()) {
                    s.shown(u, e);
                }
            } catch (Throwable t) {
                XemsGuard.report("GuestWeigh.shown", t);
            }
        }
    }

    static final class Again implements View.OnClickListener {
        final Send s;

        Again(Send s) {
            this.s = s;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            s.upload();
        }
    }

    static final class Share implements View.OnClickListener {
        final Send s;

        Share(Send s) {
            this.s = s;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            try {
                Intent i = new Intent(Intent.ACTION_SEND);
                i.setType("text/plain");
                i.putExtra(Intent.EXTRA_SUBJECT, tr("Анализ на тялото", "Body analysis"));
                i.putExtra(Intent.EXTRA_TEXT, tr("Вашият анализ от кантара: ", "Your body analysis: ") + s.url);
                s.a.startActivity(Intent.createChooser(i, tr("Изпрати на клиента", "Send to the client")));
            } catch (Throwable t) {
                XemsGuard.report("GuestWeigh.share", t);
            }
        }
    }

    static final class Close implements View.OnClickListener {
        final Send s;

        Close(Send s) {
            this.s = s;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            s.s.dialog.dismiss();
        }
    }

    /** The sheet closed: the guest's weigh-in leaves the tablet. */
    static final class Wipe implements DialogInterface.OnDismissListener {
        final Context c;

        Wipe(Context c) {
            this.c = c.getApplicationContext();
        }

        @Override
        public void onDismiss(DialogInterface dialog) {
            ScaleStore.forget(c, ID);
        }
    }

    /** The modules as a black-on-white picture with the quiet zone (4 modules), whole pixels per module. */
    static Bitmap bitmap(boolean[][] m, int px) {
        int n = m.length, total = n + 8, s = Math.max(1, px / total), side = total * s;
        int[] pix = new int[side * side];
        for (int i = 0; i < pix.length; i++) {
            pix[i] = 0xFFFFFFFF;
        }
        for (int y = 0; y < n; y++) {
            for (int x = 0; x < n; x++) {
                if (m[y][x]) {
                    for (int dy = 0; dy < s; dy++) {
                        int row = ((y + 4) * s + dy) * side + (x + 4) * s;
                        for (int dx = 0; dx < s; dx++) {
                            pix[row + dx] = 0xFF000000;
                        }
                    }
                }
            }
        }
        return Bitmap.createBitmap(pix, side, side, Bitmap.Config.ARGB_8888);
    }
}
