package com.isaigu.gymapp.widget;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.net.Uri;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

/**
 * Settings card "Tablet and data": the mode (admin setup / user), the profile key, the suits, the arms channel
 * (the arms and calves strength sliders, 5 … 100 % of the other channels — in user mode too), export / import of the tablet's data and the one-way
 * "Finish setup".
 */
public final class XemsLocalSection {
    private static final String TAG = "xems_local_section";
    public static final int REQ_EXPORT = 0x7E01;
    public static final int REQ_IMPORT = 0x7E02;

    private XemsLocalSection() {}

    public static void attach(Activity activity, View root) {
        try {
            build(activity, root);
        } catch (Throwable t) {
            android.util.Log.e("xems_local", "attach failed", t);
        }
        XemsLocalGate.attach(activity, root);
    }

    public static boolean onActivityResult(Activity activity, int requestCode, int resultCode, Intent data) {
        if (resultCode != Activity.RESULT_OK || data == null || data.getData() == null) {
            return false;
        }
        Uri uri = data.getData();
        if (requestCode == REQ_EXPORT) {
            return XemsLocalStore.exportBackup(activity, uri);
        }
        if (requestCode == REQ_IMPORT) {
            return XemsLocalStore.importBackup(activity, uri);
        }
        return false;
    }

    private static void build(final Activity a, final View root) {
        if (a == null || !(root instanceof ViewGroup)) {
            return;
        }
        ViewGroup parent = findScrollContent((ViewGroup) root);
        if (parent == null) {
            return;
        }
        View old = parent.findViewWithTag(TAG);
        if (old != null && old.getParent() instanceof ViewGroup) {
            ((ViewGroup) old.getParent()).removeView(old);
        }
        final boolean setup = XemsLocalStore.isAdminSession();
        LinearLayout card = new LinearLayout(a);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setTag(TAG);
        int pad = dp(a, 16);
        card.setPadding(pad, pad, pad, pad);
        card.setBackgroundColor(0xFF1E1E1E);

        card.addView(text(a, tr("Таблет и данни", "Tablet and data"), 20, true), matchWrap(a, 8));

        TextView mode = text(a, setup
                ? tr("Режим: НАСТРОЙКА (админ)", "Mode: SETUP (admin)")
                : tr("Режим: потребител", "Mode: user"), 14, true);
        mode.setTextColor(setup ? 0xFFFFB74D : 0xFF81C784);
        card.addView(mode, matchWrap(a, 4));

        if (setup) {                                    // a locked tablet shows nothing of the profile and the suits
            int paired = XemsLocalStore.pairedCount(a);
            int server = XemsLicense.allowedEms() != null ? XemsLicense.allowedEms().size() : 0;
            String key = XemsLicense.key();
            String profile = key == null || key.length() == 0
                    ? tr("Профил: няма ключ (въведи го в „Достъп и лиценз“).",
                         "Profile: no key (enter it under Access and licence).")
                    : tr("Профил: ключ …", "Profile: key …") + key.substring(Math.max(0, key.length() - 4));
            TextView info = text(a, profile + "\n"
                    + tr("Костюми: ", "Suits: ") + paired + tr(" сдвоени на таблета, ", " paired on this tablet, ")
                    + server + tr(" от сървъра.", " from the server."), 13, false);
            info.setTextColor(0xFFB0B0B0);
            card.addView(info, matchWrap(a, 8));

        }

        LinearLayout row = new LinearLayout(a);
        row.setOrientation(LinearLayout.HORIZONTAL);
        if (setup) {                                    // data export / import: the admin's setup only (owner, 2026-11-26)
            Button exportBtn = button(a, tr("Експорт", "Export"), 0xFF43A047);
            exportBtn.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    startExport(a);
                }
            });
            row.addView(exportBtn, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            Button importBtn = button(a, tr("Импорт", "Import"), 0xFF43A047);
            importBtn.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    startImport(a);
                }
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            lp.leftMargin = dp(a, 8);
            row.addView(importBtn, lp);
        } else {
            Button refreshBtn = button(a, tr("Обнови от сървъра", "Update from server"), 0xFF1E88E5);
            refreshBtn.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    XemsLicenseClient.refreshNow(a);
                    Toast.makeText(a, tr("Проверявам сървъра… отвори Настройки пак след малко.",
                            "Checking the server… reopen Settings in a moment."), Toast.LENGTH_LONG).show();
                }
            });
            row.addView(refreshBtn, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        }
        card.addView(row, matchWrap(a, 0));

        if (XemsLicense.token() != null && XemsLicense.token().length() > 0) {
            // the whole tablet on the server, for another tablet of the studio (owner, 1.1.685: XemsSnapshot)
            card.addView(text(a, "Всичко на сървъра", 15, true), matchWrap(a, 16));
            String last = XemsSnapshot.lastLine(a);
            TextView si = text(a, "Клиентите, историята, програмите и настройките се копират на сървъра сами. "
                    + "Нов таблет с ключа на студиото ги взима с едно докосване. Последно копие: "
                    + (last.length() > 0 ? last : "още няма") + ".", 12, false);
            si.setTextColor(0xFFB0B0B0);
            card.addView(si, matchWrap(a, 2));
            LinearLayout sr = new LinearLayout(a);
            sr.setOrientation(LinearLayout.HORIZONTAL);
            Button upBtn = button(a, "Качи копие сега", 0xFF1E88E5);
            upBtn.setOnClickListener(new SnapUp(a, root));
            sr.addView(upBtn, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            if (setup) {                               // replacing the tablet's data: the admin's setup only
                Button take = button(a, "Вземи всичко от друг таблет на студиото", 0xFF00ACC1);
                take.setOnClickListener(new SnapTake(a));
                LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.6f);
                tl.leftMargin = dp(a, 8);
                sr.addView(take, tl);
            }
            card.addView(sr, matchWrap(a, 8));
        }

        if (setup || XemsDwMode.visible(a)) {
            // Deep Wave on this tablet, one tap (owner, 1.1.683): the studio's Deep Wave tablet is set here, and every
            // suit it connects is allowed at once — nothing to do on the server
            card.addView(text(a, "Deep Wave на този таблет", 15, true), matchWrap(a, 16));
            int cur = XemsDwMode.mode(a);
            TextView dwInfo = text(a, cur == XemsDwMode.STUDIO
                    ? "Клиенти, Deep Wave и Настройки. Отваря Deep Wave; устройството се свързва от самия Deep Wave."
                    : cur == XemsDwMode.ONLY
                    ? "Таблетът отваря направо Deep Wave. Всеки костюм, който свържеш, се разрешава веднага."
                    : cur == XemsDwMode.MENU ? "Deep Wave е в менюто, до другите режими."
                    : "Deep Wave не се показва.", 12, false);
            dwInfo.setTextColor(0xFFB0B0B0);
            card.addView(dwInfo, matchWrap(a, 2));
            LinearLayout dw = new LinearLayout(a);
            dw.setOrientation(LinearLayout.HORIZONTAL);
            String[] names = {"Без Deep Wave", "В менюто", "Само Deep Wave", "Студио"};
            for (int m = XemsDwMode.OFF; m <= XemsDwMode.STUDIO; m++) {
                Button b = button(a, (m == cur ? "✓  " : "") + names[m], m == cur ? 0xFF00ACC1 : 0xFF424242);
                b.setOnClickListener(new DwPick(a, root, m));
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                if (m > 0) lp.leftMargin = dp(a, 8);
                dw.addView(b, lp);
            }
            card.addView(dw, matchWrap(a, 8));
        }

        {
            // Arms and calves: how strong they are next to every other channel (owner, 2026-11-26). Right = the same.
            card.addView(text(a, tr("Ръце и прасци — сила спрямо другите канали", "Arms and calves — strength next to the other channels"),
                    15, true), matchWrap(a, 16));
            TextView explain = text(a, tr("Плъзгач вдясно = 100%: ръцете и прасците получават колкото всички други канали. "
                    + "По-наляво = по-слабо: на 50% същото число на плъзгача им дава половината от силата, която "
                    + "получават другите. Ръцете са много чувствителни — затова са на 10%, прасците на 50%.",
                    "Slider at the right = 100%: the arms and calves get what every other channel gets. Further "
                    + "left = weaker: at 50% the same number on the slider gives them half of what the others get. "
                    + "The arms are very sensitive — hence 10%, the calves 50%."), 12, false);
            explain.setTextColor(0xFFB0B0B0);
            card.addView(explain, matchWrap(a, 2));
            addDivider(a, card, DivSlider.ARMS);
            addDivider(a, card, DivSlider.CALF);
        }

        {
            // Version and "Check for Update": any tablet with internet can fetch any update by hand (owner, 2026-11-26)
            card.addView(text(a, tr("Версия и обновления", "Version and updates"), 15, true), matchWrap(a, 16));
            TextView ver = text(a, tr("Версия: ", "Version: ") + XemsLicenseClient.appName(a)
                    + tr(" · задължителните обновления се проверяват веднъж на 24 часа и се инсталират задължително.",
                            " · mandatory updates are checked once per 24 h and must be installed."), 12, false);
            ver.setTextColor(0xFFB0B0B0);
            card.addView(ver, matchWrap(a, 2));
            final TextView upStatus = text(a, "", 13, false);
            upStatus.setTextColor(0xFFFFFFFF);
            Button check = button(a, "Check for Update", 0xFF1E88E5);
            check.setOnClickListener(new CheckUpdate(a, upStatus));
            card.addView(check, matchWrap(a, 8));
            card.addView(upStatus, matchWrap(a, 4));
        }

        if (setup) {
            Button lock = button(a, tr("Край на настройката", "Finish setup"), 0xFFE53935);
            lock.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    confirmFinish(a, root);
                }
            });
            card.addView(lock, matchWrap(a, 12));
        }

        LinearLayout.LayoutParams cardLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        cardLp.topMargin = dp(a, 16);
        parent.addView(card, cardLp);
    }

    /** One of the three Deep Wave choices: kept, the bar rebuilt (XemsDwMode.onChange), the card redrawn. */
    static final class DwPick implements View.OnClickListener {
        private final Activity a;
        private final View root;
        private final int mode;

        DwPick(Activity a, View root, int mode) {
            this.a = a;
            this.root = root;
            this.mode = mode;
        }

        @Override
        public void onClick(View v) {
            if (mode != XemsDwMode.ONLY || XemsDwMode.mode(a) == XemsDwMode.ONLY) {
                XemsDwMode.set(a, mode);
                build(a, root);
                return;
            }
            // one question, then everything: the setup ends (if open) and Deep Wave opens
            new AlertDialog.Builder(a)
                    .setTitle("Таблет само за Deep Wave?")
                    .setMessage("Отваря се направо Deep Wave, другите режими се скриват. Костюмът, който свържеш, "
                            + "се разрешава сам. Целият таблет — със задържане на логото Deep Wave 5 секунди.")
                    .setPositiveButton("Да", new DwOnly(a, root))
                    .setNegativeButton("Отказ", null)
                    .show();
        }
    }

    static final class DwOnly implements DialogInterface.OnClickListener {
        private final Activity a;
        private final View root;

        DwOnly(Activity a, View root) {
            this.a = a;
            this.root = root;
        }

        @Override
        public void onClick(DialogInterface d, int which) {
            if (XemsLocalStore.isAdminSession()) XemsLocalStore.finishSetup();
            XemsDwMode.set(a, XemsDwMode.ONLY);
            attach(a, root);
        }
    }

    static final class SnapUp implements View.OnClickListener, Runnable {
        private final Activity a;
        private final View root;

        SnapUp(Activity a, View root) {
            this.a = a;
            this.root = root;
        }

        @Override
        public void onClick(View v) {
            XemsSnapshot.now(a, this);
        }

        @Override
        public void run() {
            build(a, root);                             // the "last copy" line
        }
    }

    static final class SnapTake implements View.OnClickListener {
        private final Activity a;

        SnapTake(Activity a) {
            this.a = a;
        }

        @Override
        public void onClick(View v) {
            XemsSnapshot.pick(a);
        }
    }

    static final class CheckUpdate implements View.OnClickListener {
        private final Activity a;
        private final TextView status;

        CheckUpdate(Activity a, TextView status) {
            this.a = a;
            this.status = status;
        }

        @Override
        public void onClick(View v) {
            XemsLicenseClient.manualCheck(a, status);
        }
    }

    static String fmt(float v) {
        float r = Math.round(v * 10f) / 10f;
        return r == (int) r ? String.valueOf((int) r) : String.valueOf(r).replace('.', ',');
    }

    /** The slider's stops, % of what the other channels get; weakest first, the last is 100% = 1:1. */
    static final int[] ARMS_PCT = {5, 8, 10, 12, 15, 20, 25, 30, 40, 50, 60, 75, 100};
    static final int[] CALF_PCT = {20, 25, 33, 40, 50, 60, 75, 100};

    private static void addDivider(Activity a, LinearLayout card, int kind) {
        int[] pcts = kind == DivSlider.ARMS ? ARMS_PCT : CALF_PCT;
        float cur = kind == DivSlider.ARMS ? XemsLicense.armsDivider() : XemsLicense.calfDivider();
        float curPct = 100f / Math.max(1f, cur);
        int at = 0;
        for (int i = 0; i < pcts.length; i++) {
            if (Math.abs(pcts[i] - curPct) < Math.abs(pcts[at] - curPct)) {
                at = i;
            }
        }
        card.addView(text(a, kind == DivSlider.ARMS ? tr("Ръце", "Arms") : tr("Прасци", "Calves"), 14, true), matchWrap(a, 12));
        TextView readout = text(a, "", 13, false);
        readout.setTextColor(0xFFFFFFFF);
        android.widget.SeekBar bar = new android.widget.SeekBar(a);
        bar.setMax(pcts.length - 1);
        bar.setProgress(at);
        card.addView(bar, matchWrap(a, 4));
        card.addView(readout, matchWrap(a, 2));
        DivSlider ds = new DivSlider(kind, pcts, readout);
        ds.show(at);
        bar.setOnSeekBarChangeListener(ds);
    }

    /** Slider → saved divider (100 / %) + the line under it: the share of the others' strength, and by width. */
    static final class DivSlider implements android.widget.SeekBar.OnSeekBarChangeListener {
        static final int ARMS = 0, CALF = 1;
        private final int kind;
        private final int[] pcts;
        private final TextView readout;

        DivSlider(int kind, int[] pcts, TextView readout) {
            this.kind = kind;
            this.pcts = pcts;
            this.readout = readout;
        }

        void show(int i) {
            int p = pcts[Math.max(0, Math.min(pcts.length - 1, i))];
            if (p >= 100) {
                readout.setText(tr("100% — колкото всички други канали", "100% — the same as every other channel"));
                return;
            }
            String line = p + tr("% от силата на другите канали", "% of the strength the other channels get");
            if (kind == ARMS) {
                int[] pws = {400, 250, 150, 100};
                StringBuilder b = new StringBuilder(tr("широк импулс 400 µs: ", "wide pulse 400 µs: ")).append(p).append('%');
                for (int k = 1; k < pws.length; k++) {
                    float share = 100f / com.isaigu.gymapp.train.utils.ChannelStrengthScale.armsDivider(pws[k], 100f / p);
                    b.append(" · ").append(pws[k]).append(" µs: ").append(Math.min(100, Math.round(share))).append('%');
                }
                line += "\n" + b + tr("\nПо-тесният импулс носи по-малко заряд, затова ръцете получават по-голям дял.",
                        "\nA narrower pulse carries less charge, so the arms get a bigger share.");
            }
            readout.setText(line);
        }

        @Override
        public void onProgressChanged(android.widget.SeekBar bar, int progress, boolean fromUser) {
            show(progress);
            if (fromUser) {
                float d = 100f / pcts[progress];
                if (kind == ARMS) {
                    XemsLicense.setArmsDivider(d);
                } else {
                    XemsLicense.setCalfDivider(d);
                }
            }
        }

        @Override
        public void onStartTrackingTouch(android.widget.SeekBar bar) {
        }

        @Override
        public void onStopTrackingTouch(android.widget.SeekBar bar) {
        }
    }

    private static void confirmFinish(final Activity a, final View root) {
        new AlertDialog.Builder(a)
                .setTitle(tr("Край на настройката?", "Finish setup?"))
                .setMessage(tr("Таблетът минава в потребителски режим: модулите следват лиценза, "
                                + "виждат се само сдвоените костюми (" + XemsLocalStore.pairedCount(a) + ") "
                                + "и тези, които сървърът добави. Обратно в настройка — с админ паролата "
                                + "в „Достъп и лиценз“.",
                        "The tablet switches to user mode: modules follow the licence and only the paired "
                                + "suits (" + XemsLocalStore.pairedCount(a) + ") and those the server adds "
                                + "are shown. Back to setup with the admin password in \"Access & licence\"."))
                .setPositiveButton(tr("Заключи", "Lock"), new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int which) {
                        XemsLocalStore.finishSetup();
                        Toast.makeText(a, tr("Настройката е завършена", "Setup finished"), Toast.LENGTH_LONG).show();
                        attach(a, root);
                    }
                })
                .setNegativeButton(tr("Отказ", "Cancel"), null)
                .show();
    }

    private static ViewGroup findScrollContent(ViewGroup root) {
        if (root instanceof ScrollView) {
            if (root.getChildCount() > 0 && root.getChildAt(0) instanceof ViewGroup) {
                return (ViewGroup) root.getChildAt(0);
            }
        }
        for (int i = 0; i < root.getChildCount(); i++) {
            View child = root.getChildAt(i);
            if (child instanceof ScrollView && child instanceof ViewGroup) {
                ScrollView sv = (ScrollView) child;
                if (sv.getChildCount() > 0 && sv.getChildAt(0) instanceof ViewGroup) {
                    return (ViewGroup) sv.getChildAt(0);
                }
            }
            if (child instanceof ViewGroup) {
                ViewGroup found = findScrollContent((ViewGroup) child);
                if (found != null) {
                    return found;
                }
            }
        }
        return root;
    }

    private static TextView text(Activity a, String value, int sp, boolean bold) {
        TextView tv = new TextView(a);
        tv.setText(value);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        tv.setTextColor(0xFFE8E8E8);
        if (bold) {
            tv.setTypeface(Typeface.DEFAULT_BOLD);
        }
        return tv;
    }

    private static Button button(Activity a, String label, int color) {
        Button b = new Button(a);
        b.setText(label);
        b.setAllCaps(false);
        b.setTextColor(Color.WHITE);
        b.setBackgroundColor(color);
        return b;
    }

    private static LinearLayout.LayoutParams matchWrap(Activity a, int top) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(a, top);
        return lp;
    }

    private static int dp(Activity a, int value) {
        return (int) TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, value, a.getResources().getDisplayMetrics());
    }

    private static void startExport(Activity a) {
        Intent intent = new Intent(Intent.ACTION_CREATE_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("application/json");
        intent.putExtra(Intent.EXTRA_TITLE, "xems-backup.json");
        a.startActivityForResult(intent, REQ_EXPORT);
    }

    private static void startImport(Activity a) {
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("application/json");
        a.startActivityForResult(intent, REQ_IMPORT);
    }

    private static String tr(String bg, String en) {
        return XemsLang.isBg() ? bg : en;
    }
}
