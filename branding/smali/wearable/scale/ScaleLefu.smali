.class public final Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;
.super Ljava/lang/Object;
.source "ScaleLefu.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Reader;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Auth;
    }
.end annotation


# static fields
.field static final B64:Ljava/lang/String; = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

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

    .line 340
    new-array v0, v1, [D

    fill-array-data v0, :array_36

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->TRIM_CF577:[D

    .line 343
    new-array v0, v1, [D

    fill-array-data v0, :array_6a

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->TRIM_CF577_2:[D

    return-void

    .line 340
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

    .line 343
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

.method static b64([B)Ljava/lang/String;
    .registers 9

    .prologue
    const/16 v3, 0x3d

    const/4 v1, 0x0

    .line 302
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move v0, v1

    .line 303
    :goto_9
    array-length v2, p0

    if-ge v0, v2, :cond_74

    .line 304
    aget-byte v2, p0, v0

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v5, v2, 0x10

    add-int/lit8 v2, v0, 0x1

    array-length v6, p0

    if-ge v2, v6, :cond_6c

    add-int/lit8 v2, v0, 0x1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    :goto_1f
    or-int/2addr v5, v2

    .line 305
    add-int/lit8 v2, v0, 0x2

    array-length v6, p0

    if-ge v2, v6, :cond_6e

    add-int/lit8 v2, v0, 0x2

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    :goto_2b
    or-int/2addr v5, v2

    .line 306
    const-string v2, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

    shr-int/lit8 v6, v5, 0x12

    and-int/lit8 v6, v6, 0x3f

    invoke-virtual {v2, v6}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

    shr-int/lit8 v7, v5, 0xc

    and-int/lit8 v7, v7, 0x3f

    invoke-virtual {v6, v7}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 307
    add-int/lit8 v2, v0, 0x1

    array-length v6, p0

    if-ge v2, v6, :cond_70

    const-string v2, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

    shr-int/lit8 v6, v5, 0x6

    and-int/lit8 v6, v6, 0x3f

    invoke-virtual {v2, v6}, Ljava/lang/String;->charAt(I)C

    move-result v2

    :goto_56
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 308
    add-int/lit8 v2, v0, 0x2

    array-length v6, p0

    if-ge v2, v6, :cond_72

    const-string v2, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

    and-int/lit8 v5, v5, 0x3f

    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v2

    :goto_66
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 303
    add-int/lit8 v0, v0, 0x3

    goto :goto_9

    :cond_6c
    move v2, v1

    .line 304
    goto :goto_1f

    :cond_6e
    move v2, v1

    .line 305
    goto :goto_2b

    :cond_70
    move v2, v3

    .line 307
    goto :goto_56

    :cond_72
    move v2, v3

    .line 308
    goto :goto_66

    .line 310
    :cond_74
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static bytesOf(Ljava/lang/String;)[B
    .registers 5

    .prologue
    .line 291
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v1, v0, [B

    .line 292
    const/4 v0, 0x0

    :goto_9
    array-length v2, v1

    if-ge v0, v2, :cond_22

    .line 293
    mul-int/lit8 v2, v0, 0x2

    mul-int/lit8 v3, v0, 0x2

    add-int/lit8 v3, v3, 0x2

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    .line 292
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 295
    :cond_22
    return-object v1
.end method

.method public static decode(J)I
    .registers 10

    .prologue
    const/16 v7, 0x8

    const/4 v6, 0x4

    .line 114
    const-wide/32 v0, 0xf000

    and-long/2addr v0, p0

    shr-long/2addr v0, v7

    const-wide/16 v2, 0xf0

    and-long/2addr v2, p0

    shr-long/2addr v2, v6

    add-long/2addr v0, v2

    long-to-int v0, v0

    .line 115
    const-wide/32 v2, 0xf00000

    and-long/2addr v2, p0

    const/16 v1, 0x14

    shr-long/2addr v2, v1

    long-to-int v1, v2

    .line 116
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

    .line 117
    mul-int/2addr v1, v0

    sub-int v1, v2, v1

    xor-int/2addr v0, v1

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0
.end method

.method static decrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .prologue
    .line 246
    :try_start_0
    new-instance v0, Ljava/lang/String;

    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->bytesOf(Ljava/lang/String;)[B

    move-result-object v1

    const-string v2, "US-ASCII"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->unb64(Ljava/lang/String;)[B

    move-result-object v1

    .line 247
    const-string v0, "AES/CBC/PKCS5Padding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v2

    .line 248
    const/4 v0, 0x2

    new-instance v3, Ljavax/crypto/spec/SecretKeySpec;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->bytesOf(Ljava/lang/String;)[B

    move-result-object v4

    const-string v5, "AES"

    invoke-direct {v3, v4, v5}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance v4, Ljavax/crypto/spec/IvParameterSpec;

    const-string v5, "2222222222222222"

    const-string v6, "US-ASCII"

    .line 249
    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    invoke-direct {v4, v5}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 248
    invoke-virtual {v2, v0, v3, v4}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 250
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3c} :catch_3d

    .line 252
    :goto_3c
    return-object v0

    .line 251
    :catch_3d
    move-exception v0

    .line 252
    const/4 v0, 0x0

    goto :goto_3c
.end method

.method static encode(II)J
    .registers 9

    .prologue
    const v6, 0xf000

    .line 122
    and-int/lit16 v0, p1, 0xff

    and-int/lit16 v1, p1, 0xf00

    shr-int/lit8 v1, v1, 0x8

    .line 123
    xor-int v2, p0, v0

    mul-int/2addr v0, v1

    add-int/2addr v0, v2

    const v1, 0xffff

    and-int/2addr v0, v1

    .line 124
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

    .line 125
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

.method static encrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .prologue
    .line 234
    :try_start_0
    const-string v0, "AES/CBC/PKCS5Padding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 235
    const/4 v1, 0x1

    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->bytesOf(Ljava/lang/String;)[B

    move-result-object v3

    const-string v4, "AES"

    invoke-direct {v2, v3, v4}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance v3, Ljavax/crypto/spec/IvParameterSpec;

    const-string v4, "2222222222222222"

    const-string v5, "US-ASCII"

    .line 236
    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-direct {v3, v4}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 235
    invoke-virtual {v0, v1, v2, v3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 237
    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->b64([B)Ljava/lang/String;

    move-result-object v0

    const-string v1, "US-ASCII"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 238
    const/4 v1, 0x0

    array-length v2, v0

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->hexOf([BII)Ljava/lang/String;
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3b} :catch_3d

    move-result-object v0

    .line 240
    :goto_3c
    return-object v0

    .line 239
    :catch_3d
    move-exception v0

    .line 240
    const/4 v0, 0x0

    goto :goto_3c
.end method

.method public static fatPct(Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;I)D
    .registers 8

    .prologue
    .line 423
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->tbw(Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;I)D

    move-result-wide v0

    .line 424
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 425
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 428
    :goto_c
    return-wide v0

    .line 427
    :cond_d
    const-wide v2, 0x3fe774bc6a7ef9dbL    # 0.733

    div-double/2addr v0, v2

    const-wide v2, 0x3fef0a3d70a3d70aL    # 0.97

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->weightKg:D

    mul-double/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    .line 428
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->weightKg:D

    sub-double v0, v4, v0

    mul-double/2addr v0, v2

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->weightKg:D

    div-double/2addr v0, v2

    goto :goto_c
.end method

.method public static guestId()[B
    .registers 1

    .prologue
    .line 94
    const/16 v0, 0x42

    new-array v0, v0, [B

    return-object v0
.end method

.method static hexOf([BII)Ljava/lang/String;
    .registers 7

    .prologue
    const/16 v3, 0x10

    .line 283
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 284
    :goto_7
    if-ge p1, p2, :cond_25

    .line 285
    aget-byte v1, p0, p1

    shr-int/lit8 v1, v1, 0x4

    and-int/lit8 v1, v1, 0xf

    invoke-static {v1, v3}, Ljava/lang/Character;->forDigit(II)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-byte v2, p0, p1

    and-int/lit8 v2, v2, 0xf

    invoke-static {v2, v3}, Ljava/lang/Character;->forDigit(II)C

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 284
    add-int/lit8 p1, p1, 0x1

    goto :goto_7

    .line 287
    :cond_25
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static keepAlive()[B
    .registers 1

    .prologue
    .line 107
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

.method static key(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 224
    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    const-string v1, ":"

    const-string v2, ""

    .line 225
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 226
    const/4 v1, 0x0

    array-length v2, v0

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->hexOf([BII)Ljava/lang/String;
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_23} :catch_25

    move-result-object v0

    .line 228
    :goto_24
    return-object v0

    .line 227
    :catch_25
    move-exception v0

    .line 228
    const-string v0, ""

    goto :goto_24
.end method

.method static lastMfr([B)I
    .registers 6

    .prologue
    .line 142
    const/4 v0, -0x1

    .line 143
    const/4 v1, 0x0

    :goto_2
    if-eqz p0, :cond_16

    add-int/lit8 v2, v1, 0x1

    array-length v3, p0

    if-ge v2, v3, :cond_16

    .line 144
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    .line 145
    if-eqz v2, :cond_16

    add-int v3, v1, v2

    array-length v4, p0

    add-int/lit8 v4, v4, 0x1

    if-lt v3, v4, :cond_17

    .line 153
    :cond_16
    return v0

    .line 148
    :cond_17
    add-int/lit8 v3, v1, 0x1

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0xff

    if-ne v3, v4, :cond_2a

    const/4 v3, 0x2

    if-lt v2, v3, :cond_2a

    .line 149
    add-int v0, v1, v2

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    .line 151
    :cond_2a
    add-int/lit8 v2, v2, 0x1

    add-int/2addr v1, v2

    .line 152
    goto :goto_2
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

.method public static needsAuth([B)I
    .registers 2

    .prologue
    .line 137
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->lastMfr([B)I

    move-result v0

    .line 138
    if-gez v0, :cond_8

    const/4 v0, -0x1

    :goto_7
    return v0

    :cond_8
    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_7

    :cond_e
    const/4 v0, 0x0

    goto :goto_7
.end method

.method static packets(Ljava/lang/String;I)Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List",
            "<[B>;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 258
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 259
    if-eqz p0, :cond_e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_10

    :cond_e
    move-object v0, v3

    .line 279
    :goto_f
    return-object v0

    .line 262
    :cond_10
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->bytesOf(Ljava/lang/String;)[B

    move-result-object v5

    .line 263
    array-length v0, v5

    add-int/lit8 v0, v0, 0xe

    div-int/lit8 v6, v0, 0xf

    move v4, v1

    .line 264
    :goto_1a
    if-ge v4, v6, :cond_5a

    .line 265
    mul-int/lit8 v0, v4, 0xf

    const/16 v2, 0xf

    array-length v7, v5

    sub-int/2addr v7, v0

    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 266
    add-int/lit8 v7, v2, 0x4

    add-int/lit8 v7, v7, 0x1

    new-array v7, v7, [B

    .line 267
    int-to-byte v8, p1

    aput-byte v8, v7, v1

    .line 268
    const/4 v8, 0x1

    int-to-byte v9, v6

    aput-byte v9, v7, v8

    .line 269
    const/4 v8, 0x2

    int-to-byte v9, v4

    aput-byte v9, v7, v8

    .line 270
    const/4 v8, 0x3

    array-length v9, v5

    int-to-byte v9, v9

    aput-byte v9, v7, v8

    .line 271
    const/4 v8, 0x4

    invoke-static {v5, v0, v7, v8, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move v0, v1

    move v2, v1

    .line 273
    :goto_42
    array-length v8, v7

    add-int/lit8 v8, v8, -0x1

    if-ge v0, v8, :cond_4e

    .line 274
    aget-byte v8, v7, v0

    xor-int/2addr v2, v8

    int-to-byte v2, v2

    .line 273
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 276
    :cond_4e
    array-length v0, v7

    add-int/lit8 v0, v0, -0x1

    aput-byte v2, v7, v0

    .line 277
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 264
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_1a

    :cond_5a
    move-object v0, v3

    .line 279
    goto :goto_f
.end method

.method public static startMeasure()[B
    .registers 1

    .prologue
    .line 103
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
    .line 390
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->z20:[D

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->vendorOrder([D)[I

    move-result-object v2

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->z100:[D

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->vendorOrder([D)[I

    move-result-object v3

    .line 391
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->weightKg:D

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    mul-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v4, v0

    .line 392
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

    .line 393
    :cond_2a
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 418
    :goto_2c
    return-wide v0

    .line 395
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

    .line 396
    const/4 v0, 0x2

    aget v0, v7, v0

    const/16 v8, 0x32

    if-lt v0, v8, :cond_4b

    const/4 v0, 0x2

    aget v0, v7, v0

    const/16 v8, 0x3e8

    if-le v0, v8, :cond_4e

    .line 397
    :cond_4b
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    goto :goto_2c

    .line 399
    :cond_4e
    const/4 v0, 0x4

    new-array v8, v0, [I

    fill-array-data v8, :array_16c

    array-length v9, v8

    const/4 v0, 0x0

    :goto_56
    if-ge v0, v9, :cond_6c

    aget v10, v8, v0

    .line 400
    aget v11, v7, v10

    const/16 v12, 0x3e8

    if-lt v11, v12, :cond_66

    aget v10, v7, v10

    const/16 v11, 0x1b58

    if-le v10, v11, :cond_69

    .line 401
    :cond_66
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    goto :goto_2c

    .line 399
    :cond_69
    add-int/lit8 v0, v0, 0x1

    goto :goto_56

    .line 395
    :cond_6c
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_39

    .line 405
    :cond_70
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->lefu:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_169

    const/4 v0, 0x5

    .line 406
    :goto_76
    const/4 v1, 0x0

    invoke-static {v2, v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->trim([III)[I

    move-result-object v1

    .line 407
    const/4 v2, 0x6

    invoke-static {v3, v2, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->trim([III)[I

    move-result-object v0

    .line 408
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

    .line 409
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

    .line 411
    mul-int v2, p1, p1

    int-to-float v2, v2

    const v3, 0x461c4000    # 10000.0f

    div-float/2addr v2, v3

    .line 412
    int-to-float v3, v4

    div-float/2addr v3, v2

    float-to-int v3, v3

    .line 413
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

    .line 416
    const v1, 0x3ee3d70a    # 0.445f

    int-to-float v2, v3

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    .line 417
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

    .line 418
    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    int-to-double v0, v0

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    div-double/2addr v0, v2

    goto/16 :goto_2c

    .line 405
    :cond_169
    const/4 v0, 0x1

    goto/16 :goto_76

    .line 399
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
    .line 80
    const v0, 0x36ee80

    div-int v1, p2, v0

    .line 81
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

    .line 82
    if-gez v1, :cond_53

    const/16 v0, 0x80

    :goto_18
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    and-int/lit8 v1, v1, 0x7f

    or-int/2addr v0, v1

    .line 83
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

    .line 82
    :cond_53
    const/4 v0, 0x0

    goto :goto_18
.end method

.method public static token()Ljava/lang/String;
    .registers 3

    .prologue
    .line 219
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0xf

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static trim([II)[I
    .registers 3

    .prologue
    .line 348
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

    .line 352
    const/4 v0, 0x5

    if-ne p2, v0, :cond_5e

    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->TRIM_CF577_2:[D

    .line 353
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

    .line 355
    :goto_45
    const/4 v4, 0x6

    if-ge v1, v4, :cond_61

    .line 356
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

    .line 355
    add-int/lit8 v1, v1, 0x1

    goto :goto_45

    .line 352
    :cond_5e
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->TRIM_CF577:[D

    goto :goto_a

    .line 358
    :cond_61
    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 359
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

    .line 360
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

    .line 361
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

    .line 362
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

    .line 363
    aget v1, v3, v8

    aget v4, v3, v9

    add-int/2addr v1, v4

    aget v4, v3, v11

    sub-int/2addr v1, v4

    aget v2, v3, v2

    sub-int/2addr v1, v2

    shr-int/lit8 v1, v1, 0x1

    aput v1, v0, v8

    .line 364
    return-object v0
.end method

.method static u32([BI)J
    .registers 10

    .prologue
    const-wide/16 v6, 0xff

    .line 129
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

.method static unb64(Ljava/lang/String;)[B
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 314
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move v0, v1

    move v2, v1

    move v3, v1

    .line 316
    :goto_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_33

    .line 317
    const-string v1, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 318
    if-gez v1, :cond_20

    move v1, v2

    .line 316
    :cond_1c
    :goto_1c
    add-int/lit8 v0, v0, 0x1

    move v2, v1

    goto :goto_9

    .line 321
    :cond_20
    shl-int/lit8 v3, v3, 0x6

    or-int/2addr v3, v1

    .line 322
    add-int/lit8 v1, v2, 0x6

    .line 323
    const/16 v2, 0x8

    if-lt v1, v2, :cond_1c

    .line 324
    add-int/lit8 v1, v1, -0x8

    .line 325
    shr-int v2, v3, v1

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v4, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_1c

    .line 328
    :cond_33
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method public static userEnd()[B
    .registers 1

    .prologue
    .line 99
    const/4 v0, 0x3

    new-array v0, v0, [B

    fill-array-data v0, :array_8

    return-object v0

    nop

    :array_8
    .array-data 1
        0x5t
        0x1t
        0x7t
    .end array-data
.end method

.method public static userStart()[B
    .registers 1

    .prologue
    .line 89
    const/4 v0, 0x5

    new-array v0, v0, [B

    fill-array-data v0, :array_8

    return-object v0

    nop

    :array_8
    .array-data 1
        0x5t
        0x3t
        0x6t
        0x40t
        0x0t
    .end array-data
.end method

.method public static variant([B)I
    .registers 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 68
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->lastMfr([B)I

    move-result v2

    .line 69
    if-gez v2, :cond_9

    .line 73
    :goto_8
    return v1

    .line 72
    :cond_9
    shr-int/lit8 v2, v2, 0x3

    and-int/lit8 v2, v2, 0x3

    .line 73
    if-nez v2, :cond_11

    :goto_f
    move v1, v0

    goto :goto_8

    :cond_11
    if-ne v2, v0, :cond_15

    const/4 v0, 0x5

    goto :goto_f

    :cond_15
    move v0, v1

    goto :goto_f
.end method

.method static vendorOrder([D)[I
    .registers 10

    .prologue
    const/4 v8, 0x5

    .line 369
    new-array v2, v8, [I

    fill-array-data v2, :array_2a

    .line 371
    new-array v0, v8, [I

    .line 372
    const/4 v1, 0x0

    :goto_9
    if-ge v1, v8, :cond_1c

    .line 373
    aget v3, v2, v1

    aget-wide v4, p0, v3

    .line 374
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-nez v3, :cond_1b

    const-wide/16 v6, 0x0

    cmpg-double v3, v4, v6

    if-gtz v3, :cond_1d

    .line 375
    :cond_1b
    const/4 v0, 0x0

    .line 379
    :cond_1c
    return-object v0

    .line 377
    :cond_1d
    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v3, v4

    aput v3, v0, v1

    .line 372
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 369
    :array_2a
    .array-data 4
        0x2
        0x1
        0x0
        0x4
        0x3
    .end array-data
.end method
