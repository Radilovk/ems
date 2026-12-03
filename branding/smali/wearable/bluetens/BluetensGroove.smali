.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;
.super Ljava/lang/Object;
.source "BluetensGroove.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;
    }
.end annotation


# static fields
.field public static final BARS:I = 0x4

.field public static final BASS:I = 0x4

.field public static final BODY_LEAD_MS:I = 0x28

.field public static final HIGH:I = 0x2

.field public static final MAX_PATTERNS:I = 0x8

.field public static final MID:I = 0x3

.field public static final NONE:I = 0x0

.field public static final PHRASE:I = 0x40

.field public static final PREROLL_MS:I = 0x6e

.field public static final STEPS_PER_BAR:I = 0x10

.field public static final STEPS_PER_BEAT:I = 0x4

.field public static final TAP:I = 0x1

.field public static final WAIT_FILE:Ljava/lang/String; = "XQW"


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static cluster(Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;ILjava/util/List;Ljava/util/List;)[I
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;",
            "I",
            "Ljava/util/List",
            "<[B>;",
            "Ljava/util/List",
            "<[B>;)[I"
        }
    .end annotation

    .prologue
    .line 256
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->kind:[B

    array-length v2, v2

    sub-int v2, v2, p1

    int-to-double v2, v2

    const-wide/high16 v4, 0x4050000000000000L    # 64.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v7, v2

    .line 257
    const/4 v2, 0x0

    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v2

    new-array v8, v2, [I

    .line 258
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 259
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 260
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 261
    const/4 v2, 0x0

    move v6, v2

    :goto_2d
    if-ge v6, v7, :cond_ce

    .line 262
    const/16 v2, 0x40

    new-array v13, v2, [B

    const/16 v2, 0x40

    new-array v5, v2, [B

    .line 263
    const/4 v3, 0x0

    .line 264
    const/4 v2, 0x0

    move v4, v2

    :goto_3a
    const/16 v2, 0x40

    if-ge v4, v2, :cond_68

    .line 265
    mul-int/lit8 v2, v6, 0x40

    add-int v2, v2, p1

    add-int/2addr v2, v4

    .line 266
    if-ltz v2, :cond_16d

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->kind:[B

    array-length v14, v14

    if-ge v2, v14, :cond_16d

    .line 267
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->kind:[B

    aget-byte v14, v14, v2

    aput-byte v14, v13, v4

    .line 268
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->level:[B

    aget-byte v2, v14, v2

    aput-byte v2, v5, v4

    .line 269
    aget-byte v2, v13, v4

    if-eqz v2, :cond_66

    const/4 v2, 0x1

    :goto_61
    or-int/2addr v2, v3

    .line 264
    :goto_62
    add-int/lit8 v4, v4, 0x1

    move v3, v2

    goto :goto_3a

    .line 269
    :cond_66
    const/4 v2, 0x0

    goto :goto_61

    .line 272
    :cond_68
    invoke-interface {v11, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 273
    invoke-interface {v12, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 274
    if-nez v3, :cond_77

    .line 275
    const/4 v2, -0x1

    aput v2, v8, v6

    .line 261
    :goto_73
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    goto :goto_2d

    .line 278
    :cond_77
    const/4 v5, -0x1

    const v4, 0x7fffffff

    .line 279
    const/4 v2, 0x0

    move v3, v2

    :goto_7d
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :cond_95

    .line 280
    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v13, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->distance([B[B)I

    move-result v2

    .line 281
    if-ge v2, v4, :cond_91

    move v4, v2

    move v5, v3

    .line 279
    :cond_91
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_7d

    .line 286
    :cond_95
    if-ltz v5, :cond_a3

    const/16 v2, 0xa

    if-le v4, v2, :cond_b8

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x8

    if-ge v2, v3, :cond_b8

    .line 287
    :cond_a3
    invoke-interface {v9, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 288
    const/4 v2, 0x1

    new-array v2, v2, [I

    const/4 v3, 0x0

    aput v6, v2, v3

    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 289
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    aput v2, v8, v6

    goto :goto_73

    .line 291
    :cond_b8
    aput v5, v8, v6

    .line 292
    invoke-interface {v10, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    .line 293
    array-length v3, v2

    add-int/lit8 v3, v3, 0x1

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v3

    .line 294
    array-length v2, v2

    aput v6, v3, v2

    .line 295
    invoke-interface {v10, v5, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_73

    .line 298
    :cond_ce
    if-eqz p2, :cond_16c

    .line 300
    const/4 v2, 0x0

    move v4, v2

    :goto_d2
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v2

    if-ge v4, v2, :cond_16c

    .line 301
    const/16 v2, 0x40

    new-array v7, v2, [B

    const/16 v2, 0x40

    new-array v13, v2, [B

    .line 302
    invoke-interface {v10, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    .line 303
    const/4 v3, 0x0

    move v6, v3

    :goto_e8
    const/16 v3, 0x40

    if-ge v6, v3, :cond_15d

    .line 304
    const/4 v3, 0x5

    new-array v14, v3, [I

    .line 305
    const/4 v3, 0x5

    new-array v15, v3, [I

    .line 306
    array-length v0, v2

    move/from16 v16, v0

    const/4 v3, 0x0

    move v5, v3

    :goto_f7
    move/from16 v0, v16

    if-ge v5, v0, :cond_125

    aget v17, v2, v5

    .line 307
    move/from16 v0, v17

    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    aget-byte v18, v3, v6

    .line 308
    aget v3, v14, v18

    add-int/lit8 v3, v3, 0x1

    aput v3, v14, v18

    .line 309
    aget v19, v15, v18

    move/from16 v0, v17

    invoke-interface {v12, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    aget-byte v3, v3, v6

    move/from16 v0, v19

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    aput v3, v15, v18

    .line 306
    add-int/lit8 v3, v5, 0x1

    move v5, v3

    goto :goto_f7

    .line 311
    :cond_125
    const/4 v3, 0x0

    .line 312
    const/4 v5, 0x1

    :goto_127
    const/16 v16, 0x5

    move/from16 v0, v16

    if-ge v5, v0, :cond_148

    .line 313
    aget v16, v14, v5

    mul-int/lit8 v16, v16, 0x2

    array-length v0, v2

    move/from16 v17, v0

    move/from16 v0, v16

    move/from16 v1, v17

    if-lt v0, v1, :cond_145

    aget v16, v14, v5

    aget v17, v14, v3

    move/from16 v0, v16

    move/from16 v1, v17

    if-lt v0, v1, :cond_145

    move v3, v5

    .line 312
    :cond_145
    add-int/lit8 v5, v5, 0x1

    goto :goto_127

    .line 317
    :cond_148
    int-to-byte v5, v3

    aput-byte v5, v7, v6

    .line 318
    if-nez v3, :cond_155

    const/4 v3, 0x0

    :goto_14e
    int-to-byte v3, v3

    aput-byte v3, v13, v6

    .line 303
    add-int/lit8 v3, v6, 0x1

    move v6, v3

    goto :goto_e8

    .line 318
    :cond_155
    const/4 v5, 0x1

    aget v3, v15, v3

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    goto :goto_14e

    .line 320
    :cond_15d
    move-object/from16 v0, p2

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 321
    move-object/from16 v0, p3

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 300
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto/16 :goto_d2

    .line 324
    :cond_16c
    return-object v8

    :cond_16d
    move v2, v3

    goto/16 :goto_62
.end method

.method static cost(Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;I)J
    .registers 13

    .prologue
    const/16 v10, 0x40

    const/4 v2, 0x0

    .line 227
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 228
    invoke-static {p0, p1, v6, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->cluster(Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;ILjava/util/List;Ljava/util/List;)[I

    move-result-object v7

    .line 229
    const-wide/16 v4, 0x0

    move v1, v2

    .line 230
    :goto_14
    array-length v0, v7

    if-ge v1, v0, :cond_4a

    .line 231
    aget v0, v7, v1

    if-gez v0, :cond_1f

    .line 230
    :goto_1b
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_14

    .line 234
    :cond_1f
    new-array v8, v10, [B

    move v3, v2

    .line 235
    :goto_22
    if-ge v3, v10, :cond_3b

    .line 236
    mul-int/lit8 v0, v1, 0x40

    add-int/2addr v0, p1

    add-int/2addr v0, v3

    .line 237
    if-ltz v0, :cond_39

    iget-object v9, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->kind:[B

    array-length v9, v9

    if-ge v0, v9, :cond_39

    iget-object v9, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->kind:[B

    aget-byte v0, v9, v0

    :goto_33
    aput-byte v0, v8, v3

    .line 235
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_22

    :cond_39
    move v0, v2

    .line 237
    goto :goto_33

    .line 239
    :cond_3b
    aget v0, v7, v1

    invoke-interface {v6, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v8, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->distance([B[B)I

    move-result v0

    int-to-long v8, v0

    add-long/2addr v4, v8

    goto :goto_1b

    .line 241
    :cond_4a
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    add-long/2addr v0, v4

    return-wide v0
.end method

.method static distance([B[B)I
    .registers 7

    .prologue
    const/4 v4, 0x3

    const/4 v0, 0x0

    .line 245
    move v2, v0

    move v1, v0

    .line 246
    :goto_4
    const/16 v0, 0x40

    if-ge v2, v0, :cond_1e

    .line 247
    aget-byte v0, p0, v2

    aget-byte v3, p1, v2

    if-eq v0, v3, :cond_1f

    .line 248
    aget-byte v0, p0, v2

    if-ge v0, v4, :cond_16

    aget-byte v0, p1, v2

    if-lt v0, v4, :cond_1c

    :cond_16
    const/4 v0, 0x2

    :goto_17
    add-int/2addr v0, v1

    .line 246
    :goto_18
    add-int/lit8 v2, v2, 0x1

    move v1, v0

    goto :goto_4

    .line 248
    :cond_1c
    const/4 v0, 0x1

    goto :goto_17

    .line 251
    :cond_1e
    return v1

    :cond_1f
    move v0, v1

    goto :goto_18
.end method

.method public static fit(Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;
    .registers 25

    .prologue
    .line 72
    new-instance v16, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;

    invoke-direct/range {v16 .. v16}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;-><init>()V

    .line 73
    if-eqz p0, :cond_f

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    const/16 v3, 0x8

    if-ge v2, v3, :cond_34

    .line 74
    :cond_f
    if-eqz p0, :cond_31

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->bpm:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_31

    .line 75
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->bpm:F

    move-object/from16 v0, v16

    iput v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->bpm:F

    .line 76
    const-wide v2, 0x40ed4c0000000000L    # 60000.0

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->bpm:F

    float-to-double v4, v4

    div-double/2addr v2, v4

    move-object/from16 v0, v16

    iput-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->beatMs:D

    :cond_31
    move-object/from16 v2, v16

    .line 138
    :goto_33
    return-object v2

    .line 80
    :cond_34
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    new-array v0, v2, [Z

    move-object/from16 v18, v0

    .line 81
    const/4 v2, 0x2

    :goto_3d
    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    if-ge v2, v3, :cond_49

    .line 82
    const/4 v3, 0x1

    aput-boolean v3, v18, v2

    .line 81
    add-int/lit8 v2, v2, 0x1

    goto :goto_3d

    .line 84
    :cond_49
    const-wide/16 v14, 0x0

    const-wide/16 v12, 0x0

    .line 85
    const/4 v2, 0x0

    move/from16 v17, v2

    :goto_50
    const/4 v2, 0x2

    move/from16 v0, v17

    if-ge v0, v2, :cond_a7

    .line 86
    const-wide/16 v10, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v4, 0x0

    .line 87
    const/4 v3, 0x0

    .line 88
    const/4 v2, 0x0

    :goto_5f
    move-object/from16 v0, p0

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    move/from16 v19, v0

    move/from16 v0, v19

    if-ge v2, v0, :cond_a4

    .line 89
    aget-boolean v19, v18, v2

    if-eqz v19, :cond_a1

    .line 90
    int-to-double v0, v2

    move-wide/from16 v20, v0

    add-double v10, v10, v20

    .line 91
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    move-object/from16 v19, v0

    aget v19, v19, v2

    move/from16 v0, v19

    float-to-double v0, v0

    move-wide/from16 v20, v0

    add-double v8, v8, v20

    .line 92
    int-to-double v0, v2

    move-wide/from16 v20, v0

    int-to-double v0, v2

    move-wide/from16 v22, v0

    mul-double v20, v20, v22

    add-double v6, v6, v20

    .line 93
    int-to-double v0, v2

    move-wide/from16 v20, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    move-object/from16 v19, v0

    aget v19, v19, v2

    move/from16 v0, v19

    float-to-double v0, v0

    move-wide/from16 v22, v0

    mul-double v20, v20, v22

    add-double v4, v4, v20

    .line 94
    add-int/lit8 v3, v3, 0x1

    .line 88
    :cond_a1
    add-int/lit8 v2, v2, 0x1

    goto :goto_5f

    .line 97
    :cond_a4
    const/4 v2, 0x6

    if-ge v3, v2, :cond_b0

    .line 106
    :cond_a7
    const-wide/16 v2, 0x0

    cmpg-double v2, v14, v2

    if-gtz v2, :cond_f1

    move-object/from16 v2, v16

    .line 107
    goto :goto_33

    .line 100
    :cond_b0
    int-to-double v12, v3

    mul-double/2addr v4, v12

    mul-double v12, v10, v8

    sub-double/2addr v4, v12

    int-to-double v12, v3

    mul-double/2addr v6, v12

    mul-double v12, v10, v10

    sub-double/2addr v6, v12

    div-double v14, v4, v6

    .line 101
    mul-double v4, v14, v10

    sub-double v4, v8, v4

    int-to-double v2, v3

    div-double v12, v4, v2

    .line 102
    const/4 v2, 0x0

    :goto_c4
    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    if-ge v2, v3, :cond_eb

    .line 103
    aget-boolean v3, v18, v2

    if-eqz v3, :cond_e9

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    aget v3, v3, v2

    float-to-double v4, v3

    int-to-double v6, v2

    mul-double/2addr v6, v14

    add-double/2addr v6, v12

    sub-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide/high16 v6, 0x4044000000000000L    # 40.0

    cmpg-double v3, v4, v6

    if-gtz v3, :cond_e9

    const/4 v3, 0x1

    :goto_e4
    aput-boolean v3, v18, v2

    .line 102
    add-int/lit8 v2, v2, 0x1

    goto :goto_c4

    .line 103
    :cond_e9
    const/4 v3, 0x0

    goto :goto_e4

    .line 85
    :cond_eb
    add-int/lit8 v2, v17, 0x1

    move/from16 v17, v2

    goto/16 :goto_50

    .line 109
    :cond_f1
    const-wide v2, 0x40ed4c0000000000L    # 60000.0

    div-double/2addr v2, v14

    .line 110
    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-double v4, v4

    sub-double v4, v2, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide v6, 0x3fbeb851eb851eb8L    # 0.12

    cmpg-double v4, v4, v6

    if-gez v4, :cond_194

    .line 111
    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-double v6, v2

    .line 112
    const-wide v2, 0x40ed4c0000000000L    # 60000.0

    div-double v8, v2, v6

    .line 113
    const-wide/16 v4, 0x0

    .line 114
    const/4 v3, 0x0

    .line 115
    const/4 v2, 0x0

    :goto_11b
    move-object/from16 v0, p0

    iget v10, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    if-ge v2, v10, :cond_135

    .line 116
    aget-boolean v10, v18, v2

    if-eqz v10, :cond_132

    .line 117
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    aget v10, v10, v2

    float-to-double v10, v10

    int-to-double v14, v2

    mul-double/2addr v14, v8

    sub-double/2addr v10, v14

    add-double/2addr v4, v10

    .line 118
    add-int/lit8 v3, v3, 0x1

    .line 115
    :cond_132
    add-int/lit8 v2, v2, 0x1

    goto :goto_11b

    .line 121
    :cond_135
    if-lez v3, :cond_15c

    int-to-double v2, v3

    div-double v2, v4, v2

    :goto_13a
    move-wide v4, v6

    move-wide v12, v2

    .line 123
    :goto_13c
    const-wide/16 v6, 0x0

    .line 124
    const/4 v3, 0x0

    .line 125
    const/4 v2, 0x0

    :goto_140
    move-object/from16 v0, p0

    iget v10, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    if-ge v2, v10, :cond_15e

    .line 126
    aget-boolean v10, v18, v2

    if-eqz v10, :cond_159

    .line 127
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    aget v10, v10, v2

    float-to-double v10, v10

    int-to-double v14, v2

    mul-double/2addr v14, v8

    add-double/2addr v14, v12

    sub-double/2addr v10, v14

    .line 128
    mul-double/2addr v10, v10

    add-double/2addr v6, v10

    .line 129
    add-int/lit8 v3, v3, 0x1

    .line 125
    :cond_159
    add-int/lit8 v2, v2, 0x1

    goto :goto_140

    :cond_15c
    move-wide v2, v12

    .line 121
    goto :goto_13a

    .line 132
    :cond_15e
    move-object/from16 v0, v16

    iput-wide v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->beatMs:D

    .line 133
    double-to-float v2, v4

    move-object/from16 v0, v16

    iput v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->bpm:F

    .line 134
    const/4 v2, 0x1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-double v2, v2

    div-double v2, v6, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v2, v2

    move-object/from16 v0, v16

    iput v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->residual:F

    .line 135
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->steady()Z

    move-result v2

    move-object/from16 v0, v16

    iput-boolean v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->steady:Z

    .line 136
    const-wide/high16 v2, 0x4010000000000000L    # 4.0

    mul-double/2addr v2, v8

    .line 137
    div-double v4, v12, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    mul-double/2addr v2, v4

    sub-double v2, v12, v2

    move-object/from16 v0, v16

    iput-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->origin:D

    move-object/from16 v2, v16

    .line 138
    goto/16 :goto_33

    :cond_194
    move-wide v4, v2

    move-wide v8, v14

    goto :goto_13c
.end method

.method public static phraseFileMs(Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;)I
    .registers 5

    .prologue
    .line 384
    const-wide/high16 v0, 0x4050000000000000L    # 64.0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->stepMs()D

    move-result-wide v2

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public static program([B[BLcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;Z)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;
    .registers 13

    .prologue
    .line 366
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;-><init>()V

    .line 367
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v1

    const/16 v2, 0x6e

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->silence(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;I)V

    .line 368
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v1

    const/4 v4, 0x0

    const/16 v5, 0x40

    invoke-virtual {p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->stepMs()D

    move-result-wide v6

    move-object v2, p0

    move-object v3, p1

    move v8, p3

    invoke-static/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->steps(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;[B[BIIDZ)V

    .line 369
    const/16 v1, 0x3c

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v1

    const/16 v2, 0x3e8

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->silence(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;I)V

    .line 370
    return-object v0
.end method

.method public static score(Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;I[I[I[FI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;
    .registers 22

    .prologue
    .line 178
    new-instance v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;

    invoke-direct {v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;-><init>()V

    .line 179
    move-object/from16 v0, p0

    iput-object v0, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->grid:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;

    .line 180
    move/from16 v0, p1

    int-to-double v2, v0

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->origin:D

    sub-double/2addr v2, v4

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->stepMs()D

    move-result-wide v4

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    add-int/lit8 v2, v2, 0x1

    .line 181
    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    new-array v2, v2, [B

    iput-object v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->kind:[B

    .line 182
    iget-object v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->kind:[B

    array-length v2, v2

    new-array v2, v2, [B

    iput-object v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->level:[B

    .line 183
    const/4 v2, 0x1

    move/from16 v0, p5

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    new-array v6, v2, [F

    .line 184
    const/4 v2, 0x0

    .line 185
    const/4 v3, 0x0

    move v5, v3

    :goto_39
    move/from16 v0, p5

    if-ge v5, v0, :cond_c4

    .line 186
    aget v3, p3, v5

    if-nez v3, :cond_49

    const/4 v3, 0x4

    move v4, v3

    .line 188
    :goto_43
    if-nez v4, :cond_5c

    .line 185
    :cond_45
    :goto_45
    add-int/lit8 v3, v5, 0x1

    move v5, v3

    goto :goto_39

    .line 186
    :cond_49
    aget v3, p3, v5

    const/4 v4, 0x1

    if-ne v3, v4, :cond_51

    const/4 v3, 0x3

    move v4, v3

    goto :goto_43

    .line 187
    :cond_51
    aget v3, p3, v5

    const/4 v4, 0x2

    if-ne v3, v4, :cond_59

    const/4 v3, 0x2

    move v4, v3

    goto :goto_43

    :cond_59
    const/4 v3, 0x0

    move v4, v3

    goto :goto_43

    .line 191
    :cond_5c
    aget v3, p2, v5

    int-to-double v10, v3

    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->origin:D

    sub-double/2addr v10, v12

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->stepMs()D

    move-result-wide v12

    div-double/2addr v10, v12

    .line 192
    invoke-static {v10, v11}, Ljava/lang/Math;->round(D)J

    move-result-wide v12

    .line 193
    const-wide/16 v14, 0x0

    cmp-long v3, v12, v14

    if-ltz v3, :cond_45

    iget-object v3, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->kind:[B

    array-length v3, v3

    int-to-long v14, v3

    cmp-long v3, v12, v14

    if-gez v3, :cond_45

    .line 196
    add-int/lit8 v3, v2, 0x1

    long-to-double v14, v12

    sub-double/2addr v10, v14

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->stepMs()D

    move-result-wide v14

    mul-double/2addr v10, v14

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    double-to-float v7, v10

    aput v7, v6, v2

    .line 197
    aget v2, p4, v5

    const v7, 0x3ee66666    # 0.45f

    cmpg-float v2, v2, v7

    if-gez v2, :cond_b8

    const/4 v2, 0x1

    .line 198
    :goto_95
    iget-object v7, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->kind:[B

    long-to-int v8, v12

    aget-byte v7, v7, v8

    if-gt v4, v7, :cond_aa

    iget-object v7, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->kind:[B

    long-to-int v8, v12

    aget-byte v7, v7, v8

    if-ne v4, v7, :cond_b6

    iget-object v7, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->level:[B

    long-to-int v8, v12

    aget-byte v7, v7, v8

    if-le v2, v7, :cond_b6

    .line 199
    :cond_aa
    iget-object v7, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->kind:[B

    long-to-int v8, v12

    int-to-byte v4, v4

    aput-byte v4, v7, v8

    .line 200
    iget-object v4, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->level:[B

    long-to-int v7, v12

    int-to-byte v2, v2

    aput-byte v2, v4, v7

    :cond_b6
    move v2, v3

    goto :goto_45

    .line 197
    :cond_b8
    aget v2, p4, v5

    const/high16 v7, 0x3f400000    # 0.75f

    cmpg-float v2, v2, v7

    if-gez v2, :cond_c2

    const/4 v2, 0x2

    goto :goto_95

    :cond_c2
    const/4 v2, 0x3

    goto :goto_95

    .line 203
    :cond_c4
    iput v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->hits:I

    .line 204
    if-lez v2, :cond_d2

    .line 205
    const/4 v3, 0x0

    invoke-static {v6, v3, v2}, Ljava/util/Arrays;->sort([FII)V

    .line 206
    div-int/lit8 v2, v2, 0x2

    aget v2, v6, v2

    iput v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->onGridMs:F

    .line 210
    :cond_d2
    const/4 v7, 0x0

    .line 211
    const-wide v4, 0x7fffffffffffffffL

    .line 212
    const/4 v2, 0x0

    move v8, v2

    :goto_da
    const/16 v2, 0x10

    if-ge v8, v2, :cond_f5

    .line 213
    mul-int/lit8 v3, v8, 0x4

    if-lez v8, :cond_f3

    const/16 v2, 0x40

    :goto_e4
    sub-int v6, v3, v2

    .line 214
    invoke-static {v9, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->cost(Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;I)J

    move-result-wide v2

    .line 215
    cmp-long v10, v2, v4

    if-gez v10, :cond_104

    .line 212
    :goto_ee
    add-int/lit8 v8, v8, 0x1

    move-wide v4, v2

    move v7, v6

    goto :goto_da

    .line 213
    :cond_f3
    const/4 v2, 0x0

    goto :goto_e4

    .line 220
    :cond_f5
    iput v7, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->offset:I

    .line 221
    iget v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->offset:I

    iget-object v3, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->patKind:Ljava/util/List;

    iget-object v4, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->patLevel:Ljava/util/List;

    invoke-static {v9, v2, v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->cluster(Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;ILjava/util/List;Ljava/util/List;)[I

    move-result-object v2

    iput-object v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->phraseOf:[I

    .line 222
    return-object v9

    :cond_104
    move-wide v2, v4

    move v6, v7

    goto :goto_ee
.end method

.method public static sendAt(DDDII)D
    .registers 12

    .prologue
    .line 394
    sub-double v0, p4, p2

    add-double/2addr v0, p0

    const-wide v2, 0x405b800000000000L    # 110.0

    sub-double/2addr v0, v2

    int-to-double v2, p6

    sub-double/2addr v0, v2

    const-wide/high16 v2, 0x4044000000000000L    # 40.0

    sub-double/2addr v0, v2

    int-to-double v2, p7

    add-double/2addr v0, v2

    return-wide v0
.end method

.method static shape(III)[I
    .registers 11

    .prologue
    const/4 v7, 0x5

    const/4 v6, 0x2

    const/4 v5, 0x0

    const/4 v4, 0x1

    const/4 v1, 0x3

    .line 331
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v3, v0, -0x1

    .line 332
    packed-switch p0, :pswitch_data_5c

    .line 342
    new-array v0, v1, [I

    fill-array-data v0, :array_68

    :goto_17
    return-object v0

    .line 334
    :pswitch_18
    new-array v2, v1, [I

    const/16 v0, 0x1f4

    aput v0, v2, v5

    const/16 v0, 0x5a

    if-lt p2, v0, :cond_30

    const/4 v0, 0x4

    :goto_23
    aput v0, v2, v4

    new-array v0, v1, [I

    fill-array-data v0, :array_72

    aget v0, v0, v3

    aput v0, v2, v6

    move-object v0, v2

    goto :goto_17

    :cond_30
    move v0, v1

    goto :goto_23

    .line 336
    :pswitch_32
    new-array v0, v1, [I

    const/16 v2, 0x3e8

    aput v2, v0, v5

    aput v7, v0, v4

    new-array v1, v1, [I

    fill-array-data v1, :array_7c

    aget v1, v1, v3

    aput v1, v0, v6

    goto :goto_17

    .line 338
    :pswitch_44
    new-array v0, v1, [I

    const/16 v2, 0x2710

    aput v2, v0, v5

    aput v7, v0, v4

    new-array v1, v1, [I

    fill-array-data v1, :array_86

    aget v1, v1, v3

    aput v1, v0, v6

    goto :goto_17

    .line 340
    :pswitch_56
    new-array v0, v1, [I

    fill-array-data v0, :array_90

    goto :goto_17

    .line 332
    :pswitch_data_5c
    .packed-switch 0x1
        :pswitch_56
        :pswitch_44
        :pswitch_32
        :pswitch_18
    .end packed-switch

    .line 342
    :array_68
    .array-data 4
        0x2710
        0x1
        0x14
    .end array-data

    .line 334
    :array_72
    .array-data 4
        0xc8
        0xf0
        0x118
    .end array-data

    .line 336
    :array_7c
    .array-data 4
        0xa0
        0xbe
        0xdc
    .end array-data

    .line 338
    :array_86
    .array-data 4
        0x6e
        0x82
        0x96
    .end array-data

    .line 340
    :array_90
    .array-data 4
        0x2710
        0x1
        0x64
    .end array-data
.end method

.method static silence(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;I)V
    .registers 8

    .prologue
    const/4 v1, 0x1

    .line 347
    const/4 v0, 0x0

    add-int/lit8 v2, p1, -0x1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/16 v3, 0x14

    const/16 v4, 0x2710

    move-object v0, p0

    move v5, v1

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 348
    return-void
.end method

.method static steps(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;[B[BIIDZ)V
    .registers 17

    .prologue
    const/4 v7, 0x0

    const/4 v1, 0x1

    .line 352
    move v6, p3

    :goto_3
    add-int v0, p3, p4

    if-ge v6, v0, :cond_3b

    .line 353
    add-int/lit8 v0, v6, 0x1

    int-to-double v2, v0

    mul-double/2addr v2, p5

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    int-to-double v4, v6

    mul-double/2addr v4, p5

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    sub-long/2addr v2, v4

    long-to-int v2, v2

    .line 354
    aget-byte v0, p1, v6

    .line 355
    if-nez v0, :cond_1e

    if-eqz p7, :cond_1e

    move v0, v1

    .line 358
    :cond_1e
    aget-byte v3, p2, v6

    invoke-static {v0, v3, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->shape(III)[I

    move-result-object v0

    .line 359
    aget v3, v0, v1

    mul-int/lit16 v3, v3, 0x2710

    aget v4, v0, v7

    div-int/2addr v3, v4

    .line 360
    sub-int/2addr v2, v3

    const/4 v3, 0x2

    aget v3, v0, v3

    aget v4, v0, v7

    aget v5, v0, v1

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 352
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_3

    .line 362
    :cond_3b
    return-void
.end method

.method public static strength(II)I
    .registers 8

    .prologue
    const/4 v0, 0x1

    .line 399
    if-gt p1, v0, :cond_4

    .line 403
    :goto_3
    return v0

    .line 402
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

    .line 403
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

.method public static text([B)Ljava/lang/String;
    .registers 5

    .prologue
    .line 408
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 409
    const/4 v0, 0x0

    :goto_6
    array-length v2, p0

    if-ge v0, v2, :cond_22

    .line 410
    if-lez v0, :cond_14

    rem-int/lit8 v2, v0, 0x10

    if-nez v2, :cond_14

    .line 411
    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 413
    :cond_14
    const-string v2, ".tHMB"

    aget-byte v3, p0, v0

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 409
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 415
    :cond_22
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static waiting(Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;Z)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;
    .registers 11

    .prologue
    const/4 v5, 0x4

    .line 375
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;-><init>()V

    .line 376
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v1

    const/16 v2, 0x6e

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->silence(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;I)V

    .line 377
    new-array v2, v5, [B

    new-array v3, v5, [B

    .line 378
    const/16 v1, 0x258

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->stepMs()D

    move-result-wide v6

    move v8, p1

    invoke-static/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->steps(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;[B[BIIDZ)V

    .line 379
    return-object v0
.end method
