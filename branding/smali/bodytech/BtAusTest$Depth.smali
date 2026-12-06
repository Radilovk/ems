.class final Lcom/isaigu/gymapp/bodytech/BtAusTest$Depth;
.super Ljava/lang/Object;
.source "BtAusTest.java"

# interfaces
.implements Lcom/isaigu/gymapp/widget/XemsUi$OnStep;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/BtAusTest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Depth"
.end annotation


# instance fields
.field final t:Lcom/isaigu/gymapp/bodytech/BtAusTest;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;)V
    .registers 2

    .prologue
    .line 345
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 346
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Depth;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    .line 347
    return-void
.end method


# virtual methods
.method public onStep(I)V
    .registers 5

    .prologue
    .line 351
    const/4 v0, 0x1

    const/4 v1, 0x4

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Depth;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    add-int/2addr v2, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 352
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Depth;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    if-ne v0, v1, :cond_16

    .line 355
    :goto_15
    return-void

    .line 353
    :cond_16
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Depth;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iput v0, v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    .line 354
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Depth;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->changed()V

    goto :goto_15
.end method
