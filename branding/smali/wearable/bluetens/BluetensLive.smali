.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive;
.super Ljava/lang/Object;
.source "BluetensLive.java"


# static fields
.field public static final BASE_FILE:Ljava/lang/String; = "XBASE"

.field public static final BASE_HZ:I = 0x32

.field public static final BASE_US:I = 0xc8

.field public static final STEP_MS:I = 0x64


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static at([BI)I
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 76
    if-eqz p0, :cond_5

    if-gez p1, :cond_6

    .line 80
    :cond_5
    :goto_5
    return v0

    .line 79
    :cond_6
    div-int/lit8 v1, p1, 0x64

    .line 80
    array-length v2, p0

    if-ge v1, v2, :cond_5

    aget-byte v0, p0, v1

    goto :goto_5
.end method

.method public static base()Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;
    .registers 7

    .prologue
    .line 24
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    invoke-direct {v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;-><init>()V

    .line 25
    const/16 v0, 0xe10

    invoke-virtual {v6, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 26
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0xc8

    const/16 v4, 0x1f4

    const/16 v5, 0x32

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 27
    return-object v6
.end method

.method public static drive(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;I)[B
    .registers 14

    .prologue
    const/16 v11, 0x3c

    const/4 v10, 0x4

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 32
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    add-int/lit8 v0, v0, 0x64

    add-int/lit8 v0, v0, -0x1

    div-int/lit8 v0, v0, 0x64

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 33
    new-array v7, v6, [I

    .line 34
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_19
    :goto_19
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_72

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 35
    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    if-eq v4, v10, :cond_19

    .line 38
    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    sub-int/2addr v4, v5

    .line 39
    div-int/lit8 v4, v4, 0x64

    .line 40
    if-ltz v4, :cond_19

    if-ge v4, v6, :cond_19

    .line 43
    const/4 v5, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    iget v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-static {v5, v8}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 45
    iget v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    if-eqz v8, :cond_49

    iget v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    if-ne v8, v2, :cond_59

    .line 46
    :cond_49
    const/high16 v0, 0x42c80000    # 100.0f

    mul-float/2addr v0, v5

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 52
    :goto_50
    aget v5, v7, v4

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, v7, v4

    goto :goto_19

    .line 47
    :cond_59
    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v8, 0x2

    if-ne v0, v8, :cond_66

    .line 48
    const/high16 v0, 0x425c0000    # 55.0f

    mul-float/2addr v0, v5

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_50

    .line 50
    :cond_66
    if-ne p1, v2, :cond_70

    const/high16 v0, 0x41f00000    # 30.0f

    mul-float/2addr v0, v5

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_50

    :cond_70
    move v0, v1

    goto :goto_50

    :cond_72
    move v5, v1

    .line 55
    :goto_73
    if-ge v5, v6, :cond_9a

    .line 56
    aget v0, v7, v5

    if-ge v0, v11, :cond_7d

    .line 55
    :cond_79
    :goto_79
    add-int/lit8 v0, v5, 0x1

    move v5, v0

    goto :goto_73

    .line 60
    :cond_7d
    add-int/lit8 v0, v5, -0x9

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v3, v0

    move v4, v1

    :goto_85
    if-ge v3, v5, :cond_93

    .line 61
    aget v0, v7, v3

    if-lt v0, v11, :cond_91

    move v0, v2

    :goto_8c
    add-int/2addr v4, v0

    .line 60
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_85

    :cond_91
    move v0, v1

    .line 61
    goto :goto_8c

    .line 63
    :cond_93
    if-lt v4, v10, :cond_79

    .line 64
    const/16 v0, 0x28

    aput v0, v7, v5

    goto :goto_79

    .line 67
    :cond_9a
    new-array v0, v6, [B

    .line 68
    :goto_9c
    if-ge v1, v6, :cond_a6

    .line 69
    aget v2, v7, v1

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 68
    add-int/lit8 v1, v1, 0x1

    goto :goto_9c

    .line 71
    :cond_a6
    return-object v0
.end method

.method public static strength(II)I
    .registers 6

    .prologue
    const/4 v0, 0x1

    .line 85
    if-lez p0, :cond_5

    if-gt p1, v0, :cond_6

    .line 88
    :cond_5
    :goto_5
    return v0

    :cond_6
    const/16 v1, 0x3c

    mul-int v2, p1, p0

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_5
.end method
