.class final Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Click;
.super Ljava/lang/Object;
.source "VrCoachOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Click"
.end annotation


# static fields
.field static final BACK:I = 0x9

.field static final CLOSE:I = 0x2

.field static final CUE:I = 0xa

.field static final CUE_L:I = 0xb

.field static final CUE_R:I = 0xc

.field static final EMS:I = 0x3

.field static final FOLD:I = 0x0

.field static final MIDDLE:I = 0x7

.field static final PAUSE:I = 0x4

.field static final PRAISE:I = 0x8

.field static final RECENTER:I = 0x6

.field static final RESUME:I = 0x5

.field static final UNFOLD:I = 0x1


# instance fields
.field private final what:I


# direct methods
.method constructor <init>(I)V
    .registers 2

    .prologue
    .line 258
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 259
    iput p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Click;->what:I

    .line 260
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 8

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 265
    :try_start_2
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 267
    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Click;->what:I

    packed-switch v2, :pswitch_data_ba

    .line 313
    :goto_a
    if-nez v1, :cond_13

    .line 314
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->app:Landroid/content/Context;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$500()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->notLinked(Landroid/content/Context;)V

    .line 316
    :cond_13
    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->refreshNow()V
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$600()V

    .line 320
    :goto_16
    return-void

    .line 269
    :pswitch_17
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->card:Landroid/widget/LinearLayout;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$000()Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 270
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->bubble:Landroid/widget/TextView;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$100()Landroid/widget/TextView;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 271
    const/16 v0, 0x38

    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->resize(I)V
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$200(I)V
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2d} :catch_2e

    goto :goto_a

    .line 317
    :catch_2e
    move-exception v0

    .line 318
    const-string v1, "VrCoachOverlay.click"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_16

    .line 274
    :pswitch_35
    :try_start_35
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->bubble:Landroid/widget/TextView;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$100()Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 275
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->card:Landroid/widget/LinearLayout;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$000()Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 276
    const/16 v0, 0x110

    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->resize(I)V
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$200(I)V

    goto :goto_a

    .line 279
    :pswitch_4c
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->hide()V

    goto :goto_16

    .line 282
    :pswitch_50
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->emsPlayPause()V

    goto :goto_a

    .line 285
    :pswitch_54
    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->send(IIILjava/lang/String;)Z

    move-result v1

    goto :goto_a

    .line 288
    :pswitch_5d
    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->send(IIILjava/lang/String;)Z

    move-result v1

    goto :goto_a

    .line 291
    :pswitch_66
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->centreTwin()Z

    move-result v2

    if-nez v2, :cond_76

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v2, v3, v4, v5}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->send(IIILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_77

    :cond_76
    move v0, v1

    :cond_77
    move v1, v0

    .line 292
    goto :goto_a

    .line 294
    :pswitch_79
    const/4 v0, 0x3

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->buzz(II)Z

    move-result v1

    goto :goto_a

    .line 297
    :pswitch_80
    const/4 v0, 0x1

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->buzz(II)Z

    move-result v1

    goto :goto_a

    .line 300
    :pswitch_87
    const/4 v0, 0x2

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->buzz(II)Z

    move-result v1

    goto/16 :goto_a

    .line 303
    :pswitch_8f
    const/16 v0, 0x9

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->send(IIILjava/lang/String;)Z

    move-result v1

    goto/16 :goto_a

    .line 306
    :pswitch_9a
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->SAY:[[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const/4 v1, 0x0

    aget-object v0, v0, v1

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->SAY:[[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    const/4 v2, 0x1

    aget-object v1, v1, v2

    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$300(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->say(Ljava/lang/String;)Z

    move-result v1

    goto/16 :goto_a

    .line 309
    :pswitch_b4
    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->toBack()V
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$400()V
    :try_end_b7
    .catch Ljava/lang/Throwable; {:try_start_35 .. :try_end_b7} :catch_2e

    goto/16 :goto_16

    .line 267
    nop

    :pswitch_data_ba
    .packed-switch 0x0
        :pswitch_17
        :pswitch_35
        :pswitch_4c
        :pswitch_50
        :pswitch_54
        :pswitch_5d
        :pswitch_66
        :pswitch_8f
        :pswitch_9a
        :pswitch_b4
        :pswitch_79
        :pswitch_80
        :pswitch_87
    .end packed-switch
.end method
