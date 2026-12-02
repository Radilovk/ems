.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;
.super Ljava/lang/Object;
.source "BluetensMaps.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;
    }
.end annotation


# static fields
.field static final MAGIC:I = 0x58424d31

.field static final YT:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 27
    const-string v0, "(?:youtu\\.be/|[?&]v=|/shorts/|/embed/|/live/|/v/)([A-Za-z0-9_-]{11})(?![A-Za-z0-9_-])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->YT:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static file(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .registers 5

    .prologue
    .line 53
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".map"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static has(Ljava/io/File;Ljava/lang/String;)Z
    .registers 3

    .prologue
    .line 57
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->file(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    return v0
.end method

.method public static key(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 46
    const-string v0, "yt:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "yt1x_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "[^A-Za-z0-9_-]"

    const-string v3, "_"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 49
    :goto_28
    return-object v0

    :cond_29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "f_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ascii(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->md5([B)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_28
.end method

.method public static load(Ljava/io/File;Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;
    .registers 10

    .prologue
    const/high16 v7, 0x437f0000    # 255.0f

    const/4 v0, 0x0

    .line 84
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->file(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 85
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_e

    .line 110
    :cond_d
    :goto_d
    return-object v0

    .line 90
    :cond_e
    :try_start_e
    new-instance v2, Ljava/io/DataInputStream;

    new-instance v3, Ljava/io/BufferedInputStream;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_1d} :catch_98
    .catchall {:try_start_e .. :try_end_1d} :catchall_a4

    .line 91
    :try_start_1d
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_20} :catch_b3
    .catchall {:try_start_1d .. :try_end_20} :catchall_b0

    move-result v1

    const v3, 0x58424d31

    if-eq v1, v3, :cond_2e

    .line 112
    if-eqz v2, :cond_d

    .line 114
    :try_start_28
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_28 .. :try_end_2b} :catch_2c

    goto :goto_d

    .line 115
    :catch_2c
    move-exception v1

    goto :goto_d

    .line 94
    :cond_2e
    :try_start_2e
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;

    invoke-direct {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;-><init>()V

    .line 95
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->name:Ljava/lang/String;

    .line 96
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    iput v3, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->n:I

    .line 97
    iget v3, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->n:I

    if-lez v3, :cond_4a

    iget v3, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->n:I
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_2e .. :try_end_45} :catch_b3
    .catchall {:try_start_2e .. :try_end_45} :catchall_b0

    const v4, 0xf4240

    if-le v3, v4, :cond_52

    .line 112
    :cond_4a
    if-eqz v2, :cond_d

    .line 114
    :try_start_4c
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_4f
    .catch Ljava/lang/Throwable; {:try_start_4c .. :try_end_4f} :catch_50

    goto :goto_d

    .line 115
    :catch_50
    move-exception v1

    goto :goto_d

    .line 100
    :cond_52
    :try_start_52
    iget v3, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->n:I

    new-array v3, v3, [F

    iput-object v3, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->db:[F

    .line 101
    iget v3, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->n:I

    new-array v3, v3, [F

    iput-object v3, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->rhythm:[F

    .line 102
    iget v3, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->n:I

    new-array v3, v3, [F

    iput-object v3, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->tone:[F

    .line 103
    const/4 v3, 0x0

    :goto_65
    iget v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->n:I

    if-ge v3, v4, :cond_90

    .line 104
    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->db:[F

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readShort()S

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x42c80000    # 100.0f

    div-float/2addr v5, v6

    aput v5, v4, v3

    .line 105
    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->rhythm:[F

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readByte()B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    int-to-float v5, v5

    div-float/2addr v5, v7

    aput v5, v4, v3

    .line 106
    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->tone:[F

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readByte()B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    int-to-float v5, v5

    div-float/2addr v5, v7

    aput v5, v4, v3
    :try_end_8d
    .catch Ljava/lang/Throwable; {:try_start_52 .. :try_end_8d} :catch_b3
    .catchall {:try_start_52 .. :try_end_8d} :catchall_b0

    .line 103
    add-int/lit8 v3, v3, 0x1

    goto :goto_65

    .line 112
    :cond_90
    if-eqz v2, :cond_95

    .line 114
    :try_start_92
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_95
    .catch Ljava/lang/Throwable; {:try_start_92 .. :try_end_95} :catch_ac

    :cond_95
    :goto_95
    move-object v0, v1

    .line 108
    goto/16 :goto_d

    .line 109
    :catch_98
    move-exception v1

    move-object v1, v0

    .line 112
    :goto_9a
    if-eqz v1, :cond_d

    .line 114
    :try_start_9c
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V
    :try_end_9f
    .catch Ljava/lang/Throwable; {:try_start_9c .. :try_end_9f} :catch_a1

    goto/16 :goto_d

    .line 115
    :catch_a1
    move-exception v1

    goto/16 :goto_d

    .line 112
    :catchall_a4
    move-exception v1

    move-object v2, v0

    :goto_a6
    if-eqz v2, :cond_ab

    .line 114
    :try_start_a8
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_ab
    .catch Ljava/lang/Throwable; {:try_start_a8 .. :try_end_ab} :catch_ae

    .line 118
    :cond_ab
    :goto_ab
    throw v1

    .line 115
    :catch_ac
    move-exception v0

    goto :goto_95

    :catch_ae
    move-exception v0

    goto :goto_ab

    .line 112
    :catchall_b0
    move-exception v0

    move-object v1, v0

    goto :goto_a6

    .line 109
    :catch_b3
    move-exception v1

    move-object v1, v2

    goto :goto_9a
.end method

.method public static remove(Ljava/io/File;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 122
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->file(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 123
    return-void
.end method

.method public static save(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;[F[F[FI)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/high16 v7, 0x437f0000    # 255.0f

    .line 62
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 63
    new-instance v1, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ".tmp"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 64
    new-instance v2, Ljava/io/DataOutputStream;

    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v2, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 66
    const v0, 0x58424d31

    :try_start_2f
    invoke-virtual {v2, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 67
    if-eqz p2, :cond_83

    :goto_34
    invoke-virtual {v2, p2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 68
    invoke-virtual {v2, p6}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 69
    const/4 v0, 0x0

    :goto_3b
    if-ge v0, p6, :cond_86

    .line 70
    const/16 v3, -0x7d00

    const/16 v4, 0x7d00

    aget v5, p3, v0

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-short v3, v3

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeShort(I)V

    .line 71
    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    aget v5, p4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    mul-float/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 72
    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    aget v5, p5, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    mul-float/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 69
    add-int/lit8 v0, v0, 0x1

    goto :goto_3b

    .line 67
    :cond_83
    const-string p2, ""
    :try_end_85
    .catchall {:try_start_2f .. :try_end_85} :catchall_ac

    goto :goto_34

    .line 75
    :cond_86
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V

    .line 77
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->file(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_b1

    .line 78
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "rename "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 75
    :catchall_ac
    move-exception v0

    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V

    .line 76
    throw v0

    .line 80
    :cond_b1
    return-void
.end method

.method public static youtubeId(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 34
    if-nez p0, :cond_5

    .line 35
    const-string v0, ""

    .line 42
    :cond_4
    :goto_4
    return-object v0

    .line 37
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 38
    const-string v1, "[A-Za-z0-9_-]{11}"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 41
    sget-object v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->YT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 42
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_23

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_23
    const-string v0, ""

    goto :goto_4
.end method
