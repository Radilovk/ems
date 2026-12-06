.class final Lcom/isaigu/gymapp/bodytech/BtAusTest$Level;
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
    name = "Level"
.end annotation


# instance fields
.field final t:Lcom/isaigu/gymapp/bodytech/BtAusTest;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;)V
    .registers 2

    .prologue
    .line 311
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 312
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Level;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    .line 313
    return-void
.end method


# virtual methods
.method public onStep(I)V
    .registers 7

    .prologue
    const/4 v1, 0x1

    .line 317
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Level;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->level:I

    const/16 v2, 0xa

    if-ge v0, v2, :cond_36

    move v0, v1

    .line 318
    :goto_a
    if-gez p1, :cond_1c

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Level;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/BtAusTest;->level:I

    if-le v2, v1, :cond_1c

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Level;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/BtAusTest;->level:I

    add-int/lit8 v2, v2, -0x1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 319
    :cond_1c
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Level;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    const/16 v3, 0x63

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Level;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/BtAusTest;->level:I

    mul-int/2addr v0, p1

    add-int/2addr v0, v4

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v2, Lcom/isaigu/gymapp/bodytech/BtAusTest;->level:I

    .line 320
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Level;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->render()V

    .line 321
    return-void

    .line 317
    :cond_36
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Level;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->level:I

    const/16 v2, 0x28

    if-ge v0, v2, :cond_40

    const/4 v0, 0x2

    goto :goto_a

    :cond_40
    const/4 v0, 0x5

    goto :goto_a
.end method
