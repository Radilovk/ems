.class final Lcom/isaigu/gymapp/widget/XemsNav$OpenDeepWave;
.super Ljava/lang/Object;
.source "XemsNav.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/widget/XemsNav;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "OpenDeepWave"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 252
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 253
    iput-object p1, p0, Lcom/isaigu/gymapp/widget/XemsNav$OpenDeepWave;->a:Landroid/app/Activity;

    .line 254
    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 258
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsNav$OpenDeepWave;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 261
    :cond_8
    :goto_8
    return-void

    .line 259
    :cond_9
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->dwStudio()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->goClients()V

    .line 260
    :cond_12
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->dwOnly()Z

    move-result v0

    if-nez v0, :cond_24

    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->dwStudio()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->studioReady()Z

    move-result v0

    if-eqz v0, :cond_8

    :cond_24
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsNav$OpenDeepWave;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->open(Landroid/app/Activity;)V

    goto :goto_8
.end method
