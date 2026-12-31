package com.isaigu.gymapp.bodytech;

import android.app.Activity;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.isaigu.gymapp.widget.XemsGuard;
import com.isaigu.gymapp.widget.XemsUi;

/**
 * Settings → "Костюм bodytech": the eight channels of a bodytech suit, each with the XEMS channel (one of ten) that
 * drives it — one tap (owner, 1.1.390); folded per channel: which impulse it works in, its own values. Below: the
 * impulse waveform, a strength scale, pulse slots. Landscape sheet:
 * the eight channels in two columns. Hooked after the Band section in SettingFragment.onCreateView
 * (scripts/apply-bodytech.py). Every change is saved at once ({@link BtSettings}) and used by the next command
 * the row sends — no restart, nothing to apply.
 */
public final class BtSettingsSection {
    private static final String TAG = "xems_bodytech_settings";

    private BtSettingsSection() {}

    public static void attach(Activity activity, View root) {
        FigureTuner.attach(activity, root);   // Settings → "Вид на фигурите" (1.1.720), on every tablet
        try {
            build(activity, root);
        } catch (Throwable t) {
            XemsGuard.report("BtSettingsSection.attach", t);
        }
    }

    private static void build(Activity a, View root) {
        if (a == null || !(root instanceof ViewGroup)) return;
        if (!SuitStandard.bodytech()) return;              // a locked tablet shows nothing of bodytech
        BtSettings.load(a);
        ViewGroup parent = XemsUi.scrollContent(a, root);
        if (parent == null) return;
        View old = parent.findViewWithTag(TAG);
        if (old != null && old.getParent() instanceof ViewGroup) ((ViewGroup) old.getParent()).removeView(old);
        XemsUi.init(a);

        LinearLayout card = XemsUi.card(a);
        card.setTag(TAG);
        card.addView(XemsUi.text(a, "Устройство bodytech", 22, XemsUi.TEXT, true));
        TextView hint = XemsUi.text(a, "Само ако работиш с bodytech устройство: кой слайдер управлява кой канал.", 14,
                XemsUi.MUTED, false);
        hint.setPadding(0, XemsUi.dp(a, 6), 0, XemsUi.dp(a, 12));
        card.addView(hint);
        TextView open = XemsUi.button(a, "Настрой каналите", XemsUi.SECONDARY);
        open.setOnClickListener(new Open(a));
        card.addView(open, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                XemsUi.dp(a, 50)));
        parent.addView(card, XemsUi.matchWrap(a, 28));
    }

    static final class Open implements View.OnClickListener {
        final Activity a;

        Open(Activity a) {
            this.a = a;
        }

        @Override
        public void onClick(View v) {
            try {
                new Sheet(a).show();
            } catch (Throwable t) {
                XemsGuard.report("BtSettingsSection.open", t);
            }
        }
    }

    /** The sheet. */
    static final class Sheet {
        final Activity a;
        final XemsUi.Shell sh;
        final boolean[] open = new boolean[BtSettings.CHANNELS + 1];
        /** "Разширени ▾" unfolded (slots, channels kept on, service mode — 1.1.462). */
        boolean adv;
        final BtTest test;

        Sheet(Activity a) {
            this.a = a;
            XemsUi.init(a);
            sh = XemsUi.shell(a, "Костюм bodytech", "Канал на bodytech → канал на XEMS", 980);
            test = new BtTest(a, null, sh, new Redraw(this));
            render();
            TextView reset = XemsUi.button(a, "По подразбиране", XemsUi.SECONDARY);
            reset.setOnClickListener(new Reset(this));
            TextView done = XemsUi.button(a, "Готово", XemsUi.PRIMARY);
            done.setOnClickListener(new Done(sh));
            sh.footer.addView(reset);
            sh.dialog.setOnDismissListener(new Stop(this));
            sh.footer.addView(XemsUi.spacer(a));
            sh.footer.addView(done);
        }

        void stopHold() {
            test.stop();
        }

        void show() {
            sh.dialog.show();
            XemsUi.fitHeight(a, sh, 0.92f);
        }

        /** Redraw from the saved values (after any change that moves a chip). */
        void render() {
            sh.body.removeAllViews();
            sh.body.addView(test.panel(), XemsUi.matchWrap(a, 0));
            LinearLayout cols = XemsUi.horizontal(a);
            cols.setGravity(Gravity.TOP);
            LinearLayout left = XemsUi.vertical(a);
            LinearLayout right = XemsUi.vertical(a);
            for (int pos = 0; pos < BtSettings.CHANNELS; pos++) {
                LinearLayout col = pos < 4 ? left : right;
                col.addView(channel(pos + 1), XemsUi.matchWrap(a, pos == 0 || pos == 4 ? 0 : 10));   // C1..C8
            }
            cols.addView(left, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            cols.addView(right, XemsUi.weight(1f, 12, a));
            sh.body.addView(cols);

            LinearLayout extra = XemsUi.horizontal(a);
            extra.setGravity(Gravity.TOP);
            LinearLayout wave = XemsUi.vertical(a);
            wave.addView(XemsUi.label(a, "Форма на импулса"));
            LinearLayout[] holder = new LinearLayout[1];
            HorizontalScrollView hs = XemsUi.chipRow(a, holder);
            for (int w = -1; w <= 3; w++) {
                TextView c = XemsUi.chip(a, BtSettings.WAVES[w + 1], BtSettings.wave() == w, XemsUi.ACCENT);
                c.setOnClickListener(new Pick(this, Pick.WAVE, 0, w));
                XemsUi.addChip(a, holder[0], c);
            }
            wave.addView(hs);
            LinearLayout gain = XemsUi.vertical(a);
            gain.addView(XemsUi.label(a, "Сила (всички канали)"));
            XemsUi.Stepper st = XemsUi.stepper(a, BtSettings.gain() + " %", "от силата на слайдера", 20,
                    new Gain(this));
            gain.addView(st.view);
            extra.addView(wave, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            extra.addView(gain, XemsUi.weight(1f, 12, a));
            sh.body.addView(extra, XemsUi.matchWrap(a, 16));
            sh.body.addView(XemsUi.toggleRow(a, "Плавно нарастване и спад",
                    "Вкл: всеки импулс се усилва и отслабва постепенно. Изкл: без рампа — импулсите се сменят веднага, "
                            + "точно навреме, и връзката остава свободна за двойния импулс.",
                    BtSettings.ramp(), new Ramp()), XemsUi.matchWrap(a, 16));
            sh.body.addView(XemsUi.toggleRow(a, "Костюмът сам отмерва импулса (тест)",
                    "Вкл: импулс, пауза и плавното нарастване се изпълняват от самия костюм — точни до милисекунда и при "
                            + "слаба връзка; таблетът само пуска всеки импулс и праща силата. Само при обикновена пауза — "
                            + "с двоен импулс, Умна сесия или Авто таблетът отмерва както досега. Смяна на времената = "
                            + "~3 s зареждане в паузата.",
                    BtSettings.cycle(), new Cycle()), XemsUi.matchWrap(a, 16));
            // Deep Wave's contraction shape (owner, 1.1.649): a tablet setting, not a choice on the procedure's page
            DwStore dw = new DwStore(a);
            sh.body.addView(XemsUi.toggleRow(a, "Deep Wave · плавна вълна",
                    "Вкл: всяко стягане нараства и отслабва меко за 1–1,5 s (S-образно), задържането е по-дълго — "
                            + "ефектът остава, усещането е по-приятно. Изкл: кратки прави рампи — най-силният тласък "
                            + "за дренаж и по-бързи стягания за тазовото дъно, но по-рязко усещане.",
                    dw.smooth(), new DwSmooth(dw)), XemsUi.matchWrap(a, 16));
            sh.body.addView(XemsUi.toggleRow(a, "Deep Wave · втори импулс",
                    "Вкл: в почивката между стяганията мускулът леко потрепва (6 пъти в секунда) — кръвта и водата се "
                            + "движат и в паузата, почти без умора. Силата му е на екрана на процедурата. Изкл: паузите "
                            + "са тихи.",
                    dw.pauseMassage(), new DwPause(dw)), XemsUi.matchWrap(a, 16));
            TextView more = XemsUi.chip(a, adv ? "Разширени ▴" : "Разширени ▾", adv, XemsUi.ACCENT);
            more.setOnClickListener(new Adv(this));
            LinearLayout.LayoutParams mp = XemsUi.matchWrap(a, 16);
            mp.width = ViewGroup.LayoutParams.WRAP_CONTENT;
            sh.body.addView(more, mp);
            if (!adv) return;
            sh.body.addView(XemsUi.toggleRow(a, "Разделени импулси",
                    "Вкл: каналите бият по ред, всеки на свое място в периода — утечката към съседите е слаба и равна "
                            + "към двата електрода, а пиковият ток от батерията е по-малък. Изкл: бият заедно.",
                    BtSettings.slots(), new Slots()), XemsUi.matchWrap(a, 12));
            sh.body.addView(XemsUi.toggleRow(a, "Каналите остават включени",
                    "Вкл: каналите се включват веднъж при старт, а в паузата само мълчат — без удар в началото на "
                            + "импулса. Изкл: всеки импулс включва каналите наново.",
                    BtSettings.hold(), new Hold()), XemsUi.matchWrap(a, 12));
            sh.body.addView(XemsUi.toggleRow(a, "Втори импулс чрез прекъсване",
                    "Вкл: вторият импулс е кратко пускане на основния импулс N пъти в секунда (като пауза / продължи на "
                            + "EMSFIT) — честотата на каналите не се сменя, смяната е точна. До 12 Hz. Изкл: каналите "
                            + "минават на честотата на втория импулс.",
                    BtSettings.gate(), new Gate()), XemsUi.matchWrap(a, 12));
            sh.body.addView(XemsUi.toggleRow(a, "Сервизен режим",
                    "Вкл: в „Пълни параметри“ всеки канал има своя форма на импулса и честота над 150 Hz. Изкл: една обща "
                            + "форма и честоти за тренировка (до 150 Hz).",
                    BtSettings.service(), new Service()), XemsUi.matchWrap(a, 12));
        }

        /**
         * One bodytech channel (owner, 1.1.390 — simple): its number and name, ▶ (hold = feel it), and under them the ten
         * XEMS channels — one tap picks the one that drives it. The rest (which impulse, own strength / Hz / width) is
         * folded under "Още ▾".
         */
        View channel(int ch) {
            LinearLayout s = XemsUi.surface(a);
            LinearLayout head = XemsUi.horizontal(a);
            head.setGravity(Gravity.CENTER_VERTICAL);
            head.addView(XemsUi.badge(a, "C" + ch, XemsUi.GO_TEXT));
            TextView name = XemsUi.text(a, BtSettings.name(ch), 17, XemsUi.TEXT, true);
            name.setPadding(XemsUi.dp(a, 12), 0, 0, 0);
            head.addView(name, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            TextView play = XemsUi.iconButton(a, "▶", XemsUi.GO, 0xFFFFFFFF, 34);
            play.setOnTouchListener(test.touch(ch));
            LinearLayout.LayoutParams ml = new LinearLayout.LayoutParams(XemsUi.dp(a, 34), XemsUi.dp(a, 34));
            ml.leftMargin = XemsUi.dp(a, 6);
            head.addView(play, ml);
            s.addView(head);

            LinearLayout[] holder = new LinearLayout[1];
            HorizontalScrollView hs = XemsUi.chipRow(a, holder);
            for (int k = 0; k <= BtSettings.ROW_ORDER.length; k++) {
                // all ten XEMS channels in the row's order, then "Няма" — any of them may be tied to a bodytech channel
                // by hand (owner, 1.1.392); the training row shows the columns that are tied
                int i = k < BtSettings.ROW_ORDER.length ? BtSettings.ROW_ORDER[k] : BtSettings.NO_SLIDER;
                TextView c = XemsUi.chip(a, BtSettings.sliderName(i), BtSettings.slider(ch) == i, XemsUi.GO_TEXT);
                c.setOnClickListener(new Pick(this, Pick.SLIDER, ch, i));
                XemsUi.addChip(a, holder[0], c);
            }
            s.addView(hs, XemsUi.matchWrap(a, 10));

            TextView more = XemsUi.chip(a, open[ch] ? "Още ▴" : "Още ▾", open[ch], XemsUi.ACCENT);
            more.setOnClickListener(new Toggle(this, ch));
            LinearLayout.LayoutParams mp = XemsUi.matchWrap(a, 10);
            mp.width = ViewGroup.LayoutParams.WRAP_CONTENT;
            s.addView(more, mp);
            if (open[ch]) {
                TextView in = XemsUi.label(a, "Работи в импулс");
                in.setPadding(0, XemsUi.dp(a, 10), 0, XemsUi.dp(a, 6));
                s.addView(in);
                s.addView(XemsUi.segmented(a, BtSettings.GROUPS, BtSettings.group(ch), new Group(this, ch)));
                s.addView(params(ch), XemsUi.matchWrap(a, 10));
            }
            return s;
        }

        /** The channel's own strength, width and Hz — 2 × 2 steppers. */
        View params(int ch) {
            LinearLayout box = XemsUi.vertical(a);
            LinearLayout r1 = XemsUi.horizontal(a);
            r1.setGravity(Gravity.TOP);
            r1.addView(field("Сила", String.valueOf(BtSettings.chGain(ch)) + " %", new Param(this, ch, Param.GAIN)),
                    new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            int w = BtSettings.chWidth(ch);
            r1.addView(field("Ширина", w == 0 ? "Авто" : w + " µs", new Param(this, ch, Param.WIDTH)),
                    XemsUi.weight(1f, 8, a));
            box.addView(r1);
            LinearLayout r2 = XemsUi.horizontal(a);
            r2.setGravity(Gravity.TOP);
            int hm = BtSettings.chHz(ch, false);
            int hs = BtSettings.chHz(ch, true);
            r2.addView(field("Hz основен", hm == 0 ? "Авто" : hm + " Hz", new Param(this, ch, Param.HZ_MAIN)),
                    new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            r2.addView(field("Hz втори", hs == 0 ? "Авто" : hs + " Hz", new Param(this, ch, Param.HZ_SECOND)),
                    XemsUi.weight(1f, 8, a));
            box.addView(r2, XemsUi.matchWrap(a, 8));
            TextView note = XemsUi.text(a, "Авто = както в програмата. Пълните параметри (отделно за втория импулс, форма, без ограничения) — от зъбчатото колело на реда.",
                    12, XemsUi.HINT, false);
            note.setPadding(0, XemsUi.dp(a, 8), 0, 0);
            box.addView(note);
            return box;
        }

        View field(String label, String value, XemsUi.OnStep cb) {
            LinearLayout f = XemsUi.vertical(a);
            f.addView(XemsUi.label(a, label));
            f.addView(XemsUi.stepper(a, value, null, 16, cb).view);
            return f;
        }
    }

    static final class Toggle implements View.OnClickListener {
        final Sheet sheet;
        final int ch;

        Toggle(Sheet sheet, int ch) {
            this.sheet = sheet;
            this.ch = ch;
        }

        @Override
        public void onClick(View v) {
            sheet.open[ch] = !sheet.open[ch];
            sheet.render();
        }
    }

    /** − / + of one channel parameter. Width and Hz: 0 = "Авто" (the program's). */
    static final class Param implements XemsUi.OnStep {
        static final int GAIN = 0, WIDTH = 1, HZ_MAIN = 2, HZ_SECOND = 3;
        final Sheet sheet;
        final int ch, what;

        Param(Sheet sheet, int ch, int what) {
            this.sheet = sheet;
            this.ch = ch;
            this.what = what;
        }

        @Override
        public void onStep(int dir) {
            if (what == GAIN) {
                BtSettings.setChGain(ch, BtSettings.chGain(ch) + 5 * dir);
            } else if (what == WIDTH) {
                BtSettings.setChWidth(ch, BtFull.stepUs(BtSettings.chWidth(ch), dir));
            } else {
                boolean second = what == HZ_SECOND;
                BtSettings.setChHz(ch, second, BtFull.stepHz(BtSettings.chHz(ch, second), dir));
            }
            sheet.render();
        }
    }

    static final class Redraw implements Runnable {
        final Sheet sheet;

        Redraw(Sheet sheet) {
            this.sheet = sheet;
        }

        @Override
        public void run() {
            sheet.render();
        }
    }

    static final class Stop implements android.content.DialogInterface.OnDismissListener {
        final Sheet sheet;

        Stop(Sheet sheet) {
            this.sheet = sheet;
        }

        @Override
        public void onDismiss(android.content.DialogInterface d) {
            sheet.stopHold();
        }
    }

    /** A chip: a channel's slider or the waveform. */
    static final class Pick implements View.OnClickListener {
        static final int SLIDER = 0, WAVE = 1;
        final Sheet sheet;
        final int what, ch, value;

        Pick(Sheet sheet, int what, int ch, int value) {
            this.sheet = sheet;
            this.what = what;
            this.ch = ch;
            this.value = value;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            if (what == SLIDER) BtSettings.setSlider(ch, value);
            else BtSettings.setWave(value);
            sheet.render();
        }
    }

    static final class Group implements XemsUi.OnIndex {
        final Sheet sheet;
        final int ch;

        Group(Sheet sheet, int ch) {
            this.sheet = sheet;
            this.ch = ch;
        }

        @Override
        public void onIndex(int index) {
            BtSettings.setGroup(ch, index);
            sheet.render();
        }
    }

    static final class Gain implements XemsUi.OnStep {
        final Sheet sheet;

        Gain(Sheet sheet) {
            this.sheet = sheet;
        }

        @Override
        public void onStep(int direction) {
            BtSettings.setGain(BtSettings.gain() + 5 * direction);
            sheet.render();
        }
    }

    static final class DwSmooth implements XemsUi.OnToggle {
        private final DwStore store;

        DwSmooth(DwStore store) {
            this.store = store;
        }

        @Override
        public void onToggle(boolean on) {
            store.setSmooth(on);
        }
    }

    static final class DwPause implements XemsUi.OnToggle {
        private final DwStore store;

        DwPause(DwStore store) {
            this.store = store;
        }

        @Override
        public void onToggle(boolean on) {
            store.setPauseMassage(on);
        }
    }

    static final class Slots implements XemsUi.OnToggle {
        @Override
        public void onToggle(boolean on) {
            BtSettings.setSlots(on);
        }
    }

    static final class Hold implements XemsUi.OnToggle {
        @Override
        public void onToggle(boolean on) {
            BtSettings.setHold(on);
        }
    }

    static final class Cycle implements XemsUi.OnToggle {
        @Override
        public void onToggle(boolean on) {
            BtSettings.setCycle(on);
        }
    }

    static final class Gate implements XemsUi.OnToggle {
        @Override
        public void onToggle(boolean on) {
            BtSettings.setGate(on);
        }
    }

    static final class Service implements XemsUi.OnToggle {
        @Override
        public void onToggle(boolean on) {
            BtSettings.setService(on);
        }
    }

    static final class Adv implements View.OnClickListener {
        final Sheet sheet;

        Adv(Sheet sheet) {
            this.sheet = sheet;
        }

        @Override
        public void onClick(View v) {
            sheet.adv = !sheet.adv;
            sheet.render();
        }
    }

    static final class Ramp implements XemsUi.OnToggle {
        @Override
        public void onToggle(boolean on) {
            BtSettings.setRamp(on);
        }
    }

    static final class Reset implements View.OnClickListener {
        final Sheet sheet;

        Reset(Sheet sheet) {
            this.sheet = sheet;
        }

        @Override
        public void onClick(View v) {
            BtSettings.reset();
            sheet.render();
        }
    }

    static final class Done implements View.OnClickListener {
        final XemsUi.Shell sh;

        Done(XemsUi.Shell sh) {
            this.sh = sh;
        }

        @Override
        public void onClick(View v) {
            try {
                sh.dialog.dismiss();
            } catch (Throwable ignored) {
            }
        }
    }
}
