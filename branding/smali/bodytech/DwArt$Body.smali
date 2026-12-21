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

.field static final FIG:Landroid/graphics/RectF;

.field static final GAMUT_F:[I

.field static final GAMUT_M:[I

.field static final SHADE_0:F = 0.06f

.field static final SHADE_K:F = 0.98f

.field static final SHEEN_FROM:F = 0.62f

.field static final SHEEN_K:F = 0.55f

.field static figShown:Z


# instance fields
.field private final dst:Landroid/graphics/RectF;

.field private female:Z

.field private final figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

.field private final fs:[F

.field private final fx:[F

.field private final fy:[F

.field private haloCol:I

.field private haloG:Landroid/graphics/RadialGradient;

.field private final haloM:Landroid/graphics/Matrix;

.field private final haloPaint:Landroid/graphics/Paint;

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

.field private final winXY:[I

.field private final zd:Landroid/graphics/RectF;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/4 v1, 0x2

    .line 405
    new-array v0, v1, [I

    fill-array-data v0, :array_1e

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->GAMUT_F:[I

    .line 406
    new-array v0, v1, [I

    fill-array-data v0, :array_26

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->GAMUT_M:[I

    .line 525
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->CACHE:Ljava/util/HashMap;

    .line 666
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    return-void

    .line 405
    :array_1e
    .array-data 4
        -0x3b8701
        -0xc42c
    .end array-data

    .line 406
    :array_26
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

    .line 499
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 461
    new-array v0, v3, [Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    .line 462
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    invoke-direct {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    .line 463
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    .line 464
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    .line 465
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    .line 466
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    .line 467
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zd:Landroid/graphics/RectF;

    .line 468
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    .line 469
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sm:Landroid/graphics/Matrix;

    .line 470
    new-array v0, v3, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fx:[F

    new-array v0, v3, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fy:[F

    new-array v0, v3, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    .line 472
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    .line 474
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->look:I

    .line 475
    new-instance v0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Relook;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Relook;-><init>(Lcom/isaigu/gymapp/bodytech/DwArt$Body;)V

    invoke-direct {v0, p0, v1}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;-><init>(Landroid/view/View;Lcom/isaigu/gymapp/bodytech/FigureLook$OnLook;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    .line 479
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pills:Z

    .line 668
    new-array v0, v3, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    .line 686
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloPaint:Landroid/graphics/Paint;

    .line 687
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloM:Landroid/graphics/Matrix;

    .line 500
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    .line 501
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 502
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 503
    return-void
.end method

.method static alphaBitmap([BII)Landroid/graphics/Bitmap;
    .registers 11

    .prologue
    const/4 v2, 0x0

    .line 718
    mul-int v0, p1, p2

    new-array v1, v0, [I

    move v0, v2

    .line 719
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

    .line 720
    :cond_18
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    move v3, p1

    move v4, v2

    move v5, v2

    move v6, p1

    move v7, p2

    .line 721
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 722
    return-object v0
.end method

.method private at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;
    .registers 10

    .prologue
    .line 713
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

    .line 714
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zd:Landroid/graphics/RectF;

    return-object v0
.end method

.method static blur([BIII)[B
    .registers 13

    .prologue
    const/4 v1, 0x0

    .line 727
    mul-int v0, p1, p2

    new-array v4, v0, [I

    move v3, v1

    .line 728
    :goto_6
    if-ge v3, p2, :cond_52

    .line 730
    mul-int v5, v3, p1

    .line 731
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

    .line 732
    :goto_22
    if-ge v0, p1, :cond_4e

    .line 733
    add-int v6, v5, v0

    mul-int/lit8 v7, p3, 0x2

    add-int/lit8 v7, v7, 0x1

    div-int v7, v2, v7

    aput v7, v4, v6

    .line 734
    sub-int v6, v0, p3

    add-int v7, v0, p3

    add-int/lit8 v7, v7, 0x1

    .line 735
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

    .line 732
    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 728
    :cond_4e
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_6

    .line 738
    :cond_52
    mul-int v0, p1, p2

    new-array v5, v0, [B

    move v3, v1

    .line 739
    :goto_57
    if-ge v3, p1, :cond_aa

    .line 741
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

    .line 742
    :goto_70
    if-ge v0, p2, :cond_a6

    .line 743
    mul-int/lit8 v6, p3, 0x2

    add-int/lit8 v6, v6, 0x1

    div-int v6, v2, v6

    .line 744
    mul-int v7, v0, p1

    add-int/2addr v7, v3

    const/16 v8, 0xff

    mul-int/lit8 v6, v6, 0x3

    div-int/lit8 v6, v6, 0x2

    invoke-static {v8, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-byte v6, v6

    aput-byte v6, v5, v7

    .line 745
    sub-int v6, v0, p3

    add-int v7, v0, p3

    add-int/lit8 v7, v7, 0x1

    .line 746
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

    .line 742
    add-int/lit8 v0, v0, 0x1

    goto :goto_70

    .line 739
    :cond_a6
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_57

    .line 749
    :cond_aa
    return-object v5
.end method

.method static declared-synchronized cached(Landroid/content/Context;Ljava/lang/String;Z)Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;
    .registers 8

    .prologue
    .line 528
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

    .line 529
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->CACHE:Ljava/util/HashMap;

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    .line 530
    if-eqz v0, :cond_26

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    if-nez v1, :cond_60

    .line 532
    :cond_26
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->CACHE:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 533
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

    .line 528
    :catchall_4a
    move-exception v0

    monitor-exit v2

    throw v0

    :cond_4d
    :try_start_4d
    const-string v0, "/classic"

    goto :goto_10

    .line 533
    :cond_50
    const-string v1, "/classic"

    goto :goto_40

    .line 534
    :cond_53
    invoke-static {p0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->load(Landroid/content/Context;Ljava/lang/String;Z)Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    move-result-object v0

    .line 535
    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_60

    sget-object v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->CACHE:Ljava/util/HashMap;

    invoke-virtual {v1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_60
    .catchall {:try_start_4d .. :try_end_60} :catchall_4a

    .line 537
    :cond_60
    monitor-exit v2

    return-object v0
.end method

.method static cut([BILandroid/graphics/Rect;)[B
    .registers 8

    .prologue
    .line 658
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v1, v0, [B

    .line 659
    const/4 v0, 0x0

    :goto_c
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-ge v0, v2, :cond_28

    .line 660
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

    .line 659
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    .line 662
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
    .line 753
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 755
    :try_start_8
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 756
    const/4 v2, 0x0

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 757
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v2, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 758
    iput-boolean p2, v0, Landroid/graphics/BitmapFactory$Options;->inPremultiplied:Z

    .line 759
    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1a
    .catchall {:try_start_8 .. :try_end_1a} :catchall_1f

    move-result-object v0

    .line 761
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 759
    return-object v0

    .line 761
    :catchall_1f
    move-exception v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 762
    throw v0
.end method

.method private drawPills(Landroid/graphics/Canvas;)V
    .registers 16

    .prologue
    .line 958
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v3, v0, Landroid/util/DisplayMetrics;->density:F

    .line 959
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    const/high16 v1, 0x41500000    # 13.0f

    mul-float/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 961
    const/4 v0, 0x4

    new-array v4, v0, [[I

    const/4 v0, 0x0

    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_194

    aput-object v1, v4, v0

    const/4 v0, 0x1

    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_19c

    aput-object v1, v4, v0

    const/4 v0, 0x2

    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_1a4

    aput-object v1, v4, v0

    const/4 v0, 0x3

    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_1ac

    aput-object v1, v4, v0

    .line 962
    array-length v5, v4

    const/4 v0, 0x0

    move v2, v0

    :goto_3c
    if-ge v2, v5, :cond_193

    aget-object v0, v4, v2

    .line 963
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    const/4 v6, 0x0

    aget v6, v0, v6

    aget-object v1, v1, v6

    .line 964
    const/4 v6, 0x1

    aget v6, v0, v6

    .line 965
    if-eqz v1, :cond_52

    iget-object v7, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    aget-object v7, v7, v6

    if-nez v7, :cond_56

    .line 962
    :cond_52
    :goto_52
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_3c

    .line 966
    :cond_56
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    aget-boolean v7, v7, v6

    if-nez v7, :cond_66

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v7, v7, v6

    if-eqz v7, :cond_52

    .line 967
    :cond_66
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

    .line 968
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

    .line 969
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v0, v0, v6

    if-eqz v0, :cond_143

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

    .line 971
    :goto_ad
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 972
    const/high16 v9, 0x41d00000    # 26.0f

    mul-float/2addr v9, v3

    const/high16 v10, 0x41b00000    # 22.0f

    mul-float/2addr v10, v3

    add-float/2addr v1, v10

    .line 973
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

    .line 974
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 975
    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v1, :cond_17a

    const v1, -0x33f9edd7    # -3.5145892E7f

    :goto_e6
    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 976
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v9, v10

    const/high16 v11, 0x40000000    # 2.0f

    div-float v11, v9, v11

    iget-object v12, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v10, v11, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 977
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 978
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    const v10, 0x3f99999a    # 1.2f

    mul-float/2addr v10, v3

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 979
    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v1, v1, v6

    if-eqz v1, :cond_17f

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    :goto_116
    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 980
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v9, v10

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v9, v11

    iget-object v11, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v10, v9, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 981
    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v1, v1, v6

    if-eqz v1, :cond_18e

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    :goto_135
    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 982
    const/high16 v1, 0x40900000    # 4.5f

    mul-float/2addr v1, v3

    add-float/2addr v1, v8

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v7, v1, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_52

    .line 970
    :cond_143
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->level:[I

    aget v0, v0, v6

    if-ltz v0, :cond_174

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

    goto/16 :goto_ad

    :cond_174
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v0, v0, v6

    goto/16 :goto_ad

    .line 975
    :cond_17a
    const v1, -0x19000001

    goto/16 :goto_e6

    .line 979
    :cond_17f
    iget-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v1, v11}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneColor(ZF)I

    move-result v1

    const/16 v11, 0xcc

    invoke-static {v1, v11}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v1

    goto :goto_116

    .line 981
    :cond_18e
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_135

    .line 984
    :cond_193
    return-void

    .line 961
    :array_194
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_19c
    .array-data 4
        0x1
        0x1
    .end array-data

    :array_1a4
    .array-data 4
        0x0
        0x2
    .end array-data

    :array_1ac
    .array-data 4
        0x1
        0x3
    .end array-data
.end method

.method static fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .registers 3

    .prologue
    .line 876
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/bodytech/FigureLook;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private flow(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/RectF;IJF)V
    .registers 27

    .prologue
    .line 900
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->mode:I

    .line 904
    const v7, 0x3eb33333    # 0.35f

    .line 905
    packed-switch v4, :pswitch_data_166

    .line 925
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->height()F

    move-result v4

    const v5, 0x3e4ccccd    # 0.2f

    mul-float v8, v4, v5

    .line 926
    const/high16 v4, 0x41f00000    # 30.0f

    const/high16 v5, 0x428c0000    # 70.0f

    mul-float v5, v5, p8

    add-float/2addr v4, v5

    float-to-int v6, v4

    .line 927
    const/high16 v5, 0x3f800000    # 1.0f

    .line 928
    const/high16 v4, 0x3f000000    # 0.5f

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->speed:F

    invoke-static {v4, v9}, Ljava/lang/Math;->min(FF)F

    move-result v4

    move v12, v4

    move v13, v5

    move v10, v6

    .line 931
    :goto_2e
    const/4 v4, 0x2

    if-gt v10, v4, :cond_7c

    .line 955
    :goto_31
    return-void

    .line 907
    :pswitch_32
    const/4 v8, 0x0

    .line 908
    const/high16 v4, 0x42700000    # 60.0f

    mul-float v4, v4, p8

    float-to-int v6, v4

    .line 909
    const/4 v5, 0x0

    .line 910
    const/4 v4, 0x0

    move v12, v4

    move v13, v5

    move v10, v6

    .line 911
    goto :goto_2e

    .line 913
    :pswitch_3e
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->height()F

    move-result v4

    const v5, 0x3d0f5c29    # 0.035f

    mul-float v8, v4, v5

    .line 914
    const/high16 v4, 0x41d00000    # 26.0f

    const/high16 v5, 0x42200000    # 40.0f

    mul-float v5, v5, p8

    add-float/2addr v4, v5

    float-to-int v6, v4

    .line 915
    const/high16 v5, 0x3f800000    # 1.0f

    .line 916
    const v4, 0x3f99999a    # 1.2f

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->speed:F

    invoke-static {v4, v9}, Ljava/lang/Math;->max(FF)F

    move-result v4

    move v12, v4

    move v13, v5

    move v10, v6

    .line 917
    goto :goto_2e

    .line 919
    :pswitch_62
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->height()F

    move-result v4

    const v5, 0x3e99999a    # 0.3f

    mul-float v8, v4, v5

    .line 920
    const/high16 v4, 0x41900000    # 18.0f

    const/high16 v5, 0x41f00000    # 30.0f

    mul-float v5, v5, p8

    add-float/2addr v4, v5

    float-to-int v6, v4

    .line 921
    const/high16 v5, -0x40800000    # -1.0f

    .line 922
    const v4, 0x3df5c28f    # 0.12f

    move v12, v4

    move v13, v5

    move v10, v6

    .line 923
    goto :goto_2e

    .line 932
    :cond_7c
    const/4 v4, 0x0

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;)I

    move-result v14

    .line 933
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 934
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 935
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual {v0, v1, v4, v2, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 936
    const/4 v4, -0x1

    move/from16 v0, p5

    invoke-static {v0, v4, v7}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v4

    const/16 v5, 0xff

    invoke-static {v5, v10}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v11

    .line 937
    const/4 v4, 0x0

    cmpg-float v4, v8, v4

    if-gtz v4, :cond_f9

    .line 938
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 949
    :goto_c1
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/PorterDuffXfermode;

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v5, v6}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 950
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 951
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 952
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 953
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 954
    move-object/from16 v0, p1

    invoke-virtual {v0, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto/16 :goto_31

    .line 940
    :cond_f9
    new-instance v4, Landroid/graphics/LinearGradient;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x5

    new-array v9, v9, [I

    const/4 v15, 0x0

    const v16, 0xffffff

    and-int v16, v16, v11

    aput v16, v9, v15

    const/4 v15, 0x1

    div-int/lit8 v16, v10, 0x3

    .line 941
    move/from16 v0, v16

    invoke-static {v11, v0}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v16

    aput v16, v9, v15

    const/4 v15, 0x2

    aput v11, v9, v15

    const/4 v15, 0x3

    div-int/lit8 v10, v10, 0x3

    invoke-static {v11, v10}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v10

    aput v10, v9, v15

    const/4 v10, 0x4

    const v15, 0xffffff

    and-int/2addr v11, v15

    aput v11, v9, v10

    const/4 v10, 0x5

    new-array v10, v10, [F

    fill-array-data v10, :array_170

    sget-object v11, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 943
    const-wide/32 v6, 0xf4240

    rem-long v6, p6, v6

    long-to-float v5, v6

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    mul-float/2addr v5, v12

    const/high16 v6, 0x40000000    # 2.0f

    rem-float/2addr v5, v6

    .line 944
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sm:Landroid/graphics/Matrix;

    invoke-virtual {v6}, Landroid/graphics/Matrix;->reset()V

    .line 945
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sm:Landroid/graphics/Matrix;

    const/4 v7, 0x0

    move-object/from16 v0, p4

    iget v9, v0, Landroid/graphics/RectF;->top:F

    mul-float/2addr v5, v13

    mul-float/2addr v5, v8

    sub-float v5, v9, v5

    invoke-virtual {v6, v7, v5}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 946
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sm:Landroid/graphics/Matrix;

    invoke-virtual {v4, v5}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 947
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto/16 :goto_c1

    .line 905
    :pswitch_data_166
    .packed-switch 0x1
        :pswitch_32
        :pswitch_3e
        :pswitch_62
    .end packed-switch

    .line 941
    :array_170
    .array-data 4
        0x0
        0x3e800000    # 0.25f
        0x3f000000    # 0.5f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private halo(Landroid/graphics/Canvas;FFFFI)V
    .registers 16

    .prologue
    .line 694
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, p2

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 695
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, p3

    invoke-static {p3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 696
    const/4 v0, 0x0

    cmpg-float v0, v7, v0

    if-lez v0, :cond_2a

    const/4 v0, 0x0

    cmpg-float v0, v8, v0

    if-lez v0, :cond_2a

    ushr-int/lit8 v0, p6, 0x18

    if-nez v0, :cond_2b

    .line 709
    :cond_2a
    :goto_2a
    return-void

    .line 697
    :cond_2b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloG:Landroid/graphics/RadialGradient;

    if-eqz v0, :cond_33

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloCol:I

    if-eq v0, p6, :cond_5d

    .line 698
    :cond_33
    new-instance v0, Landroid/graphics/RadialGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x3

    new-array v4, v4, [I

    const/4 v5, 0x0

    aput p6, v4, v5

    const/4 v5, 0x1

    ushr-int/lit8 v6, p6, 0x18

    div-int/lit8 v6, v6, 0x2

    invoke-static {p6, v6}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    aput v6, v4, v5

    const/4 v5, 0x2

    const/4 v6, 0x0

    aput v6, v4, v5

    const/4 v5, 0x3

    new-array v5, v5, [F

    fill-array-data v5, :array_90

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloG:Landroid/graphics/RadialGradient;

    .line 700
    iput p6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloCol:I

    .line 702
    :cond_5d
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloM:Landroid/graphics/Matrix;

    invoke-virtual {v0, v7, v8}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 703
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloM:Landroid/graphics/Matrix;

    invoke-virtual {v0, p2, p3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 704
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloG:Landroid/graphics/RadialGradient;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloM:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/RadialGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 705
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloG:Landroid/graphics/RadialGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 706
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    sub-float v1, p2, v7

    sub-float v2, p3, v8

    add-float v3, p2, v7

    add-float v4, p3, v8

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 707
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 708
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_2a

    .line 698
    :array_90
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static light(Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;I[BIZ)V
    .registers 27

    .prologue
    .line 621
    if-eqz p4, :cond_2b

    const v2, 0x3d75c28f    # 0.06f

    move v13, v2

    :goto_6
    if-eqz p4, :cond_30

    const v2, 0x3f7ae148    # 0.98f

    move v12, v2

    .line 622
    :goto_c
    if-eqz p4, :cond_34

    const v2, 0x3f1eb852    # 0.62f

    move v11, v2

    :goto_12
    if-eqz p4, :cond_39

    const v2, 0x3f0ccccd    # 0.55f

    move v10, v2

    .line 623
    :goto_18
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v14, v2, p1

    .line 624
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    move/from16 v0, p3

    if-eq v2, v0, :cond_3e

    .line 648
    :goto_2a
    return-void

    .line 621
    :cond_2b
    const v2, 0x3e8f5c29    # 0.28f

    move v13, v2

    goto :goto_6

    :cond_30
    const/high16 v2, 0x3fe00000    # 1.75f

    move v12, v2

    goto :goto_c

    .line 622
    :cond_34
    const v2, 0x3ed70a3d    # 0.42f

    move v11, v2

    goto :goto_12

    :cond_39
    const v2, 0x3f19999a    # 0.6f

    move v10, v2

    goto :goto_18

    .line 625
    :cond_3e
    invoke-virtual {v14}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {v14}, Landroid/graphics/Rect;->height()I

    move-result v9

    .line 626
    mul-int v2, v5, v9

    new-array v3, v2, [I

    .line 627
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    iget v6, v14, Landroid/graphics/Rect;->left:I

    iget v7, v14, Landroid/graphics/Rect;->top:I

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 628
    mul-int v2, v5, v9

    new-array v8, v2, [I

    .line 629
    mul-int v2, v5, v9

    new-array v15, v2, [I

    .line 630
    const/4 v2, 0x0

    move v7, v2

    :goto_61
    if-ge v7, v9, :cond_f7

    .line 631
    const/4 v2, 0x0

    move v6, v2

    :goto_65
    if-ge v6, v5, :cond_f2

    .line 632
    mul-int v2, v7, v5

    add-int v16, v2, v6

    .line 633
    iget v2, v14, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, v7

    mul-int v2, v2, p3

    iget v4, v14, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v4

    add-int/2addr v2, v6

    aget-byte v2, p2, v2

    and-int/lit16 v0, v2, 0xff

    move/from16 v17, v0

    .line 634
    aget v2, v3, v16

    .line 635
    shr-int/lit8 v4, v2, 0x10

    and-int/lit16 v4, v4, 0xff

    shr-int/lit8 v18, v2, 0x8

    move/from16 v0, v18

    and-int/lit16 v0, v0, 0xff

    move/from16 v18, v0

    and-int/lit16 v2, v2, 0xff

    move/from16 v0, v18

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x437f0000    # 255.0f

    div-float v4, v2, v4

    .line 637
    if-eqz p4, :cond_f0

    float-to-double v0, v4

    move-wide/from16 v18, v0

    const-wide/high16 v20, 0x3ff8000000000000L    # 1.5

    invoke-static/range {v18 .. v21}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v18

    move-wide/from16 v0, v18

    double-to-float v2, v0

    .line 638
    :goto_a7
    const/high16 v18, 0x437f0000    # 255.0f

    const/16 v19, 0x0

    const/high16 v20, 0x3f800000    # 1.0f

    mul-float/2addr v2, v12

    add-float/2addr v2, v13

    move/from16 v0, v20

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    move/from16 v0, v19

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float v2, v2, v18

    float-to-int v2, v2

    .line 639
    const/16 v18, 0x0

    sub-float/2addr v4, v11

    move/from16 v0, v18

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    mul-float/2addr v4, v10

    .line 640
    shl-int/lit8 v18, v17, 0x18

    shl-int/lit8 v19, v2, 0x10

    or-int v18, v18, v19

    shl-int/lit8 v19, v2, 0x8

    or-int v18, v18, v19

    or-int v2, v2, v18

    aput v2, v8, v16

    .line 641
    move/from16 v0, v17

    int-to-float v2, v0

    const/high16 v17, 0x3f800000    # 1.0f

    move/from16 v0, v17

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    mul-float/2addr v2, v4

    float-to-int v2, v2

    shl-int/lit8 v2, v2, 0x18

    const v4, 0xffffff

    or-int/2addr v2, v4

    aput v2, v15, v16

    .line 631
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    goto/16 :goto_65

    :cond_f0
    move v2, v4

    .line 637
    goto :goto_a7

    .line 630
    :cond_f2
    add-int/lit8 v2, v7, 0x1

    move v7, v2

    goto/16 :goto_61

    .line 644
    :cond_f7
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shade:[Landroid/graphics/Bitmap;

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v9, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    aput-object v3, v2, p1

    .line 645
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shade:[Landroid/graphics/Bitmap;

    aget-object v2, v2, p1

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, v8

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 646
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheen:[Landroid/graphics/Bitmap;

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v9, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    aput-object v3, v2, p1

    .line 647
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheen:[Landroid/graphics/Bitmap;

    aget-object v2, v2, p1

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, v15

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    goto/16 :goto_2a
.end method

.method static load(Landroid/content/Context;Ljava/lang/String;Z)Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;
    .registers 25

    .prologue
    .line 550
    new-instance v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    invoke-direct {v10}, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;-><init>()V

    .line 552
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

    .line 553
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

    .line 554
    iget-object v3, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_53

    if-nez v2, :cond_58

    :cond_53
    move-object v2, v10

    .line 607
    :goto_54
    return-object v2

    .line 552
    :cond_55
    const-string v2, "-classic.webp"

    goto :goto_1a

    .line 555
    :cond_58
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 556
    mul-int v3, v5, v9

    new-array v3, v3, [I

    .line 557
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 558
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 559
    iput v5, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mw:I

    .line 560
    iput v9, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mh:I

    .line 561
    mul-int v2, v5, v9

    new-array v2, v2, [B

    iput-object v2, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->map:[B

    .line 562
    const/4 v2, 0x4

    new-array v4, v2, [[B

    .line 563
    const/4 v2, 0x4

    new-array v6, v2, [D

    const/4 v2, 0x4

    new-array v7, v2, [D

    .line 564
    const/4 v2, 0x4

    new-array v8, v2, [I

    .line 565
    const/4 v2, 0x4

    new-array v11, v2, [I

    const/4 v2, 0x4

    new-array v12, v2, [I

    const/4 v2, 0x4

    new-array v13, v2, [I

    const/4 v2, 0x4

    new-array v14, v2, [I

    .line 566
    const v2, 0x7fffffff

    invoke-static {v11, v2}, Ljava/util/Arrays;->fill([II)V

    .line 567
    const v2, 0x7fffffff

    invoke-static {v12, v2}, Ljava/util/Arrays;->fill([II)V

    .line 568
    const/4 v2, -0x1

    invoke-static {v13, v2}, Ljava/util/Arrays;->fill([II)V

    .line 569
    const/4 v2, -0x1

    invoke-static {v14, v2}, Ljava/util/Arrays;->fill([II)V

    .line 570
    const/4 v2, 0x0

    :goto_a5
    array-length v15, v3

    if-ge v2, v15, :cond_139

    .line 571
    aget v15, v3, v2

    .line 572
    and-int/lit16 v0, v15, 0xff

    move/from16 v16, v0

    .line 573
    const/16 v17, 0x8

    move/from16 v0, v16

    move/from16 v1, v17

    if-gt v0, v1, :cond_b9

    .line 570
    :cond_b6
    :goto_b6
    add-int/lit8 v2, v2, 0x1

    goto :goto_a5

    .line 574
    :cond_b9
    shr-int/lit8 v15, v15, 0x10

    and-int/lit16 v15, v15, 0xff

    invoke-static {v15}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneOfIdx(I)I

    move-result v15

    .line 575
    if-ltz v15, :cond_b6

    .line 576
    aget-object v17, v4, v15

    if-nez v17, :cond_d1

    mul-int v17, v5, v9

    move/from16 v0, v17

    new-array v0, v0, [B

    move-object/from16 v17, v0

    aput-object v17, v4, v15

    .line 577
    :cond_d1
    aget-object v17, v4, v15

    move/from16 v0, v16

    int-to-byte v0, v0

    move/from16 v16, v0

    aput-byte v16, v17, v2

    .line 578
    iget-object v0, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->map:[B

    move-object/from16 v16, v0

    add-int/lit8 v17, v15, 0x1

    move/from16 v0, v17

    int-to-byte v0, v0

    move/from16 v17, v0

    aput-byte v17, v16, v2

    .line 579
    rem-int v16, v2, v5

    div-int v17, v2, v5

    .line 580
    aget-wide v18, v6, v15

    move/from16 v0, v16

    int-to-double v0, v0

    move-wide/from16 v20, v0

    add-double v18, v18, v20

    aput-wide v18, v6, v15

    .line 581
    aget-wide v18, v7, v15

    move/from16 v0, v17

    int-to-double v0, v0

    move-wide/from16 v20, v0

    add-double v18, v18, v20

    aput-wide v18, v7, v15

    .line 582
    aget v18, v8, v15

    add-int/lit8 v18, v18, 0x1

    aput v18, v8, v15

    .line 583
    aget v18, v11, v15

    move/from16 v0, v16

    move/from16 v1, v18

    if-ge v0, v1, :cond_111

    aput v16, v11, v15

    .line 584
    :cond_111
    aget v18, v13, v15

    move/from16 v0, v16

    move/from16 v1, v18

    if-le v0, v1, :cond_11b

    aput v16, v13, v15

    .line 585
    :cond_11b
    aget v16, v12, v15

    move/from16 v0, v17

    move/from16 v1, v16

    if-ge v0, v1, :cond_125

    aput v17, v12, v15

    .line 586
    :cond_125
    aget v16, v14, v15

    move/from16 v0, v17

    move/from16 v1, v16

    if-le v0, v1, :cond_b6

    aput v17, v14, v15
    :try_end_12f
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_12f} :catch_130

    goto :goto_b6

    .line 604
    :catch_130
    move-exception v2

    .line 605
    const-string v3, "DwArt.body"

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_136
    move-object v2, v10

    .line 607
    goto/16 :goto_54

    .line 588
    :cond_139
    const/4 v2, 0x0

    :goto_13a
    const/4 v3, 0x4

    if-ge v2, v3, :cond_136

    .line 589
    :try_start_13d
    aget-object v3, v4, v2

    if-eqz v3, :cond_147

    aget v3, v8, v2

    const/16 v15, 0x32

    if-ge v3, v15, :cond_14a

    .line 588
    :cond_147
    :goto_147
    add-int/lit8 v2, v2, 0x1

    goto :goto_13a

    .line 590
    :cond_14a
    aget-object v3, v4, v2

    const/4 v15, 0x1

    invoke-static {v3, v5, v9, v15}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->blur([BIII)[B

    move-result-object v3

    aput-object v3, v4, v2

    .line 591
    iget-object v3, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->cx:[F

    aget-wide v16, v6, v2

    aget v15, v8, v2

    int-to-double v0, v15

    move-wide/from16 v18, v0

    div-double v16, v16, v18

    move-wide/from16 v0, v16

    double-to-float v15, v0

    aput v15, v3, v2

    .line 592
    iget-object v3, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->cy:[F

    aget-wide v16, v7, v2

    aget v15, v8, v2

    int-to-double v0, v15

    move-wide/from16 v18, v0

    div-double v16, v16, v18

    move-wide/from16 v0, v16

    double-to-float v15, v0

    aput v15, v3, v2

    .line 593
    const/4 v3, 0x4

    div-int/lit8 v15, v5, 0x3c

    invoke-static {v3, v15}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 594
    new-instance v15, Landroid/graphics/Rect;

    aget v16, v11, v2

    aget v17, v12, v2

    aget v18, v13, v2

    add-int/lit8 v18, v18, 0x1

    aget v19, v14, v2

    add-int/lit8 v19, v19, 0x1

    invoke-direct/range {v15 .. v19}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 595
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

    .line 596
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

    .line 597
    iget-object v0, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    move-object/from16 v17, v0

    aput-object v15, v17, v2

    .line 598
    iget-object v0, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->gbox:[Landroid/graphics/Rect;

    move-object/from16 v17, v0

    aput-object v16, v17, v2

    .line 599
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

    .line 600
    aget-object v15, v4, v2

    move-object/from16 v0, v16

    invoke-static {v15, v5, v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->cut([BILandroid/graphics/Rect;)[B

    move-result-object v15

    .line 601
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

    .line 602
    aget-object v3, v4, v2

    move/from16 v0, p2

    invoke-static {v10, v2, v3, v5, v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->light(Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;I[BIZ)V
    :try_end_225
    .catch Ljava/lang/Throwable; {:try_start_13d .. :try_end_225} :catch_130

    goto/16 :goto_147
.end method

.method private static shrink(Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;F)V
    .registers 5

    .prologue
    .line 859
    const/high16 v0, 0x44fa0000    # 2000.0f

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 860
    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sk:I

    if-ne v1, v0, :cond_10

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->artS:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_10

    .line 869
    :cond_f
    return-void

    .line 861
    :cond_10
    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sk:I

    .line 862
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-static {v0, p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->artS:Landroid/graphics/Bitmap;

    .line 863
    const/4 v0, 0x0

    :goto_1b
    const/4 v1, 0x4

    if-ge v0, v1, :cond_f

    .line 864
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->maskS:[Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v0

    invoke-static {v2, p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v1, v0

    .line 865
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->glowS:[Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->glow:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v0

    invoke-static {v2, p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v1, v0

    .line 866
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shadeS:[Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shade:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v0

    invoke-static {v2, p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v1, v0

    .line 867
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheenS:[Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheen:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v0

    invoke-static {v2, p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v1, v0

    .line 863
    add-int/lit8 v0, v0, 0x1

    goto :goto_1b
.end method

.method private tint(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/PorterDuff$Mode;)V
    .registers 11

    .prologue
    const/4 v4, 0x0

    .line 880
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 881
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/high16 v2, -0x1000000

    or-int/2addr v2, p4

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 882
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    ushr-int/lit8 v1, p4, 0x18

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 883
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    invoke-direct {v1, p5}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 884
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v4, p3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 885
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 886
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 887
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 888
    return-void
.end method

.method static zoneColor(ZF)I
    .registers 8

    .prologue
    .line 410
    if-eqz p0, :cond_22

    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->GAMUT_F:[I

    .line 411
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

    .line 410
    :cond_22
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->GAMUT_M:[I

    goto :goto_4
.end method

.method static zoneOfIdx(I)I
    .registers 4

    .prologue
    const/4 v0, 0x3

    const/4 v1, 0x2

    .line 612
    if-ne p0, v1, :cond_6

    const/4 v0, 0x0

    .line 616
    :cond_5
    :goto_5
    return v0

    .line 613
    :cond_6
    const/16 v2, 0x9

    if-ne p0, v2, :cond_c

    const/4 v0, 0x1

    goto :goto_5

    .line 614
    :cond_c
    if-eq p0, v0, :cond_12

    const/16 v2, 0xa

    if-ne p0, v2, :cond_14

    :cond_12
    move v0, v1

    goto :goto_5

    .line 615
    :cond_14
    const/4 v1, 0x4

    if-eq p0, v1, :cond_5

    .line 616
    const/4 v0, -0x1

    goto :goto_5
.end method


# virtual methods
.method figRect(ILandroid/graphics/RectF;)Z
    .registers 9

    .prologue
    .line 1009
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    aget-object v0, v0, p1

    .line 1010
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

    .line 1012
    :goto_14
    return v0

    .line 1011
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

    .line 1012
    const/4 v0, 0x1

    goto :goto_14
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .prologue
    .line 672
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 673
    const/4 v0, 0x0

    sput-boolean v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figShown:Z

    .line 674
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 22

    .prologue
    .line 767
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    if-nez v2, :cond_3e

    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 769
    :cond_f
    :goto_f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    .line 770
    const/4 v2, 0x0

    :goto_14
    const/4 v3, 0x4

    if-ge v2, v3, :cond_50

    .line 771
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    const/4 v4, 0x0

    aput-boolean v4, v3, v2

    .line 772
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    const/4 v4, 0x0

    aput-boolean v4, v3, v2

    .line 773
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    const/4 v4, 0x0

    aput v4, v3, v2

    .line 774
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->level:[I

    const/4 v4, -0x1

    aput v4, v3, v2

    .line 770
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 768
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

    .line 776
    :cond_50
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->flow:Z

    .line 777
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    const/4 v3, 0x0

    iput v3, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->mode:I

    .line 778
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->source:Lcom/isaigu/gymapp/bodytech/DwArt$Source;

    if-eqz v2, :cond_6f

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->source:Lcom/isaigu/gymapp/bodytech/DwArt$Source;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    invoke-interface {v2, v3, v14, v15}, Lcom/isaigu/gymapp/bodytech/DwArt$Source;->fill(Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;J)V

    .line 779
    :cond_6f
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getWidth()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getHeight()I

    move-result v13

    .line 780
    int-to-float v3, v2

    const v4, 0x3ca3d70a    # 0.02f

    mul-float v16, v3, v4

    .line 781
    int-to-float v3, v2

    sub-float v3, v3, v16

    const/high16 v4, 0x40000000    # 2.0f

    div-float v17, v3, v4

    .line 782
    const/4 v10, 0x0

    .line 784
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getLocationInWindow([I)V

    .line 785
    sget-object v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-nez v3, :cond_c8

    sget-object v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    const/4 v5, 0x1

    aget v4, v4, v5

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-nez v3, :cond_c8

    sget-object v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    int-to-float v4, v2

    cmpl-float v3, v3, v4

    if-nez v3, :cond_c8

    sget-object v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    int-to-float v4, v13

    cmpl-float v3, v3, v4

    if-nez v3, :cond_c8

    sget-boolean v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figShown:Z

    if-nez v3, :cond_fb

    .line 786
    :cond_c8
    sget-object v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    int-to-float v4, v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    const/4 v6, 0x1

    aget v5, v5, v6

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    const/4 v7, 0x0

    aget v6, v6, v7

    add-int/2addr v2, v6

    int-to-float v2, v2

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    const/4 v7, 0x1

    aget v6, v6, v7

    add-int/2addr v6, v13

    int-to-float v6, v6

    invoke-virtual {v3, v4, v5, v2, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 787
    const/4 v2, 0x1

    sput-boolean v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figShown:Z

    .line 788
    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->live:Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    if-eqz v2, :cond_fb

    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->live:Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->invalidate()V

    .line 790
    :cond_fb
    const/4 v2, 0x0

    move v12, v2

    :goto_fd
    const/4 v2, 0x2

    if-ge v12, v2, :cond_390

    .line 791
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    aget-object v18, v2, v12

    .line 792
    if-eqz v18, :cond_3d4

    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    if-nez v2, :cond_114

    move v8, v10

    .line 790
    :cond_10f
    :goto_10f
    add-int/lit8 v2, v12, 0x1

    move v12, v2

    move v10, v8

    goto :goto_fd

    .line 793
    :cond_114
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v17, v2

    int-to-float v3, v13

    move-object/from16 v0, v18

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v19

    .line 794
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v19

    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v19

    .line 795
    int-to-float v4, v12

    add-float v5, v17, v16

    mul-float/2addr v4, v5

    sub-float v5, v17, v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 796
    int-to-float v5, v13

    sub-float/2addr v5, v3

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    .line 797
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fx:[F

    aput v4, v6, v12

    .line 798
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fy:[F

    aput v5, v6, v12

    .line 799
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    aput v19, v6, v12

    .line 800
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    add-float/2addr v2, v4

    add-float/2addr v3, v5

    invoke-virtual {v6, v4, v5, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 801
    invoke-static/range {v18 .. v19}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->shrink(Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;F)V

    .line 804
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->look:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_19f

    const/4 v2, 0x1

    move v9, v2

    .line 805
    :goto_17a
    const/4 v2, 0x0

    move v11, v2

    :goto_17c
    const/4 v2, 0x4

    if-ge v11, v2, :cond_208

    .line 806
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v2, v2, v11

    if-eqz v2, :cond_19b

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    aget-boolean v2, v2, v11

    if-eqz v2, :cond_19b

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v2, v2, v11

    if-eqz v2, :cond_1a2

    .line 805
    :cond_19b
    :goto_19b
    add-int/lit8 v2, v11, 0x1

    move v11, v2

    goto :goto_17c

    .line 804
    :cond_19f
    const/4 v2, 0x0

    move v9, v2

    goto :goto_17a

    .line 807
    :cond_1a2
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v3, v3, v11

    move-object/from16 v0, p0

    move/from16 v1, v19

    invoke-direct {v0, v2, v1, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;

    move-result-object v3

    .line 808
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v4, 0x3f733333    # 0.95f

    mul-float v7, v2, v4

    .line 809
    if-eqz v9, :cond_205

    const/16 v2, 0x22

    :goto_1c9
    int-to-float v2, v2

    const v4, 0x3f266666    # 0.65f

    const v5, 0x3eb33333    # 0.35f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    aget v6, v6, v11

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    mul-float/2addr v2, v4

    float-to-int v2, v2

    .line 810
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    const v3, 0x3f933333    # 1.15f

    mul-float v6, v7, v3

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    aget v8, v8, v11

    invoke-static {v3, v8}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneColor(ZF)I

    move-result v3

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v8

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v8}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->halo(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_19b

    .line 809
    :cond_205
    const/16 v2, 0x2a

    goto :goto_1c9

    .line 812
    :cond_208
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 813
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 814
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 815
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 816
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->artS:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 817
    const/4 v2, 0x0

    move v11, v2

    move v8, v10

    :goto_23e
    const/4 v2, 0x4

    if-ge v11, v2, :cond_10f

    .line 818
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v11

    if-nez v2, :cond_24f

    move v2, v8

    .line 817
    :goto_24a
    add-int/lit8 v3, v11, 0x1

    move v11, v3

    move v8, v2

    goto :goto_23e

    .line 819
    :cond_24f
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v2, v2, v11

    if-eqz v2, :cond_28e

    .line 820
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->maskS:[Landroid/graphics/Bitmap;

    aget-object v4, v2, v11

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v3, v3, v11

    move-object/from16 v0, p0

    move/from16 v1, v19

    invoke-direct {v0, v2, v1, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;

    move-result-object v5

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v2, :cond_28c

    const/high16 v2, -0x1000000

    :goto_27b
    const/16 v3, 0x70

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tint(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/PorterDuff$Mode;)V

    move v2, v8

    .line 821
    goto :goto_24a

    .line 820
    :cond_28c
    const/4 v2, -0x1

    goto :goto_27b

    .line 823
    :cond_28e
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    aget-boolean v2, v2, v11

    if-nez v2, :cond_29a

    move v2, v8

    goto :goto_24a

    .line 824
    :cond_29a
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    aget v10, v2, v11

    .line 825
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    invoke-static {v2, v10}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneColor(ZF)I

    move-result v9

    .line 828
    const/high16 v2, 0x437f0000    # 255.0f

    const v3, 0x3f051eb8    # 0.52f

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v4, v10

    add-float/2addr v3, v4

    mul-float/2addr v2, v3

    float-to-int v2, v2

    .line 829
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, v18

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v4, v4, v11

    move-object/from16 v0, p0

    move/from16 v1, v19

    invoke-direct {v0, v3, v1, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;

    move-result-object v5

    .line 830
    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shade:[Landroid/graphics/Bitmap;

    aget-object v3, v3, v11

    if-eqz v3, :cond_375

    .line 831
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/high16 v6, -0x1000000

    or-int/2addr v6, v9

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v6, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 832
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 833
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shadeS:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v11

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 834
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 835
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheenS:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v11

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 836
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 842
    :goto_319
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->glowS:[Landroid/graphics/Bitmap;

    aget-object v4, v2, v11

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->gbox:[Landroid/graphics/Rect;

    aget-object v3, v3, v11

    move-object/from16 v0, p0

    move/from16 v1, v19

    invoke-direct {v0, v2, v1, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;

    move-result-object v5

    const/high16 v2, 0x41200000    # 10.0f

    const/high16 v3, 0x42180000    # 38.0f

    mul-float/2addr v3, v10

    add-float/2addr v2, v3

    float-to-int v2, v2

    invoke-static {v9, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SCREEN:Landroid/graphics/PorterDuff$Mode;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tint(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/PorterDuff$Mode;)V

    .line 844
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->flow:Z

    if-eqz v2, :cond_3d1

    .line 845
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->maskS:[Landroid/graphics/Bitmap;

    aget-object v4, v2, v11

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v3, v3, v11

    move-object/from16 v0, p0

    move/from16 v1, v19

    invoke-direct {v0, v2, v1, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;

    move-result-object v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move v7, v9

    move-wide v8, v14

    invoke-direct/range {v2 .. v10}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->flow(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/RectF;IJF)V

    .line 846
    const/4 v2, 0x1

    goto/16 :goto_24a

    .line 838
    :cond_375
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->maskS:[Landroid/graphics/Bitmap;

    aget-object v4, v2, v11

    const/high16 v2, 0x42b40000    # 90.0f

    const/high16 v3, 0x430c0000    # 140.0f

    mul-float/2addr v3, v10

    add-float/2addr v2, v3

    float-to-int v2, v2

    invoke-static {v9, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SCREEN:Landroid/graphics/PorterDuff$Mode;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tint(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_319

    .line 850
    :cond_390
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 851
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 852
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pills:Z

    if-eqz v2, :cond_3a9

    invoke-direct/range {p0 .. p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->drawPills(Landroid/graphics/Canvas;)V

    .line 853
    :cond_3a9
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->draw(Landroid/graphics/Canvas;)V

    .line 854
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->source:Lcom/isaigu/gymapp/bodytech/DwArt$Source;

    if-eqz v2, :cond_3cd

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->isShown()Z

    move-result v2

    if-eqz v2, :cond_3cd

    if-eqz v10, :cond_3ce

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->frameMs(Landroid/content/Context;)J

    move-result-wide v2

    :goto_3c8
    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->postInvalidateDelayed(J)V

    .line 855
    :cond_3cd
    return-void

    .line 854
    :cond_3ce
    const-wide/16 v2, 0x78

    goto :goto_3c8

    :cond_3d1
    move v2, v8

    goto/16 :goto_24a

    :cond_3d4
    move v8, v10

    goto/16 :goto_10f
.end method

.method protected onLayout(ZIIII)V
    .registers 13

    .prologue
    const/4 v4, 0x0

    const/4 v6, 0x1

    .line 679
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    .line 680
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getLocationInWindow([I)V

    .line 681
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    aget v1, v1, v4

    int-to-float v1, v1

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    aget v2, v2, v6

    int-to-float v2, v2

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    aget v3, v3, v4

    sub-int v4, p4, p2

    add-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    aget v4, v4, v6

    sub-int v5, p5, p3

    add-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 682
    sput-boolean v6, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figShown:Z

    .line 683
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->live:Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    if-eqz v0, :cond_34

    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->live:Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->invalidate()V

    .line 684
    :cond_34
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9

    .prologue
    const/4 v6, 0x2

    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 1017
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 1018
    if-nez v2, :cond_3d

    move v2, v1

    .line 1020
    :goto_a
    if-ge v2, v6, :cond_37

    .line 1021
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

    .line 1022
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->down(Landroid/graphics/RectF;FF)V

    .line 1049
    :cond_33
    :goto_33
    return v0

    .line 1020
    :cond_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 1026
    :cond_37
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tap:Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;

    if-nez v2, :cond_33

    move v0, v1

    goto :goto_33

    .line 1028
    :cond_3d
    if-ne v2, v6, :cond_4d

    .line 1029
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->move(FF)V

    goto :goto_33

    .line 1032
    :cond_4d
    const/4 v3, 0x3

    if-ne v2, v3, :cond_56

    .line 1033
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->cancel()V

    goto :goto_33

    .line 1036
    :cond_56
    if-ne v2, v0, :cond_66

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->active()Z

    move-result v3

    if-eqz v3, :cond_66

    .line 1037
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->cancel()V

    goto :goto_33

    .line 1040
    :cond_66
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tap:Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;

    if-nez v3, :cond_6c

    move v0, v1

    goto :goto_33

    .line 1041
    :cond_6c
    if-ne v2, v0, :cond_33

    .line 1042
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneAt(FF)I

    move-result v1

    .line 1043
    if-ltz v1, :cond_33

    .line 1044
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->performClick()Z

    .line 1045
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tap:Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;

    invoke-interface {v2, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;->onZone(I)V

    goto :goto_33
.end method

.method public performClick()Z
    .registers 2

    .prologue
    .line 1054
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method relook()V
    .registers 3

    .prologue
    .line 519
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    .line 520
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sexKey:Ljava/lang/String;

    .line 521
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 522
    return-void
.end method

.method setOnZone(Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;)V
    .registers 2

    .prologue
    .line 546
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tap:Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;

    .line 547
    return-void
.end method

.method setSex(Z)V
    .registers 10

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 506
    if-eqz p1, :cond_1b

    const-string v0, "female"

    .line 507
    :goto_6
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/FigureLook;->get(Landroid/content/Context;)I

    move-result v4

    .line 508
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sexKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->look:I

    if-ne v4, v1, :cond_1e

    .line 515
    :goto_1a
    return-void

    .line 506
    :cond_1b
    const-string v0, "male"

    goto :goto_6

    .line 509
    :cond_1e
    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sexKey:Ljava/lang/String;

    .line 510
    iput v4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->look:I

    .line 511
    iput-boolean p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    .line 512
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

    .line 513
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

    .line 514
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->invalidate()V

    goto :goto_1a

    :cond_6c
    move v1, v3

    .line 512
    goto :goto_40
.end method

.method setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V
    .registers 2

    .prologue
    .line 541
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->source:Lcom/isaigu/gymapp/bodytech/DwArt$Source;

    .line 542
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->invalidate()V

    .line 543
    return-void
.end method

.method zoneAt(FF)I
    .registers 14

    .prologue
    .line 988
    const/4 v0, 0x0

    move v3, v0

    :goto_2
    const/4 v0, 0x2

    if-ge v3, v0, :cond_6d

    .line 989
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    aget-object v4, v0, v3

    .line 990
    if-eqz v4, :cond_18

    iget-object v0, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->map:[B

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    aget v0, v0, v3

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1c

    .line 988
    :cond_18
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_2

    .line 991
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

    .line 993
    const/4 v0, -0x1

    .line 994
    const/16 v1, -0xc

    move v2, v1

    :goto_38
    const/16 v1, 0xc

    if-gt v2, v1, :cond_6a

    if-gez v0, :cond_6a

    .line 995
    const/16 v1, -0xc

    :goto_40
    const/16 v7, 0xc

    if-gt v1, v7, :cond_66

    if-gez v0, :cond_66

    .line 996
    add-int v7, v5, v1

    add-int v8, v6, v2

    .line 997
    if-ltz v7, :cond_56

    if-ltz v8, :cond_56

    iget v9, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mw:I

    if-ge v7, v9, :cond_56

    iget v9, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mh:I

    if-lt v8, v9, :cond_59

    .line 995
    :cond_56
    :goto_56
    add-int/lit8 v1, v1, 0x6

    goto :goto_40

    .line 998
    :cond_59
    iget-object v9, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->map:[B

    iget v10, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mw:I

    mul-int/2addr v8, v10

    add-int/2addr v7, v8

    aget-byte v7, v9, v7

    .line 999
    if-lez v7, :cond_56

    add-int/lit8 v0, v7, -0x1

    goto :goto_56

    .line 994
    :cond_66
    add-int/lit8 v1, v2, 0x6

    move v2, v1

    goto :goto_38

    .line 1002
    :cond_6a
    if-ltz v0, :cond_18

    .line 1004
    :goto_6c
    return v0

    :cond_6d
    const/4 v0, -0x1

    goto :goto_6c
.end method
