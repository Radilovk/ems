.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments;
.super Ljava/lang/Object;
.source "BluetensSegments.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;
    }
.end annotation


# static fields
.field public static final FIRST_MS:I = 0x9c4

.field public static final MIN_MS:I = 0xbb8

.field public static final PREROLL_MS:I = 0x6e

.field public static final RESERVE_MS:I = 0x9c4

.field public static final SEARCH_MS:I = 0x384

.field public static final TAIL_MS:I = 0xea60

.field public static final TARGET_MS:I = 0x1b58


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bounds(Ljava/util/List;II)[I
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;",
            ">;II)[I"
        }
    .end annotation

    .prologue
    .line 41
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v8

    .line 42
    new-array v9, v8, [I

    new-array v10, v8, [I

    .line 43
    new-array v11, v8, [F

    .line 44
    const/4 v1, 0x0

    move v2, v1

    :goto_c
    if-ge v2, v8, :cond_3c

    .line 45
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 46
    iget v3, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    sub-int v3, v3, p1

    aput v3, v9, v2

    .line 47
    aget v3, v9, v2

    const/4 v4, 0x5

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->ms()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/2addr v3, v4

    aput v3, v10, v2

    .line 48
    iget v3, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_39

    const v3, 0x3e99999a    # 0.3f

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    mul-float/2addr v1, v3

    :goto_33
    aput v1, v11, v2

    .line 44
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_c

    .line 48
    :cond_39
    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    goto :goto_33

    .line 50
    :cond_3c
    move/from16 v0, p2

    div-int/lit16 v1, v0, 0xbb8

    add-int/lit8 v1, v1, 0x3

    new-array v12, v1, [I

    .line 51
    const/4 v2, 0x0

    .line 52
    const/4 v1, 0x1

    const/4 v3, 0x0

    aput v3, v12, v2

    .line 53
    const/4 v3, 0x0

    move v7, v1

    .line 55
    :goto_4b
    const/4 v1, 0x1

    if-ne v7, v1, :cond_61

    const/16 v1, 0x9c4

    :goto_50
    add-int v4, v3, v1

    .line 56
    add-int/lit16 v1, v4, 0xbb8

    move/from16 v0, p2

    if-le v1, v0, :cond_64

    .line 78
    add-int/lit8 v1, v7, 0x1

    aput p2, v12, v7

    .line 79
    invoke-static {v12, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    return-object v1

    .line 55
    :cond_61
    const/16 v1, 0x1b58

    goto :goto_50

    .line 60
    :cond_64
    const v2, 0x7f7fffff    # Float.MAX_VALUE

    .line 61
    add-int/lit16 v1, v3, 0xbb8

    add-int/lit16 v3, v4, -0x384

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v3, v4

    :goto_70
    move/from16 v0, p2

    add-int/lit16 v5, v0, -0xbb8

    add-int/lit16 v6, v4, 0x384

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-gt v1, v5, :cond_a7

    .line 62
    const/4 v5, 0x0

    .line 64
    const/4 v6, 0x0

    :goto_7e
    if-ge v6, v8, :cond_92

    .line 65
    aget v13, v10, v6

    add-int/lit8 v14, v1, -0x6e

    if-le v13, v14, :cond_8f

    aget v13, v9, v6

    add-int/lit8 v14, v1, 0x78

    if-ge v13, v14, :cond_8f

    .line 66
    aget v13, v11, v6

    add-float/2addr v5, v13

    .line 64
    :cond_8f
    add-int/lit8 v6, v6, 0x1

    goto :goto_7e

    .line 69
    :cond_92
    sub-int v6, v1, v4

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    int-to-float v6, v6

    const v13, 0x469c4000    # 20000.0f

    div-float/2addr v6, v13

    add-float/2addr v5, v6

    .line 70
    cmpg-float v6, v5, v2

    if-gez v6, :cond_a4

    move v2, v5

    move v3, v1

    .line 61
    :cond_a4
    add-int/lit8 v1, v1, 0xa

    goto :goto_70

    .line 75
    :cond_a7
    add-int/lit8 v1, v7, 0x1

    aput v3, v12, v7

    move v7, v1

    .line 77
    goto :goto_4b
.end method

.method public static file(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;III)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;
    .registers 11

    .prologue
    const/4 v6, 0x0

    .line 88
    const/16 v0, 0x14

    .line 89
    add-int/lit8 v1, p1, -0x6e

    int-to-double v2, v1

    int-to-double v4, v0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v1, v2

    mul-int/2addr v1, v0

    invoke-static {v6, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 90
    sub-int v2, p1, v1

    rsub-int/lit8 v2, v2, 0x6e

    .line 91
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v3

    add-int/lit16 v4, p2, 0x9c4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 92
    add-int/2addr v0, v1

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;

    const v4, 0xea60

    invoke-direct {v3, v6, v2, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;-><init>(III)V

    invoke-static {p0, v1, v0, p3, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->part(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;IIILcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v0

    return-object v0
.end method

.method public static fileMsOf(II)I
    .registers 3

    .prologue
    .line 97
    sub-int v0, p1, p0

    add-int/lit8 v0, v0, 0x6e

    return v0
.end method

.method public static sendAt(DDDII)D
    .registers 12

    .prologue
    .line 107
    sub-double v0, p4, p2

    add-double/2addr v0, p0

    const-wide v2, 0x405b800000000000L    # 110.0

    sub-double/2addr v0, v2

    int-to-double v2, p6

    sub-double/2addr v0, v2

    int-to-double v2, p7

    add-double/2addr v0, v2

    return-wide v0
.end method

.method public static strength(II)I
    .registers 8

    .prologue
    const/4 v0, 0x1

    .line 202
    if-gt p1, v0, :cond_4

    .line 206
    :goto_3
    return v0

    .line 205
    :cond_4
    const v1, 0x3f0ccccd    # 0.55f

    const v2, 0x3ee66666    # 0.45f

    const/high16 v3, 0x3f800000    # 1.0f

    int-to-float v4, p0

    const/high16 v5, 0x428c0000    # 70.0f

    div-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    .line 206
    int-to-float v2, p1

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_3
.end method
