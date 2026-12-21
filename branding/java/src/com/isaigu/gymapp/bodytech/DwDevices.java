package com.isaigu.gymapp.bodytech;

import android.app.Activity;
import android.bluetooth.BluetoothAdapter;
import android.bluetooth.le.BluetoothLeScanner;
import android.bluetooth.le.ScanCallback;
import android.bluetooth.le.ScanRecord;
import android.bluetooth.le.ScanResult;
import android.content.DialogInterface;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.isaigu.gymapp.wearable.WearableBleDiagLog;
import com.isaigu.gymapp.wearable.WearableBlePermissions;
import com.isaigu.gymapp.widget.XemsFullscreen;
import com.isaigu.gymapp.widget.XemsUi;

import java.util.ArrayList;
import java.util.List;

/**
 * «Свържи устройство» on the Deep Wave page (owner, 1.1.687): the devices near, found here, one tap connects — never
 * the training page (that one is for another kind of use). Listed: what speaks bodytech (FE50 / its names) or is
 * already approved on this tablet; on a locked tablet without the studio's Deep Wave only the approved ones (the licence
 * decides there, as in the connect dialog). A device connected here is approved on this tablet
 * ({@link BtBridge#picked}); from then on it connects by itself while Deep Wave is open ({@link BtBridge#seek}).
 */
final class DwDevices {
    static final long SCAN_MS = 15000L;

    final Activity a;
    final DwScreen s;
    final Handler main = new Handler(Looper.getMainLooper());
    final List<String> macs = new ArrayList<String>();
    final List<String> names = new ArrayList<String>();
    final List<Integer> rssi = new ArrayList<Integer>();
    XemsUi.Shell sh;
    LinearLayout list;
    TextView state;
    Scan cb;
    BluetoothLeScanner scanner;
    boolean closed;
    String connecting;

    DwDevices(DwScreen s) {
        this.s = s;
        this.a = s.a;
    }

    static void open(DwScreen s) {
        try {
            DwDevices d = new DwDevices(s);
            WearableBlePermissions.ensureConnectPermission(s.a, new Start(d));
        } catch (Throwable t) {
            com.isaigu.gymapp.widget.XemsGuard.report("DwDevices.open", t);
        }
    }

    static final class Start implements Runnable {
        final DwDevices d;

        Start(DwDevices d) {
            this.d = d;
        }

        @Override
        public void run() {
            d.show();
        }
    }

    void show() {
        sh = XemsUi.shell(a, "Свържи устройство", "Включи устройството — то се показва тук. Докосни го, за да го свържеш.",
                760);
        state = XemsUi.text(a, "Търся устройства наблизо…", 15, XemsUi.MUTED, false);
        sh.body.addView(state, XemsUi.matchWrap(a, 0));
        list = XemsUi.vertical(a);
        sh.body.addView(list, XemsUi.matchWrap(a, 12));
        TextView again = XemsUi.button(a, "Търси отново", XemsUi.SECONDARY);
        again.setOnClickListener(new Again(this));
        sh.footer.addView(again, new LinearLayout.LayoutParams(-2, XemsUi.dp(a, 50)));
        sh.dialog.setOnDismissListener(new Gone(this));
        XemsUi.fitHeight(a, sh, 0.8f);
        XemsFullscreen.showDialog(sh.dialog);
        main.postDelayed(new Watch(this), 500L);
        scan();
    }

    void scan() {
        stopScan();
        BtBridge.holdSeek();
        try {
            BluetoothAdapter ad = BluetoothAdapter.getDefaultAdapter();
            if (ad == null || !ad.isEnabled()) {
                state.setText("Bluetooth е изключен — включи го и натисни „Търси отново“.");
                return;
            }
            scanner = ad.getBluetoothLeScanner();
            if (scanner == null) return;
            cb = new Scan(this);
            scanner.startScan(cb);
            state.setText("Търся устройства наблизо…");
            main.postDelayed(new Over(this, cb), SCAN_MS);
        } catch (Throwable t) {
            state.setText("Не мога да търся — разреши Bluetooth и местоположението на приложението.");
            WearableBleDiagLog.log("suit", "dw pick scan: " + t);
        }
    }

    void stopScan() {
        try {
            if (scanner != null && cb != null) scanner.stopScan(cb);
        } catch (Throwable ignored) {
        }
        cb = null;
    }

    void found(String mac, String name, int r, byte[] rec) {
        if (closed || mac == null) return;
        mac = mac.toUpperCase();
        boolean approved = BtBridge.approved(a, mac);
        boolean bodytech = (rec != null && BtProto.has16(rec, 0xFE50)) || BtProto.nameIsBodytech(name);
        if (!approved && !(bodytech && BtBridge.mayPair(a, mac))) return;
        int i = macs.indexOf(mac);
        if (i < 0) {
            macs.add(mac);
            names.add(name != null && name.trim().length() > 0 ? name.trim() : "Устройство");
            rssi.add(Integer.valueOf(r));
        } else {
            rssi.set(i, Integer.valueOf(r));
        }
        fill();
    }

    void fill() {
        list.removeAllViews();
        String now = BtBridge.connectedMac(null, null);
        for (int i = 0; i < macs.size(); i++) {
            String mac = macs.get(i);
            LinearLayout row = XemsUi.horizontal(a);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(XemsUi.dp(a, 16), XemsUi.dp(a, 12), XemsUi.dp(a, 16), XemsUi.dp(a, 12));
            row.setBackground(XemsUi.rounded(XemsUi.SURFACE, XemsUi.dp(a, 14), XemsUi.STROKE, XemsUi.dp(a, 1)));
            LinearLayout t = XemsUi.vertical(a);
            t.addView(XemsUi.text(a, names.get(i), 17, XemsUi.TEXT, true));
            String tail = mac.substring(mac.length() - 5);
            boolean ok = BtBridge.approved(a, mac);
            t.addView(XemsUi.text(a, "…" + tail + (ok ? " · одобрено на таблета" : "") + " · " + bars(rssi.get(i)),
                    13, XemsUi.MUTED, false));
            row.addView(t, new LinearLayout.LayoutParams(0, -2, 1f));
            String what = mac.equalsIgnoreCase(now) ? "● Свързано" : mac.equals(connecting) ? "Свързвам…" : "Свържи";
            row.addView(XemsUi.text(a, what, 15, mac.equalsIgnoreCase(now) ? XemsUi.GO_TEXT : XemsUi.ACCENT, true));
            row.setOnClickListener(new Pick(this, mac));
            list.addView(row, XemsUi.matchWrap(a, i > 0 ? 8 : 0));
        }
    }

    static String bars(Integer r) {
        int v = r == null ? -100 : r.intValue();
        return v >= -60 ? "силен сигнал" : v >= -75 ? "среден сигнал" : "слаб сигнал";
    }

    void pick(String mac) {
        if (mac.equalsIgnoreCase(BtBridge.connectedMac(null, null))) {
            dismiss();
            return;
        }
        connecting = mac;
        stopScan();
        state.setText("Свързвам…");
        BtBridge.connectPicked(mac);
        fill();
    }

    void dismiss() {
        try {
            sh.dialog.dismiss();
        } catch (Throwable ignored) {
        }
    }

    static final class Scan extends ScanCallback {
        final DwDevices d;

        Scan(DwDevices d) {
            this.d = d;
        }

        @Override
        public void onScanResult(int type, ScanResult r) {
            if (r == null || r.getDevice() == null) return;
            ScanRecord rec = r.getScanRecord();
            String name = rec != null && rec.getDeviceName() != null ? rec.getDeviceName() : null;
            try {
                if (name == null) name = r.getDevice().getName();
            } catch (Throwable ignored) {
            }
            d.main.post(new Found(d, r.getDevice().getAddress(), name, r.getRssi(), rec != null ? rec.getBytes() : null));
        }
    }

    static final class Found implements Runnable {
        final DwDevices d;
        final String mac, name;
        final int r;
        final byte[] rec;

        Found(DwDevices d, String mac, String name, int r, byte[] rec) {
            this.d = d;
            this.mac = mac;
            this.name = name;
            this.r = r;
            this.rec = rec;
        }

        @Override
        public void run() {
            d.found(mac, name, r, rec);
        }
    }

    /** The scan's time is over: what was found stays; nothing → why that may be. */
    static final class Over implements Runnable {
        final DwDevices d;
        final Scan cb;

        Over(DwDevices d, Scan cb) {
            this.d = d;
            this.cb = cb;
        }

        @Override
        public void run() {
            if (d.closed || d.cb != cb) return;
            d.stopScan();
            if (d.connecting == null) {
                d.state.setText(d.macs.isEmpty()
                        ? "Не намирам устройство. Включено ли е? На таблета: Bluetooth и местоположението включени."
                        : "Докосни устройството, за да го свържеш.");
            }
        }
    }

    /** Every 0.5 s: connected → the sheet closes, Deep Wave goes on. */
    static final class Watch implements Runnable {
        final DwDevices d;
        int waited;

        Watch(DwDevices d) {
            this.d = d;
        }

        @Override
        public void run() {
            if (d.closed) return;
            String now = BtBridge.connectedMac(null, null);
            if (d.connecting != null && d.connecting.equalsIgnoreCase(now)) {
                d.dismiss();
                d.s.updateSuit();
                return;
            }
            if (d.connecting != null && ++waited > 30) {      // ~15 s: the device did not answer
                d.connecting = null;
                waited = 0;
                d.state.setText("Устройството не отговори — включено ли е? Опитай пак.");
                d.fill();
            }
            d.main.postDelayed(this, 500L);
        }
    }

    static final class Pick implements View.OnClickListener {
        final DwDevices d;
        final String mac;

        Pick(DwDevices d, String mac) {
            this.d = d;
            this.mac = mac;
        }

        @Override
        public void onClick(View v) {
            XemsUi.haptic(v);
            d.pick(mac);
        }
    }

    static final class Again implements View.OnClickListener {
        final DwDevices d;

        Again(DwDevices d) {
            this.d = d;
        }

        @Override
        public void onClick(View v) {
            d.connecting = null;
            d.scan();
        }
    }

    static final class Gone implements DialogInterface.OnDismissListener {
        final DwDevices d;

        Gone(DwDevices d) {
            this.d = d;
        }

        @Override
        public void onDismiss(DialogInterface di) {
            d.closed = true;
            d.stopScan();
        }
    }
}
