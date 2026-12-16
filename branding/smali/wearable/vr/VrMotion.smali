.class final Lcom/isaigu/gymapp/wearable/vr/VrMotion;
.super Ljava/lang/Object;
.source "VrMotion.java"


# static fields
.field static final MET_GAME_ONLY:D = 2.5

.field static final MET_MAX:D = 9.0

.field static final POSE_FRESH_MS:J = 0x1388L

.field static final TAU_S:D = 8.0

.field private static lastAt:J

.field private static final lastH:[I

.field private static lastHasL:Z

.field private static lastHasR:Z

.field private static final lastL:[I

.field private static final lastR:[I

.field private static poseAt:J

.field private static speed:D


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/4 v1, 0x3

    .line 23
    new-array v0, v1, [I

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->lastL:[I

    .line 24
    new-array v0, v1, [I

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->lastR:[I

    .line 25
    new-array v0, v1, [I

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->lastH:[I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static dist([I[I)D
    .registers 8

    .prologue
    const/4 v5, 0x2

    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 67
    aget v0, p0, v1

    aget v1, p1, v1

    sub-int/2addr v0, v1

    int-to-double v0, v0

    aget v2, p0, v3

    aget v3, p1, v3

    sub-int/2addr v2, v3

    int-to-double v2, v2

    aget v4, p0, v5

    aget v5, p1, v5

    sub-int/2addr v4, v5

    int-to-double v4, v4

    .line 68
    mul-double/2addr v0, v0

    mul-double/2addr v2, v2

    add-double/2addr v0, v2

    mul-double v2, v4, v4

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    return-wide v0
.end method

.method static fromPunches(I)D
    .registers 9

    .prologue
    const-wide/high16 v6, 0x4004000000000000L    # 2.5

    .line 78
    if-gtz p0, :cond_7

    const-wide/16 v0, 0x0

    :goto_6
    return-wide v0

    :cond_7
    const-wide/high16 v0, 0x4022000000000000L    # 9.0

    int-to-double v2, p0

    const-wide/high16 v4, 0x4039000000000000L    # 25.0

    div-double/2addr v2, v4

    add-double/2addr v2, v6

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    goto :goto_6
.end method

.method static fromSpeed(D)D
    .registers 8

    .prologue
    const-wide/high16 v4, 0x3ff8000000000000L    # 1.5

    .line 73
    const-wide/high16 v0, 0x4022000000000000L    # 9.0

    const-wide v2, 0x400199999999999aL    # 2.2

    mul-double/2addr v2, p0

    add-double/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    return-wide v0
.end method

.method static met(ZDZIZ)D
    .registers 13

    .prologue
    const-wide/16 v2, 0x0

    .line 83
    .line 84
    if-eqz p0, :cond_1f

    invoke-static {p1, p2}, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->fromSpeed(D)D

    move-result-wide v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    .line 85
    :goto_c
    if-eqz p3, :cond_16

    invoke-static {p4}, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->fromPunches(I)D

    move-result-wide v4

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    .line 86
    :cond_16
    cmpl-double v2, v0, v2

    if-nez v2, :cond_1e

    if-eqz p5, :cond_1e

    const-wide/high16 v0, 0x4004000000000000L    # 2.5

    .line 87
    :cond_1e
    return-wide v0

    :cond_1f
    move-wide v0, v2

    goto :goto_c
.end method

.method static now(Z)D
    .registers 9

    .prologue
    .line 92
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nowMs()J

    move-result-wide v0

    .line 95
    const-class v4, Lcom/isaigu/gymapp/wearable/vr/VrMotion;

    monitor-enter v4

    .line 96
    :try_start_7
    sget-wide v2, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->poseAt:J

    const-wide/16 v6, 0x0

    cmp-long v2, v2, v6

    if-lez v2, :cond_2a

    sget-wide v2, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->poseAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-gez v0, :cond_2a

    const/4 v1, 0x1

    .line 97
    :goto_19
    sget-wide v2, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->speed:D

    .line 98
    monitor-exit v4
    :try_end_1c
    .catchall {:try_start_7 .. :try_end_1c} :catchall_2c

    .line 99
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBox;->active()Z

    move-result v4

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBox;->perMinute()I

    move-result v5

    move v6, p0

    invoke-static/range {v1 .. v6}, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->met(ZDZIZ)D

    move-result-wide v0

    return-wide v0

    .line 96
    :cond_2a
    const/4 v1, 0x0

    goto :goto_19

    .line 98
    :catchall_2c
    move-exception v0

    :try_start_2d
    monitor-exit v4
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_2c

    throw v0
.end method

.method static declared-synchronized onView(Lcom/isaigu/gymapp/wearable/vr/VrView;)V
    .registers 15

    .prologue
    .line 35
    const-class v6, Lcom/isaigu/gymapp/wearable/vr/VrMotion;

    monitor-enter v6

    :try_start_3
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcL:I

    if-eqz v0, :cond_be

    const/4 v0, 0x1

    move v5, v0

    .line 36
    :goto_9
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcR:I

    if-eqz v0, :cond_c2

    const/4 v0, 0x1

    move v4, v0

    .line 37
    :goto_f
    sget-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->lastAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_96

    .line 38
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->atMs:J

    sget-wide v2, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->lastAt:J

    sub-long/2addr v0, v2

    long-to-double v0, v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double v8, v0, v2

    .line 39
    const-wide v0, 0x3f947ae147ae147bL    # 0.02

    cmpl-double v0, v8, v0

    if-lez v0, :cond_c9

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    cmpg-double v0, v8, v0

    if-gez v0, :cond_c9

    .line 40
    const-wide/16 v2, 0x0

    .line 41
    const/4 v0, 0x0

    .line 42
    if-eqz v5, :cond_4a

    sget-boolean v1, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->lastHasL:Z

    if-eqz v1, :cond_4a

    .line 43
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->handL:[I

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->lastL:[I

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->dist([I[I)D

    move-result-wide v0

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v10

    div-double/2addr v0, v8

    add-double/2addr v2, v0

    .line 44
    const/4 v0, 0x1

    .line 46
    :cond_4a
    if-eqz v4, :cond_5f

    sget-boolean v1, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->lastHasR:Z

    if-eqz v1, :cond_5f

    .line 47
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->handR:[I

    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->lastR:[I

    invoke-static {v1, v7}, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->dist([I[I)D

    move-result-wide v10

    const-wide/high16 v12, 0x4059000000000000L    # 100.0

    div-double/2addr v10, v12

    div-double/2addr v10, v8

    add-double/2addr v2, v10

    .line 48
    add-int/lit8 v0, v0, 0x1

    .line 50
    :cond_5f
    if-lez v0, :cond_c6

    const-wide/high16 v10, 0x4018000000000000L    # 6.0

    int-to-double v0, v0

    div-double v0, v2, v0

    invoke-static {v10, v11, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    .line 51
    :goto_6a
    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->head:[I

    sget-object v10, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->lastH:[I

    invoke-static {v7, v10}, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->dist([I[I)D

    move-result-wide v10

    const-wide/high16 v12, 0x4059000000000000L    # 100.0

    div-double/2addr v10, v12

    div-double/2addr v10, v8

    invoke-static {v2, v3, v10, v11}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    .line 52
    sget-wide v10, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->speed:D

    const-wide/high16 v12, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v2, v12

    add-double/2addr v0, v2

    sget-wide v2, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->speed:D

    sub-double/2addr v0, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v12, 0x4020000000000000L    # 8.0

    div-double/2addr v8, v12

    invoke-static {v2, v3, v8, v9}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    mul-double/2addr v0, v2

    add-double/2addr v0, v10

    sput-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->speed:D

    .line 53
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->atMs:J

    sput-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->poseAt:J

    .line 58
    :cond_96
    :goto_96
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->handL:[I

    const/4 v1, 0x0

    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->lastL:[I

    const/4 v3, 0x0

    const/4 v7, 0x3

    invoke-static {v0, v1, v2, v3, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 59
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->handR:[I

    const/4 v1, 0x0

    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->lastR:[I

    const/4 v3, 0x0

    const/4 v7, 0x3

    invoke-static {v0, v1, v2, v3, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 60
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->head:[I

    const/4 v1, 0x0

    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->lastH:[I

    const/4 v3, 0x0

    const/4 v7, 0x3

    invoke-static {v0, v1, v2, v3, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 61
    sput-boolean v5, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->lastHasL:Z

    .line 62
    sput-boolean v4, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->lastHasR:Z

    .line 63
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->atMs:J

    sput-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->lastAt:J
    :try_end_bc
    .catchall {:try_start_3 .. :try_end_bc} :catchall_dd

    .line 64
    monitor-exit v6

    return-void

    .line 35
    :cond_be
    const/4 v0, 0x0

    move v5, v0

    goto/16 :goto_9

    .line 36
    :cond_c2
    const/4 v0, 0x0

    move v4, v0

    goto/16 :goto_f

    .line 50
    :cond_c6
    const-wide/16 v0, 0x0

    goto :goto_6a

    .line 54
    :cond_c9
    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    cmpl-double v0, v8, v0

    if-ltz v0, :cond_96

    .line 55
    :try_start_cf
    sget-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->speed:D

    neg-double v2, v8

    const-wide/high16 v8, 0x4020000000000000L    # 8.0

    div-double/2addr v2, v8

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    sput-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->speed:D
    :try_end_dc
    .catchall {:try_start_cf .. :try_end_dc} :catchall_dd

    goto :goto_96

    .line 35
    :catchall_dd
    move-exception v0

    monitor-exit v6

    throw v0
.end method
