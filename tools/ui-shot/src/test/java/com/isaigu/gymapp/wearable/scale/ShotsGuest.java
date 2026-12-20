package com.isaigu.gymapp.wearable.scale;

import android.app.Activity;
import android.app.Dialog;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ScrollView;
import android.widget.TextView;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;
import org.robolectric.shadows.ShadowDialog;

/** The guest on the scale: who and the goal (before), the QR for the phone (after). */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 30, qualifiers = "w1280dp-h800dp-land-mdpi")
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class ShotsGuest {
    @Test
    public void guest() throws Exception {
        Activity a = Robolectric.buildActivity(Activity.class).setup().get();
        com.isaigu.gymapp.widget.XemsUi.init(a);
        GuestWeigh.Ask k = new GuestWeigh.Ask(a);
        k.show();
        full(ShadowDialog.getLatestDialog(), "guest-ask");
        k.goal = 0;
        k.paintGoals();
        full(ShadowDialog.getLatestDialog(), "guest-ask-goal");
        GuestWeigh.Send s = new GuestWeigh.Send(new GuestWeigh.Done(a, false, 38, 165, "fat"));
        s.show();
        s.shown("https://license.biocode-bg.com/g/Ab3dEf7hJk9mNp2q", null);
        full(ShadowDialog.getLatestDialog(), "guest-qr");
        s.shown(null, "x");
        full(ShadowDialog.getLatestDialog(), "guest-qr-fail");
    }

    static void full(Dialog d, String name) throws Exception {
        View root = d.getWindow().getDecorView();
        ScrollView sc = find(root);
        View body = sc != null ? sc.getChildAt(0) : root;
        reset(body);
        reset(root);
        xems.Shots.shot(root, 700, 760, name);
    }

    static void reset(View v) {          // the entrance animation's start state
        v.setAlpha(1f);
        v.setTranslationY(0f);
        if (v instanceof ViewGroup) {
            for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) reset(((ViewGroup) v).getChildAt(i));
        }
    }

    static ScrollView find(View v) {
        if (v instanceof ScrollView) return (ScrollView) v;
        if (v instanceof ViewGroup) {
            for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) {
                ScrollView s = find(((ViewGroup) v).getChildAt(i));
                if (s != null) return s;
            }
        }
        return null;
    }
}
