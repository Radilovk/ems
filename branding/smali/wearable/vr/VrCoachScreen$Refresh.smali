.class final Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;
.super Ljava/lang/Object;
.source "VrCoachScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Refresh"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 437
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 440
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$700()Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;

    move-result-object v0

    if-ne v0, p0, :cond_c

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->isShown()Z

    move-result v0

    if-nez v0, :cond_d

    .line 449
    :cond_c
    :goto_c
    return-void

    .line 444
    :cond_d
    :try_start_d
    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refreshNow()V
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$600()V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_10} :catch_1a

    .line 448
    :goto_10
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$800()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_c

    .line 445
    :catch_1a
    move-exception v0

    .line 446
    const-string v1, "VrCoachScreen.refresh"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_10
.end method
