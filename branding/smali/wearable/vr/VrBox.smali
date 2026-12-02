.class public final Lcom/isaigu/gymapp/wearable/vr/VrBox;
.super Ljava/lang/Object;
.source "VrBox.java"


# static fields
.field static final ACTIVE_MS:J = 0x1f40L

.field static final GUARD_DROP_CM:I = 0x23

.field static final GUARD_MS:J = 0x5dcL

.field private static final RING:I = 0x80

.field static volatile blocked:I

.field static volatile body:I

.field static volatile head:I

.field private static volatile lowSince:J

.field private static pi:I

.field static volatile powerSum:I

.field static volatile punchL:I

.field static volatile punchLAt:J

.field static volatile punchR:I

.field static volatile punchRAt:J

.field private static final punches:[J

.field static volatile startMs:J

.field static volatile takenAt:J

.field static volatile takenRegion:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 24
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nowMs()J

    move-result-wide v0

    sput-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->startMs:J

    .line 31
    const/16 v0, 0x80

    new-array v0, v0, [J

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punches:[J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static active()Z
    .registers 6

    .prologue
    .line 115
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nowMs()J

    move-result-wide v0

    .line 116
    sget-wide v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punchLAt:J

    sget-wide v4, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punchRAt:J

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    sget-wide v4, Lcom/isaigu/gymapp/wearable/vr/VrBox;->takenAt:J

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 117
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_21

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f40

    cmp-long v0, v0, v2

    if-gez v0, :cond_21

    const/4 v0, 0x1

    :goto_20
    return v0

    :cond_21
    const/4 v0, 0x0

    goto :goto_20
.end method

.method public static any()Z
    .registers 2

    .prologue
    .line 93
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punches()I

    move-result v0

    sget v1, Lcom/isaigu/gymapp/wearable/vr/VrBox;->head:I

    add-int/2addr v0, v1

    sget v1, Lcom/isaigu/gymapp/wearable/vr/VrBox;->body:I

    add-int/2addr v0, v1

    sget v1, Lcom/isaigu/gymapp/wearable/vr/VrBox;->blocked:I

    add-int/2addr v0, v1

    if-lez v0, :cond_11

    const/4 v0, 0x1

    :goto_10
    return v0

    :cond_11
    const/4 v0, 0x0

    goto :goto_10
.end method

.method public static guardDown()Z
    .registers 4

    .prologue
    .line 133
    sget-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->lowSince:J

    .line 134
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_1c

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nowMs()J

    move-result-wide v2

    sub-long v0, v2, v0

    const-wide/16 v2, 0x5dc

    cmp-long v0, v0, v2

    if-lez v0, :cond_1c

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBox;->active()Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 v0, 0x1

    :goto_1b
    return v0

    :cond_1c
    const/4 v0, 0x0

    goto :goto_1b
.end method

.method static onHit(II)V
    .registers 8

    .prologue
    .line 38
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nowMs()J

    move-result-wide v0

    .line 39
    packed-switch p0, :pswitch_data_5a

    .line 70
    :goto_7
    return-void

    .line 42
    :pswitch_8
    const/4 v2, 0x1

    if-ne p0, v2, :cond_37

    .line 43
    sget v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punchL:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punchL:I

    .line 44
    sput-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punchLAt:J

    .line 49
    :goto_13
    sget v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->powerSum:I

    const/4 v3, 0x0

    const/16 v4, 0x64

    invoke-static {v4, p1}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/2addr v2, v3

    sput v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->powerSum:I

    .line 50
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punches:[J

    monitor-enter v2

    .line 51
    :try_start_26
    sget-object v3, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punches:[J

    sget v4, Lcom/isaigu/gymapp/wearable/vr/VrBox;->pi:I

    add-int/lit8 v5, v4, 0x1

    sput v5, Lcom/isaigu/gymapp/wearable/vr/VrBox;->pi:I

    rem-int/lit16 v4, v4, 0x80

    aput-wide v0, v3, v4

    .line 52
    monitor-exit v2

    goto :goto_7

    :catchall_34
    move-exception v0

    monitor-exit v2
    :try_end_36
    .catchall {:try_start_26 .. :try_end_36} :catchall_34

    throw v0

    .line 46
    :cond_37
    sget v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punchR:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punchR:I

    .line 47
    sput-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punchRAt:J

    goto :goto_13

    .line 55
    :pswitch_40
    sget v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->head:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->head:I

    .line 68
    :goto_46
    sput p0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->takenRegion:I

    .line 69
    sput-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->takenAt:J

    goto :goto_7

    .line 59
    :pswitch_4b
    sget v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->blocked:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->blocked:I

    goto :goto_46

    .line 63
    :pswitch_52
    sget v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->body:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->body:I

    goto :goto_46

    .line 39
    nop

    :pswitch_data_5a
    .packed-switch 0x1
        :pswitch_8
        :pswitch_8
        :pswitch_52
        :pswitch_52
        :pswitch_40
        :pswitch_4b
        :pswitch_4b
    .end packed-switch
.end method

.method static onPose(Lcom/isaigu/gymapp/wearable/vr/VrView;)V
    .registers 7

    .prologue
    const-wide/16 v4, 0x0

    const/4 v0, 0x1

    .line 122
    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcL:I

    if-eqz v1, :cond_28

    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcR:I

    if-eqz v1, :cond_28

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->handL:[I

    aget v1, v1, v0

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->head:[I

    aget v2, v2, v0

    add-int/lit8 v2, v2, -0x23

    if-ge v1, v2, :cond_28

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->handR:[I

    aget v1, v1, v0

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->head:[I

    aget v2, v2, v0

    add-int/lit8 v2, v2, -0x23

    if-ge v1, v2, :cond_28

    .line 124
    :goto_23
    if-nez v0, :cond_2a

    .line 125
    sput-wide v4, Lcom/isaigu/gymapp/wearable/vr/VrBox;->lowSince:J

    .line 129
    :cond_27
    :goto_27
    return-void

    .line 122
    :cond_28
    const/4 v0, 0x0

    goto :goto_23

    .line 126
    :cond_2a
    sget-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->lowSince:J

    cmp-long v0, v0, v4

    if-nez v0, :cond_27

    .line 127
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->atMs:J

    sput-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->lowSince:J

    goto :goto_27
.end method

.method public static perMinute()I
    .registers 12

    .prologue
    const/4 v2, 0x0

    .line 104
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nowMs()J

    move-result-wide v0

    const-wide/32 v4, 0xea60

    sub-long v4, v0, v4

    .line 106
    sget-object v3, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punches:[J

    monitor-enter v3

    .line 107
    :try_start_d
    sget-object v6, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punches:[J

    array-length v7, v6

    move v1, v2

    move v0, v2

    :goto_12
    if-ge v1, v7, :cond_25

    aget-wide v8, v6, v1

    .line 108
    const-wide/16 v10, 0x0

    cmp-long v2, v8, v10

    if-lez v2, :cond_22

    cmp-long v2, v8, v4

    if-ltz v2, :cond_22

    add-int/lit8 v0, v0, 0x1

    .line 107
    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .line 110
    :cond_25
    monitor-exit v3

    .line 111
    return v0

    .line 110
    :catchall_27
    move-exception v0

    monitor-exit v3
    :try_end_29
    .catchall {:try_start_d .. :try_end_29} :catchall_27

    throw v0
.end method

.method public static power()I
    .registers 2

    .prologue
    .line 98
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punches()I

    move-result v0

    .line 99
    if-lez v0, :cond_11

    sget v1, Lcom/isaigu/gymapp/wearable/vr/VrBox;->powerSum:I

    int-to-float v1, v1

    int-to-float v0, v0

    div-float v0, v1, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    :goto_10
    return v0

    :cond_11
    const/4 v0, -0x1

    goto :goto_10
.end method

.method public static punches()I
    .registers 2

    .prologue
    .line 89
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punchL:I

    sget v1, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punchR:I

    add-int/2addr v0, v1

    return v0
.end method

.method public static reset()V
    .registers 4

    .prologue
    const-wide/16 v2, 0x0

    const/4 v0, 0x0

    .line 74
    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punchL:I

    .line 75
    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punchR:I

    .line 76
    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->powerSum:I

    .line 77
    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->head:I

    .line 78
    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->body:I

    .line 79
    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->blocked:I

    .line 80
    sput-wide v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->lowSince:J

    .line 81
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punches:[J

    monitor-enter v1

    .line 82
    :try_start_14
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punches:[J

    const-wide/16 v2, 0x0

    invoke-static {v0, v2, v3}, Ljava/util/Arrays;->fill([JJ)V

    .line 83
    const/4 v0, 0x0

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->pi:I

    .line 84
    monitor-exit v1
    :try_end_1f
    .catchall {:try_start_14 .. :try_end_1f} :catchall_26

    .line 85
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nowMs()J

    move-result-wide v0

    sput-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->startMs:J

    .line 86
    return-void

    .line 84
    :catchall_26
    move-exception v0

    :try_start_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw v0
.end method
