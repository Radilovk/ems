.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;
.super Ljava/lang/Object;
.source "BluetensBeat.java"


# static fields
.field static final BPM_MAX:F = 190.0f

.field static final BPM_MIN:F = 70.0f

.field static final SNAP_MS:I = 0x23

.field static final WINDOW_MS:I = 0x14


# instance fields
.field public beats:[F

.field public bpm:F

.field public confidence:F

.field public count:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    const/4 v0, 0x0

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    return-void
.end method

.method static at([FFI)F
    .registers 7

    .prologue
    .line 125
    float-to-int v0, p1

    .line 126
    add-int/lit8 v1, v0, 0x1

    if-lt v1, p2, :cond_7

    .line 127
    const/4 v0, 0x0

    .line 130
    :goto_6
    return v0

    .line 129
    :cond_7
    int-to-float v1, v0

    sub-float v1, p1, v1

    .line 130
    aget v2, p0, v0

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, v1

    mul-float/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    aget v0, p0, v0

    mul-float/2addr v0, v1

    add-float/2addr v0, v2

    goto :goto_6
.end method

.method static near([FFI)F
    .registers 8

    .prologue
    .line 135
    const/high16 v0, 0x41a00000    # 20.0f

    div-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 136
    const/4 v1, 0x0

    .line 137
    const/4 v0, 0x0

    add-int/lit8 v3, v2, -0x1

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_10
    add-int/lit8 v3, p2, -0x1

    add-int/lit8 v4, v2, 0x1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-gt v0, v3, :cond_23

    .line 138
    aget v3, p0, v0

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 137
    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    .line 140
    :cond_23
    return v1
.end method

.method public static track([FI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;
    .registers 26

    .prologue
    .line 35
    new-instance v10, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;

    invoke-direct {v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;-><init>()V

    .line 36
    const/16 v2, 0x64

    move/from16 v0, p1

    if-ge v0, v2, :cond_d

    move-object v2, v10

    .line 120
    :goto_c
    return-object v2

    .line 39
    :cond_d
    move/from16 v0, p1

    new-array v13, v0, [F

    .line 40
    const/4 v2, 0x1

    :goto_12
    move/from16 v0, p1

    if-ge v2, v0, :cond_27

    .line 41
    const/4 v3, 0x0

    aget v4, p0, v2

    add-int/lit8 v5, v2, -0x1

    aget v5, p0, v5

    sub-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    aput v3, v13, v2

    .line 40
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 44
    :cond_27
    const/16 v2, 0x2328

    move/from16 v0, p1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 45
    const/4 v6, 0x0

    .line 46
    const/4 v5, 0x0

    .line 47
    const/high16 v4, 0x428c0000    # 70.0f

    :goto_33
    const/high16 v2, 0x433e0000    # 190.0f

    cmpg-float v2, v4, v2

    if-gtz v2, :cond_b0

    .line 48
    const v2, 0x476a6000    # 60000.0f

    div-float/2addr v2, v4

    const/high16 v3, 0x41a00000    # 20.0f

    div-float v9, v2, v3

    .line 49
    const-wide/16 v2, 0x0

    .line 50
    const/4 v7, 0x0

    :goto_44
    if-ge v7, v8, :cond_80

    .line 51
    aget v11, v13, v7

    const/4 v12, 0x0

    cmpg-float v11, v11, v12

    if-gtz v11, :cond_50

    .line 50
    :goto_4d
    add-int/lit8 v7, v7, 0x1

    goto :goto_44

    .line 54
    :cond_50
    aget v11, v13, v7

    int-to-float v12, v7

    add-float/2addr v12, v9

    move/from16 v0, p1

    invoke-static {v13, v12, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->at([FFI)F

    move-result v12

    const/high16 v14, 0x3f000000    # 0.5f

    int-to-float v15, v7

    const/high16 v16, 0x40000000    # 2.0f

    mul-float v16, v16, v9

    add-float v15, v15, v16

    move/from16 v0, p1

    invoke-static {v13, v15, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->at([FFI)F

    move-result v15

    mul-float/2addr v14, v15

    add-float/2addr v12, v14

    const/high16 v14, 0x3e800000    # 0.25f

    int-to-float v15, v7

    const/high16 v16, 0x40800000    # 4.0f

    mul-float v16, v16, v9

    add-float v15, v15, v16

    move/from16 v0, p1

    invoke-static {v13, v15, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->at([FFI)F

    move-result v15

    mul-float/2addr v14, v15

    add-float/2addr v12, v14

    mul-float/2addr v11, v12

    float-to-double v14, v11

    add-double/2addr v2, v14

    goto :goto_4d

    .line 56
    :cond_80
    float-to-double v14, v4

    const-wide/high16 v16, 0x405e000000000000L    # 120.0

    div-double v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Math;->log(D)D

    move-result-wide v14

    const-wide/high16 v16, 0x4000000000000000L    # 2.0

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->log(D)D

    move-result-wide v16

    div-double v14, v14, v16

    const-wide v16, 0x3fe999999999999aL    # 0.8

    div-double v14, v14, v16

    .line 57
    const-wide/high16 v16, -0x4020000000000000L    # -0.5

    mul-double v16, v16, v14

    mul-double v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Math;->exp(D)D

    move-result-wide v14

    mul-double/2addr v2, v14

    .line 58
    float-to-double v14, v6

    cmpl-double v7, v2, v14

    if-lez v7, :cond_1d9

    .line 59
    double-to-float v3, v2

    move v2, v4

    .line 47
    :goto_aa
    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    move v5, v2

    move v6, v3

    goto :goto_33

    .line 63
    :cond_b0
    const/4 v2, 0x0

    cmpg-float v2, v5, v2

    if-gtz v2, :cond_b8

    move-object v2, v10

    .line 64
    goto/16 :goto_c

    .line 66
    :cond_b8
    const v2, 0x476a6000    # 60000.0f

    div-float v11, v2, v5

    .line 68
    const/4 v7, 0x0

    .line 69
    const/4 v6, 0x0

    .line 70
    const/4 v3, 0x0

    :goto_c0
    cmpg-float v2, v3, v11

    if-gez v2, :cond_e8

    .line 71
    const/4 v4, 0x0

    move v2, v3

    .line 72
    :goto_c6
    const v8, 0x469c4000    # 20000.0f

    mul-int/lit8 v9, p1, 0x14

    int-to-float v9, v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    cmpg-float v8, v2, v8

    if-gez v8, :cond_dd

    .line 73
    move/from16 v0, p1

    invoke-static {v13, v2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->near([FFI)F

    move-result v8

    add-float/2addr v4, v8

    .line 72
    add-float/2addr v2, v11

    goto :goto_c6

    .line 75
    :cond_dd
    cmpl-float v2, v4, v6

    if-lez v2, :cond_1d5

    move v2, v3

    .line 70
    :goto_e2
    const/high16 v6, 0x41200000    # 10.0f

    add-float/2addr v3, v6

    move v6, v4

    move v7, v2

    goto :goto_c0

    .line 81
    :cond_e8
    mul-int/lit8 v2, p1, 0x14

    int-to-float v2, v2

    const v3, 0x3f666666    # 0.9f

    mul-float/2addr v3, v11

    div-float/2addr v2, v3

    float-to-int v2, v2

    add-int/lit8 v2, v2, 0x4

    new-array v14, v2, [F

    .line 82
    const/4 v2, 0x0

    .line 83
    const/4 v9, 0x0

    .line 86
    mul-int/lit8 v3, p1, 0x14

    int-to-float v15, v3

    move v8, v11

    move v6, v2

    .line 87
    :goto_fc
    cmpg-float v2, v7, v15

    if-gez v2, :cond_191

    array-length v2, v14

    if-ge v6, v2, :cond_191

    .line 88
    add-int/lit8 v12, v6, 0x1

    aput v7, v14, v6

    .line 89
    add-float/2addr v7, v8

    .line 90
    const v2, 0x3df5c28f    # 0.12f

    mul-float v16, v2, v8

    .line 91
    const v2, 0x3d75c28f    # 0.06f

    mul-float v17, v2, v8

    .line 92
    const/4 v4, 0x0

    .line 93
    const/4 v3, -0x1

    .line 94
    const/4 v2, 0x0

    sub-float v6, v7, v16

    const/high16 v18, 0x41a00000    # 20.0f

    div-float v6, v6, v18

    float-to-int v6, v6

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v2

    :goto_120
    add-int/lit8 v6, p1, -0x1

    add-float v18, v7, v16

    const/high16 v19, 0x41a00000    # 20.0f

    div-float v18, v18, v19

    move/from16 v0, v18

    float-to-int v0, v0

    move/from16 v18, v0

    move/from16 v0, v18

    invoke-static {v6, v0}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-gt v2, v6, :cond_15b

    .line 95
    mul-int/lit8 v6, v2, 0x14

    int-to-float v6, v6

    sub-float/2addr v6, v7

    div-float v6, v6, v17

    .line 96
    aget v18, v13, v2

    const-wide/high16 v20, -0x4020000000000000L    # -0.5

    float-to-double v0, v6

    move-wide/from16 v22, v0

    mul-double v20, v20, v22

    float-to-double v0, v6

    move-wide/from16 v22, v0

    mul-double v20, v20, v22

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->exp(D)D

    move-result-wide v20

    move-wide/from16 v0, v20

    double-to-float v6, v0

    mul-float v6, v6, v18

    .line 97
    cmpl-float v18, v6, v4

    if-lez v18, :cond_158

    move v3, v2

    move v4, v6

    .line 94
    :cond_158
    add-int/lit8 v2, v2, 0x1

    goto :goto_120

    .line 102
    :cond_15b
    if-ltz v3, :cond_18d

    aget v2, v13, v3

    const v4, 0x3e19999a    # 0.15f

    cmpl-float v2, v2, v4

    if-ltz v2, :cond_18d

    .line 103
    mul-int/lit8 v2, v3, 0x14

    int-to-float v2, v2

    sub-float v3, v2, v7

    .line 104
    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, v3

    add-float/2addr v2, v7

    .line 105
    const v4, 0x3f75c28f    # 0.96f

    mul-float/2addr v4, v11

    const v6, 0x3f851eb8    # 1.04f

    mul-float/2addr v6, v11

    const v7, 0x3d4ccccd    # 0.05f

    mul-float/2addr v3, v7

    add-float/2addr v3, v8

    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 106
    add-int/lit8 v4, v9, 0x1

    :goto_187
    move v7, v2

    move v8, v3

    move v9, v4

    move v6, v12

    .line 110
    goto/16 :goto_fc

    :cond_18d
    move v2, v7

    move v3, v8

    move v4, v9

    .line 108
    goto :goto_187

    .line 111
    :cond_191
    invoke-static {v14, v6}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v2

    iput-object v2, v10, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    .line 112
    iput v6, v10, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    .line 113
    if-lez v6, :cond_1be

    int-to-float v2, v9

    int-to-float v3, v6

    div-float/2addr v2, v3

    :goto_19e
    iput v2, v10, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->confidence:F

    .line 114
    const/4 v2, 0x1

    add-int/lit8 v3, v6, -0x1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    new-array v3, v2, [F

    .line 115
    const/4 v2, 0x1

    :goto_1aa
    if-ge v2, v6, :cond_1c0

    .line 116
    add-int/lit8 v4, v2, -0x1

    iget-object v7, v10, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    aget v7, v7, v2

    iget-object v8, v10, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    add-int/lit8 v9, v2, -0x1

    aget v8, v8, v9

    sub-float/2addr v7, v8

    aput v7, v3, v4

    .line 115
    add-int/lit8 v2, v2, 0x1

    goto :goto_1aa

    .line 113
    :cond_1be
    const/4 v2, 0x0

    goto :goto_19e

    .line 118
    :cond_1c0
    invoke-static {v3}, Ljava/util/Arrays;->sort([F)V

    .line 119
    const/4 v2, 0x2

    if-le v6, v2, :cond_1d0

    const v2, 0x476a6000    # 60000.0f

    array-length v4, v3

    div-int/lit8 v4, v4, 0x2

    aget v3, v3, v4

    div-float v5, v2, v3

    :cond_1d0
    iput v5, v10, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->bpm:F

    move-object v2, v10

    .line 120
    goto/16 :goto_c

    :cond_1d5
    move v4, v6

    move v2, v7

    goto/16 :goto_e2

    :cond_1d9
    move v2, v5

    move v3, v6

    goto/16 :goto_aa
.end method


# virtual methods
.method public snap(I)I
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 145
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->steady()Z

    move-result v0

    if-nez v0, :cond_8

    .line 163
    :cond_7
    :goto_7
    return p1

    .line 149
    :cond_8
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    add-int/lit8 v0, v0, -0x1

    .line 150
    int-to-float v1, p1

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    aget v3, v3, v2

    cmpg-float v1, v1, v3

    if-ltz v1, :cond_7

    int-to-float v1, p1

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    aget v3, v3, v0

    cmpl-float v1, v1, v3

    if-gez v1, :cond_7

    .line 153
    :goto_1e
    sub-int v1, v0, v2

    const/4 v3, 0x1

    if-le v1, v3, :cond_34

    .line 154
    add-int v1, v2, v0

    ushr-int/lit8 v1, v1, 0x1

    .line 155
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    aget v3, v3, v1

    int-to-float v4, p1

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_32

    move v2, v1

    .line 156
    goto :goto_1e

    :cond_32
    move v0, v1

    .line 158
    goto :goto_1e

    .line 161
    :cond_34
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    add-int/lit8 v1, v2, 0x1

    aget v0, v0, v1

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    aget v1, v1, v2

    sub-float/2addr v0, v1

    const/high16 v1, 0x40800000    # 4.0f

    div-float/2addr v0, v1

    .line 162
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    aget v1, v1, v2

    int-to-float v3, p1

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    aget v2, v4, v2

    sub-float v2, v3, v2

    div-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    .line 163
    int-to-float v1, p1

    sub-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x420c0000    # 35.0f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_7

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    goto :goto_7
.end method

.method public steady()Z
    .registers 3

    .prologue
    .line 31
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->confidence:F

    const/high16 v1, 0x3f400000    # 0.75f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_10

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    const/16 v1, 0x8

    if-lt v0, v1, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method
