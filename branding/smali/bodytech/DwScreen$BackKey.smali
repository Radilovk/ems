.class final Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;
.super Ljava/lang/Object;
.source "DwScreen.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "BackKey"
.end annotation


# instance fields
.field final s:Lcom/isaigu/gymapp/bodytech/DwScreen;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V
    .registers 2

    .prologue
    .line 1857
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1858
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 1859
    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .registers 7

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1863
    const/4 v2, 0x4

    if-eq p2, v2, :cond_6

    .line 1869
    :goto_5
    return v0

    .line 1864
    :cond_6
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-ne v2, v1, :cond_17

    .line 1865
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-ne v2, v1, :cond_19

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    :cond_17
    :goto_17
    move v0, v1

    .line 1869
    goto :goto_5

    .line 1866
    :cond_19
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_26

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_17

    .line 1867
    :cond_26
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->closeTapped()V

    goto :goto_17
.end method
