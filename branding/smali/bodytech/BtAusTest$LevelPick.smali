.class final Lcom/isaigu/gymapp/bodytech/BtAusTest$LevelPick;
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
    name = "LevelPick"
.end annotation


# instance fields
.field final t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

.field final v:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;I)V
    .registers 3

    .prologue
    .line 328
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 329
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$LevelPick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    .line 330
    iput p2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$LevelPick;->v:I

    .line 331
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 10

    .prologue
    .line 335
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 336
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$LevelPick;->v:I

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$LevelPick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->level:I

    if-le v0, v1, :cond_26

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$LevelPick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$LevelPick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/16 v4, 0x5dc

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$LevelPick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->level:I

    int-to-long v6, v1

    mul-long/2addr v4, v6

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$LevelPick;->v:I

    int-to-long v6, v1

    div-long/2addr v4, v6

    sub-long/2addr v2, v4

    iput-wide v2, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->rampFrom:J

    .line 337
    :cond_26
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$LevelPick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$LevelPick;->v:I

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->level:I

    .line 338
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$LevelPick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->render()V

    .line 339
    return-void
.end method
