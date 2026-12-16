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
    .line 1922
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1923
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 1924
    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .registers 7

    .prologue
    const/4 v0, 0x1

    .line 1928
    const/4 v1, 0x4

    if-eq p2, v1, :cond_6

    const/4 v0, 0x0

    .line 1933
    :cond_5
    :goto_5
    return v0

    .line 1929
    :cond_6
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-ne v1, v0, :cond_5

    .line 1930
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_19

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_5

    .line 1931
    :cond_19
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->closeTapped()V

    goto :goto_5
.end method
