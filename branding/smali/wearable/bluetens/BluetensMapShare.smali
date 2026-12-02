.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMapShare;
.super Ljava/lang/Object;
.source "BluetensMapShare.java"


# static fields
.field static final TIMEOUT_MS:I = 0x1f40


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static base()Ljava/lang/String;
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 25
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsLicense;->server()Ljava/lang/String;

    move-result-object v0

    .line 26
    if-nez v0, :cond_8

    .line 32
    :goto_7
    return-object v1

    .line 29
    :cond_8
    :goto_8
    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 30
    const/4 v2, 0x0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    .line 32
    :cond_1c
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_24

    :goto_22
    move-object v1, v0

    goto :goto_7

    :cond_24
    move-object v0, v1

    goto :goto_22
.end method

.method static fetch(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Z
    .registers 10

    .prologue
    const/4 v1, 0x0

    .line 37
    invoke-static {}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMapShare;->base()Ljava/lang/String;

    move-result-object v0

    .line 38
    if-nez v0, :cond_9

    move v0, v1

    .line 74
    :goto_8
    return v0

    .line 41
    :cond_9
    const/4 v2, 0x0

    .line 43
    :try_start_a
    new-instance v3, Ljava/net/URL;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "/v1/maps/yt/"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_2c} :catch_e7
    .catchall {:try_start_a .. :try_end_2c} :catchall_dc

    .line 44
    const/16 v2, 0x1f40

    :try_start_2e
    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 45
    const/16 v2, 0x3e80

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 46
    const-string v2, "User-Agent"

    const-string v3, "XEMS-Android"

    invoke-virtual {v0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_2e .. :try_end_40} :catch_64
    .catchall {:try_start_2e .. :try_end_40} :catchall_e4

    move-result v2

    const/16 v3, 0xc8

    if-eq v2, v3, :cond_4c

    .line 76
    if-eqz v0, :cond_4a

    .line 77
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4a
    move v0, v1

    .line 48
    goto :goto_8

    .line 50
    :cond_4c
    :try_start_4c
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 51
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 52
    const/16 v4, 0x4000

    new-array v4, v4, [B

    .line 54
    :goto_59
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_6c

    .line 55
    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_63
    .catch Ljava/lang/Throwable; {:try_start_4c .. :try_end_63} :catch_64
    .catchall {:try_start_4c .. :try_end_63} :catchall_e4

    goto :goto_59

    .line 73
    :catch_64
    move-exception v2

    .line 76
    :goto_65
    if-eqz v0, :cond_6a

    .line 77
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_6a
    move v0, v1

    .line 74
    goto :goto_8

    .line 57
    :cond_6c
    :try_start_6c
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 58
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 59
    new-instance v2, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".net"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 60
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 61
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/FileOutputStream;->write([B)V

    .line 62
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 63
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".map"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 64
    invoke-virtual {v2, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_c2

    .line 65
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_ba
    .catch Ljava/lang/Throwable; {:try_start_6c .. :try_end_ba} :catch_64
    .catchall {:try_start_6c .. :try_end_ba} :catchall_e4

    .line 76
    if-eqz v0, :cond_bf

    .line 77
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_bf
    move v0, v1

    .line 66
    goto/16 :goto_8

    .line 68
    :cond_c2
    :try_start_c2
    invoke-static {p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->load(Ljava/io/File;Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;

    move-result-object v2

    if-nez v2, :cond_d3

    .line 69
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_cb
    .catch Ljava/lang/Throwable; {:try_start_c2 .. :try_end_cb} :catch_64
    .catchall {:try_start_c2 .. :try_end_cb} :catchall_e4

    .line 76
    if-eqz v0, :cond_d0

    .line 77
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_d0
    move v0, v1

    .line 70
    goto/16 :goto_8

    .line 72
    :cond_d3
    const/4 v1, 0x1

    .line 76
    if-eqz v0, :cond_d9

    .line 77
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_d9
    move v0, v1

    .line 72
    goto/16 :goto_8

    .line 76
    :catchall_dc
    move-exception v0

    move-object v1, v0

    :goto_de
    if-eqz v2, :cond_e3

    .line 77
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 79
    :cond_e3
    throw v1

    .line 76
    :catchall_e4
    move-exception v1

    move-object v2, v0

    goto :goto_de

    .line 73
    :catch_e7
    move-exception v0

    move-object v0, v2

    goto/16 :goto_65
.end method

.method static send(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Z
    .registers 12

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 84
    invoke-static {}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMapShare;->base()Ljava/lang/String;

    move-result-object v4

    .line 85
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsLicense;->token()Ljava/lang/String;

    move-result-object v5

    .line 86
    new-instance v0, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, ".map"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 87
    if-eqz v4, :cond_32

    if-eqz v5, :cond_32

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_32

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_33

    .line 118
    :cond_32
    :goto_32
    return v2

    .line 90
    :cond_33
    const/4 v3, 0x0

    .line 92
    :try_start_34
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v6

    long-to-int v6, v6

    new-array v6, v6, [B

    .line 93
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move v0, v2

    .line 95
    :goto_41
    array-length v8, v6

    if-ge v0, v8, :cond_4c

    .line 96
    array-length v8, v6

    sub-int/2addr v8, v0

    invoke-virtual {v7, v6, v0, v8}, Ljava/io/FileInputStream;->read([BII)I

    move-result v8

    .line 97
    if-gez v8, :cond_be

    .line 102
    :cond_4c
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    .line 103
    new-instance v0, Ljava/net/URL;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "/v1/maps/yt/"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;
    :try_end_71
    .catch Ljava/lang/Throwable; {:try_start_34 .. :try_end_71} :catch_c2
    .catchall {:try_start_34 .. :try_end_71} :catchall_cb

    .line 104
    :try_start_71
    const-string v3, "PUT"

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 105
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 106
    const/16 v3, 0x1f40

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 107
    const/16 v3, 0x3e80

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 108
    const-string v3, "User-Agent"

    const-string v4, "XEMS-Android"

    invoke-virtual {v0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    const-string v3, "Content-Type"

    const-string v4, "application/octet-stream"

    invoke-virtual {v0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    const-string v3, "X-Xems-Token"

    invoke-virtual {v0, v3, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    const-string v3, "X-Xems-Device"

    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsLicense;->deviceId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    array-length v3, v6

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 113
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    .line 114
    invoke-virtual {v3, v6}, Ljava/io/OutputStream;->write([B)V

    .line 115
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 116
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I
    :try_end_b1
    .catch Ljava/lang/Throwable; {:try_start_71 .. :try_end_b1} :catch_d6
    .catchall {:try_start_71 .. :try_end_b1} :catchall_d3

    move-result v3

    const/16 v4, 0xc8

    if-ne v3, v4, :cond_c0

    .line 120
    :goto_b6
    if-eqz v0, :cond_bb

    .line 121
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_bb
    move v2, v1

    .line 116
    goto/16 :goto_32

    .line 100
    :cond_be
    add-int/2addr v0, v8

    .line 101
    goto :goto_41

    :cond_c0
    move v1, v2

    .line 116
    goto :goto_b6

    .line 117
    :catch_c2
    move-exception v0

    move-object v0, v3

    .line 120
    :goto_c4
    if-eqz v0, :cond_32

    .line 121
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    goto/16 :goto_32

    .line 120
    :catchall_cb
    move-exception v0

    move-object v1, v0

    :goto_cd
    if-eqz v3, :cond_d2

    .line 121
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 123
    :cond_d2
    throw v1

    .line 120
    :catchall_d3
    move-exception v1

    move-object v3, v0

    goto :goto_cd

    .line 117
    :catch_d6
    move-exception v1

    goto :goto_c4
.end method
