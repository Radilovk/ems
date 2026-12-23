.class final Lcom/isaigu/gymapp/widget/XemsNav$Lift;
.super Ljava/lang/Object;
.source "XemsNav.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/widget/XemsNav;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Lift"
.end annotation


# instance fields
.field private final key:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 601
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 602
    iput-object p1, p0, Lcom/isaigu/gymapp/widget/XemsNav$Lift;->key:Ljava/lang/String;

    .line 603
    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 608
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->dwFixed()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 623
    :goto_7
    return v0

    .line 612
    :cond_8
    const/4 v1, 0x0

    :try_start_9
    invoke-virtual {p1, v1}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 613
    const-string v1, "xems_nav"

    iget-object v2, p0, Lcom/isaigu/gymapp/widget/XemsNav$Lift;->key:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    .line 614
    new-instance v2, Landroid/view/View$DragShadowBuilder;

    invoke-direct {v2, p1}, Landroid/view/View$DragShadowBuilder;-><init>(Landroid/view/View;)V

    .line 615
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x18

    if-lt v3, v4, :cond_30

    .line 616
    iget-object v3, p0, Lcom/isaigu/gymapp/widget/XemsNav$Lift;->key:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result v1

    .line 617
    :goto_26
    if-eqz v1, :cond_2e

    .line 618
    const v2, 0x3e99999a    # 0.3f

    invoke-virtual {p1, v2}, Landroid/view/View;->setAlpha(F)V

    :cond_2e
    move v0, v1

    .line 620
    goto :goto_7

    .line 616
    :cond_30
    iget-object v3, p0, Lcom/isaigu/gymapp/widget/XemsNav$Lift;->key:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/view/View;->startDrag(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z
    :try_end_36
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_36} :catch_38

    move-result v1

    goto :goto_26

    .line 621
    :catch_38
    move-exception v1

    .line 622
    const-string v2, "XemsNav.lift"

    invoke-static {v2, v1}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_7
.end method
