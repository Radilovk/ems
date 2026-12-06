.class final Lcom/isaigu/gymapp/bodytech/BtAusTest$Wave;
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
    name = "Wave"
.end annotation


# instance fields
.field final t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

.field final w:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;I)V
    .registers 3

    .prologue
    .line 436
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 437
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Wave;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    .line 438
    iput p2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Wave;->w:I

    .line 439
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 443
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 444
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Wave;->w:I

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Wave;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->wave:I

    if-ne v0, v1, :cond_c

    .line 447
    :goto_b
    return-void

    .line 445
    :cond_c
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Wave;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Wave;->w:I

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->wave:I

    .line 446
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Wave;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->changed()V

    goto :goto_b
.end method
