.class final Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Refresh;
.super Ljava/lang/Object;
.source "VrCoachOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Refresh"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 339
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 342
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Refresh;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$1000()Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Refresh;

    move-result-object v0

    if-ne v0, p0, :cond_c

    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->root:Landroid/widget/FrameLayout;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$800()Landroid/widget/FrameLayout;

    move-result-object v0

    if-nez v0, :cond_d

    .line 351
    :cond_c
    :goto_c
    return-void

    .line 346
    :cond_d
    :try_start_d
    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->refreshNow()V
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$600()V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_10} :catch_1a

    .line 350
    :goto_10
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$1100()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_c

    .line 347
    :catch_1a
    move-exception v0

    .line 348
    const-string v1, "VrCoachOverlay.refresh"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_10
.end method
