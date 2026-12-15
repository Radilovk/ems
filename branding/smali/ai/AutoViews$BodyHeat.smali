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

.field private field:Landroid/graphics/Bitmap;

.field private final fieldDst:Landroid/graphics/RectF;

.field private fieldLook:I

.field private final fieldPaint:Landroid/graphics/Paint;

.field private final figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

.field private first:Z

.field private final from:[D

.field private glowDirty:Z

.field private final glowPaint:Landroid/graphics/Paint;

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
    .registers 8

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, -0x1

    const/4 v2, 0x1

    const/16 v1, 0xb

    .line 446
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 376
    new-array v0, v4, [Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    .line 377
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->paint:Landroid/graphics/Paint;

    .line 378
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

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
    iput v3, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->look:I

    .line 396
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->headRect:Landroid/graphics/RectF;

    .line 398
    iput v3, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->fieldLook:I

    .line 399
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->fieldDst:Landroid/graphics/RectF;

    .line 400
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->fieldPaint:Landroid/graphics/Paint;

    .line 422
    iput-boolean v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    .line 423
    iput-boolean v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowDirty:Z

    .line 424
    iput-boolean v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->first:Z

    .line 447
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
    .line 718
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 720
    :try_start_8
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 721
    const/4 v2, 0x0

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 722
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v2, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 723
    iput-boolean p2, v0, Landroid/graphics/BitmapFactory$Options;->inPremultiplied:Z

    .line 724
    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1a
    .catchall {:try_start_8 .. :try_end_1a} :catchall_1f

    move-result-object v0

    .line 726
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 724
    return-object v0

    .line 726
    :catchall_1f
    move-exception v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 727
    throw v0
.end method

.method private static glassOf(IFI)I
    .registers 10

    .prologue
    const/4 v3, 0x0

    const/16 v6, 0xff

    const/high16 v5, 0x437f0000    # 255.0f

    .line 753
    const/high16 v0, 0x3f800000    # 1.0f

    const v1, 0x3dcccccd    # 0.1f

    const v2, 0x3f8f5c29    # 1.12f

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 754
    const v1, 0x3f1eb852    # 0.62f

    sub-float v1, p1, v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v2, 0x3f0ccccd    # 0.55f

    mul-float/2addr v1, v2

    .line 755
    shr-int/lit8 v2, p0, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, v0

    mul-float v3, v5, v1

    add-float/2addr v2, v3

    float-to-int v2, v2

    invoke-static {v6, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 756
    shr-int/lit8 v3, p0, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, v0

    mul-float v4, v5, v1

    add-float/2addr v3, v4

    float-to-int v3, v3

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 757
    and-int/lit16 v4, p0, 0xff

    int-to-float v4, v4

    mul-float/2addr v0, v4

    mul-float/2addr v1, v5

    add-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v6, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 758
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
    .line 634
    new-instance v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    invoke-direct {v11}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;-><init>()V

    .line 636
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

    .line 637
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

    .line 638
    iget-object v3, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_53

    if-nez v2, :cond_58

    :cond_53
    move-object v2, v11

    .line 702
    :goto_54
    return-object v2

    .line 636
    :cond_55
    const-string v2, "-art.webp"

    goto :goto_1a

    .line 641
    :cond_58
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    .line 642
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 643
    mul-int v3, v5, v9

    new-array v3, v3, [I

    .line 644
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 645
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 646
    const/4 v10, 0x0

    .line 647
    array-length v6, v3

    const/4 v2, 0x0

    move v4, v2

    :goto_72
    if-ge v4, v6, :cond_82

    aget v2, v3, v4

    .line 648
    invoke-static {v2}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->zoneOf(I)I

    move-result v2

    if-ltz v2, :cond_1a5

    .line 649
    add-int/lit8 v2, v10, 0x1

    .line 647
    :goto_7e
    add-int/lit8 v4, v4, 0x1

    move v10, v2

    goto :goto_72

    .line 652
    :cond_82
    new-array v2, v10, [I

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->idx:[I

    .line 653
    new-array v2, v10, [B

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->zone:[B

    .line 654
    new-array v2, v10, [B

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->shade:[B

    .line 655
    new-array v2, v10, [B

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->cov:[B

    .line 656
    const/4 v2, 0x0

    .line 657
    mul-int v4, v5, v9

    new-array v7, v4, [B

    .line 658
    iput-object v7, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->map:[B

    .line 659
    iput v5, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->mw:I

    .line 660
    const/16 v4, 0x16

    new-array v8, v4, [D

    .line 661
    const/16 v4, 0x16

    new-array v12, v4, [D

    .line 662
    const/16 v4, 0x16

    new-array v13, v4, [I

    .line 663
    const/4 v4, 0x0

    move v6, v4

    :goto_a9
    array-length v4, v3

    if-ge v6, v4, :cond_105

    .line 664
    aget v14, v3, v6

    .line 665
    invoke-static {v14}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->zoneOf(I)I

    move-result v15

    .line 666
    if-ltz v15, :cond_ff

    .line 667
    add-int/lit8 v4, v15, 0x1

    int-to-byte v4, v4

    aput-byte v4, v7, v6

    .line 668
    rem-int v16, v6, v5

    .line 669
    mul-int/lit8 v17, v15, 0x2

    div-int/lit8 v4, v5, 0x2

    move/from16 v0, v16

    if-ge v0, v4, :cond_103

    const/4 v4, 0x0

    :goto_c4
    add-int v4, v4, v17

    .line 670
    aget-wide v18, v8, v4

    move/from16 v0, v16

    int-to-double v0, v0

    move-wide/from16 v16, v0

    add-double v16, v16, v18

    aput-wide v16, v8, v4

    .line 671
    aget-wide v16, v12, v4

    div-int v18, v6, v5

    move/from16 v0, v18

    int-to-double v0, v0

    move-wide/from16 v18, v0

    add-double v16, v16, v18

    aput-wide v16, v12, v4

    .line 672
    aget v16, v13, v4

    add-int/lit8 v16, v16, 0x1

    aput v16, v13, v4

    .line 673
    iget-object v4, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->idx:[I

    aput v6, v4, v2

    .line 674
    iget-object v4, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->zone:[B

    int-to-byte v15, v15

    aput-byte v15, v4, v2

    .line 675
    iget-object v4, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->shade:[B

    shr-int/lit8 v15, v14, 0x8

    and-int/lit16 v15, v15, 0xff

    int-to-byte v15, v15

    aput-byte v15, v4, v2

    .line 676
    iget-object v4, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->cov:[B

    and-int/lit16 v14, v14, 0xff

    int-to-byte v14, v14

    aput-byte v14, v4, v2

    .line 677
    add-int/lit8 v2, v2, 0x1

    .line 663
    :cond_ff
    add-int/lit8 v4, v6, 0x1

    move v6, v4

    goto :goto_a9

    .line 669
    :cond_103
    const/4 v4, 0x1

    goto :goto_c4

    .line 680
    :cond_105
    const/16 v2, 0x16

    new-array v2, v2, [F

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->ax:[F

    .line 681
    const/16 v2, 0x16

    new-array v2, v2, [F

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->ay:[F

    .line 682
    const/4 v2, 0x0

    move v3, v2

    :goto_113
    const/16 v2, 0x16

    if-ge v3, v2, :cond_13f

    .line 683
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

    .line 684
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

    .line 682
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_113

    .line 683
    :cond_139
    const/high16 v2, -0x40800000    # -1.0f

    goto :goto_124

    .line 684
    :cond_13c
    const/high16 v2, -0x40800000    # -1.0f

    goto :goto_133

    .line 686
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

    .line 688
    mul-int v2, v5, v9

    new-array v3, v2, [I

    .line 689
    iget-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 690
    new-array v2, v10, [B

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->glum:[B

    .line 691
    const/4 v2, 0x0

    :goto_163
    if-ge v2, v10, :cond_185

    .line 692
    iget-object v4, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->idx:[I

    aget v4, v4, v2

    aget v4, v3, v4

    .line 693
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

    .line 691
    add-int/lit8 v2, v2, 0x1

    goto :goto_163

    .line 696
    :cond_185
    mul-int v2, v5, v9

    new-array v2, v2, [I

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->px:[I

    .line 697
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v9, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->over:Landroid/graphics/Bitmap;

    .line 698
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v9, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v11, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->glow:Landroid/graphics/Bitmap;
    :try_end_19b
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_19b} :catch_19e

    :goto_19b
    move-object v2, v11

    .line 702
    goto/16 :goto_54

    .line 699
    :catch_19e
    move-exception v2

    .line 700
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
    .line 821
    if-eqz p1, :cond_4

    if-nez p2, :cond_5

    .line 848
    :cond_4
    :goto_4
    return-void

    .line 824
    :cond_5
    const/16 v0, 0xb

    new-array v3, v0, [I

    .line 825
    const/16 v0, 0xb

    new-array v4, v0, [F

    .line 826
    const/4 v0, 0x0

    move v1, v0

    :goto_f
    const/16 v0, 0xb

    if-ge v1, v0, :cond_6d

    .line 827
    if-eqz p3, :cond_4e

    .line 828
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

    .line 829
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

    .line 826
    :goto_48
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_f

    .line 829
    :cond_4c
    const/4 v0, 0x0

    goto :goto_46

    .line 831
    :cond_4e
    iget-boolean v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->female:Z

    iget-object v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->shown:[D

    aget-wide v6, v2, v1

    invoke-static {v0, v6, v7}, Lcom/isaigu/gymapp/ai/AutoViews;->bodyHeat(ZD)I

    move-result v0

    aput v0, v3, v1

    .line 832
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

    .line 835
    :cond_6d
    iget-object v1, p1, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->px:[I

    .line 836
    const/4 v0, 0x0

    invoke-static {v1, v0}, Ljava/util/Arrays;->fill([II)V

    .line 837
    const/4 v0, 0x0

    :goto_74
    iget-object v2, p1, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->idx:[I

    array-length v2, v2

    if-ge v0, v2, :cond_bc

    .line 838
    iget-object v2, p1, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->zone:[B

    aget-byte v2, v2, v0

    .line 839
    aget v5, v4, v2

    .line 840
    const/4 v6, 0x0

    cmpg-float v6, v5, v6

    if-gtz v6, :cond_87

    .line 837
    :goto_84
    add-int/lit8 v0, v0, 0x1

    goto :goto_74

    .line 843
    :cond_87
    iget-object v6, p1, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->cov:[B

    aget-byte v6, v6, v0

    and-int/lit16 v6, v6, 0xff

    int-to-float v6, v6

    mul-float/2addr v5, v6

    float-to-int v5, v5

    .line 844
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

    .line 845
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

    .line 847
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
    .line 732
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 733
    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    .line 734
    and-int/lit16 v3, p0, 0xff

    .line 735
    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v2, p1, v2

    if-gez v2, :cond_29

    .line 736
    mul-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int v2, v0

    .line 737
    mul-int/lit8 v0, v1, 0x2

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int v1, v0

    .line 738
    mul-int/lit8 v0, v3, 0x2

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int v0, v0

    .line 745
    :goto_1f
    shl-int/lit8 v3, p2, 0x18

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v2, v3

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v1, v2

    or-int/2addr v0, v1

    return v0

    .line 740
    :cond_29
    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, p1

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v2, v4

    const v4, 0x3f0ccccd    # 0.55f

    mul-float/2addr v4, v2

    .line 741
    int-to-float v2, v0

    rsub-int v0, v0, 0xff

    int-to-float v0, v0

    mul-float/2addr v0, v4

    add-float/2addr v0, v2

    float-to-int v2, v0

    .line 742
    int-to-float v0, v1

    rsub-int v1, v1, 0xff

    int-to-float v1, v1

    mul-float/2addr v1, v4

    add-float/2addr v0, v1

    float-to-int v1, v0

    .line 743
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
    .line 625
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->fadeMs:[J

    aget-wide v0, v0, p1

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_f

    .line 626
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->held:[D

    aget-wide v0, v0, p1

    .line 630
    :goto_e
    return-wide v0

    .line 628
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

    .line 629
    mul-double v2, v0, v0

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    mul-double/2addr v0, v6

    sub-double v0, v4, v0

    mul-double/2addr v0, v2

    .line 630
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

.method private static smooth(F)F
    .registers 5

    .prologue
    .line 419
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p0}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 420
    mul-float v1, v0, v0

    const/high16 v2, 0x40400000    # 3.0f

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v0, v3

    sub-float v0, v2, v0

    mul-float/2addr v0, v1

    return v0
.end method

.method static softRect(I)Landroid/graphics/Bitmap;
    .registers 12

    .prologue
    const/4 v1, 0x0

    .line 404
    const/16 v3, 0x60

    .line 405
    new-array v4, v3, [F

    move v0, v1

    .line 406
    :goto_6
    if-ge v0, v3, :cond_22

    .line 407
    int-to-float v2, v0

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v2, v5

    int-to-float v5, v3

    div-float/2addr v2, v5

    .line 408
    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v2

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v5, 0x3e75c28f    # 0.24f

    div-float/2addr v2, v5

    invoke-static {v2}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->smooth(F)F

    move-result v2

    aput v2, v4, v0

    .line 406
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 410
    :cond_22
    ushr-int/lit8 v5, p0, 0x18

    const v0, 0xffffff

    and-int v6, p0, v0

    .line 411
    const/16 v0, 0x2400

    new-array v7, v0, [I

    move v2, v1

    .line 412
    :goto_2e
    if-ge v2, v3, :cond_4a

    move v0, v1

    .line 413
    :goto_31
    if-ge v0, v3, :cond_46

    mul-int v8, v2, v3

    add-int/2addr v8, v0

    int-to-float v9, v5

    aget v10, v4, v0

    mul-float/2addr v9, v10

    aget v10, v4, v2

    mul-float/2addr v9, v10

    float-to-int v9, v9

    shl-int/lit8 v9, v9, 0x18

    or-int/2addr v9, v6

    aput v9, v7, v8

    add-int/lit8 v0, v0, 0x1

    goto :goto_31

    .line 412
    :cond_46
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2e

    .line 415
    :cond_4a
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v3, v3, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method static zoneOf(I)I
    .registers 6

    .prologue
    const/16 v0, 0xa

    const/4 v1, -0x1

    .line 707
    shr-int/lit8 v2, p0, 0x10

    and-int/lit16 v2, v2, 0xff

    .line 708
    and-int/lit16 v3, p0, 0xff

    const/16 v4, 0x8

    if-gt v3, v4, :cond_e

    .line 714
    :goto_d
    return v1

    .line 711
    :cond_e
    const/4 v3, 0x1

    if-lt v2, v3, :cond_16

    if-gt v2, v0, :cond_16

    .line 712
    add-int/lit8 v1, v2, -0x1

    goto :goto_d

    .line 714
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

    .line 552
    if-ltz p1, :cond_1f

    const/4 v0, 0x2

    if-ge p1, v0, :cond_1f

    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    aget-object v0, v0, p1

    move-object v3, v0

    .line 553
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

    .line 569
    :goto_1e
    return v0

    .line 552
    :cond_1f
    const/4 v0, 0x0

    move-object v3, v0

    goto :goto_d

    .line 556
    :cond_22
    mul-int/lit8 v0, p2, 0x2

    add-int/2addr v0, p3

    .line 557
    iget-object v4, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->ax:[F

    aget v4, v4, v0

    cmpg-float v4, v4, v5

    if-gez v4, :cond_3c

    .line 558
    mul-int/lit8 v0, p2, 0x2

    rsub-int/lit8 v4, p3, 0x1

    add-int/2addr v0, v4

    .line 559
    iget-object v4, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->ax:[F

    aget v4, v4, v0

    cmpg-float v4, v4, v5

    if-gez v4, :cond_3c

    move v0, v1

    .line 560
    goto :goto_1e

    .line 563
    :cond_3c
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    .line 564
    invoke-virtual {p0, p1, v4}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figRect(ILandroid/graphics/RectF;)Z

    move-result v5

    if-nez v5, :cond_49

    move v0, v1

    .line 565
    goto :goto_1e

    .line 567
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

    .line 568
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

    .line 569
    goto :goto_1e
.end method

.method figRect(ILandroid/graphics/RectF;)Z
    .registers 15

    .prologue
    const/high16 v11, 0x40000000    # 2.0f

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/4 v2, 0x0

    .line 514
    const/high16 v0, 0x41b00000    # 22.0f

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/ai/AutoViews;->dp(Landroid/view/View;F)F

    move-result v5

    .line 515
    invoke-virtual {p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getHeight()I

    move-result v0

    int-to-float v6, v0

    .line 517
    iget-object v7, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    array-length v8, v7

    move v3, v2

    move v0, v4

    :goto_16
    if-ge v3, v8, :cond_35

    aget-object v9, v7, v3

    .line 518
    if-eqz v9, :cond_32

    iget-object v10, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    if-eqz v10, :cond_32

    .line 519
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

    .line 517
    :cond_32
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    .line 522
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

    .line 544
    :goto_48
    return v0

    .line 526
    :cond_49
    add-float v3, v0, v5

    invoke-virtual {p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getWidth()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-lez v3, :cond_60

    .line 527
    invoke-virtual {p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v5

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float v1, v3, v1

    .line 529
    :cond_60
    invoke-virtual {p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v0, v1

    add-float/2addr v0, v5

    sub-float v0, v3, v0

    div-float/2addr v0, v11

    .line 530
    mul-float v3, v6, v1

    .line 531
    sub-float v1, v6, v3

    div-float v4, v1, v11

    move v1, v2

    .line 532
    :goto_71
    const/4 v6, 0x2

    if-ge v1, v6, :cond_a0

    .line 533
    iget-object v6, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    aget-object v6, v6, v1

    .line 534
    if-eqz v6, :cond_7e

    iget-object v7, v6, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    if-nez v7, :cond_81

    .line 532
    :cond_7e
    :goto_7e
    add-int/lit8 v1, v1, 0x1

    goto :goto_71

    .line 537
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

    .line 538
    if-ne v1, p1, :cond_9d

    .line 539
    add-float v1, v0, v6

    add-float v2, v4, v3

    invoke-virtual {p2, v0, v4, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 540
    const/4 v0, 0x1

    goto :goto_48

    .line 542
    :cond_9d
    add-float/2addr v6, v5

    add-float/2addr v0, v6

    goto :goto_7e

    :cond_a0
    move v0, v2

    .line 544
    goto :goto_48
.end method

.method public headTouch(Landroid/view/MotionEvent;)Z
    .registers 9

    .prologue
    const/4 v6, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 767
    iget-object v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    if-nez v2, :cond_13

    .line 768
    new-instance v2, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    new-instance v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Relook;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Relook;-><init>(Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;)V

    invoke-direct {v2, p0, v3}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;-><init>(Landroid/view/View;Lcom/isaigu/gymapp/bodytech/FigureLook$OnLook;)V

    iput-object v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    .line 770
    :cond_13
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 771
    if-nez v2, :cond_49

    move v2, v1

    .line 772
    :goto_1a
    if-ge v2, v6, :cond_47

    .line 773
    iget-object v3, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->headRect:Landroid/graphics/RectF;

    invoke-virtual {p0, v2, v3}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figRect(ILandroid/graphics/RectF;)Z

    move-result v3

    if-eqz v3, :cond_44

    iget-object v3, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->headRect:Landroid/graphics/RectF;

    .line 774
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-static {v3, v4, v5}, Lcom/isaigu/gymapp/bodytech/FigureLook;->onHead(Landroid/graphics/RectF;FF)Z

    move-result v3

    if-eqz v3, :cond_44

    .line 775
    iget-object v1, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    iget-object v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->headRect:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->down(Landroid/graphics/RectF;FF)V

    .line 789
    :goto_43
    return v0

    .line 772
    :cond_44
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_47
    move v0, v1

    .line 779
    goto :goto_43

    .line 781
    :cond_49
    iget-object v3, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->active()Z

    move-result v3

    if-nez v3, :cond_53

    move v0, v1

    .line 782
    goto :goto_43

    .line 784
    :cond_53
    if-ne v2, v6, :cond_63

    .line 785
    iget-object v1, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->move(FF)V

    goto :goto_43

    .line 787
    :cond_63
    iget-object v1, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->cancel()V

    goto :goto_43
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 22

    .prologue
    .line 852
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 853
    const/4 v4, 0x0

    .line 854
    const/4 v2, 0x0

    move v3, v2

    move v5, v4

    :goto_8
    const/16 v2, 0xb

    if-ge v3, v2, :cond_50

    .line 855
    move-object/from16 v0, p0

    invoke-direct {v0, v3, v6, v7}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->shownAt(IJ)D

    move-result-wide v8

    .line 856
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->shown:[D

    aget-wide v10, v2, v3

    cmpl-double v2, v8, v10

    if-eqz v2, :cond_2c

    .line 857
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->shown:[D

    aput-wide v8, v2, v3

    .line 858
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    .line 859
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowDirty:Z

    .line 861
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

    .line 854
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    move v5, v4

    goto :goto_8

    .line 861
    :cond_4e
    const/4 v2, 0x0

    goto :goto_47

    .line 863
    :cond_50
    const/4 v3, 0x0

    .line 864
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->active:[Z

    array-length v9, v8

    const/4 v2, 0x0

    move v4, v3

    :goto_58
    if-ge v2, v9, :cond_61

    aget-boolean v3, v8, v2

    .line 865
    or-int/2addr v3, v4

    .line 864
    add-int/lit8 v2, v2, 0x1

    move v4, v3

    goto :goto_58

    .line 867
    :cond_61
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    if-eqz v2, :cond_87

    .line 868
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    .line 869
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    array-length v9, v8

    const/4 v2, 0x0

    move v3, v2

    :goto_73
    if-ge v3, v9, :cond_87

    aget-object v10, v8, v3

    .line 870
    if-eqz v10, :cond_85

    iget-object v2, v10, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->over:Landroid/graphics/Bitmap;

    :goto_7b
    const/4 v11, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v10, v2, v11}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->repaint(Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;Landroid/graphics/Bitmap;Z)V

    .line 869
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_73

    .line 870
    :cond_85
    const/4 v2, 0x0

    goto :goto_7b

    .line 873
    :cond_87
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowDirty:Z

    if-eqz v2, :cond_af

    if-eqz v4, :cond_af

    .line 874
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowDirty:Z

    .line 875
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    array-length v9, v8

    const/4 v2, 0x0

    move v3, v2

    :goto_9b
    if-ge v3, v9, :cond_af

    aget-object v10, v8, v3

    .line 876
    if-eqz v10, :cond_ad

    iget-object v2, v10, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->glow:Landroid/graphics/Bitmap;

    :goto_a3
    const/4 v11, 0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v10, v2, v11}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->repaint(Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;Landroid/graphics/Bitmap;Z)V

    .line 875
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_9b

    .line 876
    :cond_ad
    const/4 v2, 0x0

    goto :goto_a3

    .line 882
    :cond_af
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->look:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_169

    const/4 v2, 0x1

    .line 883
    :goto_b7
    if-nez v2, :cond_bd

    sget-boolean v3, Lcom/isaigu/gymapp/widget/XemsUi;->dark:Z

    if-eqz v3, :cond_112

    :cond_bd
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getWidth()I

    move-result v3

    if-lez v3, :cond_112

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getHeight()I

    move-result v3

    if-lez v3, :cond_112

    .line 884
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->field:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_d9

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->fieldLook:I

    move-object/from16 v0, p0

    iget v8, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->look:I

    if-eq v3, v8, :cond_ed

    .line 885
    :cond_d9
    if-eqz v2, :cond_16c

    const/high16 v2, -0x10000000

    :goto_dd
    invoke-static {v2}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->softRect(I)Landroid/graphics/Bitmap;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->field:Landroid/graphics/Bitmap;

    .line 886
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->look:I

    move-object/from16 v0, p0

    iput v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->fieldLook:I

    .line 888
    :cond_ed
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->fieldDst:Landroid/graphics/RectF;

    const/4 v3, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getWidth()I

    move-result v9

    int-to-float v9, v9

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getHeight()I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v2, v3, v8, v9, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 889
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->field:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->fieldDst:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->fieldPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v8, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 892
    :cond_112
    const-wide/16 v2, 0x44c

    rem-long v2, v6, v2

    long-to-double v2, v2

    const-wide v6, 0x4091300000000000L    # 1100.0

    div-double/2addr v2, v6

    .line 893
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

    .line 894
    const/4 v2, 0x0

    :goto_14b
    const/4 v3, 0x2

    if-ge v2, v3, :cond_1ca

    .line 895
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    aget-object v3, v3, v2

    .line 896
    if-eqz v3, :cond_166

    iget-object v6, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_166

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v6}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figRect(ILandroid/graphics/RectF;)Z

    move-result v6

    if-nez v6, :cond_171

    .line 894
    :cond_166
    :goto_166
    add-int/lit8 v2, v2, 0x1

    goto :goto_14b

    .line 882
    :cond_169
    const/4 v2, 0x0

    goto/16 :goto_b7

    .line 885
    :cond_16c
    const v2, 0x604d86c8

    goto/16 :goto_dd

    .line 899
    :cond_171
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

    .line 900
    iget-object v6, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->src:Landroid/graphics/Rect;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v6, v7, v8, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 901
    iget-object v6, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->over:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_1b0

    .line 902
    iget-object v6, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->over:Landroid/graphics/Bitmap;

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->src:Landroid/graphics/Rect;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v6, v7, v8, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 904
    :cond_1b0
    if-eqz v4, :cond_166

    iget-object v6, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->glow:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_166

    .line 905
    iget-object v3, v3, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->glow:Landroid/graphics/Bitmap;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->src:Landroid/graphics/Rect;

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v3, v6, v7, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_166

    .line 908
    :cond_1ca
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    if-eqz v2, :cond_1d9

    .line 909
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->draw(Landroid/graphics/Canvas;)V

    .line 911
    :cond_1d9
    if-nez v4, :cond_1dd

    if-eqz v5, :cond_1e0

    .line 912
    :cond_1dd
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->postInvalidateOnAnimation()V

    .line 914
    :cond_1e0
    return-void
.end method

.method relook()V
    .registers 8

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 794
    invoke-virtual {p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/FigureLook;->get(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->look:I

    .line 795
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->sexKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4c

    move v3, v2

    .line 796
    :goto_15
    const/4 v0, 0x2

    if-ge v3, v0, :cond_4c

    .line 797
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

    .line 796
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_15

    :cond_4a
    move v0, v2

    .line 797
    goto :goto_40

    .line 801
    :cond_4c
    iput-boolean v1, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    .line 802
    iput-boolean v1, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowDirty:Z

    .line 803
    invoke-virtual {p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->invalidate()V

    .line 804
    return-void
.end method

.method public set(Lcom/isaigu/gymapp/ai/AiModel$Sex;[D[D[Z)V
    .registers 11

    .prologue
    .line 450
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->set(Lcom/isaigu/gymapp/ai/AiModel$Sex;[D[D[Z[Z)V

    .line 451
    return-void
.end method

.method public set(Lcom/isaigu/gymapp/ai/AiModel$Sex;[D[D[Z[Z)V
    .registers 22

    .prologue
    .line 459
    sget-object v2, Lcom/isaigu/gymapp/ai/AiModel$Sex;->FEMALE:Lcom/isaigu/gymapp/ai/AiModel$Sex;

    move-object/from16 v0, p1

    if-ne v0, v2, :cond_69

    const-string v2, "female"

    .line 460
    :goto_8
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/isaigu/gymapp/bodytech/FigureLook;->get(Landroid/content/Context;)I

    move-result v5

    .line 461
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->sexKey:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->look:I

    if-eq v5, v3, :cond_7a

    .line 462
    :cond_20
    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->sexKey:Ljava/lang/String;

    .line 463
    move-object/from16 v0, p0

    iput v5, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->look:I

    .line 464
    sget-object v3, Lcom/isaigu/gymapp/ai/AiModel$Sex;->FEMALE:Lcom/isaigu/gymapp/ai/AiModel$Sex;

    move-object/from16 v0, p1

    if-ne v0, v3, :cond_6c

    const/4 v3, 0x1

    :goto_2f
    move-object/from16 v0, p0

    iput-boolean v3, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->female:Z

    .line 465
    const/4 v3, 0x0

    move v4, v3

    :goto_35
    const/4 v3, 0x2

    if-ge v4, v3, :cond_70

    .line 466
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

    if-ne v5, v3, :cond_6e

    const/4 v3, 0x1

    :goto_5f
    invoke-static {v7, v8, v3}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->load(Landroid/content/Context;Ljava/lang/String;Z)Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    move-result-object v3

    aput-object v3, v6, v4

    .line 465
    add-int/lit8 v3, v4, 0x1

    move v4, v3

    goto :goto_35

    .line 459
    :cond_69
    const-string v2, "male"

    goto :goto_8

    .line 464
    :cond_6c
    const/4 v3, 0x0

    goto :goto_2f

    .line 466
    :cond_6e
    const/4 v3, 0x0

    goto :goto_5f

    .line 468
    :cond_70
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    .line 469
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowDirty:Z

    .line 471
    :cond_7a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 472
    const/4 v3, 0x0

    .line 473
    const/4 v2, 0x0

    move v9, v2

    move v12, v3

    :goto_82
    const/16 v2, 0xb

    if-ge v9, v2, :cond_19a

    .line 475
    if-eqz p2, :cond_17e

    move-object/from16 v0, p2

    array-length v2, v0

    if-ge v9, v2, :cond_17e

    aget-wide v2, p2, v9

    const-wide/high16 v4, 0x4054000000000000L    # 80.0

    mul-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-double v2, v2

    const-wide/high16 v4, 0x4054000000000000L    # 80.0

    div-double v4, v2, v4

    .line 476
    :goto_9b
    if-eqz p3, :cond_182

    move-object/from16 v0, p3

    array-length v2, v0

    if-ge v9, v2, :cond_182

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

    .line 477
    :goto_b6
    if-eqz p4, :cond_c1

    move-object/from16 v0, p4

    array-length v2, v0

    if-ge v9, v2, :cond_c1

    aget-boolean v2, p4, v9

    if-nez v2, :cond_c7

    :cond_c1
    const-wide/16 v2, 0x0

    cmpg-double v2, v4, v2

    if-gez v2, :cond_187

    :cond_c7
    const/4 v2, 0x1

    move v3, v2

    .line 478
    :goto_c9
    if-eqz p5, :cond_18b

    move-object/from16 v0, p5

    array-length v2, v0

    if-ge v9, v2, :cond_18b

    aget-boolean v2, p5, v9

    if-eqz v2, :cond_18b

    if-nez v3, :cond_18b

    const/4 v2, 0x1

    move v8, v2

    .line 479
    :goto_d8
    if-eqz v8, :cond_e8

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->active:[Z

    aget-boolean v2, v2, v9

    if-nez v2, :cond_e8

    .line 480
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->activeSince:[J

    aput-wide v6, v2, v9

    .line 482
    :cond_e8
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->active:[Z

    aget-boolean v2, v2, v9

    if-ne v8, v2, :cond_fa

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->live:[D

    aget-wide v14, v2, v9

    cmpl-double v2, v10, v14

    if-eqz v2, :cond_ff

    .line 483
    :cond_fa
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowDirty:Z

    .line 485
    :cond_ff
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->active:[Z

    aput-boolean v8, v2, v9

    .line 486
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->live:[D

    aput-wide v10, v2, v9

    .line 487
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->target:[D

    aput-wide v4, v2, v9

    .line 488
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->off:[Z

    aget-boolean v2, v2, v9

    if-eq v3, v2, :cond_124

    .line 489
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->off:[Z

    aput-boolean v3, v2, v9

    .line 490
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    .line 494
    :cond_124
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->first:Z

    if-nez v2, :cond_13b

    if-eqz v8, :cond_13b

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->activeSince:[J

    aget-wide v2, v2, v9

    sub-long v2, v6, v2

    const-wide/32 v10, 0xea60

    cmp-long v2, v2, v10

    if-ltz v2, :cond_18f

    :cond_13b
    const/4 v2, 0x1

    .line 495
    :goto_13c
    if-eqz v2, :cond_176

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->held:[D

    aget-wide v2, v2, v9

    cmpl-double v2, v4, v2

    if-eqz v2, :cond_176

    .line 496
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->from:[D

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->first:Z

    if-eqz v2, :cond_191

    move-wide v2, v4

    :goto_153
    aput-wide v2, v10, v9

    .line 497
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->held:[D

    aput-wide v4, v2, v9

    .line 498
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->fadeMs:[J

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->first:Z

    if-eqz v2, :cond_198

    const-wide/16 v2, 0x0

    :goto_167
    aput-wide v2, v4, v9

    .line 499
    if-eqz v8, :cond_171

    .line 500
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->activeSince:[J

    aput-wide v6, v2, v9

    .line 502
    :cond_171
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    .line 504
    :cond_176
    or-int v3, v12, v8

    .line 473
    add-int/lit8 v2, v9, 0x1

    move v9, v2

    move v12, v3

    goto/16 :goto_82

    .line 475
    :cond_17e
    const-wide/16 v4, 0x0

    goto/16 :goto_9b

    .line 476
    :cond_182
    const-wide/16 v2, 0x0

    move-wide v10, v2

    goto/16 :goto_b6

    .line 477
    :cond_187
    const/4 v2, 0x0

    move v3, v2

    goto/16 :goto_c9

    .line 478
    :cond_18b
    const/4 v2, 0x0

    move v8, v2

    goto/16 :goto_d8

    .line 494
    :cond_18f
    const/4 v2, 0x0

    goto :goto_13c

    .line 496
    :cond_191
    move-object/from16 v0, p0

    invoke-direct {v0, v9, v6, v7}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->shownAt(IJ)D

    move-result-wide v2

    goto :goto_153

    :cond_198
    move-wide v2, v6

    .line 498
    goto :goto_167

    .line 506
    :cond_19a
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->first:Z

    .line 507
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->dirty:Z

    if-nez v2, :cond_1ad

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->glowDirty:Z

    if-nez v2, :cond_1ad

    if-eqz v12, :cond_1b0

    .line 508
    :cond_1ad
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->invalidate()V

    .line 510
    :cond_1b0
    return-void
.end method

.method public zoneAt(FFF)I
    .registers 21

    .prologue
    .line 577
    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8}, Landroid/graphics/RectF;-><init>()V

    .line 578
    const/4 v1, 0x0

    move v7, v1

    :goto_7
    const/4 v1, 0x2

    if-ge v7, v1, :cond_ea

    .line 579
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->figs:[Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;

    aget-object v9, v1, v7

    .line 580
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

    .line 578
    :cond_2b
    add-int/lit8 v1, v7, 0x1

    move v7, v1

    goto :goto_7

    .line 583
    :cond_2f
    iget-object v1, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v1, v2

    .line 584
    mul-float v10, p3, v1

    .line 585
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

    .line 588
    iget v2, v8, Landroid/graphics/RectF;->left:F

    sub-float v2, p1, v2

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v11

    .line 589
    iget v2, v8, Landroid/graphics/RectF;->top:F

    sub-float v2, p2, v2

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v12

    .line 590
    iget-object v1, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->map:[B

    array-length v1, v1

    iget v2, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->mw:I

    div-int v13, v1, v2

    .line 591
    const/4 v2, -0x1

    .line 592
    const v1, 0x7f7fffff    # Float.MAX_VALUE

    .line 593
    const/4 v3, 0x1

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 594
    neg-int v3, v14

    move v6, v3

    :goto_85
    if-gt v6, v14, :cond_c9

    .line 595
    neg-int v4, v14

    move v5, v4

    move v3, v2

    :goto_8a
    if-gt v5, v14, :cond_c4

    .line 596
    add-int v2, v11, v5

    .line 597
    add-int v4, v12, v6

    .line 598
    if-ltz v2, :cond_9a

    if-ltz v4, :cond_9a

    iget v15, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->mw:I

    if-ge v2, v15, :cond_9a

    if-lt v4, v13, :cond_9e

    .line 595
    :cond_9a
    :goto_9a
    add-int/lit8 v2, v5, 0x2

    move v5, v2

    goto :goto_8a

    .line 601
    :cond_9e
    iget-object v15, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->map:[B

    iget v0, v9, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->mw:I

    move/from16 v16, v0

    mul-int v4, v4, v16

    add-int/2addr v2, v4

    aget-byte v2, v15, v2

    add-int/lit8 v4, v2, -0x1

    .line 602
    if-ltz v4, :cond_9a

    const/16 v2, 0xa

    if-ge v4, v2, :cond_9a

    .line 605
    mul-int v2, v5, v5

    mul-int v15, v6, v6

    add-int/2addr v2, v15

    int-to-float v2, v2

    .line 606
    cmpg-float v15, v2, v1

    if-gez v15, :cond_9a

    mul-float v15, v10, v10

    cmpg-float v15, v2, v15

    if-gtz v15, :cond_9a

    move v1, v2

    move v3, v4

    .line 608
    goto :goto_9a

    .line 594
    :cond_c4
    add-int/lit8 v4, v6, 0x2

    move v6, v4

    move v2, v3

    goto :goto_85

    .line 612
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

    .line 613
    :goto_dd
    if-ltz v1, :cond_e6

    const/16 v3, 0xa

    if-ge v1, v3, :cond_e6

    .line 620
    :goto_e3
    return v1

    .line 612
    :cond_e4
    const/4 v1, -0x1

    goto :goto_dd

    .line 616
    :cond_e6
    if-ltz v2, :cond_2b

    move v1, v2

    .line 617
    goto :goto_e3

    .line 620
    :cond_ea
    const/4 v1, -0x1

    goto :goto_e3
.end method
