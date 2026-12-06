.class final Lcom/isaigu/gymapp/bodytech/BtAusTest$Preset;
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
    name = "Preset"
.end annotation


# instance fields
.field final i:I

.field final t:Lcom/isaigu/gymapp/bodytech/BtAusTest;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;I)V
    .registers 3

    .prologue
    .line 380
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 381
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Preset;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    .line 382
    iput p2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Preset;->i:I

    .line 383
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 387
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 388
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Preset;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    sget-object v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESETS:[[I

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Preset;->i:I

    aget-object v1, v1, v2

    const/4 v2, 0x0

    aget v1, v1, v2

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    .line 389
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Preset;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    sget-object v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESETS:[[I

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Preset;->i:I

    aget-object v1, v1, v2

    const/4 v2, 0x1

    aget v1, v1, v2

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    .line 390
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Preset;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->changed()V

    .line 391
    return-void
.end method
