.class final Lcom/isaigu/gymapp/bodytech/DwScreen$LogoHold;
.super Ljava/lang/Object;
.source "DwScreen.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "LogoHold"
.end annotation


# static fields
.field static final MS:J = 0x1388L


# instance fields
.field final s:Lcom/isaigu/gymapp/bodytech/DwScreen;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V
    .registers 2

    .prologue
    .line 315
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 316
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$LogoHold;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 317
    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 8

    .prologue
    const/4 v4, 0x1

    .line 321
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 322
    if-nez v0, :cond_11

    .line 323
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$LogoHold;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 327
    :cond_10
    :goto_10
    return v4

    .line 324
    :cond_11
    if-eq v0, v4, :cond_16

    const/4 v1, 0x3

    if-ne v0, v1, :cond_10

    .line 325
    :cond_16
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$LogoHold;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_10
.end method

.method public run()V
    .registers 2

    .prologue
    .line 332
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$LogoHold;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->service()V

    .line 333
    return-void
.end method
