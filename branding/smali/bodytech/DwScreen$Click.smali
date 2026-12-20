.class final Lcom/isaigu/gymapp/bodytech/DwScreen$Click;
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
    name = "Click"
.end annotation


# instance fields
.field final arg:I

.field final s:Lcom/isaigu/gymapp/bodytech/DwScreen;

.field final what:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V
    .registers 4

    .prologue
    .line 1816
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1817
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 1818
    iput p2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;->what:I

    .line 1819
    iput p3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;->arg:I

    .line 1820
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 1825
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;->what:I

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;->arg:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->act(IILandroid/view/View;)V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_9} :catch_a

    .line 1829
    :goto_9
    return-void

    .line 1826
    :catch_a
    move-exception v0

    .line 1827
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DwScreen.act"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_9
.end method
