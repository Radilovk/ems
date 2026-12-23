package com.isaigu.gymapp.wearable.vr;

import android.app.Activity;
import android.widget.TextView;

import com.isaigu.gymapp.widget.XemsGuard;
import com.isaigu.gymapp.widget.XemsLang;
import com.isaigu.gymapp.widget.XemsUi;

/** The ⓘ of "Пулт VR": what each part does, in a few lines (kept off the pult itself). */
final class VrCoachInfo {
    private VrCoachInfo() {}

    static void show(Activity a) {
        if (a == null) {
            return;
        }
        try {
            XemsUi.Shell s = XemsUi.shell(a, tr("Как се води клиент във VR", "Leading a client in VR"), "", 760);
            add(a, s, tr("Картината", "The picture"), tr(
                    "Клиентът отгоре, на живо: кръгът е главата (клинът — накъдето гледа), Л и Д са ръцете, цветните точки — "
                    + "какво лети към него (червеното се избягва). Кръговете са на 0,5 / 1 / 1,5 м от средата. Лентата вдясно "
                    + "показва клека. Долу — единственото, което трябва да оправиш сега.",
                    "The client from above, live: the circle is the head (the wedge — where it looks), L and R the hands, the "
                    + "coloured dots what flies at them (red is dodged). Rings at 0.5 / 1 / 1.5 m from the middle. The bar on "
                    + "the right shows the squat. At the bottom — the one thing to fix now."));
            add(a, s, tr("Посока и място", "Direction and place"), tr(
                    "„Центрирай“: застани така, че клиентът да гледа натам, където трябва да е „напред“ (към теб, към стената), "
                    + "и натисни — мястото, където стои, става средата. „Върни в средата“ и докосване на пода в картината "
                    + "светват златен кръг в очилата и му казват накъде да тръгне.",
                    "\"Centre\": have the client face where \"ahead\" should be (towards you, the wall) and press — the spot "
                    + "they stand on becomes the middle. \"Back to the middle\" and a tap on the floor in the picture light a "
                    + "gold ring in the headset and tell them which way to go."));
            add(a, s, tr("Костюмът", "The suit"), tr(
                    "„Спри ЕМС“ е истинското спиране на импулсите (както бутонът на тренировката). Таванът е най-голямата сила, "
                    + "до която ударите в играта могат да стигнат; абсолютните граници важат винаги.",
                    "\"Stop EMS\" really stops the impulses (as the training's button). The ceiling is the strongest the hits "
                    + "in the game may go; the absolute limits always hold."));
            add(a, s, tr("Картина от очите", "The client's own view"), tr(
                    "Ако искаш да видиш точно какво вижда клиентът: Meta Horizon на таблета + в очилата Камера → Cast. "
                    + "Пултът остава да плава върху картината.",
                    "To see exactly what the client sees: Meta Horizon on the tablet + on the headset Camera → Cast. "
                    + "The pult keeps floating over the picture."));
            TextView ok = XemsUi.button(a, tr("Ясно", "Got it"), XemsUi.PRIMARY);
            ok.setOnClickListener(new Close(s));
            s.footer.addView(XemsUi.spacer(a), new android.widget.LinearLayout.LayoutParams(0, 1, 1f));
            s.footer.addView(ok);
            s.dialog.show();
            XemsUi.fitHeight(a, s, 0.9f);
        } catch (Throwable t) {
            XemsGuard.report("VrCoachInfo", t);
        }
    }

    private static void add(Activity a, XemsUi.Shell s, String title, String body) {
        s.body.addView(XemsUi.text(a, title, 15, XemsUi.TEXT, true), XemsUi.matchWrap(a, 12));
        s.body.addView(XemsUi.text(a, body, 13.5f, XemsUi.MUTED, false), XemsUi.matchWrap(a, 4));
    }

    private static String tr(String bg, String en) {
        return XemsLang.tr(bg, en);
    }

    static final class Close implements android.view.View.OnClickListener {
        private final XemsUi.Shell s;

        Close(XemsUi.Shell s) {
            this.s = s;
        }

        @Override
        public void onClick(android.view.View v) {
            try {
                s.dialog.dismiss();
            } catch (Throwable ignored) {
            }
        }
    }
}
