package com.isaigu.gymapp.ai;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.graphics.drawable.GradientDrawable;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.isaigu.gymapp.bean.TrainUser;
import com.isaigu.gymapp.train.model.TrainItem;
import com.isaigu.gymapp.wearable.ClientSort;
import com.isaigu.gymapp.wearable.NextClient;
import com.isaigu.gymapp.wearable.SearchPad;
import com.isaigu.gymapp.widget.XemsGuard;
import com.isaigu.gymapp.widget.XemsSearch;
import com.isaigu.gymapp.widget.XemsUi;

import java.util.List;
import java.util.Locale;

/**
 * The focus board's client menu (owner, 1.1.636): ▾ beside the client's name opens it under the chip — another client
 * on this suit in one tap. Order: Demo always first; today's bookings from the calendar in their order (⏰ time, ✓ when
 * already trained); then everyone else by the client list's order and filters (one tap on the order chips changes it
 * for every list). A search field on top (our own keyboard, SearchPad). A layer in the activity's content (not a
 * focusable popup — UI-PITFALLS 2.4), a tap outside closes it. Loading = NextClient.swap (last settings).
 * Admin tablet (1.1.637): "Костюм [XEMS] [X-Body]" under the search — the suit's standard, one tap
 * (bodytech/SuitStandard.chooser, absent on a locked tablet).
 */
public final class FocusClients {
    private static final String TAG = "xems_focus_clients";

    private static FrameLayout layer;
    private static TrainItem item;
    private static List<ClientSort.Entry> all;
    private static LinearLayout list;
    private static LinearLayout sorts;
    private static EditText query;

    private FocusClients() {}

    static Activity activity(Context c) {
        while (c instanceof ContextWrapper) {
            if (c instanceof Activity) {
                return (Activity) c;
            }
            c = ((ContextWrapper) c).getBaseContext();
        }
        return null;
    }

    static boolean isOpen() {
        return layer != null && layer.getParent() != null;
    }

    static void close() {
        try {
            if (layer != null && layer.getParent() instanceof ViewGroup) {
                ((ViewGroup) layer.getParent()).removeView(layer);
            }
        } catch (Throwable ignored) {
        }
        layer = null;
        list = null;
        sorts = null;
        query = null;
        all = null;
    }

    static void open(View anchor, TrainItem it) {
        try {
            if (isOpen()) {
                close();
                return;
            }
            Activity a = activity(anchor.getContext());
            ViewGroup content = a != null ? (ViewGroup) a.findViewById(android.R.id.content) : null;
            if (content == null || it == null || it.data == null) {
                return;
            }
            item = it;
            Context c = a;
            XemsUi.init(c);
            layer = new FrameLayout(c);
            layer.setTag(TAG);
            layer.setBackgroundColor(0x33000000);
            layer.setClickable(true);
            layer.setOnClickListener(new Outside());

            LinearLayout card = XemsUi.vertical(c);
            card.setClickable(true);
            int pad = XemsUi.dp(c, 10);
            card.setPadding(pad, pad, pad, pad);
            card.setBackgroundDrawable(XemsUi.rounded(XemsUi.mix(XemsUi.BG, XemsUi.SURFACE, 0.6f), XemsUi.dp(c, 18),
                    XemsUi.STROKE, XemsUi.dp(c, 1)));
            card.setElevation(XemsUi.dp(c, 12));

            // head: search + close
            LinearLayout head = XemsUi.horizontal(c);
            head.setGravity(Gravity.CENTER_VERTICAL);
            query = new EditText(c);
            query.setHint(AiText.t("🔍  Търси клиент…", "🔍  Find a client…"));
            query.setHintTextColor(XemsUi.HINT);
            query.setTextColor(XemsUi.TEXT);
            query.setTextSize(15);
            query.setSingleLine(true);
            query.setPadding(XemsUi.dp(c, 14), 0, XemsUi.dp(c, 14), 0);
            query.setBackgroundDrawable(XemsUi.rounded(XemsUi.SURFACE, XemsUi.dp(c, 12), XemsUi.STROKE,
                    XemsUi.dp(c, 1)));
            SearchPad.attachUsers(query);
            query.addTextChangedListener(new Typed());
            head.addView(query, new LinearLayout.LayoutParams(0, XemsUi.dp(c, 44), 1f));
            TextView x = XemsUi.text(c, "✕", 17, XemsUi.MUTED, true);
            x.setGravity(Gravity.CENTER);
            x.setContentDescription(AiText.t("Затвори", "Close"));
            x.setOnClickListener(new Outside());
            XemsUi.pressable(x);
            LinearLayout.LayoutParams xl = new LinearLayout.LayoutParams(XemsUi.dp(c, 44), XemsUi.dp(c, 44));
            xl.leftMargin = XemsUi.dp(c, 4);
            head.addView(x, xl);
            card.addView(head);

            // the suit's standard, one tap, preselected (owner, 1.1.637): admin tablet only — chooser() is null on a
            // locked one; the tap sets this suit's standard at once, the client is then picked below
            View std = com.isaigu.gymapp.bodytech.SuitStandard.chooser(c, it.data.macAddress, it);
            if (std != null) {
                card.addView(std, XemsUi.matchWrap(c, 8));
            }

            // order: one tap, the same setting as the client list
            sorts = XemsUi.horizontal(c);
            sorts.setGravity(Gravity.CENTER_VERTICAL);
            card.addView(sorts, XemsUi.matchWrap(c, 8));
            paintSorts();

            ScrollView sv = new ScrollView(c);
            sv.setOverScrollMode(View.OVER_SCROLL_NEVER);
            sv.setVerticalScrollBarEnabled(false);
            list = XemsUi.vertical(c);
            sv.addView(list);
            LinearLayout.LayoutParams sl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
            sl.topMargin = XemsUi.dp(c, 8);
            card.addView(sv, sl);

            // under the chip, as wide as fits
            int[] at = new int[2];
            int[] base = new int[2];
            anchor.getLocationInWindow(at);
            content.getLocationInWindow(base);
            int cw = content.getWidth();
            int ch = content.getHeight();
            int w = Math.min(XemsUi.dp(c, 470), cw - XemsUi.dp(c, 16));
            int left = Math.max(XemsUi.dp(c, 8), Math.min(at[0] - base[0], cw - w - XemsUi.dp(c, 8)));
            int top = at[1] - base[1] + anchor.getHeight() + XemsUi.dp(c, 6);
            int h = Math.max(XemsUi.dp(c, 240), Math.min(XemsUi.dp(c, 560), ch - top - XemsUi.dp(c, 12)));
            FrameLayout.LayoutParams cl = new FrameLayout.LayoutParams(w, h);
            cl.leftMargin = left;
            cl.topMargin = Math.min(top, Math.max(0, ch - h - XemsUi.dp(c, 8)));
            layer.addView(card, cl);
            content.addView(layer, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT));
            load();
            card.setAlpha(0f);
            card.setTranslationY(-XemsUi.dp(c, 8));
            card.animate().alpha(1f).translationY(0f).setDuration(140).start();
        } catch (Throwable t) {
            XemsGuard.report("FocusClients.open", t);
            close();
        }
    }

    private static long ownId() {
        TrainUser u = item != null && item.data != null ? item.data.trainUser : null;
        return u != null ? u.id : Long.MIN_VALUE;
    }

    private static void load() {
        Context c = list.getContext();
        all = ClientSort.board(c.getApplicationContext(), ownId());
        fill();
    }

    private static void paintSorts() {
        Context c = sorts.getContext();
        sorts.removeAllViews();
        int now = ClientSort.sortOf(c);
        TextView lab = XemsUi.text(c, AiText.t("Подреди:", "Order:"), 12.5f, XemsUi.MUTED, false);
        lab.setPadding(XemsUi.dp(c, 4), 0, XemsUi.dp(c, 6), 0);
        sorts.addView(lab);
        for (int i = 0; i < 4; i++) {
            TextView k = XemsUi.chip(c, ClientSort.sortLabel(i), i == now, XemsUi.ACCENT);
            k.setGravity(Gravity.CENTER);
            k.setPadding(XemsUi.dp(c, 12), 0, XemsUi.dp(c, 12), 0);
            k.setOnClickListener(new SortPick(i));
            XemsUi.pressable(k);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                    XemsUi.dp(c, 34));
            lp.rightMargin = XemsUi.dp(c, 6);
            sorts.addView(k, lp);
        }
        int f = ClientSort.filtersOn(c);
        if (f > 0) {
            TextView fl = XemsUi.text(c, AiText.t("филтри: " + f, "filters: " + f), 12, XemsUi.GO_TEXT, true);
            fl.setPadding(XemsUi.dp(c, 4), 0, 0, 0);
            sorts.addView(fl);
        }
    }

    private static void fill() {
        if (list == null || all == null) {
            return;
        }
        Context c = list.getContext();
        list.removeAllViews();
        String q = query != null ? query.getText().toString().trim() : "";
        long own = ownId();
        int group = -1;
        int n = 0;
        for (int i = 0; i < all.size(); i++) {
            ClientSort.Entry e = all.get(i);
            String name = ClientSort.nameOf(e.user);
            if (q.length() > 0 && !e.demo && !XemsSearch.matches(name, q)) {
                continue;
            }
            if (e.group != group && e.group > 0) {
                String t = e.group == 1 ? AiText.t("ДНЕС ПО ЗАПИСВАНЕ", "TODAY'S BOOKINGS")
                        : q.length() > 0 ? AiText.t("НАМЕРЕНИ", "FOUND")
                        : AiText.t("ВСИЧКИ КЛИЕНТИ", "ALL CLIENTS");
                TextView h = XemsUi.text(c, t, 11.5f, XemsUi.MUTED, true);
                h.setLetterSpacing(0.08f);
                h.setPadding(XemsUi.dp(c, 8), XemsUi.dp(c, n == 0 ? 2 : 12), 0, XemsUi.dp(c, 4));
                list.addView(h);
            }
            group = e.group;
            list.addView(row(c, e, name, e.user.id == own), XemsUi.matchWrap(c, 2));
            n++;
        }
        if (n == 0 || n == 1 && all.size() > 0 && all.get(0).demo && q.length() > 0) {
            TextView none = XemsUi.text(c, AiText.t("Няма такъв клиент", "No such client"), 14, XemsUi.MUTED, false);
            none.setPadding(XemsUi.dp(c, 8), XemsUi.dp(c, 12), 0, 0);
            list.addView(none);
        }
    }

    private static View row(Context c, ClientSort.Entry e, String name, boolean own) {
        LinearLayout r = XemsUi.horizontal(c);
        r.setGravity(Gravity.CENTER_VERTICAL);
        r.setPadding(XemsUi.dp(c, 8), XemsUi.dp(c, 7), XemsUi.dp(c, 12), XemsUi.dp(c, 7));
        float rad = XemsUi.dp(c, 12);
        boolean dim = e.group == 1 && e.done;
        r.setBackgroundDrawable(XemsUi.ripple(own ? XemsUi.rounded(XemsUi.alpha(XemsUi.ACCENT, 0x24), rad,
                XemsUi.ACCENT, XemsUi.dp(c, 1)) : XemsUi.rounded(0x00000000, rad, 0, 0), XemsUi.TEXT, rad));

        TextView disc = XemsUi.text(c, e.demo ? "D" : name.length() > 0 ? name.substring(0, 1).toUpperCase() : "?", 15,
                XemsUi.TEXT, true);
        disc.setGravity(Gravity.CENTER);
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        int tint = e.demo ? XemsUi.MUTED : e.group == 1 ? XemsUi.ACCENT : XemsUi.HINT;
        g.setColor(XemsUi.alpha(tint, 0x40));
        g.setStroke(XemsUi.dp(c, 1), tint);
        disc.setBackgroundDrawable(g);
        r.addView(disc, new LinearLayout.LayoutParams(XemsUi.dp(c, 36), XemsUi.dp(c, 36)));

        LinearLayout words = XemsUi.vertical(c);
        words.setPadding(XemsUi.dp(c, 12), 0, XemsUi.dp(c, 8), 0);
        TextView nm = XemsUi.text(c, e.demo ? AiText.t("Демо", "Demo") : name, 16, dim ? XemsUi.MUTED : XemsUi.TEXT,
                true);
        nm.setSingleLine(true);
        nm.setEllipsize(android.text.TextUtils.TruncateAt.END);
        words.addView(nm);
        TextView sub = XemsUi.text(c, subline(e), 12, XemsUi.MUTED, false);
        sub.setSingleLine(true);
        words.addView(sub);
        r.addView(words, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        String tail = own ? AiText.t("✓ в костюма", "✓ on the suit") : e.group == 1 ? (e.done ? "✓ " : "⏰ ") + hm(e.at)
                : "";
        if (tail.length() > 0) {
            TextView t = XemsUi.text(c, tail, 13.5f, own || !e.done ? XemsUi.ACCENT : XemsUi.MUTED, true);
            r.addView(t);
        }
        r.setClickable(true);
        r.setOnClickListener(new Pick(e.user, own));
        XemsUi.pressable(r);
        return r;
    }

    private static String subline(ClientSort.Entry e) {
        if (e.demo) {
            return AiText.t("пробна тренировка, без клиент", "a try-out, no client");
        }
        if (e.last <= 0) {
            return AiText.t("още без тренировка", "no training yet");
        }
        String d = new java.text.SimpleDateFormat("d MMM", AiText.bg() ? new Locale("bg", "BG") : Locale.US)
                .format(new java.util.Date(e.last));
        return AiText.t("последна " + d + " · " + e.count + " трен.", "last " + d + " · " + e.count + " sessions");
    }

    private static String hm(long ms) {
        return new java.text.SimpleDateFormat("HH:mm", Locale.US).format(new java.util.Date(ms));
    }

    // ================================================================ listeners

    static final class Outside implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            close();
        }
    }

    static final class Typed implements TextWatcher {
        @Override
        public void beforeTextChanged(CharSequence s, int a, int b, int c) {
        }

        @Override
        public void onTextChanged(CharSequence s, int a, int b, int c) {
        }

        @Override
        public void afterTextChanged(Editable s) {
            fill();
        }
    }

    static final class SortPick implements View.OnClickListener {
        private final int sort;

        SortPick(int sort) {
            this.sort = sort;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            ClientSort.setSort(v.getContext(), sort);
            paintSorts();
            load();
        }
    }

    static final class Pick implements View.OnClickListener {
        private final TrainUser user;
        private final boolean own;

        Pick(TrainUser user, boolean own) {
            this.user = user;
            this.own = own;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            if (own) {
                close();
                return;
            }
            Activity a = activity(v.getContext());
            TrainItem it = item;
            String why = NextClient.swap(a, it, user);
            close();
            if (why != null) {
                FocusBoard.say(why);
                return;
            }
            FocusBoard.say(AiText.t("В костюма: ", "On the suit: ") + ClientSort.nameOf(user));
            FocusBoard.clientSwapped();
        }
    }
}
