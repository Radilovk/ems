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

    .line 230
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 238
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z20:[I

    .line 239
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z100:[I

    .line 243
    const/4 v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->product:I

    return-void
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

    .line 268
    if-eqz p1, :cond_a

    array-length v5, p1

    if-ge v5, v3, :cond_b

    .line 305
    :cond_a
    :goto_a
    return v2

    .line 271
    :cond_b
    aget-byte v5, p1, v2

    and-int/lit16 v5, v5, 0xff

    .line 272
    const/16 v6, 0x11

    if-eq v5, v6, :cond_17

    const/16 v6, 0x19

    if-ne v5, v6, :cond_5d

    :cond_17
    array-length v6, p1

    const/4 v7, 0x6

    if-lt v6, v7, :cond_5d

    .line 273
    aget-byte v5, p1, v3

    and-int/lit16 v5, v5, 0xff

    aget-byte v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    .line 274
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

    .line 275
    and-int/lit8 v6, v5, 0xc

    .line 276
    if-ne v6, v0, :cond_55

    move v0, v1

    :goto_3a
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->stable:Z

    .line 277
    and-int/lit16 v0, v5, 0xc0

    const/16 v5, 0x80

    if-ne v0, v5, :cond_4d

    array-length v0, p1

    const/4 v5, 0x7

    if-le v0, v5, :cond_4d

    .line 278
    const/4 v0, 0x7

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->bpm:I

    .line 280
    :cond_4d
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->anyNew:Z

    .line 281
    and-int/lit16 v0, v4, 0x80

    if-eqz v0, :cond_57

    move v2, v3

    .line 282
    goto :goto_a

    :cond_55
    move v0, v2

    .line 276
    goto :goto_3a

    .line 284
    :cond_57
    const/16 v0, 0xc

    if-eq v6, v0, :cond_a

    move v2, v1

    goto :goto_a

    .line 286
    :cond_5d
    if-ne v5, v3, :cond_9e

    array-length v6, p1

    if-lt v6, v0, :cond_9e

    .line 287
    aget-byte v5, p1, v4

    and-int/lit16 v5, v5, 0xff

    .line 288
    if-eq v5, v1, :cond_6a

    if-ne v5, v3, :cond_6e

    .line 289
    :cond_6a
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->fourElectrodes:Z

    move v2, v0

    .line 290
    goto :goto_a

    .line 292
    :cond_6e
    aget-byte v5, p1, v3

    and-int/lit16 v5, v5, 0xff

    .line 293
    and-int/lit8 v6, v5, 0x1

    if-eqz v6, :cond_79

    invoke-virtual {p0, v3, p1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->put(I[BI)V

    .line 294
    :cond_79
    and-int/lit8 v3, v5, 0x2

    if-eqz v3, :cond_82

    const/16 v3, 0xc

    invoke-virtual {p0, v1, p1, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->put(I[BI)V

    .line 295
    :cond_82
    and-int/lit8 v3, v5, 0x4

    if-eqz v3, :cond_89

    invoke-virtual {p0, v2, p1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->put(I[BI)V

    .line 296
    :cond_89
    and-int/lit8 v2, v5, 0x8

    if-eqz v2, :cond_92

    const/16 v2, 0xc

    invoke-virtual {p0, v0, p1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->put(I[BI)V

    .line 297
    :cond_92
    and-int/lit8 v2, v5, 0x10

    if-eqz v2, :cond_99

    invoke-virtual {p0, v4, p1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->put(I[BI)V

    .line 298
    :cond_99
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->anyNew:Z

    move v2, v0

    .line 299
    goto/16 :goto_a

    .line 301
    :cond_9e
    const/16 v1, 0x16

    if-ne v5, v1, :cond_a

    array-length v1, p1

    const/4 v3, 0x5

    if-lt v1, v3, :cond_a

    .line 302
    iget v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->failMask:I

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->failMask:I

    move v2, v4

    .line 303
    goto/16 :goto_a
.end method

.method public complete8()Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 258
    move v1, v0

    :goto_2
    const/4 v2, 0x5

    if-ge v1, v2, :cond_15

    .line 259
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z20:[I

    aget v2, v2, v1

    if-lez v2, :cond_11

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z100:[I

    aget v2, v2, v1

    if-gtz v2, :cond_12

    .line 263
    :cond_11
    :goto_11
    return v0

    .line 258
    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 263
    :cond_15
    const/4 v0, 0x1

    goto :goto_11
.end method

.method put(I[BI)V
    .registers 8

    .prologue
    .line 309
    array-length v0, p2

    add-int/lit8 v1, p3, 0x8

    if-ge v0, v1, :cond_6

    .line 314
    :goto_5
    return-void

    .line 312
    :cond_6
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z20:[I

    invoke-static {p2, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->u32([BI)J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->decode(J)I

    move-result v1

    aput v1, v0, p1

    .line 313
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

    .line 318
    new-instance v2, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;-><init>()V

    .line 319
    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->kg:D

    iput-wide v4, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->weightKg:D

    .line 320
    iput-boolean v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->stable:Z

    .line 321
    iput-boolean v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->result:Z

    .line 322
    iget v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->product:I

    if-ne v3, v1, :cond_16

    move v0, v1

    :cond_16
    iput v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->lefu:I

    .line 323
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->bpm:I

    iput v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->bpm:I

    .line 324
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->failMask:I

    if-nez v0, :cond_40

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->complete8()Z

    move-result v0

    if-eqz v0, :cond_40

    .line 325
    const/4 v0, 0x0

    :goto_27
    if-ge v0, v1, :cond_40

    .line 326
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->z20:[D

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z20:[I

    aget v4, v4, v0

    int-to-double v4, v4

    div-double/2addr v4, v6

    aput-wide v4, v3, v0

    .line 327
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->z100:[D

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z100:[I

    aget v4, v4, v0

    int-to-double v4, v4

    div-double/2addr v4, v6

    aput-wide v4, v3, v0

    .line 325
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    .line 330
    :cond_40
    return-object v2
.end method

.method public reset()V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 248
    move v0, v1

    :goto_2
    const/4 v2, 0x5

    if-ge v0, v2, :cond_10

    .line 249
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z20:[I

    aput v1, v2, v0

    .line 250
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z100:[I

    aput v1, v2, v0

    .line 248
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 252
    :cond_10
    iput v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->failMask:I

    .line 253
    iput v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->bpm:I

    .line 254
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->anyNew:Z

    .line 255
    return-void
.end method
