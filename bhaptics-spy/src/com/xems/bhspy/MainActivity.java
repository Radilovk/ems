package com.xems.bhspy;

import android.app.Activity;
import android.graphics.Color;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;

/** One screen: what it hears, the code, whether it was sent. Landscape, big text. */
public class MainActivity extends Activity {
    private TextView info;
    private EditText ipEdit;
    private Button soundBtn;
    private TextView soundInfo;
    private static final int REQ_MIC = 11, REQ_CAPTURE = 12;
    private final Handler h = new Handler(Looper.getMainLooper());
    private final Runnable tick = new Tick();

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(Color.rgb(16, 18, 24));
        root.setPadding(48, 36, 48, 36);
        TextView title = new TextView(this);
        title.setText("XEMS · слушател на bHaptics");
        title.setTextColor(Color.WHITE);
        title.setTextSize(28);
        root.addView(title);
        TextView how = new TextView(this);
        how.setText("Пусни играта, играй 2–3 минути и излез. Записът се изпраща сам. Нищо друго.");
        how.setTextColor(Color.rgb(170, 180, 200));
        how.setTextSize(18);
        how.setPadding(0, 12, 0, 24);
        info = new TextView(this);
        info.setTextColor(Color.WHITE);
        info.setTextSize(22);
        LinearLayout ipRow = new LinearLayout(this);
        ipRow.setPadding(0, 20, 0, 0);
        ipEdit = new EditText(this);
        ipEdit.setHint("IP на таблета (ако сам не го намери), напр. 192.168.1.20");
        ipEdit.setTextColor(Color.WHITE);
        ipEdit.setHintTextColor(Color.rgb(120, 130, 150));
        ipEdit.setSingleLine(true);
        ipRow.addView(ipEdit, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
        Button ipSave = new Button(this);
        ipSave.setText("Запиши IP");
        ipSave.setOnClickListener(new SaveIp());
        ipRow.addView(ipSave);
        LinearLayout snd = new LinearLayout(this);
        snd.setGravity(Gravity.CENTER_VERTICAL);
        snd.setPadding(0, 28, 0, 0);
        soundBtn = new Button(this);
        soundBtn.setTextSize(26);
        soundBtn.setOnClickListener(new SoundToggle());
        snd.addView(soundBtn);
        soundInfo = new TextView(this);
        soundInfo.setTextColor(Color.rgb(170, 220, 180));
        soundInfo.setTextSize(18);
        soundInfo.setPadding(24, 0, 0, 0);
        snd.addView(soundInfo);
        root.addView(snd);
        TextView sndHow = new TextView(this);
        sndHow.setText("Звукът от очилата води костюма в ритъма (всяка игра, музика). На въпроса за запис избери „Започни“"
            + " — записва се само звукът, картината не се ползва.");
        sndHow.setTextColor(Color.rgb(140, 150, 170));
        sndHow.setTextSize(15);
        root.addView(sndHow);
        how.setText("Ударите от игри с bHaptics идват сами. Долу: връзката и записът (за проверка).");
        how.setPadding(0, 36, 0, 8);
        root.addView(how);
        info.setTextSize(15);
        root.addView(info);
        root.addView(ipRow);
        LinearLayout row = new LinearLayout(this);
        row.setGravity(Gravity.START);
        row.setPadding(0, 28, 0, 0);
        Button send = new Button(this);
        send.setText("Изпрати сега");
        send.setOnClickListener(new Send());
        row.addView(send);
        Button fresh = new Button(this);
        fresh.setText("Нов запис");
        fresh.setOnClickListener(new Fresh());
        row.addView(fresh);
        root.addView(row);
        setContentView(root);
        if (b == null && !Spy.get(this).soundOn()) {
            soundBtn.post(new AutoSound());               // opening the app = "sound to the suit": one answer, no tap
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        ipEdit.setText(Spy.get(this).tabletIp());
        h.post(tick);
    }

    @Override
    protected void onPause() {
        h.removeCallbacks(tick);
        super.onPause();
    }

    private final class Tick implements Runnable {
        @Override
        public void run() {
            Spy s = Spy.get(MainActivity.this);
            boolean on = s.soundOn();
            soundBtn.setText(on ? "■ Спри звука" : "🔊 Звук към костюма");
            soundInfo.setText(on ? s.soundStatus() : "");
            Agent a = s.agent();
            String hands = a == null ? "" : "Таблетът пуска игри: " + (a.canLaunch() ? "✓" : "✗ (инсталирай пак от таблета)")
                + " · вижда коя игра: " + (a.usageAccess() ? "✓" : "✗") + " · известия: " + (a.notesOn() ? "✓" : "✗")
                + (a.lastNote.isEmpty() ? "" : "\nПоследно: " + a.lastNote)
                + (a.lastError.isEmpty() ? "" : "\n" + a.lastError) + "\n";
            info.setText(hands + "Състояние: " + s.status() + "\nТаблет: " + s.tabletStatus() + "\n" + s.tabletDiag() + "\nОбаждания: " + s.calls() + "\nОт: " + s.callers()
                + "\nКод на записа: " + s.code());
            h.postDelayed(this, 500);
        }
    }

    /** Microphone permission (playback capture needs it too) → the system's capture question → the service. */
    private final class SoundToggle implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            if (Spy.get(MainActivity.this).soundOn()) {
                startService(new android.content.Intent(MainActivity.this, SoundService.class)
                    .putExtra(SoundService.STOP, true));
                return;
            }
            if (android.os.Build.VERSION.SDK_INT >= 23 && checkSelfPermission(android.Manifest.permission.RECORD_AUDIO)
                    != android.content.pm.PackageManager.PERMISSION_GRANTED) {
                requestPermissions(new String[] {android.Manifest.permission.RECORD_AUDIO}, REQ_MIC);
                return;
            }
            askCapture();
        }
    }

    private final class AutoSound implements Runnable {
        @Override
        public void run() {
            new SoundToggle().onClick(soundBtn);
        }
    }

    void askCapture() {
        try {
            android.media.projection.MediaProjectionManager m = (android.media.projection.MediaProjectionManager)
                getSystemService(MEDIA_PROJECTION_SERVICE);
            startActivityForResult(m.createScreenCaptureIntent(), REQ_CAPTURE);
        } catch (Throwable t) {
            startSound(0, null);                       // no capture on this system: the microphone
        }
    }

    void startSound(int code, android.content.Intent data) {
        android.content.Intent i = new android.content.Intent(this, SoundService.class)
            .putExtra(SoundService.EXTRA_CODE, code).putExtra(SoundService.EXTRA_DATA, data);
        if (android.os.Build.VERSION.SDK_INT >= 26) startForegroundService(i); else startService(i);
    }

    @Override
    public void onRequestPermissionsResult(int req, String[] perms, int[] res) {
        if (req == REQ_MIC && res.length > 0 && res[0] == android.content.pm.PackageManager.PERMISSION_GRANTED) {
            askCapture();
        }
    }

    @Override
    protected void onActivityResult(int req, int code, android.content.Intent data) {
        if (req == REQ_CAPTURE) startSound(code, data);   // "no" → the microphone
    }

    private final class SaveIp implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            Spy.get(MainActivity.this).setTabletIp(ipEdit.getText().toString());
        }
    }

    private final class Send implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            Spy.get(MainActivity.this).uploadNow();
        }
    }

    private final class Fresh implements View.OnClickListener {
        @Override
        public void onClick(View v) {
            Spy.get(MainActivity.this).restart();
        }
    }
}
