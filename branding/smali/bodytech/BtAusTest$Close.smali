.class final Lcom/isaigu/gymapp/bodytech/BtAusTest$Close;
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
    name = "Close"
.end annotation


# instance fields
.field final t:Lcom/isaigu/gymapp/bodytech/BtAusTest;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;)V
    .registers 2

    .prologue
    .line 487
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 488
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Close;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    .line 489
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 493
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Close;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 494
    return-void
.end method
