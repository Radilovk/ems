.class final Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;
.super Ljava/lang/Object;
.source "SuitStandard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/SuitStandard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Mini"
.end annotation


# instance fields
.field final c:Landroid/content/Context;

.field final item:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/isaigu/gymapp/train/model/TrainItem;",
            ">;"
        }
    .end annotation
.end field

.field final mac:Ljava/lang/String;

.field final tiles:[Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/isaigu/gymapp/train/model/TrainItem;)V
    .registers 5

    .prologue
    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 194
    const/4 v0, 0x2

    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->tiles:[Landroid/widget/TextView;

    .line 197
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->c:Landroid/content/Context;

    .line 198
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->mac:Ljava/lang/String;

    .line 199
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->item:Ljava/lang/ref/WeakReference;

    .line 200
    return-void
.end method


# virtual methods
.method render()V
    .registers 10

    .prologue
    const/4 v1, 0x0

    .line 203
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->mac:Ljava/lang/String;

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/SuitStandard;->get(Ljava/lang/String;)I

    move-result v4

    .line 204
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->c:Landroid/content/Context;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v5, v0

    move v3, v1

    .line 205
    :goto_11
    const/4 v0, 0x2

    if-ge v3, v0, :cond_79

    .line 206
    if-ne v3, v4, :cond_5d

    const/4 v0, 0x1

    .line 207
    :goto_17
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->tiles:[Landroid/widget/TextView;

    aget-object v6, v2, v3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_5f

    const-string v2, "\u2713 "

    :goto_24
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    if-nez v3, :cond_62

    const-string v2, "XEMS"

    :goto_2c
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 208
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->tiles:[Landroid/widget/TextView;

    aget-object v6, v2, v3

    if-eqz v0, :cond_65

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->ON_ACCENT:I

    :goto_3f
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 209
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->tiles:[Landroid/widget/TextView;

    aget-object v2, v2, v3

    if-eqz v0, :cond_68

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->c:Landroid/content/Context;

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v0, v6, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->glow(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 210
    :goto_50
    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    .line 209
    invoke-static {v0, v6, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 205
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_11

    :cond_5d
    move v0, v1

    .line 206
    goto :goto_17

    .line 207
    :cond_5f
    const-string v2, ""

    goto :goto_24

    :cond_62
    const-string v2, "X-Body"

    goto :goto_2c

    .line 208
    :cond_65
    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    goto :goto_3f

    .line 210
    :cond_68
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->STROKE:I

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->c:Landroid/content/Context;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto :goto_50

    .line 212
    :cond_79
    return-void
.end method
