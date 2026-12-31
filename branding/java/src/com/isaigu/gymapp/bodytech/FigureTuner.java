package com.isaigu.gymapp.bodytech;

import android.app.Activity;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;

import com.isaigu.gymapp.widget.XemsGuard;
import com.isaigu.gymapp.widget.XemsUi;

/**
 * Settings → "Вид на фигурите" (owner, 1.1.720 — "the tool we made, in the app's settings, with the figures shown
 * as they will look on the focus screen while I set them"): the figure tuner of the web page, native. Landscape page:
 * the two figures on the focus board's navy (woman / man, the working zones lit) on the left, the sliders on the right
 * — "Основни" open, the finer groups folded under it; ready looks on top. Every value is the {@link FigureMaterial}'s
 * and is saved when the finger lets go; the focus board and Deep Wave follow at once.
 */
public final class FigureTuner {
    private static final String TAG = "xems_figure_tuner";

    /** The groups: a title and the keys' indices in {@link FigureMaterial#KEYS}. */
    static final String[] GROUP = {"Основни", "Тон — още", "Острота", "Цвят на материала", "Блясък и кант",
            "Стъкло и прозрачност", "Мускули в покой", "Цвят на работещите зони"};
    static final int[][] IN = {{0, 1, 2, 3, 4, 5, 6, 7}, {8, 9, 10, 11}, {12}, {13, 14, 15}, {16, 17, 18, 19},
            {20, 21, 22}, {23, 24}, {25, 26, 27, 28, 29}};
    static final String[] LABEL = {
            "Яркост", "Контраст", "Сенки: изсветли (+) / задълбочи (−)", "Отблясъци: усили (+) / приглуши (−)",
            "Студено (−) ↔ топло (+)", "Гланц", "Обем: плавни преходи на светлината", "Плавност на мускулите в покой",
            "Опорен среден тон (за контраста)", "Средни тонове (гама)", "Черно: колко светло е най-тъмното",
            "Бяло: таван на най-светлото", "Фин детайл / острота", "Зелено (−) ↔ лилаво (+)", "Оттенък (цвят)",
            "Сила на оттенъка", "Гланцът започва от тон", "Острота на гланца", "Светъл кант по контура",
            "Цвят на канта", "Плътност на тялото (по-малко = прозрачно)", "Ръбовете остават плътни (стъкло)",
            "Тъмно стъкло: потъмни тялото", "Яркост на мускулите", "Контраст на мускулите",
            "Сенки в цвета: колко светли (0 = черни)", "Релеф в цвета", "Отблясък в цвета", "Острота на отблясъка",
            "Плътност на цвета"};
    /** Ready looks: the factory one, the drawing untouched, black glass, hologram (the tuner page's). */
    static final String[] LOOKS = {"Фабричен", "Рисунката, без обработка", "Черно стъкло", "Холограма"};

    private FigureTuner() {}

    static float[] look(int i) {
        if (i == 0) return FigureMaterial.DEF.clone();
        float[] v = FigureMaterial.RAW.clone();
        if (i == 2) {
            set(v, new int[]{20, 21, 22, 1, 3, 5, 16, 17, 18, 19, 25, 27, 28},
                    new float[]{.35f, .85f, .75f, 1.3f, .2f, .6f, .55f, 3.5f, .45f, 195f, .15f, .4f, 2f});
        } else if (i == 3) {
            set(v, new int[]{20, 21, 22, 4, 14, 15, 5, 16, 17, 18, 19, 25, 27},
                    new float[]{.12f, 1f, .4f, -.4f, 200f, .5f, .25f, .6f, 3f, .9f, 195f, .25f, .3f});
        }
        return v;
    }

    private static void set(float[] v, int[] k, float[] x) {
        for (int j = 0; j < k.length; j++) v[k[j]] = x[j];
    }

    // ---------------------------------------------------------------- the card in Settings

    public static void attach(Activity a, View root) {
        try {
            if (a == null || !(root instanceof ViewGroup)) return;
            ViewGroup parent = XemsUi.scrollContent(a, root);
            if (parent == null) return;
            View old = parent.findViewWithTag(TAG);
            if (old != null && old.getParent() instanceof ViewGroup) ((ViewGroup) old.getParent()).removeView(old);
            XemsUi.init(a);
            LinearLayout card = XemsUi.card(a);
            card.setTag(TAG);
            LinearLayout row = XemsUi.horizontal(a);
            row.setGravity(Gravity.CENTER_VERTICAL);
            LinearLayout texts = XemsUi.vertical(a);
            texts.addView(XemsUi.text(a, "Вид на фигурите", 22, XemsUi.TEXT, true));
            TextView hint = XemsUi.text(a, FigureMaterial.custom(a)
                    ? "Твой материал — така изглеждат телата на „Фокус“ и в Deep Wave."
                    : "Материал, светлина и цвят на телата на „Фокус“ и в Deep Wave.", 14, XemsUi.MUTED, false);
            hint.setPadding(0, XemsUi.dp(a, 6), 0, 0);
            texts.addView(hint);
            row.addView(texts, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            TextView open = XemsUi.button(a, "Настрой", XemsUi.SECONDARY);
            open.setOnClickListener(new Open(a));
            LinearLayout.LayoutParams ol = new LinearLayout.LayoutParams(XemsUi.dp(a, 180), XemsUi.dp(a, 50));
            ol.leftMargin = XemsUi.dp(a, 16);
            row.addView(open, ol);
            card.addView(row);
            parent.addView(card, XemsUi.matchWrap(a, 28));
        } catch (Throwable t) {
            XemsGuard.report("FigureTuner.attach", t);
        }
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
                XemsGuard.report("FigureTuner.open", t);
            }
        }
    }

    // ---------------------------------------------------------------- the page

    static final class Sheet {
        final Activity a;
        final XemsUi.Shell sh;
        final Preview pv;
        final LinearLayout controls;
        final boolean[] open = new boolean[GROUP.length];
        final TextView[] values = new TextView[FigureMaterial.KEYS.length];
        final SeekBar[] bars = new SeekBar[FigureMaterial.KEYS.length];
        final TextView[] lookChips = new TextView[LOOKS.length];
        TextView female, male, zones;

        Sheet(Activity a) {
            this.a = a;
            XemsUi.init(a);
            FigureMaterial.ensure(a);
            open[0] = true;
            sh = XemsUi.shell(a, "Вид на фигурите", "Местиш плъзгача — фигурите се сменят веднага. Важи за „Фокус“ и Deep Wave на този таблет.", 1400);
            XemsUi.fullScreen(sh);
            // the page: [the figures | the sliders], each side its own height (the sliders scroll, the figures stay)
            LinearLayout page = XemsUi.horizontal(a);
            page.setGravity(Gravity.TOP);
            page.setPadding(XemsUi.dp(a, 22), XemsUi.dp(a, 4), XemsUi.dp(a, 22), 0);
            LinearLayout left = XemsUi.vertical(a);
            LinearLayout bar = XemsUi.horizontal(a);
            female = XemsUi.chip(a, "Жена", true, XemsUi.ACCENT);
            male = XemsUi.chip(a, "Мъж", false, XemsUi.ACCENT);
            zones = XemsUi.chip(a, "Работещи зони", true, XemsUi.ACCENT);
            female.setOnClickListener(new Act(this, Act.FEMALE, 0));
            male.setOnClickListener(new Act(this, Act.MALE, 0));
            zones.setOnClickListener(new Act(this, Act.ZONES, 0));
            XemsUi.addChip(a, bar, female);
            XemsUi.addChip(a, bar, male);
            XemsUi.addChip(a, bar, zones);
            left.addView(bar);
            pv = new Preview(a);
            LinearLayout.LayoutParams pl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
            pl.topMargin = XemsUi.dp(a, 10);
            pl.bottomMargin = XemsUi.dp(a, 6);
            left.addView(pv, pl);
            page.addView(left, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1.15f));
            ScrollView sc = new ScrollView(a);
            sc.setVerticalScrollBarEnabled(true);
            controls = XemsUi.vertical(a);
            controls.setPadding(XemsUi.dp(a, 4), 0, XemsUi.dp(a, 8), XemsUi.dp(a, 16));
            sc.addView(controls);
            LinearLayout.LayoutParams sl = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f);
            sl.leftMargin = XemsUi.dp(a, 22);
            page.addView(sc, sl);
            // the page takes the shell's scrolling body's place (two scrolls in one would fight)
            ViewGroup root = (ViewGroup) sh.scroll.getParent();
            int at = root.indexOfChild(sh.scroll);
            root.removeView(sh.scroll);
            root.addView(page, at, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
            renderControls();
            TextView reset = XemsUi.button(a, "Върни фабричния вид", XemsUi.SECONDARY);
            reset.setOnClickListener(new Act(this, Act.LOOK, 0));
            TextView done = XemsUi.button(a, "Готово", XemsUi.PRIMARY);
            done.setOnClickListener(new Act(this, Act.DONE, 0));
            sh.footer.addView(reset);
            sh.footer.addView(XemsUi.spacer(a));
            sh.footer.addView(done);
        }

        void show() {
            sh.dialog.show();
        }

        void renderControls() {
            controls.removeAllViews();
            controls.addView(XemsUi.label(a, "Готов вид — после доизпипай с плъзгачите"));
            LinearLayout[] holder = new LinearLayout[1];
            HorizontalScrollView hs = XemsUi.chipRow(a, holder);
            for (int i = 0; i < LOOKS.length; i++) {
                lookChips[i] = XemsUi.chip(a, LOOKS[i], false, XemsUi.ACCENT);
                lookChips[i].setOnClickListener(new Act(this, Act.LOOK, i));
                XemsUi.addChip(a, holder[0], lookChips[i]);
            }
            controls.addView(hs);
            for (int g = 0; g < GROUP.length; g++) {
                if (g == 1) {
                    TextView more = XemsUi.text(a, "По-фини настройки — само ако основните не стигат", 13,
                            XemsUi.HINT, false);
                    more.setPadding(0, XemsUi.dp(a, 18), 0, 0);
                    controls.addView(more);
                }
                TextView head = XemsUi.text(a, (open[g] ? "▾  " : "▸  ") + GROUP[g], 17, XemsUi.TEXT, true);
                head.setPadding(0, XemsUi.dp(a, 14), 0, XemsUi.dp(a, 6));
                head.setOnClickListener(new Act(this, Act.GROUP, g));
                controls.addView(head, XemsUi.matchWrap(a, 0));
                if (!open[g]) continue;
                for (int k : IN[g]) controls.addView(row(k), XemsUi.matchWrap(a, 4));
            }
        }

        View row(int k) {
            LinearLayout r = XemsUi.vertical(a);
            LinearLayout top = XemsUi.horizontal(a);
            top.addView(XemsUi.text(a, LABEL[k], 14, XemsUi.TEXT, false),
                    new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            values[k] = XemsUi.text(a, fmt(FigureMaterial.P[k]), 13, XemsUi.MUTED, false);
            top.addView(values[k]);
            r.addView(top);
            SeekBar sb = new SeekBar(a);
            sb.setMax(1000);
            sb.setProgress(toBar(k, FigureMaterial.P[k]));
            try {
                sb.setProgressTintList(ColorStateList.valueOf(XemsUi.ACCENT));
                sb.setThumbTintList(ColorStateList.valueOf(XemsUi.ACCENT));
                sb.setProgressBackgroundTintList(ColorStateList.valueOf(XemsUi.STROKE));
            } catch (Throwable ignored) {
            }
            sb.setOnSeekBarChangeListener(new Slide(this, k));
            bars[k] = sb;
            r.addView(sb, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, XemsUi.dp(a, 40)));
            return r;
        }

        static int toBar(int k, float v) {
            float lo = FigureMaterial.MIN[k], hi = FigureMaterial.MAX[k];
            return Math.round((v - lo) / (hi - lo) * 1000f);
        }

        static float fromBar(int k, int p) {
            float lo = FigureMaterial.MIN[k], hi = FigureMaterial.MAX[k];
            return lo + (hi - lo) * p / 1000f;
        }

        static String fmt(float v) {
            return Math.abs(v) >= 10 ? String.valueOf(Math.round(v)) : String.format(java.util.Locale.US, "%.2f", v);
        }

        void useLook(int i) {
            FigureMaterial.use(a, look(i));
            for (int k = 0; k < bars.length; k++) {
                if (bars[k] != null) bars[k].setProgress(toBar(k, FigureMaterial.P[k]));
                if (values[k] != null) values[k].setText(fmt(FigureMaterial.P[k]));
            }
            pv.changed();
        }
    }

    /** A chip's selected state (as XemsUi.chip draws it). */
    static void sel(TextView t, boolean on) {
        Context c = t.getContext();
        float r = XemsUi.dp(c, 18);
        t.setTextColor(on ? XemsUi.ACCENT : XemsUi.TEXT);
        t.setTypeface(null, on ? android.graphics.Typeface.BOLD : android.graphics.Typeface.NORMAL);
        t.setBackgroundDrawable(on ? XemsUi.rounded(XemsUi.alpha(XemsUi.ACCENT, 0x2A), r,
                XemsUi.alpha(XemsUi.ACCENT, 0xCC), XemsUi.dp(c, 1.5f))
                : XemsUi.rounded(XemsUi.SURFACE, r, XemsUi.STROKE, XemsUi.dp(c, 1)));
    }

    static final class Slide implements SeekBar.OnSeekBarChangeListener {
        final Sheet s;
        final int k;

        Slide(Sheet s, int k) {
            this.s = s;
            this.k = k;
        }

        @Override
        public void onProgressChanged(SeekBar b, int p, boolean user) {
            if (!user) return;
            FigureMaterial.setLive(k, Sheet.fromBar(k, p));
            s.values[k].setText(Sheet.fmt(FigureMaterial.P[k]));
            s.pv.changed();
        }

        @Override
        public void onStartTrackingTouch(SeekBar b) {
        }

        @Override
        public void onStopTrackingTouch(SeekBar b) {
            FigureMaterial.save(s.a);
        }
    }

    static final class Act implements View.OnClickListener {
        static final int FEMALE = 0, MALE = 1, ZONES = 2, LOOK = 3, GROUP = 4, DONE = 5;
        final Sheet s;
        final int what, arg;

        Act(Sheet s, int what, int arg) {
            this.s = s;
            this.what = what;
            this.arg = arg;
        }

        @Override
        public void onClick(View v) {
            try {
                if (what == FEMALE || what == MALE) {
                    s.pv.setFemale(what == FEMALE);
                    sel(s.female, what == FEMALE);
                    sel(s.male, what == MALE);
                } else if (what == ZONES) {
                    s.pv.zones = !s.pv.zones;
                    sel(s.zones, s.pv.zones);
                    s.pv.changed();
                } else if (what == LOOK) {
                    s.useLook(arg);
                } else if (what == GROUP) {
                    s.open[arg] = !s.open[arg];
                    s.renderControls();
                } else if (what == DONE) {
                    s.sh.dialog.dismiss();
                }
            } catch (Throwable t) {
                XemsGuard.report("FigureTuner.act", t);
            }
        }
    }

    // ---------------------------------------------------------------- the figures, as on the focus board

    static final class Preview extends View {
        static final int STEP = 2;          // half size: smooth enough on the tablet, fast while a slider moves
        static final int[] LIT = {2, 3, 9};  // abdomen, front thighs, glutes (R = channel + 1 in Deep Wave's map)
        final Paint paint = new Paint(Paint.FILTER_BITMAP_FLAG | Paint.ANTI_ALIAS_FLAG);
        final Paint bg = new Paint();
        final Paint line = new Paint(Paint.ANTI_ALIAS_FLAG);
        final RectF dst = new RectF();
        boolean female = true, zones = true, dirty = true;
        final FigureMaterial.Src[] src = new FigureMaterial.Src[2];
        final int[][] map = new int[2][];
        final Bitmap[] bmp = new Bitmap[2];
        int[] px;

        Preview(Context c) {
            super(c);
            line.setColor(0x5534C3E0);
            line.setStrokeWidth(XemsUi.dp(c, 1.5f));
            load();
        }

        void setFemale(boolean f) {
            female = f;
            load();
            changed();
        }

        void changed() {
            dirty = true;
            invalidate();
        }

        void load() {
            String sex = female ? "female" : "male";
            String[] side = {"_front", "_back"};
            for (int i = 0; i < 2; i++) {
                String key = sex + side[i];
                src[i] = FigureMaterial.src(getContext(), key);
                map[i] = null;
                try {
                    java.io.InputStream in = getContext().getAssets().open("xems/deepwave/" + key + "-idx.webp");
                    BitmapFactory.Options o = new BitmapFactory.Options();
                    o.inScaled = false;
                    o.inPremultiplied = false;
                    Bitmap m = BitmapFactory.decodeStream(in, null, o);
                    in.close();
                    if (m != null && src[i] != null && m.getWidth() == src[i].w && m.getHeight() == src[i].h) {
                        int[] all = new int[m.getWidth() * m.getHeight()];
                        m.getPixels(all, 0, m.getWidth(), 0, 0, m.getWidth(), m.getHeight());
                        map[i] = all;
                    }
                    if (m != null) m.recycle();
                } catch (Throwable ignored) {
                }
                if (bmp[i] != null) bmp[i].recycle();
                bmp[i] = null;
            }
        }

        void paintAll() {
            int col = female ? 0xFFD64AD6 : 0xFF00C8E6;
            for (int i = 0; i < 2; i++) {
                FigureMaterial.Src s = src[i];
                if (s == null) continue;
                int ow = s.w / STEP, oh = s.h / STEP;
                if (px == null || px.length < ow * oh) px = new int[ow * oh];
                FigureMaterial.render(s, FigureMaterial.P, STEP, px);
                int[] m = map[i];
                if (zones && m != null) {
                    for (int y = 0; y < oh; y++) {
                        for (int x = 0; x < ow; x++) {
                            int q = m[(y * STEP) * s.w + x * STEP];
                            int r = (q >> 16) & 0xFF;
                            if (r != LIT[0] && r != LIT[1] && r != LIT[2]) continue;
                            float cov = (q & 0xFF) / 255f;
                            if (cov <= 0f) continue;
                            int z = FigureMaterial.shade(col, ((q >> 8) & 0xFF) / 255f, 255);
                            float b = cov * ((z >>> 24) / 255f);
                            int o = px[y * ow + x];
                            float oa = (o >>> 24) / 255f;
                            float na = oa * (1 - b) + b;
                            int rr = mixc((o >> 16) & 0xFF, oa, (z >> 16) & 0xFF, b, na);
                            int gg = mixc((o >> 8) & 0xFF, oa, (z >> 8) & 0xFF, b, na);
                            int bb = mixc(o & 0xFF, oa, z & 0xFF, b, na);
                            px[y * ow + x] = ((int) (na * 255 + .5f) << 24) | (rr << 16) | (gg << 8) | bb;
                        }
                    }
                }
                if (bmp[i] == null || bmp[i].getWidth() != ow || bmp[i].getHeight() != oh) {
                    if (bmp[i] != null) bmp[i].recycle();
                    bmp[i] = Bitmap.createBitmap(ow, oh, Bitmap.Config.ARGB_8888);
                }
                bmp[i].setPixels(px, 0, ow, 0, 0, ow, oh);
            }
        }

        private static int mixc(int a, float aa, int b, float ba, float na) {
            if (na <= 0f) return 0;
            return Math.max(0, Math.min(255, (int) ((a * aa * (1 - ba) + b * ba) / na + .5f)));
        }

        @Override
        protected void onDraw(Canvas c) {
            int w = getWidth(), h = getHeight();
            if (w <= 0 || h <= 0) return;
            // the focus board's navy, its cyan guide lines
            bg.setShader(new LinearGradient(0, 0, 0, h, 0xFF11233B, 0xFF0A1628, Shader.TileMode.CLAMP));
            float rad = XemsUi.dp(getContext(), 18);
            c.drawRoundRect(new RectF(0, 0, w, h), rad, rad, bg);
            for (int k = 1; k <= 4; k++) {
                float y = h * (0.06f + 0.22f * k);
                c.drawLine(rad, y, w - rad, y, line);
            }
            if (dirty) {
                dirty = false;
                try {
                    paintAll();
                } catch (Throwable t) {
                    XemsGuard.report("FigureTuner.paint", t);
                }
            }
            float fh = h * 0.94f, top = h * 0.03f;
            for (int i = 0; i < 2; i++) {
                if (bmp[i] == null) continue;
                float fw = fh * bmp[i].getWidth() / bmp[i].getHeight();
                float cx = w * (i == 0 ? 0.29f : 0.71f);
                dst.set(cx - fw / 2, top, cx + fw / 2, top + fh);
                c.drawBitmap(bmp[i], null, dst, paint);
            }
        }
    }
}
