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
    .line 240
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 241
    iput p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Click;->what:I

    .line 242
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    const/4 v0, 0x1

    .line 247
    :try_start_1
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 249
    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Click;->what:I

    packed-switch v1, :pswitch_data_96

    .line 286
    :goto_9
    if-nez v0, :cond_12

    .line 287
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->app:Landroid/content/Context;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$500()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->notLinked(Landroid/content/Context;)V

    .line 289
    :cond_12
    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->refreshNow()V
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$600()V

    .line 293
    :goto_15
    return-void

    .line 251
    :pswitch_16
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->card:Landroid/widget/LinearLayout;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$000()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 252
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->bubble:Landroid/widget/TextView;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$100()Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 253
    const/16 v1, 0x38

    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->resize(I)V
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$200(I)V
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_2c} :catch_2d

    goto :goto_9

    .line 290
    :catch_2d
    move-exception v0

    .line 291
    const-string v1, "VrCoachOverlay.click"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_15

    .line 256
    :pswitch_34
    :try_start_34
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->bubble:Landroid/widget/TextView;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$100()Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 257
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->card:Landroid/widget/LinearLayout;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$000()Landroid/widget/LinearLayout;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 258
    const/16 v1, 0x110

    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->resize(I)V
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$200(I)V

    goto :goto_9

    .line 261
    :pswitch_4b
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->hide()V

    goto :goto_15

    .line 264
    :pswitch_4f
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->emsPlayPause()V

    goto :goto_9

    .line 267
    :pswitch_53
    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->send(IIILjava/lang/String;)Z

    move-result v0

    goto :goto_9

    .line 270
    :pswitch_5c
    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->send(IIILjava/lang/String;)Z

    move-result v0

    goto :goto_9

    .line 273
    :pswitch_65
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->send(IIILjava/lang/String;)Z

    move-result v0

    goto :goto_9

    .line 276
    :pswitch_6e
    const/16 v0, 0x9

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->send(IIILjava/lang/String;)Z

    move-result v0

    goto :goto_9

    .line 279
    :pswitch_78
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

    move-result v0

    goto/16 :goto_9

    .line 282
    :pswitch_92
    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->toBack()V
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$400()V
    :try_end_95
    .catch Ljava/lang/Throwable; {:try_start_34 .. :try_end_95} :catch_2d

    goto :goto_15

    .line 249
    :pswitch_data_96
    .packed-switch 0x0
        :pswitch_16
        :pswitch_34
        :pswitch_4b
        :pswitch_4f
        :pswitch_53
        :pswitch_5c
        :pswitch_65
        :pswitch_6e
        :pswitch_78
        :pswitch_92
    .end packed-switch
.end method
