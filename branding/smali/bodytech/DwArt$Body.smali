.class final Lcom/isaigu/gymapp/bodytech/DwArt$Body;
.super Landroid/view/View;
.source "DwArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Body"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;,
        Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;,
        Lcom/isaigu/gymapp/bodytech/DwArt$Body$Relook;,
        Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;
    }
.end annotation


# static fields
.field private static final CACHE:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;",
            ">;"
        }
    .end annotation
.end field

.field static final GAMUT_F:[I

.field static final GAMUT_M:[I

.field static final SHADE_0:F = 0.1f

.field static final SHADE_K:F = 1.12f

.field static final SHEEN_FROM:F = 0.62f

.field static final SHEEN_K:F = 0.55f


# instance fields
.field private final dst:Landroid/graphics/RectF;

.field private female:Z

.field private final figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

.field private final fs:[F

.field private final fx:[F

.field private final fy:[F

.field private final hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

.field private look:I

.field private final paint:Landroid/graphics/Paint;

.field private final pill:Landroid/graphics/Paint;

.field pills:Z

.field private final r:Landroid/graphics/RectF;

.field private sexKey:Ljava/lang/String;

.field private final sm:Landroid/graphics/Matrix;

.field private source:Lcom/isaigu/gymapp/bodytech/DwArt$Source;

.field private final st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

.field private tap:Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;

.field private final th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

.field private final txt:Landroid/graphics/Paint;

.field private final zd:Landroid/graphics/RectF;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/4 v1, 0x2

    .line 343
    new-array v0, v1, [I

    fill-array-data v0, :array_18

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->GAMUT_F:[I

    .line 344
    new-array v0, v1, [I

    fill-array-data v0, :array_20

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->GAMUT_M:[I

    .line 451
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->CACHE:Ljava/util/HashMap;

    return-void

    .line 343
    nop

    :array_18
    .array-data 4
        -0x3b8701
        -0xc42c
    .end array-data

    .line 344
    :array_20
    .array-data 4
        -0x826901
        -0xdd1c01
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V
    .registers 7

    .prologue
    const/4 v3, 0x2

    const/4 v2, 0x1

    .line 425
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 388
    new-array v0, v3, [Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    .line 389
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    invoke-direct {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    .line 390
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    .line 391
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    .line 392
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    .line 393
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    .line 394
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zd:Landroid/graphics/RectF;

    .line 395
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    .line 396
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sm:Landroid/graphics/Matrix;

    .line 397
    new-array v0, v3, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fx:[F

    new-array v0, v3, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fy:[F

    new-array v0, v3, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    .line 399
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    .line 401
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->look:I

    .line 402
    new-instance v0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Relook;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Relook;-><init>(Lcom/isaigu/gymapp/bodytech/DwArt$Body;)V

    invoke-direct {v0, p0, v1}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;-><init>(Landroid/view/View;Lcom/isaigu/gymapp/bodytech/FigureLook$OnLook;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    .line 405
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pills:Z

    .line 426
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    .line 427
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 428
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 429
    return-void
.end method

.method static alphaBitmap([BII)Landroid/graphics/Bitmap;
    .registers 11

    .prologue
    const/4 v2, 0x0

    .line 589
    mul-int v0, p1, p2

    new-array v1, v0, [I

    move v0, v2

    .line 590
    :goto_6
    array-length v3, v1

    if-ge v0, v3, :cond_18

    aget-byte v3, p0, v0

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x18

    const v4, 0xffffff

    or-int/2addr v3, v4

    aput v3, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 591
    :cond_18
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    move v3, p1

    move v4, v2

    move v5, v2

    move v6, p1

    move v7, p2

    .line 592
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 593
    return-object v0
.end method

.method private at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;
    .registers 10

    .prologue
    .line 584
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zd:Landroid/graphics/RectF;

    iget v1, p1, Landroid/graphics/RectF;->left:F

    iget v2, p3, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    iget v2, p1, Landroid/graphics/RectF;->top:F

    iget v3, p3, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    iget v3, p1, Landroid/graphics/RectF;->left:F

    iget v4, p3, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    mul-float/2addr v4, p2

    add-float/2addr v3, v4

    iget v4, p1, Landroid/graphics/RectF;->top:F

    iget v5, p3, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v5

    mul-float/2addr v5, p2

    add-float/2addr v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 585
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zd:Landroid/graphics/RectF;

    return-object v0
.end method

.method static blur([BIII)[B
    .registers 13

    .prologue
    const/4 v1, 0x0

    .line 598
    mul-int v0, p1, p2

    new-array v4, v0, [I

    move v3, v1

    .line 599
    :goto_6
    if-ge v3, p2, :cond_52

    .line 601
    mul-int v5, v3, p1

    .line 602
    neg-int v0, p3

    move v2, v1

    :goto_c
    if-gt v0, p3, :cond_21

    add-int/lit8 v6, p1, -0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    add-int/2addr v6, v5

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v2, v6

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_21
    move v0, v1

    .line 603
    :goto_22
    if-ge v0, p1, :cond_4e

    .line 604
    add-int v6, v5, v0

    mul-int/lit8 v7, p3, 0x2

    add-int/lit8 v7, v7, 0x1

    div-int v7, v2, v7

    aput v7, v4, v6

    .line 605
    sub-int v6, v0, p3

    add-int v7, v0, p3

    add-int/lit8 v7, v7, 0x1

    .line 606
    add-int/lit8 v8, p1, -0x1

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    add-int/2addr v7, v5

    aget-byte v7, p0, v7

    and-int/lit16 v7, v7, 0xff

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    add-int/2addr v6, v5

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    sub-int v6, v7, v6

    add-int/2addr v2, v6

    .line 603
    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 599
    :cond_4e
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_6

    .line 609
    :cond_52
    mul-int v0, p1, p2

    new-array v5, v0, [B

    move v3, v1

    .line 610
    :goto_57
    if-ge v3, p1, :cond_aa

    .line 612
    neg-int v0, p3

    move v2, v1

    :goto_5b
    if-gt v0, p3, :cond_6f

    add-int/lit8 v6, p2, -0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    mul-int/2addr v6, p1

    add-int/2addr v6, v3

    aget v6, v4, v6

    add-int/2addr v2, v6

    add-int/lit8 v0, v0, 0x1

    goto :goto_5b

    :cond_6f
    move v0, v1

    .line 613
    :goto_70
    if-ge v0, p2, :cond_a6

    .line 614
    mul-int/lit8 v6, p3, 0x2

    add-int/lit8 v6, v6, 0x1

    div-int v6, v2, v6

    .line 615
    mul-int v7, v0, p1

    add-int/2addr v7, v3

    const/16 v8, 0xff

    mul-int/lit8 v6, v6, 0x3

    div-int/lit8 v6, v6, 0x2

    invoke-static {v8, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-byte v6, v6

    aput-byte v6, v5, v7

    .line 616
    sub-int v6, v0, p3

    add-int v7, v0, p3

    add-int/lit8 v7, v7, 0x1

    .line 617
    add-int/lit8 v8, p2, -0x1

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    mul-int/2addr v7, p1

    add-int/2addr v7, v3

    aget v7, v4, v7

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    mul-int/2addr v6, p1

    add-int/2addr v6, v3

    aget v6, v4, v6

    sub-int v6, v7, v6

    add-int/2addr v2, v6

    .line 613
    add-int/lit8 v0, v0, 0x1

    goto :goto_70

    .line 610
    :cond_a6
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_57

    .line 620
    :cond_aa
    return-object v5
.end method

.method static declared-synchronized cached(Landroid/content/Context;Ljava/lang/String;Z)Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;
    .registers 8

    .prologue
    .line 454
    const-class v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    monitor-enter v2

    :try_start_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz p2, :cond_4d

    const-string v0, "/glass"

    :goto_10
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 455
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->CACHE:Ljava/util/HashMap;

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    .line 456
    if-eqz v0, :cond_26

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    if-nez v1, :cond_60

    .line 458
    :cond_26
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->CACHE:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 459
    :cond_30
    :goto_30
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_53

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz p2, :cond_50

    const-string v1, "/glass"

    :goto_40
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_30

    invoke-interface {v4}, Ljava/util/Iterator;->remove()V
    :try_end_49
    .catchall {:try_start_3 .. :try_end_49} :catchall_4a

    goto :goto_30

    .line 454
    :catchall_4a
    move-exception v0

    monitor-exit v2

    throw v0

    :cond_4d
    :try_start_4d
    const-string v0, "/classic"

    goto :goto_10

    .line 459
    :cond_50
    const-string v1, "/classic"

    goto :goto_40

    .line 460
    :cond_53
    invoke-static {p0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->load(Landroid/content/Context;Ljava/lang/String;Z)Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    move-result-object v0

    .line 461
    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_60

    sget-object v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->CACHE:Ljava/util/HashMap;

    invoke-virtual {v1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_60
    .catchall {:try_start_4d .. :try_end_60} :catchall_4a

    .line 463
    :cond_60
    monitor-exit v2

    return-object v0
.end method

.method static cut([BILandroid/graphics/Rect;)[B
    .registers 8

    .prologue
    .line 575
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v1, v0, [B

    .line 576
    const/4 v0, 0x0

    :goto_c
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-ge v0, v2, :cond_28

    .line 577
    iget v2, p2, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, v0

    mul-int/2addr v2, p1

    iget v3, p2, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v3

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v3

    mul-int/2addr v3, v0

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-static {p0, v2, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 576
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    .line 579
    :cond_28
    return-object v1
.end method

.method private static decode(Landroid/content/Context;Ljava/lang/String;Z)Landroid/graphics/Bitmap;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 624
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 626
    :try_start_8
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 627
    const/4 v2, 0x0

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 628
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v2, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 629
    iput-boolean p2, v0, Landroid/graphics/BitmapFactory$Options;->inPremultiplied:Z

    .line 630
    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1a
    .catchall {:try_start_8 .. :try_end_1a} :catchall_1f

    move-result-object v0

    .line 632
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 630
    return-object v0

    .line 632
    :catchall_1f
    move-exception v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 633
    throw v0
.end method

.method private drawPills(Landroid/graphics/Canvas;)V
    .registers 16

    .prologue
    .line 743
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v3, v0, Landroid/util/DisplayMetrics;->density:F

    .line 744
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    const/high16 v1, 0x41500000    # 13.0f

    mul-float/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 746
    const/4 v0, 0x3

    new-array v4, v0, [[I

    const/4 v0, 0x0

    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_18c

    aput-object v1, v4, v0

    const/4 v0, 0x1

    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_194

    aput-object v1, v4, v0

    const/4 v0, 0x2

    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_19c

    aput-object v1, v4, v0

    .line 747
    array-length v5, v4

    const/4 v0, 0x0

    move v2, v0

    :goto_33
    if-ge v2, v5, :cond_18a

    aget-object v0, v4, v2

    .line 748
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    const/4 v6, 0x0

    aget v6, v0, v6

    aget-object v1, v1, v6

    .line 749
    const/4 v6, 0x1

    aget v6, v0, v6

    .line 750
    if-eqz v1, :cond_49

    iget-object v7, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    aget-object v7, v7, v6

    if-nez v7, :cond_4d

    .line 747
    :cond_49
    :goto_49
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_33

    .line 751
    :cond_4d
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    aget-boolean v7, v7, v6

    if-nez v7, :cond_5d

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v7, v7, v6

    if-eqz v7, :cond_49

    .line 752
    :cond_5d
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fx:[F

    const/4 v8, 0x0

    aget v8, v0, v8

    aget v7, v7, v8

    iget-object v8, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->cx:[F

    aget v8, v8, v6

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    const/4 v10, 0x0

    aget v10, v0, v10

    aget v9, v9, v10

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    .line 753
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fy:[F

    const/4 v9, 0x0

    aget v9, v0, v9

    aget v8, v8, v9

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->cy:[F

    aget v1, v1, v6

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    const/4 v10, 0x0

    aget v0, v0, v10

    aget v0, v9, v0

    mul-float/2addr v0, v1

    add-float/2addr v8, v0

    .line 754
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v0, v0, v6

    if-eqz v0, :cond_13a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u2298 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v1, v1, v6

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 756
    :goto_a4
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 757
    const/high16 v9, 0x41d00000    # 26.0f

    mul-float/2addr v9, v3

    const/high16 v10, 0x41b00000    # 22.0f

    mul-float/2addr v10, v3

    add-float/2addr v1, v10

    .line 758
    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    const/high16 v11, 0x40000000    # 2.0f

    div-float v11, v1, v11

    sub-float v11, v7, v11

    const/high16 v12, 0x40000000    # 2.0f

    div-float v12, v9, v12

    sub-float v12, v8, v12

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v1, v13

    add-float/2addr v1, v7

    const/high16 v13, 0x40000000    # 2.0f

    div-float v13, v9, v13

    add-float/2addr v13, v8

    invoke-virtual {v10, v11, v12, v1, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 759
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 760
    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v1, :cond_171

    const v1, -0x33f9edd7    # -3.5145892E7f

    :goto_dd
    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 761
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v9, v10

    const/high16 v11, 0x40000000    # 2.0f

    div-float v11, v9, v11

    iget-object v12, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v10, v11, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 762
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 763
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    const v10, 0x3f99999a    # 1.2f

    mul-float/2addr v10, v3

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 764
    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v1, v1, v6

    if-eqz v1, :cond_176

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    :goto_10d
    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 765
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v9, v10

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v9, v11

    iget-object v11, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v10, v9, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 766
    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v1, v1, v6

    if-eqz v1, :cond_185

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    :goto_12c
    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 767
    const/high16 v1, 0x40900000    # 4.5f

    mul-float/2addr v1, v3

    add-float/2addr v1, v8

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v7, v1, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_49

    .line 755
    :cond_13a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->level:[I

    aget v0, v0, v6

    if-ltz v0, :cond_16b

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v1, v1, v6

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->level:[I

    aget v1, v1, v6

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_a4

    :cond_16b
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v0, v0, v6

    goto/16 :goto_a4

    .line 760
    :cond_171
    const v1, -0x19000001

    goto/16 :goto_dd

    .line 764
    :cond_176
    iget-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v1, v11}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneColor(ZF)I

    move-result v1

    const/16 v11, 0xcc

    invoke-static {v1, v11}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v1

    goto :goto_10d

    .line 766
    :cond_185
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_12c

    .line 769
    :cond_18a
    return-void

    .line 746
    nop

    :array_18c
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_194
    .array-data 4
        0x1
        0x1
    .end array-data

    :array_19c
    .array-data 4
        0x0
        0x2
    .end array-data
.end method

.method private flow(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/RectF;IJF)V
    .registers 23

    .prologue
    .line 722
    const/4 v2, 0x0

    move-object/from16 v0, p3

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;)I

    move-result v10

    .line 723
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 724
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 725
    const/4 v2, 0x0

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 726
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->height()F

    move-result v2

    const v3, 0x3de147ae    # 0.11f

    mul-float v6, v2, v3

    .line 727
    new-instance v2, Landroid/graphics/LinearGradient;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x3

    new-array v7, v7, [I

    const/4 v8, 0x0

    const v9, 0xffffff

    aput v9, v7, v8

    const/4 v8, 0x1

    const/4 v9, -0x1

    const v11, 0x3f0ccccd    # 0.55f

    .line 728
    move/from16 v0, p5

    invoke-static {v0, v9, v11}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v9

    const/high16 v11, 0x428c0000    # 70.0f

    const/high16 v12, 0x43160000    # 150.0f

    mul-float v12, v12, p8

    add-float/2addr v11, v12

    float-to-int v11, v11

    invoke-static {v9, v11}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v9

    aput v9, v7, v8

    const/4 v8, 0x2

    const v9, 0xffffff

    aput v9, v7, v8

    const/4 v8, 0x3

    new-array v8, v8, [F

    fill-array-data v8, :array_b2

    sget-object v9, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 730
    const-wide/32 v4, 0x186a0

    rem-long v4, p6, v4

    long-to-float v3, v4

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v3, v4

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->speed:F

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    rem-float/2addr v3, v4

    .line 731
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sm:Landroid/graphics/Matrix;

    invoke-virtual {v4}, Landroid/graphics/Matrix;->reset()V

    .line 732
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sm:Landroid/graphics/Matrix;

    const/4 v5, 0x0

    move-object/from16 v0, p4

    iget v7, v0, Landroid/graphics/RectF;->top:F

    mul-float/2addr v3, v6

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v3, v6

    sub-float v3, v7, v3

    invoke-virtual {v4, v5, v3}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 733
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sm:Landroid/graphics/Matrix;

    invoke-virtual {v2, v3}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 734
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 735
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/PorterDuffXfermode;

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, v4}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 736
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p3

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 737
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 738
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 739
    invoke-virtual {p1, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 740
    return-void

    .line 728
    :array_b2
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static light(Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;I[BI)V
    .registers 21

    .prologue
    .line 545
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v9, v1, p1

    .line 546
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    move/from16 v0, p3

    if-eq v1, v0, :cond_13

    .line 568
    :goto_12
    return-void

    .line 547
    :cond_13
    invoke-virtual {v9}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v8

    .line 548
    mul-int v1, v4, v8

    new-array v2, v1, [I

    .line 549
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    iget v5, v9, Landroid/graphics/Rect;->left:I

    iget v6, v9, Landroid/graphics/Rect;->top:I

    move v7, v4

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 550
    mul-int v1, v4, v8

    new-array v7, v1, [I

    .line 551
    mul-int v1, v4, v8

    new-array v10, v1, [I

    .line 552
    const/4 v1, 0x0

    move v3, v1

    :goto_36
    if-ge v3, v8, :cond_ac

    .line 553
    const/4 v1, 0x0

    :goto_39
    if-ge v1, v4, :cond_a8

    .line 554
    mul-int v5, v3, v4

    add-int/2addr v5, v1

    .line 555
    iget v6, v9, Landroid/graphics/Rect;->top:I

    add-int/2addr v6, v3

    mul-int v6, v6, p3

    iget v11, v9, Landroid/graphics/Rect;->left:I

    add-int/2addr v6, v11

    add-int/2addr v6, v1

    aget-byte v6, p2, v6

    and-int/lit16 v6, v6, 0xff

    .line 556
    aget v11, v2, v5

    .line 557
    shr-int/lit8 v12, v11, 0x10

    and-int/lit16 v12, v12, 0xff

    shr-int/lit8 v13, v11, 0x8

    and-int/lit16 v13, v13, 0xff

    and-int/lit16 v11, v11, 0xff

    invoke-static {v13, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    invoke-static {v12, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    int-to-float v11, v11

    const/high16 v12, 0x437f0000    # 255.0f

    div-float/2addr v11, v12

    .line 558
    const/high16 v12, 0x437f0000    # 255.0f

    const/4 v13, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    const v15, 0x3dcccccd    # 0.1f

    const v16, 0x3f8f5c29    # 1.12f

    mul-float v16, v16, v11

    add-float v15, v15, v16

    invoke-static {v14, v15}, Ljava/lang/Math;->min(FF)F

    move-result v14

    invoke-static {v13, v14}, Ljava/lang/Math;->max(FF)F

    move-result v13

    mul-float/2addr v12, v13

    float-to-int v12, v12

    .line 559
    const/4 v13, 0x0

    const v14, 0x3f1eb852    # 0.62f

    sub-float/2addr v11, v14

    invoke-static {v13, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    const v13, 0x3f0ccccd    # 0.55f

    mul-float/2addr v11, v13

    .line 560
    shl-int/lit8 v13, v6, 0x18

    shl-int/lit8 v14, v12, 0x10

    or-int/2addr v13, v14

    shl-int/lit8 v14, v12, 0x8

    or-int/2addr v13, v14

    or-int/2addr v12, v13

    aput v12, v7, v5

    .line 561
    int-to-float v6, v6

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v12, v11}, Ljava/lang/Math;->min(FF)F

    move-result v11

    mul-float/2addr v6, v11

    float-to-int v6, v6

    shl-int/lit8 v6, v6, 0x18

    const v11, 0xffffff

    or-int/2addr v6, v11

    aput v6, v10, v5

    .line 553
    add-int/lit8 v1, v1, 0x1

    goto :goto_39

    .line 552
    :cond_a8
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_36

    .line 564
    :cond_ac
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shade:[Landroid/graphics/Bitmap;

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v8, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v1, p1

    .line 565
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shade:[Landroid/graphics/Bitmap;

    aget-object v1, v1, p1

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v7

    move v7, v4

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 566
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheen:[Landroid/graphics/Bitmap;

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v8, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v1, p1

    .line 567
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheen:[Landroid/graphics/Bitmap;

    aget-object v1, v1, p1

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v10

    move v7, v4

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    goto/16 :goto_12
.end method

.method static load(Landroid/content/Context;Ljava/lang/String;Z)Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;
    .registers 25

    .prologue
    .line 476
    new-instance v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    invoke-direct {v10}, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;-><init>()V

    .line 478
    :try_start_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "xems/deepwave/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz p2, :cond_55

    const-string v2, "-art.webp"

    :goto_1a
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->decode(Landroid/content/Context;Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    .line 479
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "xems/deepwave/"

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

    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->decode(Landroid/content/Context;Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 480
    iget-object v3, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_53

    if-nez v2, :cond_58

    :cond_53
    move-object v2, v10

    .line 532
    :goto_54
    return-object v2

    .line 478
    :cond_55
    const-string v2, "-classic.webp"

    goto :goto_1a

    .line 481
    :cond_58
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 482
    mul-int v3, v5, v9

    new-array v3, v3, [I

    .line 483
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 484
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 485
    iput v5, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mw:I

    .line 486
    iput v9, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mh:I

    .line 487
    mul-int v2, v5, v9

    new-array v2, v2, [B

    iput-object v2, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->map:[B

    .line 488
    const/4 v2, 0x3

    new-array v4, v2, [[B

    .line 489
    const/4 v2, 0x3

    new-array v6, v2, [D

    const/4 v2, 0x3

    new-array v7, v2, [D

    .line 490
    const/4 v2, 0x3

    new-array v8, v2, [I

    .line 491
    const/4 v2, 0x3

    new-array v11, v2, [I

    const/4 v2, 0x3

    new-array v12, v2, [I

    const/4 v2, 0x3

    new-array v13, v2, [I

    const/4 v2, 0x3

    new-array v14, v2, [I

    .line 492
    const v2, 0x7fffffff

    invoke-static {v11, v2}, Ljava/util/Arrays;->fill([II)V

    .line 493
    const v2, 0x7fffffff

    invoke-static {v12, v2}, Ljava/util/Arrays;->fill([II)V

    .line 494
    const/4 v2, -0x1

    invoke-static {v13, v2}, Ljava/util/Arrays;->fill([II)V

    .line 495
    const/4 v2, -0x1

    invoke-static {v14, v2}, Ljava/util/Arrays;->fill([II)V

    .line 496
    const/4 v2, 0x0

    :goto_a5
    array-length v15, v3

    if-ge v2, v15, :cond_139

    .line 497
    aget v15, v3, v2

    .line 498
    and-int/lit16 v0, v15, 0xff

    move/from16 v16, v0

    .line 499
    const/16 v17, 0x8

    move/from16 v0, v16

    move/from16 v1, v17

    if-gt v0, v1, :cond_b9

    .line 496
    :cond_b6
    :goto_b6
    add-int/lit8 v2, v2, 0x1

    goto :goto_a5

    .line 500
    :cond_b9
    shr-int/lit8 v15, v15, 0x10

    and-int/lit16 v15, v15, 0xff

    invoke-static {v15}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneOfIdx(I)I

    move-result v15

    .line 501
    if-ltz v15, :cond_b6

    .line 502
    aget-object v17, v4, v15

    if-nez v17, :cond_d1

    mul-int v17, v5, v9

    move/from16 v0, v17

    new-array v0, v0, [B

    move-object/from16 v17, v0

    aput-object v17, v4, v15

    .line 503
    :cond_d1
    aget-object v17, v4, v15

    move/from16 v0, v16

    int-to-byte v0, v0

    move/from16 v16, v0

    aput-byte v16, v17, v2

    .line 504
    iget-object v0, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->map:[B

    move-object/from16 v16, v0

    add-int/lit8 v17, v15, 0x1

    move/from16 v0, v17

    int-to-byte v0, v0

    move/from16 v17, v0

    aput-byte v17, v16, v2

    .line 505
    rem-int v16, v2, v5

    div-int v17, v2, v5

    .line 506
    aget-wide v18, v6, v15

    move/from16 v0, v16

    int-to-double v0, v0

    move-wide/from16 v20, v0

    add-double v18, v18, v20

    aput-wide v18, v6, v15

    .line 507
    aget-wide v18, v7, v15

    move/from16 v0, v17

    int-to-double v0, v0

    move-wide/from16 v20, v0

    add-double v18, v18, v20

    aput-wide v18, v7, v15

    .line 508
    aget v18, v8, v15

    add-int/lit8 v18, v18, 0x1

    aput v18, v8, v15

    .line 509
    aget v18, v11, v15

    move/from16 v0, v16

    move/from16 v1, v18

    if-ge v0, v1, :cond_111

    aput v16, v11, v15

    .line 510
    :cond_111
    aget v18, v13, v15

    move/from16 v0, v16

    move/from16 v1, v18

    if-le v0, v1, :cond_11b

    aput v16, v13, v15

    .line 511
    :cond_11b
    aget v16, v12, v15

    move/from16 v0, v17

    move/from16 v1, v16

    if-ge v0, v1, :cond_125

    aput v17, v12, v15

    .line 512
    :cond_125
    aget v16, v14, v15

    move/from16 v0, v17

    move/from16 v1, v16

    if-le v0, v1, :cond_b6

    aput v17, v14, v15
    :try_end_12f
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_12f} :catch_130

    goto :goto_b6

    .line 529
    :catch_130
    move-exception v2

    .line 530
    const-string v3, "DwArt.body"

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_136
    move-object v2, v10

    .line 532
    goto/16 :goto_54

    .line 514
    :cond_139
    const/4 v2, 0x0

    :goto_13a
    const/4 v3, 0x3

    if-ge v2, v3, :cond_136

    .line 515
    :try_start_13d
    aget-object v3, v4, v2

    if-eqz v3, :cond_147

    aget v3, v8, v2

    const/16 v15, 0x32

    if-ge v3, v15, :cond_14a

    .line 514
    :cond_147
    :goto_147
    add-int/lit8 v2, v2, 0x1

    goto :goto_13a

    .line 516
    :cond_14a
    iget-object v3, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->cx:[F

    aget-wide v16, v6, v2

    aget v15, v8, v2

    int-to-double v0, v15

    move-wide/from16 v18, v0

    div-double v16, v16, v18

    move-wide/from16 v0, v16

    double-to-float v15, v0

    aput v15, v3, v2

    .line 517
    iget-object v3, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->cy:[F

    aget-wide v16, v7, v2

    aget v15, v8, v2

    int-to-double v0, v15

    move-wide/from16 v18, v0

    div-double v16, v16, v18

    move-wide/from16 v0, v16

    double-to-float v15, v0

    aput v15, v3, v2

    .line 518
    const/4 v3, 0x4

    div-int/lit8 v15, v5, 0x3c

    invoke-static {v3, v15}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 519
    new-instance v15, Landroid/graphics/Rect;

    aget v16, v11, v2

    aget v17, v12, v2

    aget v18, v13, v2

    add-int/lit8 v18, v18, 0x1

    aget v19, v14, v2

    add-int/lit8 v19, v19, 0x1

    invoke-direct/range {v15 .. v19}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 520
    new-instance v16, Landroid/graphics/Rect;

    const/16 v17, 0x0

    iget v0, v15, Landroid/graphics/Rect;->left:I

    move/from16 v18, v0

    mul-int/lit8 v19, v3, 0x2

    sub-int v18, v18, v19

    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->max(II)I

    move-result v17

    const/16 v18, 0x0

    iget v0, v15, Landroid/graphics/Rect;->top:I

    move/from16 v19, v0

    mul-int/lit8 v20, v3, 0x2

    sub-int v19, v19, v20

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->max(II)I

    move-result v18

    iget v0, v15, Landroid/graphics/Rect;->right:I

    move/from16 v19, v0

    mul-int/lit8 v20, v3, 0x2

    add-int v19, v19, v20

    .line 521
    move/from16 v0, v19

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v19

    iget v0, v15, Landroid/graphics/Rect;->bottom:I

    move/from16 v20, v0

    mul-int/lit8 v21, v3, 0x2

    add-int v20, v20, v21

    move/from16 v0, v20

    invoke-static {v9, v0}, Ljava/lang/Math;->min(II)I

    move-result v20

    invoke-direct/range {v16 .. v20}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 522
    iget-object v0, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    move-object/from16 v17, v0

    aput-object v15, v17, v2

    .line 523
    iget-object v0, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->gbox:[Landroid/graphics/Rect;

    move-object/from16 v17, v0

    aput-object v16, v17, v2

    .line 524
    iget-object v0, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    move-object/from16 v17, v0

    aget-object v18, v4, v2

    move-object/from16 v0, v18

    invoke-static {v0, v5, v15}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->cut([BILandroid/graphics/Rect;)[B

    move-result-object v18

    invoke-virtual {v15}, Landroid/graphics/Rect;->width()I

    move-result v19

    invoke-virtual {v15}, Landroid/graphics/Rect;->height()I

    move-result v15

    move-object/from16 v0, v18

    move/from16 v1, v19

    invoke-static {v0, v1, v15}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->alphaBitmap([BII)Landroid/graphics/Bitmap;

    move-result-object v15

    aput-object v15, v17, v2

    .line 525
    aget-object v15, v4, v2

    move-object/from16 v0, v16

    invoke-static {v15, v5, v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->cut([BILandroid/graphics/Rect;)[B

    move-result-object v15

    .line 526
    iget-object v0, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->glow:[Landroid/graphics/Bitmap;

    move-object/from16 v17, v0

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Rect;->width()I

    move-result v18

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Rect;->height()I

    move-result v19

    move/from16 v0, v18

    move/from16 v1, v19

    invoke-static {v15, v0, v1, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->blur([BIII)[B

    move-result-object v3

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Rect;->width()I

    move-result v15

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Rect;->height()I

    move-result v16

    move/from16 v0, v16

    invoke-static {v3, v15, v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->alphaBitmap([BII)Landroid/graphics/Bitmap;

    move-result-object v3

    aput-object v3, v17, v2

    .line 527
    if-eqz p2, :cond_147

    aget-object v3, v4, v2

    invoke-static {v10, v2, v3, v5}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->light(Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;I[BI)V
    :try_end_21c
    .catch Ljava/lang/Throwable; {:try_start_13d .. :try_end_21c} :catch_130

    goto/16 :goto_147
.end method

.method private tint(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/PorterDuff$Mode;)V
    .registers 11

    .prologue
    const/4 v4, 0x0

    .line 710
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 711
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/high16 v2, -0x1000000

    or-int/2addr v2, p4

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 712
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    ushr-int/lit8 v1, p4, 0x18

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 713
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    invoke-direct {v1, p5}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 714
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v4, p3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 715
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 716
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 717
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 718
    return-void
.end method

.method static zoneColor(ZF)I
    .registers 8

    .prologue
    .line 348
    if-eqz p0, :cond_22

    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->GAMUT_F:[I

    .line 349
    :goto_4
    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    aget v0, v0, v2

    const v2, 0x3eb33333    # 0.35f

    const v3, 0x3f266666    # 0.65f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, p1}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-static {v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v0

    return v0

    .line 348
    :cond_22
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->GAMUT_M:[I

    goto :goto_4
.end method

.method static zoneOfIdx(I)I
    .registers 3

    .prologue
    const/4 v0, 0x2

    .line 537
    if-ne p0, v0, :cond_5

    const/4 v0, 0x0

    .line 540
    :cond_4
    :goto_4
    return v0

    .line 538
    :cond_5
    const/16 v1, 0x9

    if-ne p0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_4

    .line 539
    :cond_b
    const/4 v1, 0x3

    if-eq p0, v1, :cond_4

    const/16 v1, 0xa

    if-eq p0, v1, :cond_4

    .line 540
    const/4 v0, -0x1

    goto :goto_4
.end method


# virtual methods
.method figRect(ILandroid/graphics/RectF;)Z
    .registers 9

    .prologue
    .line 794
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    aget-object v0, v0, p1

    .line 795
    if-eqz v0, :cond_13

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_13

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    aget v1, v1, p1

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_15

    :cond_13
    const/4 v0, 0x0

    .line 797
    :goto_14
    return v0

    .line 796
    :cond_15
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fx:[F

    aget v1, v1, p1

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fy:[F

    aget v2, v2, p1

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fx:[F

    aget v3, v3, p1

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    aget v5, v5, p1

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fy:[F

    aget v4, v4, p1

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    aget v5, v5, p1

    mul-float/2addr v0, v5

    add-float/2addr v0, v4

    invoke-virtual {p2, v1, v2, v3, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 797
    const/4 v0, 0x1

    goto :goto_14
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 22

    .prologue
    .line 638
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    if-nez v2, :cond_3e

    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 640
    :cond_f
    :goto_f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 641
    const/4 v2, 0x0

    :goto_14
    const/4 v3, 0x3

    if-ge v2, v3, :cond_50

    .line 642
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    const/4 v4, 0x0

    aput-boolean v4, v3, v2

    .line 643
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    const/4 v4, 0x0

    aput-boolean v4, v3, v2

    .line 644
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    const/4 v4, 0x0

    aput v4, v3, v2

    .line 645
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->level:[I

    const/4 v4, -0x1

    aput v4, v3, v2

    .line 641
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 639
    :cond_3e
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->look:I

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/isaigu/gymapp/bodytech/FigureLook;->get(Landroid/content/Context;)I

    move-result v3

    if-eq v2, v3, :cond_f

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->relook()V

    goto :goto_f

    .line 647
    :cond_50
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->flow:Z

    .line 648
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->source:Lcom/isaigu/gymapp/bodytech/DwArt$Source;

    if-eqz v2, :cond_68

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->source:Lcom/isaigu/gymapp/bodytech/DwArt$Source;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    invoke-interface {v2, v3, v8, v9}, Lcom/isaigu/gymapp/bodytech/DwArt$Source;->fill(Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;J)V

    .line 649
    :cond_68
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getWidth()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getHeight()I

    move-result v14

    .line 650
    int-to-float v3, v2

    const v4, 0x3ca3d70a    # 0.02f

    mul-float v15, v3, v4

    .line 651
    int-to-float v2, v2

    sub-float/2addr v2, v15

    const/high16 v3, 0x40000000    # 2.0f

    div-float v16, v2, v3

    .line 652
    const/4 v11, 0x0

    .line 653
    const/4 v2, 0x0

    move v13, v2

    :goto_7f
    const/4 v2, 0x2

    if-ge v13, v2, :cond_27a

    .line 654
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    aget-object v17, v2, v13

    .line 655
    if-eqz v17, :cond_90

    move-object/from16 v0, v17

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    if-nez v2, :cond_94

    .line 653
    :cond_90
    add-int/lit8 v2, v13, 0x1

    move v13, v2

    goto :goto_7f

    .line 656
    :cond_94
    move-object/from16 v0, v17

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v16, v2

    int-to-float v3, v14

    move-object/from16 v0, v17

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v18

    .line 657
    move-object/from16 v0, v17

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v18

    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v18

    .line 658
    int-to-float v4, v13

    add-float v5, v16, v15

    mul-float/2addr v4, v5

    sub-float v5, v16, v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 659
    int-to-float v5, v14

    sub-float/2addr v5, v3

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    .line 660
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fx:[F

    aput v4, v6, v13

    .line 661
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fy:[F

    aput v5, v6, v13

    .line 662
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    aput v18, v6, v13

    .line 663
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    add-float/2addr v2, v4

    add-float/2addr v3, v5

    invoke-virtual {v6, v4, v5, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 664
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 665
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 666
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 667
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 668
    move-object/from16 v0, v17

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 669
    const/4 v2, 0x0

    move v12, v2

    :goto_123
    const/4 v2, 0x3

    if-ge v12, v2, :cond_90

    .line 670
    move-object/from16 v0, v17

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v12

    if-nez v2, :cond_134

    move v2, v11

    .line 669
    :goto_12f
    add-int/lit8 v3, v12, 0x1

    move v12, v3

    move v11, v2

    goto :goto_123

    .line 671
    :cond_134
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v2, v2, v12

    if-eqz v2, :cond_173

    .line 672
    move-object/from16 v0, v17

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    aget-object v4, v2, v12

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v3, v3, v12

    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-direct {v0, v2, v1, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;

    move-result-object v5

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v2, :cond_171

    const/high16 v2, -0x1000000

    :goto_160
    const/16 v3, 0x70

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tint(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/PorterDuff$Mode;)V

    move v2, v11

    .line 673
    goto :goto_12f

    .line 672
    :cond_171
    const/4 v2, -0x1

    goto :goto_160

    .line 675
    :cond_173
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    aget-boolean v2, v2, v12

    if-nez v2, :cond_17f

    move v2, v11

    goto :goto_12f

    .line 676
    :cond_17f
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    aget v10, v2, v12

    .line 677
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    invoke-static {v2, v10}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneColor(ZF)I

    move-result v19

    .line 680
    const/high16 v2, 0x437f0000    # 255.0f

    const v3, 0x3f1eb852    # 0.62f

    const v4, 0x3eb851ec    # 0.36f

    mul-float/2addr v4, v10

    add-float/2addr v3, v4

    mul-float/2addr v2, v3

    float-to-int v2, v2

    .line 681
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, v17

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v4, v4, v12

    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-direct {v0, v3, v1, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;

    move-result-object v5

    .line 682
    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shade:[Landroid/graphics/Bitmap;

    aget-object v3, v3, v12

    if-eqz v3, :cond_25d

    .line 683
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/high16 v6, -0x1000000

    or-int v6, v6, v19

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v6, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 684
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 685
    move-object/from16 v0, v17

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shade:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v12

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 686
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 687
    move-object/from16 v0, v17

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheen:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v12

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 688
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 694
    :goto_1ff
    move-object/from16 v0, v17

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->glow:[Landroid/graphics/Bitmap;

    aget-object v4, v2, v12

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->gbox:[Landroid/graphics/Rect;

    aget-object v3, v3, v12

    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-direct {v0, v2, v1, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;

    move-result-object v5

    const/high16 v2, 0x41f00000    # 30.0f

    const/high16 v3, 0x42dc0000    # 110.0f

    mul-float/2addr v3, v10

    add-float/2addr v2, v3

    float-to-int v2, v2

    move/from16 v0, v19

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SCREEN:Landroid/graphics/PorterDuff$Mode;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tint(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/PorterDuff$Mode;)V

    .line 696
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->flow:Z

    if-eqz v2, :cond_2b5

    .line 697
    move-object/from16 v0, v17

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    aget-object v4, v2, v12

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v3, v3, v12

    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-direct {v0, v2, v1, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;

    move-result-object v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v7, v19

    invoke-direct/range {v2 .. v10}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->flow(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/RectF;IJF)V

    .line 698
    const/4 v2, 0x1

    goto/16 :goto_12f

    .line 691
    :cond_25d
    move-object/from16 v0, v17

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    aget-object v4, v2, v12

    const/high16 v2, 0x42b40000    # 90.0f

    const/high16 v3, 0x430c0000    # 140.0f

    mul-float/2addr v3, v10

    add-float/2addr v2, v3

    float-to-int v2, v2

    move/from16 v0, v19

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SCREEN:Landroid/graphics/PorterDuff$Mode;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tint(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_1ff

    .line 702
    :cond_27a
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 703
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 704
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pills:Z

    if-eqz v2, :cond_293

    invoke-direct/range {p0 .. p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->drawPills(Landroid/graphics/Canvas;)V

    .line 705
    :cond_293
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->draw(Landroid/graphics/Canvas;)V

    .line 706
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->source:Lcom/isaigu/gymapp/bodytech/DwArt$Source;

    if-eqz v2, :cond_2b1

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->isShown()Z

    move-result v2

    if-eqz v2, :cond_2b1

    if-eqz v11, :cond_2b2

    const-wide/16 v2, 0x28

    :goto_2ac
    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->postInvalidateDelayed(J)V

    .line 707
    :cond_2b1
    return-void

    .line 706
    :cond_2b2
    const-wide/16 v2, 0x78

    goto :goto_2ac

    :cond_2b5
    move v2, v11

    goto/16 :goto_12f
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9

    .prologue
    const/4 v6, 0x2

    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 802
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 803
    if-nez v2, :cond_3d

    move v2, v1

    .line 805
    :goto_a
    if-ge v2, v6, :cond_37

    .line 806
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    invoke-virtual {p0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figRect(ILandroid/graphics/RectF;)Z

    move-result v3

    if-eqz v3, :cond_34

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-static {v3, v4, v5}, Lcom/isaigu/gymapp/bodytech/FigureLook;->onHead(Landroid/graphics/RectF;FF)Z

    move-result v3

    if-eqz v3, :cond_34

    .line 807
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->down(Landroid/graphics/RectF;FF)V

    .line 834
    :cond_33
    :goto_33
    return v0

    .line 805
    :cond_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 811
    :cond_37
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tap:Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;

    if-nez v2, :cond_33

    move v0, v1

    goto :goto_33

    .line 813
    :cond_3d
    if-ne v2, v6, :cond_4d

    .line 814
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->move(FF)V

    goto :goto_33

    .line 817
    :cond_4d
    const/4 v3, 0x3

    if-ne v2, v3, :cond_56

    .line 818
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->cancel()V

    goto :goto_33

    .line 821
    :cond_56
    if-ne v2, v0, :cond_66

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->active()Z

    move-result v3

    if-eqz v3, :cond_66

    .line 822
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->cancel()V

    goto :goto_33

    .line 825
    :cond_66
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tap:Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;

    if-nez v3, :cond_6c

    move v0, v1

    goto :goto_33

    .line 826
    :cond_6c
    if-ne v2, v0, :cond_33

    .line 827
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneAt(FF)I

    move-result v1

    .line 828
    if-ltz v1, :cond_33

    .line 829
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->performClick()Z

    .line 830
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tap:Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;

    invoke-interface {v2, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;->onZone(I)V

    goto :goto_33
.end method

.method public performClick()Z
    .registers 2

    .prologue
    .line 839
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method relook()V
    .registers 3

    .prologue
    .line 445
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    .line 446
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sexKey:Ljava/lang/String;

    .line 447
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 448
    return-void
.end method

.method setOnZone(Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;)V
    .registers 2

    .prologue
    .line 472
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tap:Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;

    .line 473
    return-void
.end method

.method setSex(Z)V
    .registers 10

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 432
    if-eqz p1, :cond_1b

    const-string v0, "female"

    .line 433
    :goto_6
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/FigureLook;->get(Landroid/content/Context;)I

    move-result v4

    .line 434
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sexKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->look:I

    if-ne v4, v1, :cond_1e

    .line 441
    :goto_1a
    return-void

    .line 432
    :cond_1b
    const-string v0, "male"

    goto :goto_6

    .line 435
    :cond_1e
    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sexKey:Ljava/lang/String;

    .line 436
    iput v4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->look:I

    .line 437
    iput-boolean p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    .line 438
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getContext()Landroid/content/Context;

    move-result-object v6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, "_front"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    if-ne v4, v2, :cond_6c

    move v1, v2

    :goto_40
    invoke-static {v6, v7, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->cached(Landroid/content/Context;Ljava/lang/String;Z)Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    move-result-object v1

    aput-object v1, v5, v3

    .line 439
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getContext()Landroid/content/Context;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "_back"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-ne v4, v2, :cond_62

    move v3, v2

    :cond_62
    invoke-static {v5, v0, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->cached(Landroid/content/Context;Ljava/lang/String;Z)Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    move-result-object v0

    aput-object v0, v1, v2

    .line 440
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->invalidate()V

    goto :goto_1a

    :cond_6c
    move v1, v3

    .line 438
    goto :goto_40
.end method

.method setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V
    .registers 2

    .prologue
    .line 467
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->source:Lcom/isaigu/gymapp/bodytech/DwArt$Source;

    .line 468
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->invalidate()V

    .line 469
    return-void
.end method

.method zoneAt(FF)I
    .registers 14

    .prologue
    .line 773
    const/4 v0, 0x0

    move v3, v0

    :goto_2
    const/4 v0, 0x2

    if-ge v3, v0, :cond_6d

    .line 774
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    aget-object v4, v0, v3

    .line 775
    if-eqz v4, :cond_18

    iget-object v0, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->map:[B

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    aget v0, v0, v3

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1c

    .line 773
    :cond_18
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_2

    .line 776
    :cond_1c
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fx:[F

    aget v0, v0, v3

    sub-float v0, p1, v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    aget v1, v1, v3

    div-float/2addr v0, v1

    float-to-int v5, v0

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fy:[F

    aget v0, v0, v3

    sub-float v0, p2, v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    aget v1, v1, v3

    div-float/2addr v0, v1

    float-to-int v6, v0

    .line 778
    const/4 v0, -0x1

    .line 779
    const/16 v1, -0xc

    move v2, v1

    :goto_38
    const/16 v1, 0xc

    if-gt v2, v1, :cond_6a

    if-gez v0, :cond_6a

    .line 780
    const/16 v1, -0xc

    :goto_40
    const/16 v7, 0xc

    if-gt v1, v7, :cond_66

    if-gez v0, :cond_66

    .line 781
    add-int v7, v5, v1

    add-int v8, v6, v2

    .line 782
    if-ltz v7, :cond_56

    if-ltz v8, :cond_56

    iget v9, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mw:I

    if-ge v7, v9, :cond_56

    iget v9, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mh:I

    if-lt v8, v9, :cond_59

    .line 780
    :cond_56
    :goto_56
    add-int/lit8 v1, v1, 0x6

    goto :goto_40

    .line 783
    :cond_59
    iget-object v9, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->map:[B

    iget v10, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mw:I

    mul-int/2addr v8, v10

    add-int/2addr v7, v8

    aget-byte v7, v9, v7

    .line 784
    if-lez v7, :cond_56

    add-int/lit8 v0, v7, -0x1

    goto :goto_56

    .line 779
    :cond_66
    add-int/lit8 v1, v2, 0x6

    move v2, v1

    goto :goto_38

    .line 787
    :cond_6a
    if-ltz v0, :cond_18

    .line 789
    :goto_6c
    return v0

    :cond_6d
    const/4 v0, -0x1

    goto :goto_6c
.end method
