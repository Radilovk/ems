.class public final Lcom/isaigu/gymapp/wearable/vr/VrSound;
.super Ljava/lang/Object;
.source "VrSound.java"

# interfaces
.implements Lcom/isaigu/gymapp/wearable/vr/VrSoundSink;


# static fields
.field public static final BODY_MS:I = 0x2d

.field private static final DECAY:F = 0.85f

.field public static final EAR_MS:I = 0x23

.field static final FRAME_NS:J = 0x989680L

.field private static final HOLD_NS:J = 0x2faf080L

.field public static final INSTANCE:Lcom/isaigu/gymapp/wearable/vr/VrSound;

.field private static final LAG_MAX:I = 0x5c

.field private static final LAG_MIN:I = 0x1c

.field private static final RING:I = 0x258

.field static final STALE_NS:J = 0x11e1a300L


# instance fields
.field private accentAmt:F

.field private accentUntil:J

.field private beatIdx:J

.field private beatStrength:F

.field private conf:D

.field private final env:[F

.field private envN:I

.field private firedIdx:J

.field private follow:D

.field private frames:J

.field private global:D

.field private lagMsEma:F

.field private lastAccent:J

.field private lastArrive:J

.field private lastCap:J

.field private lastEventNs:J

.field private lastPf:D

.field private locked:Z

.field private loud:F

.field private matchedIdx:J

.field private misses:I

.field private nextBeat:J

.field private volatile nudgeMs:I

.field private pdAmp:F

.field private pdAt:J

.field private peakDb:D

.field private periodFrames:D

.field private predicted:I

.field private prevOnset:F

.field private reactive:I

.field private rxAmp:F

.field private rxAt:J

.field private slowB:D

.field private slowH:D

.field private slowInit:Z

.field private slowM:D

.field private source:I

.field private stable:I

.field private tone:F

.field private toneDev:D

.field private toneInit:Z

.field private toneMean:D


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 23
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/vr/VrSound;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->INSTANCE:Lcom/isaigu/gymapp/wearable/vr/VrSound;

    return-void
.end method

.method public constructor <init>()V
    .registers 9

    .prologue
    const-wide/16 v6, -0x1

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v2, -0x3fb2000000000000L    # -60.0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lagMsEma:F

    .line 41
    const-wide/high16 v0, -0x3fc2000000000000L    # -30.0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->peakDb:D

    .line 43
    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowB:D

    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowM:D

    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowH:D

    .line 45
    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->follow:D

    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->global:D

    .line 48
    const/16 v0, 0x258

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->env:[F

    .line 59
    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->firedIdx:J

    .line 60
    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->matchedIdx:J

    .line 62
    const v0, 0x3f333333    # 0.7f

    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->beatStrength:F

    .line 73
    const-wide/high16 v0, 0x4018000000000000L    # 6.0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->toneDev:D

    .line 75
    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->tone:F

    return-void
.end method

.method private advance(J)V
    .registers 10

    .prologue
    const/4 v6, 0x0

    .line 190
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->nextBeat:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_11

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->periodFrames:D

    const-wide/16 v2, 0x0

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_12

    .line 206
    :cond_11
    :goto_11
    return-void

    .line 193
    :cond_12
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->periodNs()J

    move-result-wide v0

    .line 194
    :goto_16
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->nextBeat:J

    const-wide/16 v4, 0x2

    div-long v4, v0, v4

    add-long/2addr v2, v4

    cmp-long v2, v2, p1

    if-gez v2, :cond_40

    .line 195
    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->locked:Z

    if-eqz v2, :cond_33

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->matchedIdx:J

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->beatIdx:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_33

    .line 196
    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->misses:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->misses:I

    .line 198
    :cond_33
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->nextBeat:J

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->nextBeat:J

    .line 199
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->beatIdx:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->beatIdx:J

    goto :goto_16

    .line 201
    :cond_40
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->misses:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_11

    .line 202
    iput-boolean v6, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->locked:Z

    .line 203
    iput v6, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->stable:I

    .line 204
    iput v6, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->misses:I

    goto :goto_11
.end method

.method private static db(D)D
    .registers 6

    .prologue
    .line 92
    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    const-wide v2, 0x3d719799812dea11L    # 1.0E-12

    invoke-static {p0, p1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->log10(D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    return-wide v0
.end method

.method private firePredicted(J)V
    .registers 10

    .prologue
    .line 303
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->locked:Z

    if-eqz v0, :cond_14

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->nextBeat:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_14

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->firedIdx:J

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->beatIdx:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_15

    .line 311
    :cond_14
    :goto_14
    return-void

    .line 306
    :cond_15
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->nextBeat:J

    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->nudgeMs:I

    add-int/lit8 v2, v2, -0xa

    int-to-long v2, v2

    const-wide/32 v4, 0xf4240

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 307
    cmp-long v2, p1, v0

    if-ltz v2, :cond_14

    sub-long v0, p1, v0

    const-wide/32 v2, 0x3938700

    cmp-long v0, v0, v2

    if-gez v0, :cond_14

    .line 308
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->beatIdx:J

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->firedIdx:J

    .line 309
    const/4 v0, 0x1

    const v1, 0x3ee66666    # 0.45f

    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->beatStrength:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-direct {p0, v0, v1, p1, p2}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->pulse(ZFJ)V

    goto :goto_14
.end method

.method private periodNs()J
    .registers 5

    .prologue
    .line 185
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->periodFrames:D

    const-wide v2, 0x416312d000000000L    # 1.0E7

    mul-double/2addr v0, v2

    double-to-long v0, v0

    return-wide v0
.end method

.method private pulse(ZFJ)V
    .registers 10

    .prologue
    const v4, 0x3f4ccccd    # 0.8f

    .line 274
    if-eqz p1, :cond_45

    .line 275
    iput p2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->pdAmp:F

    .line 276
    iput-wide p3, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->pdAt:J

    .line 277
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->predicted:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->predicted:I

    .line 283
    :goto_f
    cmpl-float v0, p2, v4

    if-ltz v0, :cond_44

    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->loud:F

    const v1, 0x3f266666    # 0.65f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_44

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lastAccent:J

    sub-long v0, p3, v0

    const-wide/32 v2, 0x11e1a300

    cmp-long v0, v0, v2

    if-lez v0, :cond_44

    .line 284
    iput-wide p3, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lastAccent:J

    .line 285
    const-wide/32 v0, 0x68e7780

    add-long/2addr v0, p3

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->accentUntil:J

    .line 286
    const v0, 0x3e99999a    # 0.3f

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v2, p2, v4

    const v3, 0x3e4ccccd    # 0.2f

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->accentAmt:F

    .line 288
    :cond_44
    return-void

    .line 279
    :cond_45
    iput p2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->rxAmp:F

    .line 280
    iput-wide p3, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->rxAt:J

    .line 281
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->reactive:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->reactive:I

    goto :goto_f
.end method

.method private reset()V
    .registers 11

    .prologue
    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    const-wide/16 v6, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v2, 0x0

    .line 370
    const-wide/high16 v0, -0x3fc2000000000000L    # -30.0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->peakDb:D

    .line 371
    iput v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->loud:F

    .line 372
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowInit:Z

    .line 373
    iput-wide v8, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->follow:D

    .line 374
    iput-wide v8, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->global:D

    .line 375
    iput v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->envN:I

    .line 376
    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->frames:J

    .line 377
    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->periodFrames:D

    .line 378
    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lastPf:D

    .line 379
    iput v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->stable:I

    .line 380
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->locked:Z

    .line 381
    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->nextBeat:J

    .line 382
    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->beatIdx:J

    .line 383
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->firedIdx:J

    .line 384
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->matchedIdx:J

    .line 385
    iput v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->misses:I

    .line 386
    iput v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->rxAmp:F

    .line 387
    iput v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->pdAmp:F

    .line 388
    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->accentUntil:J

    .line 389
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->toneInit:Z

    .line 390
    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->tone:F

    .line 391
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lagMsEma:F

    .line 392
    return-void
.end method

.method private static shape(FJJ)F
    .registers 12

    .prologue
    const-wide/32 v4, 0x2faf080

    .line 291
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_d

    cmp-long v0, p3, p1

    if-gez v0, :cond_f

    .line 292
    :cond_d
    const/4 p0, 0x0

    .line 298
    :cond_e
    :goto_e
    return p0

    .line 294
    :cond_f
    sub-long v0, p3, p1

    .line 295
    cmp-long v2, v0, v4

    if-ltz v2, :cond_e

    .line 298
    const-wide v2, 0x3feb333340000000L    # 0.8500000238418579

    sub-long/2addr v0, v4

    long-to-double v0, v0

    const-wide v4, 0x416312d000000000L    # 1.0E7

    div-double/2addr v0, v4

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float/2addr p0, v0

    goto :goto_e
.end method

.method private tempo()V
    .registers 15

    .prologue
    .line 210
    const/16 v0, 0x258

    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->envN:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 211
    new-array v7, v6, [F

    .line 212
    const-wide/16 v2, 0x0

    .line 213
    const/4 v0, 0x0

    :goto_d
    if-ge v0, v6, :cond_22

    .line 214
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->env:[F

    iget v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->envN:I

    sub-int/2addr v4, v6

    add-int/2addr v4, v0

    rem-int/lit16 v4, v4, 0x258

    aget v1, v1, v4

    aput v1, v7, v0

    .line 215
    aget v1, v7, v0

    float-to-double v4, v1

    add-double/2addr v2, v4

    .line 213
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    .line 217
    :cond_22
    int-to-double v0, v6

    div-double v8, v2, v0

    .line 218
    const-wide/16 v2, 0x0

    .line 219
    const/4 v0, 0x0

    move-wide v4, v2

    :goto_29
    if-ge v0, v6, :cond_3d

    .line 220
    aget v1, v7, v0

    float-to-double v2, v1

    sub-double/2addr v2, v8

    double-to-float v1, v2

    aput v1, v7, v0

    .line 221
    aget v1, v7, v0

    aget v2, v7, v0

    mul-float/2addr v1, v2

    float-to-double v2, v1

    add-double/2addr v2, v4

    .line 219
    add-int/lit8 v0, v0, 0x1

    move-wide v4, v2

    goto :goto_29

    .line 223
    :cond_3d
    const-wide v0, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    cmpg-double v0, v4, v0

    if-gez v0, :cond_4e

    .line 224
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->conf:D

    .line 225
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->locked:Z

    .line 271
    :cond_4d
    :goto_4d
    return-void

    .line 228
    :cond_4e
    const/16 v0, 0x5e

    new-array v8, v0, [D

    .line 229
    const/16 v1, 0x1b

    :goto_54
    const/16 v0, 0x5d

    if-gt v1, v0, :cond_6f

    .line 230
    const-wide/16 v2, 0x0

    move v0, v1

    .line 231
    :goto_5b
    if-ge v0, v6, :cond_69

    aget v9, v7, v0

    sub-int v10, v0, v1

    aget v10, v7, v10

    mul-float/2addr v9, v10

    float-to-double v10, v9

    add-double/2addr v2, v10

    add-int/lit8 v0, v0, 0x1

    goto :goto_5b

    .line 232
    :cond_69
    div-double/2addr v2, v4

    aput-wide v2, v8, v1

    .line 229
    add-int/lit8 v1, v1, 0x1

    goto :goto_54

    .line 234
    :cond_6f
    const/4 v4, -0x1

    .line 235
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    .line 236
    const/16 v5, 0x1c

    :goto_74
    const/16 v2, 0x5c

    if-gt v5, v2, :cond_bd

    .line 237
    aget-wide v2, v8, v5

    add-int/lit8 v6, v5, -0x1

    aget-wide v6, v8, v6

    cmpg-double v2, v2, v6

    if-ltz v2, :cond_8c

    aget-wide v2, v8, v5

    add-int/lit8 v6, v5, 0x1

    aget-wide v6, v8, v6

    cmpg-double v2, v2, v6

    if-gez v2, :cond_8f

    .line 236
    :cond_8c
    :goto_8c
    add-int/lit8 v5, v5, 0x1

    goto :goto_74

    .line 238
    :cond_8f
    int-to-double v2, v5

    const-wide/high16 v6, 0x4049000000000000L    # 50.0

    div-double/2addr v2, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    invoke-static {v6, v7}, Ljava/lang/Math;->log(D)D

    move-result-wide v6

    div-double/2addr v2, v6

    .line 239
    aget-wide v6, v8, v5

    const-wide/high16 v10, -0x4020000000000000L    # -0.5

    const-wide v12, 0x3feccccccccccccdL    # 0.9

    div-double v12, v2, v12

    mul-double/2addr v10, v12

    const-wide v12, 0x3feccccccccccccdL    # 0.9

    div-double/2addr v2, v12

    mul-double/2addr v2, v10

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    mul-double/2addr v2, v6

    .line 240
    cmpl-double v6, v2, v0

    if-lez v6, :cond_8c

    move-wide v0, v2

    move v4, v5

    .line 242
    goto :goto_8c

    .line 245
    :cond_bd
    if-gez v4, :cond_c7

    .line 246
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->conf:D

    .line 247
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->locked:Z

    goto :goto_4d

    .line 250
    :cond_c7
    add-int/lit8 v0, v4, -0x1

    aget-wide v0, v8, v0

    add-int/lit8 v2, v4, 0x1

    aget-wide v2, v8, v2

    aget-wide v6, v8, v4

    .line 251
    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v8, v6

    sub-double v8, v0, v8

    add-double/2addr v8, v2

    .line 252
    int-to-double v4, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    const-wide v12, 0x3e112e0be826d695L    # 1.0E-9

    cmpl-double v10, v10, v12

    if-lez v10, :cond_120

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v0, v2

    mul-double/2addr v0, v10

    div-double/2addr v0, v8

    :goto_ea
    add-double v2, v4, v0

    .line 253
    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->conf:D

    .line 254
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lastPf:D

    const-wide/16 v4, 0x0

    cmpl-double v0, v0, v4

    if-lez v0, :cond_123

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lastPf:D

    sub-double v0, v2, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    div-double/2addr v0, v2

    const-wide v4, 0x3fa47ae147ae147bL    # 0.04

    cmpg-double v0, v0, v4

    if-gez v0, :cond_123

    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->stable:I

    add-int/lit8 v0, v0, 0x1

    :goto_10c
    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->stable:I

    .line 255
    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lastPf:D

    .line 256
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->conf:D

    const-wide v4, 0x3fbeb851eb851eb8L    # 0.12

    cmpg-double v0, v0, v4

    if-gez v0, :cond_125

    .line 257
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->locked:Z

    goto/16 :goto_4d

    .line 252
    :cond_120
    const-wide/16 v0, 0x0

    goto :goto_ea

    .line 254
    :cond_123
    const/4 v0, 0x0

    goto :goto_10c

    .line 260
    :cond_125
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->locked:Z

    if-nez v0, :cond_153

    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->stable:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_153

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->conf:D

    const-wide v4, 0x3fc999999999999aL    # 0.2

    cmpl-double v0, v0, v4

    if-lez v0, :cond_153

    .line 261
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->locked:Z

    .line 262
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->misses:I

    .line 263
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->periodFrames:D

    const-wide/16 v4, 0x0

    cmpg-double v0, v0, v4

    if-lez v0, :cond_14f

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->nextBeat:J

    const-wide/16 v4, 0x0

    cmp-long v0, v0, v4

    if-gtz v0, :cond_153

    .line 264
    :cond_14f
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->nextBeat:J

    .line 267
    :cond_153
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->locked:Z

    if-eqz v0, :cond_162

    move-wide v0, v2

    :goto_158
    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->periodFrames:D

    .line 268
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->locked:Z

    if-eqz v0, :cond_4d

    .line 269
    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->periodFrames:D

    goto/16 :goto_4d

    .line 267
    :cond_162
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->periodFrames:D

    const-wide/16 v4, 0x0

    cmpg-double v0, v0, v4

    if-gtz v0, :cond_16c

    move-wide v0, v2

    goto :goto_158

    :cond_16c
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->periodFrames:D

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    iget-wide v6, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->periodFrames:D

    sub-double v6, v2, v6

    mul-double/2addr v4, v6

    add-double/2addr v0, v4

    goto :goto_158
.end method


# virtual methods
.method public declared-synchronized accent(J)F
    .registers 6

    .prologue
    .line 336
    monitor-enter p0

    :try_start_1
    invoke-virtual {p0, p1, p2}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->active(J)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->accentUntil:J

    cmp-long v0, p1, v0

    if-gez v0, :cond_11

    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->accentAmt:F
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_13

    :goto_f
    monitor-exit p0

    return v0

    :cond_11
    const/4 v0, 0x0

    goto :goto_f

    :catchall_13
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized active(J)Z
    .registers 8

    .prologue
    .line 316
    monitor-enter p0

    :try_start_1
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lastArrive:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_17

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lastArrive:J
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_19

    sub-long v0, p1, v0

    const-wide/32 v2, 0x11e1a300

    cmp-long v0, v0, v2

    if-gez v0, :cond_17

    const/4 v0, 0x1

    :goto_15
    monitor-exit p0

    return v0

    :cond_17
    const/4 v0, 0x0

    goto :goto_15

    :catchall_19
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized bpm()I
    .registers 5

    .prologue
    .line 345
    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->locked:Z

    if-eqz v0, :cond_1c

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->periodFrames:D

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-lez v0, :cond_1c

    const-wide v0, 0x40b7700000000000L    # 6000.0

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->periodFrames:D

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_1e

    move-result-wide v0

    long-to-int v0, v0

    :goto_1a
    monitor-exit p0

    return v0

    :cond_1c
    const/4 v0, 0x0

    goto :goto_1a

    :catchall_1e
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized feed(JJI[FF)V
    .registers 29

    .prologue
    .line 96
    monitor-enter p0

    :try_start_1
    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lastArrive:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-eqz v4, :cond_18

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lastArrive:J

    sub-long v4, p3, v4

    const-wide/32 v6, 0x11e1a300

    cmp-long v4, v4, v6

    if-lez v4, :cond_1b

    .line 97
    :cond_18
    invoke-direct/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->reset()V

    .line 99
    :cond_1b
    move-wide/from16 v0, p3

    move-object/from16 v2, p0

    iput-wide v0, v2, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lastArrive:J

    .line 100
    move-wide/from16 v0, p1

    move-object/from16 v2, p0

    iput-wide v0, v2, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lastCap:J

    .line 101
    move/from16 v0, p5

    move-object/from16 v1, p0

    iput v0, v1, Lcom/isaigu/gymapp/wearable/vr/VrSound;->source:I

    .line 102
    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->frames:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    move-object/from16 v0, p0

    iput-wide v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->frames:J

    .line 103
    sub-long v4, p3, p1

    long-to-float v4, v4

    const v5, 0x49742400    # 1000000.0f

    div-float/2addr v4, v5

    .line 104
    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lagMsEma:F

    const/4 v6, 0x0

    cmpg-float v5, v5, v6

    if-gez v5, :cond_2f3

    :goto_48
    move-object/from16 v0, p0

    iput v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lagMsEma:F

    .line 107
    move/from16 v0, p7

    float-to-double v4, v0

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->db(D)D

    move-result-wide v6

    .line 108
    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->peakDb:D

    cmpl-double v4, v6, v4

    if-lez v4, :cond_303

    move-wide v4, v6

    :goto_5c
    move-object/from16 v0, p0

    iput-wide v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->peakDb:D

    .line 109
    const/4 v4, 0x0

    .line 110
    const-wide v8, -0x3fae800000000000L    # -70.0

    cmpl-double v5, v6, v8

    if-lez v5, :cond_37e

    .line 111
    const-wide v4, -0x3fba4ccccccccccdL    # -43.4

    .line 112
    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->peakDb:D

    sub-double/2addr v6, v8

    sub-double/2addr v6, v4

    neg-double v4, v4

    div-double v4, v6, v4

    .line 113
    const-wide/16 v6, 0x0

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    invoke-static {v8, v9, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    const-wide v6, 0x3ff1eb851eb851ecL    # 1.12

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-float v4, v4

    move v6, v4

    .line 115
    :goto_8f
    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->loud:F

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->loud:F

    sub-float v7, v6, v4

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->loud:F

    cmpl-float v4, v6, v4

    if-lez v4, :cond_318

    const v4, 0x3f666666    # 0.9f

    :goto_a4
    mul-float/2addr v4, v7

    add-float/2addr v4, v5

    move-object/from16 v0, p0

    iput v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->loud:F

    .line 118
    const/4 v4, 0x0

    aget v4, p6, v4

    const/4 v5, 0x1

    aget v5, p6, v5

    add-float/2addr v4, v5

    const/4 v5, 0x2

    aget v5, p6, v5

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->db(D)D

    move-result-wide v8

    .line 119
    const/4 v4, 0x3

    aget v4, p6, v4

    const/4 v5, 0x4

    aget v5, p6, v5

    add-float/2addr v4, v5

    const/4 v5, 0x5

    aget v5, p6, v5

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->db(D)D

    move-result-wide v10

    .line 120
    const/4 v4, 0x6

    aget v4, p6, v4

    const/4 v5, 0x7

    aget v5, p6, v5

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->db(D)D

    move-result-wide v12

    .line 121
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowInit:Z

    if-nez v4, :cond_ed

    .line 122
    move-object/from16 v0, p0

    iput-wide v8, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowB:D

    .line 123
    move-object/from16 v0, p0

    iput-wide v10, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowM:D

    .line 124
    move-object/from16 v0, p0

    iput-wide v12, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowH:D

    .line 125
    const/4 v4, 0x1

    move-object/from16 v0, p0

    iput-boolean v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowInit:Z

    .line 127
    :cond_ed
    const/4 v4, 0x0

    cmpg-float v4, v6, v4

    if-gtz v4, :cond_31c

    const-wide/16 v4, 0x0

    .line 129
    :goto_f4
    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowB:D

    const-wide v16, 0x3fbb22d0e5604189L    # 0.106

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowB:D

    move-wide/from16 v18, v0

    sub-double v18, v8, v18

    mul-double v16, v16, v18

    add-double v14, v14, v16

    move-object/from16 v0, p0

    iput-wide v14, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowB:D

    .line 130
    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowM:D

    const-wide v16, 0x3fbb22d0e5604189L    # 0.106

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowM:D

    move-wide/from16 v18, v0

    sub-double v10, v10, v18

    mul-double v10, v10, v16

    add-double/2addr v10, v14

    move-object/from16 v0, p0

    iput-wide v10, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowM:D

    .line 131
    move-object/from16 v0, p0

    iget-wide v10, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowH:D

    const-wide v14, 0x3fbb22d0e5604189L    # 0.106

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowH:D

    move-wide/from16 v16, v0

    sub-double v12, v12, v16

    mul-double/2addr v12, v14

    add-double/2addr v10, v12

    move-object/from16 v0, p0

    iput-wide v10, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowH:D

    .line 132
    move-object/from16 v0, p0

    iget-wide v10, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->follow:D

    const-wide v12, 0x3fef851eb851eb85L    # 0.985

    mul-double/2addr v10, v12

    invoke-static {v4, v5, v10, v11}, Ljava/lang/Math;->max(DD)D

    move-result-wide v10

    move-object/from16 v0, p0

    iput-wide v10, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->follow:D

    .line 133
    move-object/from16 v0, p0

    iget-wide v10, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->global:D

    const-wide v12, 0x3feffbe76c8b4396L    # 0.9995

    mul-double/2addr v10, v12

    invoke-static {v4, v5, v10, v11}, Ljava/lang/Math;->max(DD)D

    move-result-wide v10

    move-object/from16 v0, p0

    iput-wide v10, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->global:D

    .line 134
    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->follow:D

    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->global:D

    const-wide v16, 0x3fb47ae147ae147bL    # 0.08

    mul-double v14, v14, v16

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->max(DD)D

    move-result-wide v12

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->max(DD)D

    move-result-wide v10

    .line 135
    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    div-double/2addr v4, v10

    invoke-static {v12, v13, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    double-to-float v5, v4

    .line 136
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->env:[F

    move-object/from16 v0, p0

    iget v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->envN:I

    add-int/lit8 v10, v7, 0x1

    move-object/from16 v0, p0

    iput v10, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->envN:I

    rem-int/lit16 v7, v7, 0x258

    aput v5, v4, v7

    .line 139
    const/4 v4, 0x0

    cmpl-float v4, v6, v4

    if-lez v4, :cond_223

    .line 140
    const/4 v4, 0x5

    aget v4, p6, v4

    const/4 v6, 0x6

    aget v6, p6, v6

    add-float/2addr v4, v6

    const/4 v6, 0x7

    aget v6, p6, v6

    add-float/2addr v4, v6

    float-to-double v6, v4

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->db(D)D

    move-result-wide v6

    sub-double/2addr v6, v8

    .line 141
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->toneInit:Z

    if-nez v4, :cond_1b8

    .line 142
    move-object/from16 v0, p0

    iput-wide v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->toneMean:D

    .line 143
    const/4 v4, 0x1

    move-object/from16 v0, p0

    iput-boolean v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->toneInit:Z

    .line 145
    :cond_1b8
    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->toneMean:D

    const-wide v10, 0x3f70624dd2f1a9fcL    # 0.004

    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->toneMean:D

    sub-double v12, v6, v12

    mul-double/2addr v10, v12

    add-double/2addr v8, v10

    move-object/from16 v0, p0

    iput-wide v8, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->toneMean:D

    .line 146
    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->toneDev:D

    const-wide v10, 0x3f70624dd2f1a9fcL    # 0.004

    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->toneMean:D

    sub-double v12, v6, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->abs(D)D

    move-result-wide v12

    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->toneDev:D

    sub-double/2addr v12, v14

    mul-double/2addr v10, v12

    add-double/2addr v8, v10

    move-object/from16 v0, p0

    iput-wide v8, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->toneDev:D

    .line 147
    const-wide/16 v8, 0x0

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v12, 0x3fe0000000000000L    # 0.5

    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->toneMean:D

    sub-double/2addr v6, v14

    const-wide/high16 v14, 0x4004000000000000L    # 2.5

    const-wide/high16 v16, 0x4000000000000000L    # 2.0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->toneDev:D

    move-wide/from16 v18, v0

    invoke-static/range {v16 .. v19}, Ljava/lang/Math;->max(DD)D

    move-result-wide v16

    mul-double v14, v14, v16

    div-double/2addr v6, v14

    add-double/2addr v6, v12

    invoke-static {v10, v11, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v6

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    double-to-float v4, v6

    .line 148
    move-object/from16 v0, p0

    iget v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->tone:F

    move-object/from16 v0, p0

    iget v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->tone:F

    sub-float/2addr v4, v7

    const v7, 0x3da3d70a    # 0.08f

    mul-float/2addr v4, v7

    add-float/2addr v4, v6

    move-object/from16 v0, p0

    iput v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->tone:F

    .line 151
    :cond_223
    move-object/from16 v0, p0

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->frames:J

    const-wide/16 v8, 0x32

    rem-long/2addr v6, v8

    const-wide/16 v8, 0x0

    cmp-long v4, v6, v8

    if-nez v4, :cond_23b

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->envN:I

    const/16 v6, 0x12c

    if-lt v4, v6, :cond_23b

    .line 152
    invoke-direct/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->tempo()V

    .line 154
    :cond_23b
    invoke-direct/range {p0 .. p2}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->advance(J)V

    .line 157
    const-wide/32 v6, 0x4c4b40

    sub-long v6, p1, v6

    .line 158
    const v4, 0x3e99999a    # 0.3f

    cmpl-float v4, v5, v4

    if-ltz v4, :cond_2ed

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->prevOnset:F

    cmpl-float v4, v5, v4

    if-lez v4, :cond_2ed

    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lastEventNs:J

    sub-long v8, v6, v8

    const-wide/32 v10, 0x55d4a80

    cmp-long v4, v8, v10

    if-lez v4, :cond_2ed

    .line 159
    move-object/from16 v0, p0

    iput-wide v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lastEventNs:J

    .line 160
    const/4 v4, 0x0

    .line 161
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->locked:Z

    if-eqz v8, :cond_35b

    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->nextBeat:J

    const-wide/16 v10, 0x0

    cmp-long v8, v8, v10

    if-lez v8, :cond_35b

    .line 162
    invoke-direct/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->periodNs()J

    move-result-wide v8

    .line 163
    move-object/from16 v0, p0

    iget-wide v10, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->nextBeat:J

    sub-long v10, v6, v10

    long-to-double v10, v10

    long-to-double v12, v8

    div-double/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Math;->round(D)J

    move-result-wide v10

    .line 164
    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->nextBeat:J

    mul-long v14, v10, v8

    add-long/2addr v12, v14

    .line 165
    sub-long/2addr v6, v12

    .line 166
    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v12

    long-to-double v12, v12

    const-wide v14, 0x3fc70a3d70a3d70aL    # 0.18

    long-to-double v8, v8

    mul-double/2addr v8, v14

    cmpg-double v8, v12, v8

    if-gez v8, :cond_2d6

    .line 167
    const/4 v4, 0x1

    .line 168
    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->nextBeat:J

    const-wide v12, 0x3fd6666666666666L    # 0.35

    long-to-double v6, v6

    mul-double/2addr v6, v12

    double-to-long v6, v6

    add-long/2addr v6, v8

    move-object/from16 v0, p0

    iput-wide v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->nextBeat:J

    .line 169
    const-wide/16 v6, 0x0

    cmp-long v6, v10, v6

    if-gtz v6, :cond_2be

    move-object/from16 v0, p0

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->beatIdx:J

    add-long/2addr v6, v10

    move-object/from16 v0, p0

    iput-wide v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->matchedIdx:J

    .line 170
    :cond_2be
    move-object/from16 v0, p0

    iget v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->beatStrength:F

    const v7, 0x3e99999a    # 0.3f

    move-object/from16 v0, p0

    iget v8, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->beatStrength:F

    sub-float v8, v5, v8

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    move-object/from16 v0, p0

    iput v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->beatStrength:F

    .line 171
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iput v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->misses:I

    .line 177
    :cond_2d6
    :goto_2d6
    if-nez v4, :cond_2ed

    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->locked:Z

    if-eqz v4, :cond_2e5

    const v4, 0x3eb33333    # 0.35f

    cmpl-float v4, v5, v4

    if-ltz v4, :cond_2ed

    .line 178
    :cond_2e5
    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-wide/from16 v1, p3

    invoke-direct {v0, v4, v5, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->pulse(ZFJ)V

    .line 181
    :cond_2ed
    move-object/from16 v0, p0

    iput v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->prevOnset:F
    :try_end_2f1
    .catchall {:try_start_1 .. :try_end_2f1} :catchall_37b

    .line 182
    monitor-exit p0

    return-void

    .line 104
    :cond_2f3
    :try_start_2f3
    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lagMsEma:F

    const v6, 0x3d4ccccd    # 0.05f

    move-object/from16 v0, p0

    iget v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lagMsEma:F

    sub-float/2addr v4, v7

    mul-float/2addr v4, v6

    add-float/2addr v4, v5

    goto/16 :goto_48

    .line 108
    :cond_303
    const-wide v4, -0x3fb9800000000000L    # -45.0

    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->peakDb:D

    const-wide v10, 0x3f8eb851eb851eb8L    # 0.015

    sub-double/2addr v8, v10

    invoke-static {v4, v5, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    goto/16 :goto_5c

    .line 115
    :cond_318
    const/high16 v4, 0x3f000000    # 0.5f

    goto/16 :goto_a4

    .line 128
    :cond_31c
    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    const-wide/16 v14, 0x0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowB:D

    move-wide/from16 v16, v0

    sub-double v16, v8, v16

    .line 127
    invoke-static/range {v14 .. v17}, Ljava/lang/Math;->max(DD)D

    move-result-wide v14

    mul-double/2addr v4, v14

    const-wide v14, 0x3fd6666666666666L    # 0.35

    const-wide/16 v16, 0x0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowM:D

    move-wide/from16 v18, v0

    sub-double v18, v10, v18

    invoke-static/range {v16 .. v19}, Ljava/lang/Math;->max(DD)D

    move-result-wide v16

    mul-double v14, v14, v16

    add-double/2addr v4, v14

    const-wide v14, 0x3fc3333333333333L    # 0.15

    const-wide/16 v16, 0x0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->slowH:D

    move-wide/from16 v18, v0

    sub-double v18, v12, v18

    .line 128
    invoke-static/range {v16 .. v19}, Ljava/lang/Math;->max(DD)D

    move-result-wide v16

    mul-double v14, v14, v16

    add-double/2addr v4, v14

    goto/16 :goto_f4

    .line 173
    :cond_35b
    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->periodFrames:D

    const-wide/16 v10, 0x0

    cmpl-double v8, v8, v10

    if-lez v8, :cond_2d6

    .line 174
    invoke-direct/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->periodNs()J

    move-result-wide v8

    add-long/2addr v6, v8

    move-object/from16 v0, p0

    iput-wide v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->nextBeat:J

    .line 175
    move-object/from16 v0, p0

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->beatIdx:J

    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    move-object/from16 v0, p0

    iput-wide v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->beatIdx:J
    :try_end_379
    .catchall {:try_start_2f3 .. :try_end_379} :catchall_37b

    goto/16 :goto_2d6

    .line 96
    :catchall_37b
    move-exception v4

    monitor-exit p0

    throw v4

    :cond_37e
    move v6, v4

    goto/16 :goto_8f
.end method

.method public declared-synchronized lagMs()I
    .registers 2

    .prologue
    .line 354
    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lagMsEma:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_9

    move-result v0

    monitor-exit p0

    return v0

    :catchall_9
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized level(J)F
    .registers 8

    .prologue
    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 321
    monitor-enter p0

    :try_start_4
    invoke-virtual {p0, p1, p2}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->active(J)Z
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_4b

    move-result v1

    if-nez v1, :cond_c

    .line 331
    :cond_a
    :goto_a
    monitor-exit p0

    return v0

    .line 324
    :cond_c
    :try_start_c
    invoke-direct {p0, p1, p2}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->firePredicted(J)V

    .line 325
    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->loud:F

    const v2, 0x3a83126f    # 0.001f

    cmpg-float v1, v1, v2

    if-lez v1, :cond_a

    .line 328
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->rxAmp:F

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->rxAt:J

    invoke-static {v0, v2, v3, p1, p2}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->shape(FJJ)F

    move-result v0

    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->pdAmp:F

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->pdAt:J

    invoke-static {v1, v2, v3, p1, p2}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->shape(FJJ)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 329
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->locked:Z

    if-eqz v0, :cond_48

    const v0, 0x3f266666    # 0.65f

    .line 330
    :goto_33
    sub-float v2, v4, v0

    iget v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->loud:F

    mul-float/2addr v2, v3

    mul-float/2addr v0, v1

    add-float/2addr v0, v2

    .line 331
    const v1, 0x3c23d70a    # 0.01f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F
    :try_end_46
    .catchall {:try_start_c .. :try_end_46} :catchall_4b

    move-result v0

    goto :goto_a

    .line 329
    :cond_48
    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_33

    .line 321
    :catchall_4b
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized locked()Z
    .registers 2

    .prologue
    .line 349
    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->locked:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public onVrSound(JJIJ[FFF)V
    .registers 20

    .prologue
    .line 88
    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    move v6, p5

    move-object/from16 v7, p8

    move/from16 v8, p9

    invoke-virtual/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->feed(JJI[FF)V

    .line 89
    return-void
.end method

.method public declared-synchronized predictedCount()I
    .registers 2

    .prologue
    .line 362
    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->predicted:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized reactiveCount()I
    .registers 2

    .prologue
    .line 366
    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->reactive:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public setNudgeMs(I)V
    .registers 4

    .prologue
    .line 83
    const/16 v0, -0x78

    const/16 v1, 0x78

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->nudgeMs:I

    .line 84
    return-void
.end method

.method public declared-synchronized source()I
    .registers 2

    .prologue
    .line 358
    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->source:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized tone()F
    .registers 2

    .prologue
    .line 341
    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->tone:F
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method
