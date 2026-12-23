.class final Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo;
.super Ljava/lang/Object;
.source "VrCoachInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo$Close;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Landroid/app/Activity;Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 56
    iget-object v0, p1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    const/high16 v1, 0x41700000    # 15.0f

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v3, 0x1

    invoke-static {p0, p2, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0xc

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 57
    iget-object v0, p1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    const/high16 v1, 0x41580000    # 13.5f

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v3, 0x0

    invoke-static {p0, p3, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 58
    return-void
.end method

.method static show(Landroid/app/Activity;)V
    .registers 9

    .prologue
    .line 15
    if-nez p0, :cond_3

    .line 53
    :goto_2
    return-void

    .line 19
    :cond_3
    :try_start_3
    const-string v0, "\u041a\u0430\u043a \u0441\u0435 \u0432\u043e\u0434\u0438 \u043a\u043b\u0438\u0435\u043d\u0442 \u0432\u044a\u0432 VR"

    const-string v1, "Leading a client in VR"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    const/16 v2, 0x2f8

    invoke-static {p0, v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v0

    .line 20
    const-string v1, "\u041a\u0430\u0440\u0442\u0438\u043d\u0430\u0442\u0430"

    const-string v2, "The picture"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041a\u043b\u0438\u0435\u043d\u0442\u044a\u0442 \u043e\u0442\u0433\u043e\u0440\u0435, \u043d\u0430 \u0436\u0438\u0432\u043e: \u043a\u0440\u044a\u0433\u044a\u0442 \u0435 \u0433\u043b\u0430\u0432\u0430\u0442\u0430 (\u043a\u043b\u0438\u043d\u044a\u0442 \u2014 \u043d\u0430\u043a\u044a\u0434\u0435\u0442\u043e \u0433\u043b\u0435\u0434\u0430), \u041b \u0438 \u0414 \u0441\u0430 \u0440\u044a\u0446\u0435\u0442\u0435, \u0446\u0432\u0435\u0442\u043d\u0438\u0442\u0435 \u0442\u043e\u0447\u043a\u0438 \u2014 \u043a\u0430\u043a\u0432\u043e \u043b\u0435\u0442\u0438 \u043a\u044a\u043c \u043d\u0435\u0433\u043e (\u0447\u0435\u0440\u0432\u0435\u043d\u043e\u0442\u043e \u0441\u0435 \u0438\u0437\u0431\u044f\u0433\u0432\u0430). \u041a\u0440\u044a\u0433\u043e\u0432\u0435\u0442\u0435 \u0441\u0430 \u043d\u0430 0,5 / 1 / 1,5 \u043c \u043e\u0442 \u0441\u0440\u0435\u0434\u0430\u0442\u0430. \u041b\u0435\u043d\u0442\u0430\u0442\u0430 \u0432\u0434\u044f\u0441\u043d\u043e \u043f\u043e\u043a\u0430\u0437\u0432\u0430 \u043a\u043b\u0435\u043a\u0430. \u0414\u043e\u043b\u0443 \u2014 \u0435\u0434\u0438\u043d\u0441\u0442\u0432\u0435\u043d\u043e\u0442\u043e, \u043a\u043e\u0435\u0442\u043e \u0442\u0440\u044f\u0431\u0432\u0430 \u0434\u0430 \u043e\u043f\u0440\u0430\u0432\u0438\u0448 \u0441\u0435\u0433\u0430."

    const-string v3, "The client from above, live: the circle is the head (the wedge \u2014 where it looks), L and R the hands, the coloured dots what flies at them (red is dodged). Rings at 0.5 / 1 / 1.5 m from the middle. The bar on the right shows the squat. At the bottom \u2014 the one thing to fix now."

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo;->add(Landroid/app/Activity;Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    const-string v1, "\u041f\u043e\u0441\u043e\u043a\u0430 \u0438 \u043c\u044f\u0441\u0442\u043e"

    const-string v2, "Direction and place"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u201e\u0426\u0435\u043d\u0442\u0440\u0438\u0440\u0430\u0439\u201c: \u0437\u0430\u0441\u0442\u0430\u043d\u0438 \u0442\u0430\u043a\u0430, \u0447\u0435 \u043a\u043b\u0438\u0435\u043d\u0442\u044a\u0442 \u0434\u0430 \u0433\u043b\u0435\u0434\u0430 \u043d\u0430\u0442\u0430\u043c, \u043a\u044a\u0434\u0435\u0442\u043e \u0442\u0440\u044f\u0431\u0432\u0430 \u0434\u0430 \u0435 \u201e\u043d\u0430\u043f\u0440\u0435\u0434\u201c (\u043a\u044a\u043c \u0442\u0435\u0431, \u043a\u044a\u043c \u0441\u0442\u0435\u043d\u0430\u0442\u0430), \u0438 \u043d\u0430\u0442\u0438\u0441\u043d\u0438 \u2014 \u043c\u044f\u0441\u0442\u043e\u0442\u043e, \u043a\u044a\u0434\u0435\u0442\u043e \u0441\u0442\u043e\u0438, \u0441\u0442\u0430\u0432\u0430 \u0441\u0440\u0435\u0434\u0430\u0442\u0430. \u201e\u0412\u044a\u0440\u043d\u0438 \u0432 \u0441\u0440\u0435\u0434\u0430\u0442\u0430\u201c \u0438 \u0434\u043e\u043a\u043e\u0441\u0432\u0430\u043d\u0435 \u043d\u0430 \u043f\u043e\u0434\u0430 \u0432 \u043a\u0430\u0440\u0442\u0438\u043d\u0430\u0442\u0430 \u0441\u0432\u0435\u0442\u0432\u0430\u0442 \u0437\u043b\u0430\u0442\u0435\u043d \u043a\u0440\u044a\u0433 \u0432 \u043e\u0447\u0438\u043b\u0430\u0442\u0430 \u0438 \u043c\u0443 \u043a\u0430\u0437\u0432\u0430\u0442 \u043d\u0430\u043a\u044a\u0434\u0435 \u0434\u0430 \u0442\u0440\u044a\u0433\u043d\u0435."

    const-string v3, "\"Centre\": have the client face where \"ahead\" should be (towards you, the wall) and press \u2014 the spot they stand on becomes the middle. \"Back to the middle\" and a tap on the floor in the picture light a gold ring in the headset and tell them which way to go."

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo;->add(Landroid/app/Activity;Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    const-string v1, "\u041a\u043e\u0441\u0442\u044e\u043c\u044a\u0442"

    const-string v2, "The suit"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u201e\u0421\u043f\u0440\u0438 \u0415\u041c\u0421\u201c \u0435 \u0438\u0441\u0442\u0438\u043d\u0441\u043a\u043e\u0442\u043e \u0441\u043f\u0438\u0440\u0430\u043d\u0435 \u043d\u0430 \u0438\u043c\u043f\u0443\u043b\u0441\u0438\u0442\u0435 (\u043a\u0430\u043a\u0442\u043e \u0431\u0443\u0442\u043e\u043d\u044a\u0442 \u043d\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430\u0442\u0430). \u0422\u0430\u0432\u0430\u043d\u044a\u0442 \u0435 \u043d\u0430\u0439-\u0433\u043e\u043b\u044f\u043c\u0430\u0442\u0430 \u0441\u0438\u043b\u0430, \u0434\u043e \u043a\u043e\u044f\u0442\u043e \u0443\u0434\u0430\u0440\u0438\u0442\u0435 \u0432 \u0438\u0433\u0440\u0430\u0442\u0430 \u043c\u043e\u0433\u0430\u0442 \u0434\u0430 \u0441\u0442\u0438\u0433\u043d\u0430\u0442; \u0430\u0431\u0441\u043e\u043b\u044e\u0442\u043d\u0438\u0442\u0435 \u0433\u0440\u0430\u043d\u0438\u0446\u0438 \u0432\u0430\u0436\u0430\u0442 \u0432\u0438\u043d\u0430\u0433\u0438."

    const-string v3, "\"Stop EMS\" really stops the impulses (as the training\'s button). The ceiling is the strongest the hits in the game may go; the absolute limits always hold."

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo;->add(Landroid/app/Activity;Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    const-string v1, "\u041a\u0430\u0440\u0442\u0438\u043d\u0430 \u043e\u0442 \u043e\u0447\u0438\u0442\u0435"

    const-string v2, "The client\'s own view"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0410\u043a\u043e \u0438\u0441\u043a\u0430\u0448 \u0434\u0430 \u0432\u0438\u0434\u0438\u0448 \u0442\u043e\u0447\u043d\u043e \u043a\u0430\u043a\u0432\u043e \u0432\u0438\u0436\u0434\u0430 \u043a\u043b\u0438\u0435\u043d\u0442\u044a\u0442: Meta Horizon \u043d\u0430 \u0442\u0430\u0431\u043b\u0435\u0442\u0430 + \u0432 \u043e\u0447\u0438\u043b\u0430\u0442\u0430 \u041a\u0430\u043c\u0435\u0440\u0430 \u2192 Cast. \u041f\u0443\u043b\u0442\u044a\u0442 \u043e\u0441\u0442\u0430\u0432\u0430 \u0434\u0430 \u043f\u043b\u0430\u0432\u0430 \u0432\u044a\u0440\u0445\u0443 \u043a\u0430\u0440\u0442\u0438\u043d\u0430\u0442\u0430."

    const-string v3, "To see exactly what the client sees: Meta Horizon on the tablet + on the headset Camera \u2192 Cast. The pult keeps floating over the picture."

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo;->add(Landroid/app/Activity;Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    const-string v1, "\u042f\u0441\u043d\u043e"

    const-string v2, "Got it"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 45
    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo$Close;

    invoke-direct {v2, v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo$Close;-><init>(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 46
    iget-object v2, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 47
    iget-object v2, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 48
    iget-object v1, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 49
    const v1, 0x3f666666    # 0.9f

    invoke-static {p0, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->fitHeight(Landroid/app/Activity;Lcom/isaigu/gymapp/widget/XemsUi$Shell;F)V
    :try_end_96
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_96} :catch_98

    goto/16 :goto_2

    .line 50
    :catch_98
    move-exception v0

    .line 51
    const-string v1, "VrCoachInfo"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_2
.end method

.method private static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 61
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/widget/XemsLang;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
