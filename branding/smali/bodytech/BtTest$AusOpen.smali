.class final Lcom/isaigu/gymapp/bodytech/BtTest$AusOpen;
.super Ljava/lang/Object;
.source "BtTest.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/BtTest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "AusOpen"
.end annotation


# instance fields
.field final t:Lcom/isaigu/gymapp/bodytech/BtTest;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/BtTest;)V
    .registers 2

    .prologue
    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/BtTest$AusOpen;->t:Lcom/isaigu/gymapp/bodytech/BtTest;

    .line 77
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 81
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 82
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtTest$AusOpen;->t:Lcom/isaigu/gymapp/bodytech/BtTest;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtTest;->stop()V

    .line 83
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtTest$AusOpen;->t:Lcom/isaigu/gymapp/bodytech/BtTest;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/BtTest;->a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtTest$AusOpen;->t:Lcom/isaigu/gymapp/bodytech/BtTest;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/BtTest;->mac:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->open(Landroid/app/Activity;Ljava/lang/String;)V

    .line 84
    return-void
.end method
