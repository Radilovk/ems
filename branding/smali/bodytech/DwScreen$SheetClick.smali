.class final Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;
.super Ljava/lang/Object;
.source "DwScreen.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SheetClick"
.end annotation


# instance fields
.field final arg:I

.field final s:Lcom/isaigu/gymapp/bodytech/DwScreen;

.field final sheet:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

.field final what:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwScreen;Lcom/isaigu/gymapp/widget/XemsUi$Shell;II)V
    .registers 5

    .prologue
    .line 1811
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1812
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 1813
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;->sheet:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 1814
    iput p3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;->what:I

    .line 1815
    iput p4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;->arg:I

    .line 1816
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 1821
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;->sheet:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7} :catch_11

    .line 1824
    :goto_7
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;->what:I

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;->arg:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->act(IILandroid/view/View;)V

    .line 1825
    return-void

    .line 1822
    :catch_11
    move-exception v0

    goto :goto_7
.end method
