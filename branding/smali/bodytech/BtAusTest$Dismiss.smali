.class final Lcom/isaigu/gymapp/bodytech/BtAusTest$Dismiss;
.super Ljava/lang/Object;
.source "BtAusTest.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/BtAusTest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Dismiss"
.end annotation


# instance fields
.field final t:Lcom/isaigu/gymapp/bodytech/BtAusTest;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;)V
    .registers 2

    .prologue
    .line 425
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 426
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Dismiss;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    .line 427
    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    .prologue
    .line 431
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Dismiss;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->stop()V

    .line 432
    return-void
.end method
