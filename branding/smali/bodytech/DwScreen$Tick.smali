.class final Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;
.super Ljava/lang/Object;
.source "DwScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Tick"
.end annotation


# instance fields
.field private lastMac:Ljava/lang/String;

.field private lastTraining:Z

.field final s:Lcom/isaigu/gymapp/bodytech/DwScreen;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V
    .registers 3

    .prologue
    .line 2052
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2049
    const-string v0, "?"

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->lastMac:Ljava/lang/String;

    .line 2053
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 2054
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/4 v2, 0x2

    .line 2059
    :try_start_1
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->closed:Z

    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_18

    .line 2071
    :cond_17
    :goto_17
    return-void

    .line 2060
    :cond_18
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    .line 2061
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-nez v0, :cond_2a

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/BtBridge;->seek(Landroid/content/Context;)V

    .line 2062
    :cond_2a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-nez v0, :cond_75

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->lastMac:Ljava/lang/String;

    if-nez v0, :cond_3c

    :goto_34
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->training:Z

    iget-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->lastTraining:Z

    if-eq v0, v1, :cond_82

    :cond_3c
    const/4 v0, 0x1

    .line 2063
    :goto_3d
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    iput-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->lastMac:Ljava/lang/String;

    .line 2064
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/bodytech/DwScreen;->training:Z

    iput-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->lastTraining:Z

    .line 2065
    if-eqz v0, :cond_57

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-ne v0, v2, :cond_57

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    .line 2066
    :cond_57
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_6b

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-ne v0, v2, :cond_6b

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V
    :try_end_6b
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_6b} :catch_84

    .line 2070
    :cond_6b
    :goto_6b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_17

    .line 2062
    :cond_75
    :try_start_75
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;->lastMac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_7e
    .catch Ljava/lang/Throwable; {:try_start_75 .. :try_end_7e} :catch_84

    move-result v0

    if-eqz v0, :cond_3c

    goto :goto_34

    :cond_82
    const/4 v0, 0x0

    goto :goto_3d

    .line 2067
    :catch_84
    move-exception v0

    .line 2068
    const-string v1, "DwScreen.tick"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6b
.end method
