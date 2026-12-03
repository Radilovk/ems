.class public final Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;
.super Ljava/lang/Object;
.source "ScaleLefu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Reader"
.end annotation


# static fields
.field public static final DONE:I = 0x2

.field public static final FAILED:I = 0x3

.field public static final IMPEDANCE:I = 0x4

.field public static final LIVE:I = 0x1

.field public static final NONE:I


# instance fields
.field anyNew:Z

.field public bpm:I

.field public failMask:I

.field public fourElectrodes:Z

.field public kg:D

.field public product:I

.field public stable:Z

.field public final z100:[I

.field public final z20:[I


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x5

    .line 419
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 427
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z20:[I

    .line 428
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z100:[I

    .line 432
    const/4 v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->product:I

    return-void
.end method

.method public static signatureOf(Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 512
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->z20:[I

    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->z100:[I

    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public add([B)I
    .registers 12

    .prologue
    const/4 v4, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v1, 0x1

    const/4 v0, 0x4

    .line 457
    if-eqz p1, :cond_a

    array-length v5, p1

    if-ge v5, v3, :cond_b

    .line 495
    :cond_a
    :goto_a
    return v2

    .line 460
    :cond_b
    aget-byte v5, p1, v2

    and-int/lit16 v5, v5, 0xff

    .line 462
    if-eq v5, v1, :cond_19

    const/16 v6, 0x11

    if-eq v5, v6, :cond_19

    const/16 v6, 0x19

    if-ne v5, v6, :cond_5f

    :cond_19
    array-length v6, p1

    const/4 v7, 0x6

    if-lt v6, v7, :cond_5f

    .line 463
    aget-byte v5, p1, v3

    and-int/lit16 v5, v5, 0xff

    aget-byte v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    .line 464
    aget-byte v6, p1, v0

    and-int/lit16 v6, v6, 0xff

    const/4 v7, 0x5

    aget-byte v7, p1, v7

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v6, v7

    int-to-double v6, v6

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double/2addr v6, v8

    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->kg:D

    .line 465
    and-int/lit8 v6, v5, 0xc

    .line 466
    if-ne v6, v0, :cond_57

    move v0, v1

    :goto_3c
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->stable:Z

    .line 467
    and-int/lit16 v0, v5, 0xc0

    const/16 v5, 0x80

    if-ne v0, v5, :cond_4f

    array-length v0, p1

    const/4 v5, 0x7

    if-le v0, v5, :cond_4f

    .line 468
    const/4 v0, 0x7

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->bpm:I

    .line 470
    :cond_4f
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->anyNew:Z

    .line 471
    and-int/lit16 v0, v4, 0x80

    if-eqz v0, :cond_59

    move v2, v3

    .line 472
    goto :goto_a

    :cond_57
    move v0, v2

    .line 466
    goto :goto_3c

    .line 474
    :cond_59
    const/16 v0, 0xc

    if-eq v6, v0, :cond_a

    move v2, v1

    goto :goto_a

    .line 476
    :cond_5f
    if-ne v5, v3, :cond_a0

    array-length v6, p1

    if-lt v6, v0, :cond_a0

    .line 477
    aget-byte v5, p1, v4

    and-int/lit16 v5, v5, 0xff

    .line 478
    if-eq v5, v1, :cond_6c

    if-ne v5, v3, :cond_70

    .line 479
    :cond_6c
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->fourElectrodes:Z

    move v2, v0

    .line 480
    goto :goto_a

    .line 482
    :cond_70
    aget-byte v5, p1, v3

    and-int/lit16 v5, v5, 0xff

    .line 483
    and-int/lit8 v6, v5, 0x1

    if-eqz v6, :cond_7b

    invoke-virtual {p0, v3, p1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->put(I[BI)V

    .line 484
    :cond_7b
    and-int/lit8 v3, v5, 0x2

    if-eqz v3, :cond_84

    const/16 v3, 0xc

    invoke-virtual {p0, v1, p1, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->put(I[BI)V

    .line 485
    :cond_84
    and-int/lit8 v3, v5, 0x4

    if-eqz v3, :cond_8b

    invoke-virtual {p0, v2, p1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->put(I[BI)V

    .line 486
    :cond_8b
    and-int/lit8 v2, v5, 0x8

    if-eqz v2, :cond_94

    const/16 v2, 0xc

    invoke-virtual {p0, v0, p1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->put(I[BI)V

    .line 487
    :cond_94
    and-int/lit8 v2, v5, 0x10

    if-eqz v2, :cond_9b

    invoke-virtual {p0, v4, p1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->put(I[BI)V

    .line 488
    :cond_9b
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->anyNew:Z

    move v2, v0

    .line 489
    goto/16 :goto_a

    .line 491
    :cond_a0
    const/16 v1, 0x16

    if-ne v5, v1, :cond_a

    array-length v1, p1

    const/4 v3, 0x5

    if-lt v1, v3, :cond_a

    .line 492
    iget v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->failMask:I

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->failMask:I

    move v2, v4

    .line 493
    goto/16 :goto_a
.end method

.method public complete8()Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 447
    move v1, v0

    :goto_2
    const/4 v2, 0x5

    if-ge v1, v2, :cond_15

    .line 448
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z20:[I

    aget v2, v2, v1

    if-lez v2, :cond_11

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z100:[I

    aget v2, v2, v1

    if-gtz v2, :cond_12

    .line 452
    :cond_11
    :goto_11
    return v0

    .line 447
    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 452
    :cond_15
    const/4 v0, 0x1

    goto :goto_11
.end method

.method put(I[BI)V
    .registers 8

    .prologue
    .line 499
    array-length v0, p2

    add-int/lit8 v1, p3, 0x8

    if-ge v0, v1, :cond_6

    .line 504
    :goto_5
    return-void

    .line 502
    :cond_6
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z20:[I

    invoke-static {p2, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->u32([BI)J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->decode(J)I

    move-result v1

    aput v1, v0, p1

    .line 503
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z100:[I

    add-int/lit8 v1, p3, 0x4

    invoke-static {p2, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->u32([BI)J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->decode(J)I

    move-result v1

    aput v1, v0, p1

    goto :goto_5
.end method

.method public reading()Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;
    .registers 9

    .prologue
    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    const/4 v1, 0x5

    const/4 v0, 0x1

    .line 529
    new-instance v2, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;-><init>()V

    .line 530
    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->kg:D

    iput-wide v4, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->weightKg:D

    .line 531
    iput-boolean v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->stable:Z

    .line 532
    iput-boolean v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->result:Z

    .line 533
    iget v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->product:I

    if-ne v3, v1, :cond_16

    move v0, v1

    :cond_16
    iput v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->lefu:I

    .line 534
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->bpm:I

    iput v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->bpm:I

    .line 535
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->failMask:I

    if-nez v0, :cond_40

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->complete8()Z

    move-result v0

    if-eqz v0, :cond_40

    .line 536
    const/4 v0, 0x0

    :goto_27
    if-ge v0, v1, :cond_40

    .line 537
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->z20:[D

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z20:[I

    aget v4, v4, v0

    int-to-double v4, v4

    div-double/2addr v4, v6

    aput-wide v4, v3, v0

    .line 538
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->z100:[D

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z100:[I

    aget v4, v4, v0

    int-to-double v4, v4

    div-double/2addr v4, v6

    aput-wide v4, v3, v0

    .line 536
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    .line 541
    :cond_40
    return-object v2
.end method

.method public reset()V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 437
    move v0, v1

    :goto_2
    const/4 v2, 0x5

    if-ge v0, v2, :cond_10

    .line 438
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z20:[I

    aput v1, v2, v0

    .line 439
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z100:[I

    aput v1, v2, v0

    .line 437
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 441
    :cond_10
    iput v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->failMask:I

    .line 442
    iput v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->bpm:I

    .line 443
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->anyNew:Z

    .line 444
    return-void
.end method

.method public signature()Ljava/lang/String;
    .registers 3

    .prologue
    .line 508
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z20:[I

    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z100:[I

    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public take(Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;)V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 517
    move v0, v1

    :goto_2
    const/4 v2, 0x5

    if-ge v0, v2, :cond_18

    .line 518
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z20:[I

    iget-object v3, p1, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->z20:[I

    aget v3, v3, v0

    aput v3, v2, v0

    .line 519
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z100:[I

    iget-object v3, p1, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->z100:[I

    aget v3, v3, v0

    aput v3, v2, v0

    .line 517
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 521
    :cond_18
    iput v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->failMask:I

    .line 522
    iget v0, p1, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->bpm:I

    if-lez v0, :cond_26

    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->bpm:I

    if-nez v0, :cond_26

    .line 523
    iget v0, p1, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->bpm:I

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->bpm:I

    .line 525
    :cond_26
    return-void
.end method
