.class public final Lcom/isaigu/gymapp/wearable/vr/VrPose;
.super Ljava/lang/Object;
.source "VrPose.java"


# static fields
.field public static final F_HEAD:I = 0x1

.field public static final F_LEFT:I = 0x2

.field public static final F_RIGHT:I = 0x4


# instance fields
.field public atMs:J

.field public flags:I

.field public final head:[F

.field public final left:[F

.field public final q:[F

.field public final right:[F


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x3

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrPose;->head:[F

    .line 17
    const/4 v0, 0x4

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrPose;->q:[F

    .line 18
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrPose;->left:[F

    .line 19
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrPose;->right:[F

    return-void
.end method

.method public static buzzPacket(IIIIF)[B
    .registers 11

    .prologue
    .line 59
    const/16 v0, 0x24

    new-array v0, v0, [B

    .line 60
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 61
    const/4 v2, 0x0

    const v3, 0x48525658    # 215385.38f

    invoke-virtual {v1, v2, v3}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 62
    const/4 v2, 0x4

    const/4 v3, 0x1

    aput-byte v3, v0, v2

    .line 63
    const/4 v2, 0x5

    const/16 v3, -0x7b

    aput-byte v3, v0, v2

    .line 64
    const/16 v2, 0x10

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    invoke-virtual {v1, v2, v4, v5}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    .line 65
    const/16 v2, 0x18

    int-to-byte v3, p0

    aput-byte v3, v0, v2

    .line 66
    const/16 v2, 0x19

    int-to-byte v3, p1

    aput-byte v3, v0, v2

    .line 67
    const/16 v2, 0x1a

    int-to-short v3, p2

    invoke-virtual {v1, v2, v3}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    .line 68
    const/16 v2, 0x1c

    int-to-short v3, p3

    invoke-virtual {v1, v2, v3}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    .line 69
    const/16 v2, 0x20

    invoke-virtual {v1, v2, p4}, Ljava/nio/ByteBuffer;->putFloat(IF)Ljava/nio/ByteBuffer;

    .line 70
    return-object v0
.end method

.method public static parse(Ljava/nio/ByteBuffer;J)Lcom/isaigu/gymapp/wearable/vr/VrPose;
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 23
    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrPose;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/vr/VrPose;-><init>()V

    .line 24
    const/16 v1, 0x18

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    iput v1, v2, Lcom/isaigu/gymapp/wearable/vr/VrPose;->flags:I

    move v1, v0

    .line 25
    :goto_11
    const/4 v3, 0x3

    if-ge v1, v3, :cond_3b

    .line 26
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/vr/VrPose;->head:[F

    mul-int/lit8 v4, v1, 0x4

    add-int/lit8 v4, v4, 0x1c

    invoke-virtual {p0, v4}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v4

    aput v4, v3, v1

    .line 27
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/vr/VrPose;->left:[F

    mul-int/lit8 v4, v1, 0x4

    add-int/lit8 v4, v4, 0x38

    invoke-virtual {p0, v4}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v4

    aput v4, v3, v1

    .line 28
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/vr/VrPose;->right:[F

    mul-int/lit8 v4, v1, 0x4

    add-int/lit8 v4, v4, 0x44

    invoke-virtual {p0, v4}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v4

    aput v4, v3, v1

    .line 25
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 30
    :cond_3b
    :goto_3b
    const/4 v1, 0x4

    if-ge v0, v1, :cond_4d

    .line 31
    iget-object v1, v2, Lcom/isaigu/gymapp/wearable/vr/VrPose;->q:[F

    mul-int/lit8 v3, v0, 0x4

    add-int/lit8 v3, v3, 0x28

    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v3

    aput v3, v1, v0

    .line 30
    add-int/lit8 v0, v0, 0x1

    goto :goto_3b

    .line 33
    :cond_4d
    iput-wide p1, v2, Lcom/isaigu/gymapp/wearable/vr/VrPose;->atMs:J

    .line 34
    return-object v2
.end method


# virtual methods
.method public has(I)Z
    .registers 3

    .prologue
    .line 38
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrPose;->flags:I

    and-int/2addr v0, p1

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    :goto_6
    return v0

    :cond_7
    const/4 v0, 0x0

    goto :goto_6
.end method

.method public pitch()F
    .registers 6

    .prologue
    .line 52
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrPose;->q:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrPose;->q:[F

    const/4 v2, 0x1

    aget v1, v1, v2

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrPose;->q:[F

    const/4 v3, 0x2

    aget v2, v2, v3

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrPose;->q:[F

    const/4 v4, 0x3

    aget v3, v3, v4

    .line 53
    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    mul-float/2addr v0, v3

    sub-float v0, v1, v0

    mul-float/2addr v0, v4

    neg-float v0, v0

    .line 54
    const/high16 v1, -0x40800000    # -1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->asin(D)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method public yaw()F
    .registers 7

    .prologue
    const/high16 v5, 0x40000000    # 2.0f

    .line 43
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrPose;->q:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrPose;->q:[F

    const/4 v2, 0x1

    aget v1, v1, v2

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrPose;->q:[F

    const/4 v3, 0x2

    aget v2, v2, v3

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrPose;->q:[F

    const/4 v4, 0x3

    aget v3, v3, v4

    .line 45
    mul-float/2addr v2, v0

    mul-float/2addr v3, v1

    add-float/2addr v2, v3

    mul-float/2addr v2, v5

    neg-float v2, v2

    .line 46
    const/high16 v3, 0x3f800000    # 1.0f

    mul-float/2addr v0, v0

    mul-float/2addr v1, v1

    add-float/2addr v0, v1

    mul-float/2addr v0, v5

    sub-float v0, v3, v0

    neg-float v0, v0

    .line 47
    float-to-double v2, v2

    neg-float v0, v0

    float-to-double v0, v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method
