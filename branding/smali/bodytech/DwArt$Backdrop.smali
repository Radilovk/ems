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


# instance fields
.field animate:Z

.field private bg:Landroid/graphics/LinearGradient;

.field private bgH:I

.field private final fill:Landroid/graphics/Paint;

.field private final line:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V
    .registers 5

    .prologue
    const/4 v1, 0x1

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
    .line 314
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 315
    const/16 v3, 0x30

    .line 316
    const/4 v2, 0x0

    :goto_8
    if-gt v2, v3, :cond_37

    .line 317
    mul-int v4, p2, v2

    int-to-float v4, v4

    int-to-float v5, v3

    div-float/2addr v4, v5

    .line 318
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

    .line 319
    if-nez v2, :cond_31

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->path:Landroid/graphics/Path;

    invoke-virtual {v6, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 316
    :goto_2e
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 320
    :cond_31
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->path:Landroid/graphics/Path;

    invoke-virtual {v6, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_2e

    .line 322
    :cond_37
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->line:Landroid/graphics/Paint;

    move/from16 v0, p8

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 323
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->line:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    mul-float v3, v3, p9

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 324
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->path:Landroid/graphics/Path;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 325
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 22

    .prologue
    .line 288
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->getWidth()I

    move-result v12

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->getHeight()I

    move-result v13

    .line 289
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bg:Landroid/graphics/LinearGradient;

    if-eqz v2, :cond_14

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bgH:I

    if-eq v2, v13, :cond_4b

    .line 290
    :cond_14
    new-instance v2, Landroid/graphics/LinearGradient;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    int-to-float v6, v13

    const/4 v7, 0x3

    new-array v7, v7, [I

    const/4 v8, 0x0

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->bgTop:I

    aput v9, v7, v8

    const/4 v8, 0x1

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->bgMid:I

    aput v9, v7, v8

    const/4 v8, 0x2

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->bgBottom:I

    aput v9, v7, v8

    const/4 v8, 0x3

    new-array v8, v8, [F

    fill-array-data v8, :array_1ae

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bg:Landroid/graphics/LinearGradient;

    .line 292
    move-object/from16 v0, p0

    iput v13, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bgH:I

    .line 294
    :cond_4b
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bg:Landroid/graphics/LinearGradient;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 295
    const/4 v3, 0x0

    const/4 v4, 0x0

    int-to-float v5, v12

    int-to-float v6, v13

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 297
    new-instance v2, Landroid/graphics/RadialGradient;

    int-to-float v3, v12

    const v4, 0x3e75c28f    # 0.24f

    mul-float/2addr v3, v4

    int-to-float v4, v13

    const v5, 0x3f1eb852    # 0.62f

    mul-float/2addr v4, v5

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v5, v6

    const v7, -0xff5111

    .line 298
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v6, :cond_19b

    const/16 v6, 0x30

    :goto_85
    invoke-static {v7, v6}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    const v7, 0xaeef

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    .line 299
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 300
    const/4 v3, 0x0

    const/4 v4, 0x0

    int-to-float v5, v12

    int-to-float v6, v13

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 301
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

    .line 302
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v6, :cond_19f

    const/16 v6, 0x22

    :goto_c7
    invoke-static {v7, v6}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    const v7, 0xd61f8c

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    .line 303
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 304
    const/4 v3, 0x0

    const/4 v4, 0x0

    int-to-float v5, v12

    int-to-float v6, v13

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 305
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 306
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/32 v4, 0xea60

    rem-long/2addr v2, v4

    long-to-float v2, v2

    const v3, 0x476a6000    # 60000.0f

    div-float v9, v2, v3

    .line 307
    int-to-float v2, v13

    const v3, 0x3f4ccccd    # 0.8f

    mul-float v6, v2, v3

    int-to-float v2, v13

    const v3, 0x3d4ccccd    # 0.05f

    mul-float v7, v2, v3

    const v8, 0x3fa66666    # 1.3f

    const v3, -0xff5111

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v2, :cond_1a3

    const/16 v2, 0x2a

    :goto_119
    invoke-static {v3, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v10

    const v11, 0x400ccccd    # 2.2f

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move v4, v12

    move v5, v13

    invoke-direct/range {v2 .. v11}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->ribbon(Landroid/graphics/Canvas;IIFFFFIF)V

    .line 308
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

    const v3, -0x29e074

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v2, :cond_1a7

    const/16 v2, 0x26

    :goto_14b
    invoke-static {v3, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v18

    const v19, 0x3fcccccd    # 1.6f

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    invoke-direct/range {v10 .. v19}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->ribbon(Landroid/graphics/Canvas;IIFFFFIF)V

    .line 309
    int-to-float v2, v13

    const v3, 0x3f666666    # 0.9f

    mul-float v14, v2, v3

    int-to-float v2, v13

    const v3, 0x3cf5c28f    # 0.03f

    mul-float v15, v2, v3

    const v16, 0x4019999a    # 2.4f

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v17, v9, v2

    const v3, -0xff5111

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v2, :cond_1aa

    const/16 v2, 0x1c

    :goto_179
    invoke-static {v3, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v18

    const v19, 0x3f99999a    # 1.2f

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    invoke-direct/range {v10 .. v19}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->ribbon(Landroid/graphics/Canvas;IIFFFFIF)V

    .line 310
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->animate:Z

    if-eqz v2, :cond_19a

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->isShown()Z

    move-result v2

    if-eqz v2, :cond_19a

    const-wide/16 v2, 0x42

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->postInvalidateDelayed(J)V

    .line 311
    :cond_19a
    return-void

    .line 298
    :cond_19b
    const/16 v6, 0x1c

    goto/16 :goto_85

    .line 302
    :cond_19f
    const/16 v6, 0x12

    goto/16 :goto_c7

    .line 307
    :cond_1a3
    const/16 v2, 0x22

    goto/16 :goto_119

    .line 308
    :cond_1a7
    const/16 v2, 0x1a

    goto :goto_14b

    .line 309
    :cond_1aa
    const/16 v2, 0x16

    goto :goto_179

    .line 290
    nop

    :array_1ae
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method
