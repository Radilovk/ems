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

.field public stable:Z

.field public final z100:[I

.field public final z20:[I


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x5

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 204
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z20:[I

    .line 205
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z100:[I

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

    .line 232
    if-eqz p1, :cond_a

    array-length v5, p1

    if-ge v5, v3, :cond_b

    .line 269
    :cond_a
    :goto_a
    return v2

    .line 235
    :cond_b
    aget-byte v5, p1, v2

    and-int/lit16 v5, v5, 0xff

    .line 236
    const/16 v6, 0x11

    if-eq v5, v6, :cond_17

    const/16 v6, 0x19

    if-ne v5, v6, :cond_5d

    :cond_17
    array-length v6, p1

    const/4 v7, 0x6

    if-lt v6, v7, :cond_5d

    .line 237
    aget-byte v5, p1, v3

    and-int/lit16 v5, v5, 0xff

    aget-byte v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    .line 238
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

    .line 239
    and-int/lit8 v6, v5, 0xc

    .line 240
    if-ne v6, v0, :cond_55

    move v0, v1

    :goto_3a
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->stable:Z

    .line 241
    and-int/lit16 v0, v5, 0xc0

    const/16 v5, 0x80

    if-ne v0, v5, :cond_4d

    array-length v0, p1

    const/4 v5, 0x7

    if-le v0, v5, :cond_4d

    .line 242
    const/4 v0, 0x7

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->bpm:I

    .line 244
    :cond_4d
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->anyNew:Z

    .line 245
    and-int/lit16 v0, v4, 0x80

    if-eqz v0, :cond_57

    move v2, v3

    .line 246
    goto :goto_a

    :cond_55
    move v0, v2

    .line 240
    goto :goto_3a

    .line 248
    :cond_57
    const/16 v0, 0xc

    if-eq v6, v0, :cond_a

    move v2, v1

    goto :goto_a

    .line 250
    :cond_5d
    if-ne v5, v3, :cond_9e

    array-length v6, p1

    if-lt v6, v0, :cond_9e

    .line 251
    aget-byte v5, p1, v4

    and-int/lit16 v5, v5, 0xff

    .line 252
    if-eq v5, v1, :cond_6a

    if-ne v5, v3, :cond_6e

    .line 253
    :cond_6a
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->fourElectrodes:Z

    move v2, v0

    .line 254
    goto :goto_a

    .line 256
    :cond_6e
    aget-byte v5, p1, v3

    and-int/lit16 v5, v5, 0xff

    .line 257
    and-int/lit8 v6, v5, 0x1

    if-eqz v6, :cond_79

    invoke-virtual {p0, v3, p1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->put(I[BI)V

    .line 258
    :cond_79
    and-int/lit8 v3, v5, 0x2

    if-eqz v3, :cond_82

    const/16 v3, 0xc

    invoke-virtual {p0, v1, p1, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->put(I[BI)V

    .line 259
    :cond_82
    and-int/lit8 v3, v5, 0x4

    if-eqz v3, :cond_89

    invoke-virtual {p0, v2, p1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->put(I[BI)V

    .line 260
    :cond_89
    and-int/lit8 v2, v5, 0x8

    if-eqz v2, :cond_92

    const/16 v2, 0xc

    invoke-virtual {p0, v0, p1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->put(I[BI)V

    .line 261
    :cond_92
    and-int/lit8 v2, v5, 0x10

    if-eqz v2, :cond_99

    invoke-virtual {p0, v4, p1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->put(I[BI)V

    .line 262
    :cond_99
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->anyNew:Z

    move v2, v0

    .line 263
    goto/16 :goto_a

    .line 265
    :cond_9e
    const/16 v1, 0x16

    if-ne v5, v1, :cond_a

    array-length v1, p1

    const/4 v3, 0x5

    if-lt v1, v3, :cond_a

    .line 266
    iget v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->failMask:I

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->failMask:I

    move v2, v4

    .line 267
    goto/16 :goto_a
.end method

.method public complete8()Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 222
    move v1, v0

    :goto_2
    const/4 v2, 0x5

    if-ge v1, v2, :cond_15

    .line 223
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z20:[I

    aget v2, v2, v1

    if-lez v2, :cond_11

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z100:[I

    aget v2, v2, v1

    if-gtz v2, :cond_12

    .line 227
    :cond_11
    :goto_11
    return v0

    .line 222
    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 227
    :cond_15
    const/4 v0, 0x1

    goto :goto_11
.end method

.method put(I[BI)V
    .registers 8

    .prologue
    .line 273
    array-length v0, p2

    add-int/lit8 v1, p3, 0x8

    if-ge v0, v1, :cond_6

    .line 278
    :goto_5
    return-void

    .line 276
    :cond_6
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z20:[I

    invoke-static {p2, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->u32([BI)J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->decode(J)I

    move-result v1

    aput v1, v0, p1

    .line 277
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

    const/4 v0, 0x1

    .line 282
    new-instance v1, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;

    invoke-direct {v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;-><init>()V

    .line 283
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->kg:D

    iput-wide v2, v1, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->weightKg:D

    .line 284
    iput-boolean v0, v1, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->stable:Z

    .line 285
    iput-boolean v0, v1, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->result:Z

    .line 286
    iput-boolean v0, v1, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->lefu:Z

    .line 287
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->bpm:I

    iput v0, v1, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->bpm:I

    .line 288
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->failMask:I

    if-nez v0, :cond_3b

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->complete8()Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 289
    const/4 v0, 0x0

    :goto_21
    const/4 v2, 0x5

    if-ge v0, v2, :cond_3b

    .line 290
    iget-object v2, v1, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->z20:[D

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z20:[I

    aget v3, v3, v0

    int-to-double v4, v3

    div-double/2addr v4, v6

    aput-wide v4, v2, v0

    .line 291
    iget-object v2, v1, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->z100:[D

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z100:[I

    aget v3, v3, v0

    int-to-double v4, v3

    div-double/2addr v4, v6

    aput-wide v4, v2, v0

    .line 289
    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 294
    :cond_3b
    return-object v1
.end method

.method public reset()V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 212
    move v0, v1

    :goto_2
    const/4 v2, 0x5

    if-ge v0, v2, :cond_10

    .line 213
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z20:[I

    aput v1, v2, v0

    .line 214
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->z100:[I

    aput v1, v2, v0

    .line 212
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 216
    :cond_10
    iput v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->failMask:I

    .line 217
    iput v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->bpm:I

    .line 218
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;->anyNew:Z

    .line 219
    return-void
.end method
