.class final Lcom/isaigu/gymapp/bodytech/BtAusTest$Channel;
.super Ljava/lang/Object;
.source "BtAusTest.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/BtAusTest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Channel"
.end annotation


# instance fields
.field final ch:I

.field final t:Lcom/isaigu/gymapp/bodytech/BtAusTest;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;I)V
    .registers 3

    .prologue
    .line 344
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 345
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Channel;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    .line 346
    iput p2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Channel;->ch:I

    .line 347
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 351
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 352
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Channel;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Channel;->ch:I

    if-ne v0, v1, :cond_16

    .line 353
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Channel;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->stop()V

    .line 354
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Channel;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->render()V

    .line 358
    :goto_15
    return-void

    .line 356
    :cond_16
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Channel;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Channel;->ch:I

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->start(I)V

    goto :goto_15
.end method
