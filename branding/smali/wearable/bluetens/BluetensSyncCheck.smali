.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;
.super Ljava/lang/Object;
.source "BluetensSyncCheck.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;
    }
.end annotation


# static fields
.field static final KEEP:I = 0x3e8

.field static final MAX_LAG:I = 0x14

.field static final MIN_BUCKETS:I = 0x12c

.field static final W:I = 0x14


# instance fields
.field public count:I

.field final key:[I

.field public lagMs:F

.field final loud:[F

.field public quality:F


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    const/16 v1, 0x3e8

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->key:[I

    .line 25
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->loud:[F

    return-void
.end method

.method static corr([F[FIII)F
    .registers 25

    .prologue
    .line 131
    const-wide/16 v12, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v4, 0x0

    .line 132
    const/4 v3, 0x0

    .line 133
    const/4 v2, 0x1

    :goto_c
    move-object/from16 v0, p0

    array-length v14, v0

    if-ge v2, v14, :cond_3c

    .line 134
    add-int v14, p2, v2

    add-int v14, v14, p3

    .line 135
    add-int v15, p2, v2

    if-ltz v15, :cond_20

    const/4 v15, 0x1

    if-lt v14, v15, :cond_20

    move/from16 v0, p4

    if-lt v14, v0, :cond_23

    .line 133
    :cond_20
    :goto_20
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 138
    :cond_23
    aget v15, p0, v2

    float-to-double v0, v15

    move-wide/from16 v16, v0

    aget v14, p1, v14

    float-to-double v14, v14

    .line 139
    add-double v12, v12, v16

    .line 140
    add-double/2addr v10, v14

    .line 141
    mul-double v18, v16, v16

    add-double v8, v8, v18

    .line 142
    mul-double v18, v14, v14

    add-double v6, v6, v18

    .line 143
    mul-double v14, v14, v16

    add-double/2addr v4, v14

    .line 144
    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    .line 146
    :cond_3c
    const/16 v2, 0x12c

    if-ge v3, v2, :cond_43

    .line 147
    const/high16 v2, -0x40800000    # -1.0f

    .line 153
    :goto_42
    return v2

    .line 149
    :cond_43
    mul-double v14, v12, v12

    int-to-double v0, v3

    move-wide/from16 v16, v0

    div-double v14, v14, v16

    sub-double/2addr v8, v14

    mul-double v14, v10, v10

    int-to-double v0, v3

    move-wide/from16 v16, v0

    div-double v14, v14, v16

    sub-double/2addr v6, v14

    .line 150
    const-wide v14, 0x3e112e0be826d695L    # 1.0E-9

    cmpg-double v2, v8, v14

    if-lez v2, :cond_65

    const-wide v14, 0x3e112e0be826d695L    # 1.0E-9

    cmpg-double v2, v6, v14

    if-gtz v2, :cond_68

    .line 151
    :cond_65
    const/high16 v2, -0x40800000    # -1.0f

    goto :goto_42

    .line 153
    :cond_68
    mul-double/2addr v10, v12

    int-to-double v2, v3

    div-double v2, v10, v2

    sub-double v2, v4, v2

    mul-double v4, v8, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    div-double/2addr v2, v4

    double-to-float v2, v2

    goto :goto_42
.end method


# virtual methods
.method public add(IF)V
    .registers 6

    .prologue
    .line 30
    if-gez p1, :cond_3

    .line 37
    :goto_2
    return-void

    .line 33
    :cond_3
    rem-int/lit16 v0, p1, 0x3e8

    .line 34
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->key:[I

    add-int/lit8 v2, p1, 0x1

    aput v2, v1, v0

    .line 35
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->loud:[F

    aput p2, v1, v0

    .line 36
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->count:I

    goto :goto_2
.end method

.method public clear()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 40
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->key:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 41
    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->count:I

    .line 42
    return-void
.end method

.method public offset([F[FI)F
    .registers 20

    .prologue
    .line 67
    const/4 v3, -0x1

    .line 68
    const/4 v2, 0x0

    move v4, v3

    :goto_3
    const/16 v3, 0x3e8

    if-ge v2, v3, :cond_17

    .line 69
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->key:[I

    aget v3, v3, v2

    add-int/lit8 v3, v3, -0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 68
    add-int/lit8 v2, v2, 0x1

    move v4, v3

    goto :goto_3

    .line 71
    :cond_17
    if-gez v4, :cond_1c

    .line 72
    const/high16 v2, 0x7fc00000    # Float.NaN

    .line 126
    :goto_1b
    return v2

    .line 74
    :cond_1c
    add-int/lit16 v2, v4, -0x3e8

    add-int/lit8 v5, v2, 0x1

    .line 76
    const/16 v2, 0x3e8

    new-array v6, v2, [F

    .line 77
    const/16 v2, 0x3e8

    new-array v7, v2, [Z

    .line 78
    const/4 v2, 0x0

    move v3, v5

    .line 79
    :goto_2a
    if-gt v3, v4, :cond_61

    .line 80
    if-gez v3, :cond_31

    .line 79
    :cond_2e
    :goto_2e
    add-int/lit8 v3, v3, 0x1

    goto :goto_2a

    .line 83
    :cond_31
    rem-int/lit16 v8, v3, 0x3e8

    .line 84
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->key:[I

    aget v9, v9, v8

    add-int/lit8 v10, v3, 0x1

    if-ne v9, v10, :cond_2e

    .line 85
    sub-int v9, v3, v5

    const-wide/high16 v10, 0x4034000000000000L    # 20.0

    const-wide v12, 0x3f50624dd2f1a9fcL    # 0.001

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->loud:[F

    aget v8, v14, v8

    float-to-double v14, v8

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->max(DD)D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Math;->log10(D)D

    move-result-wide v12

    mul-double/2addr v10, v12

    double-to-float v8, v10

    aput v8, v6, v9

    .line 86
    sub-int v8, v3, v5

    const/4 v9, 0x1

    aput-boolean v9, v7, v8

    .line 87
    add-int/lit8 v2, v2, 0x1

    goto :goto_2e

    .line 90
    :cond_61
    const/16 v3, 0x12c

    if-ge v2, v3, :cond_68

    .line 91
    const/high16 v2, 0x7fc00000    # Float.NaN

    goto :goto_1b

    .line 93
    :cond_68
    const/16 v2, 0x3e8

    new-array v8, v2, [F

    .line 94
    const/4 v2, 0x1

    move v3, v2

    :goto_6e
    const/16 v2, 0x3e8

    if-ge v3, v2, :cond_90

    .line 95
    aget-boolean v2, v7, v3

    if-eqz v2, :cond_8e

    add-int/lit8 v2, v3, -0x1

    aget-boolean v2, v7, v2

    if-eqz v2, :cond_8e

    const/4 v2, 0x0

    aget v4, v6, v3

    add-int/lit8 v9, v3, -0x1

    aget v9, v6, v9

    sub-float/2addr v4, v9

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    :goto_88
    aput v2, v8, v3

    .line 94
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_6e

    .line 95
    :cond_8e
    const/4 v2, 0x0

    goto :goto_88

    .line 98
    :cond_90
    move/from16 v0, p3

    new-array v6, v0, [F

    .line 99
    const v4, 0x358637bd    # 1.0E-6f

    const v3, 0x358637bd    # 1.0E-6f

    .line 100
    const/4 v2, 0x1

    :goto_9b
    move/from16 v0, p3

    if-ge v2, v0, :cond_c0

    .line 101
    aget v7, p1, v2

    add-int/lit8 v9, v2, -0x1

    aget v9, p1, v9

    sub-float/2addr v7, v9

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 102
    aget v7, p2, v2

    add-int/lit8 v9, v2, -0x1

    aget v9, p2, v9

    sub-float/2addr v7, v9

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    invoke-static {v3, v7}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 100
    add-int/lit8 v2, v2, 0x1

    goto :goto_9b

    .line 104
    :cond_c0
    const/4 v2, 0x1

    :goto_c1
    move/from16 v0, p3

    if-ge v2, v0, :cond_e5

    .line 105
    const/4 v7, 0x0

    aget v9, p1, v2

    add-int/lit8 v10, v2, -0x1

    aget v10, p1, v10

    sub-float/2addr v9, v10

    invoke-static {v7, v9}, Ljava/lang/Math;->max(FF)F

    move-result v7

    div-float/2addr v7, v4

    const/4 v9, 0x0

    aget v10, p2, v2

    add-int/lit8 v11, v2, -0x1

    aget v11, p2, v11

    sub-float/2addr v10, v11

    invoke-static {v9, v10}, Ljava/lang/Math;->max(FF)F

    move-result v9

    div-float/2addr v9, v3

    add-float/2addr v7, v9

    aput v7, v6, v2

    .line 104
    add-int/lit8 v2, v2, 0x1

    goto :goto_c1

    .line 107
    :cond_e5
    const/16 v2, 0x29

    new-array v7, v2, [F

    .line 108
    const/high16 v3, -0x40000000    # -2.0f

    .line 109
    const/4 v2, -0x1

    .line 110
    const/16 v4, -0x14

    :goto_ee
    const/16 v9, 0x14

    if-gt v4, v9, :cond_10d

    .line 111
    add-int/lit8 v9, v4, 0x14

    move/from16 v0, p3

    invoke-static {v8, v6, v5, v4, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->corr([F[FIII)F

    move-result v10

    aput v10, v7, v9

    .line 112
    add-int/lit8 v9, v4, 0x14

    aget v9, v7, v9

    cmpl-float v9, v9, v3

    if-lez v9, :cond_10a

    .line 113
    add-int/lit8 v2, v4, 0x14

    aget v3, v7, v2

    .line 114
    add-int/lit8 v2, v4, 0x14

    .line 110
    :cond_10a
    add-int/lit8 v4, v4, 0x1

    goto :goto_ee

    .line 117
    :cond_10d
    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v4

    move-object/from16 v0, p0

    iput v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->quality:F

    .line 118
    const/high16 v4, 0x3e800000    # 0.25f

    cmpg-float v3, v3, v4

    if-ltz v3, :cond_123

    if-lez v2, :cond_123

    array-length v3, v7

    add-int/lit8 v3, v3, -0x1

    if-lt v2, v3, :cond_127

    .line 119
    :cond_123
    const/high16 v2, 0x7fc00000    # Float.NaN

    goto/16 :goto_1b

    .line 122
    :cond_127
    add-int/lit8 v3, v2, -0x1

    aget v3, v7, v3

    aget v4, v7, v2

    add-int/lit8 v5, v2, 0x1

    aget v5, v7, v5

    .line 123
    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v4, v6

    sub-float v4, v3, v4

    add-float/2addr v4, v5

    .line 124
    const/4 v6, 0x0

    cmpg-float v6, v4, v6

    if-gez v6, :cond_152

    const/high16 v6, 0x3f000000    # 0.5f

    sub-float/2addr v3, v5

    mul-float/2addr v3, v6

    div-float/2addr v3, v4

    .line 125
    :goto_141
    add-int/lit8 v2, v2, -0x14

    int-to-float v2, v2

    add-float/2addr v2, v3

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float/2addr v2, v3

    move-object/from16 v0, p0

    iput v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->lagMs:F

    .line 126
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->lagMs:F

    goto/16 :goto_1b

    .line 124
    :cond_152
    const/4 v3, 0x0

    goto :goto_141
.end method

.method public rows(Ljava/lang/String;)V
    .registers 10

    .prologue
    const/16 v7, 0x2c

    const/4 v0, 0x0

    .line 46
    const-string v1, ";"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    move v1, v0

    :goto_b
    if-ge v1, v3, :cond_3f

    aget-object v4, v2, v1

    .line 47
    invoke-virtual {v4, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 48
    if-gtz v5, :cond_19

    .line 46
    :goto_15
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_b

    .line 51
    :cond_19
    add-int/lit8 v0, v5, 0x1

    invoke-virtual {v4, v7, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    .line 53
    const/4 v6, 0x0

    :try_start_20
    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    add-int/lit8 v5, v5, 0x1

    if-lez v0, :cond_3a

    :goto_2c
    invoke-virtual {v4, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    invoke-virtual {p0, v6, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->add(IF)V

    goto :goto_15

    .line 54
    :catch_38
    move-exception v0

    goto :goto_15

    .line 53
    :cond_3a
    invoke-virtual {v4}, Ljava/lang/String;->length()I
    :try_end_3d
    .catch Ljava/lang/NumberFormatException; {:try_start_20 .. :try_end_3d} :catch_38

    move-result v0

    goto :goto_2c

    .line 57
    :cond_3f
    return-void
.end method
