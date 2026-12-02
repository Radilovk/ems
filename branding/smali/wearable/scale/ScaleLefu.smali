.class public final Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;
.super Ljava/lang/Object;
.source "ScaleLefu.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;
    }
.end annotation


# static fields
.field public static final F1:Ljava/util/UUID;

.field public static final F2:Ljava/util/UUID;

.field public static final F3:Ljava/util/UUID;

.field public static final KEEP_ALIVE_MS:J = 0x2710L

.field public static final SERVICE:Ljava/util/UUID;

.field static final TRIM_CF577:[D

.field static final TRIM_CF577_2:[D


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/16 v1, 0xc

    .line 34
    const v0, 0xfff0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol;->uuid16(I)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->SERVICE:Ljava/util/UUID;

    .line 35
    const v0, 0xfff1

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol;->uuid16(I)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->F1:Ljava/util/UUID;

    .line 36
    const v0, 0xfff2

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol;->uuid16(I)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->F2:Ljava/util/UUID;

    .line 37
    const v0, 0xfff3

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol;->uuid16(I)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->F3:Ljava/util/UUID;

    .line 136
    new-array v0, v1, [D

    fill-array-data v0, :array_36

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->TRIM_CF577:[D

    .line 139
    new-array v0, v1, [D

    fill-array-data v0, :array_6a

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->TRIM_CF577_2:[D

    return-void

    .line 136
    nop

    :array_36
    .array-data 8
        0x3fee04ea4a8c154dL    # 0.9381
        0x3fece2eb1c432ca5L    # 0.9027
        0x3fed79a6b50b0f28L    # 0.9211
        0x3fed77318fc50481L    # 0.9208
        0x3fed85f06f694467L    # 0.9226
        0x3fed6ae7d566cf42L    # 0.9193
        0x3fed8a0902de00d2L    # 0.9231
        0x3fed53f7ced91687L    # 0.9165
        0x3fed78d4fdf3b646L    # 0.921
        0x3fed6c8b43958106L    # 0.9195
        0x3fed81d7dbf487fdL    # 0.9221
        0x3fed63886594af4fL    # 0.9184
    .end array-data

    .line 139
    :array_6a
    .array-data 8
        0x3fee52bd3c361134L    # 0.9476
        0x3fed32617c1bda51L    # 0.9124
        0x3fedbcd35a858794L    # 0.9293
        0x3fedd07c84b5dcc6L    # 0.9317
        0x3fedcb923a29c77aL    # 0.9311
        0x3fedc1bda5119ce0L    # 0.9299
        0x3fed10cb295e9e1bL    # 0.9083
        0x3fed495182a9930cL    # 0.9152
        0x3fed4fdf3b645a1dL    # 0.916
        0x3fed525460aa64c3L    # 0.9163
        0x3fed5182a9930be1L    # 0.9162
        0x3fed50b0f27bb2ffL    # 0.9161
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decode(J)I
    .registers 10

    .prologue
    const/16 v7, 0x8

    const/4 v6, 0x4

    .line 109
    const-wide/32 v0, 0xf000

    and-long/2addr v0, p0

    shr-long/2addr v0, v7

    const-wide/16 v2, 0xf0

    and-long/2addr v2, p0

    shr-long/2addr v2, v6

    add-long/2addr v0, v2

    long-to-int v0, v0

    .line 110
    const-wide/32 v2, 0xf00000

    and-long/2addr v2, p0

    const/16 v1, 0x14

    shr-long/2addr v2, v1

    long-to-int v1, v2

    .line 111
    const-wide/32 v2, 0xf000000

    and-long/2addr v2, p0

    const/16 v4, 0xc

    shr-long/2addr v2, v4

    const-wide/32 v4, 0xf0000

    and-long/2addr v4, p0

    shr-long/2addr v4, v7

    add-long/2addr v2, v4

    const-wide/16 v4, 0xf00

    and-long/2addr v4, p0

    shr-long/2addr v4, v6

    add-long/2addr v2, v4

    const-wide/16 v4, 0xf

    and-long/2addr v4, p0

    add-long/2addr v2, v4

    long-to-int v2, v2

    .line 112
    mul-int/2addr v1, v0

    sub-int v1, v2, v1

    xor-int/2addr v0, v1

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0
.end method

.method static encode(II)J
    .registers 9

    .prologue
    const v6, 0xf000

    .line 117
    and-int/lit16 v0, p1, 0xff

    and-int/lit16 v1, p1, 0xf00

    shr-int/lit8 v1, v1, 0x8

    .line 118
    xor-int v2, p0, v0

    mul-int/2addr v0, v1

    add-int/2addr v0, v2

    const v1, 0xffff

    and-int/2addr v0, v1

    .line 119
    and-int v1, p1, v6

    int-to-long v2, v1

    const/16 v1, 0x10

    shl-long/2addr v2, v1

    and-int/lit16 v1, p1, 0xf00

    int-to-long v4, v1

    const/16 v1, 0xc

    shl-long/2addr v4, v1

    add-long/2addr v2, v4

    and-int/lit16 v1, p1, 0xf0

    shl-int/lit8 v1, v1, 0x8

    int-to-long v4, v1

    add-long/2addr v2, v4

    and-int/lit8 v1, p1, 0xf

    shl-int/lit8 v1, v1, 0x4

    int-to-long v4, v1

    add-long/2addr v2, v4

    .line 120
    and-int v1, v0, v6

    shl-int/lit8 v1, v1, 0xc

    int-to-long v4, v1

    add-long/2addr v2, v4

    and-int/lit16 v1, v0, 0xf00

    shl-int/lit8 v1, v1, 0x8

    int-to-long v4, v1

    add-long/2addr v2, v4

    and-int/lit16 v1, v0, 0xf0

    shl-int/lit8 v1, v1, 0x4

    int-to-long v4, v1

    add-long/2addr v2, v4

    and-int/lit8 v0, v0, 0xf

    int-to-long v0, v0

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public static fatPct(Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;I)D
    .registers 8

    .prologue
    .line 219
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->tbw(Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;I)D

    move-result-wide v0

    .line 220
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 221
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 224
    :goto_c
    return-wide v0

    .line 223
    :cond_d
    const-wide v2, 0x3fe774bc6a7ef9dbL    # 0.733

    div-double/2addr v0, v2

    const-wide v2, 0x3fef0a3d70a3d70aL    # 0.97

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->weightKg:D

    mul-double/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    .line 224
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->weightKg:D

    sub-double v0, v4, v0

    mul-double/2addr v0, v2

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->weightKg:D

    div-double/2addr v0, v2

    goto :goto_c
.end method

.method public static keepAlive()[B
    .registers 1

    .prologue
    .line 102
    const/4 v0, 0x2

    new-array v0, v0, [B

    fill-array-data v0, :array_8

    return-object v0

    nop

    :array_8
    .array-data 1
        0x10t
        0x0t
    .end array-data
.end method

.method public static looksLike(Ljava/lang/String;)Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 46
    if-nez p0, :cond_4

    .line 52
    :cond_3
    :goto_3
    return v0

    .line 49
    :cond_4
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 52
    const-string v2, "cf577"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "ps577"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "liora"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "webber"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "lefu"

    .line 53
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, ".*\\bcf(5|6)\\d\\d.*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "tm-420"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "bc-ca380"

    .line 54
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "te-750"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "h17-1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "kropsscanner"

    .line 55
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "bs960k"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "body pilot"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "honor scale"

    .line 56
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "dietarius"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "btwlfs"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "sp8x"

    .line 57
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "royyt"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "hyg-p101"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "fitdex"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b6

    const-string v2, "yx-b8"

    .line 58
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_b6
    const/4 v0, 0x1

    goto/16 :goto_3
.end method

.method public static startMeasure()[B
    .registers 1

    .prologue
    .line 98
    const/4 v0, 0x2

    new-array v0, v0, [B

    fill-array-data v0, :array_8

    return-object v0

    nop

    :array_8
    .array-data 1
        0x24t
        0x0t
    .end array-data
.end method

.method public static tbw(Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;I)D
    .registers 15

    .prologue
    .line 186
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->z20:[D

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->vendorOrder([D)[I

    move-result-object v2

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->z100:[D

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->vendorOrder([D)[I

    move-result-object v3

    .line 187
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->weightKg:D

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    mul-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v4, v0

    .line 188
    if-eqz v2, :cond_2a

    if-eqz v3, :cond_2a

    const/16 v0, 0x64

    if-lt v4, v0, :cond_2a

    const/16 v0, 0x7d0

    if-gt v4, v0, :cond_2a

    const/16 v0, 0x5a

    if-lt p1, v0, :cond_2a

    const/16 v0, 0xdc

    if-le p1, v0, :cond_2d

    .line 189
    :cond_2a
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 214
    :goto_2c
    return-wide v0

    .line 191
    :cond_2d
    const/4 v0, 0x2

    new-array v5, v0, [[I

    const/4 v0, 0x0

    aput-object v2, v5, v0

    const/4 v0, 0x1

    aput-object v3, v5, v0

    array-length v6, v5

    const/4 v0, 0x0

    move v1, v0

    :goto_39
    if-ge v1, v6, :cond_70

    aget-object v7, v5, v1

    .line 192
    const/4 v0, 0x2

    aget v0, v7, v0

    const/16 v8, 0x32

    if-lt v0, v8, :cond_4b

    const/4 v0, 0x2

    aget v0, v7, v0

    const/16 v8, 0x3e8

    if-le v0, v8, :cond_4e

    .line 193
    :cond_4b
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    goto :goto_2c

    .line 195
    :cond_4e
    const/4 v0, 0x4

    new-array v8, v0, [I

    fill-array-data v8, :array_16c

    array-length v9, v8

    const/4 v0, 0x0

    :goto_56
    if-ge v0, v9, :cond_6c

    aget v10, v8, v0

    .line 196
    aget v11, v7, v10

    const/16 v12, 0x3e8

    if-lt v11, v12, :cond_66

    aget v10, v7, v10

    const/16 v11, 0x1b58

    if-le v10, v11, :cond_69

    .line 197
    :cond_66
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    goto :goto_2c

    .line 195
    :cond_69
    add-int/lit8 v0, v0, 0x1

    goto :goto_56

    .line 191
    :cond_6c
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_39

    .line 201
    :cond_70
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->lefu:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_169

    const/4 v0, 0x5

    .line 202
    :goto_76
    const/4 v1, 0x0

    invoke-static {v2, v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->trim([III)[I

    move-result-object v1

    .line 203
    const/4 v2, 0x6

    invoke-static {v3, v2, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->trim([III)[I

    move-result-object v0

    .line 204
    const/4 v2, 0x2

    const/4 v3, 0x2

    aget v3, v1, v3

    int-to-float v3, v3

    const v5, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v5

    const/high16 v5, 0x42400000    # 48.0f

    add-float/2addr v3, v5

    const/4 v5, 0x0

    aget v5, v1, v5

    const/4 v6, 0x1

    aget v6, v1, v6

    add-int/2addr v5, v6

    int-to-float v5, v5

    const v6, 0x3bc49ba6    # 0.006f

    mul-float/2addr v5, v6

    add-float/2addr v3, v5

    const/4 v5, 0x3

    aget v5, v1, v5

    const/4 v6, 0x4

    aget v6, v1, v6

    add-int/2addr v5, v6

    int-to-float v5, v5

    const v6, 0x3c449ba6    # 0.012f

    mul-float/2addr v5, v6

    add-float/2addr v3, v5

    float-to-int v3, v3

    aput v3, v1, v2

    .line 205
    const/4 v2, 0x2

    const/4 v3, 0x2

    aget v3, v0, v3

    int-to-float v3, v3

    const v5, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v5

    const/high16 v5, 0x42400000    # 48.0f

    add-float/2addr v3, v5

    const/4 v5, 0x0

    aget v5, v0, v5

    const/4 v6, 0x1

    aget v6, v0, v6

    add-int/2addr v5, v6

    int-to-float v5, v5

    const v6, 0x3bc49ba6    # 0.006f

    mul-float/2addr v5, v6

    add-float/2addr v3, v5

    const/4 v5, 0x3

    aget v5, v0, v5

    const/4 v6, 0x4

    aget v6, v0, v6

    add-int/2addr v5, v6

    int-to-float v5, v5

    const v6, 0x3c449ba6    # 0.012f

    mul-float/2addr v5, v6

    add-float/2addr v3, v5

    float-to-int v3, v3

    aput v3, v0, v2

    .line 207
    mul-int v2, p1, p1

    int-to-float v2, v2

    const v3, 0x461c4000    # 10000.0f

    div-float/2addr v2, v3

    .line 208
    int-to-float v3, v4

    div-float/2addr v3, v2

    float-to-int v3, v3

    .line 209
    const v5, 0x4407af1b

    const v6, 0x40c4dd2f    # 6.152f

    int-to-float v7, p1

    mul-float/2addr v6, v7

    sub-float/2addr v5, v6

    const v6, 0x3e7be76d    # 0.246f

    int-to-float v7, v4

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    const v6, -0x3aaea000    # -3350.0f

    mul-float/2addr v6, v2

    const/4 v7, 0x2

    aget v7, v1, v7

    int-to-float v7, v7

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    const v6, 0x4605c000    # 8560.0f

    mul-float/2addr v6, v2

    const/4 v7, 0x2

    aget v7, v0, v7

    int-to-float v7, v7

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    const v6, -0x38f72000    # -35040.0f

    mul-float/2addr v6, v2

    const/4 v7, 0x0

    aget v7, v1, v7

    const/4 v8, 0x1

    aget v8, v1, v8

    add-int/2addr v7, v8

    int-to-float v7, v7

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    const v6, -0x36b743e0    # -822210.0f

    mul-float/2addr v6, v2

    const/4 v7, 0x3

    aget v7, v1, v7

    const/4 v8, 0x4

    aget v1, v1, v8

    add-int/2addr v1, v7

    int-to-float v1, v1

    div-float v1, v6, v1

    add-float/2addr v1, v5

    const v5, 0x48821b80    # 266460.0f

    mul-float/2addr v5, v2

    const/4 v6, 0x0

    aget v6, v0, v6

    const/4 v7, 0x1

    aget v7, v0, v7

    add-int/2addr v6, v7

    int-to-float v6, v6

    div-float/2addr v5, v6

    add-float/2addr v1, v5

    const v5, 0x49451520    # 807250.0f

    mul-float/2addr v5, v2

    const/4 v6, 0x3

    aget v6, v0, v6

    const/4 v7, 0x4

    aget v0, v0, v7

    add-int/2addr v0, v6

    int-to-float v0, v0

    div-float v0, v5, v0

    add-float/2addr v0, v1

    const v1, 0x43493893

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 212
    const v1, 0x3ee3d70a    # 0.445f

    int-to-float v2, v3

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    .line 213
    const/high16 v1, 0x3e800000    # 0.25f

    int-to-float v2, v4

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    float-to-int v1, v1

    int-to-float v1, v1

    const v2, 0x3f39999a    # 0.725f

    int-to-float v3, v4

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    float-to-int v2, v2

    int-to-float v2, v2

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 214
    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    int-to-double v0, v0

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    div-double/2addr v0, v2

    goto/16 :goto_2c

    .line 201
    :cond_169
    const/4 v0, 0x1

    goto/16 :goto_76

    .line 195
    :array_16c
    .array-data 4
        0x0
        0x1
        0x3
        0x4
    .end array-data
.end method

.method public static time(JI)[B
    .registers 13

    .prologue
    .line 90
    const v0, 0x36ee80

    div-int v1, p2, v0

    .line 91
    const-wide/16 v2, 0x3e8

    div-long v2, p0, v2

    int-to-long v4, p2

    int-to-long v6, v1

    const-wide/32 v8, 0x36ee80

    mul-long/2addr v6, v8

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    add-long/2addr v2, v4

    .line 92
    if-gez v1, :cond_53

    const/16 v0, 0x80

    :goto_18
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    and-int/lit8 v1, v1, 0x7f

    or-int/2addr v0, v1

    .line 93
    const/16 v1, 0x8

    new-array v1, v1, [B

    const/4 v4, 0x0

    const/4 v5, 0x4

    aput-byte v5, v1, v4

    const/4 v4, 0x1

    const/4 v5, 0x6

    aput-byte v5, v1, v4

    const/4 v4, 0x2

    long-to-int v5, v2

    int-to-byte v5, v5

    aput-byte v5, v1, v4

    const/4 v4, 0x3

    const/16 v5, 0x8

    shr-long v6, v2, v5

    long-to-int v5, v6

    int-to-byte v5, v5

    aput-byte v5, v1, v4

    const/4 v4, 0x4

    const/16 v5, 0x10

    shr-long v6, v2, v5

    long-to-int v5, v6

    int-to-byte v5, v5

    aput-byte v5, v1, v4

    const/4 v4, 0x5

    const/16 v5, 0x18

    shr-long/2addr v2, v5

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, v1, v4

    const/4 v2, 0x6

    int-to-byte v0, v0

    aput-byte v0, v1, v2

    const/4 v0, 0x7

    const/4 v2, 0x1

    aput-byte v2, v1, v0

    return-object v1

    .line 92
    :cond_53
    const/4 v0, 0x0

    goto :goto_18
.end method

.method static trim([II)[I
    .registers 3

    .prologue
    .line 144
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->trim([III)[I

    move-result-object v0

    return-object v0
.end method

.method static trim([III)[I
    .registers 15

    .prologue
    const/4 v11, 0x1

    const/4 v10, 0x4

    const/4 v2, 0x0

    const/4 v9, 0x3

    const/4 v8, 0x2

    .line 148
    const/4 v0, 0x5

    if-ne p2, v0, :cond_5e

    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->TRIM_CF577_2:[D

    .line 149
    :goto_a
    const/4 v1, 0x6

    new-array v3, v1, [I

    aget v1, p0, v9

    aget v4, p0, v10

    add-int/2addr v1, v4

    aput v1, v3, v2

    aget v1, p0, v2

    aget v4, p0, v11

    add-int/2addr v1, v4

    aput v1, v3, v11

    aget v1, p0, v11

    aget v4, p0, v8

    add-int/2addr v1, v4

    aget v4, p0, v10

    add-int/2addr v1, v4

    aput v1, v3, v8

    aget v1, p0, v2

    aget v4, p0, v8

    add-int/2addr v1, v4

    aget v4, p0, v9

    add-int/2addr v1, v4

    aput v1, v3, v9

    aget v1, p0, v2

    aget v4, p0, v8

    add-int/2addr v1, v4

    aget v4, p0, v10

    add-int/2addr v1, v4

    aput v1, v3, v10

    const/4 v1, 0x5

    aget v4, p0, v11

    aget v5, p0, v8

    add-int/2addr v4, v5

    aget v5, p0, v9

    add-int/2addr v4, v5

    aput v4, v3, v1

    move v1, v2

    .line 151
    :goto_45
    const/4 v4, 0x6

    if-ge v1, v4, :cond_61

    .line 152
    aget v4, v3, v1

    int-to-float v4, v4

    add-int v5, p1, v1

    aget-wide v6, v0, v5

    double-to-float v5, v6

    mul-float/2addr v4, v5

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    float-to-int v4, v4

    const v5, 0xffff

    and-int/2addr v4, v5

    aput v4, v3, v1

    .line 151
    add-int/lit8 v1, v1, 0x1

    goto :goto_45

    .line 148
    :cond_5e
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->TRIM_CF577:[D

    goto :goto_a

    .line 154
    :cond_61
    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 155
    aget v1, v3, v2

    mul-int/lit8 v1, v1, 0x2

    aget v4, v3, v8

    add-int/2addr v1, v4

    aget v4, v3, v9

    sub-int/2addr v1, v4

    aget v4, v3, v10

    add-int/2addr v1, v4

    const/4 v4, 0x5

    aget v4, v3, v4

    sub-int/2addr v1, v4

    shr-int/lit8 v1, v1, 0x2

    aput v1, v0, v10

    .line 156
    aget v1, v3, v2

    mul-int/lit8 v1, v1, 0x2

    aget v4, v3, v8

    sub-int/2addr v1, v4

    aget v4, v3, v9

    add-int/2addr v1, v4

    aget v4, v3, v10

    sub-int/2addr v1, v4

    const/4 v4, 0x5

    aget v4, v3, v4

    add-int/2addr v1, v4

    shr-int/lit8 v1, v1, 0x2

    aput v1, v0, v9

    .line 157
    aget v1, v3, v11

    mul-int/lit8 v1, v1, 0x2

    aget v4, v3, v8

    sub-int/2addr v1, v4

    aget v4, v3, v9

    add-int/2addr v1, v4

    aget v4, v3, v10

    add-int/2addr v1, v4

    const/4 v4, 0x5

    aget v4, v3, v4

    sub-int/2addr v1, v4

    shr-int/lit8 v1, v1, 0x2

    aput v1, v0, v2

    .line 158
    aget v1, v3, v11

    mul-int/lit8 v1, v1, 0x2

    aget v4, v3, v8

    add-int/2addr v1, v4

    aget v4, v3, v9

    sub-int/2addr v1, v4

    aget v4, v3, v10

    sub-int/2addr v1, v4

    const/4 v4, 0x5

    aget v4, v3, v4

    add-int/2addr v1, v4

    shr-int/lit8 v1, v1, 0x2

    aput v1, v0, v11

    .line 159
    aget v1, v3, v8

    aget v4, v3, v9

    add-int/2addr v1, v4

    aget v4, v3, v11

    sub-int/2addr v1, v4

    aget v2, v3, v2

    sub-int/2addr v1, v2

    shr-int/lit8 v1, v1, 0x1

    aput v1, v0, v8

    .line 160
    return-object v0
.end method

.method static u32([BI)J
    .registers 10

    .prologue
    const-wide/16 v6, 0xff

    .line 124
    aget-byte v0, p0, p1

    int-to-long v0, v0

    and-long/2addr v0, v6

    add-int/lit8 v2, p1, 0x1

    aget-byte v2, p0, v2

    int-to-long v2, v2

    and-long/2addr v2, v6

    const/16 v4, 0x8

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    add-int/lit8 v2, p1, 0x2

    aget-byte v2, p0, v2

    int-to-long v2, v2

    and-long/2addr v2, v6

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    add-int/lit8 v2, p1, 0x3

    aget-byte v2, p0, v2

    int-to-long v2, v2

    and-long/2addr v2, v6

    const/16 v4, 0x18

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0
.end method

.method public static variant([B)I
    .registers 8

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 68
    const/4 v0, -0x1

    move v3, v2

    .line 69
    :goto_4
    if-eqz p0, :cond_18

    add-int/lit8 v4, v3, 0x1

    array-length v5, p0

    if-ge v4, v5, :cond_18

    .line 70
    aget-byte v4, p0, v3

    and-int/lit16 v4, v4, 0xff

    .line 71
    if-eqz v4, :cond_18

    add-int v5, v3, v4

    array-length v6, p0

    add-int/lit8 v6, v6, 0x1

    if-lt v5, v6, :cond_1b

    .line 79
    :cond_18
    if-gez v0, :cond_32

    .line 83
    :goto_1a
    return v2

    .line 74
    :cond_1b
    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0xff

    if-ne v5, v6, :cond_2e

    const/4 v5, 0x2

    if-lt v4, v5, :cond_2e

    .line 75
    add-int v0, v3, v4

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    .line 77
    :cond_2e
    add-int/lit8 v4, v4, 0x1

    add-int/2addr v3, v4

    .line 78
    goto :goto_4

    .line 82
    :cond_32
    shr-int/lit8 v0, v0, 0x3

    and-int/lit8 v0, v0, 0x3

    .line 83
    if-nez v0, :cond_3b

    move v0, v1

    :goto_39
    move v2, v0

    goto :goto_1a

    :cond_3b
    if-ne v0, v1, :cond_3f

    const/4 v0, 0x5

    goto :goto_39

    :cond_3f
    move v0, v2

    goto :goto_39
.end method

.method static vendorOrder([D)[I
    .registers 10

    .prologue
    const/4 v8, 0x5

    .line 165
    new-array v2, v8, [I

    fill-array-data v2, :array_2a

    .line 167
    new-array v0, v8, [I

    .line 168
    const/4 v1, 0x0

    :goto_9
    if-ge v1, v8, :cond_1c

    .line 169
    aget v3, v2, v1

    aget-wide v4, p0, v3

    .line 170
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-nez v3, :cond_1b

    const-wide/16 v6, 0x0

    cmpg-double v3, v4, v6

    if-gtz v3, :cond_1d

    .line 171
    :cond_1b
    const/4 v0, 0x0

    .line 175
    :cond_1c
    return-object v0

    .line 173
    :cond_1d
    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v3, v4

    aput v3, v0, v1

    .line 168
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 165
    :array_2a
    .array-data 4
        0x2
        0x1
        0x0
        0x4
        0x3
    .end array-data
.end method
