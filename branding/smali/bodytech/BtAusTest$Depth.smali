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
    .line 398
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 399
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Depth;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    .line 400
    return-void
.end method


# virtual methods
.method public onStep(I)V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 404
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Depth;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    const/16 v2, 0x55

    if-ne v0, v2, :cond_a

    .line 411
    :cond_9
    :goto_9
    return-void

    :cond_a
    move v0, v1

    .line 406
    :goto_b
    sget-object v2, Lcom/isaigu/gymapp/bodytech/BtAusTest;->DEPTHS:[I

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    if-ge v0, v2, :cond_1f

    sget-object v2, Lcom/isaigu/gymapp/bodytech/BtAusTest;->DEPTHS:[I

    aget v2, v2, v0

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Depth;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    if-ge v2, v3, :cond_1f

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 407
    :cond_1f
    sget-object v2, Lcom/isaigu/gymapp/bodytech/BtAusTest;->DEPTHS:[I

    sget-object v3, Lcom/isaigu/gymapp/bodytech/BtAusTest;->DEPTHS:[I

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    add-int/2addr v0, p1

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aget v0, v2, v0

    .line 408
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Depth;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    if-eq v0, v1, :cond_9

    .line 409
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Depth;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iput v0, v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    .line 410
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Depth;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->changed()V

    goto :goto_9
.end method
