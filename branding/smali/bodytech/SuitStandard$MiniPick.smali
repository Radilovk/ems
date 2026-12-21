.class final Lcom/isaigu/gymapp/bodytech/SuitStandard$MiniPick;
.super Ljava/lang/Object;
.source "SuitStandard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/SuitStandard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MiniPick"
.end annotation


# instance fields
.field final m:Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;

.field final std:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;I)V
    .registers 3

    .prologue
    .line 233
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 234
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$MiniPick;->m:Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;

    .line 235
    iput p2, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$MiniPick;->std:I

    .line 236
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 241
    :try_start_0
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/SuitStandard;->unlocked()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$MiniPick;->m:Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->mac:Ljava/lang/String;

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/SuitStandard;->get(Ljava/lang/String;)I

    move-result v0

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$MiniPick;->std:I

    if-ne v0, v1, :cond_13

    .line 252
    :cond_12
    :goto_12
    return-void

    .line 242
    :cond_13
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 243
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$MiniPick;->m:Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$MiniPick;->m:Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->mac:Ljava/lang/String;

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$MiniPick;->std:I

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/bodytech/SuitStandard;->set(Landroid/content/Context;Ljava/lang/String;I)V

    .line 244
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$MiniPick;->m:Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->render()V

    .line 245
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$MiniPick;->m:Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->item:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/train/model/TrainItem;

    .line 246
    if-eqz v0, :cond_12

    iget-object v1, v0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    if-eqz v1, :cond_12

    iget-object v1, v0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->start:Z

    if-eqz v1, :cond_12

    .line 247
    invoke-virtual {v0}, Lcom/isaigu/gymapp/train/model/TrainItem;->onParamsChange()V
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_41} :catch_42

    goto :goto_12

    .line 249
    :catch_42
    move-exception v0

    .line 250
    const-string v1, "SuitStandard.miniPick"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_12
.end method
