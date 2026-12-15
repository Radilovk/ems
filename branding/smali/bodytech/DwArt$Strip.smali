.class final Lcom/isaigu/gymapp/bodytech/DwArt$Strip;
.super Landroid/view/View;
.source "DwArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Strip"
.end annotation


# instance fields
.field colors:[I

.field elapsed:D

.field lit:I

.field minutes:[I

.field names:[Ljava/lang/String;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

.field private final txt:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V
    .registers 6

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 1386
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1375
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->p:Landroid/graphics/Paint;

    .line 1376
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->txt:Landroid/graphics/Paint;

    .line 1377
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->r:Landroid/graphics/RectF;

    .line 1378
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    .line 1379
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->colors:[I

    .line 1380
    new-array v0, v1, [Ljava/lang/String;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->names:[Ljava/lang/String;

    .line 1382
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->elapsed:D

    .line 1383
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->lit:I

    .line 1387
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    .line 1388
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1389
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 26

    .prologue
    .line 1393
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v12, v4, Landroid/util/DisplayMetrics;->density:F

    .line 1394
    const-wide/16 v6, 0x0

    .line 1395
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    array-length v8, v5

    const/4 v4, 0x0

    move-wide v10, v6

    :goto_13
    if-ge v4, v8, :cond_1d

    aget v6, v5, v4

    int-to-double v6, v6

    add-double/2addr v6, v10

    add-int/lit8 v4, v4, 0x1

    move-wide v10, v6

    goto :goto_13

    .line 1396
    :cond_1d
    const-wide/16 v4, 0x0

    cmpg-double v4, v10, v4

    if-gtz v4, :cond_24

    .line 1434
    :cond_23
    :goto_23
    return-void

    .line 1397
    :cond_24
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->getWidth()I

    move-result v4

    int-to-float v13, v4

    .line 1398
    const/high16 v4, 0x41200000    # 10.0f

    mul-float v14, v4, v12

    const/high16 v4, 0x40800000    # 4.0f

    mul-float v15, v4, v12

    .line 1399
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    array-length v4, v4

    add-int/lit8 v4, v4, -0x1

    int-to-float v4, v4

    mul-float/2addr v4, v15

    sub-float v16, v13, v4

    .line 1400
    const/4 v5, 0x0

    .line 1401
    const-wide/16 v6, 0x0

    .line 1402
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->txt:Landroid/graphics/Paint;

    const/high16 v8, 0x41400000    # 12.0f

    mul-float/2addr v8, v12

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1403
    const/4 v4, 0x0

    :goto_4a
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    array-length v8, v8

    if-ge v4, v8, :cond_231

    .line 1404
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    aget v8, v8, v4

    int-to-float v8, v8

    mul-float v8, v8, v16

    float-to-double v8, v8

    div-double/2addr v8, v10

    double-to-float v0, v8

    move/from16 v17, v0

    .line 1405
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->r:Landroid/graphics/RectF;

    const/4 v9, 0x0

    add-float v18, v5, v17

    move/from16 v0, v18

    invoke-virtual {v8, v5, v9, v0, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1406
    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->elapsed:D

    const-wide/16 v18, 0x0

    cmpl-double v8, v8, v18

    if-ltz v8, :cond_1e8

    const/4 v8, 0x0

    .line 1407
    :goto_76
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->colors:[I

    move-object/from16 v18, v0

    aget v18, v18, v4

    if-eqz v8, :cond_1fa

    const/16 v8, 0x55

    :goto_86
    move/from16 v0, v18

    invoke-static {v0, v8}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v8

    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1408
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->r:Landroid/graphics/RectF;

    const/high16 v9, 0x40000000    # 2.0f

    div-float v9, v14, v9

    const/high16 v18, 0x40000000    # 2.0f

    div-float v18, v14, v18

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->p:Landroid/graphics/Paint;

    move-object/from16 v19, v0

    move-object/from16 v0, p1

    move/from16 v1, v18

    move-object/from16 v2, v19

    invoke-virtual {v0, v8, v9, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1409
    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->elapsed:D

    const-wide/16 v18, 0x0

    cmpl-double v8, v8, v18

    if-ltz v8, :cond_126

    .line 1410
    const-wide/high16 v8, 0x404e000000000000L    # 60.0

    mul-double/2addr v8, v6

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    move-object/from16 v18, v0

    aget v18, v18, v4

    move/from16 v0, v18

    int-to-double v0, v0

    move-wide/from16 v18, v0

    const-wide/high16 v20, 0x404e000000000000L    # 60.0

    mul-double v18, v18, v20

    .line 1411
    const-wide/16 v20, 0x0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->elapsed:D

    move-wide/from16 v22, v0

    sub-double v8, v22, v8

    move-wide/from16 v0, v18

    invoke-static {v0, v1, v8, v9}, Ljava/lang/Math;->min(DD)D

    move-result-wide v8

    move-wide/from16 v0, v20

    invoke-static {v0, v1, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v8

    .line 1412
    const-wide/16 v20, 0x0

    cmpl-double v20, v8, v20

    if-lez v20, :cond_126

    .line 1413
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->r:Landroid/graphics/RectF;

    move-object/from16 v20, v0

    const/16 v21, 0x0

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v22, v0

    mul-double v8, v8, v22

    div-double v8, v8, v18

    double-to-float v8, v8

    add-float/2addr v8, v5

    move-object/from16 v0, v20

    move/from16 v1, v21

    invoke-virtual {v0, v5, v1, v8, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1414
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->colors:[I

    aget v9, v9, v4

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 1415
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->r:Landroid/graphics/RectF;

    const/high16 v9, 0x40000000    # 2.0f

    div-float v9, v14, v9

    const/high16 v18, 0x40000000    # 2.0f

    div-float v18, v14, v18

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->p:Landroid/graphics/Paint;

    move-object/from16 v19, v0

    move-object/from16 v0, p1

    move/from16 v1, v18

    move-object/from16 v2, v19

    invoke-virtual {v0, v8, v9, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1418
    :cond_126
    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->elapsed:D

    const-wide/16 v18, 0x0

    cmpl-double v8, v8, v18

    if-ltz v8, :cond_21d

    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->elapsed:D

    const-wide/high16 v18, 0x404e000000000000L    # 60.0

    mul-double v18, v18, v6

    cmpl-double v8, v8, v18

    if-ltz v8, :cond_21a

    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->elapsed:D

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    move-object/from16 v18, v0

    aget v18, v18, v4

    move/from16 v0, v18

    int-to-double v0, v0

    move-wide/from16 v18, v0

    add-double v18, v18, v6

    const-wide/high16 v20, 0x404e000000000000L    # 60.0

    mul-double v18, v18, v20

    cmpg-double v8, v8, v18

    if-gez v8, :cond_21a

    const/4 v8, 0x1

    .line 1419
    :goto_158
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->names:[Ljava/lang/String;

    move-object/from16 v18, v0

    aget-object v18, v18, v4

    move-object/from16 v0, v18

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v18, " \u00b7 "

    move-object/from16 v0, v18

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    move-object/from16 v18, v0

    aget v18, v18, v4

    move/from16 v0, v18

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 1420
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->txt:Landroid/graphics/Paint;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 1421
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->txt:Landroid/graphics/Paint;

    move-object/from16 v18, v0

    if-eqz v8, :cond_229

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    :goto_19e
    move-object/from16 v0, v18

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1422
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->txt:Landroid/graphics/Paint;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v8

    const/high16 v18, 0x40800000    # 4.0f

    mul-float v18, v18, v12

    sub-float v18, v17, v18

    cmpl-float v8, v8, v18

    if-lez v8, :cond_2b0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    aget v8, v8, v4

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    .line 1423
    :goto_1bf
    const/high16 v9, 0x40000000    # 2.0f

    div-float v9, v17, v9

    add-float/2addr v9, v5

    const/high16 v18, 0x41900000    # 18.0f

    mul-float v18, v18, v12

    add-float v18, v18, v14

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->txt:Landroid/graphics/Paint;

    move-object/from16 v19, v0

    move-object/from16 v0, p1

    move/from16 v1, v18

    move-object/from16 v2, v19

    invoke-virtual {v0, v8, v9, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1424
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    aget v8, v8, v4

    int-to-double v8, v8

    add-double/2addr v6, v8

    .line 1425
    add-float v8, v17, v15

    add-float/2addr v5, v8

    .line 1403
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_4a

    .line 1406
    :cond_1e8
    move-object/from16 v0, p0

    iget v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->lit:I

    if-ltz v8, :cond_1f7

    move-object/from16 v0, p0

    iget v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->lit:I

    if-eq v8, v4, :cond_1f7

    const/4 v8, 0x1

    goto/16 :goto_76

    :cond_1f7
    const/4 v8, 0x0

    goto/16 :goto_76

    .line 1407
    :cond_1fa
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->elapsed:D

    move-wide/from16 v20, v0

    const-wide/16 v22, 0x0

    cmpl-double v8, v20, v22

    if-ltz v8, :cond_216

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v8, :cond_212

    const/16 v8, 0x40

    goto/16 :goto_86

    :cond_212
    const/16 v8, 0x48

    goto/16 :goto_86

    :cond_216
    const/16 v8, 0xe6

    goto/16 :goto_86

    .line 1418
    :cond_21a
    const/4 v8, 0x0

    goto/16 :goto_158

    :cond_21d
    move-object/from16 v0, p0

    iget v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->lit:I

    if-ne v8, v4, :cond_226

    const/4 v8, 0x1

    goto/16 :goto_158

    :cond_226
    const/4 v8, 0x0

    goto/16 :goto_158

    .line 1421
    :cond_229
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    goto/16 :goto_19e

    .line 1427
    :cond_231
    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->elapsed:D

    const-wide/16 v6, 0x0

    cmpl-double v4, v4, v6

    if-ltz v4, :cond_23

    .line 1428
    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->elapsed:D

    const-wide/high16 v6, 0x404e000000000000L    # 60.0

    mul-double/2addr v6, v10

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    const-wide/high16 v6, 0x404e000000000000L    # 60.0

    mul-double/2addr v6, v10

    div-double/2addr v4, v6

    double-to-float v4, v4

    mul-float v5, v4, v13

    .line 1429
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1430
    const/high16 v4, 0x40a00000    # 5.0f

    mul-float/2addr v4, v12

    const/high16 v6, 0x40a00000    # 5.0f

    mul-float/2addr v6, v12

    sub-float v6, v13, v6

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v14, v6

    const/high16 v7, 0x40d00000    # 6.5f

    mul-float/2addr v7, v12

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v6, v7, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1431
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v4, :cond_2ae

    const v4, -0xf4dcb8

    :goto_289
    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1432
    const/high16 v4, 0x40a00000    # 5.0f

    mul-float/2addr v4, v12

    const/high16 v6, 0x40a00000    # 5.0f

    mul-float/2addr v6, v12

    sub-float v6, v13, v6

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v14, v5

    const/high16 v6, 0x40400000    # 3.0f

    mul-float/2addr v6, v12

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_23

    .line 1431
    :cond_2ae
    const/4 v4, -0x1

    goto :goto_289

    :cond_2b0
    move-object v8, v9

    goto/16 :goto_1bf
.end method
