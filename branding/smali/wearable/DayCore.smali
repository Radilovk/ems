.class public final Lcom/isaigu/gymapp/wearable/DayCore;
.super Ljava/lang/Object;
.source "DayCore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/DayCore$Out;,
        Lcom/isaigu/gymapp/wearable/DayCore$In;,
        Lcom/isaigu/gymapp/wearable/DayCore$Line;
    }
.end annotation


# static fields
.field static final DAY_MS:J = 0x5265c00L

.field public static final EMS:I = 0x3

.field public static final HRV:I = 0x0

.field public static final HZ:I = 0x1

.field public static final N:I = 0x4

.field public static final OFF:I = 0x0

.field public static final ON:I = 0x3

.field public static final PULSE:I = 0x1

.field public static final RISE:I = 0x2

.field public static final SLEEP:I = 0x2

.field public static final STEPS:I = 0x5

.field static final WEIGHT:[I

.field static final WINDOW_MS:J = 0xa4cb800L

.field public static final WORKOUT:I = 0x4


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 20
    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Lcom/isaigu/gymapp/wearable/DayCore;->WEIGHT:[I

    return-void

    nop

    :array_a
    .array-data 4
        0x3
        0x2
        0x2
        0x2
        0x2
        0x1
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adapt(Lcom/isaigu/gymapp/wearable/DayCore$Out;IIII)[I
    .registers 16

    .prologue
    const/4 v6, 0x0

    const/4 v10, 0x4

    const/4 v1, 0x2

    const/4 v5, 0x3

    const/4 v2, 0x1

    .line 195
    new-array v3, v10, [I

    aput p1, v3, v6

    aput p2, v3, v2

    aput p3, v3, v1

    aput p4, v3, v5

    .line 196
    if-eqz p0, :cond_1d

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d

    const/16 v0, 0x14

    if-ge p2, v0, :cond_1f

    :cond_1d
    move-object v0, v3

    .line 213
    :goto_1e
    return-object v0

    .line 199
    :cond_1f
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lowest()I

    move-result v0

    .line 201
    iget v4, p0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->overall:I

    if-lez v4, :cond_36

    iget v4, p0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->overall:I

    if-lt v4, v10, :cond_32

    if-gt v0, v1, :cond_32

    move v4, v5

    .line 202
    :goto_2e
    if-lt v4, v10, :cond_3d

    move-object v0, v3

    .line 203
    goto :goto_1e

    .line 201
    :cond_32
    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->overall:I

    move v4, v0

    goto :goto_2e

    :cond_36
    if-gt v0, v5, :cond_3a

    move v4, v5

    goto :goto_2e

    :cond_3a
    const/4 v0, 0x5

    move v4, v0

    goto :goto_2e

    .line 205
    :cond_3d
    if-ne v4, v2, :cond_80

    move v0, v1

    :goto_40
    add-int/2addr v0, p1

    aput v0, v3, v6

    .line 206
    const/16 v6, 0x3e8

    const/16 v0, 0x12c

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result v7

    if-ne v4, v5, :cond_82

    const/16 v0, 0xc8

    :goto_4f
    add-int/2addr v0, v7

    invoke-static {v6, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, v3, v1

    .line 207
    if-gt v4, v1, :cond_76

    const/16 v0, 0x32

    if-le p2, v0, :cond_76

    .line 208
    const/16 v6, 0x32

    int-to-double v8, p2

    if-ne v4, v2, :cond_85

    const-wide v0, 0x3feb333333333333L    # 0.85

    :goto_6a
    mul-double/2addr v0, v8

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, v3, v2

    .line 210
    :cond_76
    if-ne v4, v2, :cond_7e

    if-lt p4, v10, :cond_7e

    .line 211
    add-int/lit8 v0, p4, -0x1

    aput v0, v3, v5

    :cond_7e
    move-object v0, v3

    .line 213
    goto :goto_1e

    :cond_80
    move v0, v2

    .line 205
    goto :goto_40

    .line 206
    :cond_82
    const/16 v0, 0x12c

    goto :goto_4f

    .line 208
    :cond_85
    const-wide v0, 0x3feccccccccccccdL    # 0.9

    goto :goto_6a
.end method

.method static overall(Lcom/isaigu/gymapp/wearable/DayCore$Out;)I
    .registers 14

    .prologue
    const-wide/16 v0, 0x0

    const/4 v7, 0x1

    const/4 v12, 0x2

    const/4 v6, 0x0

    .line 166
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/DayCore$Out;->get(I)Lcom/isaigu/gymapp/wearable/DayCore$Line;

    move-result-object v2

    if-nez v2, :cond_17

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/DayCore$Out;->get(I)Lcom/isaigu/gymapp/wearable/DayCore$Line;

    move-result-object v2

    if-nez v2, :cond_17

    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/wearable/DayCore$Out;->get(I)Lcom/isaigu/gymapp/wearable/DayCore$Line;

    move-result-object v2

    if-eqz v2, :cond_24

    :cond_17
    move v2, v7

    .line 167
    :goto_18
    if-eqz v2, :cond_22

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v2, v12, :cond_26

    :cond_22
    move v0, v6

    .line 182
    :goto_23
    return v0

    :cond_24
    move v2, v6

    .line 166
    goto :goto_18

    .line 171
    :cond_26
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move-wide v2, v0

    move-wide v4, v0

    :goto_2e
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4f

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/DayCore$Line;

    .line 172
    iget v1, v0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->level:I

    sget-object v9, Lcom/isaigu/gymapp/wearable/DayCore;->WEIGHT:[I

    iget v10, v0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->kind:I

    aget v9, v9, v10

    mul-int/2addr v1, v9

    int-to-double v10, v1

    add-double/2addr v4, v10

    .line 173
    sget-object v1, Lcom/isaigu/gymapp/wearable/DayCore;->WEIGHT:[I

    iget v0, v0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->kind:I

    aget v0, v1, v0

    int-to-double v0, v0

    add-double/2addr v0, v2

    move-wide v2, v0

    .line 174
    goto :goto_2e

    .line 175
    :cond_4f
    div-double v0, v4, v2

    .line 176
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/DayCore$Out;->get(I)Lcom/isaigu/gymapp/wearable/DayCore$Line;

    move-result-object v2

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/DayCore$Out;->get(I)Lcom/isaigu/gymapp/wearable/DayCore$Line;

    move-result-object v3

    .line 177
    if-eqz v2, :cond_6b

    if-eqz v3, :cond_6b

    iget v2, v2, Lcom/isaigu/gymapp/wearable/DayCore$Line;->level:I

    if-gt v2, v12, :cond_6b

    iget v2, v3, Lcom/isaigu/gymapp/wearable/DayCore$Line;->level:I

    if-gt v2, v12, :cond_6b

    .line 178
    const-wide v2, 0x3fe6666666666666L    # 0.7

    sub-double/2addr v0, v2

    .line 180
    :cond_6b
    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    .line 182
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lowest()I

    move-result v1

    const/4 v2, 0x5

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lowest()I

    move-result v3

    add-int/lit8 v3, v3, 0x2

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_23
.end method

.method public static read(Lcom/isaigu/gymapp/wearable/DayCore$In;)Lcom/isaigu/gymapp/wearable/DayCore$Out;
    .registers 19

    .prologue
    .line 95
    new-instance v13, Lcom/isaigu/gymapp/wearable/DayCore$Out;

    invoke-direct {v13}, Lcom/isaigu/gymapp/wearable/DayCore$Out;-><init>()V

    .line 96
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->now:J

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->at:J

    sub-long v14, v2, v4

    .line 97
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->at:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_226

    const-wide/32 v2, 0x5265c00

    cmp-long v2, v14, v2

    if-gez v2, :cond_226

    const-wide/32 v2, -0x6ddd00

    cmp-long v2, v14, v2

    if-lez v2, :cond_226

    const/4 v2, 0x1

    move v12, v2

    .line 99
    :goto_29
    if-eqz v12, :cond_121

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->today:Z

    if-eqz v2, :cond_121

    .line 100
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->hrv:I

    const/16 v3, 0x8

    if-lt v2, v3, :cond_83

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->hrv:I

    const/16 v3, 0xfa

    if-gt v2, v3, :cond_83

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->hrv14:I

    const/16 v3, 0x8

    if-lt v2, v3, :cond_83

    .line 101
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->hrv:I

    int-to-double v2, v2

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->hrv14:I

    int-to-double v4, v4

    div-double v6, v2, v4

    .line 102
    const-wide v2, 0x3fd3333333333333L    # 0.3

    cmpl-double v2, v6, v2

    if-ltz v2, :cond_83

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    cmpg-double v2, v6, v2

    if-gtz v2, :cond_83

    .line 103
    iget-object v2, v13, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    new-instance v3, Lcom/isaigu/gymapp/wearable/DayCore$Line;

    const/4 v4, 0x0

    const-wide v8, 0x3fee666666666666L    # 0.95

    cmpl-double v5, v6, v8

    if-ltz v5, :cond_22a

    const/4 v5, 0x5

    :goto_73
    move-object/from16 v0, p0

    iget v6, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->hrv:I

    int-to-double v6, v6

    move-object/from16 v0, p0

    iget v8, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->hrv14:I

    int-to-double v8, v8

    invoke-direct/range {v3 .. v9}, Lcom/isaigu/gymapp/wearable/DayCore$Line;-><init>(IIDD)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 107
    :cond_83
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->rhr:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_c5

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->rhr:I

    const/16 v3, 0x78

    if-gt v2, v3, :cond_c5

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->rhr14:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_c5

    .line 108
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->rhr:I

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->rhr14:I

    sub-int/2addr v2, v3

    .line 109
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v3

    const/16 v4, 0x19

    if-gt v3, v4, :cond_c5

    .line 110
    iget-object v10, v13, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    new-instance v3, Lcom/isaigu/gymapp/wearable/DayCore$Line;

    const/4 v4, 0x1

    const/4 v5, 0x1

    if-gt v2, v5, :cond_251

    const/4 v5, 0x5

    :goto_b5
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->rhr:I

    int-to-double v6, v2

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->rhr14:I

    int-to-double v8, v2

    invoke-direct/range {v3 .. v9}, Lcom/isaigu/gymapp/wearable/DayCore$Line;-><init>(IIDD)V

    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 113
    :cond_c5
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->sleep:D

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    cmpl-double v2, v2, v4

    if-ltz v2, :cond_121

    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->sleep:D

    const-wide/high16 v4, 0x402c000000000000L    # 14.0

    cmpg-double v2, v2, v4

    if-gtz v2, :cond_121

    .line 114
    move-object/from16 v0, p0

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->sleep:D

    .line 115
    const-wide/high16 v2, 0x401c000000000000L    # 7.0

    cmpl-double v2, v6, v2

    if-ltz v2, :cond_267

    const/4 v2, 0x5

    .line 116
    :goto_e4
    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->sleep1:D

    const-wide/high16 v8, 0x4008000000000000L    # 3.0

    cmpl-double v3, v4, v8

    if-ltz v3, :cond_285

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->sleep1:D

    const-wide/high16 v8, 0x402c000000000000L    # 14.0

    cmpg-double v3, v4, v8

    if-gtz v3, :cond_285

    const/4 v3, 0x1

    move v10, v3

    .line 117
    :goto_fa
    if-eqz v10, :cond_3a6

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->sleep1:D

    const-wide/high16 v8, 0x4016000000000000L    # 5.5

    cmpg-double v3, v4, v8

    if-gez v3, :cond_3a6

    .line 118
    const/4 v3, 0x1

    add-int/lit8 v2, v2, -0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    move v5, v2

    .line 120
    :goto_10e
    iget-object v2, v13, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    new-instance v3, Lcom/isaigu/gymapp/wearable/DayCore$Line;

    const/4 v4, 0x2

    const-wide/16 v8, 0x0

    if-eqz v10, :cond_289

    move-object/from16 v0, p0

    iget-wide v10, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->sleep1:D

    :goto_11b
    invoke-direct/range {v3 .. v11}, Lcom/isaigu/gymapp/wearable/DayCore$Line;-><init>(IIDDD)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 123
    :cond_121
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->emsEnd:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_16c

    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->now:J

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->emsEnd:J

    cmp-long v2, v2, v4

    if-ltz v2, :cond_16c

    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->now:J

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->emsEnd:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0xa4cb800

    cmp-long v2, v2, v4

    if-gez v2, :cond_16c

    .line 124
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->now:J

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->emsEnd:J

    sub-long/2addr v2, v4

    long-to-double v2, v2

    const-wide v4, 0x414b774000000000L    # 3600000.0

    div-double v6, v2, v4

    .line 125
    iget-object v2, v13, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    new-instance v3, Lcom/isaigu/gymapp/wearable/DayCore$Line;

    const/4 v4, 0x3

    const-wide/high16 v8, 0x4028000000000000L    # 12.0

    cmpg-double v5, v6, v8

    if-gez v5, :cond_28d

    const/4 v5, 0x1

    :goto_164
    const-wide/16 v8, 0x0

    invoke-direct/range {v3 .. v9}, Lcom/isaigu/gymapp/wearable/DayCore$Line;-><init>(IIDD)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    :cond_16c
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->at:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_2ed

    const-wide/32 v2, 0xa4cb800

    cmp-long v2, v14, v2

    if-gez v2, :cond_2ed

    const-wide/32 v2, -0x6ddd00

    cmp-long v2, v14, v2

    if-lez v2, :cond_2ed

    .line 128
    const-wide/16 v8, 0x0

    .line 129
    const/4 v4, 0x0

    .line 130
    const-wide/16 v2, 0x0

    .line 131
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->workouts:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move-wide v10, v2

    move v6, v4

    :goto_193
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [J

    .line 132
    const/4 v3, 0x1

    aget-wide v4, v2, v3

    const-wide/16 v14, 0x5

    cmp-long v3, v4, v14

    if-ltz v3, :cond_3a2

    const/4 v3, 0x1

    aget-wide v4, v2, v3

    const-wide/16 v14, 0x258

    cmp-long v3, v4, v14

    if-gtz v3, :cond_3a2

    const/4 v3, 0x0

    aget-wide v4, v2, v3

    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->now:J

    const-wide/32 v16, 0xea60

    add-long v14, v14, v16

    cmp-long v3, v4, v14

    if-gtz v3, :cond_3a2

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->now:J

    const/4 v3, 0x0

    aget-wide v14, v2, v3

    sub-long/2addr v4, v14

    const-wide/32 v14, 0xa4cb800

    cmp-long v3, v4, v14

    if-gez v3, :cond_3a2

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->emsEnd:J

    const-wide/16 v14, 0x0

    cmp-long v3, v4, v14

    if-lez v3, :cond_1ed

    const/4 v3, 0x0

    aget-wide v4, v2, v3

    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->emsEnd:J

    sub-long/2addr v4, v14

    .line 133
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    const-wide/32 v14, 0x249f00

    cmp-long v3, v4, v14

    if-ltz v3, :cond_3a2

    .line 134
    :cond_1ed
    int-to-long v4, v6

    const/4 v3, 0x1

    aget-wide v14, v2, v3

    add-long/2addr v4, v14

    long-to-int v6, v4

    .line 135
    const/4 v3, 0x0

    aget-wide v4, v2, v3

    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    .line 137
    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->now:J

    const/4 v3, 0x0

    aget-wide v14, v2, v3

    sub-long/2addr v4, v14

    const-wide/32 v14, 0x5265c00

    cmp-long v3, v4, v14

    if-gez v3, :cond_299

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    .line 138
    :goto_20b
    const/4 v3, 0x1

    aget-wide v14, v2, v3

    long-to-double v14, v14

    mul-double/2addr v4, v14

    const/4 v3, 0x2

    aget-wide v14, v2, v3

    const-wide/16 v16, 0x0

    cmp-long v3, v14, v16

    if-nez v3, :cond_2ad

    const-wide v2, 0x3fd999999999999aL    # 0.4

    :goto_21e
    mul-double/2addr v2, v4

    add-double/2addr v8, v2

    move-wide v2, v10

    move v4, v6

    :goto_222
    move-wide v10, v2

    move v6, v4

    .line 140
    goto/16 :goto_193

    .line 97
    :cond_226
    const/4 v2, 0x0

    move v12, v2

    goto/16 :goto_29

    .line 103
    :cond_22a
    const-wide v8, 0x3fec28f5c28f5c29L    # 0.88

    cmpl-double v5, v6, v8

    if-ltz v5, :cond_236

    const/4 v5, 0x4

    goto/16 :goto_73

    :cond_236
    const-wide v8, 0x3fe999999999999aL    # 0.8

    cmpl-double v5, v6, v8

    if-lez v5, :cond_242

    const/4 v5, 0x3

    goto/16 :goto_73

    :cond_242
    const-wide v8, 0x3fe4cccccccccccdL    # 0.65

    cmpl-double v5, v6, v8

    if-ltz v5, :cond_24e

    const/4 v5, 0x2

    goto/16 :goto_73

    :cond_24e
    const/4 v5, 0x1

    goto/16 :goto_73

    .line 110
    :cond_251
    const/4 v5, 0x3

    if-gt v2, v5, :cond_257

    const/4 v5, 0x4

    goto/16 :goto_b5

    :cond_257
    const/4 v5, 0x5

    if-gt v2, v5, :cond_25d

    const/4 v5, 0x3

    goto/16 :goto_b5

    :cond_25d
    const/16 v5, 0x9

    if-gt v2, v5, :cond_264

    const/4 v5, 0x2

    goto/16 :goto_b5

    :cond_264
    const/4 v5, 0x1

    goto/16 :goto_b5

    .line 115
    :cond_267
    const-wide/high16 v2, 0x4019000000000000L    # 6.25

    cmpl-double v2, v6, v2

    if-ltz v2, :cond_270

    const/4 v2, 0x4

    goto/16 :goto_e4

    :cond_270
    const-wide/high16 v2, 0x4016000000000000L    # 5.5

    cmpl-double v2, v6, v2

    if-ltz v2, :cond_279

    const/4 v2, 0x3

    goto/16 :goto_e4

    :cond_279
    const-wide/high16 v2, 0x4012000000000000L    # 4.5

    cmpl-double v2, v6, v2

    if-ltz v2, :cond_282

    const/4 v2, 0x2

    goto/16 :goto_e4

    :cond_282
    const/4 v2, 0x1

    goto/16 :goto_e4

    .line 116
    :cond_285
    const/4 v3, 0x0

    move v10, v3

    goto/16 :goto_fa

    .line 120
    :cond_289
    const-wide/high16 v10, -0x4010000000000000L    # -1.0

    goto/16 :goto_11b

    .line 125
    :cond_28d
    const-wide/high16 v8, 0x4038000000000000L    # 24.0

    cmpg-double v5, v6, v8

    if-gez v5, :cond_296

    const/4 v5, 0x2

    goto/16 :goto_164

    :cond_296
    const/4 v5, 0x3

    goto/16 :goto_164

    .line 137
    :cond_299
    const/4 v3, 0x2

    aget-wide v4, v2, v3

    const-wide/16 v14, 0x2

    cmp-long v3, v4, v14

    if-nez v3, :cond_2a9

    const-wide v4, 0x3fe6666666666666L    # 0.7

    goto/16 :goto_20b

    :cond_2a9
    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    goto/16 :goto_20b

    .line 138
    :cond_2ad
    const/4 v3, 0x2

    aget-wide v2, v2, v3

    const-wide/16 v14, 0x2

    cmp-long v2, v2, v14

    if-nez v2, :cond_2bd

    const-wide v2, 0x3ff6666666666666L    # 1.4

    goto/16 :goto_21e

    :cond_2bd
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    goto/16 :goto_21e

    .line 141
    :cond_2c1
    if-lez v6, :cond_2ed

    .line 142
    iget-object v2, v13, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    new-instance v3, Lcom/isaigu/gymapp/wearable/DayCore$Line;

    const/4 v4, 0x4

    const-wide/high16 v14, 0x402e000000000000L    # 15.0

    cmpg-double v5, v8, v14

    if-gez v5, :cond_373

    const/4 v5, 0x5

    :goto_2cf
    int-to-double v6, v6

    const-wide/16 v8, 0x0

    const-wide/16 v14, 0x0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->now:J

    move-wide/from16 v16, v0

    sub-long v10, v16, v10

    .line 143
    invoke-static {v14, v15, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    long-to-double v10, v10

    const-wide v14, 0x414b774000000000L    # 3600000.0

    div-double/2addr v10, v14

    invoke-direct/range {v3 .. v11}, Lcom/isaigu/gymapp/wearable/DayCore$Line;-><init>(IIDDD)V

    .line 142
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 146
    :cond_2ed
    if-eqz v12, :cond_36c

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->today:Z

    if-eqz v2, :cond_36c

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps7:I

    const/16 v3, 0x1f4

    if-lt v2, v3, :cond_36c

    .line 147
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps:I

    const/16 v3, 0x64

    if-lt v2, v3, :cond_391

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps:I

    const v3, 0x13880

    if-gt v2, v3, :cond_391

    const/4 v2, 0x1

    :goto_30f
    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps1:I

    const/16 v4, 0x64

    if-lt v3, v4, :cond_394

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps1:I

    const v4, 0x13880

    if-gt v3, v4, :cond_394

    const/4 v3, 0x1

    move v10, v3

    .line 148
    :goto_322
    if-nez v2, :cond_326

    if-eqz v10, :cond_36c

    .line 149
    :cond_326
    if-eqz v2, :cond_397

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps:I

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps7:I

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/DayCore;->steps(II)I

    move-result v3

    move v4, v3

    :goto_335
    if-eqz v10, :cond_39a

    const/4 v3, 0x5

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps1:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps7:I

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/wearable/DayCore;->steps(II)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    :goto_34a
    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 150
    iget-object v12, v13, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    new-instance v3, Lcom/isaigu/gymapp/wearable/DayCore$Line;

    const/4 v4, 0x5

    if-eqz v2, :cond_39c

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps:I

    int-to-double v6, v2

    :goto_35a
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps7:I

    int-to-double v8, v2

    if-eqz v10, :cond_39f

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps1:I

    int-to-double v10, v2

    :goto_366
    invoke-direct/range {v3 .. v11}, Lcom/isaigu/gymapp/wearable/DayCore$Line;-><init>(IIDDD)V

    invoke-interface {v12, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 153
    :cond_36c
    invoke-static {v13}, Lcom/isaigu/gymapp/wearable/DayCore;->overall(Lcom/isaigu/gymapp/wearable/DayCore$Out;)I

    move-result v2

    iput v2, v13, Lcom/isaigu/gymapp/wearable/DayCore$Out;->overall:I

    .line 154
    return-object v13

    .line 142
    :cond_373
    const-wide/high16 v14, 0x403e000000000000L    # 30.0

    cmpg-double v5, v8, v14

    if-gez v5, :cond_37c

    const/4 v5, 0x4

    goto/16 :goto_2cf

    :cond_37c
    const-wide/high16 v14, 0x404e000000000000L    # 60.0

    cmpg-double v5, v8, v14

    if-gez v5, :cond_385

    const/4 v5, 0x3

    goto/16 :goto_2cf

    :cond_385
    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    cmpg-double v5, v8, v14

    if-gez v5, :cond_38e

    const/4 v5, 0x2

    goto/16 :goto_2cf

    :cond_38e
    const/4 v5, 0x1

    goto/16 :goto_2cf

    .line 147
    :cond_391
    const/4 v2, 0x0

    goto/16 :goto_30f

    :cond_394
    const/4 v3, 0x0

    move v10, v3

    goto :goto_322

    .line 149
    :cond_397
    const/4 v3, 0x5

    move v4, v3

    goto :goto_335

    :cond_39a
    const/4 v3, 0x5

    goto :goto_34a

    .line 150
    :cond_39c
    const-wide/16 v6, 0x0

    goto :goto_35a

    :cond_39f
    const-wide/high16 v10, -0x4010000000000000L    # -1.0

    goto :goto_366

    :cond_3a2
    move-wide v2, v10

    move v4, v6

    goto/16 :goto_222

    :cond_3a6
    move v5, v2

    goto/16 :goto_10e
.end method

.method private static steps(II)I
    .registers 10

    .prologue
    const/4 v0, 0x5

    const/4 v2, 0x4

    .line 159
    int-to-double v4, p0

    int-to-double v6, p1

    div-double/2addr v4, v6

    .line 160
    const-wide v6, 0x3ff199999999999aL    # 1.1

    cmpg-double v1, v4, v6

    if-gtz v1, :cond_14

    move v1, v0

    .line 161
    :goto_f
    const/16 v3, 0x1770

    if-ge p0, v3, :cond_34

    :goto_13
    return v0

    .line 160
    :cond_14
    const-wide v6, 0x3ff6666666666666L    # 1.4

    cmpg-double v1, v4, v6

    if-gtz v1, :cond_1f

    move v1, v2

    goto :goto_f

    :cond_1f
    const-wide v6, 0x3ffccccccccccccdL    # 1.8

    cmpg-double v1, v4, v6

    if-gtz v1, :cond_2a

    const/4 v1, 0x3

    goto :goto_f

    :cond_2a
    const-wide/high16 v6, 0x4004000000000000L    # 2.5

    cmpg-double v1, v4, v6

    if-gtz v1, :cond_32

    const/4 v1, 0x2

    goto :goto_f

    :cond_32
    const/4 v1, 0x1

    goto :goto_f

    .line 161
    :cond_34
    const/16 v0, 0x2328

    if-ge p0, v0, :cond_3d

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_13

    :cond_3d
    move v0, v1

    goto :goto_13
.end method
