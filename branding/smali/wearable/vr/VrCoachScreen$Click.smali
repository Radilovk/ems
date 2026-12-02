.class final Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;
.super Ljava/lang/Object;
.source "VrCoachScreen.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Click"
.end annotation


# static fields
.field static final CAST:I = 0xe

.field static final DONE:I = 0x10

.field static final EMS:I = 0x1

.field static final FINISH:I = 0x7

.field static final HAPTICS:I = 0xf

.field static final INFO:I = 0x0

.field static final LEVEL_DOWN:I = 0x5

.field static final LEVEL_UP:I = 0x6

.field static final MIDDLE:I = 0xd

.field static final PAUSE:I = 0x3

.field static final RECENTER:I = 0xc

.field static final RESUME:I = 0x4

.field static final ROOM:I = 0xb

.field static final SKIP:I = 0x8

.field static final START:I = 0x2

.field static final TRACK:I = 0xa

.field static final TUTORIAL:I = 0x9


# instance fields
.field private final what:I


# direct methods
.method constructor <init>(I)V
    .registers 2

    .prologue
    .line 341
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 342
    iput p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;->what:I

    .line 343
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 348
    :try_start_0
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 349
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;->what:I

    packed-switch v0, :pswitch_data_b4

    .line 403
    :cond_8
    :goto_8
    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refreshNow()V
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$600()V

    .line 407
    :goto_b
    return-void

    .line 351
    :pswitch_c
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->activity:Landroid/app/Activity;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$100()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachInfo;->show(Landroid/app/Activity;)V
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_13} :catch_14

    goto :goto_8

    .line 404
    :catch_14
    move-exception v0

    .line 405
    const-string v1, "VrCoachScreen.click"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_b

    .line 354
    :pswitch_1b
    :try_start_1b
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->emsPlayPause()V

    goto :goto_8

    .line 357
    :pswitch_1f
    const/4 v0, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->cmd(III)Z

    goto :goto_8

    .line 360
    :pswitch_26
    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->cmd(III)Z

    goto :goto_8

    .line 363
    :pswitch_2d
    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->cmd(III)Z

    goto :goto_8

    .line 366
    :pswitch_34
    const/4 v0, 0x5

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->cmd(III)Z

    goto :goto_8

    .line 369
    :pswitch_3b
    const/4 v0, 0x5

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->cmd(III)Z

    goto :goto_8

    .line 372
    :pswitch_42
    const/4 v0, 0x4

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->cmd(III)Z

    goto :goto_8

    .line 375
    :pswitch_49
    const/4 v0, 0x7

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->cmd(III)Z

    goto :goto_8

    .line 378
    :pswitch_50
    const/16 v0, 0xb

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->cmd(III)Z

    goto :goto_8

    .line 381
    :pswitch_58
    const/16 v0, 0x8

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->cmd(III)Z

    goto :goto_8

    .line 384
    :pswitch_60
    const/16 v0, 0xa

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->cmd(III)Z

    goto :goto_8

    .line 387
    :pswitch_68
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->cmd(III)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "\u2713 \u0426\u0435\u043d\u0442\u0440\u0438\u0440\u0430\u043d\u043e"

    const-string v1, "\u2713 Centred"

    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$200(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->flashSent(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$300(Ljava/lang/String;)V

    goto :goto_8

    .line 390
    :pswitch_7d
    const/16 v0, 0x9

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->cmd(III)Z

    move-result v0

    if-eqz v0, :cond_8

    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->twin:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$400()Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    move-result-object v0

    if-eqz v0, :cond_8

    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->twin:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$400()Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markMiddle()V

    goto/16 :goto_8

    .line 393
    :pswitch_96
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->activity:Landroid/app/Activity;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$100()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->startCast(Landroid/app/Activity;)V

    goto/16 :goto_8

    .line 396
    :pswitch_9f
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->activity:Landroid/app/Activity;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$100()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->openSettings(Landroid/app/Activity;)V

    goto/16 :goto_8

    .line 399
    :pswitch_a8
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$500()Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v0

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_b1
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_b1} :catch_14

    goto/16 :goto_8

    .line 349
    nop

    :pswitch_data_b4
    .packed-switch 0x0
        :pswitch_c
        :pswitch_1b
        :pswitch_1f
        :pswitch_26
        :pswitch_2d
        :pswitch_34
        :pswitch_3b
        :pswitch_42
        :pswitch_49
        :pswitch_50
        :pswitch_58
        :pswitch_60
        :pswitch_68
        :pswitch_7d
        :pswitch_96
        :pswitch_9f
        :pswitch_a8
    .end packed-switch
.end method
