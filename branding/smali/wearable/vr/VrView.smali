.class public final Lcom/isaigu/gymapp/wearable/vr/VrView;
.super Ljava/lang/Object;
.source "VrView.java"


# static fields
.field public static final F_CHEF:I = 0x2

.field public static final F_LEGS:I = 0x8

.field public static final F_MENU:I = 0x4

.field public static final F_PAUSED:I = 0x1

.field public static final F_XR:I = 0x10

.field public static final K_APPLE:I = 0xb

.field public static final K_BLOCK:I = 0x4

.field public static final K_FOOD:I = 0xa

.field public static final K_FOOT:I = 0x2

.field public static final K_HAND:I = 0x0

.field public static final K_KNEE:I = 0x1

.field public static final K_LOW:I = 0x3

.field public static final MAX_ELEMS:I = 0xc

.field public static final SRC_CONTROLLER:I = 0x1

.field public static final SRC_HAND:I = 0x2

.field public static final SRC_NONE:I = 0x0

.field public static final ST_COUNTDOWN:I = 0x4

.field public static final ST_IDLE:I = 0x0

.field public static final ST_MENU:I = 0x1

.field public static final ST_PLAY:I = 0x5

.field public static final ST_PRACTICE:I = 0x3

.field public static final ST_SUMMARY:I = 0x6

.field public static final ST_TUTORIAL:I = 0x2


# instance fields
.field public ack:J

.field public atMs:J

.field public combo:I

.field public final eflags:[I

.field public final elem:[[I

.field public flags:I

.field public final handL:[I

.field public final handR:[I

.field public final head:[I

.field public final kind:[I

.field public layer:Z

.field public leftS:I

.field public level:I

.field public n:I

.field public pitchDeci:I

.field public playedS:I

.field public score:I

.field public srcL:I

.field public srcR:I

.field public st:I

.field public standCm:I

.field public yawDeci:I


# direct methods
.method public constructor <init>()V
    .registers 4

    .prologue
    const/16 v2, 0xc

    const/4 v1, 0x3

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->leftS:I

    .line 33
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->head:[I

    .line 36
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->handL:[I

    .line 37
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->handR:[I

    .line 42
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->kind:[I

    .line 43
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->eflags:[I

    .line 44
    filled-new-array {v2, v1}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->elem:[[I

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;J)Lcom/isaigu/gymapp/wearable/vr/VrView;
    .registers 10

    .prologue
    const v6, 0xffff

    .line 51
    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrView;

    invoke-direct {v1}, Lcom/isaigu/gymapp/wearable/vr/VrView;-><init>()V

    .line 52
    const/16 v0, 0x18

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    iput v0, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->st:I

    .line 53
    const/16 v0, 0x19

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    iput v0, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->flags:I

    .line 54
    const/16 v0, 0x1a

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    iput v0, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->level:I

    .line 55
    const/16 v0, 0x1b

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    iput v0, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->combo:I

    .line 56
    const/16 v0, 0x1c

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    iput v0, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->score:I

    .line 57
    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    and-int/2addr v0, v6

    iput v0, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->playedS:I

    .line 58
    const/16 v0, 0x22

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    and-int/2addr v0, v6

    .line 59
    if-ne v0, v6, :cond_4b

    const/4 v0, -0x1

    :cond_4b
    iput v0, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->leftS:I

    .line 60
    const/16 v0, 0x24

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    int-to-long v2, v0

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    iput-wide v2, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->ack:J

    .line 61
    const/16 v0, 0x28

    iget-object v2, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->head:[I

    invoke-static {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrView;->v3(Ljava/nio/ByteBuffer;I[I)V

    .line 62
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    iput v0, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->yawDeci:I

    .line 63
    const/16 v0, 0x30

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    iput v0, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->pitchDeci:I

    .line 64
    const/16 v0, 0x32

    iget-object v2, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->handL:[I

    invoke-static {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrView;->v3(Ljava/nio/ByteBuffer;I[I)V

    .line 65
    const/16 v0, 0x38

    iget-object v2, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->handR:[I

    invoke-static {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrView;->v3(Ljava/nio/ByteBuffer;I[I)V

    .line 66
    const/16 v0, 0x3e

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 67
    and-int/lit8 v2, v0, 0xf

    iput v2, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcL:I

    .line 68
    shr-int/lit8 v0, v0, 0x4

    iput v0, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcR:I

    .line 69
    const/16 v0, 0xc

    const/16 v2, 0x3f

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->n:I

    .line 70
    const/16 v0, 0x44

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    and-int/2addr v0, v6

    iput v0, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->standCm:I

    .line 71
    const/4 v0, 0x0

    :goto_ab
    iget v2, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->n:I

    if-ge v0, v2, :cond_d5

    .line 72
    mul-int/lit8 v2, v0, 0x8

    add-int/lit8 v2, v2, 0x48

    .line 73
    iget-object v3, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->kind:[I

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    aput v4, v3, v0

    .line 74
    iget-object v3, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->eflags:[I

    add-int/lit8 v4, v2, 0x1

    invoke-virtual {p0, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    aput v4, v3, v0

    .line 75
    add-int/lit8 v2, v2, 0x2

    iget-object v3, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->elem:[[I

    aget-object v3, v3, v0

    invoke-static {p0, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrView;->v3(Ljava/nio/ByteBuffer;I[I)V

    .line 71
    add-int/lit8 v0, v0, 0x1

    goto :goto_ab

    .line 77
    :cond_d5
    iput-wide p1, v1, Lcom/isaigu/gymapp/wearable/vr/VrView;->atMs:J

    .line 78
    return-object v1
.end method

.method private static v3(Ljava/nio/ByteBuffer;I[I)V
    .registers 5

    .prologue
    .line 82
    const/4 v0, 0x0

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v1

    aput v1, p2, v0

    .line 83
    const/4 v0, 0x1

    add-int/lit8 v1, p1, 0x2

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v1

    aput v1, p2, v0

    .line 84
    const/4 v0, 0x2

    add-int/lit8 v1, p1, 0x4

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v1

    aput v1, p2, v0

    .line 85
    return-void
.end method


# virtual methods
.method public heightPct()I
    .registers 3

    .prologue
    .line 107
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->standCm:I

    const/16 v1, 0x32

    if-le v0, v1, :cond_18

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->head:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->standCm:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    :goto_17
    return v0

    :cond_18
    const/4 v0, -0x1

    goto :goto_17
.end method

.method public offCentreCm()I
    .registers 5

    .prologue
    .line 97
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->head:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    int-to-double v0, v0

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->head:[I

    const/4 v3, 0x2

    aget v2, v2, v3

    int-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public paused()Z
    .registers 2

    .prologue
    .line 88
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public playing()Z
    .registers 3

    .prologue
    .line 92
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->st:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_14

    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->st:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_14

    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->st:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_14

    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->st:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_16

    :cond_14
    const/4 v0, 0x1

    :goto_15
    return v0

    :cond_16
    const/4 v0, 0x0

    goto :goto_15
.end method

.method public yawDeg()I
    .registers 3

    .prologue
    .line 102
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->yawDeci:I

    int-to-float v0, v0

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method
