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

    .line 411
    new-array v0, v1, [I

    fill-array-data v0, :array_1e

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->GAMUT_F:[I

    .line 412
    new-array v0, v1, [I

    fill-array-data v0, :array_26

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->GAMUT_M:[I

    .line 532
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->CACHE:Ljava/util/HashMap;

    .line 708
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->FIG:Landroid/graphics/RectF;

    return-void

    .line 411
    :array_1e
    .array-data 4
        -0x758401
        -0x1ab73c
    .end array-data

    .line 412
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

    .line 506
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 468
    new-array v0, v3, [Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    .line 469
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    invoke-direct {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    .line 470
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    .line 471
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    .line 472
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    .line 473
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    .line 474
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zd:Landroid/graphics/RectF;

    .line 475
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    .line 476
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sm:Landroid/graphics/Matrix;

    .line 477
    new-array v0, v3, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fx:[F

    new-array v0, v3, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fy:[F

    new-array v0, v3, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    .line 479
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    .line 481
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->look:I

    .line 482
    new-instance v0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Relook;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Relook;-><init>(Lcom/isaigu/gymapp/bodytech/DwArt$Body;)V

    invoke-direct {v0, p0, v1}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;-><init>(Landroid/view/View;Lcom/isaigu/gymapp/bodytech/FigureLook$OnLook;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    .line 486
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pills:Z

    .line 710
    new-array v0, v3, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    .line 728
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloPaint:Landroid/graphics/Paint;

    .line 729
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloM:Landroid/graphics/Matrix;

    .line 507
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    .line 508
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 509
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 510
    return-void
.end method

.method static alphaBitmap([BII)Landroid/graphics/Bitmap;
    .registers 11

    .prologue
    const/4 v2, 0x0

    .line 760
    mul-int v0, p1, p2

    new-array v1, v0, [I

    move v0, v2

    .line 761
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

    .line 762
    :cond_18
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    move v3, p1

    move v4, v2

    move v5, v2

    move v6, p1

    move v7, p2

    .line 763
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 764
    return-object v0
.end method

.method private at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;
    .registers 10

    .prologue
    .line 755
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

    .line 756
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zd:Landroid/graphics/RectF;

    return-object v0
.end method

.method static blur([BIII)[B
    .registers 13

    .prologue
    const/4 v1, 0x0

    .line 769
    mul-int v0, p1, p2

    new-array v4, v0, [I

    move v3, v1

    .line 770
    :goto_6
    if-ge v3, p2, :cond_52

    .line 772
    mul-int v5, v3, p1

    .line 773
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

    .line 774
    :goto_22
    if-ge v0, p1, :cond_4e

    .line 775
    add-int v6, v5, v0

    mul-int/lit8 v7, p3, 0x2

    add-int/lit8 v7, v7, 0x1

    div-int v7, v2, v7

    aput v7, v4, v6

    .line 776
    sub-int v6, v0, p3

    add-int v7, v0, p3

    add-int/lit8 v7, v7, 0x1

    .line 777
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

    .line 774
    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 770
    :cond_4e
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_6

    .line 780
    :cond_52
    mul-int v0, p1, p2

    new-array v5, v0, [B

    move v3, v1

    .line 781
    :goto_57
    if-ge v3, p1, :cond_aa

    .line 783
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

    .line 784
    :goto_70
    if-ge v0, p2, :cond_a6

    .line 785
    mul-int/lit8 v6, p3, 0x2

    add-int/lit8 v6, v6, 0x1

    div-int v6, v2, v6

    .line 786
    mul-int v7, v0, p1

    add-int/2addr v7, v3

    const/16 v8, 0xff

    mul-int/lit8 v6, v6, 0x3

    div-int/lit8 v6, v6, 0x2

    invoke-static {v8, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-byte v6, v6

    aput-byte v6, v5, v7

    .line 787
    sub-int v6, v0, p3

    add-int v7, v0, p3

    add-int/lit8 v7, v7, 0x1

    .line 788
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

    .line 784
    add-int/lit8 v0, v0, 0x1

    goto :goto_70

    .line 781
    :cond_a6
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_57

    .line 791
    :cond_aa
    return-object v5
.end method

.method static declared-synchronized cached(Landroid/content/Context;Ljava/lang/String;Z)Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;
    .registers 8

    .prologue
    .line 535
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

    .line 536
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->CACHE:Ljava/util/HashMap;

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    .line 537
    if-eqz v0, :cond_26

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    if-nez v1, :cond_60

    .line 539
    :cond_26
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->CACHE:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 540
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

    .line 535
    :catchall_4a
    move-exception v0

    monitor-exit v2

    throw v0

    :cond_4d
    :try_start_4d
    const-string v0, "/classic"

    goto :goto_10

    .line 540
    :cond_50
    const-string v1, "/classic"

    goto :goto_40

    .line 541
    :cond_53
    invoke-static {p0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->load(Landroid/content/Context;Ljava/lang/String;Z)Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    move-result-object v0

    .line 542
    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_60

    sget-object v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->CACHE:Ljava/util/HashMap;

    invoke-virtual {v1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_60
    .catchall {:try_start_4d .. :try_end_60} :catchall_4a

    .line 544
    :cond_60
    monitor-exit v2

    return-object v0
.end method

.method static cut([BILandroid/graphics/Rect;)[B
    .registers 8

    .prologue
    .line 700
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v1, v0, [B

    .line 701
    const/4 v0, 0x0

    :goto_c
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-ge v0, v2, :cond_28

    .line 702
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

    .line 701
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    .line 704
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
    .line 795
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 797
    :try_start_8
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 798
    const/4 v2, 0x0

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 799
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v2, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 800
    iput-boolean p2, v0, Landroid/graphics/BitmapFactory$Options;->inPremultiplied:Z

    .line 801
    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1a
    .catchall {:try_start_8 .. :try_end_1a} :catchall_1f

    move-result-object v0

    .line 803
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 801
    return-object v0

    .line 803
    :catchall_1f
    move-exception v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 804
    throw v0
.end method

.method private drawPills(Landroid/graphics/Canvas;)V
    .registers 16

    .prologue
    .line 1002
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v3, v0, Landroid/util/DisplayMetrics;->density:F

    .line 1003
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    const/high16 v1, 0x41500000    # 13.0f

    mul-float/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1005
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

    .line 1006
    array-length v5, v4

    const/4 v0, 0x0

    move v2, v0

    :goto_45
    if-ge v2, v5, :cond_19d

    aget-object v0, v4, v2

    .line 1007
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    const/4 v6, 0x0

    aget v6, v0, v6

    aget-object v1, v1, v6

    .line 1008
    const/4 v6, 0x1

    aget v6, v0, v6

    .line 1009
    if-eqz v1, :cond_5b

    iget-object v7, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    aget-object v7, v7, v6

    if-nez v7, :cond_5f

    .line 1006
    :cond_5b
    :goto_5b
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_45

    .line 1010
    :cond_5f
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    aget-boolean v7, v7, v6

    if-nez v7, :cond_6f

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v7, v7, v6

    if-eqz v7, :cond_5b

    .line 1011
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

    .line 1012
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

    .line 1013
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

    .line 1015
    :goto_b6
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 1016
    const/high16 v9, 0x41d00000    # 26.0f

    mul-float/2addr v9, v3

    const/high16 v10, 0x41b00000    # 22.0f

    mul-float/2addr v10, v3

    add-float/2addr v1, v10

    .line 1017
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

    .line 1018
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1019
    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v1, :cond_183

    const v1, -0x33f9edd7    # -3.5145892E7f

    :goto_ef
    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1020
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v9, v10

    const/high16 v11, 0x40000000    # 2.0f

    div-float v11, v9, v11

    iget-object v12, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v10, v11, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1021
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1022
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    const v10, 0x3f99999a    # 1.2f

    mul-float/2addr v10, v3

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1023
    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v1, v1, v6

    if-eqz v1, :cond_188

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    :goto_11f
    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1024
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v9, v10

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v9, v11

    iget-object v11, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pill:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v10, v9, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1025
    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v1, v1, v6

    if-eqz v1, :cond_198

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    :goto_13e
    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1026
    const/high16 v1, 0x40900000    # 4.5f

    mul-float/2addr v1, v3

    add-float/2addr v1, v8

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->txt:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v7, v1, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_5b

    .line 1014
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

    .line 1019
    :cond_183
    const v1, -0x19000001

    goto/16 :goto_ef

    .line 1023
    :cond_188
    iget-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    const v11, 0x3eb33333    # 0.35f

    invoke-static {v1, v11}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneColor(ZF)I

    move-result v1

    const/16 v11, 0xcc

    invoke-static {v1, v11}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v1

    goto :goto_11f

    .line 1025
    :cond_198
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_13e

    .line 1028
    :cond_19d
    return-void

    .line 1005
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
    .line 920
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/bodytech/FigureLook;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private flow(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/RectF;IJF)V
    .registers 27

    .prologue
    .line 944
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->mode:I

    .line 948
    const v7, 0x3eb33333    # 0.35f

    .line 949
    packed-switch v4, :pswitch_data_166

    .line 969
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->height()F

    move-result v4

    const v5, 0x3e4ccccd    # 0.2f

    mul-float v8, v4, v5

    .line 970
    const/high16 v4, 0x41f00000    # 30.0f

    const/high16 v5, 0x428c0000    # 70.0f

    mul-float v5, v5, p8

    add-float/2addr v4, v5

    float-to-int v6, v4

    .line 971
    const/high16 v5, 0x3f800000    # 1.0f

    .line 972
    const/high16 v4, 0x3f000000    # 0.5f

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->speed:F

    invoke-static {v4, v9}, Ljava/lang/Math;->min(FF)F

    move-result v4

    move v12, v4

    move v13, v5

    move v10, v6

    .line 975
    :goto_2e
    const/4 v4, 0x2

    if-gt v10, v4, :cond_7c

    .line 999
    :goto_31
    return-void

    .line 951
    :pswitch_32
    const/4 v8, 0x0

    .line 952
    const/high16 v4, 0x42700000    # 60.0f

    mul-float v4, v4, p8

    float-to-int v6, v4

    .line 953
    const/4 v5, 0x0

    .line 954
    const/4 v4, 0x0

    move v12, v4

    move v13, v5

    move v10, v6

    .line 955
    goto :goto_2e

    .line 957
    :pswitch_3e
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->height()F

    move-result v4

    const v5, 0x3d0f5c29    # 0.035f

    mul-float v8, v4, v5

    .line 958
    const/high16 v4, 0x41d00000    # 26.0f

    const/high16 v5, 0x42200000    # 40.0f

    mul-float v5, v5, p8

    add-float/2addr v4, v5

    float-to-int v6, v4

    .line 959
    const/high16 v5, 0x3f800000    # 1.0f

    .line 960
    const v4, 0x3f99999a    # 1.2f

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->speed:F

    invoke-static {v4, v9}, Ljava/lang/Math;->max(FF)F

    move-result v4

    move v12, v4

    move v13, v5

    move v10, v6

    .line 961
    goto :goto_2e

    .line 963
    :pswitch_62
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->height()F

    move-result v4

    const v5, 0x3e99999a    # 0.3f

    mul-float v8, v4, v5

    .line 964
    const/high16 v4, 0x41900000    # 18.0f

    const/high16 v5, 0x41f00000    # 30.0f

    mul-float v5, v5, p8

    add-float/2addr v4, v5

    float-to-int v6, v4

    .line 965
    const/high16 v5, -0x40800000    # -1.0f

    .line 966
    const v4, 0x3df5c28f    # 0.12f

    move v12, v4

    move v13, v5

    move v10, v6

    .line 967
    goto :goto_2e

    .line 976
    :cond_7c
    const/4 v4, 0x0

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;)I

    move-result v14

    .line 977
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 978
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 979
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual {v0, v1, v4, v2, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 980
    const/4 v4, -0x1

    move/from16 v0, p5

    invoke-static {v0, v4, v7}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v4

    const/16 v5, 0xff

    invoke-static {v5, v10}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v11

    .line 981
    const/4 v4, 0x0

    cmpg-float v4, v8, v4

    if-gtz v4, :cond_f9

    .line 982
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 993
    :goto_c1
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/PorterDuffXfermode;

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v5, v6}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 994
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 995
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 996
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 997
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 998
    move-object/from16 v0, p1

    invoke-virtual {v0, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto/16 :goto_31

    .line 984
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

    .line 985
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

    .line 987
    const-wide/32 v6, 0xf4240

    rem-long v6, p6, v6

    long-to-float v5, v6

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    mul-float/2addr v5, v12

    const/high16 v6, 0x40000000    # 2.0f

    rem-float/2addr v5, v6

    .line 988
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sm:Landroid/graphics/Matrix;

    invoke-virtual {v6}, Landroid/graphics/Matrix;->reset()V

    .line 989
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sm:Landroid/graphics/Matrix;

    const/4 v7, 0x0

    move-object/from16 v0, p4

    iget v9, v0, Landroid/graphics/RectF;->top:F

    mul-float/2addr v5, v13

    mul-float/2addr v5, v8

    sub-float v5, v9, v5

    invoke-virtual {v6, v7, v5}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 990
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sm:Landroid/graphics/Matrix;

    invoke-virtual {v4, v5}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 991
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto/16 :goto_c1

    .line 949
    :pswitch_data_166
    .packed-switch 0x1
        :pswitch_32
        :pswitch_3e
        :pswitch_62
    .end packed-switch

    .line 985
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
    .line 736
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, p2

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 737
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, p3

    invoke-static {p3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 738
    const/4 v0, 0x0

    cmpg-float v0, v7, v0

    if-lez v0, :cond_2a

    const/4 v0, 0x0

    cmpg-float v0, v8, v0

    if-lez v0, :cond_2a

    ushr-int/lit8 v0, p6, 0x18

    if-nez v0, :cond_2b

    .line 751
    :cond_2a
    :goto_2a
    return-void

    .line 739
    :cond_2b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloG:Landroid/graphics/RadialGradient;

    if-eqz v0, :cond_33

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloCol:I

    if-eq v0, p6, :cond_5d

    .line 740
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

    .line 742
    iput p6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloCol:I

    .line 744
    :cond_5d
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloM:Landroid/graphics/Matrix;

    invoke-virtual {v0, v7, v8}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 745
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloM:Landroid/graphics/Matrix;

    invoke-virtual {v0, p2, p3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 746
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloG:Landroid/graphics/RadialGradient;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloM:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/RadialGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 747
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloG:Landroid/graphics/RadialGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 748
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    sub-float v1, p2, v7

    sub-float v2, p3, v8

    add-float v3, p2, v7

    add-float v4, p3, v8

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 749
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 750
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->haloPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_2a

    .line 740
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
    .line 642
    if-eqz p5, :cond_2b

    const v2, 0x3d75c28f    # 0.06f

    move v14, v2

    :goto_6
    if-eqz p5, :cond_30

    const v2, 0x3f7ae148    # 0.98f

    move v13, v2

    .line 643
    :goto_c
    if-eqz p5, :cond_35

    const v2, 0x3f1eb852    # 0.62f

    move v12, v2

    :goto_12
    if-eqz p5, :cond_3a

    const v2, 0x3f0ccccd    # 0.55f

    move v10, v2

    .line 644
    :goto_18
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v15, v2, p1

    .line 645
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    move/from16 v0, p4

    if-eq v2, v0, :cond_3f

    .line 690
    :goto_2a
    return-void

    .line 642
    :cond_2b
    const v2, 0x3e4ccccd    # 0.2f

    move v14, v2

    goto :goto_6

    :cond_30
    const v2, 0x3faccccd    # 1.35f

    move v13, v2

    goto :goto_c

    .line 643
    :cond_35
    const v2, 0x3ed70a3d    # 0.42f

    move v12, v2

    goto :goto_12

    :cond_3a
    const v2, 0x3f19999a    # 0.6f

    move v10, v2

    goto :goto_18

    .line 646
    :cond_3f
    invoke-virtual {v15}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {v15}, Landroid/graphics/Rect;->height()I

    move-result v9

    .line 650
    const/4 v3, 0x0

    .line 651
    if-nez p5, :cond_6c

    if-eqz p3, :cond_6c

    .line 652
    iget v2, v15, Landroid/graphics/Rect;->top:I

    :goto_4e
    iget v4, v15, Landroid/graphics/Rect;->bottom:I

    if-ge v2, v4, :cond_6c

    if-nez v3, :cond_6c

    .line 653
    iget v4, v15, Landroid/graphics/Rect;->left:I

    :goto_56
    iget v6, v15, Landroid/graphics/Rect;->right:I

    if-ge v4, v6, :cond_66

    .line 654
    mul-int v6, v2, p4

    add-int/2addr v6, v4

    aget-byte v6, p3, v6

    and-int/lit16 v6, v6, 0xff

    const/16 v7, 0x10

    if-le v6, v7, :cond_69

    const/4 v3, 0x1

    .line 652
    :cond_66
    add-int/lit8 v2, v2, 0x1

    goto :goto_4e

    .line 653
    :cond_69
    add-int/lit8 v4, v4, 0x1

    goto :goto_56

    :cond_6c
    move v11, v3

    .line 658
    mul-int v2, v5, v9

    new-array v3, v2, [I

    .line 659
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    iget v6, v15, Landroid/graphics/Rect;->left:I

    iget v7, v15, Landroid/graphics/Rect;->top:I

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 660
    mul-int v2, v5, v9

    new-array v8, v2, [I

    .line 661
    mul-int v2, v5, v9

    new-array v0, v2, [I

    move-object/from16 v16, v0

    .line 662
    const/4 v2, 0x0

    move v7, v2

    :goto_8a
    if-ge v7, v9, :cond_17d

    .line 663
    const/4 v2, 0x0

    move v6, v2

    :goto_8e
    if-ge v6, v5, :cond_178

    .line 664
    mul-int v2, v7, v5

    add-int v17, v2, v6

    .line 665
    iget v2, v15, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, v7

    mul-int v2, v2, p4

    iget v4, v15, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v4

    add-int/2addr v2, v6

    aget-byte v2, p2, v2

    and-int/lit16 v0, v2, 0xff

    move/from16 v18, v0

    .line 666
    if-eqz v11, :cond_104

    .line 667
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

    .line 670
    const/high16 v4, 0x437f0000    # 255.0f

    const/16 v19, 0x0

    const/high16 v20, 0x3f800000    # 1.0f

    const v21, 0x3dcccccd    # 0.1f

    const/high16 v22, 0x3fa00000    # 1.25f

    mul-float v22, v22, v2

    add-float v21, v21, v22

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->min(FF)F

    move-result v20

    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->max(FF)F

    move-result v19

    mul-float v4, v4, v19

    float-to-int v4, v4

    .line 671
    const/16 v19, 0x0

    const/high16 v20, 0x40000000    # 2.0f

    mul-float v2, v2, v20

    const/high16 v20, 0x3f800000    # 1.0f

    sub-float v2, v2, v20

    const v20, 0x3f0ccccd    # 0.55f

    mul-float v2, v2, v20

    move/from16 v0, v19

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 672
    shl-int/lit8 v19, v18, 0x18

    shl-int/lit8 v20, v4, 0x10

    or-int v19, v19, v20

    shl-int/lit8 v20, v4, 0x8

    or-int v19, v19, v20

    or-int v4, v4, v19

    aput v4, v8, v17

    .line 673
    move/from16 v0, v18

    int-to-float v4, v0

    mul-float/2addr v2, v4

    float-to-int v2, v2

    shl-int/lit8 v2, v2, 0x18

    const v4, 0xffffff

    or-int/2addr v2, v4

    aput v2, v16, v17

    .line 663
    :goto_100
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    goto :goto_8e

    .line 676
    :cond_104
    aget v2, v3, v17

    .line 677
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

    .line 679
    if-eqz p5, :cond_176

    float-to-double v0, v4

    move-wide/from16 v20, v0

    const-wide/high16 v22, 0x3ff8000000000000L    # 1.5

    invoke-static/range {v20 .. v23}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v20

    move-wide/from16 v0, v20

    double-to-float v2, v0

    .line 680
    :goto_131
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

    .line 681
    const/16 v19, 0x0

    sub-float/2addr v4, v12

    move/from16 v0, v19

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    mul-float/2addr v4, v10

    .line 682
    shl-int/lit8 v19, v18, 0x18

    shl-int/lit8 v20, v2, 0x10

    or-int v19, v19, v20

    shl-int/lit8 v20, v2, 0x8

    or-int v19, v19, v20

    or-int v2, v2, v19

    aput v2, v8, v17

    .line 683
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

    goto :goto_100

    :cond_176
    move v2, v4

    .line 679
    goto :goto_131

    .line 662
    :cond_178
    add-int/lit8 v2, v7, 0x1

    move v7, v2

    goto/16 :goto_8a

    .line 686
    :cond_17d
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shade:[Landroid/graphics/Bitmap;

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v9, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    aput-object v3, v2, p1

    .line 687
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shade:[Landroid/graphics/Bitmap;

    aget-object v2, v2, p1

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, v8

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 688
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheen:[Landroid/graphics/Bitmap;

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v9, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    aput-object v3, v2, p1

    .line 689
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
    .registers 29

    .prologue
    .line 557
    new-instance v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    invoke-direct {v10}, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;-><init>()V

    .line 559
    :try_start_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "xems/deepwave/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz p2, :cond_54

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

    .line 560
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

    .line 561
    iget-object v3, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_53

    if-nez v2, :cond_57

    .line 629
    :cond_53
    :goto_53
    return-object v10

    .line 559
    :cond_54
    const-string v2, "-classic.webp"

    goto :goto_1a

    .line 562
    :cond_57
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 563
    mul-int v3, v5, v9

    new-array v3, v3, [I

    .line 564
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 565
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 566
    iput v5, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mw:I

    .line 567
    iput v9, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mh:I

    .line 568
    mul-int v2, v5, v9

    new-array v2, v2, [B

    iput-object v2, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->map:[B

    .line 569
    const/4 v2, 0x5

    new-array v8, v2, [[B

    .line 570
    mul-int v2, v5, v9

    new-array v13, v2, [B

    .line 571
    const/4 v2, 0x5

    new-array v0, v2, [D

    move-object/from16 v16, v0

    const/4 v2, 0x5

    new-array v0, v2, [D

    move-object/from16 v17, v0

    .line 572
    const/4 v2, 0x5

    new-array v0, v2, [I

    move-object/from16 v18, v0

    .line 573
    const/4 v2, 0x5

    new-array v0, v2, [I

    move-object/from16 v19, v0

    const/4 v2, 0x5

    new-array v0, v2, [I

    move-object/from16 v20, v0

    const/4 v2, 0x5

    new-array v0, v2, [I

    move-object/from16 v21, v0

    const/4 v2, 0x5

    new-array v0, v2, [I

    move-object/from16 v22, v0

    .line 574
    const v2, 0x7fffffff

    move-object/from16 v0, v19

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([II)V

    .line 575
    const v2, 0x7fffffff

    move-object/from16 v0, v20

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([II)V

    .line 576
    const/4 v2, -0x1

    move-object/from16 v0, v21

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([II)V

    .line 577
    const/4 v2, -0x1

    move-object/from16 v0, v22

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([II)V

    .line 580
    const-wide/16 v6, 0x0

    .line 581
    const/4 v2, 0x0

    .line 582
    const/4 v4, 0x0

    :goto_c1
    array-length v11, v3

    if-ge v4, v11, :cond_dd

    .line 583
    aget v11, v3, v4

    and-int/lit16 v11, v11, 0xff

    const/16 v12, 0x8

    if-le v11, v12, :cond_da

    aget v11, v3, v4

    shr-int/lit8 v11, v11, 0x10

    and-int/lit16 v11, v11, 0xff

    if-eqz v11, :cond_da

    .line 584
    rem-int v11, v4, v5

    int-to-double v14, v11

    add-double/2addr v6, v14

    .line 585
    add-int/lit8 v2, v2, 0x1

    .line 582
    :cond_da
    add-int/lit8 v4, v4, 0x1

    goto :goto_c1

    .line 588
    :cond_dd
    if-lez v2, :cond_fc

    int-to-double v14, v2

    div-double/2addr v6, v14

    double-to-float v2, v6

    move v6, v2

    .line 589
    :goto_e3
    const-string v2, "front"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    .line 590
    const/4 v2, 0x0

    move v4, v2

    :goto_ed
    array-length v2, v3

    if-ge v4, v2, :cond_177

    .line 591
    aget v11, v3, v4

    .line 592
    and-int/lit16 v12, v11, 0xff

    .line 593
    const/16 v2, 0x8

    if-gt v12, v2, :cond_102

    .line 590
    :cond_f8
    :goto_f8
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_ed

    .line 588
    :cond_fc
    int-to-float v2, v5

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    move v6, v2

    goto :goto_e3

    .line 594
    :cond_102
    rem-int v2, v4, v5

    int-to-float v2, v2

    cmpg-float v2, v2, v6

    if-gez v2, :cond_173

    const/4 v2, 0x1

    .line 595
    :goto_10a
    shr-int/lit8 v14, v11, 0x10

    and-int/lit16 v14, v14, 0xff

    if-eqz v7, :cond_113

    if-nez v2, :cond_175

    const/4 v2, 0x1

    :cond_113
    :goto_113
    invoke-static {v14, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneOfIdx(IZ)I

    move-result v2

    .line 596
    if-ltz v2, :cond_f8

    .line 597
    aget-object v14, v8, v2

    if-nez v14, :cond_123

    mul-int v14, v5, v9

    new-array v14, v14, [B

    aput-object v14, v8, v2

    .line 598
    :cond_123
    aget-object v14, v8, v2

    int-to-byte v12, v12

    aput-byte v12, v14, v4

    .line 599
    shr-int/lit8 v11, v11, 0x8

    and-int/lit16 v11, v11, 0xff

    int-to-byte v11, v11

    aput-byte v11, v13, v4

    .line 600
    iget-object v11, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->map:[B

    add-int/lit8 v12, v2, 0x1

    int-to-byte v12, v12

    aput-byte v12, v11, v4

    .line 601
    rem-int v11, v4, v5

    div-int v12, v4, v5

    .line 602
    aget-wide v14, v16, v2

    int-to-double v0, v11

    move-wide/from16 v24, v0

    add-double v14, v14, v24

    aput-wide v14, v16, v2

    .line 603
    aget-wide v14, v17, v2

    int-to-double v0, v12

    move-wide/from16 v24, v0

    add-double v14, v14, v24

    aput-wide v14, v17, v2

    .line 604
    aget v14, v18, v2

    add-int/lit8 v14, v14, 0x1

    aput v14, v18, v2

    .line 605
    aget v14, v19, v2

    if-ge v11, v14, :cond_158

    aput v11, v19, v2

    .line 606
    :cond_158
    aget v14, v21, v2

    if-le v11, v14, :cond_15e

    aput v11, v21, v2

    .line 607
    :cond_15e
    aget v11, v20, v2

    if-ge v12, v11, :cond_164

    aput v12, v20, v2

    .line 608
    :cond_164
    aget v11, v22, v2

    if-le v12, v11, :cond_f8

    aput v12, v22, v2
    :try_end_16a
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_16a} :catch_16b

    goto :goto_f8

    .line 626
    :catch_16b
    move-exception v2

    .line 627
    const-string v3, "DwArt.body"

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_53

    .line 594
    :cond_173
    const/4 v2, 0x0

    goto :goto_10a

    .line 595
    :cond_175
    const/4 v2, 0x0

    goto :goto_113

    .line 610
    :cond_177
    const/4 v11, 0x0

    :goto_178
    const/4 v2, 0x5

    if-ge v11, v2, :cond_53

    .line 611
    :try_start_17b
    aget-object v2, v8, v11

    if-eqz v2, :cond_185

    aget v2, v18, v11

    const/16 v3, 0x32

    if-ge v2, v3, :cond_188

    .line 610
    :cond_185
    :goto_185
    add-int/lit8 v11, v11, 0x1

    goto :goto_178

    .line 612
    :cond_188
    aget-object v2, v8, v11

    const/4 v3, 0x1

    invoke-static {v2, v5, v9, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->blur([BIII)[B

    move-result-object v2

    aput-object v2, v8, v11

    .line 613
    iget-object v2, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->cx:[F

    aget-wide v6, v16, v11

    aget v3, v18, v11

    int-to-double v14, v3

    div-double/2addr v6, v14

    double-to-float v3, v6

    aput v3, v2, v11

    .line 614
    iget-object v2, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->cy:[F

    aget-wide v6, v17, v11

    aget v3, v18, v11

    int-to-double v14, v3

    div-double/2addr v6, v14

    double-to-float v3, v6

    aput v3, v2, v11

    .line 615
    const/4 v2, 0x4

    div-int/lit8 v3, v5, 0x3c

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 616
    new-instance v3, Landroid/graphics/Rect;

    aget v4, v19, v11

    aget v6, v20, v11

    aget v7, v21, v11

    add-int/lit8 v7, v7, 0x1

    aget v12, v22, v11

    add-int/lit8 v12, v12, 0x1

    invoke-direct {v3, v4, v6, v7, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 617
    new-instance v4, Landroid/graphics/Rect;

    const/4 v6, 0x0

    iget v7, v3, Landroid/graphics/Rect;->left:I

    mul-int/lit8 v12, v2, 0x2

    sub-int/2addr v7, v12

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/4 v7, 0x0

    iget v12, v3, Landroid/graphics/Rect;->top:I

    mul-int/lit8 v14, v2, 0x2

    sub-int/2addr v12, v14

    invoke-static {v7, v12}, Ljava/lang/Math;->max(II)I

    move-result v7

    iget v12, v3, Landroid/graphics/Rect;->right:I

    mul-int/lit8 v14, v2, 0x2

    add-int/2addr v12, v14

    .line 618
    invoke-static {v5, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    iget v14, v3, Landroid/graphics/Rect;->bottom:I

    mul-int/lit8 v15, v2, 0x2

    add-int/2addr v14, v15

    invoke-static {v9, v14}, Ljava/lang/Math;->min(II)I

    move-result v14

    invoke-direct {v4, v6, v7, v12, v14}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 619
    iget-object v6, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aput-object v3, v6, v11

    .line 620
    iget-object v6, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->gbox:[Landroid/graphics/Rect;

    aput-object v4, v6, v11

    .line 621
    iget-object v6, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    aget-object v7, v8, v11

    invoke-static {v7, v5, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->cut([BILandroid/graphics/Rect;)[B

    move-result-object v7

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v12

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-static {v7, v12, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->alphaBitmap([BII)Landroid/graphics/Bitmap;

    move-result-object v3

    aput-object v3, v6, v11

    .line 622
    aget-object v3, v8, v11

    invoke-static {v3, v5, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->cut([BILandroid/graphics/Rect;)[B

    move-result-object v3

    .line 623
    iget-object v6, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->glow:[Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v7

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v12

    invoke-static {v3, v7, v12, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->blur([BIII)[B

    move-result-object v2

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->alphaBitmap([BII)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v6, v11

    .line 624
    aget-object v12, v8, v11

    move v14, v5

    move/from16 v15, p2

    invoke-static/range {v10 .. v15}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->light(Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;I[B[BIZ)V
    :try_end_232
    .catch Ljava/lang/Throwable; {:try_start_17b .. :try_end_232} :catch_16b

    goto/16 :goto_185
.end method

.method private static shrink(Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;F)V
    .registers 5

    .prologue
    .line 903
    const/high16 v0, 0x44fa0000    # 2000.0f

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 904
    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sk:I

    if-ne v1, v0, :cond_10

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->artS:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_10

    .line 913
    :cond_f
    return-void

    .line 905
    :cond_10
    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sk:I

    .line 906
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    invoke-static {v0, p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->artS:Landroid/graphics/Bitmap;

    .line 907
    const/4 v0, 0x0

    :goto_1b
    const/4 v1, 0x5

    if-ge v0, v1, :cond_f

    .line 908
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->maskS:[Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v0

    invoke-static {v2, p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v1, v0

    .line 909
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->glowS:[Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->glow:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v0

    invoke-static {v2, p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v1, v0

    .line 910
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shadeS:[Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shade:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v0

    invoke-static {v2, p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v1, v0

    .line 911
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheenS:[Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheen:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v0

    invoke-static {v2, p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v1, v0

    .line 907
    add-int/lit8 v0, v0, 0x1

    goto :goto_1b
.end method

.method private tint(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/PorterDuff$Mode;)V
    .registers 11

    .prologue
    const/4 v4, 0x0

    .line 924
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 925
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/high16 v2, -0x1000000

    or-int/2addr v2, p4

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 926
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    ushr-int/lit8 v1, p4, 0x18

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 927
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    invoke-direct {v1, p5}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 928
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v4, p3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 929
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 930
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 931
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 932
    return-void
.end method

.method static zoneColor(ZF)I
    .registers 10

    .prologue
    .line 416
    if-eqz p0, :cond_25

    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->GAMUT_F:[I

    .line 417
    :goto_4
    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 418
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

    .line 416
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

    .line 634
    if-ne p0, v0, :cond_7

    const/4 v0, 0x0

    .line 637
    :cond_6
    :goto_6
    return v0

    .line 635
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

    .line 636
    :cond_15
    if-ne p0, v2, :cond_1d

    if-eqz p1, :cond_1b

    move v0, v1

    goto :goto_6

    :cond_1b
    move v0, v2

    goto :goto_6

    .line 637
    :cond_1d
    const/4 v0, -0x1

    goto :goto_6
.end method


# virtual methods
.method figRect(ILandroid/graphics/RectF;)Z
    .registers 9

    .prologue
    .line 1053
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    aget-object v0, v0, p1

    .line 1054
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

    .line 1056
    :goto_14
    return v0

    .line 1055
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

    .line 1056
    const/4 v0, 0x1

    goto :goto_14
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .prologue
    .line 714
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 715
    const/4 v0, 0x0

    sput-boolean v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figShown:Z

    .line 716
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 23

    .prologue
    .line 809
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    if-nez v2, :cond_3e

    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 811
    :cond_f
    :goto_f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    .line 812
    const/4 v2, 0x0

    :goto_14
    const/4 v3, 0x5

    if-ge v2, v3, :cond_50

    .line 813
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    const/4 v4, 0x0

    aput-boolean v4, v3, v2

    .line 814
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    const/4 v4, 0x0

    aput-boolean v4, v3, v2

    .line 815
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    const/4 v4, 0x0

    aput v4, v3, v2

    .line 816
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->level:[I

    const/4 v4, -0x1

    aput v4, v3, v2

    .line 812
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 810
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

    .line 818
    :cond_50
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->flow:Z

    .line 819
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    const/4 v3, 0x0

    iput v3, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->mode:I

    .line 820
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->source:Lcom/isaigu/gymapp/bodytech/DwArt$Source;

    if-eqz v2, :cond_6f

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->source:Lcom/isaigu/gymapp/bodytech/DwArt$Source;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    invoke-interface {v2, v3, v14, v15}, Lcom/isaigu/gymapp/bodytech/DwArt$Source;->fill(Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;J)V

    .line 821
    :cond_6f
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getWidth()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getHeight()I

    move-result v16

    .line 822
    int-to-float v3, v2

    const v4, 0x3ca3d70a    # 0.02f

    mul-float v17, v3, v4

    .line 823
    int-to-float v3, v2

    sub-float v3, v3, v17

    const/high16 v4, 0x40000000    # 2.0f

    div-float v18, v3, v4

    .line 824
    const/4 v9, 0x0

    .line 826
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getLocationInWindow([I)V

    .line 827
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

    .line 828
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

    .line 829
    const/4 v2, 0x1

    sput-boolean v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figShown:Z

    .line 830
    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->live:Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    if-eqz v2, :cond_fe

    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->live:Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->invalidate()V

    .line 832
    :cond_fe
    const/4 v2, 0x0

    move v13, v2

    :goto_100
    const/4 v2, 0x2

    if-ge v13, v2, :cond_3a2

    .line 833
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    aget-object v19, v2, v13

    .line 834
    if-eqz v19, :cond_3e6

    move-object/from16 v0, v19

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->art:Landroid/graphics/Bitmap;

    if-nez v2, :cond_117

    move v8, v9

    .line 832
    :cond_112
    :goto_112
    add-int/lit8 v2, v13, 0x1

    move v13, v2

    move v9, v8

    goto :goto_100

    .line 835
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

    .line 836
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

    .line 837
    int-to-float v4, v13

    add-float v5, v18, v17

    mul-float/2addr v4, v5

    sub-float v5, v18, v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 838
    move/from16 v0, v16

    int-to-float v5, v0

    sub-float/2addr v5, v3

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    .line 839
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fx:[F

    aput v4, v6, v13

    .line 840
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fy:[F

    aput v5, v6, v13

    .line 841
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    aput v20, v6, v13

    .line 842
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    add-float/2addr v2, v4

    add-float/2addr v3, v5

    invoke-virtual {v6, v4, v5, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 843
    invoke-static/range {v19 .. v20}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->shrink(Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;F)V

    .line 846
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->look:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1a6

    const/4 v2, 0x1

    move v11, v2

    .line 847
    :goto_181
    const/4 v2, 0x0

    move v10, v2

    :goto_183
    const/4 v2, 0x5

    if-ge v10, v2, :cond_20f

    .line 848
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

    .line 847
    :cond_1a2
    :goto_1a2
    add-int/lit8 v2, v10, 0x1

    move v10, v2

    goto :goto_183

    .line 846
    :cond_1a6
    const/4 v2, 0x0

    move v11, v2

    goto :goto_181

    .line 849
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

    .line 850
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v4, 0x3f733333    # 0.95f

    mul-float v7, v2, v4

    .line 851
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

    .line 852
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

    .line 851
    :cond_20c
    const/16 v2, 0x2a

    goto :goto_1d0

    .line 854
    :cond_20f
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 855
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 856
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 857
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 858
    move-object/from16 v0, v19

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->artS:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 859
    const/4 v2, 0x0

    move v12, v2

    move v8, v9

    :goto_245
    const/4 v2, 0x5

    if-ge v12, v2, :cond_112

    .line 860
    move-object/from16 v0, v19

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v12

    if-nez v2, :cond_256

    move v2, v8

    .line 859
    :goto_251
    add-int/lit8 v3, v12, 0x1

    move v12, v3

    move v8, v2

    goto :goto_245

    .line 861
    :cond_256
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    aget-boolean v2, v2, v12

    if-eqz v2, :cond_295

    .line 862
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

    .line 863
    goto :goto_251

    .line 862
    :cond_293
    const/4 v2, -0x1

    goto :goto_282

    .line 865
    :cond_295
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    aget-boolean v2, v2, v12

    if-nez v2, :cond_2a1

    move v2, v8

    goto :goto_251

    .line 866
    :cond_2a1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    aget v10, v2, v12

    .line 867
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    invoke-static {v2, v10}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneColor(ZF)I

    move-result v9

    .line 872
    const/high16 v3, 0x437f0000    # 255.0f

    if-eqz v11, :cond_37d

    const/high16 v2, 0x3f000000    # 0.5f

    const v4, 0x3e8f5c29    # 0.28f

    mul-float/2addr v4, v10

    add-float/2addr v2, v4

    :goto_2bc
    mul-float/2addr v2, v3

    float-to-int v2, v2

    .line 873
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->dst:Landroid/graphics/RectF;

    move-object/from16 v0, v19

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    aget-object v4, v4, v12

    move-object/from16 v0, p0

    move/from16 v1, v20

    invoke-direct {v0, v3, v1, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->at(Landroid/graphics/RectF;FLandroid/graphics/Rect;)Landroid/graphics/RectF;

    move-result-object v5

    .line 874
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shade:[Landroid/graphics/Bitmap;

    aget-object v3, v3, v12

    if-eqz v3, :cond_387

    .line 875
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/high16 v6, -0x1000000

    or-int/2addr v6, v9

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v6, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 876
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 877
    move-object/from16 v0, v19

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shadeS:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v12

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 878
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 879
    move-object/from16 v0, v19

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheenS:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v12

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 880
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 886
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

    .line 888
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->st:Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->flow:Z

    if-eqz v2, :cond_3e3

    .line 889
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

    .line 890
    const/4 v2, 0x1

    goto/16 :goto_251

    .line 872
    :cond_37d
    const v2, 0x3f0f5c29    # 0.56f

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v4, v10

    add-float/2addr v2, v4

    goto/16 :goto_2bc

    .line 882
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

    .line 894
    :cond_3a2
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 895
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 896
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->pills:Z

    if-eqz v2, :cond_3bb

    invoke-direct/range {p0 .. p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->drawPills(Landroid/graphics/Canvas;)V

    .line 897
    :cond_3bb
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->draw(Landroid/graphics/Canvas;)V

    .line 898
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

    .line 899
    :cond_3df
    return-void

    .line 898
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

    .line 721
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    .line 722
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->winXY:[I

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getLocationInWindow([I)V

    .line 723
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

    .line 724
    sput-boolean v6, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figShown:Z

    .line 725
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->live:Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    if-eqz v0, :cond_34

    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->live:Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;->invalidate()V

    .line 726
    :cond_34
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9

    .prologue
    const/4 v6, 0x2

    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 1061
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 1062
    if-nez v2, :cond_3d

    move v2, v1

    .line 1064
    :goto_a
    if-ge v2, v6, :cond_37

    .line 1065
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

    .line 1066
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->r:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->down(Landroid/graphics/RectF;FF)V

    .line 1093
    :cond_33
    :goto_33
    return v0

    .line 1064
    :cond_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 1070
    :cond_37
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tap:Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;

    if-nez v2, :cond_33

    move v0, v1

    goto :goto_33

    .line 1072
    :cond_3d
    if-ne v2, v6, :cond_4d

    .line 1073
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->move(FF)V

    goto :goto_33

    .line 1076
    :cond_4d
    const/4 v3, 0x3

    if-ne v2, v3, :cond_56

    .line 1077
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->cancel()V

    goto :goto_33

    .line 1080
    :cond_56
    if-ne v2, v0, :cond_66

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->active()Z

    move-result v3

    if-eqz v3, :cond_66

    .line 1081
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->hold:Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->cancel()V

    goto :goto_33

    .line 1084
    :cond_66
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tap:Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;

    if-nez v3, :cond_6c

    move v0, v1

    goto :goto_33

    .line 1085
    :cond_6c
    if-ne v2, v0, :cond_33

    .line 1086
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneAt(FF)I

    move-result v1

    .line 1087
    if-ltz v1, :cond_33

    .line 1088
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->performClick()Z

    .line 1089
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tap:Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;

    invoke-interface {v2, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;->onZone(I)V

    goto :goto_33
.end method

.method public performClick()Z
    .registers 2

    .prologue
    .line 1098
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method relook()V
    .registers 3

    .prologue
    .line 526
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    .line 527
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sexKey:Ljava/lang/String;

    .line 528
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 529
    return-void
.end method

.method setOnZone(Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;)V
    .registers 2

    .prologue
    .line 553
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->tap:Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;

    .line 554
    return-void
.end method

.method setSex(Z)V
    .registers 10

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 513
    if-eqz p1, :cond_1b

    const-string v0, "female"

    .line 514
    :goto_6
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/FigureLook;->get(Landroid/content/Context;)I

    move-result v4

    .line 515
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sexKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->look:I

    if-ne v4, v1, :cond_1e

    .line 522
    :goto_1a
    return-void

    .line 513
    :cond_1b
    const-string v0, "male"

    goto :goto_6

    .line 516
    :cond_1e
    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->sexKey:Ljava/lang/String;

    .line 517
    iput v4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->look:I

    .line 518
    iput-boolean p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->female:Z

    .line 519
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

    .line 520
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

    .line 521
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->invalidate()V

    goto :goto_1a

    :cond_6c
    move v1, v3

    .line 519
    goto :goto_40
.end method

.method setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V
    .registers 2

    .prologue
    .line 548
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->source:Lcom/isaigu/gymapp/bodytech/DwArt$Source;

    .line 549
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->invalidate()V

    .line 550
    return-void
.end method

.method zoneAt(FF)I
    .registers 14

    .prologue
    .line 1032
    const/4 v0, 0x0

    move v3, v0

    :goto_2
    const/4 v0, 0x2

    if-ge v3, v0, :cond_6d

    .line 1033
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->figs:[Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;

    aget-object v4, v0, v3

    .line 1034
    if-eqz v4, :cond_18

    iget-object v0, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->map:[B

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->fs:[F

    aget v0, v0, v3

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1c

    .line 1032
    :cond_18
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_2

    .line 1035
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

    .line 1037
    const/4 v0, -0x1

    .line 1038
    const/16 v1, -0xc

    move v2, v1

    :goto_38
    const/16 v1, 0xc

    if-gt v2, v1, :cond_6a

    if-gez v0, :cond_6a

    .line 1039
    const/16 v1, -0xc

    :goto_40
    const/16 v7, 0xc

    if-gt v1, v7, :cond_66

    if-gez v0, :cond_66

    .line 1040
    add-int v7, v5, v1

    add-int v8, v6, v2

    .line 1041
    if-ltz v7, :cond_56

    if-ltz v8, :cond_56

    iget v9, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mw:I

    if-ge v7, v9, :cond_56

    iget v9, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mh:I

    if-lt v8, v9, :cond_59

    .line 1039
    :cond_56
    :goto_56
    add-int/lit8 v1, v1, 0x6

    goto :goto_40

    .line 1042
    :cond_59
    iget-object v9, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->map:[B

    iget v10, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mw:I

    mul-int/2addr v8, v10

    add-int/2addr v7, v8

    aget-byte v7, v9, v7

    .line 1043
    if-lez v7, :cond_56

    add-int/lit8 v0, v7, -0x1

    goto :goto_56

    .line 1038
    :cond_66
    add-int/lit8 v1, v2, 0x6

    move v2, v1

    goto :goto_38

    .line 1046
    :cond_6a
    if-ltz v0, :cond_18

    .line 1048
    :goto_6c
    return v0

    :cond_6d
    const/4 v0, -0x1

    goto :goto_6c
.end method
