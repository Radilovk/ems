package com.isaigu.gymapp.ai;

import android.app.Activity;
import android.content.Context;

import com.isaigu.gymapp.ai.AutoModel.Input;
import com.isaigu.gymapp.bean.Gender;
import com.isaigu.gymapp.bean.TrainUser;
import com.isaigu.gymapp.wearable.scale.ScaleScreen;
import com.isaigu.gymapp.wearable.scale.ScaleStore;

import java.util.Date;

/**
 * The scale for a guest (owner, 1.1.624: "Guest mode with the scale"): a person with no card and no row. The scale
 * page opens for a temporary client (id {@link #ID}, sex / age / height from the intake), the weigh-in lives under that
 * id for this session only — never uploaded (ScaleUploader skips ids ≤ 0), no card written (ScaleScreen.cardWeight) —
 * and is wiped when the AI intake opens and closes. When the page closes the measurement goes into the intake's
 * input like a client's (AutoSession.beginSetup): weight, fat, muscle, channels.
 */
final class AiGuestScale {
    private AiGuestScale() {}

    /** The temporary client's id: no real client has a negative one. */
    static final long ID = -7;

    static TrainUser user(Input in) {
        TrainUser u = new TrainUser();
        u.id = ID;
        u.name = "";
        u.gender = in.sex == AiModel.Sex.FEMALE ? Gender.Female : Gender.Male;
        int age = Math.max(14, Math.min(90, in.age > 0 ? in.age : 30));
        // half a year past the birthday: the age reads back as typed
        u.birtyday = new Date(System.currentTimeMillis() - (long) ((age + 0.5) * 365.25 * 24 * 3600 * 1000L));
        u.height = in.heightCm;
        u.weight = (float) in.weightKg;
        return u;
    }

    static void wipe(Context c) {
        ScaleStore.forget(c, ID);
    }

    /** ⚖ on the guest's line: the scale page for this person; the result comes back into the intake. */
    static void open(Activity a) {
        ScaleScreen.open(a, user(AutoSession.getInput()), new Taken(a.getApplicationContext()));
    }

    /** The weigh-in (if any) into the intake's input, then the plan follows. */
    static void take(Context c) {
        Input in = AutoSession.getInput();
        if (ScaleStore.fresh(c, ID) == null) {
            return;           // nothing was measured
        }
        AiProfile p = AiProfile.of(user(in));
        if (p == null) {
            return;
        }
        if (p.weightKg != null && p.weightKg >= 35 && p.weightKg <= 200) {
            in.weightKg = p.weightKg;
        }
        if (p.fatPct != null) {
            in.fatPct = p.fatPct;
        }
        in.channelFat = p.channelFat;
        in.readiness = p.readiness;
        in.leanKg = p.leanKg;
        in.skeletalKg = p.skeletalKg;
        in.chMuscle = p.chMuscle;
        in.muscleLow = p.muscleLow;
        in.fatObese = p.fatObese;
        in.measured = p.measured;
        in.scaleFocus = p.scaleFocus;
        AiTrain.changed();
    }

    static final class Taken implements Runnable {
        final Context c;

        Taken(Context c) {
            this.c = c;
        }

        @Override
        public void run() {
            take(c);
        }
    }

    static final class Open implements android.view.View.OnClickListener {
        @Override
        public void onClick(android.view.View v) {
            com.isaigu.gymapp.widget.XemsUi.haptic(v);
            Activity a = AiSession.activityOf(v);
            if (a != null) {
                open(a);
            }
        }
    }
}
