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

.field public static final WORKOUT:I = 0x4


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 19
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
    .line 22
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

    .line 164
    new-array v3, v10, [I

    aput p1, v3, v6

    aput p2, v3, v2

    aput p3, v3, v1

    aput p4, v3, v5

    .line 165
    if-eqz p0, :cond_1d

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d

    const/16 v0, 0x14

    if-ge p2, v0, :cond_1f

    :cond_1d
    move-object v0, v3

    .line 182
    :goto_1e
    return-object v0

    .line 168
    :cond_1f
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lowest()I

    move-result v0

    .line 170
    iget v4, p0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->overall:I

    if-lez v4, :cond_36

    iget v4, p0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->overall:I

    if-lt v4, v10, :cond_32

    if-gt v0, v1, :cond_32

    move v4, v5

    .line 171
    :goto_2e
    if-lt v4, v10, :cond_3d

    move-object v0, v3

    .line 172
    goto :goto_1e

    .line 170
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

    .line 174
    :cond_3d
    if-ne v4, v2, :cond_80

    move v0, v1

    :goto_40
    add-int/2addr v0, p1

    aput v0, v3, v6

    .line 175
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

    .line 176
    if-gt v4, v1, :cond_76

    const/16 v0, 0x32

    if-le p2, v0, :cond_76

    .line 177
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

    .line 179
    :cond_76
    if-ne v4, v2, :cond_7e

    if-lt p4, v10, :cond_7e

    .line 180
    add-int/lit8 v0, p4, -0x1

    aput v0, v3, v5

    :cond_7e
    move-object v0, v3

    .line 182
    goto :goto_1e

    :cond_80
    move v0, v2

    .line 174
    goto :goto_40

    .line 175
    :cond_82
    const/16 v0, 0x12c

    goto :goto_4f

    .line 177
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

    .line 135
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

    .line 136
    :goto_18
    if-eqz v2, :cond_22

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v2, v12, :cond_26

    :cond_22
    move v0, v6

    .line 151
    :goto_23
    return v0

    :cond_24
    move v2, v6

    .line 135
    goto :goto_18

    .line 140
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

    .line 141
    iget v1, v0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->level:I

    sget-object v9, Lcom/isaigu/gymapp/wearable/DayCore;->WEIGHT:[I

    iget v10, v0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->kind:I

    aget v9, v9, v10

    mul-int/2addr v1, v9

    int-to-double v10, v1

    add-double/2addr v4, v10

    .line 142
    sget-object v1, Lcom/isaigu/gymapp/wearable/DayCore;->WEIGHT:[I

    iget v0, v0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->kind:I

    aget v0, v1, v0

    int-to-double v0, v0

    add-double/2addr v0, v2

    move-wide v2, v0

    .line 143
    goto :goto_2e

    .line 144
    :cond_4f
    div-double v0, v4, v2

    .line 145
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/DayCore$Out;->get(I)Lcom/isaigu/gymapp/wearable/DayCore$Line;

    move-result-object v2

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/DayCore$Out;->get(I)Lcom/isaigu/gymapp/wearable/DayCore$Line;

    move-result-object v3

    .line 146
    if-eqz v2, :cond_6b

    if-eqz v3, :cond_6b

    iget v2, v2, Lcom/isaigu/gymapp/wearable/DayCore$Line;->level:I

    if-gt v2, v12, :cond_6b

    iget v2, v3, Lcom/isaigu/gymapp/wearable/DayCore$Line;->level:I

    if-gt v2, v12, :cond_6b

    .line 147
    const-wide v2, 0x3fe6666666666666L    # 0.7

    sub-double/2addr v0, v2

    .line 149
    :cond_6b
    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    .line 151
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
    .registers 15

    .prologue
    .line 83
    new-instance v9, Lcom/isaigu/gymapp/wearable/DayCore$Out;

    invoke-direct {v9}, Lcom/isaigu/gymapp/wearable/DayCore$Out;-><init>()V

    .line 84
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->now:J

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->at:J

    sub-long/2addr v0, v2

    .line 85
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->at:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_167

    const-wide/32 v2, 0x5265c00

    cmp-long v2, v0, v2

    if-gez v2, :cond_167

    const-wide/32 v2, -0x6ddd00

    cmp-long v0, v0, v2

    if-lez v0, :cond_167

    const/4 v0, 0x1

    move v8, v0

    .line 87
    :goto_22
    if-eqz v8, :cond_c6

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->today:Z

    if-eqz v0, :cond_c6

    .line 88
    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->hrv:I

    const/16 v1, 0x8

    if-lt v0, v1, :cond_6c

    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->hrv:I

    const/16 v1, 0xfa

    if-gt v0, v1, :cond_6c

    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->hrv14:I

    const/16 v1, 0x8

    if-lt v0, v1, :cond_6c

    .line 89
    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->hrv:I

    int-to-double v0, v0

    iget v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->hrv14:I

    int-to-double v2, v2

    div-double v4, v0, v2

    .line 90
    const-wide v0, 0x3fd3333333333333L    # 0.3

    cmpl-double v0, v4, v0

    if-ltz v0, :cond_6c

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    cmpg-double v0, v4, v0

    if-gtz v0, :cond_6c

    .line 91
    iget-object v0, v9, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    new-instance v1, Lcom/isaigu/gymapp/wearable/DayCore$Line;

    const/4 v2, 0x0

    const-wide v6, 0x3fee666666666666L    # 0.95

    cmpl-double v3, v4, v6

    if-ltz v3, :cond_16b

    const/4 v3, 0x5

    :goto_60
    iget v4, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->hrv:I

    int-to-double v4, v4

    iget v6, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->hrv14:I

    int-to-double v6, v6

    invoke-direct/range {v1 .. v7}, Lcom/isaigu/gymapp/wearable/DayCore$Line;-><init>(IIDD)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    :cond_6c
    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->rhr:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_a0

    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->rhr:I

    const/16 v1, 0x78

    if-gt v0, v1, :cond_a0

    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->rhr14:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_a0

    .line 96
    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->rhr:I

    iget v1, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->rhr14:I

    sub-int/2addr v0, v1

    .line 97
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v2, 0x19

    if-gt v1, v2, :cond_a0

    .line 98
    iget-object v10, v9, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    new-instance v1, Lcom/isaigu/gymapp/wearable/DayCore$Line;

    const/4 v2, 0x1

    const/4 v3, 0x1

    if-gt v0, v3, :cond_192

    const/4 v3, 0x5

    :goto_94
    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->rhr:I

    int-to-double v4, v0

    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->rhr14:I

    int-to-double v6, v0

    invoke-direct/range {v1 .. v7}, Lcom/isaigu/gymapp/wearable/DayCore$Line;-><init>(IIDD)V

    invoke-interface {v10, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    :cond_a0
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->sleep:D

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_c6

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->sleep:D

    const-wide/high16 v2, 0x402c000000000000L    # 14.0

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_c6

    .line 102
    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->sleep:D

    .line 103
    iget-object v0, v9, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    new-instance v1, Lcom/isaigu/gymapp/wearable/DayCore$Line;

    const/4 v2, 0x2

    const-wide/high16 v6, 0x401c000000000000L    # 7.0

    cmpl-double v3, v4, v6

    if-ltz v3, :cond_1a8

    const/4 v3, 0x5

    :goto_be
    const-wide/16 v6, 0x0

    invoke-direct/range {v1 .. v7}, Lcom/isaigu/gymapp/wearable/DayCore$Line;-><init>(IIDD)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 106
    :cond_c6
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->emsEnd:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_103

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->now:J

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->emsEnd:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_103

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->now:J

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->emsEnd:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x5265c00

    cmp-long v0, v0, v2

    if-gez v0, :cond_103

    .line 107
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->now:J

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->emsEnd:J

    sub-long/2addr v0, v2

    long-to-double v0, v0

    const-wide v2, 0x414b774000000000L    # 3600000.0

    div-double v4, v0, v2

    .line 108
    iget-object v0, v9, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    new-instance v1, Lcom/isaigu/gymapp/wearable/DayCore$Line;

    const/4 v2, 0x3

    const-wide/high16 v6, 0x4028000000000000L    # 12.0

    cmpg-double v3, v4, v6

    if-gez v3, :cond_1c6

    const/4 v3, 0x1

    :goto_fb
    const-wide/16 v6, 0x0

    invoke-direct/range {v1 .. v7}, Lcom/isaigu/gymapp/wearable/DayCore$Line;-><init>(IIDD)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    :cond_103
    if-eqz v8, :cond_1f2

    .line 111
    const-wide/16 v2, 0x0

    .line 112
    const/4 v0, 0x0

    .line 113
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->workouts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v4, v0

    move-wide v6, v2

    :goto_110
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1db

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 114
    const/4 v1, 0x1

    aget-wide v2, v0, v1

    const-wide/16 v10, 0x5

    cmp-long v1, v2, v10

    if-ltz v1, :cond_283

    const/4 v1, 0x1

    aget-wide v2, v0, v1

    const-wide/16 v10, 0x258

    cmp-long v1, v2, v10

    if-gtz v1, :cond_283

    const/4 v1, 0x0

    aget-wide v2, v0, v1

    iget-wide v10, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->now:J

    const-wide/32 v12, 0xea60

    add-long/2addr v10, v12

    cmp-long v1, v2, v10

    if-gtz v1, :cond_283

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->now:J

    const/4 v1, 0x0

    aget-wide v10, v0, v1

    sub-long/2addr v2, v10

    const-wide/32 v10, 0x5265c00

    cmp-long v1, v2, v10

    if-gez v1, :cond_283

    .line 115
    int-to-long v2, v4

    const/4 v1, 0x1

    aget-wide v10, v0, v1

    add-long/2addr v2, v10

    long-to-int v4, v2

    .line 116
    const/4 v1, 0x1

    aget-wide v2, v0, v1

    long-to-double v2, v2

    const/4 v1, 0x2

    aget-wide v10, v0, v1

    const-wide/16 v12, 0x0

    cmp-long v1, v10, v12

    if-nez v1, :cond_1c9

    const-wide v0, 0x3fd999999999999aL    # 0.4

    :goto_160
    mul-double/2addr v0, v2

    add-double/2addr v6, v0

    move v0, v4

    move-wide v2, v6

    :goto_164
    move v4, v0

    move-wide v6, v2

    .line 118
    goto :goto_110

    .line 85
    :cond_167
    const/4 v0, 0x0

    move v8, v0

    goto/16 :goto_22

    .line 91
    :cond_16b
    const-wide v6, 0x3fec28f5c28f5c29L    # 0.88

    cmpl-double v3, v4, v6

    if-ltz v3, :cond_177

    const/4 v3, 0x4

    goto/16 :goto_60

    :cond_177
    const-wide v6, 0x3fe999999999999aL    # 0.8

    cmpl-double v3, v4, v6

    if-lez v3, :cond_183

    const/4 v3, 0x3

    goto/16 :goto_60

    :cond_183
    const-wide v6, 0x3fe4cccccccccccdL    # 0.65

    cmpl-double v3, v4, v6

    if-ltz v3, :cond_18f

    const/4 v3, 0x2

    goto/16 :goto_60

    :cond_18f
    const/4 v3, 0x1

    goto/16 :goto_60

    .line 98
    :cond_192
    const/4 v3, 0x3

    if-gt v0, v3, :cond_198

    const/4 v3, 0x4

    goto/16 :goto_94

    :cond_198
    const/4 v3, 0x5

    if-gt v0, v3, :cond_19e

    const/4 v3, 0x3

    goto/16 :goto_94

    :cond_19e
    const/16 v3, 0x9

    if-gt v0, v3, :cond_1a5

    const/4 v3, 0x2

    goto/16 :goto_94

    :cond_1a5
    const/4 v3, 0x1

    goto/16 :goto_94

    .line 103
    :cond_1a8
    const-wide/high16 v6, 0x4019000000000000L    # 6.25

    cmpl-double v3, v4, v6

    if-ltz v3, :cond_1b1

    const/4 v3, 0x4

    goto/16 :goto_be

    :cond_1b1
    const-wide/high16 v6, 0x4016000000000000L    # 5.5

    cmpl-double v3, v4, v6

    if-ltz v3, :cond_1ba

    const/4 v3, 0x3

    goto/16 :goto_be

    :cond_1ba
    const-wide/high16 v6, 0x4012000000000000L    # 4.5

    cmpl-double v3, v4, v6

    if-ltz v3, :cond_1c3

    const/4 v3, 0x2

    goto/16 :goto_be

    :cond_1c3
    const/4 v3, 0x1

    goto/16 :goto_be

    .line 108
    :cond_1c6
    const/4 v3, 0x2

    goto/16 :goto_fb

    .line 116
    :cond_1c9
    const/4 v1, 0x2

    aget-wide v0, v0, v1

    const-wide/16 v10, 0x2

    cmp-long v0, v0, v10

    if-nez v0, :cond_1d8

    const-wide v0, 0x3ff6666666666666L    # 1.4

    goto :goto_160

    :cond_1d8
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    goto :goto_160

    .line 119
    :cond_1db
    if-lez v4, :cond_1f2

    .line 120
    iget-object v0, v9, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    new-instance v1, Lcom/isaigu/gymapp/wearable/DayCore$Line;

    const/4 v2, 0x4

    const-wide/high16 v10, 0x402e000000000000L    # 15.0

    cmpg-double v3, v6, v10

    if-gez v3, :cond_23b

    const/4 v3, 0x5

    :goto_1e9
    int-to-double v4, v4

    const-wide/16 v6, 0x0

    invoke-direct/range {v1 .. v7}, Lcom/isaigu/gymapp/wearable/DayCore$Line;-><init>(IIDD)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 123
    :cond_1f2
    if-eqz v8, :cond_234

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->today:Z

    if-eqz v0, :cond_234

    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps:I

    const/16 v1, 0x64

    if-lt v0, v1, :cond_234

    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps:I

    const v1, 0x13880

    if-gt v0, v1, :cond_234

    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps7:I

    const/16 v1, 0x1f4

    if-lt v0, v1, :cond_234

    .line 124
    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps:I

    int-to-double v0, v0

    iget v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps7:I

    int-to-double v2, v2

    div-double/2addr v0, v2

    .line 125
    const-wide v2, 0x3ff199999999999aL    # 1.1

    cmpg-double v2, v0, v2

    if-gtz v2, :cond_255

    const/4 v0, 0x5

    .line 126
    :goto_21c
    iget v1, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps:I

    const/16 v2, 0x1770

    if-ge v1, v2, :cond_275

    const/4 v3, 0x5

    .line 127
    :goto_223
    iget-object v0, v9, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    new-instance v1, Lcom/isaigu/gymapp/wearable/DayCore$Line;

    const/4 v2, 0x5

    iget v4, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps:I

    int-to-double v4, v4

    iget v6, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps7:I

    int-to-double v6, v6

    invoke-direct/range {v1 .. v7}, Lcom/isaigu/gymapp/wearable/DayCore$Line;-><init>(IIDD)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 129
    :cond_234
    invoke-static {v9}, Lcom/isaigu/gymapp/wearable/DayCore;->overall(Lcom/isaigu/gymapp/wearable/DayCore$Out;)I

    move-result v0

    iput v0, v9, Lcom/isaigu/gymapp/wearable/DayCore$Out;->overall:I

    .line 130
    return-object v9

    .line 120
    :cond_23b
    const-wide/high16 v10, 0x403e000000000000L    # 30.0

    cmpg-double v3, v6, v10

    if-gez v3, :cond_243

    const/4 v3, 0x4

    goto :goto_1e9

    :cond_243
    const-wide/high16 v10, 0x404e000000000000L    # 60.0

    cmpg-double v3, v6, v10

    if-gez v3, :cond_24b

    const/4 v3, 0x3

    goto :goto_1e9

    :cond_24b
    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    cmpg-double v3, v6, v10

    if-gez v3, :cond_253

    const/4 v3, 0x2

    goto :goto_1e9

    :cond_253
    const/4 v3, 0x1

    goto :goto_1e9

    .line 125
    :cond_255
    const-wide v2, 0x3ff6666666666666L    # 1.4

    cmpg-double v2, v0, v2

    if-gtz v2, :cond_260

    const/4 v0, 0x4

    goto :goto_21c

    :cond_260
    const-wide v2, 0x3ffccccccccccccdL    # 1.8

    cmpg-double v2, v0, v2

    if-gtz v2, :cond_26b

    const/4 v0, 0x3

    goto :goto_21c

    :cond_26b
    const-wide/high16 v2, 0x4004000000000000L    # 2.5

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_273

    const/4 v0, 0x2

    goto :goto_21c

    :cond_273
    const/4 v0, 0x1

    goto :goto_21c

    .line 126
    :cond_275
    iget v1, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps:I

    const/16 v2, 0x2328

    if-ge v1, v2, :cond_281

    const/4 v1, 0x4

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v3

    goto :goto_223

    :cond_281
    move v3, v0

    goto :goto_223

    :cond_283
    move v0, v4

    move-wide v2, v6

    goto/16 :goto_164
.end method
