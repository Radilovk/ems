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


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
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

    return-void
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

    .line 84
    const-wide/32 v0, 0xf000

    and-long/2addr v0, p0

    shr-long/2addr v0, v7

    const-wide/16 v2, 0xf0

    and-long/2addr v2, p0

    shr-long/2addr v2, v6

    add-long/2addr v0, v2

    long-to-int v0, v0

    .line 85
    const-wide/32 v2, 0xf00000

    and-long/2addr v2, p0

    const/16 v1, 0x14

    shr-long/2addr v2, v1

    long-to-int v1, v2

    .line 86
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

    .line 87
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

    .line 92
    and-int/lit16 v0, p1, 0xff

    and-int/lit16 v1, p1, 0xf00

    shr-int/lit8 v1, v1, 0x8

    .line 93
    xor-int v2, p0, v0

    mul-int/2addr v0, v1

    add-int/2addr v0, v2

    const v1, 0xffff

    and-int/2addr v0, v1

    .line 94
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

    .line 95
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

.method public static keepAlive()[B
    .registers 1

    .prologue
    .line 77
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

    .line 50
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

    .line 50
    const-string v2, "cf577"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "ps577"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "liora"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "webber"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "lefu"

    .line 51
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, ".*\\bcf(5|6)\\d\\d.*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "tm-420"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "bc-ca380"

    .line 52
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "te-750"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "h17-1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "kropsscanner"

    .line 53
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "bs960k"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "body pilot"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "body pro"

    .line 54
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "honor scale"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "dietarius"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "btwlfs"

    .line 55
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "sp8x"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "royyt"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "nj001"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "bio ultra"

    .line 56
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "balance pro"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "smartscale"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "omvi"

    .line 57
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "hyg-p101"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "fitdex"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "yx-b8"

    .line 58
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "oa grip"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "onpoint"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_f6
    const/4 v0, 0x1

    goto/16 :goto_3
.end method

.method public static startMeasure()[B
    .registers 1

    .prologue
    .line 73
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

.method public static time(JI)[B
    .registers 13

    .prologue
    .line 65
    const v0, 0x36ee80

    div-int v1, p2, v0

    .line 66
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

    .line 67
    if-gez v1, :cond_53

    const/16 v0, 0x80

    :goto_18
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    and-int/lit8 v1, v1, 0x7f

    or-int/2addr v0, v1

    .line 68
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

    .line 67
    :cond_53
    const/4 v0, 0x0

    goto :goto_18
.end method

.method static u32([BI)J
    .registers 10

    .prologue
    const-wide/16 v6, 0xff

    .line 99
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
