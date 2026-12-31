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

    .line 412
    new-array v0, v1, [I

    fill-array-data v0, :array_1e

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->GAMUT_F:[I

    .line 413
    new-array v0, v1, [I

    fill-array-data v0, :array_26

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->GAMUT_M:[I

    .line 533
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->CACHE:Ljava/util/HashMap;

    .line 718
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    return-void

    .line 412
    :array_1e
    .array-data 4
        -0x758401
        -0x29b52a
    .end array-data

    .line 413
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

    .line 507
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 469
    new-array v0, v3, [Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    .line 470
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    invoke-direct {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    .line 471
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    .line 472
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    .line 473
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    .line 474
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    .line 475
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zd:Landroid/graphics/RectF;

    .line 476
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    .line 477
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sm:Landroid/graphics/Matrix;

    .line 478
    new-array v0, v3, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fx:[F

    new-array v0, v3, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fy:[F

    new-array v0, v3, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    .line 480
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    .line 482
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->look:I

    .line 483
    new-instance v0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Relook;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Relook;-><init>(Lcom/isaigu/gymapp/bodytech/DwArt$Body;)V

    invoke-direct {v0, p0, v1}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;-><init>(Landroid/view/View;Lcom/isaigu/gymapp/bodytech/FigureLook$OnLook;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    .line 487
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pills:Z

    .line 720
    new-array v0, v3, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    .line 738
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloPaint:Landroid/graphics/Paint;

    .line 739
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloM:Landroid/graphics/Matrix;

    .line 508
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    .line 509
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 510
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 511
    return-void
.end method

.method static alphaBitmap([BII)Landroid/graphics/Bitmap;
    .registers 11

    .prologue
    const/4 v2, 0x0

    .line 770
    mul-int v0, p1, p2

    new-array v1, v0, [I

    move v0, v2

    .line 771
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

    .line 772
    :cond_18
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    move v3, p1

    move v4, v2

    move v5, v2

    move v6, p1

    move v7, p2

    .line 773
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 774
    return-object v0
.end method

.method private at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;
    .registers 10

    .prologue
    .line 765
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

    .line 766
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zd:Landroid/graphics/RectF;

    return-object v0
.end method

.method static blur([BIII)[B
    .registers 13

    .prologue
    const/4 v1, 0x0

    .line 779
    mul-int v0, p1, p2

    new-array v4, v0, [I

    move v3, v1

    .line 780
    :goto_6
    if-ge v3, p2, :cond_52

    .line 782
    mul-int v5, v3, p1

    .line 783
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

    .line 784
    :goto_22
    if-ge v0, p1, :cond_4e

    .line 785
    add-int v6, v5, v0

    mul-int/lit8 v7, p3, 0x2

    add-int/lit8 v7, v7, 0x1

    div-int v7, v2, v7

    aput v7, v4, v6

    .line 786
    sub-int v6, v0, p3

    add-int v7, v0, p3

    add-int/lit8 v7, v7, 0x1

    .line 787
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

    .line 784
    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 780
    :cond_4e
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_6

    .line 790
    :cond_52
    mul-int v0, p1, p2

    new-array v5, v0, [B

    move v3, v1

    .line 791
    :goto_57
    if-ge v3, p1, :cond_aa

    .line 793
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

    .line 794
    :goto_70
    if-ge v0, p2, :cond_a6

    .line 795
    mul-int/lit8 v6, p3, 0x2

    add-int/lit8 v6, v6, 0x1

    div-int v6, v2, v6

    .line 796
    mul-int v7, v0, p1

    add-int/2addr v7, v3

    const/16 v8, 0xff

    mul-int/lit8 v6, v6, 0x3

    div-int/lit8 v6, v6, 0x2

    invoke-static {v8, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-byte v6, v6

    aput-byte v6, v5, v7

    .line 797
    sub-int v6, v0, p3

    add-int v7, v0, p3

    add-int/lit8 v7, v7, 0x1

    .line 798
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

    .line 794
    add-int/lit8 v0, v0, 0x1

    goto :goto_70

    .line 791
    :cond_a6
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_57

    .line 801
    :cond_aa
    return-object v5
.end method

.method static declared-synchronized cached(Landroid/content/Context;Ljava/lang/String;Z)Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;
    .registers 8

    .prologue
    .line 536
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

    .line 537
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->CACHE:Ljava/util/HashMap;

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    .line 538
    if-eqz v0, :cond_26

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    if-nez v1, :cond_60

    .line 540
    :cond_26
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->CACHE:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 541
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

    .line 536
    :catchall_4a
    move-exception v0

    monitor-exit v2

    throw v0

    :cond_4d
    :try_start_4d
    const-string v0, "/classic"

    goto :goto_10

    .line 541
    :cond_50
    const-string v1, "/classic"

    goto :goto_40

    .line 542
    :cond_53
    invoke-static {p0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->load(Landroid/content/Context;Ljava/lang/String;Z)Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    move-result-object v0

    .line 543
    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_60

    sget-object v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->CACHE:Ljava/util/HashMap;

    invoke-virtual {v1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_60
    .catchall {:try_start_4d .. :try_end_60} :catchall_4a

    .line 545
    :cond_60
    monitor-exit v2

    return-object v0
.end method

.method static cut([BILandroid/graphics/Rect;)[B
    .registers 8

    .prologue
    .line 710
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v1, v0, [B

    .line 711
    const/4 v0, 0x0

    :goto_c
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-ge v0, v2, :cond_28

    .line 712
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

    .line 711
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    .line 714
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
    .line 805
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 807
    :try_start_8
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 808
    const/4 v2, 0x0

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 809
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v2, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 810
    iput-boolean p2, v0, Landroid/graphics/BitmapFactory$Options;->inPremultiplied:Z

    .line 811
    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1a
    .catchall {:try_start_8 .. :try_end_1a} :catchall_1f

    move-result-object v0

    .line 813
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 811
    return-object v0

    .line 813
    :catchall_1f
    move-exception v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 814
    throw v0
.end method

.method private drawPills(Landroid/graphics/Canvas;)V
    .registers 16

    .prologue
    .line 1012
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v3, v0, Landroid/util/DisplayMetrics;->density:F

    .line 1013
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    const/high16 v1, 0x41500000    # 13.0f

    mul-float/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1015
    const/4 v0, 0x5

    new-array v4, v0, [[I

    const/4 v0, 0x0

    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_19e

    aput-object v1, v4, v0

    const/4 v0, 0x1

    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_1a6

    aput-object v1, v4, v0

    const/4 v0, 0x2

    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_1ae

    aput-object v1, v4, v0

    const/4 v0, 0x3

    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_1b6

    aput-object v1, v4, v0

    const/4 v0, 0x4

    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_1be

    aput-object v1, v4, v0

    .line 1016
    array-length v5, v4

    const/4 v0, 0x0

    move v2, v0

    :goto_45
    if-ge v2, v5, :cond_19d

    aget-object v0, v4, v2

    .line 1017
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    const/4 v6, 0x0

    aget v6, v0, v6

    aget-object v1, v1, v6

    .line 1018
    const/4 v6, 0x1

    aget v6, v0, v6

    .line 1019
    if-eqz v1, :cond_5b

    iget-object v7, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    aget-object v7, v7, v6

    if-nez v7, :cond_5f

    .line 1016
    :cond_5b
    :goto_5b
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_45

    .line 1020
    :cond_5f
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    aget-boolean v7, v7, v6

    if-nez v7, :cond_6f

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v7, v7, v6

    if-eqz v7, :cond_5b

    .line 1021
    :cond_6f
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

    .line 1022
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

    .line 1023
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v0, v0, v6

    if-eqz v0, :cond_14c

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

    .line 1025
    :goto_b6
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 1026
    const/high16 v9, 0x41d00000    # 26.0f

    mul-float/2addr v9, v3

    const/high16 v10, 0x41b00000    # 22.0f

    mul-float/2addr v10, v3

    add-float/2addr v1, v10

    .line 1027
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

    .line 1028
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1029
    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v1, :cond_183

    const v1, -0x33f9edd7    # -3.5145892E7f

    :goto_ef
    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1030
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v9, v10

    const/high16 v11, 0x40000000    # 2.0f

    div-float v11, v9, v11

    iget-object v12, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v10, v11, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1031
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1032
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    const v10, 0x3f99999a    # 1.2f

    mul-float/2addr v10, v3

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1033
    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v1, v1, v6

    if-eqz v1, :cond_188

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    :goto_11f
    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1034
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v9, v10

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v9, v11

    iget-object v11, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v10, v9, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1035
    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v1, v1, v6

    if-eqz v1, :cond_198

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    :goto_13e
    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1036
    const/high16 v1, 0x40900000    # 4.5f

    mul-float/2addr v1, v3

    add-float/2addr v1, v8

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v7, v1, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_5b

    .line 1024
    :cond_14c
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->level:[I

    aget v0, v0, v6

    if-ltz v0, :cond_17d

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

    goto/16 :goto_b6

    :cond_17d
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v0, v0, v6

    goto/16 :goto_b6

    .line 1029
    :cond_183
    const v1, -0x19000001

    goto/16 :goto_ef

    .line 1033
    :cond_188
    iget-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    const v11, 0x3eb33333    # 0.35f

    invoke-static {v1, v11}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneColor(ZF)I

    move-result v1

    const/16 v11, 0xcc

    invoke-static {v1, v11}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v1

    goto :goto_11f

    .line 1035
    :cond_198
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_13e

    .line 1038
    :cond_19d
    return-void

    .line 1015
    :array_19e
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_1a6
    .array-data 4
        0x1
        0x1
    .end array-data

    :array_1ae
    .array-data 4
        0x1
        0x2
    .end array-data

    :array_1b6
    .array-data 4
        0x1
        0x3
    .end array-data

    :array_1be
    .array-data 4
        0x1
        0x4
    .end array-data
.end method

.method static fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .registers 3

    .prologue
    .line 930
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/bodytech/FigureLook;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private flow(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/RectF;IJF)V
    .registers 27

    .prologue
    .line 954
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->mode:I

    .line 958
    const v7, 0x3eb33333    # 0.35f

    .line 959
    packed-switch v4, :pswitch_data_166

    .line 979
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->height()F

    move-result v4

    const v5, 0x3e4ccccd    # 0.2f

    mul-float v8, v4, v5

    .line 980
    const/high16 v4, 0x41f00000    # 30.0f

    const/high16 v5, 0x428c0000    # 70.0f

    mul-float v5, v5, p8

    add-float/2addr v4, v5

    float-to-int v6, v4

    .line 981
    const/high16 v5, 0x3f800000    # 1.0f

    .line 982
    const/high16 v4, 0x3f000000    # 0.5f

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->speed:F

    invoke-static {v4, v9}, Ljava/lang/Math;->min(FF)F

    move-result v4

    move v12, v4

    move v13, v5

    move v10, v6

    .line 985
    :goto_2e
    const/4 v4, 0x2

    if-gt v10, v4, :cond_7c

    .line 1009
    :goto_31
    return-void

    .line 961
    :pswitch_32
    const/4 v8, 0x0

    .line 962
    const/high16 v4, 0x42700000    # 60.0f

    mul-float v4, v4, p8

    float-to-int v6, v4

    .line 963
    const/4 v5, 0x0

    .line 964
    const/4 v4, 0x0

    move v12, v4

    move v13, v5

    move v10, v6

    .line 965
    goto :goto_2e

    .line 967
    :pswitch_3e
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->height()F

    move-result v4

    const v5, 0x3d0f5c29    # 0.035f

    mul-float v8, v4, v5

    .line 968
    const/high16 v4, 0x41d00000    # 26.0f

    const/high16 v5, 0x42200000    # 40.0f

    mul-float v5, v5, p8

    add-float/2addr v4, v5

    float-to-int v6, v4

    .line 969
    const/high16 v5, 0x3f800000    # 1.0f

    .line 970
    const v4, 0x3f99999a    # 1.2f

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->speed:F

    invoke-static {v4, v9}, Ljava/lang/Math;->max(FF)F

    move-result v4

    move v12, v4

    move v13, v5

    move v10, v6

    .line 971
    goto :goto_2e

    .line 973
    :pswitch_62
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->height()F

    move-result v4

    const v5, 0x3e99999a    # 0.3f

    mul-float v8, v4, v5

    .line 974
    const/high16 v4, 0x41900000    # 18.0f

    const/high16 v5, 0x41f00000    # 30.0f

    mul-float v5, v5, p8

    add-float/2addr v4, v5

    float-to-int v6, v4

    .line 975
    const/high16 v5, -0x40800000    # -1.0f

    .line 976
    const v4, 0x3df5c28f    # 0.12f

    move v12, v4

    move v13, v5

    move v10, v6

    .line 977
    goto :goto_2e

    .line 986
    :cond_7c
    const/4 v4, 0x0

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;)I

    move-result v14

    .line 987
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 988
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 989
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual {v0, v1, v4, v2, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 990
    const/4 v4, -0x1

    move/from16 v0, p5

    invoke-static {v0, v4, v7}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v4

    const/16 v5, 0xff

    invoke-static {v5, v10}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v11

    .line 991
    const/4 v4, 0x0

    cmpg-float v4, v8, v4

    if-gtz v4, :cond_f9

    .line 992
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 1003
    :goto_c1
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/PorterDuffXfermode;

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v5, v6}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 1004
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1005
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1006
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 1007
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1008
    move-object/from16 v0, p1

    invoke-virtual {v0, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto/16 :goto_31

    .line 994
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

    .line 995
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

    .line 997
    const-wide/32 v6, 0xf4240

    rem-long v6, p6, v6

    long-to-float v5, v6

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    mul-float/2addr v5, v12

    const/high16 v6, 0x40000000    # 2.0f

    rem-float/2addr v5, v6

    .line 998
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sm:Landroid/graphics/Matrix;

    invoke-virtual {v6}, Landroid/graphics/Matrix;->reset()V

    .line 999
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sm:Landroid/graphics/Matrix;

    const/4 v7, 0x0

    move-object/from16 v0, p4

    iget v9, v0, Landroid/graphics/RectF;->top:F

    mul-float/2addr v5, v13

    mul-float/2addr v5, v8

    sub-float v5, v9, v5

    invoke-virtual {v6, v7, v5}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 1000
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sm:Landroid/graphics/Matrix;

    invoke-virtual {v4, v5}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 1001
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto/16 :goto_c1

    .line 959
    :pswitch_data_166
    .packed-switch 0x1
        :pswitch_32
        :pswitch_3e
        :pswitch_62
    .end packed-switch

    .line 995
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
    .line 746
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, p2

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 747
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, p3

    invoke-static {p3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 748
    const/4 v0, 0x0

    cmpg-float v0, v7, v0

    if-lez v0, :cond_2a

    const/4 v0, 0x0

    cmpg-float v0, v8, v0

    if-lez v0, :cond_2a

    ushr-int/lit8 v0, p6, 0x18

    if-nez v0, :cond_2b

    .line 761
    :cond_2a
    :goto_2a
    return-void

    .line 749
    :cond_2b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloG:Landroid/graphics/RadialGradient;

    if-eqz v0, :cond_33

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloCol:I

    if-eq v0, p6, :cond_5d

    .line 750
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

    .line 752
    iput p6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloCol:I

    .line 754
    :cond_5d
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloM:Landroid/graphics/Matrix;

    invoke-virtual {v0, v7, v8}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 755
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloM:Landroid/graphics/Matrix;

    invoke-virtual {v0, p2, p3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 756
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloG:Landroid/graphics/RadialGradient;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloM:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/RadialGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 757
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloG:Landroid/graphics/RadialGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 758
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    sub-float v1, p2, v7

    sub-float v2, p3, v8

    add-float v3, p2, v7

    add-float v4, p3, v8

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 759
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 760
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_2a

    .line 750
    :array_90
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static light(Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;I[B[BIZ)V
    .registers 30

    .prologue
    .line 650
    if-eqz p5, :cond_2b

    const v2, 0x3d75c28f    # 0.06f

    move v14, v2

    :goto_6
    if-eqz p5, :cond_30

    const v2, 0x3f7ae148    # 0.98f

    move v13, v2

    .line 651
    :goto_c
    if-eqz p5, :cond_35

    const v2, 0x3f1eb852    # 0.62f

    move v12, v2

    :goto_12
    if-eqz p5, :cond_3a

    const v2, 0x3f0ccccd    # 0.55f

    move v10, v2

    .line 652
    :goto_18
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v15, v2, p1

    .line 653
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    move/from16 v0, p4

    if-eq v2, v0, :cond_3f

    .line 700
    :goto_2a
    return-void

    .line 650
    :cond_2b
    const v2, 0x3e4ccccd    # 0.2f

    move v14, v2

    goto :goto_6

    :cond_30
    const v2, 0x3faccccd    # 1.35f

    move v13, v2

    goto :goto_c

    .line 651
    :cond_35
    const v2, 0x3ed70a3d    # 0.42f

    move v12, v2

    goto :goto_12

    :cond_3a
    const v2, 0x3f19999a    # 0.6f

    move v10, v2

    goto :goto_18

    .line 654
    :cond_3f
    invoke-virtual {v15}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {v15}, Landroid/graphics/Rect;->height()I

    move-result v9

    .line 658
    const/4 v3, 0x0

    .line 659
    if-nez p5, :cond_6c

    if-eqz p3, :cond_6c

    .line 660
    iget v2, v15, Landroid/graphics/Rect;->top:I

    :goto_4e
    iget v4, v15, Landroid/graphics/Rect;->bottom:I

    if-ge v2, v4, :cond_6c

    if-nez v3, :cond_6c

    .line 661
    iget v4, v15, Landroid/graphics/Rect;->left:I

    :goto_56
    iget v6, v15, Landroid/graphics/Rect;->right:I

    if-ge v4, v6, :cond_66

    .line 662
    mul-int v6, v2, p4

    add-int/2addr v6, v4

    aget-byte v6, p3, v6

    and-int/lit16 v6, v6, 0xff

    const/16 v7, 0x10

    if-le v6, v7, :cond_69

    const/4 v3, 0x1

    .line 660
    :cond_66
    add-int/lit8 v2, v2, 0x1

    goto :goto_4e

    .line 661
    :cond_69
    add-int/lit8 v4, v4, 0x1

    goto :goto_56

    :cond_6c
    move v11, v3

    .line 666
    mul-int v2, v5, v9

    new-array v3, v2, [I

    .line 667
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    iget v6, v15, Landroid/graphics/Rect;->left:I

    iget v7, v15, Landroid/graphics/Rect;->top:I

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 668
    mul-int v2, v5, v9

    new-array v8, v2, [I

    .line 669
    mul-int v2, v5, v9

    new-array v0, v2, [I

    move-object/from16 v16, v0

    .line 670
    const/4 v2, 0x0

    move v7, v2

    :goto_8a
    if-ge v7, v9, :cond_190

    .line 671
    const/4 v2, 0x0

    move v6, v2

    :goto_8e
    if-ge v6, v5, :cond_18b

    .line 672
    mul-int v2, v7, v5

    add-int v17, v2, v6

    .line 673
    iget v2, v15, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, v7

    mul-int v2, v2, p4

    iget v4, v15, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v4

    add-int/2addr v2, v6

    aget-byte v2, p2, v2

    and-int/lit16 v0, v2, 0xff

    move/from16 v18, v0

    .line 674
    if-eqz v11, :cond_117

    .line 675
    iget v2, v15, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, v7

    mul-int v2, v2, p4

    iget v4, v15, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v4

    add-int/2addr v2, v6

    aget-byte v2, p3, v2

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    const/high16 v4, 0x437f0000    # 255.0f

    div-float/2addr v2, v4

    .line 680
    const/high16 v4, 0x437f0000    # 255.0f

    const/high16 v19, 0x3f800000    # 1.0f

    const v20, 0x3e99999a    # 0.3f

    const v21, 0x3fb33333    # 1.4f

    const/high16 v22, 0x3f000000    # 0.5f

    move/from16 v0, v22

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v22

    mul-float v21, v21, v22

    add-float v20, v20, v21

    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->min(FF)F

    move-result v19

    mul-float v4, v4, v19

    float-to-int v4, v4

    .line 681
    const/high16 v19, 0x3f000000    # 0.5f

    cmpl-float v19, v2, v19

    if-lez v19, :cond_115

    const v19, 0x3e851eb8    # 0.26f

    const/high16 v20, 0x3f000000    # 0.5f

    sub-float v2, v2, v20

    const/high16 v20, 0x3f000000    # 0.5f

    div-float v2, v2, v20

    float-to-double v0, v2

    move-wide/from16 v20, v0

    const-wide v22, 0x3ff6666666666666L    # 1.4

    invoke-static/range {v20 .. v23}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v20

    move-wide/from16 v0, v20

    double-to-float v2, v0

    mul-float v2, v2, v19

    .line 682
    :goto_f5
    shl-int/lit8 v19, v18, 0x18

    shl-int/lit8 v20, v4, 0x10

    or-int v19, v19, v20

    shl-int/lit8 v20, v4, 0x8

    or-int v19, v19, v20

    or-int v4, v4, v19

    aput v4, v8, v17

    .line 683
    move/from16 v0, v18

    int-to-float v4, v0

    mul-float/2addr v2, v4

    float-to-int v2, v2

    shl-int/lit8 v2, v2, 0x18

    const v4, 0xffffff

    or-int/2addr v2, v4

    aput v2, v16, v17

    .line 671
    :goto_110
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    goto/16 :goto_8e

    .line 681
    :cond_115
    const/4 v2, 0x0

    goto :goto_f5

    .line 686
    :cond_117
    aget v2, v3, v17

    .line 687
    shr-int/lit8 v4, v2, 0x10

    and-int/lit16 v4, v4, 0xff

    shr-int/lit8 v19, v2, 0x8

    move/from16 v0, v19

    and-int/lit16 v0, v0, 0xff

    move/from16 v19, v0

    and-int/lit16 v2, v2, 0xff

    move/from16 v0, v19

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x437f0000    # 255.0f

    div-float v4, v2, v4

    .line 689
    if-eqz p5, :cond_189

    float-to-double v0, v4

    move-wide/from16 v20, v0

    const-wide/high16 v22, 0x3ff8000000000000L    # 1.5

    invoke-static/range {v20 .. v23}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v20

    move-wide/from16 v0, v20

    double-to-float v2, v0

    .line 690
    :goto_144
    const/high16 v19, 0x437f0000    # 255.0f

    const/16 v20, 0x0

    const/high16 v21, 0x3f800000    # 1.0f

    mul-float/2addr v2, v13

    add-float/2addr v2, v14

    move/from16 v0, v21

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    move/from16 v0, v20

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float v2, v2, v19

    float-to-int v2, v2

    .line 691
    const/16 v19, 0x0

    sub-float/2addr v4, v12

    move/from16 v0, v19

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    mul-float/2addr v4, v10

    .line 692
    shl-int/lit8 v19, v18, 0x18

    shl-int/lit8 v20, v2, 0x10

    or-int v19, v19, v20

    shl-int/lit8 v20, v2, 0x8

    or-int v19, v19, v20

    or-int v2, v2, v19

    aput v2, v8, v17

    .line 693
    move/from16 v0, v18

    int-to-float v2, v0

    const/high16 v18, 0x3f800000    # 1.0f

    move/from16 v0, v18

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    mul-float/2addr v2, v4

    float-to-int v2, v2

    shl-int/lit8 v2, v2, 0x18

    const v4, 0xffffff

    or-int/2addr v2, v4

    aput v2, v16, v17

    goto :goto_110

    :cond_189
    move v2, v4

    .line 689
    goto :goto_144

    .line 670
    :cond_18b
    add-int/lit8 v2, v7, 0x1

    move v7, v2

    goto/16 :goto_8a

    .line 696
    :cond_190
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shade:[Landroid/graphics/Bitmap;

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v9, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    aput-object v3, v2, p1

    .line 697
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shade:[Landroid/graphics/Bitmap;

    aget-object v2, v2, p1

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, v8

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 698
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheen:[Landroid/graphics/Bitmap;

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v9, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    aput-object v3, v2, p1

    .line 699
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheen:[Landroid/graphics/Bitmap;

    aget-object v2, v2, p1

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v3, v16

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    goto/16 :goto_2a
.end method

.method static load(Landroid/content/Context;Ljava/lang/String;Z)Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;
    .registers 30

    .prologue
    .line 558
    new-instance v18, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    invoke-direct/range {v18 .. v18}, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;-><init>()V

    .line 560
    :try_start_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "xems/deepwave/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz p2, :cond_5a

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

    move-object/from16 v0, v18

    iput-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    .line 561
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

    .line 562
    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_57

    if-nez v2, :cond_5d

    :cond_57
    move-object/from16 v2, v18

    .line 637
    :goto_59
    return-object v2

    .line 560
    :cond_5a
    const-string v2, "-classic.webp"

    goto :goto_1a

    .line 563
    :cond_5d
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 564
    mul-int v3, v5, v9

    new-array v3, v3, [I

    .line 565
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 566
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 567
    move-object/from16 v0, v18

    iput v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mw:I

    .line 568
    move-object/from16 v0, v18

    iput v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mh:I

    .line 569
    mul-int v2, v5, v9

    new-array v2, v2, [B

    move-object/from16 v0, v18

    iput-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->map:[B

    .line 570
    const/4 v2, 0x5

    new-array v8, v2, [[B

    .line 571
    mul-int v2, v5, v9

    new-array v0, v2, [B

    move-object/from16 v19, v0

    .line 572
    const/4 v2, 0x5

    new-array v0, v2, [D

    move-object/from16 v20, v0

    const/4 v2, 0x5

    new-array v0, v2, [D

    move-object/from16 v21, v0

    .line 573
    const/4 v2, 0x5

    new-array v0, v2, [I

    move-object/from16 v22, v0

    .line 574
    const/4 v2, 0x5

    new-array v0, v2, [I

    move-object/from16 v23, v0

    const/4 v2, 0x5

    new-array v0, v2, [I

    move-object/from16 v24, v0

    const/4 v2, 0x5

    new-array v0, v2, [I

    move-object/from16 v25, v0

    const/4 v2, 0x5

    new-array v0, v2, [I

    move-object/from16 v26, v0

    .line 575
    const v2, 0x7fffffff

    move-object/from16 v0, v23

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([II)V

    .line 576
    const v2, 0x7fffffff

    move-object/from16 v0, v24

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([II)V

    .line 577
    const/4 v2, -0x1

    move-object/from16 v0, v25

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([II)V

    .line 578
    const/4 v2, -0x1

    move-object/from16 v0, v26

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([II)V

    .line 581
    const-wide/16 v6, 0x0

    .line 582
    const/4 v2, 0x0

    .line 583
    const/4 v4, 0x0

    :goto_cf
    array-length v10, v3

    if-ge v4, v10, :cond_eb

    .line 584
    aget v10, v3, v4

    and-int/lit16 v10, v10, 0xff

    const/16 v11, 0x8

    if-le v10, v11, :cond_e8

    aget v10, v3, v4

    shr-int/lit8 v10, v10, 0x10

    and-int/lit16 v10, v10, 0xff

    if-eqz v10, :cond_e8

    .line 585
    rem-int v10, v4, v5

    int-to-double v10, v10

    add-double/2addr v6, v10

    .line 586
    add-int/lit8 v2, v2, 0x1

    .line 583
    :cond_e8
    add-int/lit8 v4, v4, 0x1

    goto :goto_cf

    .line 589
    :cond_eb
    if-lez v2, :cond_10a

    int-to-double v10, v2

    div-double/2addr v6, v10

    double-to-float v2, v6

    move v6, v2

    .line 590
    :goto_f1
    const-string v2, "front"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    .line 591
    const/4 v2, 0x0

    move v4, v2

    :goto_fb
    array-length v2, v3

    if-ge v4, v2, :cond_183

    .line 592
    aget v10, v3, v4

    .line 593
    and-int/lit16 v11, v10, 0xff

    .line 594
    const/16 v2, 0x8

    if-gt v11, v2, :cond_110

    .line 591
    :cond_106
    :goto_106
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_fb

    .line 589
    :cond_10a
    int-to-float v2, v5

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    move v6, v2

    goto :goto_f1

    .line 595
    :cond_110
    rem-int v2, v4, v5

    int-to-float v2, v2

    cmpg-float v2, v2, v6

    if-gez v2, :cond_17f

    const/4 v2, 0x1

    .line 596
    :goto_118
    shr-int/lit8 v12, v10, 0x10

    and-int/lit16 v12, v12, 0xff

    if-eqz v7, :cond_121

    if-nez v2, :cond_181

    const/4 v2, 0x1

    :cond_121
    :goto_121
    invoke-static {v12, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneOfIdx(IZ)I

    move-result v2

    .line 597
    if-ltz v2, :cond_106

    .line 598
    aget-object v12, v8, v2

    if-nez v12, :cond_131

    mul-int v12, v5, v9

    new-array v12, v12, [B

    aput-object v12, v8, v2

    .line 599
    :cond_131
    aget-object v12, v8, v2

    int-to-byte v11, v11

    aput-byte v11, v12, v4

    .line 600
    shr-int/lit8 v10, v10, 0x8

    and-int/lit16 v10, v10, 0xff

    int-to-byte v10, v10

    aput-byte v10, v19, v4

    .line 601
    move-object/from16 v0, v18

    iget-object v10, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->map:[B

    add-int/lit8 v11, v2, 0x1

    int-to-byte v11, v11

    aput-byte v11, v10, v4

    .line 602
    rem-int v10, v4, v5

    div-int v11, v4, v5

    .line 603
    aget-wide v12, v20, v2

    int-to-double v14, v10

    add-double/2addr v12, v14

    aput-wide v12, v20, v2

    .line 604
    aget-wide v12, v21, v2

    int-to-double v14, v11

    add-double/2addr v12, v14

    aput-wide v12, v21, v2

    .line 605
    aget v12, v22, v2

    add-int/lit8 v12, v12, 0x1

    aput v12, v22, v2

    .line 606
    aget v12, v23, v2

    if-ge v10, v12, :cond_162

    aput v10, v23, v2

    .line 607
    :cond_162
    aget v12, v25, v2

    if-le v10, v12, :cond_168

    aput v10, v25, v2

    .line 608
    :cond_168
    aget v10, v24, v2

    if-ge v11, v10, :cond_16e

    aput v11, v24, v2

    .line 609
    :cond_16e
    aget v10, v26, v2

    if-le v11, v10, :cond_106

    aput v11, v26, v2
    :try_end_174
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_174} :catch_175

    goto :goto_106

    .line 634
    :catch_175
    move-exception v2

    .line 635
    const-string v3, "DwArt.body"

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_17b
    move-object/from16 v2, v18

    .line 637
    goto/16 :goto_59

    .line 595
    :cond_17f
    const/4 v2, 0x0

    goto :goto_118

    .line 596
    :cond_181
    const/4 v2, 0x0

    goto :goto_121

    .line 611
    :cond_183
    const/4 v2, 0x0

    move v3, v2

    :goto_185
    const/4 v2, 0x5

    if-ge v3, v2, :cond_17b

    .line 612
    :try_start_188
    aget-object v2, v8, v3

    if-eqz v2, :cond_192

    aget v2, v22, v3

    const/16 v4, 0x32

    if-ge v2, v4, :cond_196

    .line 611
    :cond_192
    :goto_192
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_185

    .line 613
    :cond_196
    aget-object v2, v8, v3

    const/4 v4, 0x1

    invoke-static {v2, v5, v9, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->blur([BIII)[B

    move-result-object v2

    aput-object v2, v8, v3

    .line 614
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->cx:[F

    aget-wide v6, v20, v3

    aget v4, v22, v3

    int-to-double v10, v4

    div-double/2addr v6, v10

    double-to-float v4, v6

    aput v4, v2, v3

    .line 615
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->cy:[F

    aget-wide v6, v21, v3

    aget v4, v22, v3

    int-to-double v10, v4

    div-double/2addr v6, v10

    double-to-float v4, v6

    aput v4, v2, v3

    .line 616
    const/4 v2, 0x4

    div-int/lit8 v4, v5, 0x3c

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 617
    new-instance v4, Landroid/graphics/Rect;

    aget v6, v23, v3

    aget v7, v24, v3

    aget v10, v25, v3

    add-int/lit8 v10, v10, 0x1

    aget v11, v26, v3

    add-int/lit8 v11, v11, 0x1

    invoke-direct {v4, v6, v7, v10, v11}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 618
    new-instance v6, Landroid/graphics/Rect;

    const/4 v7, 0x0

    iget v10, v4, Landroid/graphics/Rect;->left:I

    mul-int/lit8 v11, v2, 0x2

    sub-int/2addr v10, v11

    invoke-static {v7, v10}, Ljava/lang/Math;->max(II)I

    move-result v7

    const/4 v10, 0x0

    iget v11, v4, Landroid/graphics/Rect;->top:I

    mul-int/lit8 v12, v2, 0x2

    sub-int/2addr v11, v12

    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v10

    iget v11, v4, Landroid/graphics/Rect;->right:I

    mul-int/lit8 v12, v2, 0x2

    add-int/2addr v11, v12

    .line 619
    invoke-static {v5, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    iget v12, v4, Landroid/graphics/Rect;->bottom:I

    mul-int/lit8 v13, v2, 0x2

    add-int/2addr v12, v13

    invoke-static {v9, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    invoke-direct {v6, v7, v10, v11, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 620
    move-object/from16 v0, v18

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aput-object v4, v7, v3

    .line 621
    move-object/from16 v0, v18

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->gbox:[Landroid/graphics/Rect;

    aput-object v6, v7, v3

    .line 622
    move-object/from16 v0, v18

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    aget-object v10, v8, v3

    invoke-static {v10, v5, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->cut([BILandroid/graphics/Rect;)[B

    move-result-object v10

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v11

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-static {v10, v11, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->alphaBitmap([BII)Landroid/graphics/Bitmap;

    move-result-object v4

    aput-object v4, v7, v3

    .line 623
    aget-object v4, v8, v3

    invoke-static {v4, v5, v6}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->cut([BILandroid/graphics/Rect;)[B

    move-result-object v4

    .line 624
    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v7

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v10

    invoke-static {v4, v7, v10, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->blur([BIII)[B

    move-result-object v4

    .line 626
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-ne v2, v5, :cond_27e

    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-ne v2, v9, :cond_27e

    .line 627
    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v7

    mul-int/2addr v2, v7

    new-array v11, v2, [I

    .line 628
    move-object/from16 v0, v18

    iget-object v10, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    const/4 v12, 0x0

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v13

    iget v14, v6, Landroid/graphics/Rect;->left:I

    iget v15, v6, Landroid/graphics/Rect;->top:I

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v16

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v17

    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 629
    const/4 v2, 0x0

    :goto_26a
    array-length v7, v4

    if-ge v2, v7, :cond_27e

    aget-byte v7, v4, v2

    and-int/lit16 v7, v7, 0xff

    aget v10, v11, v2

    ushr-int/lit8 v10, v10, 0x18

    mul-int/2addr v7, v10

    div-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    aput-byte v7, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_26a

    .line 631
    :cond_27e
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->glow:[Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v7

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v6

    invoke-static {v4, v7, v6}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->alphaBitmap([BII)Landroid/graphics/Bitmap;

    move-result-object v4

    aput-object v4, v2, v3

    .line 632
    aget-object v12, v8, v3

    move-object/from16 v10, v18

    move v11, v3

    move-object/from16 v13, v19

    move v14, v5

    move/from16 v15, p2

    invoke-static/range {v10 .. v15}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->light(Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;I[B[BIZ)V
    :try_end_29d
    .catch Ljava/lang/Throwable; {:try_start_188 .. :try_end_29d} :catch_175

    goto/16 :goto_192
.end method

.method private static shrink(Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;F)V
    .registers 5

    .prologue
    .line 913
    const/high16 v0, 0x44fa0000    # 2000.0f

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 914
    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sk:I

    if-ne v1, v0, :cond_10

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->artS:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_10

    .line 923
    :cond_f
    return-void

    .line 915
    :cond_10
    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sk:I

    .line 916
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-static {v0, p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->artS:Landroid/graphics/Bitmap;

    .line 917
    const/4 v0, 0x0

    :goto_1b
    const/4 v1, 0x5

    if-ge v0, v1, :cond_f

    .line 918
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->maskS:[Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v0

    invoke-static {v2, p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v1, v0

    .line 919
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->glowS:[Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->glow:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v0

    invoke-static {v2, p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v1, v0

    .line 920
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shadeS:[Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shade:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v0

    invoke-static {v2, p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v1, v0

    .line 921
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheenS:[Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheen:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v0

    invoke-static {v2, p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v1, v0

    .line 917
    add-int/lit8 v0, v0, 0x1

    goto :goto_1b
.end method

.method private tint(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/PorterDuff$Mode;)V
    .registers 11

    .prologue
    const/4 v4, 0x0

    .line 934
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 935
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/high16 v2, -0x1000000

    or-int/2addr v2, p4

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 936
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    ushr-int/lit8 v1, p4, 0x18

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 937
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    invoke-direct {v1, p5}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 938
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v4, p3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 939
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 940
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 941
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 942
    return-void
.end method

.method static zoneColor(ZF)I
    .registers 10

    .prologue
    .line 417
    if-eqz p0, :cond_25

    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->GAMUT_F:[I

    .line 418
    :goto_4
    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 419
    const/4 v2, 0x0

    aget v2, v0, v2

    const/4 v3, 0x1

    aget v0, v0, v3

    float-to-double v4, v1

    const-wide v6, 0x3ff4cccccccccccdL    # 1.3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-float v1, v4

    invoke-static {v2, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v0

    return v0

    .line 417
    :cond_25
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->GAMUT_M:[I

    goto :goto_4
.end method

.method static zoneOfIdx(IZ)I
    .registers 6

    .prologue
    const/4 v2, 0x4

    const/4 v1, 0x3

    const/4 v0, 0x2

    .line 642
    if-ne p0, v0, :cond_7

    const/4 v0, 0x0

    .line 645
    :cond_6
    :goto_6
    return v0

    .line 643
    :cond_7
    const/16 v3, 0x9

    if-eq p0, v3, :cond_11

    if-eq p0, v1, :cond_11

    const/16 v3, 0xa

    if-ne p0, v3, :cond_15

    :cond_11
    if-eqz p1, :cond_6

    const/4 v0, 0x1

    goto :goto_6

    .line 644
    :cond_15
    if-ne p0, v2, :cond_1d

    if-eqz p1, :cond_1b

    move v0, v1

    goto :goto_6

    :cond_1b
    move v0, v2

    goto :goto_6

    .line 645
    :cond_1d
    const/4 v0, -0x1

    goto :goto_6
.end method


# virtual methods
.method figRect(ILandroid/graphics/RectF;)Z
    .registers 9

    .prologue
    .line 1063
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    aget-object v0, v0, p1

    .line 1064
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

    .line 1066
    :goto_14
    return v0

    .line 1065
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

    .line 1066
    const/4 v0, 0x1

    goto :goto_14
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .prologue
    .line 724
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 725
    const/4 v0, 0x0

    sput-boolean v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figShown:Z

    .line 726
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 23

    .prologue
    .line 819
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    if-nez v2, :cond_3e

    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 821
    :cond_f
    :goto_f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    .line 822
    const/4 v2, 0x0

    :goto_14
    const/4 v3, 0x5

    if-ge v2, v3, :cond_50

    .line 823
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    const/4 v4, 0x0

    aput-boolean v4, v3, v2

    .line 824
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    const/4 v4, 0x0

    aput-boolean v4, v3, v2

    .line 825
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    const/4 v4, 0x0

    aput v4, v3, v2

    .line 826
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->level:[I

    const/4 v4, -0x1

    aput v4, v3, v2

    .line 822
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 820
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

    .line 828
    :cond_50
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->flow:Z

    .line 829
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    const/4 v3, 0x0

    iput v3, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->mode:I

    .line 830
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->source:Lcom/isaigu/gymapp/bodytech/DwArt$Source;

    if-eqz v2, :cond_6f

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->source:Lcom/isaigu/gymapp/bodytech/DwArt$Source;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    invoke-interface {v2, v3, v14, v15}, Lcom/isaigu/gymapp/bodytech/DwArt$Source;->fill(Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;J)V

    .line 831
    :cond_6f
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getWidth()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getHeight()I

    move-result v16

    .line 832
    int-to-float v3, v2

    const v4, 0x3ca3d70a    # 0.02f

    mul-float v17, v3, v4

    .line 833
    int-to-float v3, v2

    sub-float v3, v3, v17

    const/high16 v4, 0x40000000    # 2.0f

    div-float v18, v3, v4

    .line 834
    const/4 v9, 0x0

    .line 836
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getLocationInWindow([I)V

    .line 837
    sget-object v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-nez v3, :cond_ca

    sget-object v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    const/4 v5, 0x1

    aget v4, v4, v5

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-nez v3, :cond_ca

    sget-object v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    int-to-float v4, v2

    cmpl-float v3, v3, v4

    if-nez v3, :cond_ca

    sget-object v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    move/from16 v0, v16

    int-to-float v4, v0

    cmpl-float v3, v3, v4

    if-nez v3, :cond_ca

    sget-boolean v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figShown:Z

    if-nez v3, :cond_fe

    .line 838
    :cond_ca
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

    add-int v6, v6, v16

    int-to-float v6, v6

    invoke-virtual {v3, v4, v5, v2, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 839
    const/4 v2, 0x1

    sput-boolean v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figShown:Z

    .line 840
    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->live:Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    if-eqz v2, :cond_fe

    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->live:Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->invalidate()V

    .line 842
    :cond_fe
    const/4 v2, 0x0

    move v13, v2

    :goto_100
    const/4 v2, 0x2

    if-ge v13, v2, :cond_3a2

    .line 843
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    aget-object v19, v2, v13

    .line 844
    if-eqz v19, :cond_3e6

    move-object/from16 v0, v19

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    if-nez v2, :cond_117

    move v8, v9

    .line 842
    :cond_112
    :goto_112
    add-int/lit8 v2, v13, 0x1

    move v13, v2

    move v9, v8

    goto :goto_100

    .line 845
    :cond_117
    move-object/from16 v0, v19

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v18, v2

    move/from16 v0, v16

    int-to-float v3, v0

    move-object/from16 v0, v19

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v20

    .line 846
    move-object/from16 v0, v19

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v20

    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v20

    .line 847
    int-to-float v4, v13

    add-float v5, v18, v17

    mul-float/2addr v4, v5

    sub-float v5, v18, v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 848
    move/from16 v0, v16

    int-to-float v5, v0

    sub-float/2addr v5, v3

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    .line 849
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fx:[F

    aput v4, v6, v13

    .line 850
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fy:[F

    aput v5, v6, v13

    .line 851
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    aput v20, v6, v13

    .line 852
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    add-float/2addr v2, v4

    add-float/2addr v3, v5

    invoke-virtual {v6, v4, v5, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 853
    invoke-static/range {v19 .. v20}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->shrink(Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;F)V

    .line 856
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->look:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1a6

    const/4 v2, 0x1

    move v11, v2

    .line 857
    :goto_181
    const/4 v2, 0x0

    move v10, v2

    :goto_183
    const/4 v2, 0x5

    if-ge v10, v2, :cond_20f

    .line 858
    move-object/from16 v0, v19

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v2, v2, v10

    if-eqz v2, :cond_1a2

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    aget-boolean v2, v2, v10

    if-eqz v2, :cond_1a2

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v2, v2, v10

    if-eqz v2, :cond_1a9

    .line 857
    :cond_1a2
    :goto_1a2
    add-int/lit8 v2, v10, 0x1

    move v10, v2

    goto :goto_183

    .line 856
    :cond_1a6
    const/4 v2, 0x0

    move v11, v2

    goto :goto_181

    .line 859
    :cond_1a9
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v3, v3, v10

    move-object/from16 v0, p0

    move/from16 v1, v20

    invoke-direct {v0, v2, v1, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;

    move-result-object v3

    .line 860
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v4, 0x3f733333    # 0.95f

    mul-float v7, v2, v4

    .line 861
    if-eqz v11, :cond_20c

    const/16 v2, 0x22

    :goto_1d0
    int-to-float v2, v2

    const v4, 0x3f266666    # 0.65f

    const v5, 0x3eb33333    # 0.35f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    aget v6, v6, v10

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    mul-float/2addr v2, v4

    float-to-int v2, v2

    .line 862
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

    aget v8, v8, v10

    invoke-static {v3, v8}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneColor(ZF)I

    move-result v3

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v8

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v8}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->halo(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_1a2

    .line 861
    :cond_20c
    const/16 v2, 0x2a

    goto :goto_1d0

    .line 864
    :cond_20f
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 865
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 866
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 867
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 868
    move-object/from16 v0, v19

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->artS:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 869
    const/4 v2, 0x0

    move v12, v2

    move v8, v9

    :goto_245
    const/4 v2, 0x5

    if-ge v12, v2, :cond_112

    .line 870
    move-object/from16 v0, v19

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v12

    if-nez v2, :cond_256

    move v2, v8

    .line 869
    :goto_251
    add-int/lit8 v3, v12, 0x1

    move v12, v3

    move v8, v2

    goto :goto_245

    .line 871
    :cond_256
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v2, v2, v12

    if-eqz v2, :cond_295

    .line 872
    move-object/from16 v0, v19

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->maskS:[Landroid/graphics/Bitmap;

    aget-object v4, v2, v12

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v3, v3, v12

    move-object/from16 v0, p0

    move/from16 v1, v20

    invoke-direct {v0, v2, v1, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;

    move-result-object v5

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v2, :cond_293

    const/high16 v2, -0x1000000

    :goto_282
    const/16 v3, 0x70

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tint(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/PorterDuff$Mode;)V

    move v2, v8

    .line 873
    goto :goto_251

    .line 872
    :cond_293
    const/4 v2, -0x1

    goto :goto_282

    .line 875
    :cond_295
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    aget-boolean v2, v2, v12

    if-nez v2, :cond_2a1

    move v2, v8

    goto :goto_251

    .line 876
    :cond_2a1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    aget v10, v2, v12

    .line 877
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    invoke-static {v2, v10}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneColor(ZF)I

    move-result v9

    .line 882
    const/high16 v3, 0x437f0000    # 255.0f

    if-eqz v11, :cond_37d

    const/high16 v2, 0x3f000000    # 0.5f

    const v4, 0x3e8f5c29    # 0.28f

    mul-float/2addr v4, v10

    add-float/2addr v2, v4

    :goto_2bc
    mul-float/2addr v2, v3

    float-to-int v2, v2

    .line 883
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, v19

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v4, v4, v12

    move-object/from16 v0, p0

    move/from16 v1, v20

    invoke-direct {v0, v3, v1, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;

    move-result-object v5

    .line 884
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shade:[Landroid/graphics/Bitmap;

    aget-object v3, v3, v12

    if-eqz v3, :cond_387

    .line 885
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/high16 v6, -0x1000000

    or-int/2addr v6, v9

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v6, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 886
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 887
    move-object/from16 v0, v19

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shadeS:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v12

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 888
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 889
    move-object/from16 v0, v19

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheenS:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v12

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 890
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 896
    :goto_321
    move-object/from16 v0, v19

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->glowS:[Landroid/graphics/Bitmap;

    aget-object v4, v2, v12

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->gbox:[Landroid/graphics/Rect;

    aget-object v3, v3, v12

    move-object/from16 v0, p0

    move/from16 v1, v20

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

    .line 898
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->flow:Z

    if-eqz v2, :cond_3e3

    .line 899
    move-object/from16 v0, v19

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->maskS:[Landroid/graphics/Bitmap;

    aget-object v4, v2, v12

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v3, v3, v12

    move-object/from16 v0, p0

    move/from16 v1, v20

    invoke-direct {v0, v2, v1, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;

    move-result-object v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move v7, v9

    move-wide v8, v14

    invoke-direct/range {v2 .. v10}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->flow(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/RectF;IJF)V

    .line 900
    const/4 v2, 0x1

    goto/16 :goto_251

    .line 882
    :cond_37d
    const v2, 0x3f0f5c29    # 0.56f

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v4, v10

    add-float/2addr v2, v4

    goto/16 :goto_2bc

    .line 892
    :cond_387
    move-object/from16 v0, v19

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->maskS:[Landroid/graphics/Bitmap;

    aget-object v4, v2, v12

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

    goto :goto_321

    .line 904
    :cond_3a2
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 905
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 906
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pills:Z

    if-eqz v2, :cond_3bb

    invoke-direct/range {p0 .. p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->drawPills(Landroid/graphics/Canvas;)V

    .line 907
    :cond_3bb
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->draw(Landroid/graphics/Canvas;)V

    .line 908
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->source:Lcom/isaigu/gymapp/bodytech/DwArt$Source;

    if-eqz v2, :cond_3df

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->isShown()Z

    move-result v2

    if-eqz v2, :cond_3df

    if-eqz v9, :cond_3e0

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->frameMs(Landroid/content/Context;)J

    move-result-wide v2

    :goto_3da
    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->postInvalidateDelayed(J)V

    .line 909
    :cond_3df
    return-void

    .line 908
    :cond_3e0
    const-wide/16 v2, 0x78

    goto :goto_3da

    :cond_3e3
    move v2, v8

    goto/16 :goto_251

    :cond_3e6
    move v8, v9

    goto/16 :goto_112
.end method

.method protected onLayout(ZIIII)V
    .registers 13

    .prologue
    const/4 v4, 0x0

    const/4 v6, 0x1

    .line 731
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    .line 732
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getLocationInWindow([I)V

    .line 733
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

    .line 734
    sput-boolean v6, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figShown:Z

    .line 735
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->live:Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    if-eqz v0, :cond_34

    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->live:Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->invalidate()V

    .line 736
    :cond_34
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9

    .prologue
    const/4 v6, 0x2

    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 1071
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 1072
    if-nez v2, :cond_3d

    move v2, v1

    .line 1074
    :goto_a
    if-ge v2, v6, :cond_37

    .line 1075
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

    .line 1076
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->down(Landroid/graphics/RectF;FF)V

    .line 1103
    :cond_33
    :goto_33
    return v0

    .line 1074
    :cond_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 1080
    :cond_37
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tap:Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;

    if-nez v2, :cond_33

    move v0, v1

    goto :goto_33

    .line 1082
    :cond_3d
    if-ne v2, v6, :cond_4d

    .line 1083
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->move(FF)V

    goto :goto_33

    .line 1086
    :cond_4d
    const/4 v3, 0x3

    if-ne v2, v3, :cond_56

    .line 1087
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->cancel()V

    goto :goto_33

    .line 1090
    :cond_56
    if-ne v2, v0, :cond_66

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->active()Z

    move-result v3

    if-eqz v3, :cond_66

    .line 1091
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->cancel()V

    goto :goto_33

    .line 1094
    :cond_66
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tap:Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;

    if-nez v3, :cond_6c

    move v0, v1

    goto :goto_33

    .line 1095
    :cond_6c
    if-ne v2, v0, :cond_33

    .line 1096
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneAt(FF)I

    move-result v1

    .line 1097
    if-ltz v1, :cond_33

    .line 1098
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->performClick()Z

    .line 1099
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tap:Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;

    invoke-interface {v2, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;->onZone(I)V

    goto :goto_33
.end method

.method public performClick()Z
    .registers 2

    .prologue
    .line 1108
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method relook()V
    .registers 3

    .prologue
    .line 527
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    .line 528
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sexKey:Ljava/lang/String;

    .line 529
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 530
    return-void
.end method

.method setOnZone(Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;)V
    .registers 2

    .prologue
    .line 554
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tap:Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;

    .line 555
    return-void
.end method

.method setSex(Z)V
    .registers 10

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 514
    if-eqz p1, :cond_1b

    const-string v0, "female"

    .line 515
    :goto_6
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/FigureLook;->get(Landroid/content/Context;)I

    move-result v4

    .line 516
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sexKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->look:I

    if-ne v4, v1, :cond_1e

    .line 523
    :goto_1a
    return-void

    .line 514
    :cond_1b
    const-string v0, "male"

    goto :goto_6

    .line 517
    :cond_1e
    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sexKey:Ljava/lang/String;

    .line 518
    iput v4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->look:I

    .line 519
    iput-boolean p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    .line 520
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

    .line 521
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

    .line 522
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->invalidate()V

    goto :goto_1a

    :cond_6c
    move v1, v3

    .line 520
    goto :goto_40
.end method

.method setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V
    .registers 2

    .prologue
    .line 549
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->source:Lcom/isaigu/gymapp/bodytech/DwArt$Source;

    .line 550
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->invalidate()V

    .line 551
    return-void
.end method

.method zoneAt(FF)I
    .registers 14

    .prologue
    .line 1042
    const/4 v0, 0x0

    move v3, v0

    :goto_2
    const/4 v0, 0x2

    if-ge v3, v0, :cond_6d

    .line 1043
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    aget-object v4, v0, v3

    .line 1044
    if-eqz v4, :cond_18

    iget-object v0, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->map:[B

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    aget v0, v0, v3

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1c

    .line 1042
    :cond_18
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_2

    .line 1045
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

    .line 1047
    const/4 v0, -0x1

    .line 1048
    const/16 v1, -0xc

    move v2, v1

    :goto_38
    const/16 v1, 0xc

    if-gt v2, v1, :cond_6a

    if-gez v0, :cond_6a

    .line 1049
    const/16 v1, -0xc

    :goto_40
    const/16 v7, 0xc

    if-gt v1, v7, :cond_66

    if-gez v0, :cond_66

    .line 1050
    add-int v7, v5, v1

    add-int v8, v6, v2

    .line 1051
    if-ltz v7, :cond_56

    if-ltz v8, :cond_56

    iget v9, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mw:I

    if-ge v7, v9, :cond_56

    iget v9, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mh:I

    if-lt v8, v9, :cond_59

    .line 1049
    :cond_56
    :goto_56
    add-int/lit8 v1, v1, 0x6

    goto :goto_40

    .line 1052
    :cond_59
    iget-object v9, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->map:[B

    iget v10, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mw:I

    mul-int/2addr v8, v10

    add-int/2addr v7, v8

    aget-byte v7, v9, v7

    .line 1053
    if-lez v7, :cond_56

    add-int/lit8 v0, v7, -0x1

    goto :goto_56

    .line 1048
    :cond_66
    add-int/lit8 v1, v2, 0x6

    move v2, v1

    goto :goto_38

    .line 1056
    :cond_6a
    if-ltz v0, :cond_18

    .line 1058
    :goto_6c
    return v0

    :cond_6d
    const/4 v0, -0x1

    goto :goto_6c
.end method
