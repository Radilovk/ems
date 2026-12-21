.class final Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;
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
    name = "SuitWatch"
.end annotation


# static fields
.field static final EVERY_MS:J = 0x3e8L

.field static final TRIES:I = 0x384


# instance fields
.field left:I

.field final s:Lcom/isaigu/gymapp/bodytech/DwScreen;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V
    .registers 2

    .prologue
    .line 289
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 290
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 291
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 295
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->closed:Z

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->focused()Z

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_27

    :cond_1f
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;->left:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;->left:I

    if-gez v0, :cond_28

    .line 301
    :cond_27
    :goto_27
    return-void

    .line 296
    :cond_28
    invoke-static {v1, v1}, Lcom/isaigu/gymapp/bodytech/BtBridge;->connectedMac(Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3f

    .line 297
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Reshow;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-direct {v1, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen$Reshow;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_27

    .line 300
    :cond_3f
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_27
.end method
