package com.isaigu.gymapp.wearable.bluetens;

import android.app.Dialog;
import android.content.DialogInterface;
import android.graphics.Matrix;
import android.graphics.SurfaceTexture;
import android.view.Gravity;
import android.view.Surface;
import android.view.TextureView;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.isaigu.gymapp.widget.XemsUi;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * The picture of a workout clip on the Bluetens music tab (owner, 2026-12-01: "a clip with a workout and its music —
 * seen, heard and felt in the muscles at once"). The clip plays where the trainer looks: a panel in the page, or
 * ⛶ full screen with what the trainer needs over the picture (pause, "Всички" − / +, every person's strength, ✕).
 * The player draws on the newest live surface; when one goes (the page is rebuilt, full screen closed) it moves to the
 * one left, or plays the sound alone.
 */
final class BluetensVideo {
    final BluetensMusicTab m;
    final List<Surface> live = new ArrayList<Surface>();
    final Map<SurfaceTexture, Surface> bySt = new HashMap<SurfaceTexture, Surface>();
    final Map<SurfaceTexture, TextureView> views = new HashMap<SurfaceTexture, TextureView>();
    Dialog full;
    TextView fPause;
    TextView fPads;

    BluetensVideo(BluetensMusicTab m) {
        this.m = m;
    }

    Surface current() {
        return live.isEmpty() ? null : live.get(live.size() - 1);
    }

    /** A picture area: the clip letterboxed into it. */
    TextureView view() {
        TextureView tv = new TextureView(m.v.a);
        tv.setSurfaceTextureListener(new Tex(this, tv));
        return tv;
    }

    void available(TextureView tv, SurfaceTexture st) {
        Surface s = new Surface(st);
        bySt.put(st, s);
        views.put(st, tv);
        live.add(s);
        m.surfaceChanged();
        fit(tv);
    }

    void destroyed(SurfaceTexture st) {
        Surface s = bySt.remove(st);
        views.remove(st);
        if (s != null) {
            live.remove(s);
            m.surfaceChanged();                               // off this surface before it goes
            s.release();
        }
    }

    /** Every picture area keeps the clip's own shape (black bars, no stretching). */
    void fitAll() {
        for (TextureView tv : views.values()) {
            fit(tv);
        }
    }

    void fit(TextureView tv) {
        BluetensMedia p = m.player;
        int vw = 0, vh = 0;
        try {
            if (p instanceof BluetensMedia.Local) {
                vw = ((BluetensMedia.Local) p).videoWidth();
                vh = ((BluetensMedia.Local) p).videoHeight();
            }
        } catch (Throwable ignored) {
        }
        int w = tv.getWidth();
        int h = tv.getHeight();
        if (vw <= 0 || vh <= 0 || w <= 0 || h <= 0) {
            return;
        }
        float s = Math.min(w / (float) vw, h / (float) vh);
        float sx = vw * s / w;
        float sy = vh * s / h;
        Matrix mx = new Matrix();
        mx.setScale(sx, sy, w / 2f, h / 2f);
        tv.setTransform(mx);
    }

    // ------------------------------------------------------------------ full screen

    void openFull() {
        if (full != null) {
            return;
        }
        android.app.Activity a = m.v.a;
        Dialog d = new Dialog(a, android.R.style.Theme_Black_NoTitleBar_Fullscreen);
        FrameLayout root = new FrameLayout(a);
        root.setBackgroundColor(0xFF000000);
        FrameLayout.LayoutParams fill = new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT);
        if (m.player instanceof BluetensMedia.Tube) {
            m.tube().attach(root, fill);                       // the one YouTube page moves here
        } else {
            root.addView(view(), fill);
        }
        LinearLayout bar = XemsUi.horizontal(a);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        int pad = XemsUi.dp(a, 12);
        bar.setPadding(pad, pad, pad, pad);
        bar.setBackgroundColor(0x99000000);
        fPause = XemsUi.button(a, "", XemsUi.SECONDARY);
        fPause.setOnClickListener(new Click(this, 0));
        bar.addView(fPause, new LinearLayout.LayoutParams(XemsUi.dp(a, 170), XemsUi.dp(a, 52)));
        TextView all = XemsUi.text(a, BluetensMusicTab.tr("Всички", "All"), 16, XemsUi.TEXT, true);
        LinearLayout.LayoutParams al = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        al.leftMargin = XemsUi.dp(a, 24);
        al.rightMargin = XemsUi.dp(a, 10);
        bar.addView(all, al);
        TextView minus = XemsUi.iconButton(a, "−", XemsUi.SURFACE, XemsUi.TEXT, 52);
        TextView plus = XemsUi.iconButton(a, "+", XemsUi.SURFACE, XemsUi.TEXT, 52);
        XemsUi.repeatOnHold(minus, new BluetensScreen.StepAll(m.v), -1);
        XemsUi.repeatOnHold(plus, new BluetensScreen.StepAll(m.v), +1);
        bar.addView(minus);
        LinearLayout.LayoutParams pl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        pl.leftMargin = XemsUi.dp(a, 10);
        bar.addView(plus, pl);
        fPads = XemsUi.text(a, "", 18, XemsUi.TEXT, true);
        LinearLayout.LayoutParams fl = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        fl.leftMargin = XemsUi.dp(a, 24);
        bar.addView(fPads, fl);
        TextView close = XemsUi.iconButton(a, "✕", XemsUi.SURFACE, XemsUi.TEXT, 52);
        close.setOnClickListener(new Click(this, 1));
        bar.addView(close);
        FrameLayout.LayoutParams bl = new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.BOTTOM);
        root.addView(bar, bl);
        d.setContentView(root);
        d.setOnDismissListener(new Gone(this));
        Window w = d.getWindow();
        if (w != null) {
            w.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        }
        full = d;
        renderFull();
        d.show();
    }

    void closeFull() {
        Dialog d = full;
        if (d != null) {
            try {
                d.dismiss();
            } catch (Throwable ignored) {
            }
        }
    }

    /** Pause / play and each person's strength, over the picture. */
    void renderFull() {
        if (full == null) {
            return;
        }
        fPause.setText(m.paused ? BluetensMusicTab.tr("▶  Продължи", "▶  Resume")
                : BluetensMusicTab.tr("⏸  Пауза", "⏸  Pause"));
        fPause.setEnabled(m.canPause());
        fPause.setAlpha(m.canPause() ? 1f : 0.4f);
        StringBuilder s = new StringBuilder();
        int i = 0;
        for (BluetensScreen.Pad p : m.v.pads) {
            i++;
            if (p.link.shell.running) {
                s.append(s.length() > 0 ? "    " : "").append(i).append(": ").append(p.link.shell.strength);
                if (p.ceiling > 0) {
                    s.append(" 🔒");
                }
            }
        }
        if (!s.toString().equals(fPads.getText().toString())) {
            fPads.setText(s);
        }
    }

    void click(int what) {
        if (what == 0) {
            m.pauseOrResume();
        } else {
            closeFull();
        }
    }

    // ------------------------------------------------------------------ named callbacks (dx: no anonymous classes)

    static final class Tex implements TextureView.SurfaceTextureListener {
        final BluetensVideo v;
        final TextureView tv;

        Tex(BluetensVideo v, TextureView tv) {
            this.v = v;
            this.tv = tv;
        }

        @Override
        public void onSurfaceTextureAvailable(SurfaceTexture st, int w, int h) {
            v.available(tv, st);
        }

        @Override
        public void onSurfaceTextureSizeChanged(SurfaceTexture st, int w, int h) {
            v.fit(tv);
        }

        @Override
        public boolean onSurfaceTextureDestroyed(SurfaceTexture st) {
            v.destroyed(st);
            return true;
        }

        @Override
        public void onSurfaceTextureUpdated(SurfaceTexture st) {}
    }

    static final class Click implements View.OnClickListener {
        final BluetensVideo v;
        final int what;

        Click(BluetensVideo v, int what) {
            this.v = v;
            this.what = what;
        }

        @Override
        public void onClick(View view) {
            v.click(what);
        }
    }

    static final class Gone implements DialogInterface.OnDismissListener {
        final BluetensVideo v;

        Gone(BluetensVideo v) {
            this.v = v;
        }

        @Override
        public void onDismiss(DialogInterface d) {
            v.full = null;
            v.fPause = null;
            v.fPads = null;
            v.m.v.fillPrograms();                              // the YouTube page goes back into the page
        }
    }
}
