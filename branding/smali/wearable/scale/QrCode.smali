.class public final Lcom/isaigu/gymapp/wearable/scale/QrCode;
.super Ljava/lang/Object;
.source "QrCode.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;
    }
.end annotation


# static fields
.field static final BLOCKS:[I

.field static final ECC_PER_BLOCK:[I

.field static final FORMAT_M:I = 0x0

.field static final MAX_VER:I = 0xa


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/16 v1, 0xb

    .line 13
    new-array v0, v1, [I

    fill-array-data v0, :array_12

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/QrCode;->ECC_PER_BLOCK:[I

    .line 14
    new-array v0, v1, [I

    fill-array-data v0, :array_2c

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/QrCode;->BLOCKS:[I

    return-void

    .line 13
    nop

    :array_12
    .array-data 4
        -0x1
        0xa
        0x10
        0x1a
        0x12
        0x18
        0x10
        0x12
        0x16
        0x16
        0x1a
    .end array-data

    .line 14
    :array_2c
    .array-data 4
        -0x1
        0x1
        0x1
        0x1
        0x2
        0x2
        0x4
        0x4
        0x4
        0x5
        0x5
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static dataCodewords(I)I
    .registers 4

    .prologue
    .line 74
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/QrCode;->rawModules(I)I

    move-result v0

    div-int/lit8 v0, v0, 0x8

    sget-object v1, Lcom/isaigu/gymapp/wearable/scale/QrCode;->ECC_PER_BLOCK:[I

    aget v1, v1, p0

    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/QrCode;->BLOCKS:[I

    aget v2, v2, p0

    mul-int/2addr v1, v2

    sub-int/2addr v0, v1

    return v0
.end method

.method static divisor(I)[B
    .registers 8

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 106
    new-array v4, p0, [B

    .line 107
    add-int/lit8 v2, p0, -0x1

    aput-byte v0, v4, v2

    move v2, v1

    move v3, v0

    .line 109
    :goto_a
    if-ge v2, p0, :cond_34

    move v0, v1

    .line 110
    :goto_d
    if-ge v0, p0, :cond_2b

    .line 111
    aget-byte v5, v4, v0

    and-int/lit16 v5, v5, 0xff

    invoke-static {v5, v3}, Lcom/isaigu/gymapp/wearable/scale/QrCode;->mul(II)I

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, v4, v0

    .line 112
    add-int/lit8 v5, v0, 0x1

    if-ge v5, p0, :cond_28

    .line 113
    aget-byte v5, v4, v0

    add-int/lit8 v6, v0, 0x1

    aget-byte v6, v4, v6

    xor-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v4, v0

    .line 110
    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    .line 116
    :cond_2b
    const/4 v0, 0x2

    invoke-static {v3, v0}, Lcom/isaigu/gymapp/wearable/scale/QrCode;->mul(II)I

    move-result v3

    .line 109
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_a

    .line 118
    :cond_34
    return-object v4
.end method

.method public static encode(Ljava/lang/String;)[[Z
    .registers 12

    .prologue
    const/4 v4, 0x1

    const/4 v10, 0x4

    const/16 v9, 0xa

    const/16 v1, 0x8

    const/4 v2, 0x0

    .line 20
    :try_start_7
    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    :try_end_c
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_7 .. :try_end_c} :catch_25

    move-result-object v5

    move v3, v4

    .line 25
    :goto_e
    if-gt v3, v9, :cond_21

    .line 26
    if-ge v3, v9, :cond_28

    move v0, v1

    :goto_13
    add-int/lit8 v0, v0, 0x4

    array-length v6, v5

    mul-int/lit8 v6, v6, 0x8

    add-int/2addr v0, v6

    .line 27
    invoke-static {v3}, Lcom/isaigu/gymapp/wearable/scale/QrCode;->dataCodewords(I)I

    move-result v6

    mul-int/lit8 v6, v6, 0x8

    if-gt v0, v6, :cond_2b

    .line 31
    :cond_21
    if-le v3, v9, :cond_2f

    .line 32
    const/4 v0, 0x0

    .line 50
    :goto_24
    return-object v0

    .line 21
    :catch_25
    move-exception v0

    .line 22
    const/4 v0, 0x0

    goto :goto_24

    .line 26
    :cond_28
    const/16 v0, 0x10

    goto :goto_13

    .line 25
    :cond_2b
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_e

    .line 35
    :cond_2f
    invoke-static {v3}, Lcom/isaigu/gymapp/wearable/scale/QrCode;->dataCodewords(I)I

    move-result v6

    .line 36
    new-array v7, v6, [B

    .line 37
    new-array v4, v4, [I

    aput v2, v4, v2

    .line 38
    invoke-static {v7, v4, v10, v10}, Lcom/isaigu/gymapp/wearable/scale/QrCode;->put([B[III)V

    .line 39
    array-length v8, v5

    if-ge v3, v9, :cond_51

    move v0, v1

    :goto_40
    invoke-static {v7, v4, v8, v0}, Lcom/isaigu/gymapp/wearable/scale/QrCode;->put([B[III)V

    .line 40
    array-length v8, v5

    move v0, v2

    :goto_45
    if-ge v0, v8, :cond_54

    aget-byte v9, v5, v0

    .line 41
    and-int/lit16 v9, v9, 0xff

    invoke-static {v7, v4, v9, v1}, Lcom/isaigu/gymapp/wearable/scale/QrCode;->put([B[III)V

    .line 40
    add-int/lit8 v0, v0, 0x1

    goto :goto_45

    .line 39
    :cond_51
    const/16 v0, 0x10

    goto :goto_40

    .line 43
    :cond_54
    mul-int/lit8 v0, v6, 0x8

    aget v5, v4, v2

    sub-int/2addr v0, v5

    invoke-static {v10, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v7, v4, v2, v0}, Lcom/isaigu/gymapp/wearable/scale/QrCode;->put([B[III)V

    .line 44
    aget v0, v4, v2

    rem-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_6f

    .line 45
    aget v0, v4, v2

    rem-int/lit8 v0, v0, 0x8

    rsub-int/lit8 v0, v0, 0x8

    invoke-static {v7, v4, v2, v0}, Lcom/isaigu/gymapp/wearable/scale/QrCode;->put([B[III)V

    .line 47
    :cond_6f
    const/16 v0, 0xec

    :goto_71
    aget v5, v4, v2

    mul-int/lit8 v8, v6, 0x8

    if-ge v5, v8, :cond_7d

    .line 48
    invoke-static {v7, v4, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/QrCode;->put([B[III)V

    .line 47
    xor-int/lit16 v0, v0, 0xfd

    goto :goto_71

    .line 50
    :cond_7d
    new-instance v0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;

    invoke-direct {v0, v3}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;-><init>(I)V

    invoke-static {v3, v7}, Lcom/isaigu/gymapp/wearable/scale/QrCode;->interleave(I[B)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->build([B)[[Z

    move-result-object v0

    goto :goto_24
.end method

.method static interleave(I[B)[B
    .registers 16

    .prologue
    const/4 v1, 0x0

    .line 78
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/QrCode;->BLOCKS:[I

    aget v5, v0, p0

    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/QrCode;->ECC_PER_BLOCK:[I

    aget v6, v0, p0

    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/QrCode;->rawModules(I)I

    move-result v0

    div-int/lit8 v4, v0, 0x8

    .line 79
    rem-int v0, v4, v5

    sub-int v7, v5, v0

    div-int v8, v4, v5

    .line 80
    invoke-static {v6}, Lcom/isaigu/gymapp/wearable/scale/QrCode;->divisor(I)[B

    move-result-object v9

    .line 81
    new-array v10, v5, [[B

    move v2, v1

    move v3, v1

    .line 82
    :goto_1d
    if-ge v3, v5, :cond_45

    .line 83
    sub-int v11, v8, v6

    if-ge v3, v7, :cond_43

    move v0, v1

    :goto_24
    add-int/2addr v11, v0

    .line 84
    new-array v12, v11, [B

    .line 85
    invoke-static {p1, v2, v12, v1, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 86
    add-int v0, v2, v11

    .line 87
    invoke-static {v12, v9}, Lcom/isaigu/gymapp/wearable/scale/QrCode;->remainder([B[B)[B

    move-result-object v2

    .line 88
    add-int/lit8 v13, v8, 0x1

    new-array v13, v13, [B

    .line 89
    invoke-static {v12, v1, v13, v1, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 90
    add-int/lit8 v11, v8, 0x1

    sub-int/2addr v11, v6

    invoke-static {v2, v1, v13, v11, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 91
    aput-object v13, v10, v3

    .line 82
    add-int/lit8 v3, v3, 0x1

    move v2, v0

    goto :goto_1d

    .line 83
    :cond_43
    const/4 v0, 0x1

    goto :goto_24

    .line 93
    :cond_45
    new-array v9, v4, [B

    move v4, v1

    move v0, v1

    .line 95
    :goto_49
    add-int/lit8 v2, v8, 0x1

    if-ge v4, v2, :cond_67

    move v3, v1

    .line 96
    :goto_4e
    if-ge v3, v5, :cond_63

    .line 97
    sub-int v2, v8, v6

    if-ne v4, v2, :cond_56

    if-lt v3, v7, :cond_5f

    .line 98
    :cond_56
    add-int/lit8 v2, v0, 0x1

    aget-object v11, v10, v3

    aget-byte v11, v11, v4

    aput-byte v11, v9, v0

    move v0, v2

    .line 96
    :cond_5f
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_4e

    .line 95
    :cond_63
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_49

    .line 102
    :cond_67
    return-object v9
.end method

.method static mul(II)I
    .registers 5

    .prologue
    .line 135
    const/4 v1, 0x0

    .line 136
    const/4 v0, 0x7

    :goto_2
    if-ltz v0, :cond_14

    .line 137
    shl-int/lit8 v2, v1, 0x1

    ushr-int/lit8 v1, v1, 0x7

    mul-int/lit16 v1, v1, 0x11d

    xor-int/2addr v1, v2

    .line 138
    ushr-int v2, p1, v0

    and-int/lit8 v2, v2, 0x1

    mul-int/2addr v2, p0

    xor-int/2addr v1, v2

    .line 136
    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    .line 140
    :cond_14
    return v1
.end method

.method static put([B[III)V
    .registers 10

    .prologue
    const/4 v5, 0x0

    .line 54
    add-int/lit8 v0, p3, -0x1

    :goto_3
    if-ltz v0, :cond_26

    .line 55
    ushr-int v1, p2, v0

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_1d

    .line 56
    aget v1, p1, v5

    ushr-int/lit8 v1, v1, 0x3

    aget-byte v2, p0, v1

    const/16 v3, 0x80

    aget v4, p1, v5

    and-int/lit8 v4, v4, 0x7

    ushr-int/2addr v3, v4

    int-to-byte v3, v3

    or-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, p0, v1

    .line 54
    :cond_1d
    add-int/lit8 v0, v0, -0x1

    aget v1, p1, v5

    add-int/lit8 v1, v1, 0x1

    aput v1, p1, v5

    goto :goto_3

    .line 59
    :cond_26
    return-void
.end method

.method static rawModules(I)I
    .registers 4

    .prologue
    .line 62
    mul-int/lit8 v0, p0, 0x10

    add-int/lit16 v0, v0, 0x80

    mul-int/2addr v0, p0

    add-int/lit8 v0, v0, 0x40

    .line 63
    const/4 v1, 0x2

    if-lt p0, v1, :cond_1b

    .line 64
    div-int/lit8 v1, p0, 0x7

    add-int/lit8 v1, v1, 0x2

    .line 65
    mul-int/lit8 v2, v1, 0x19

    add-int/lit8 v2, v2, -0xa

    mul-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x37

    sub-int/2addr v0, v1

    .line 66
    const/4 v1, 0x7

    if-lt p0, v1, :cond_1b

    .line 67
    add-int/lit8 v0, v0, -0x24

    .line 70
    :cond_1b
    return v0
.end method

.method static remainder([B[B)[B
    .registers 10

    .prologue
    const/4 v1, 0x0

    .line 122
    array-length v0, p1

    new-array v3, v0, [B

    .line 123
    array-length v4, p0

    move v2, v1

    :goto_6
    if-ge v2, v4, :cond_35

    aget-byte v0, p0, v2

    .line 124
    aget-byte v5, v3, v1

    xor-int/2addr v0, v5

    and-int/lit16 v5, v0, 0xff

    .line 125
    const/4 v0, 0x1

    array-length v6, v3

    add-int/lit8 v6, v6, -0x1

    invoke-static {v3, v0, v3, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 126
    array-length v0, v3

    add-int/lit8 v0, v0, -0x1

    aput-byte v1, v3, v0

    move v0, v1

    .line 127
    :goto_1c
    array-length v6, v3

    if-ge v0, v6, :cond_31

    .line 128
    aget-byte v6, v3, v0

    aget-byte v7, p1, v0

    and-int/lit16 v7, v7, 0xff

    invoke-static {v7, v5}, Lcom/isaigu/gymapp/wearable/scale/QrCode;->mul(II)I

    move-result v7

    int-to-byte v7, v7

    xor-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, v3, v0

    .line 127
    add-int/lit8 v0, v0, 0x1

    goto :goto_1c

    .line 123
    :cond_31
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_6

    .line 131
    :cond_35
    return-object v3
.end method
