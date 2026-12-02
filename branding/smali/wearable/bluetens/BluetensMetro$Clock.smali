.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;
.super Ljava/lang/Object;
.source "BluetensMetro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Clock"
.end annotation


# static fields
.field static final KEEP_MS:J = 0x9c40L


# instance fields
.field final at:[J

.field public edges:I

.field final hi:[J

.field lastTick:I

.field final lo:[J

.field n:I

.field public ssta:J

.field public sstaRtt:I

.field public tickForeign:Z


# direct methods
.method public constructor <init>()V
    .registers 4

    .prologue
    const/16 v2, 0x40

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->ssta:J

    .line 97
    new-array v0, v2, [J

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->lo:[J

    new-array v0, v2, [J

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->hi:[J

    new-array v0, v2, [J

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->at:[J

    .line 100
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->lastTick:I

    return-void
.end method


# virtual methods
.method public doubt()I
    .registers 2

    .prologue
    .line 195
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->fromTick()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->width()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    :goto_c
    return v0

    :cond_d
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->sstaRtt:I

    div-int/lit8 v0, v0, 0x2

    goto :goto_c
.end method

.method drop()V
    .registers 6

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 143
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->lo:[J

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->lo:[J

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    add-int/lit8 v2, v2, -0x1

    invoke-static {v0, v4, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 144
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->hi:[J

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->hi:[J

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    add-int/lit8 v2, v2, -0x1

    invoke-static {v0, v4, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 145
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->at:[J

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->at:[J

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    add-int/lit8 v2, v2, -0x1

    invoke-static {v0, v4, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 146
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    .line 147
    return-void
.end method

.method public fromTick()Z
    .registers 3

    .prologue
    .line 176
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->tickForeign:Z

    if-nez v0, :cond_19

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    if-lez v0, :cond_19

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->edges:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_19

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->width()I

    move-result v0

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->sstaRtt:I

    add-int/lit8 v1, v1, -0x14

    if-ge v0, v1, :cond_19

    const/4 v0, 0x1

    :goto_18
    return v0

    :cond_19
    const/4 v0, 0x0

    goto :goto_18
.end method

.method public known()Z
    .registers 5

    .prologue
    .line 180
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->ssta:J

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v0, v0, v2

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method maxLo()J
    .registers 7

    .prologue
    .line 150
    const-wide/high16 v2, -0x8000000000000000L

    .line 151
    const/4 v0, 0x0

    :goto_3
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    if-ge v0, v1, :cond_12

    .line 152
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->lo:[J

    aget-wide v4, v1, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 151
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 154
    :cond_12
    return-wide v2
.end method

.method mid()J
    .registers 7

    .prologue
    .line 171
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->maxLo()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->minHi()J

    move-result-wide v2

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->maxLo()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x2

    div-long/2addr v2, v4

    add-long/2addr v0, v2

    return-wide v0
.end method

.method minHi()J
    .registers 7

    .prologue
    .line 158
    const-wide v2, 0x7fffffffffffffffL

    .line 159
    const/4 v0, 0x0

    :goto_6
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    if-ge v0, v1, :cond_15

    .line 160
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->hi:[J

    aget-wide v4, v1, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    .line 159
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 162
    :cond_15
    return-wide v2
.end method

.method public started(JJ)V
    .registers 10

    .prologue
    const/4 v4, 0x0

    .line 106
    sub-long v0, p3, p1

    const-wide/16 v2, 0x2

    div-long/2addr v0, v2

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->ssta:J

    .line 107
    sub-long v0, p3, p1

    long-to-int v0, v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->sstaRtt:I

    .line 108
    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    .line 109
    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->edges:I

    .line 110
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->lastTick:I

    .line 111
    iput-boolean v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->tickForeign:Z

    .line 112
    return-void
.end method

.method public stat(JJDZ)V
    .registers 15

    .prologue
    .line 115
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->ssta:J

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v0, v0, v2

    if-eqz v0, :cond_e

    const-wide/16 v0, 0x0

    cmpg-double v0, p5, v0

    if-gez v0, :cond_f

    .line 140
    :cond_e
    :goto_e
    return-void

    .line 118
    :cond_f
    if-eqz p7, :cond_85

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 119
    :goto_13
    long-to-double v2, p1

    const-wide v4, 0x408f400000000000L    # 1000.0

    mul-double/2addr v4, p5

    sub-double/2addr v2, v4

    sub-double v0, v2, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-long v0, v0

    .line 120
    long-to-double v2, p3

    const-wide v4, 0x408f400000000000L    # 1000.0

    mul-double/2addr v4, p5

    sub-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-long v2, v2

    .line 121
    invoke-static {p5, p6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    .line 122
    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->lastTick:I

    if-eq v4, v5, :cond_40

    .line 123
    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->edges:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->edges:I

    .line 124
    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->lastTick:I

    .line 126
    :cond_40
    iget v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->lo:[J

    array-length v5, v5

    if-ne v4, v5, :cond_4a

    .line 127
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->drop()V

    .line 129
    :cond_4a
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->lo:[J

    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    aput-wide v0, v4, v5

    .line 130
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->hi:[J

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    aput-wide v2, v0, v1

    .line 131
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->at:[J

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    aput-wide p3, v0, v1

    .line 132
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    .line 133
    :goto_62
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_8b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->at:[J

    const/4 v1, 0x0

    aget-wide v0, v0, v1

    const-wide/32 v2, 0x9c40

    sub-long v2, p3, v2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_81

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->maxLo()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->minHi()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_8b

    .line 134
    :cond_81
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->drop()V

    goto :goto_62

    .line 118
    :cond_85
    const-wide v0, 0x408f400000000000L    # 1000.0

    goto :goto_13

    .line 137
    :cond_8b
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->edges:I

    const/4 v1, 0x6

    if-lt v0, v1, :cond_e

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->width()I

    move-result v0

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_e

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->mid()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->ssta:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const/16 v2, 0xfa

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->sstaRtt:I

    add-int/lit16 v3, v3, 0x96

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_e

    .line 138
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->tickForeign:Z

    goto/16 :goto_e
.end method

.method public t0()J
    .registers 3

    .prologue
    .line 185
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->fromTick()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->mid()J

    move-result-wide v0

    :goto_a
    return-wide v0

    :cond_b
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->ssta:J

    goto :goto_a
.end method

.method public tickVsSsta()I
    .registers 5

    .prologue
    .line 190
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    if-nez v0, :cond_6

    const/4 v0, 0x0

    :goto_5
    return v0

    :cond_6
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->mid()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->ssta:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    goto :goto_5
.end method

.method public width()I
    .registers 7

    .prologue
    .line 167
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->n:I

    if-nez v0, :cond_8

    const v0, 0x7fffffff

    :goto_7
    return v0

    :cond_8
    const-wide/32 v0, 0x7fffffff

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->minHi()J

    move-result-wide v2

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;->maxLo()J

    move-result-wide v4

    sub-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    goto :goto_7
.end method
