.class final Lcom/isaigu/gymapp/bodytech/BtAusTest$Carrier;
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
    name = "Carrier"
.end annotation


# instance fields
.field final hz:I

.field final t:Lcom/isaigu/gymapp/bodytech/BtAusTest;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;I)V
    .registers 3

    .prologue
    .line 362
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 363
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Carrier;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    .line 364
    iput p2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Carrier;->hz:I

    .line 365
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 369
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 370
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Carrier;->hz:I

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Carrier;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    if-ne v0, v1, :cond_c

    .line 373
    :goto_b
    return-void

    .line 371
    :cond_c
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Carrier;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Carrier;->hz:I

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    .line 372
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Carrier;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->changed()V

    goto :goto_b
.end method
