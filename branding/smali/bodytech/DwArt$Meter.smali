.class final Lcom/isaigu/gymapp/bodytech/DwArt$Meter;
.super Landroid/view/View;
.source "DwArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Meter"
.end annotation


# instance fields
.field color:I

.field level:F

.field live:F

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V
    .registers 5

    .prologue
    .line 1490
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1483
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->p:Landroid/graphics/Paint;

    .line 1484
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->r:Landroid/graphics/RectF;

    .line 1485
    const v0, -0xff5111

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->color:I

    .line 1491
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    .line 1492
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 13

    .prologue
    const/4 v10, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v6, -0x1

    const/4 v1, 0x0

    .line 1496
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->getHeight()I

    move-result v0

    int-to-float v2, v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->getWidth()I

    move-result v0

    int-to-float v3, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float v8, v2, v0

    .line 1497
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->r:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, v1, v3, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1498
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1499
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->p:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_9b

    const v0, 0x1affffff

    :goto_28
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1500
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->r:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v8, v8, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1501
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->level:F

    invoke-static {v7, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float/2addr v0, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1502
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->r:Landroid/graphics/RectF;

    invoke-virtual {v3, v1, v1, v0, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1503
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->p:Landroid/graphics/Paint;

    iget v4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->color:I

    const/16 v5, 0x55

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1504
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->r:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v8, v8, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1505
    iget v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->live:F

    invoke-static {v7, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v3, v0

    .line 1506
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v0, v2

    cmpl-float v0, v3, v0

    if-lez v0, :cond_9a

    .line 1507
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->r:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, v1, v3, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1508
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1509
    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->color:I

    const v4, 0x3dcccccd    # 0.1f

    invoke-static {v2, v6, v4}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v5

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->color:I

    const v4, 0x3ee66666    # 0.45f

    invoke-static {v2, v6, v4}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v6

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, v1

    move v4, v1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1511
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v8, v8, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1512
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1514
    :cond_9a
    return-void

    .line 1499
    :cond_9b
    const v0, 0x140b2348

    goto :goto_28
.end method
