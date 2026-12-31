.class final Lcom/isaigu/gymapp/bodytech/DwArt;
.super Ljava/lang/Object;
.source "DwArt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/bodytech/DwArt$Strip;,
        Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;,
        Lcom/isaigu/gymapp/bodytech/DwArt$Meter;,
        Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;,
        Lcom/isaigu/gymapp/bodytech/DwArt$Ring;,
        Lcom/isaigu/gymapp/bodytech/DwArt$Body;,
        Lcom/isaigu/gymapp/bodytech/DwArt$Source;,
        Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;,
        Lcom/isaigu/gymapp/bodytech/DwArt$Logo;,
        Lcom/isaigu/gymapp/bodytech/DwArt$Theme;
    }
.end annotation


# static fields
.field static final CYAN:I = -0xff5111

.field static final MAGENTA:I = -0x29e074

.field static final NAVY:I = -0xf4dcb8

.field static final VIOLET:I = -0x83a301

.field private static frameMs:J

.field private static logoBox:Landroid/graphics/RectF;

.field private static logoPaths:[Landroid/graphics/Path;

.field private static logoRoles:[C


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()[Landroid/graphics/Path;
    .registers 1

    .prologue
    .line 40
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt;->logoPaths:[Landroid/graphics/Path;

    return-object v0
.end method

.method static synthetic access$100()Landroid/graphics/RectF;
    .registers 1

    .prologue
    .line 40
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt;->logoBox:Landroid/graphics/RectF;

    return-object v0
.end method

.method static synthetic access$200()[C
    .registers 1

    .prologue
    .line 40
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt;->logoRoles:[C

    return-object v0
.end method

.method static alpha(II)I
    .registers 4

    .prologue
    .line 69
    const v0, 0xffffff

    and-int/2addr v0, p0

    and-int/lit16 v1, p1, 0xff

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v0, v1

    return v0
.end method

.method static frameMs(Landroid/content/Context;)J
    .registers 7

    .prologue
    .line 48
    sget-wide v0, Lcom/isaigu/gymapp/bodytech/DwArt;->frameMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_2f

    .line 49
    const-wide/16 v2, 0x28

    .line 51
    :try_start_a
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 52
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 53
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 54
    invoke-virtual {v0}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result v0

    if-nez v0, :cond_2b

    iget-wide v0, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_22} :catch_32

    const-wide v4, 0xc0000000L

    cmp-long v0, v0, v4

    if-gtz v0, :cond_35

    :cond_2b
    const-wide/16 v0, 0x42

    .line 57
    :goto_2d
    sput-wide v0, Lcom/isaigu/gymapp/bodytech/DwArt;->frameMs:J

    .line 59
    :cond_2f
    sget-wide v0, Lcom/isaigu/gymapp/bodytech/DwArt;->frameMs:J

    return-wide v0

    .line 55
    :catch_32
    move-exception v0

    move-wide v0, v2

    goto :goto_2d

    :cond_35
    move-wide v0, v2

    goto :goto_2d
.end method

.method static declared-synchronized loadLogo(Landroid/content/Context;)Z
    .registers 14

    .prologue
    const/4 v12, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 136
    const-class v4, Lcom/isaigu/gymapp/bodytech/DwArt;

    monitor-enter v4

    :try_start_6
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwArt;->logoPaths:[Landroid/graphics/Path;
    :try_end_8
    .catchall {:try_start_6 .. :try_end_8} :catchall_b8

    if-eqz v0, :cond_d

    move v0, v1

    .line 161
    :goto_b
    monitor-exit v4

    return v0

    .line 138
    :cond_d
    :try_start_d
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v3, "xems/deepwave/logo.txt"

    invoke-virtual {v0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 139
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    const-string v6, "UTF-8"

    invoke-direct {v3, v0, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v5, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 140
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 141
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 142
    const/4 v0, 0x0

    move-object v3, v0

    .line 144
    :cond_2f
    :goto_2f
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_90

    .line 145
    const-string v8, "vb "

    invoke-virtual {v0, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_71

    .line 146
    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v3, "\\s+"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 147
    const/4 v0, 0x0

    aget-object v0, v3, v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    const/4 v0, 0x1

    aget-object v0, v3, v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v9

    .line 148
    new-instance v0, Landroid/graphics/RectF;

    const/4 v10, 0x2

    aget-object v10, v3, v10

    invoke-static {v10}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v10

    add-float/2addr v10, v8

    const/4 v11, 0x3

    aget-object v3, v3, v11

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    add-float/2addr v3, v9

    invoke-direct {v0, v8, v9, v10, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v3, v0

    .line 149
    goto :goto_2f

    :cond_71
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v8

    if-le v8, v12, :cond_2f

    .line 150
    const/4 v8, 0x0

    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 151
    const/4 v8, 0x2

    invoke-virtual {v0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwArt;->parse(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object v0

    invoke-interface {v6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2f

    .line 160
    :catch_8c
    move-exception v0

    move v0, v2

    .line 161
    goto/16 :goto_b

    .line 154
    :cond_90
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V

    .line 155
    if-eqz v3, :cond_9b

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9e

    :cond_9b
    move v0, v2

    goto/16 :goto_b

    .line 156
    :cond_9e
    const/4 v0, 0x0

    new-array v0, v0, [Landroid/graphics/Path;

    invoke-interface {v6, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/graphics/Path;

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt;->logoPaths:[Landroid/graphics/Path;

    .line 157
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwArt;->logoRoles:[C

    .line 158
    sput-object v3, Lcom/isaigu/gymapp/bodytech/DwArt;->logoBox:Landroid/graphics/RectF;
    :try_end_b5
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_b5} :catch_8c
    .catchall {:try_start_d .. :try_end_b5} :catchall_b8

    move v0, v1

    .line 159
    goto/16 :goto_b

    .line 136
    :catchall_b8
    move-exception v0

    monitor-exit v4

    throw v0
.end method

.method static mix(IIF)I
    .registers 12

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 73
    cmpg-float v2, p2, v0

    if-gez v2, :cond_46

    move p2, v0

    .line 74
    :cond_8
    :goto_8
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 v2, p0, 0xff

    ushr-int/lit8 v3, p0, 0x18

    .line 75
    shr-int/lit8 v4, p1, 0x10

    and-int/lit16 v4, v4, 0xff

    shr-int/lit8 v5, p1, 0x8

    and-int/lit16 v5, v5, 0xff

    and-int/lit16 v6, p1, 0xff

    ushr-int/lit8 v7, p1, 0x18

    .line 76
    int-to-float v8, v3

    sub-int v3, v7, v3

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v3, v8

    float-to-int v3, v3

    shl-int/lit8 v3, v3, 0x18

    int-to-float v7, v0

    sub-int v0, v4, v0

    int-to-float v0, v0

    mul-float/2addr v0, p2

    add-float/2addr v0, v7

    float-to-int v0, v0

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr v0, v3

    int-to-float v3, v1

    sub-int v1, v5, v1

    int-to-float v1, v1

    mul-float/2addr v1, p2

    add-float/2addr v1, v3

    float-to-int v1, v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    int-to-float v1, v2

    sub-int v2, v6, v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    float-to-int v1, v1

    or-int/2addr v0, v1

    return v0

    .line 73
    :cond_46
    cmpl-float v0, p2, v1

    if-lez v0, :cond_8

    move p2, v1

    goto :goto_8
.end method

.method static onColor(I)I
    .registers 7

    .prologue
    .line 1750
    const-wide v0, 0x3fd322d0e5604189L    # 0.299

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-double v2, v2

    mul-double/2addr v0, v2

    const-wide v2, 0x3fe2c8b439581062L    # 0.587

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v4

    int-to-double v4, v4

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    const-wide v2, 0x3fbd2f1a9fbe76c9L    # 0.114

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v4

    int-to-double v4, v4

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    const-wide v2, 0x406fe00000000000L    # 255.0

    div-double/2addr v0, v2

    .line 1751
    const-wide v2, 0x3fe3d70a3d70a3d7L    # 0.62

    cmpl-double v0, v0, v2

    if-lez v0, :cond_36

    const v0, -0xf4dcb8

    :goto_35
    return v0

    :cond_36
    const/4 v0, -0x1

    goto :goto_35
.end method

.method static parse(Ljava/lang/String;)Landroid/graphics/Path;
    .registers 12

    .prologue
    .line 167
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 168
    const/4 v1, 0x6

    new-array v9, v1, [F

    .line 169
    const/4 v8, 0x0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v10

    .line 170
    const/16 v7, 0x4d

    .line 171
    :goto_f
    if-ge v8, v10, :cond_e9

    .line 172
    invoke-virtual {p0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 173
    const/16 v2, 0x5a

    if-eq v1, v2, :cond_1d

    const/16 v2, 0x7a

    if-ne v1, v2, :cond_23

    .line 174
    :cond_1d
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 175
    add-int/lit8 v8, v8, 0x1

    .line 176
    goto :goto_f

    .line 178
    :cond_23
    invoke-static {v1}, Ljava/lang/Character;->isLetter(C)Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 180
    add-int/lit8 v8, v8, 0x1

    move v7, v1

    .line 181
    goto :goto_f

    .line 183
    :cond_2d
    const/16 v2, 0x20

    if-eq v1, v2, :cond_3d

    const/16 v2, 0x2c

    if-eq v1, v2, :cond_3d

    const/16 v2, 0xa

    if-eq v1, v2, :cond_3d

    const/16 v2, 0x9

    if-ne v1, v2, :cond_40

    .line 184
    :cond_3d
    add-int/lit8 v8, v8, 0x1

    .line 185
    goto :goto_f

    .line 187
    :cond_40
    const/16 v1, 0x43

    if-ne v7, v1, :cond_5f

    const/4 v1, 0x6

    .line 188
    :goto_45
    const/4 v2, 0x0

    move v4, v2

    :goto_47
    if-ge v4, v1, :cond_a5

    move v2, v8

    .line 189
    :goto_4a
    if-ge v2, v10, :cond_67

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v5, 0x20

    if-eq v3, v5, :cond_5c

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v5, 0x2c

    if-ne v3, v5, :cond_67

    :cond_5c
    add-int/lit8 v2, v2, 0x1

    goto :goto_4a

    .line 187
    :cond_5f
    const/16 v1, 0x51

    if-ne v7, v1, :cond_65

    const/4 v1, 0x4

    goto :goto_45

    :cond_65
    const/4 v1, 0x2

    goto :goto_45

    .line 191
    :cond_67
    if-ge v2, v10, :cond_ea

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v5, 0x2d

    if-eq v3, v5, :cond_79

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v5, 0x2b

    if-ne v3, v5, :cond_ea

    :cond_79
    add-int/lit8 v3, v2, 0x1

    .line 192
    :goto_7b
    if-ge v3, v10, :cond_92

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isDigit(C)Z

    move-result v5

    if-nez v5, :cond_8f

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x2e

    if-ne v5, v6, :cond_92

    :cond_8f
    add-int/lit8 v3, v3, 0x1

    goto :goto_7b

    .line 193
    :cond_92
    if-le v3, v2, :cond_a3

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    :goto_9c
    aput v2, v9, v4

    .line 188
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    move v8, v3

    goto :goto_47

    .line 193
    :cond_a3
    const/4 v2, 0x0

    goto :goto_9c

    .line 196
    :cond_a5
    sparse-switch v7, :sswitch_data_ec

    .line 208
    const/4 v1, 0x0

    aget v1, v9, v1

    const/4 v2, 0x1

    aget v2, v9, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    move v1, v7

    :goto_b2
    move v7, v1

    .line 211
    goto/16 :goto_f

    .line 198
    :sswitch_b5
    const/4 v1, 0x0

    aget v1, v9, v1

    const/4 v2, 0x1

    aget v2, v9, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 199
    const/16 v1, 0x4c

    .line 200
    goto :goto_b2

    .line 202
    :sswitch_c1
    const/4 v1, 0x0

    aget v1, v9, v1

    const/4 v2, 0x1

    aget v2, v9, v2

    const/4 v3, 0x2

    aget v3, v9, v3

    const/4 v4, 0x3

    aget v4, v9, v4

    const/4 v5, 0x4

    aget v5, v9, v5

    const/4 v6, 0x5

    aget v6, v9, v6

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move v1, v7

    .line 203
    goto :goto_b2

    .line 205
    :sswitch_d8
    const/4 v1, 0x0

    aget v1, v9, v1

    const/4 v2, 0x1

    aget v2, v9, v2

    const/4 v3, 0x2

    aget v3, v9, v3

    const/4 v4, 0x3

    aget v4, v9, v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    move v1, v7

    .line 206
    goto :goto_b2

    .line 212
    :cond_e9
    return-object v0

    :cond_ea
    move v3, v2

    goto :goto_7b

    .line 196
    :sswitch_data_ec
    .sparse-switch
        0x43 -> :sswitch_c1
        0x4d -> :sswitch_b5
        0x51 -> :sswitch_d8
    .end sparse-switch
.end method
