.class public final Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;
.super Landroid/view/View;
.source "AutoViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/ai/AutoViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BodyHeat"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;,
        Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Relook;
    }
.end annotation


# static fields
.field static final COMMIT_MS:J = 0xea60L

.field static final DELTOID_R:I = 0xd

.field static final FADE_MS:J = 0x384L

.field static final PULSE_MS:J = 0x44cL

.field private static final SIDES:[Ljava/lang/String;

.field private static final Z:I = 0xb


# instance fields
.field private final active:[Z

.field private final activeSince:[J

.field private dirty:Z

.field private final dst:Landroid/graphics/RectF;

.field private final fadeMs:[J

.field private female:Z

.field private final figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

.field private first:Z

.field private final from:[D

.field private glowDirty:Z

.field private final glowPaint:Landroid/graphics/Paint;

.field public ground:Landroid/view/View;

.field private final headRect:Landroid/graphics/RectF;

.field private final held:[D

.field private hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

.field private final live:[D

.field private look:I

.field private final off:[Z

.field private final paint:Landroid/graphics/Paint;

.field private sexKey:Ljava/lang/String;

.field private final shown:[D

.field private final src:Landroid/graphics/Rect;

.field private final target:[D


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 368
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "front"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "back"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->SIDES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    .prologue
    const/4 v3, 0x3

    const/4 v2, 0x1

    const/16 v1, 0xb

    .line 423
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 376
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    .line 377
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->paint:Landroid/graphics/Paint;

    .line 378
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowPaint:Landroid/graphics/Paint;

    .line 379
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->src:Landroid/graphics/Rect;

    .line 380
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dst:Landroid/graphics/RectF;

    .line 382
    new-array v0, v1, [D

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->target:[D

    .line 383
    new-array v0, v1, [D

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->held:[D

    .line 384
    new-array v0, v1, [D

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->from:[D

    .line 385
    new-array v0, v1, [J

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->fadeMs:[J

    .line 386
    new-array v0, v1, [J

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->activeSince:[J

    .line 387
    new-array v0, v1, [D

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->live:[D

    .line 388
    new-array v0, v1, [Z

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->off:[Z

    .line 389
    new-array v0, v1, [Z

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->active:[Z

    .line 390
    new-array v0, v1, [D

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->shown:[D

    .line 391
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->sexKey:Ljava/lang/String;

    .line 394
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->look:I

    .line 396
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->headRect:Landroid/graphics/RectF;

    .line 399
    iput-boolean v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    .line 400
    iput-boolean v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowDirty:Z

    .line 401
    iput-boolean v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->first:Z

    .line 424
    return-void
.end method

.method private static decode(Landroid/content/Context;Ljava/lang/String;Z)Landroid/graphics/Bitmap;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 696
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 698
    :try_start_8
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 699
    const/4 v2, 0x0

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 700
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v2, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 701
    iput-boolean p2, v0, Landroid/graphics/BitmapFactory$Options;->inPremultiplied:Z

    .line 702
    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1a
    .catchall {:try_start_8 .. :try_end_1a} :catchall_1f

    move-result-object v0

    .line 704
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 702
    return-object v0

    .line 704
    :catchall_1f
    move-exception v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 705
    throw v0
.end method

.method private static glassOf(IFI)I
    .registers 10

    .prologue
    const/4 v3, 0x0

    const/16 v6, 0xff

    const/high16 v5, 0x437f0000    # 255.0f

    .line 731
    const/high16 v0, 0x3f800000    # 1.0f

    const v1, 0x3dcccccd    # 0.1f

    const v2, 0x3f8f5c29    # 1.12f

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 732
    const v1, 0x3f1eb852    # 0.62f

    sub-float v1, p1, v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v2, 0x3f0ccccd    # 0.55f

    mul-float/2addr v1, v2

    .line 733
    shr-int/lit8 v2, p0, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, v0

    mul-float v3, v5, v1

    add-float/2addr v2, v3

    float-to-int v2, v2

    invoke-static {v6, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 734
    shr-int/lit8 v3, p0, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, v0

    mul-float v4, v5, v1

    add-float/2addr v3, v4

    float-to-int v3, v3

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 735
    and-int/lit16 v4, p0, 0xff

    int-to-float v4, v4

    mul-float/2addr v0, v4

    mul-float/2addr v1, v5

    add-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v6, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 736
    shl-int/lit8 v1, p2, 0x18

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v1, v2

    shl-int/lit8 v2, v3, 0x8

    or-int/2addr v1, v2

    or-int/2addr v0, v1

    return v0
.end method

.method static load(Landroid/content/Context;Ljava/lang/String;Z)Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;
    .registers 23

    .prologue
    .line 612
    new-instance v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    invoke-direct {v11}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;-><init>()V

    .line 614
    :try_start_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "xems/body/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz p2, :cond_55

    const-string v2, "-glass.webp"

    :goto_1a
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->decode(Landroid/content/Context;Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    .line 615
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "xems/body/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "-idx.webp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->decode(Landroid/content/Context;Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 616
    iget-object v3, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_53

    if-nez v2, :cond_58

    :cond_53
    move-object v2, v11

    .line 680
    :goto_54
    return-object v2

    .line 614
    :cond_55
    const-string v2, "-art.webp"

    goto :goto_1a

    .line 619
    :cond_58
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    .line 620
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 621
    mul-int v3, v5, v9

    new-array v3, v3, [I

    .line 622
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 623
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 624
    const/4 v10, 0x0

    .line 625
    array-length v6, v3

    const/4 v2, 0x0

    move v4, v2

    :goto_72
    if-ge v4, v6, :cond_82

    aget v2, v3, v4

    .line 626
    invoke-static {v2}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->zoneOf(I)I

    move-result v2

    if-ltz v2, :cond_1a5

    .line 627
    add-int/lit8 v2, v10, 0x1

    .line 625
    :goto_7e
    add-int/lit8 v4, v4, 0x1

    move v10, v2

    goto :goto_72

    .line 630
    :cond_82
    new-array v2, v10, [I

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->idx:[I

    .line 631
    new-array v2, v10, [B

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->zone:[B

    .line 632
    new-array v2, v10, [B

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->shade:[B

    .line 633
    new-array v2, v10, [B

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->cov:[B

    .line 634
    const/4 v2, 0x0

    .line 635
    mul-int v4, v5, v9

    new-array v7, v4, [B

    .line 636
    iput-object v7, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->map:[B

    .line 637
    iput v5, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->mw:I

    .line 638
    const/16 v4, 0x16

    new-array v8, v4, [D

    .line 639
    const/16 v4, 0x16

    new-array v12, v4, [D

    .line 640
    const/16 v4, 0x16

    new-array v13, v4, [I

    .line 641
    const/4 v4, 0x0

    move v6, v4

    :goto_a9
    array-length v4, v3

    if-ge v6, v4, :cond_105

    .line 642
    aget v14, v3, v6

    .line 643
    invoke-static {v14}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->zoneOf(I)I

    move-result v15

    .line 644
    if-ltz v15, :cond_ff

    .line 645
    add-int/lit8 v4, v15, 0x1

    int-to-byte v4, v4

    aput-byte v4, v7, v6

    .line 646
    rem-int v16, v6, v5

    .line 647
    mul-int/lit8 v17, v15, 0x2

    div-int/lit8 v4, v5, 0x2

    move/from16 v0, v16

    if-ge v0, v4, :cond_103

    const/4 v4, 0x0

    :goto_c4
    add-int v4, v4, v17

    .line 648
    aget-wide v18, v8, v4

    move/from16 v0, v16

    int-to-double v0, v0

    move-wide/from16 v16, v0

    add-double v16, v16, v18

    aput-wide v16, v8, v4

    .line 649
    aget-wide v16, v12, v4

    div-int v18, v6, v5

    move/from16 v0, v18

    int-to-double v0, v0

    move-wide/from16 v18, v0

    add-double v16, v16, v18

    aput-wide v16, v12, v4

    .line 650
    aget v16, v13, v4

    add-int/lit8 v16, v16, 0x1

    aput v16, v13, v4

    .line 651
    iget-object v4, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->idx:[I

    aput v6, v4, v2

    .line 652
    iget-object v4, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->zone:[B

    int-to-byte v15, v15

    aput-byte v15, v4, v2

    .line 653
    iget-object v4, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->shade:[B

    shr-int/lit8 v15, v14, 0x8

    and-int/lit16 v15, v15, 0xff

    int-to-byte v15, v15

    aput-byte v15, v4, v2

    .line 654
    iget-object v4, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->cov:[B

    and-int/lit16 v14, v14, 0xff

    int-to-byte v14, v14

    aput-byte v14, v4, v2

    .line 655
    add-int/lit8 v2, v2, 0x1

    .line 641
    :cond_ff
    add-int/lit8 v4, v6, 0x1

    move v6, v4

    goto :goto_a9

    .line 647
    :cond_103
    const/4 v4, 0x1

    goto :goto_c4

    .line 658
    :cond_105
    const/16 v2, 0x16

    new-array v2, v2, [F

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->ax:[F

    .line 659
    const/16 v2, 0x16

    new-array v2, v2, [F

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->ay:[F

    .line 660
    const/4 v2, 0x0

    move v3, v2

    :goto_113
    const/16 v2, 0x16

    if-ge v3, v2, :cond_13f

    .line 661
    iget-object v4, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->ax:[F

    aget v2, v13, v3

    if-lez v2, :cond_139

    aget-wide v6, v8, v3

    aget v2, v13, v3

    int-to-double v14, v2

    div-double/2addr v6, v14

    double-to-float v2, v6

    :goto_124
    aput v2, v4, v3

    .line 662
    iget-object v4, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->ay:[F

    aget v2, v13, v3

    if-lez v2, :cond_13c

    aget-wide v6, v12, v3

    aget v2, v13, v3

    int-to-double v14, v2

    div-double/2addr v6, v14

    double-to-float v2, v6

    :goto_133
    aput v2, v4, v3

    .line 660
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_113

    .line 661
    :cond_139
    const/high16 v2, -0x40800000    # -1.0f

    goto :goto_124

    .line 662
    :cond_13c
    const/high16 v2, -0x40800000    # -1.0f

    goto :goto_133

    .line 664
    :cond_13f
    if-eqz p2, :cond_185

    iget-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-ne v2, v5, :cond_185

    iget-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-ne v2, v9, :cond_185

    .line 666
    mul-int v2, v5, v9

    new-array v3, v2, [I

    .line 667
    iget-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 668
    new-array v2, v10, [B

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->glum:[B

    .line 669
    const/4 v2, 0x0

    :goto_163
    if-ge v2, v10, :cond_185

    .line 670
    iget-object v4, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->idx:[I

    aget v4, v4, v2

    aget v4, v3, v4

    .line 671
    iget-object v6, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->glum:[B

    shr-int/lit8 v7, v4, 0x10

    and-int/lit16 v7, v7, 0xff

    shr-int/lit8 v8, v4, 0x8

    and-int/lit16 v8, v8, 0xff

    and-int/lit16 v4, v4, 0xff

    invoke-static {v8, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v6, v2

    .line 669
    add-int/lit8 v2, v2, 0x1

    goto :goto_163

    .line 674
    :cond_185
    mul-int v2, v5, v9

    new-array v2, v2, [I

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->px:[I

    .line 675
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v9, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->over:Landroid/graphics/Bitmap;

    .line 676
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v9, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->glow:Landroid/graphics/Bitmap;
    :try_end_19b
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_19b} :catch_19e

    :goto_19b
    move-object v2, v11

    .line 680
    goto/16 :goto_54

    .line 677
    :catch_19e
    move-exception v2

    .line 678
    const-string v3, "AutoViews.body"

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_19b

    :cond_1a5
    move v2, v10

    goto/16 :goto_7e
.end method

.method private repaint(Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;Landroid/graphics/Bitmap;Z)V
    .registers 16

    .prologue
    .line 800
    if-eqz p1, :cond_4

    if-nez p2, :cond_5

    .line 827
    :cond_4
    :goto_4
    return-void

    .line 803
    :cond_5
    const/16 v0, 0xb

    new-array v3, v0, [I

    .line 804
    const/16 v0, 0xb

    new-array v4, v0, [F

    .line 805
    const/4 v0, 0x0

    move v1, v0

    :goto_f
    const/16 v0, 0xb

    if-ge v1, v0, :cond_6d

    .line 806
    if-eqz p3, :cond_4e

    .line 807
    iget-boolean v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->female:Z

    const-wide/16 v6, 0x0

    iget-object v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->shown:[D

    aget-wide v8, v2, v1

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    invoke-static {v0, v6, v7}, Lcom/isaigu/gymapp/ai/AutoViews;->bodyHeat(ZD)I

    move-result v0

    const/4 v2, -0x1

    const v5, 0x3ee66666    # 0.45f

    invoke-static {v0, v2, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->mix(IIF)I

    move-result v0

    aput v0, v3, v1

    .line 808
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->active:[Z

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_4c

    const-wide v6, 0x3fe199999999999aL    # 0.55

    const-wide v8, 0x3fdccccccccccccdL    # 0.45

    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->live:[D

    aget-wide v10, v0, v1

    mul-double/2addr v8, v10

    add-double/2addr v6, v8

    double-to-float v0, v6

    :goto_46
    aput v0, v4, v1

    .line 805
    :goto_48
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_f

    .line 808
    :cond_4c
    const/4 v0, 0x0

    goto :goto_46

    .line 810
    :cond_4e
    iget-boolean v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->female:Z

    iget-object v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->shown:[D

    aget-wide v6, v2, v1

    invoke-static {v0, v6, v7}, Lcom/isaigu/gymapp/ai/AutoViews;->bodyHeat(ZD)I

    move-result v0

    aput v0, v3, v1

    .line 811
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->off:[Z

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_64

    const/4 v0, 0x0

    :goto_61
    aput v0, v4, v1

    goto :goto_48

    :cond_64
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->shown:[D

    aget-wide v6, v0, v1

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/ai/AutoViews;->bodyFill(D)F

    move-result v0

    goto :goto_61

    .line 814
    :cond_6d
    iget-object v1, p1, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->px:[I

    .line 815
    const/4 v0, 0x0

    invoke-static {v1, v0}, Ljava/util/Arrays;->fill([II)V

    .line 816
    const/4 v0, 0x0

    :goto_74
    iget-object v2, p1, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->idx:[I

    array-length v2, v2

    if-ge v0, v2, :cond_bc

    .line 817
    iget-object v2, p1, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->zone:[B

    aget-byte v2, v2, v0

    .line 818
    aget v5, v4, v2

    .line 819
    const/4 v6, 0x0

    cmpg-float v6, v5, v6

    if-gtz v6, :cond_87

    .line 816
    :goto_84
    add-int/lit8 v0, v0, 0x1

    goto :goto_74

    .line 822
    :cond_87
    iget-object v6, p1, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->cov:[B

    aget-byte v6, v6, v0

    and-int/lit16 v6, v6, 0xff

    int-to-float v6, v6

    mul-float/2addr v5, v6

    float-to-int v5, v5

    .line 823
    iget-object v6, p1, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->idx:[I

    aget v6, v6, v0

    iget-object v7, p1, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->glum:[B

    if-eqz v7, :cond_ab

    aget v2, v3, v2

    iget-object v7, p1, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->glum:[B

    aget-byte v7, v7, v0

    and-int/lit16 v7, v7, 0xff

    int-to-float v7, v7

    const/high16 v8, 0x437f0000    # 255.0f

    div-float/2addr v7, v8

    invoke-static {v2, v7, v5}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glassOf(IFI)I

    move-result v2

    .line 824
    :goto_a8
    aput v2, v1, v6

    goto :goto_84

    :cond_ab
    aget v2, v3, v2

    iget-object v7, p1, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->shade:[B

    aget-byte v7, v7, v0

    and-int/lit16 v7, v7, 0xff

    int-to-float v7, v7

    const/high16 v8, 0x437f0000    # 255.0f

    div-float/2addr v7, v8

    invoke-static {v2, v7, v5}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->shadeOf(IFI)I

    move-result v2

    goto :goto_a8

    .line 826
    :cond_bc
    const/4 v2, 0x0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    move-object v0, p2

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    goto/16 :goto_4
.end method

.method private static shadeOf(IFI)I
    .registers 8

    .prologue
    .line 710
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 711
    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    .line 712
    and-int/lit16 v3, p0, 0xff

    .line 713
    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v2, p1, v2

    if-gez v2, :cond_29

    .line 714
    mul-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int v2, v0

    .line 715
    mul-int/lit8 v0, v1, 0x2

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int v1, v0

    .line 716
    mul-int/lit8 v0, v3, 0x2

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int v0, v0

    .line 723
    :goto_1f
    shl-int/lit8 v3, p2, 0x18

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v2, v3

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v1, v2

    or-int/2addr v0, v1

    return v0

    .line 718
    :cond_29
    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, p1

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v2, v4

    const v4, 0x3f0ccccd    # 0.55f

    mul-float/2addr v4, v2

    .line 719
    int-to-float v2, v0

    rsub-int v0, v0, 0xff

    int-to-float v0, v0

    mul-float/2addr v0, v4

    add-float/2addr v0, v2

    float-to-int v2, v0

    .line 720
    int-to-float v0, v1

    rsub-int v1, v1, 0xff

    int-to-float v1, v1

    mul-float/2addr v1, v4

    add-float/2addr v0, v1

    float-to-int v1, v0

    .line 721
    int-to-float v0, v3

    rsub-int v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, v4

    add-float/2addr v0, v3

    float-to-int v0, v0

    goto :goto_1f
.end method

.method private shownAt(IJ)D
    .registers 12

    .prologue
    .line 603
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->fadeMs:[J

    aget-wide v0, v0, p1

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_f

    .line 604
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->held:[D

    aget-wide v0, v0, p1

    .line 608
    :goto_e
    return-wide v0

    .line 606
    :cond_f
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iget-object v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->fadeMs:[J

    aget-wide v2, v2, p1

    sub-long v2, p2, v2

    long-to-double v2, v2

    const-wide v4, 0x408c200000000000L    # 900.0

    div-double/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    .line 607
    mul-double v2, v0, v0

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    mul-double/2addr v0, v6

    sub-double v0, v4, v0

    mul-double/2addr v0, v2

    .line 608
    iget-object v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->from:[D

    aget-wide v2, v2, p1

    iget-object v4, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->held:[D

    aget-wide v4, v4, p1

    iget-object v6, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->from:[D

    aget-wide v6, v6, p1

    sub-double/2addr v4, v6

    mul-double/2addr v0, v4

    add-double/2addr v0, v2

    goto :goto_e
.end method

.method static zoneOf(I)I
    .registers 6

    .prologue
    const/16 v0, 0xa

    const/4 v1, -0x1

    .line 685
    shr-int/lit8 v2, p0, 0x10

    and-int/lit16 v2, v2, 0xff

    .line 686
    and-int/lit16 v3, p0, 0xff

    const/16 v4, 0x8

    if-gt v3, v4, :cond_e

    .line 692
    :goto_d
    return v1

    .line 689
    :cond_e
    const/4 v3, 0x1

    if-lt v2, v3, :cond_16

    if-gt v2, v0, :cond_16

    .line 690
    add-int/lit8 v1, v2, -0x1

    goto :goto_d

    .line 692
    :cond_16
    const/16 v3, 0xd

    if-ne v2, v3, :cond_1c

    :goto_1a
    move v1, v0

    goto :goto_d

    :cond_1c
    move v0, v1

    goto :goto_1a
.end method


# virtual methods
.method public anchor(III[F)Z
    .registers 13

    .prologue
    const/4 v2, 0x1

    const/4 v5, 0x0

    const/4 v1, 0x0

    .line 530
    if-ltz p1, :cond_1f

    const/4 v0, 0x2

    if-ge p1, v0, :cond_1f

    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    aget-object v0, v0, p1

    move-object v3, v0

    .line 531
    :goto_d
    if-eqz v3, :cond_1d

    iget-object v0, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->ax:[F

    if-eqz v0, :cond_1d

    iget-object v0, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1d

    if-ltz p2, :cond_1d

    const/16 v0, 0xb

    if-lt p2, v0, :cond_22

    :cond_1d
    move v0, v1

    .line 547
    :goto_1e
    return v0

    .line 530
    :cond_1f
    const/4 v0, 0x0

    move-object v3, v0

    goto :goto_d

    .line 534
    :cond_22
    mul-int/lit8 v0, p2, 0x2

    add-int/2addr v0, p3

    .line 535
    iget-object v4, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->ax:[F

    aget v4, v4, v0

    cmpg-float v4, v4, v5

    if-gez v4, :cond_3c

    .line 536
    mul-int/lit8 v0, p2, 0x2

    rsub-int/lit8 v4, p3, 0x1

    add-int/2addr v0, v4

    .line 537
    iget-object v4, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->ax:[F

    aget v4, v4, v0

    cmpg-float v4, v4, v5

    if-gez v4, :cond_3c

    move v0, v1

    .line 538
    goto :goto_1e

    .line 541
    :cond_3c
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    .line 542
    invoke-virtual {p0, p1, v4}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figRect(ILandroid/graphics/RectF;)Z

    move-result v5

    if-nez v5, :cond_49

    move v0, v1

    .line 543
    goto :goto_1e

    .line 545
    :cond_49
    iget v5, v4, Landroid/graphics/RectF;->left:F

    iget-object v6, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->ax:[F

    aget v6, v6, v0

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v7

    mul-float/2addr v6, v7

    iget-object v7, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    aput v5, p4, v1

    .line 546
    iget v1, v4, Landroid/graphics/RectF;->top:F

    iget-object v5, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->ay:[F

    aget v0, v5, v0

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    mul-float/2addr v0, v4

    iget-object v3, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v0, v3

    add-float/2addr v0, v1

    aput v0, p4, v2

    move v0, v2

    .line 547
    goto :goto_1e
.end method

.method figRect(ILandroid/graphics/RectF;)Z
    .registers 15

    .prologue
    const/high16 v11, 0x40000000    # 2.0f

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/4 v2, 0x0

    .line 492
    const/high16 v0, 0x41b00000    # 22.0f

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/ai/AutoViews;->dp(Landroid/view/View;F)F

    move-result v5

    .line 493
    invoke-virtual {p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getHeight()I

    move-result v0

    int-to-float v6, v0

    .line 495
    iget-object v7, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    array-length v8, v7

    move v3, v2

    move v0, v4

    :goto_16
    if-ge v3, v8, :cond_35

    aget-object v9, v7, v3

    .line 496
    if-eqz v9, :cond_32

    iget-object v10, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    if-eqz v10, :cond_32

    .line 497
    iget-object v10, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v6

    iget-object v9, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-float v9, v9

    div-float v9, v10, v9

    add-float/2addr v0, v9

    .line 495
    :cond_32
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    .line 500
    :cond_35
    cmpg-float v3, v0, v4

    if-lez v3, :cond_47

    iget-object v3, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    aget-object v3, v3, p1

    if-eqz v3, :cond_47

    iget-object v3, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    aget-object v3, v3, p1

    iget-object v3, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    if-nez v3, :cond_49

    :cond_47
    move v0, v2

    .line 522
    :goto_48
    return v0

    .line 504
    :cond_49
    add-float v3, v0, v5

    invoke-virtual {p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getWidth()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-lez v3, :cond_60

    .line 505
    invoke-virtual {p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v5

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float v1, v3, v1

    .line 507
    :cond_60
    invoke-virtual {p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v0, v1

    add-float/2addr v0, v5

    sub-float v0, v3, v0

    div-float/2addr v0, v11

    .line 508
    mul-float v3, v6, v1

    .line 509
    sub-float v1, v6, v3

    div-float v4, v1, v11

    move v1, v2

    .line 510
    :goto_71
    const/4 v6, 0x2

    if-ge v1, v6, :cond_a0

    .line 511
    iget-object v6, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    aget-object v6, v6, v1

    .line 512
    if-eqz v6, :cond_7e

    iget-object v7, v6, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    if-nez v7, :cond_81

    .line 510
    :cond_7e
    :goto_7e
    add-int/lit8 v1, v1, 0x1

    goto :goto_71

    .line 515
    :cond_81
    iget-object v7, v6, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v3

    iget-object v6, v6, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float v6, v7, v6

    .line 516
    if-ne v1, p1, :cond_9d

    .line 517
    add-float v1, v0, v6

    add-float v2, v4, v3

    invoke-virtual {p2, v0, v4, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 518
    const/4 v0, 0x1

    goto :goto_48

    .line 520
    :cond_9d
    add-float/2addr v6, v5

    add-float/2addr v0, v6

    goto :goto_7e

    :cond_a0
    move v0, v2

    .line 522
    goto :goto_48
.end method

.method public headTouch(Landroid/view/MotionEvent;)Z
    .registers 9

    .prologue
    const/4 v6, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 745
    iget-object v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    if-nez v2, :cond_13

    .line 746
    new-instance v2, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    new-instance v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Relook;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Relook;-><init>(Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;)V

    invoke-direct {v2, p0, v3}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;-><init>(Landroid/view/View;Lcom/isaigu/gymapp/bodytech/FigureLook$OnLook;)V

    iput-object v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    .line 748
    :cond_13
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 749
    if-nez v2, :cond_49

    move v2, v1

    .line 750
    :goto_1a
    if-ge v2, v6, :cond_47

    .line 751
    iget-object v3, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->headRect:Landroid/graphics/RectF;

    invoke-virtual {p0, v2, v3}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figRect(ILandroid/graphics/RectF;)Z

    move-result v3

    if-eqz v3, :cond_44

    iget-object v3, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->headRect:Landroid/graphics/RectF;

    .line 752
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-static {v3, v4, v5}, Lcom/isaigu/gymapp/bodytech/FigureLook;->onHead(Landroid/graphics/RectF;FF)Z

    move-result v3

    if-eqz v3, :cond_44

    .line 753
    iget-object v1, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    iget-object v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->headRect:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->down(Landroid/graphics/RectF;FF)V

    .line 767
    :goto_43
    return v0

    .line 750
    :cond_44
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_47
    move v0, v1

    .line 757
    goto :goto_43

    .line 759
    :cond_49
    iget-object v3, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->active()Z

    move-result v3

    if-nez v3, :cond_53

    move v0, v1

    .line 760
    goto :goto_43

    .line 762
    :cond_53
    if-ne v2, v6, :cond_63

    .line 763
    iget-object v1, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->move(FF)V

    goto :goto_43

    .line 765
    :cond_63
    iget-object v1, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->cancel()V

    goto :goto_43
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 22

    .prologue
    .line 831
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 832
    const/4 v4, 0x0

    .line 833
    const/4 v2, 0x0

    move v3, v2

    move v5, v4

    :goto_8
    const/16 v2, 0xb

    if-ge v3, v2, :cond_50

    .line 834
    move-object/from16 v0, p0

    invoke-direct {v0, v3, v6, v7}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->shownAt(IJ)D

    move-result-wide v8

    .line 835
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->shown:[D

    aget-wide v10, v2, v3

    cmpl-double v2, v8, v10

    if-eqz v2, :cond_2c

    .line 836
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->shown:[D

    aput-wide v8, v2, v3

    .line 837
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    .line 838
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowDirty:Z

    .line 840
    :cond_2c
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->fadeMs:[J

    aget-wide v8, v2, v3

    const-wide/16 v10, 0x0

    cmp-long v2, v8, v10

    if-lez v2, :cond_4e

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->fadeMs:[J

    aget-wide v8, v2, v3

    sub-long v8, v6, v8

    const-wide/16 v10, 0x384

    cmp-long v2, v8, v10

    if-gez v2, :cond_4e

    const/4 v2, 0x1

    :goto_47
    or-int v4, v5, v2

    .line 833
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    move v5, v4

    goto :goto_8

    .line 840
    :cond_4e
    const/4 v2, 0x0

    goto :goto_47

    .line 842
    :cond_50
    const/4 v3, 0x0

    .line 843
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->active:[Z

    array-length v9, v8

    const/4 v2, 0x0

    move v4, v3

    :goto_58
    if-ge v2, v9, :cond_61

    aget-boolean v3, v8, v2

    .line 844
    or-int/2addr v3, v4

    .line 843
    add-int/lit8 v2, v2, 0x1

    move v4, v3

    goto :goto_58

    .line 846
    :cond_61
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    if-eqz v2, :cond_87

    .line 847
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    .line 848
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    array-length v9, v8

    const/4 v2, 0x0

    move v3, v2

    :goto_73
    if-ge v3, v9, :cond_87

    aget-object v10, v8, v3

    .line 849
    if-eqz v10, :cond_85

    iget-object v2, v10, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->over:Landroid/graphics/Bitmap;

    :goto_7b
    const/4 v11, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v10, v2, v11}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->repaint(Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;Landroid/graphics/Bitmap;Z)V

    .line 848
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_73

    .line 849
    :cond_85
    const/4 v2, 0x0

    goto :goto_7b

    .line 852
    :cond_87
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowDirty:Z

    if-eqz v2, :cond_af

    if-eqz v4, :cond_af

    .line 853
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowDirty:Z

    .line 854
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    array-length v9, v8

    const/4 v2, 0x0

    move v3, v2

    :goto_9b
    if-ge v3, v9, :cond_af

    aget-object v10, v8, v3

    .line 855
    if-eqz v10, :cond_ad

    iget-object v2, v10, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->glow:Landroid/graphics/Bitmap;

    :goto_a3
    const/4 v11, 0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v10, v2, v11}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->repaint(Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;Landroid/graphics/Bitmap;Z)V

    .line 854
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_9b

    .line 855
    :cond_ad
    const/4 v2, 0x0

    goto :goto_a3

    .line 859
    :cond_af
    const-wide/16 v2, 0x44c

    rem-long v2, v6, v2

    long-to-double v2, v2

    const-wide v6, 0x4091300000000000L    # 1100.0

    div-double/2addr v2, v6

    .line 860
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowPaint:Landroid/graphics/Paint;

    const-wide v8, 0x406fe00000000000L    # 255.0

    const-wide v10, 0x3fc3333333333333L    # 0.15

    const-wide v12, 0x3feb333333333333L    # 0.85

    const-wide/high16 v14, 0x3fe0000000000000L    # 0.5

    const-wide/high16 v16, 0x3fe0000000000000L    # 0.5

    const-wide v18, 0x401921fb54442d18L    # 6.283185307179586

    mul-double v2, v2, v18

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    mul-double v2, v2, v16

    sub-double v2, v14, v2

    mul-double/2addr v2, v12

    add-double/2addr v2, v10

    mul-double/2addr v2, v8

    double-to-int v2, v2

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 861
    const/4 v2, 0x0

    :goto_e8
    const/4 v3, 0x2

    if-ge v2, v3, :cond_15f

    .line 862
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    aget-object v3, v3, v2

    .line 863
    if-eqz v3, :cond_103

    iget-object v6, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_103

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v6}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figRect(ILandroid/graphics/RectF;)Z

    move-result v6

    if-nez v6, :cond_106

    .line 861
    :cond_103
    :goto_103
    add-int/lit8 v2, v2, 0x1

    goto :goto_e8

    .line 866
    :cond_106
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->src:Landroid/graphics/Rect;

    const/4 v7, 0x0

    const/4 v8, 0x0

    iget-object v9, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    iget-object v10, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    invoke-virtual {v6, v7, v8, v9, v10}, Landroid/graphics/Rect;->set(IIII)V

    .line 867
    iget-object v6, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->src:Landroid/graphics/Rect;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v6, v7, v8, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 868
    iget-object v6, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->over:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_145

    .line 869
    iget-object v6, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->over:Landroid/graphics/Bitmap;

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->src:Landroid/graphics/Rect;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v6, v7, v8, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 871
    :cond_145
    if-eqz v4, :cond_103

    iget-object v6, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->glow:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_103

    .line 872
    iget-object v3, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->glow:Landroid/graphics/Bitmap;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->src:Landroid/graphics/Rect;

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v3, v6, v7, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_103

    .line 875
    :cond_15f
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    if-eqz v2, :cond_16e

    .line 876
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->draw(Landroid/graphics/Canvas;)V

    .line 878
    :cond_16e
    if-nez v4, :cond_172

    if-eqz v5, :cond_175

    .line 879
    :cond_172
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->postInvalidateOnAnimation()V

    .line 881
    :cond_175
    return-void
.end method

.method relook()V
    .registers 8

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 772
    invoke-virtual {p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/FigureLook;->get(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->look:I

    .line 773
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->sexKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4c

    move v3, v2

    .line 774
    :goto_15
    const/4 v0, 0x2

    if-ge v3, v0, :cond_4c

    .line 775
    iget-object v4, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getContext()Landroid/content/Context;

    move-result-object v5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->sexKey:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "_"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v6, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->SIDES:[Ljava/lang/String;

    aget-object v6, v6, v3

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->look:I

    if-ne v0, v1, :cond_4a

    move v0, v1

    :goto_40
    invoke-static {v5, v6, v0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->load(Landroid/content/Context;Ljava/lang/String;Z)Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    move-result-object v0

    aput-object v0, v4, v3

    .line 774
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_15

    :cond_4a
    move v0, v2

    .line 775
    goto :goto_40

    .line 779
    :cond_4c
    iput-boolean v1, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    .line 780
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->ground:Landroid/view/View;

    if-eqz v0, :cond_57

    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->ground:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 781
    :cond_57
    iput-boolean v1, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowDirty:Z

    .line 782
    invoke-virtual {p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->invalidate()V

    .line 783
    return-void
.end method

.method public set(Lcom/isaigu/gymapp/ai/AiModel$Sex;[D[D[Z)V
    .registers 11

    .prologue
    .line 427
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->set(Lcom/isaigu/gymapp/ai/AiModel$Sex;[D[D[Z[Z)V

    .line 428
    return-void
.end method

.method public set(Lcom/isaigu/gymapp/ai/AiModel$Sex;[D[D[Z[Z)V
    .registers 22

    .prologue
    .line 436
    sget-object v2, Lcom/isaigu/gymapp/ai/AiModel$Sex;->FEMALE:Lcom/isaigu/gymapp/ai/AiModel$Sex;

    move-object/from16 v0, p1

    if-ne v0, v2, :cond_7c

    const-string v2, "female"

    .line 437
    :goto_8
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/isaigu/gymapp/bodytech/FigureLook;->get(Landroid/content/Context;)I

    move-result v5

    .line 438
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->sexKey:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->look:I

    if-eq v5, v3, :cond_8d

    .line 439
    :cond_20
    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->look:I

    if-eq v5, v3, :cond_33

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->ground:Landroid/view/View;

    if-eqz v3, :cond_33

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->ground:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->invalidate()V

    .line 440
    :cond_33
    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->sexKey:Ljava/lang/String;

    .line 441
    move-object/from16 v0, p0

    iput v5, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->look:I

    .line 442
    sget-object v3, Lcom/isaigu/gymapp/ai/AiModel$Sex;->FEMALE:Lcom/isaigu/gymapp/ai/AiModel$Sex;

    move-object/from16 v0, p1

    if-ne v0, v3, :cond_7f

    const/4 v3, 0x1

    :goto_42
    move-object/from16 v0, p0

    iput-boolean v3, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->female:Z

    .line 443
    const/4 v3, 0x0

    move v4, v3

    :goto_48
    const/4 v3, 0x2

    if-ge v4, v3, :cond_83

    .line 444
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getContext()Landroid/content/Context;

    move-result-object v7

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, "_"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v8, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->SIDES:[Ljava/lang/String;

    aget-object v8, v8, v4

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v3, 0x1

    if-ne v5, v3, :cond_81

    const/4 v3, 0x1

    :goto_72
    invoke-static {v7, v8, v3}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->load(Landroid/content/Context;Ljava/lang/String;Z)Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    move-result-object v3

    aput-object v3, v6, v4

    .line 443
    add-int/lit8 v3, v4, 0x1

    move v4, v3

    goto :goto_48

    .line 436
    :cond_7c
    const-string v2, "male"

    goto :goto_8

    .line 442
    :cond_7f
    const/4 v3, 0x0

    goto :goto_42

    .line 444
    :cond_81
    const/4 v3, 0x0

    goto :goto_72

    .line 446
    :cond_83
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    .line 447
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowDirty:Z

    .line 449
    :cond_8d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 450
    const/4 v3, 0x0

    .line 451
    const/4 v2, 0x0

    move v9, v2

    move v12, v3

    :goto_95
    const/16 v2, 0xb

    if-ge v9, v2, :cond_1ad

    .line 453
    if-eqz p2, :cond_191

    move-object/from16 v0, p2

    array-length v2, v0

    if-ge v9, v2, :cond_191

    aget-wide v2, p2, v9

    const-wide/high16 v4, 0x4054000000000000L    # 80.0

    mul-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-double v2, v2

    const-wide/high16 v4, 0x4054000000000000L    # 80.0

    div-double v4, v2, v4

    .line 454
    :goto_ae
    if-eqz p3, :cond_195

    move-object/from16 v0, p3

    array-length v2, v0

    if-ge v9, v2, :cond_195

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    aget-wide v10, p3, v9

    invoke-static {v2, v3, v10, v11}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    const-wide/high16 v10, 0x4024000000000000L    # 10.0

    mul-double/2addr v2, v10

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-double v2, v2

    const-wide/high16 v10, 0x4024000000000000L    # 10.0

    div-double/2addr v2, v10

    move-wide v10, v2

    .line 455
    :goto_c9
    if-eqz p4, :cond_d4

    move-object/from16 v0, p4

    array-length v2, v0

    if-ge v9, v2, :cond_d4

    aget-boolean v2, p4, v9

    if-nez v2, :cond_da

    :cond_d4
    const-wide/16 v2, 0x0

    cmpg-double v2, v4, v2

    if-gez v2, :cond_19a

    :cond_da
    const/4 v2, 0x1

    move v3, v2

    .line 456
    :goto_dc
    if-eqz p5, :cond_19e

    move-object/from16 v0, p5

    array-length v2, v0

    if-ge v9, v2, :cond_19e

    aget-boolean v2, p5, v9

    if-eqz v2, :cond_19e

    if-nez v3, :cond_19e

    const/4 v2, 0x1

    move v8, v2

    .line 457
    :goto_eb
    if-eqz v8, :cond_fb

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->active:[Z

    aget-boolean v2, v2, v9

    if-nez v2, :cond_fb

    .line 458
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->activeSince:[J

    aput-wide v6, v2, v9

    .line 460
    :cond_fb
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->active:[Z

    aget-boolean v2, v2, v9

    if-ne v8, v2, :cond_10d

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->live:[D

    aget-wide v14, v2, v9

    cmpl-double v2, v10, v14

    if-eqz v2, :cond_112

    .line 461
    :cond_10d
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowDirty:Z

    .line 463
    :cond_112
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->active:[Z

    aput-boolean v8, v2, v9

    .line 464
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->live:[D

    aput-wide v10, v2, v9

    .line 465
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->target:[D

    aput-wide v4, v2, v9

    .line 466
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->off:[Z

    aget-boolean v2, v2, v9

    if-eq v3, v2, :cond_137

    .line 467
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->off:[Z

    aput-boolean v3, v2, v9

    .line 468
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    .line 472
    :cond_137
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->first:Z

    if-nez v2, :cond_14e

    if-eqz v8, :cond_14e

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->activeSince:[J

    aget-wide v2, v2, v9

    sub-long v2, v6, v2

    const-wide/32 v10, 0xea60

    cmp-long v2, v2, v10

    if-ltz v2, :cond_1a2

    :cond_14e
    const/4 v2, 0x1

    .line 473
    :goto_14f
    if-eqz v2, :cond_189

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->held:[D

    aget-wide v2, v2, v9

    cmpl-double v2, v4, v2

    if-eqz v2, :cond_189

    .line 474
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->from:[D

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->first:Z

    if-eqz v2, :cond_1a4

    move-wide v2, v4

    :goto_166
    aput-wide v2, v10, v9

    .line 475
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->held:[D

    aput-wide v4, v2, v9

    .line 476
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->fadeMs:[J

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->first:Z

    if-eqz v2, :cond_1ab

    const-wide/16 v2, 0x0

    :goto_17a
    aput-wide v2, v4, v9

    .line 477
    if-eqz v8, :cond_184

    .line 478
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->activeSince:[J

    aput-wide v6, v2, v9

    .line 480
    :cond_184
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    .line 482
    :cond_189
    or-int v3, v12, v8

    .line 451
    add-int/lit8 v2, v9, 0x1

    move v9, v2

    move v12, v3

    goto/16 :goto_95

    .line 453
    :cond_191
    const-wide/16 v4, 0x0

    goto/16 :goto_ae

    .line 454
    :cond_195
    const-wide/16 v2, 0x0

    move-wide v10, v2

    goto/16 :goto_c9

    .line 455
    :cond_19a
    const/4 v2, 0x0

    move v3, v2

    goto/16 :goto_dc

    .line 456
    :cond_19e
    const/4 v2, 0x0

    move v8, v2

    goto/16 :goto_eb

    .line 472
    :cond_1a2
    const/4 v2, 0x0

    goto :goto_14f

    .line 474
    :cond_1a4
    move-object/from16 v0, p0

    invoke-direct {v0, v9, v6, v7}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->shownAt(IJ)D

    move-result-wide v2

    goto :goto_166

    :cond_1ab
    move-wide v2, v6

    .line 476
    goto :goto_17a

    .line 484
    :cond_1ad
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->first:Z

    .line 485
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    if-nez v2, :cond_1c0

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowDirty:Z

    if-nez v2, :cond_1c0

    if-eqz v12, :cond_1c3

    .line 486
    :cond_1c0
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->invalidate()V

    .line 488
    :cond_1c3
    return-void
.end method

.method public zoneAt(FFF)I
    .registers 21

    .prologue
    .line 555
    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8}, Landroid/graphics/RectF;-><init>()V

    .line 556
    const/4 v1, 0x0

    move v7, v1

    :goto_7
    const/4 v1, 0x2

    if-ge v7, v1, :cond_ea

    .line 557
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    aget-object v9, v1, v7

    .line 558
    if-eqz v9, :cond_2b

    iget-object v1, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->map:[B

    if-eqz v1, :cond_2b

    iget-object v1, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_2b

    move-object/from16 v0, p0

    invoke-virtual {v0, v7, v8}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figRect(ILandroid/graphics/RectF;)Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_2f

    .line 556
    :cond_2b
    add-int/lit8 v1, v7, 0x1

    move v7, v1

    goto :goto_7

    .line 561
    :cond_2f
    iget-object v1, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v1, v2

    .line 562
    mul-float v10, p3, v1

    .line 563
    iget v2, v8, Landroid/graphics/RectF;->left:F

    sub-float v2, v2, p3

    cmpg-float v2, p1, v2

    if-ltz v2, :cond_2b

    iget v2, v8, Landroid/graphics/RectF;->right:F

    add-float v2, v2, p3

    cmpl-float v2, p1, v2

    if-gtz v2, :cond_2b

    iget v2, v8, Landroid/graphics/RectF;->top:F

    sub-float v2, v2, p3

    cmpg-float v2, p2, v2

    if-ltz v2, :cond_2b

    iget v2, v8, Landroid/graphics/RectF;->bottom:F

    add-float v2, v2, p3

    cmpl-float v2, p2, v2

    if-gtz v2, :cond_2b

    .line 566
    iget v2, v8, Landroid/graphics/RectF;->left:F

    sub-float v2, p1, v2

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v11

    .line 567
    iget v2, v8, Landroid/graphics/RectF;->top:F

    sub-float v2, p2, v2

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v12

    .line 568
    iget-object v1, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->map:[B

    array-length v1, v1

    iget v2, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->mw:I

    div-int v13, v1, v2

    .line 569
    const/4 v2, -0x1

    .line 570
    const v1, 0x7f7fffff    # Float.MAX_VALUE

    .line 571
    const/4 v3, 0x1

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 572
    neg-int v3, v14

    move v6, v3

    :goto_85
    if-gt v6, v14, :cond_c9

    .line 573
    neg-int v4, v14

    move v5, v4

    move v3, v2

    :goto_8a
    if-gt v5, v14, :cond_c4

    .line 574
    add-int v2, v11, v5

    .line 575
    add-int v4, v12, v6

    .line 576
    if-ltz v2, :cond_9a

    if-ltz v4, :cond_9a

    iget v15, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->mw:I

    if-ge v2, v15, :cond_9a

    if-lt v4, v13, :cond_9e

    .line 573
    :cond_9a
    :goto_9a
    add-int/lit8 v2, v5, 0x2

    move v5, v2

    goto :goto_8a

    .line 579
    :cond_9e
    iget-object v15, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->map:[B

    iget v0, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->mw:I

    move/from16 v16, v0

    mul-int v4, v4, v16

    add-int/2addr v2, v4

    aget-byte v2, v15, v2

    add-int/lit8 v4, v2, -0x1

    .line 580
    if-ltz v4, :cond_9a

    const/16 v2, 0xa

    if-ge v4, v2, :cond_9a

    .line 583
    mul-int v2, v5, v5

    mul-int v15, v6, v6

    add-int/2addr v2, v15

    int-to-float v2, v2

    .line 584
    cmpg-float v15, v2, v1

    if-gez v15, :cond_9a

    mul-float v15, v10, v10

    cmpg-float v15, v2, v15

    if-gtz v15, :cond_9a

    move v1, v2

    move v3, v4

    .line 586
    goto :goto_9a

    .line 572
    :cond_c4
    add-int/lit8 v4, v6, 0x2

    move v6, v4

    move v2, v3

    goto :goto_85

    .line 590
    :cond_c9
    if-ltz v11, :cond_e4

    if-ltz v12, :cond_e4

    iget v1, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->mw:I

    if-ge v11, v1, :cond_e4

    if-ge v12, v13, :cond_e4

    iget-object v1, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->map:[B

    iget v3, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->mw:I

    mul-int/2addr v3, v12

    add-int/2addr v3, v11

    aget-byte v1, v1, v3

    add-int/lit8 v1, v1, -0x1

    .line 591
    :goto_dd
    if-ltz v1, :cond_e6

    const/16 v3, 0xa

    if-ge v1, v3, :cond_e6

    .line 598
    :goto_e3
    return v1

    .line 590
    :cond_e4
    const/4 v1, -0x1

    goto :goto_dd

    .line 594
    :cond_e6
    if-ltz v2, :cond_2b

    move v1, v2

    .line 595
    goto :goto_e3

    .line 598
    :cond_ea
    const/4 v1, -0x1

    goto :goto_e3
.end method
