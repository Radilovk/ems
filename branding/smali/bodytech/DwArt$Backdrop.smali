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

.field private bgLook:I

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

    .line 291
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bgLook:I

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
    .line 326
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 327
    const/16 v3, 0x30

    .line 328
    const/4 v2, 0x0

    :goto_8
    if-gt v2, v3, :cond_37

    .line 329
    mul-int v4, p2, v2

    int-to-float v4, v4

    int-to-float v5, v3

    div-float/2addr v4, v5

    .line 330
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

    .line 331
    if-nez v2, :cond_31

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->path:Landroid/graphics/Path;

    invoke-virtual {v6, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 328
    :goto_2e
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 332
    :cond_31
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->path:Landroid/graphics/Path;

    invoke-virtual {v6, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_2e

    .line 334
    :cond_37
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->line:Landroid/graphics/Paint;

    move/from16 v0, p8

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 335
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->line:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    mul-float v3, v3, p9

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 336
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->path:Landroid/graphics/Path;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 337
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 23

    .prologue
    .line 295
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->getWidth()I

    move-result v12

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->getHeight()I

    move-result v13

    .line 296
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/FigureLook;->glass(Landroid/content/Context;)Z

    move-result v11

    .line 297
    if-eqz v11, :cond_175

    const/4 v2, 0x1

    move v10, v2

    .line 298
    :goto_14
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bg:Landroid/graphics/LinearGradient;

    if-eqz v2, :cond_26

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bgH:I

    if-ne v2, v13, :cond_26

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bgLook:I

    if-eq v2, v10, :cond_4b

    .line 299
    :cond_26
    if-eqz v11, :cond_179

    const/4 v2, 0x3

    new-array v7, v2, [I

    fill-array-data v7, :array_1b2

    .line 301
    :goto_2e
    new-instance v2, Landroid/graphics/LinearGradient;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    int-to-float v6, v13

    const/4 v8, 0x3

    new-array v8, v8, [F

    fill-array-data v8, :array_1bc

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bg:Landroid/graphics/LinearGradient;

    .line 302
    move-object/from16 v0, p0

    iput v13, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bgH:I

    .line 303
    move-object/from16 v0, p0

    iput v10, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bgLook:I

    .line 305
    :cond_4b
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->bg:Landroid/graphics/LinearGradient;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 306
    const/4 v3, 0x0

    const/4 v4, 0x0

    int-to-float v5, v12

    int-to-float v6, v13

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 308
    new-instance v2, Landroid/graphics/RadialGradient;

    int-to-float v3, v12

    const v4, 0x3e75c28f    # 0.24f

    mul-float/2addr v3, v4

    int-to-float v4, v13

    const v5, 0x3f147ae1    # 0.58f

    mul-float/2addr v4, v5

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3ed70a3d    # 0.42f

    mul-float/2addr v5, v6

    .line 309
    if-eqz v11, :cond_199

    const/high16 v6, -0x38000000    # -131072.0f

    :goto_7c
    if-eqz v11, :cond_1a4

    const/4 v7, 0x0

    :goto_7f
    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    .line 310
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 311
    const/4 v3, 0x0

    const/4 v4, 0x0

    int-to-float v5, v12

    int-to-float v6, v13

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 312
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

    .line 313
    if-eqz v11, :cond_1a9

    const/16 v6, 0x14

    :goto_b4
    invoke-static {v7, v6}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    const v7, 0xd61f8c

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    .line 314
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 315
    const/4 v3, 0x0

    const/4 v4, 0x0

    int-to-float v5, v12

    int-to-float v6, v13

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 316
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->fill:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 317
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/32 v4, 0xea60

    rem-long/2addr v2, v4

    long-to-float v2, v2

    const v3, 0x476a6000    # 60000.0f

    div-float v9, v2, v3

    .line 318
    if-eqz v11, :cond_1ad

    const/4 v2, 0x2

    move/from16 v20, v2

    .line 319
    :goto_ef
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

    .line 320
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

    .line 321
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

    .line 322
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->animate:Z

    if-eqz v2, :cond_174

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->isShown()Z

    move-result v2

    if-eqz v2, :cond_174

    const-wide/16 v2, 0x42

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->postInvalidateDelayed(J)V

    .line 323
    :cond_174
    return-void

    .line 297
    :cond_175
    const/4 v2, 0x0

    move v10, v2

    goto/16 :goto_14

    .line 300
    :cond_179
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

    goto/16 :goto_2e

    .line 309
    :cond_199
    const v6, -0xff5111

    const/16 v7, 0x30

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    goto/16 :goto_7c

    :cond_1a4
    const v7, 0xaeef

    goto/16 :goto_7f

    .line 313
    :cond_1a9
    const/16 v6, 0x22

    goto/16 :goto_b4

    .line 318
    :cond_1ad
    const/4 v2, 0x3

    move/from16 v20, v2

    goto/16 :goto_ef

    .line 299
    :array_1b2
    .array-data 4
        -0xf1e2cd
        -0xeddbc3
        -0xf5e9d8
    .end array-data

    .line 301
    :array_1bc
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method
