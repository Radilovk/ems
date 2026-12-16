.class final Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;
.super Landroid/view/View;
.source "DwArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Backdrop"
.end annotation


# static fields
.field static live:Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;


# instance fields
.field animate:Z

.field private bg:Landroid/graphics/LinearGradient;

.field private bgH:I

.field private bgLook:I

.field private final fill:Landroid/graphics/Paint;

.field private final line:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private spot:Landroid/graphics/Bitmap;

.field private final spotDst:Landroid/graphics/RectF;

.field private spotH:I

.field private spotLook:I

.field private final spotPaint:Landroid/graphics/Paint;

.field private spotW:I

.field private final th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

.field private final winXY:[I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V
    .registers 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, -0x1

    .line 280
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 272
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    .line 273
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->line:Landroid/graphics/Paint;

    .line 274
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->path:Landroid/graphics/Path;

    .line 277
    iput-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->animate:Z

    .line 291
    iput v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bgLook:I

    .line 293
    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->winXY:[I

    .line 294
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->spotDst:Landroid/graphics/RectF;

    .line 295
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->spotPaint:Landroid/graphics/Paint;

    .line 297
    iput v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->spotLook:I

    .line 281
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    .line 282
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 283
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 284
    return-void
.end method

.method private ribbon(Landroid/graphics/Canvas;IIFFFFIF)V
    .registers 20

    .prologue
    .line 355
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 356
    const/16 v3, 0x30

    .line 357
    const/4 v2, 0x0

    :goto_8
    if-gt v2, v3, :cond_37

    .line 358
    mul-int v4, p2, v2

    int-to-float v4, v4

    int-to-float v5, v3

    div-float/2addr v4, v5

    .line 359
    int-to-float v5, v2

    int-to-float v6, v3

    div-float/2addr v5, v6

    mul-float v5, v5, p6

    add-float v5, v5, p7

    float-to-double v6, v5

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v5, v6

    mul-float/2addr v5, p5

    add-float/2addr v5, p4

    .line 360
    if-nez v2, :cond_31

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->path:Landroid/graphics/Path;

    invoke-virtual {v6, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 357
    :goto_2e
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 361
    :cond_31
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->path:Landroid/graphics/Path;

    invoke-virtual {v6, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_2e

    .line 363
    :cond_37
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->line:Landroid/graphics/Paint;

    move/from16 v0, p8

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 364
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->line:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    mul-float v3, v3, p9

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 365
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->path:Landroid/graphics/Path;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 366
    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .registers 1

    .prologue
    .line 301
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 302
    sput-object p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->live:Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    .line 303
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .prologue
    .line 307
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 308
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->live:Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    if-ne v0, p0, :cond_a

    const/4 v0, 0x0

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->live:Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    .line 309
    :cond_a
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 23

    .prologue
    .line 313
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->getWidth()I

    move-result v12

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->getHeight()I

    move-result v13

    .line 314
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/FigureLook;->glass(Landroid/content/Context;)Z

    move-result v11

    .line 315
    if-eqz v11, :cond_21b

    const/4 v2, 0x1

    move v10, v2

    .line 316
    :goto_14
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bg:Landroid/graphics/LinearGradient;

    if-eqz v2, :cond_26

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bgH:I

    if-ne v2, v13, :cond_26

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bgLook:I

    if-eq v2, v10, :cond_61

    .line 318
    :cond_26
    const/4 v2, 0x3

    new-array v7, v2, [I

    const/4 v2, 0x0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->bgTop:I

    aput v3, v7, v2

    const/4 v2, 0x1

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->bgMid:I

    aput v3, v7, v2

    const/4 v2, 0x2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->bgBottom:I

    aput v3, v7, v2

    .line 319
    new-instance v2, Landroid/graphics/LinearGradient;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    int-to-float v6, v13

    const/4 v8, 0x3

    new-array v8, v8, [F

    fill-array-data v8, :array_228

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bg:Landroid/graphics/LinearGradient;

    .line 320
    move-object/from16 v0, p0

    iput v13, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bgH:I

    .line 321
    move-object/from16 v0, p0

    iput v10, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bgLook:I

    .line 323
    :cond_61
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bg:Landroid/graphics/LinearGradient;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 324
    const/4 v3, 0x0

    const/4 v4, 0x0

    int-to-float v5, v12

    int-to-float v6, v13

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 327
    sget-boolean v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figShown:Z

    if-eqz v2, :cond_13e

    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_13e

    .line 328
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->winXY:[I

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->getLocationInWindow([I)V

    .line 329
    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const v3, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v3

    sget-object v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    const v4, 0x3e6147ae    # 0.22f

    mul-float/2addr v3, v4

    .line 330
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->spotDst:Landroid/graphics/RectF;

    sget-object v5, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->winXY:[I

    const/4 v7, 0x0

    aget v6, v6, v7

    int-to-float v6, v6

    sub-float/2addr v5, v6

    sub-float/2addr v5, v2

    sget-object v6, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->winXY:[I

    const/4 v8, 0x1

    aget v7, v7, v8

    int-to-float v7, v7

    sub-float/2addr v6, v7

    sub-float/2addr v6, v3

    sget-object v7, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->winXY:[I

    const/4 v9, 0x0

    aget v8, v8, v9

    int-to-float v8, v8

    sub-float/2addr v7, v8

    add-float/2addr v2, v7

    sget-object v7, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->winXY:[I

    const/4 v9, 0x1

    aget v8, v8, v9

    int-to-float v8, v8

    sub-float/2addr v7, v8

    add-float/2addr v3, v7

    invoke-virtual {v4, v5, v6, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 332
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->spotDst:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->spotDst:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 333
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->spot:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_114

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->spotLook:I

    if-ne v4, v10, :cond_114

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->spotW:I

    if-ne v4, v2, :cond_114

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->spotH:I

    if-eq v4, v3, :cond_12c

    .line 334
    :cond_114
    invoke-static {v11}, Lcom/isaigu/gymapp/bodytech/FigureLook;->spotWideColor(Z)I

    move-result v4

    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/bodytech/FigureLook;->spotWide(III)Landroid/graphics/Bitmap;

    move-result-object v4

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->spot:Landroid/graphics/Bitmap;

    .line 335
    move-object/from16 v0, p0

    iput v10, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->spotLook:I

    .line 336
    move-object/from16 v0, p0

    iput v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->spotW:I

    .line 337
    move-object/from16 v0, p0

    iput v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->spotH:I

    .line 339
    :cond_12c
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->spot:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->spotDst:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->spotPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 341
    :cond_13e
    new-instance v2, Landroid/graphics/RadialGradient;

    int-to-float v3, v12

    const v4, 0x3f5c28f6    # 0.86f

    mul-float/2addr v3, v4

    int-to-float v4, v13

    const v5, 0x3e3851ec    # 0.18f

    mul-float/2addr v4, v5

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3ec28f5c    # 0.38f

    mul-float/2addr v5, v6

    const v7, -0x29e074

    .line 342
    if-eqz v11, :cond_21f

    const/16 v6, 0x14

    :goto_15a
    invoke-static {v7, v6}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    const v7, 0xd61f8c

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    .line 343
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 344
    const/4 v3, 0x0

    const/4 v4, 0x0

    int-to-float v5, v12

    int-to-float v6, v13

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 345
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 346
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/32 v4, 0xea60

    rem-long/2addr v2, v4

    long-to-float v2, v2

    const v3, 0x476a6000    # 60000.0f

    div-float v9, v2, v3

    .line 347
    if-eqz v11, :cond_223

    const/4 v2, 0x2

    move/from16 v20, v2

    .line 348
    :goto_195
    int-to-float v2, v13

    const v3, 0x3f4ccccd    # 0.8f

    mul-float v6, v2, v3

    int-to-float v2, v13

    const v3, 0x3d4ccccd    # 0.05f

    mul-float v7, v2, v3

    const v8, 0x3fa66666    # 1.3f

    const v2, -0xff5111

    mul-int/lit8 v3, v20, 0xe

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v10

    const v11, 0x400ccccd    # 2.2f

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move v4, v12

    move v5, v13

    invoke-direct/range {v2 .. v11}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->ribbon(Landroid/graphics/Canvas;IIFFFFIF)V

    .line 349
    int-to-float v2, v13

    const v3, 0x3f5c28f6    # 0.86f

    mul-float v14, v2, v3

    int-to-float v2, v13

    const v3, 0x3d23d70a    # 0.04f

    mul-float v15, v2, v3

    const v16, 0x3fe66666    # 1.8f

    neg-float v2, v9

    const v3, 0x3fb33333    # 1.4f

    mul-float v17, v2, v3

    const v2, -0x29e074

    mul-int/lit8 v3, v20, 0xd

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v18

    const v19, 0x3fcccccd    # 1.6f

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    invoke-direct/range {v10 .. v19}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->ribbon(Landroid/graphics/Canvas;IIFFFFIF)V

    .line 350
    int-to-float v2, v13

    const v3, 0x3f666666    # 0.9f

    mul-float v14, v2, v3

    int-to-float v2, v13

    const v3, 0x3cf5c28f    # 0.03f

    mul-float v15, v2, v3

    const v16, 0x4019999a    # 2.4f

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v17, v9, v2

    const v2, -0xff5111

    mul-int/lit8 v3, v20, 0x9

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v18

    const v19, 0x3f99999a    # 1.2f

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    invoke-direct/range {v10 .. v19}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->ribbon(Landroid/graphics/Canvas;IIFFFFIF)V

    .line 351
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->animate:Z

    if-eqz v2, :cond_21a

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->isShown()Z

    move-result v2

    if-eqz v2, :cond_21a

    const-wide/16 v2, 0x42

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->postInvalidateDelayed(J)V

    .line 352
    :cond_21a
    return-void

    .line 315
    :cond_21b
    const/4 v2, 0x0

    move v10, v2

    goto/16 :goto_14

    .line 342
    :cond_21f
    const/16 v6, 0x22

    goto/16 :goto_15a

    .line 347
    :cond_223
    const/4 v2, 0x3

    move/from16 v20, v2

    goto/16 :goto_195

    .line 319
    :array_228
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method
