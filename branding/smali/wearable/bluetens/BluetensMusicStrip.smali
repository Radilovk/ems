.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;
.super Landroid/view/View;
.source "BluetensMusicStrip.java"


# static fields
.field public static final C_BASS:I = -0x1fb430

.field public static final C_HIGH:I = -0xa4fdf

.field public static final C_MID:I = -0xc82f15


# instance fields
.field private head:F

.field private final paint:Landroid/graphics/Paint;

.field private result:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 25
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 19
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    .line 22
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head:F

    .line 26
    return-void
.end method

.method public static color(I)I
    .registers 2

    .prologue
    .line 40
    if-nez p0, :cond_6

    const v0, -0x1fb430

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x1

    if-ne p0, v0, :cond_d

    const v0, -0xc82f15

    goto :goto_5

    .line 41
    :cond_d
    const/4 v0, 0x2

    if-ne p0, v0, :cond_14

    const v0, -0xa4fdf

    goto :goto_5

    :cond_14
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    goto :goto_5
.end method


# virtual methods
.method public head(F)V
    .registers 2

    .prologue
    .line 35
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head:F

    .line 36
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->invalidate()V

    .line 37
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 16

    .prologue
    .line 46
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->getWidth()I

    move-result v8

    .line 47
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->getHeight()I

    move-result v9

    .line 48
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 49
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 50
    int-to-float v0, v9

    const v1, 0x3df5c28f    # 0.12f

    mul-float v5, v0, v1

    .line 51
    const/4 v1, 0x0

    const/4 v2, 0x0

    int-to-float v3, v8

    int-to-float v4, v9

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    move v6, v5

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 52
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->result:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    .line 53
    if-eqz v7, :cond_2f

    iget v0, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    if-gtz v0, :cond_30

    .line 82
    :cond_2f
    :goto_2f
    return-void

    .line 56
    :cond_30
    int-to-float v0, v9

    const v1, 0x3da3d70a    # 0.08f

    mul-float/2addr v0, v1

    .line 57
    int-to-float v1, v9

    sub-float v4, v1, v0

    .line 58
    int-to-float v1, v9

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v0, v2

    sub-float v10, v1, v0

    .line 59
    const/high16 v0, 0x3fc00000    # 1.5f

    int-to-float v1, v8

    const/high16 v2, 0x44160000    # 600.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v11

    .line 60
    iget-object v12, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    .line 62
    const/4 v0, 0x0

    move v6, v0

    :goto_4c
    const/4 v0, 0x2

    if-ge v6, v0, :cond_b9

    .line 63
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_53
    :goto_53
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b5

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 64
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v2, 0x4

    if-eq v1, v2, :cond_53

    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_a9

    const/4 v1, 0x1

    move v2, v1

    :goto_6b
    if-nez v6, :cond_ac

    const/4 v1, 0x1

    :goto_6e
    if-ne v2, v1, :cond_53

    .line 67
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    add-int/lit16 v1, v1, -0xbb8

    int-to-float v1, v1

    iget v2, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 68
    int-to-float v2, v8

    mul-float/2addr v1, v2

    .line 69
    const v2, 0x3da3d70a    # 0.08f

    const/high16 v3, 0x3f800000    # 1.0f

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v2, v10

    sub-float v2, v4, v2

    .line 70
    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->color(I)I

    move-result v0

    .line 71
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    if-nez v6, :cond_ae

    const/16 v5, 0x55

    invoke-static {v0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v0

    :goto_9d
    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 72
    add-float v3, v1, v11

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_53

    .line 64
    :cond_a9
    const/4 v1, 0x0

    move v2, v1

    goto :goto_6b

    :cond_ac
    const/4 v1, 0x0

    goto :goto_6e

    .line 71
    :cond_ae
    const/16 v5, 0xe6

    invoke-static {v0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v0

    goto :goto_9d

    .line 62
    :cond_b5
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_4c

    .line 75
    :cond_b9
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_2f

    .line 76
    const/high16 v0, 0x3f800000    # 1.0f

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    int-to-float v1, v8

    mul-float v3, v0, v1

    .line 77
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->BG:I

    const/16 v2, 0x88

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 78
    const/4 v1, 0x0

    const/4 v2, 0x0

    int-to-float v4, v9

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 79
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 80
    const/high16 v0, 0x3fc00000    # 1.5f

    sub-float v1, v3, v0

    const/4 v2, 0x0

    const/high16 v0, 0x3fc00000    # 1.5f

    add-float/2addr v3, v0

    int-to-float v4, v9

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_2f
.end method

.method public set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V
    .registers 3

    .prologue
    .line 29
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->result:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    .line 30
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head:F

    .line 31
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->invalidate()V

    .line 32
    return-void
.end method
