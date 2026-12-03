.class public final Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;
.super Ljava/lang/Object;
.source "VrPoseTwin.java"


# instance fields
.field private haveOrigin:Z

.field private ox:F

.field private oz:F

.field private volatile recentre:Z

.field private standM:F

.field private yaw0:F


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private local([F[I)V
    .registers 15

    .prologue
    .line 63
    const/4 v0, 0x0

    aget v0, p1, v0

    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->ox:F

    sub-float/2addr v0, v1

    .line 64
    const/4 v1, 0x2

    aget v1, p1, v1

    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->oz:F

    sub-float/2addr v1, v2

    .line 65
    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->yaw0:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    .line 66
    iget v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->yaw0:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    .line 67
    const/4 v6, 0x0

    float-to-double v8, v0

    mul-double/2addr v8, v2

    float-to-double v10, v1

    mul-double/2addr v10, v4

    add-double/2addr v8, v10

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    mul-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    long-to-int v7, v8

    aput v7, p2, v6

    .line 68
    const/4 v6, 0x1

    const/4 v7, 0x1

    aget v7, p1, v7

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    aput v7, p2, v6

    .line 69
    const/4 v6, 0x2

    neg-float v0, v0

    float-to-double v8, v0

    mul-double/2addr v4, v8

    float-to-double v0, v1

    mul-double/2addr v0, v2

    add-double/2addr v0, v4

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    aput v0, p2, v6

    .line 70
    return-void
.end method


# virtual methods
.method public recentre()V
    .registers 2

    .prologue
    .line 19
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->recentre:Z

    .line 20
    return-void
.end method

.method public declared-synchronized toView(Lcom/isaigu/gymapp/wearable/vr/VrPose;)Lcom/isaigu/gymapp/wearable/vr/VrView;
    .registers 11

    .prologue
    const/high16 v8, 0x41200000    # 10.0f

    const-wide v6, 0x401921fb54442d18L    # 6.283185307179586

    .line 23
    monitor-enter p0

    :try_start_8
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrView;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/vr/VrView;-><init>()V

    .line 24
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->layer:Z

    .line 25
    const/4 v1, 0x5

    iput v1, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->st:I

    .line 26
    const/16 v1, 0x10

    iput v1, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->flags:I

    .line 27
    iget-wide v2, p1, Lcom/isaigu/gymapp/wearable/vr/VrPose;->atMs:J

    iput-wide v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->atMs:J

    .line 28
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPose;->has(I)Z

    move-result v1

    if-nez v1, :cond_30

    .line 29
    const/4 v1, 0x0

    iput v1, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcL:I

    .line 30
    const/4 v1, 0x0

    iput v1, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcR:I

    .line 31
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->haveOrigin:Z
    :try_end_2a
    .catchall {:try_start_8 .. :try_end_2a} :catchall_d5

    if-eqz v1, :cond_2e

    .line 58
    :goto_2c
    monitor-exit p0

    return-object v0

    .line 31
    :cond_2e
    const/4 v0, 0x0

    goto :goto_2c

    .line 33
    :cond_30
    :try_start_30
    invoke-virtual {p1}, Lcom/isaigu/gymapp/wearable/vr/VrPose;->yaw()F

    move-result v1

    .line 34
    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->haveOrigin:Z

    if-eqz v2, :cond_3c

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->recentre:Z

    if-eqz v2, :cond_55

    .line 35
    :cond_3c
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->haveOrigin:Z

    .line 36
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->recentre:Z

    .line 37
    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/vr/VrPose;->head:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    iput v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->ox:F

    .line 38
    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/vr/VrPose;->head:[F

    const/4 v3, 0x2

    aget v2, v2, v3

    iput v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->oz:F

    .line 39
    iput v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->yaw0:F

    .line 40
    const/4 v2, 0x0

    iput v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->standM:F

    .line 42
    :cond_55
    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->standM:F

    iget-object v3, p1, Lcom/isaigu/gymapp/wearable/vr/VrPose;->head:[F

    const/4 v4, 0x1

    aget v3, v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->standM:F

    .line 43
    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/vr/VrPose;->head:[F

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->head:[I

    invoke-direct {p0, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->local([F[I)V

    .line 44
    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->yaw0:F

    sub-float/2addr v1, v2

    .line 45
    :goto_6c
    float-to-double v2, v1

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    cmpl-double v2, v2, v4

    if-lez v2, :cond_7a

    float-to-double v2, v1

    sub-double/2addr v2, v6

    double-to-float v1, v2

    goto :goto_6c

    .line 46
    :cond_7a
    :goto_7a
    float-to-double v2, v1

    const-wide v4, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    cmpg-double v2, v2, v4

    if-gez v2, :cond_88

    float-to-double v2, v1

    add-double/2addr v2, v6

    double-to-float v1, v2

    goto :goto_7a

    .line 47
    :cond_88
    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v2

    double-to-float v1, v2

    mul-float/2addr v1, v8

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->yawDeci:I

    .line 48
    invoke-virtual {p1}, Lcom/isaigu/gymapp/wearable/vr/VrPose;->pitch()F

    move-result v1

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v2

    double-to-float v1, v2

    mul-float/2addr v1, v8

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->pitchDeci:I

    .line 49
    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPose;->has(I)Z

    move-result v1

    if-eqz v1, :cond_b7

    .line 50
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/vr/VrPose;->left:[F

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->handL:[I

    invoke-direct {p0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->local([F[I)V

    .line 51
    const/4 v1, 0x1

    iput v1, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcL:I

    .line 53
    :cond_b7
    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPose;->has(I)Z

    move-result v1

    if-eqz v1, :cond_c8

    .line 54
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/vr/VrPose;->right:[F

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->handR:[I

    invoke-direct {p0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->local([F[I)V

    .line 55
    const/4 v1, 0x1

    iput v1, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcR:I

    .line 57
    :cond_c8
    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->standM:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->standCm:I
    :try_end_d3
    .catchall {:try_start_30 .. :try_end_d3} :catchall_d5

    goto/16 :goto_2c

    .line 23
    :catchall_d5
    move-exception v0

    monitor-exit p0

    throw v0
.end method
