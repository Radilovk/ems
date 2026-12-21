.class final Lcom/isaigu/gymapp/bodytech/DwScreen$Refresh;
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
    name = "Refresh"
.end annotation


# instance fields
.field final s:Lcom/isaigu/gymapp/bodytech/DwScreen;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V
    .registers 2

    .prologue
    .line 2009
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2010
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Refresh;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 2011
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2016
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Refresh;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Refresh;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_11

    .line 2021
    :cond_10
    :goto_10
    return-void

    .line 2017
    :cond_11
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Refresh;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_16} :catch_17

    goto :goto_10

    .line 2018
    :catch_17
    move-exception v0

    .line 2019
    const-string v1, "DwScreen.refresh"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_10
.end method
