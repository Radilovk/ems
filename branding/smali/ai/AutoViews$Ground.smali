.class public final Lcom/isaigu/gymapp/ai/AutoViews$Ground;
.super Landroid/graphics/drawable/Drawable;
.source "AutoViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/ai/AutoViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Ground"
.end annotation


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final dst:Landroid/graphics/RectF;

.field private final paint:Landroid/graphics/Paint;

.field private spot:Landroid/graphics/Bitmap;

.field private spotH:I

.field private spotLook:I

.field private spotW:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 914
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 909
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->paint:Landroid/graphics/Paint;

    .line 911
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spotLook:I

    .line 912
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->dst:Landroid/graphics/RectF;

    .line 915
    iput-object p1, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->ctx:Landroid/content/Context;

    .line 916
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 8

    .prologue
    const/4 v0, 0x1

    .line 920
    invoke-virtual {p0}, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 921
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v3

    .line 922
    if-lez v2, :cond_11

    if-gtz v3, :cond_12

    .line 934
    :cond_11
    :goto_11
    return-void

    .line 923
    :cond_12
    iget-object v4, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->ctx:Landroid/content/Context;

    invoke-static {v4}, Lcom/isaigu/gymapp/bodytech/FigureLook;->get(Landroid/content/Context;)I

    move-result v4

    .line 924
    if-ne v4, v0, :cond_50

    .line 925
    :goto_1a
    if-nez v0, :cond_20

    sget-boolean v5, Lcom/isaigu/gymapp/widget/XemsUi;->dark:Z

    if-eqz v5, :cond_11

    .line 926
    :cond_20
    iget-object v5, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spot:Landroid/graphics/Bitmap;

    if-eqz v5, :cond_30

    iget v5, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spotLook:I

    if-ne v5, v4, :cond_30

    iget v5, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spotW:I

    if-ne v5, v2, :cond_30

    iget v5, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spotH:I

    if-eq v5, v3, :cond_40

    .line 927
    :cond_30
    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/FigureLook;->spotColor(Z)I

    move-result v0

    invoke-static {v2, v3, v0}, Lcom/isaigu/gymapp/bodytech/FigureLook;->spot(III)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spot:Landroid/graphics/Bitmap;

    .line 928
    iput v4, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spotLook:I

    .line 929
    iput v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spotW:I

    .line 930
    iput v3, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spotH:I

    .line 932
    :cond_40
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->dst:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 933
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spot:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->dst:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_11

    .line 924
    :cond_50
    const/4 v0, 0x0

    goto :goto_1a
.end method

.method public getOpacity()I
    .registers 2

    .prologue
    .line 947
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 2

    .prologue
    .line 939
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    .prologue
    .line 943
    return-void
.end method
