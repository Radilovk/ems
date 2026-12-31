.class final Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;
.super Landroid/view/View;
.source "FigureTuner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/FigureTuner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Preview"
.end annotation


# static fields
.field static final LIT:[I

.field static final STEP:I = 0x2


# instance fields
.field final bg:Landroid/graphics/Paint;

.field final bmp:[Landroid/graphics/Bitmap;

.field dirty:Z

.field final dst:Landroid/graphics/RectF;

.field female:Z

.field final line:Landroid/graphics/Paint;

.field final map:[[I

.field final paint:Landroid/graphics/Paint;

.field px:[I

.field final src:[Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;

.field zones:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 344
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->LIT:[I

    return-void

    nop

    :array_a
    .array-data 4
        0x2
        0x3
        0x9
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 6

    .prologue
    const/4 v3, 0x2

    const/4 v2, 0x1

    .line 356
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 345
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->paint:Landroid/graphics/Paint;

    .line 346
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bg:Landroid/graphics/Paint;

    .line 347
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->line:Landroid/graphics/Paint;

    .line 348
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->dst:Landroid/graphics/RectF;

    .line 349
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->female:Z

    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->zones:Z

    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->dirty:Z

    .line 350
    new-array v0, v3, [Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->src:[Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;

    .line 351
    new-array v0, v3, [[I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->map:[[I

    .line 352
    new-array v0, v3, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bmp:[Landroid/graphics/Bitmap;

    .line 357
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->line:Landroid/graphics/Paint;

    const v1, 0x5534c3e0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 358
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->line:Landroid/graphics/Paint;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {p1, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 359
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->load()V

    .line 360
    return-void
.end method

.method private static mixc(IFIFF)I
    .registers 9

    .prologue
    const/4 v0, 0x0

    .line 438
    const/4 v1, 0x0

    cmpg-float v1, p4, v1

    if-gtz v1, :cond_7

    .line 439
    :goto_6
    return v0

    :cond_7
    const/16 v1, 0xff

    int-to-float v2, p0

    mul-float/2addr v2, p1

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, p3

    mul-float/2addr v2, v3

    int-to-float v3, p2

    mul-float/2addr v3, p3

    add-float/2addr v2, v3

    div-float/2addr v2, p4

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    float-to-int v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_6
.end method


# virtual methods
.method changed()V
    .registers 2

    .prologue
    .line 369
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->dirty:Z

    .line 370
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->invalidate()V

    .line 371
    return-void
.end method

.method load()V
    .registers 14

    .prologue
    const/4 v12, 0x2

    const/4 v11, 0x0

    const/4 v1, 0x0

    .line 374
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->female:Z

    if-eqz v0, :cond_cf

    const-string v0, "female"

    move-object v8, v0

    .line 375
    :goto_a
    new-array v10, v12, [Ljava/lang/String;

    const-string v0, "_front"

    aput-object v0, v10, v1

    const/4 v0, 0x1

    const-string v2, "_back"

    aput-object v2, v10, v0

    move v9, v1

    .line 376
    :goto_16
    if-ge v9, v12, :cond_d4

    .line 377
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object v1, v10, v9

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 378
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->src:[Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->src(Landroid/content/Context;Ljava/lang/String;)Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;

    move-result-object v2

    aput-object v2, v1, v9

    .line 379
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->map:[[I

    aput-object v11, v1, v9

    .line 381
    :try_start_3b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "xems/deepwave/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "-idx.webp"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 382
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 383
    const/4 v2, 0x0

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 384
    const/4 v2, 0x0

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inPremultiplied:Z

    .line 385
    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 386
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 387
    if-eqz v0, :cond_b4

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->src:[Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;

    aget-object v1, v1, v9

    if-eqz v1, :cond_b4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->src:[Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;

    aget-object v2, v2, v9

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->w:I

    if-ne v1, v2, :cond_b4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->src:[Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;

    aget-object v2, v2, v9

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->h:I

    if-ne v1, v2, :cond_b4

    .line 388
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    mul-int/2addr v1, v2

    new-array v1, v1, [I

    .line 389
    const/4 v2, 0x0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 390
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->map:[[I

    aput-object v1, v2, v9

    .line 392
    :cond_b4
    if-eqz v0, :cond_b9

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_b9
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_b9} :catch_d5

    .line 395
    :cond_b9
    :goto_b9
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bmp:[Landroid/graphics/Bitmap;

    aget-object v0, v0, v9

    if-eqz v0, :cond_c6

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bmp:[Landroid/graphics/Bitmap;

    aget-object v0, v0, v9

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 396
    :cond_c6
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bmp:[Landroid/graphics/Bitmap;

    aput-object v11, v0, v9

    .line 376
    add-int/lit8 v0, v9, 0x1

    move v9, v0

    goto/16 :goto_16

    .line 374
    :cond_cf
    const-string v0, "male"

    move-object v8, v0

    goto/16 :goto_a

    .line 398
    :cond_d4
    return-void

    .line 393
    :catch_d5
    move-exception v0

    goto :goto_b9
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 15

    .prologue
    const/4 v8, 0x0

    const/high16 v12, 0x40000000    # 2.0f

    const/4 v1, 0x0

    .line 444
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->getWidth()I

    move-result v9

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->getHeight()I

    move-result v10

    .line 445
    if-lez v9, :cond_10

    if-gtz v10, :cond_11

    .line 470
    :cond_10
    return-void

    .line 447
    :cond_11
    iget-object v11, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bg:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    int-to-float v4, v10

    const v5, -0xeedcc5

    const v6, -0xf5e9d8

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, v1

    move v3, v1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 448
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v7, v0

    .line 449
    new-instance v0, Landroid/graphics/RectF;

    int-to-float v2, v9

    int-to-float v3, v10

    invoke-direct {v0, v1, v1, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bg:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v7, v7, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 450
    const/4 v0, 0x1

    move v6, v0

    :goto_3f
    const/4 v0, 0x4

    if-gt v6, v0, :cond_5d

    .line 451
    int-to-float v0, v10

    const v1, 0x3d75c28f    # 0.06f

    const v2, 0x3e6147ae    # 0.22f

    int-to-float v3, v6

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    mul-float v2, v0, v1

    .line 452
    int-to-float v0, v9

    sub-float v3, v0, v7

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->line:Landroid/graphics/Paint;

    move-object v0, p1

    move v1, v7

    move v4, v2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 450
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_3f

    .line 454
    :cond_5d
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->dirty:Z

    if-eqz v0, :cond_66

    .line 455
    iput-boolean v8, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->dirty:Z

    .line 457
    :try_start_63
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->paintAll()V
    :try_end_66
    .catch Ljava/lang/Throwable; {:try_start_63 .. :try_end_66} :catch_80

    .line 462
    :cond_66
    :goto_66
    int-to-float v0, v10

    const v1, 0x3f70a3d7    # 0.94f

    mul-float v2, v0, v1

    int-to-float v0, v10

    const v1, 0x3cf5c28f    # 0.03f

    mul-float v3, v0, v1

    move v1, v8

    .line 463
    :goto_73
    const/4 v0, 0x2

    if-ge v1, v0, :cond_10

    .line 464
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bmp:[Landroid/graphics/Bitmap;

    aget-object v0, v0, v1

    if-nez v0, :cond_87

    .line 463
    :goto_7c
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_73

    .line 458
    :catch_80
    move-exception v0

    .line 459
    const-string v1, "FigureTuner.paint"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_66

    .line 465
    :cond_87
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bmp:[Landroid/graphics/Bitmap;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v2

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bmp:[Landroid/graphics/Bitmap;

    aget-object v4, v4, v1

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v0, v4

    .line 466
    int-to-float v5, v9

    if-nez v1, :cond_bd

    const v0, 0x3e947ae1    # 0.29f

    :goto_a2
    mul-float/2addr v0, v5

    .line 467
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->dst:Landroid/graphics/RectF;

    div-float v6, v4, v12

    sub-float v6, v0, v6

    div-float/2addr v4, v12

    add-float/2addr v0, v4

    add-float v4, v3, v2

    invoke-virtual {v5, v6, v3, v0, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 468
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bmp:[Landroid/graphics/Bitmap;

    aget-object v0, v0, v1

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->dst:Landroid/graphics/RectF;

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_7c

    .line 466
    :cond_bd
    const v0, 0x3f35c28f    # 0.71f

    goto :goto_a2
.end method

.method paintAll()V
    .registers 18

    .prologue
    .line 401
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->female:Z

    if-eqz v1, :cond_1b

    const v1, -0x29b52a

    move v9, v1

    .line 402
    :goto_a
    const/4 v1, 0x0

    move v10, v1

    :goto_c
    const/4 v1, 0x2

    if-ge v10, v1, :cond_14d

    .line 403
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->src:[Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;

    aget-object v3, v1, v10

    .line 404
    if-nez v3, :cond_20

    .line 402
    :goto_17
    add-int/lit8 v1, v10, 0x1

    move v10, v1

    goto :goto_c

    .line 401
    :cond_1b
    const v1, -0xff371a

    move v9, v1

    goto :goto_a

    .line 405
    :cond_20
    iget v1, v3, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->w:I

    div-int/lit8 v4, v1, 0x2

    iget v1, v3, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->h:I

    div-int/lit8 v8, v1, 0x2

    .line 406
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->px:[I

    if-eqz v1, :cond_37

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->px:[I

    array-length v1, v1

    mul-int v2, v4, v8

    if-ge v1, v2, :cond_3f

    :cond_37
    mul-int v1, v4, v8

    new-array v1, v1, [I

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->px:[I

    .line 407
    :cond_3f
    sget-object v1, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    const/4 v2, 0x2

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->px:[I

    invoke-static {v3, v1, v2, v5}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->render(Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;[FI[I)V

    .line 408
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->map:[[I

    aget-object v5, v1, v10

    .line 409
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->zones:Z

    if-eqz v1, :cond_fd

    if-eqz v5, :cond_fd

    .line 410
    const/4 v1, 0x0

    move v2, v1

    :goto_59
    if-ge v2, v8, :cond_fd

    .line 411
    const/4 v1, 0x0

    :goto_5c
    if-ge v1, v4, :cond_f8

    .line 412
    mul-int/lit8 v6, v2, 0x2

    iget v7, v3, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->w:I

    mul-int/2addr v6, v7

    mul-int/lit8 v7, v1, 0x2

    add-int/2addr v6, v7

    aget v6, v5, v6

    .line 413
    shr-int/lit8 v7, v6, 0x10

    and-int/lit16 v7, v7, 0xff

    .line 414
    sget-object v11, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->LIT:[I

    const/4 v12, 0x0

    aget v11, v11, v12

    if-eq v7, v11, :cond_84

    sget-object v11, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->LIT:[I

    const/4 v12, 0x1

    aget v11, v11, v12

    if-eq v7, v11, :cond_84

    sget-object v11, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->LIT:[I

    const/4 v12, 0x2

    aget v11, v11, v12

    if-eq v7, v11, :cond_84

    .line 411
    :cond_81
    :goto_81
    add-int/lit8 v1, v1, 0x1

    goto :goto_5c

    .line 415
    :cond_84
    and-int/lit16 v7, v6, 0xff

    int-to-float v7, v7

    const/high16 v11, 0x437f0000    # 255.0f

    div-float/2addr v7, v11

    .line 416
    const/4 v11, 0x0

    cmpg-float v11, v7, v11

    if-lez v11, :cond_81

    .line 417
    shr-int/lit8 v6, v6, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-float v6, v6

    const/high16 v11, 0x437f0000    # 255.0f

    div-float/2addr v6, v11

    const/16 v11, 0xff

    invoke-static {v9, v6, v11}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->shade(IFI)I

    move-result v6

    .line 418
    ushr-int/lit8 v11, v6, 0x18

    int-to-float v11, v11

    const/high16 v12, 0x437f0000    # 255.0f

    div-float/2addr v11, v12

    mul-float/2addr v7, v11

    .line 419
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->px:[I

    mul-int v12, v2, v4

    add-int/2addr v12, v1

    aget v11, v11, v12

    .line 420
    ushr-int/lit8 v12, v11, 0x18

    int-to-float v12, v12

    const/high16 v13, 0x437f0000    # 255.0f

    div-float/2addr v12, v13

    .line 421
    const/high16 v13, 0x3f800000    # 1.0f

    sub-float/2addr v13, v7

    mul-float/2addr v13, v12

    add-float/2addr v13, v7

    .line 422
    shr-int/lit8 v14, v11, 0x10

    and-int/lit16 v14, v14, 0xff

    shr-int/lit8 v15, v6, 0x10

    and-int/lit16 v15, v15, 0xff

    invoke-static {v14, v12, v15, v7, v13}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->mixc(IFIFF)I

    move-result v14

    .line 423
    shr-int/lit8 v15, v11, 0x8

    and-int/lit16 v15, v15, 0xff

    shr-int/lit8 v16, v6, 0x8

    move/from16 v0, v16

    and-int/lit16 v0, v0, 0xff

    move/from16 v16, v0

    move/from16 v0, v16

    invoke-static {v15, v12, v0, v7, v13}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->mixc(IFIFF)I

    move-result v15

    .line 424
    and-int/lit16 v11, v11, 0xff

    and-int/lit16 v6, v6, 0xff

    invoke-static {v11, v12, v6, v7, v13}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->mixc(IFIFF)I

    move-result v6

    .line 425
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->px:[I

    mul-int v11, v2, v4

    add-int/2addr v11, v1

    const/high16 v12, 0x437f0000    # 255.0f

    mul-float/2addr v12, v13

    const/high16 v13, 0x3f000000    # 0.5f

    add-float/2addr v12, v13

    float-to-int v12, v12

    shl-int/lit8 v12, v12, 0x18

    shl-int/lit8 v13, v14, 0x10

    or-int/2addr v12, v13

    shl-int/lit8 v13, v15, 0x8

    or-int/2addr v12, v13

    or-int/2addr v6, v12

    aput v6, v7, v11

    goto :goto_81

    .line 410
    :cond_f8
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto/16 :goto_59

    .line 429
    :cond_fd
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bmp:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v10

    if-eqz v1, :cond_11d

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bmp:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v10

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ne v1, v4, :cond_11d

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bmp:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v10

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-eq v1, v8, :cond_13a

    .line 430
    :cond_11d
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bmp:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v10

    if-eqz v1, :cond_12e

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bmp:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v10

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 431
    :cond_12e
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bmp:[Landroid/graphics/Bitmap;

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v8, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v1, v10

    .line 433
    :cond_13a
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->bmp:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v10

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->px:[I

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move v7, v4

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    goto/16 :goto_17

    .line 435
    :cond_14d
    return-void
.end method

.method setFemale(Z)V
    .registers 2

    .prologue
    .line 363
    iput-boolean p1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->female:Z

    .line 364
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->load()V

    .line 365
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->changed()V

    .line 366
    return-void
.end method
