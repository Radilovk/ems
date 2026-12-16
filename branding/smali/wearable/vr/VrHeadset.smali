.class public final Lcom/isaigu/gymapp/wearable/vr/VrHeadset;
.super Ljava/lang/Object;
.source "VrHeadset.java"

# interfaces
.implements Lcom/isaigu/gymapp/wearable/vr/VrHeadsetSink;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;,
        Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Sender;
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/isaigu/gymapp/wearable/vr/VrHeadset;

.field static final NOW_STALE_MS:J = 0x1770L

.field static final REPEAT:I = 0x3

.field static final REPEAT_GAP_MS:J = 0xfaL

.field static final UTF8:Ljava/nio/charset/Charset;


# instance fields
.field private volatile flags:I

.field private volatile games:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;",
            ">;"
        }
    .end annotation
.end field

.field private nextId:I

.field private volatile nowAtMs:J

.field private volatile nowLabel:Ljava/lang/String;

.field private volatile nowPkg:Ljava/lang/String;

.field private parts:[Ljava/lang/String;

.field private volatile startedAtMs:J

.field private volatile startedPkg:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 17
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->INSTANCE:Lcom/isaigu/gymapp/wearable/vr/VrHeadset;

    .line 18
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->UTF8:Ljava/nio/charset/Charset;

    return-void
.end method

.method private constructor <init>()V
    .registers 5

    .prologue
    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->games:Ljava/util/List;

    .line 38
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->parts:[Ljava/lang/String;

    .line 40
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->nowPkg:Ljava/lang/String;

    .line 41
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->nowLabel:Ljava/lang/String;

    .line 44
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->startedPkg:Ljava/lang/String;

    .line 46
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x7ffffff

    and-long/2addr v0, v2

    long-to-int v0, v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->nextId:I

    .line 48
    return-void
.end method

.method static synthetic access$000()Ljava/net/InetSocketAddress;
    .registers 1

    .prologue
    .line 16
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->target()Ljava/net/InetSocketAddress;

    move-result-object v0

    return-object v0
.end method

.method static appCmd(IILjava/lang/String;)[B
    .registers 8

    .prologue
    .line 218
    const/16 v0, 0xa0

    const/16 v1, 0x87

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->header(II)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 219
    const/16 v0, 0x80

    invoke-static {p2, v0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->utf8(Ljava/lang/String;I)[B

    move-result-object v2

    .line 220
    const/16 v0, 0x18

    int-to-byte v3, p0

    invoke-virtual {v1, v0, v3}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 221
    const/16 v0, 0x19

    array-length v3, v2

    int-to-byte v3, v3

    invoke-virtual {v1, v0, v3}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 222
    const/16 v0, 0x1c

    invoke-virtual {v1, v0, p1}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 223
    const/4 v0, 0x0

    :goto_21
    array-length v3, v2

    if-ge v0, v3, :cond_2e

    add-int/lit8 v3, v0, 0x20

    aget-byte v4, v2, v0

    invoke-virtual {v1, v3, v4}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 224
    :cond_2e
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    return-object v0
.end method

.method private static header(II)Ljava/nio/ByteBuffer;
    .registers 6

    .prologue
    .line 197
    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 198
    const/4 v1, 0x0

    const v2, 0x48525658    # 215385.38f

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 199
    const/4 v1, 0x4

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 200
    const/4 v1, 0x5

    int-to-byte v2, p1

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 201
    const/16 v1, 0x10

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    .line 202
    return-object v0
.end method

.method private declared-synchronized id()I
    .registers 2

    .prologue
    .line 155
    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->nextId:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->nextId:I
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return v0

    :catchall_9
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static notePacket(IILjava/lang/String;)[B
    .registers 8

    .prologue
    .line 207
    const/16 v0, 0xa0

    const/16 v1, 0x86

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->header(II)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 208
    const/16 v0, 0x80

    invoke-static {p2, v0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->utf8(Ljava/lang/String;I)[B

    move-result-object v2

    .line 209
    const/16 v0, 0x18

    invoke-virtual {v1, v0, p0}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 210
    const/16 v0, 0x1c

    int-to-byte v3, p1

    invoke-virtual {v1, v0, v3}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 211
    const/16 v0, 0x1d

    array-length v3, v2

    int-to-byte v3, v3

    invoke-virtual {v1, v0, v3}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 212
    const/4 v0, 0x0

    :goto_21
    array-length v3, v2

    if-ge v0, v3, :cond_2e

    add-int/lit8 v3, v0, 0x20

    aget-byte v4, v2, v0

    invoke-virtual {v1, v3, v4}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 213
    :cond_2e
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    return-object v0
.end method

.method static parseGames(Ljava/lang/String;)Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v11, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 68
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 69
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    move v4, v3

    :goto_10
    if-ge v4, v7, :cond_51

    aget-object v0, v6, v4

    .line 70
    const-string v1, "\t"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 71
    array-length v0, v1

    if-lt v0, v11, :cond_25

    aget-object v0, v1, v3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 69
    :cond_25
    :goto_25
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_10

    .line 72
    :cond_29
    new-instance v8, Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;

    aget-object v9, v1, v3

    aget-object v0, v1, v2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4c

    aget-object v0, v1, v3

    :goto_37
    array-length v10, v1

    if-le v10, v11, :cond_4f

    const-string v10, "1"

    aget-object v1, v1, v11

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4f

    move v1, v2

    :goto_45
    invoke-direct {v8, v9, v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_25

    :cond_4c
    aget-object v0, v1, v2

    goto :goto_37

    :cond_4f
    move v1, v3

    goto :goto_45

    .line 74
    :cond_51
    invoke-static {v5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private static send([B)V
    .registers 4

    .prologue
    .line 159
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Sender;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Sender;-><init>([B)V

    const-string v2, "xems-vr-headset"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 160
    return-void
.end method

.method private static target()Ljava/net/InetSocketAddress;
    .registers 1

    .prologue
    .line 130
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->receiver()Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

    move-result-object v0

    .line 131
    if-nez v0, :cond_8

    const/4 v0, 0x0

    :goto_7
    return-object v0

    :cond_8
    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->listener()Ljava/net/InetSocketAddress;

    move-result-object v0

    goto :goto_7
.end method

.method static utf8(Ljava/lang/String;I)[B
    .registers 6

    .prologue
    const/4 v3, 0x0

    .line 187
    if-nez p0, :cond_5

    const-string p0, ""

    :cond_5
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 188
    array-length v1, v0

    if-gt v1, p1, :cond_f

    .line 193
    :goto_e
    return-object v0

    .line 190
    :cond_f
    :goto_f
    if-lez p1, :cond_1c

    aget-byte v1, v0, p1

    and-int/lit16 v1, v1, 0xc0

    const/16 v2, 0x80

    if-ne v1, v2, :cond_1c

    add-int/lit8 p1, p1, -0x1

    goto :goto_f

    .line 191
    :cond_1c
    new-array v1, p1, [B

    .line 192
    invoke-static {v0, v3, v1, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v0, v1

    .line 193
    goto :goto_e
.end method


# virtual methods
.method public canLaunch()Z
    .registers 2

    .prologue
    .line 98
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public games()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;",
            ">;"
        }
    .end annotation

    .prologue
    .line 94
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->games:Ljava/util/List;

    return-object v0
.end method

.method public home()V
    .registers 4

    .prologue
    .line 141
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->startedPkg:Ljava/lang/String;

    .line 142
    const/4 v0, 0x3

    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->id()I

    move-result v1

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->appCmd(IILjava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->send([B)V

    .line 143
    return-void
.end method

.method public launch(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 135
    if-nez p1, :cond_19

    const-string v0, ""

    :goto_4
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->startedPkg:Ljava/lang/String;

    .line 136
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->startedAtMs:J

    .line 137
    const/4 v0, 0x2

    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->id()I

    move-result v1

    invoke-static {v0, v1, p1}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->appCmd(IILjava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->send([B)V

    .line 138
    return-void

    :cond_19
    move-object v0, p1

    .line 135
    goto :goto_4
.end method

.method public linked()Z
    .registers 5

    .prologue
    .line 90
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->nowAtMs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1770

    cmp-long v0, v0, v2

    if-gez v0, :cond_15

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->target()Ljava/net/InetSocketAddress;

    move-result-object v0

    if-eqz v0, :cond_15

    const/4 v0, 0x1

    :goto_14
    return v0

    :cond_15
    const/4 v0, 0x0

    goto :goto_14
.end method

.method public note(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 151
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->id()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->notePacket(IILjava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->send([B)V

    .line 152
    return-void
.end method

.method public declared-synchronized onHeadsetApps(IILjava/lang/String;)V
    .registers 9

    .prologue
    const/4 v0, 0x0

    .line 54
    monitor-enter p0

    if-lez p2, :cond_6

    if-lt p1, p2, :cond_8

    .line 64
    :cond_6
    :goto_6
    monitor-exit p0

    return-void

    .line 55
    :cond_8
    :try_start_8
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->parts:[Ljava/lang/String;

    array-length v1, v1

    if-eq v1, p2, :cond_11

    new-array v1, p2, [Ljava/lang/String;

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->parts:[Ljava/lang/String;

    .line 56
    :cond_11
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->parts:[Ljava/lang/String;

    aput-object p3, v1, p1

    .line 57
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->parts:[Ljava/lang/String;

    array-length v3, v2

    move v1, v0

    :goto_19
    if-ge v1, v3, :cond_22

    aget-object v4, v2, v1

    .line 58
    if-eqz v4, :cond_6

    .line 57
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    .line 60
    :cond_22
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 61
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->parts:[Ljava/lang/String;

    array-length v3, v2

    :goto_2a
    if-ge v0, v3, :cond_34

    aget-object v4, v2, v0

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    .line 62
    :cond_34
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->parts:[Ljava/lang/String;

    .line 63
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->parseGames(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->games:Ljava/util/List;
    :try_end_43
    .catchall {:try_start_8 .. :try_end_43} :catchall_44

    goto :goto_6

    .line 54
    :catchall_44
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public onHeadsetNow(ILjava/lang/String;)V
    .registers 5

    .prologue
    .line 79
    iput p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->flags:I

    .line 80
    const/16 v0, 0x9

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 81
    if-gez v1, :cond_18

    move-object v0, p2

    :goto_b
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->nowPkg:Ljava/lang/String;

    .line 82
    if-gez v1, :cond_1e

    :goto_f
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->nowLabel:Ljava/lang/String;

    .line 83
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->nowAtMs:J

    .line 84
    return-void

    .line 81
    :cond_18
    const/4 v0, 0x0

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 82
    :cond_1e
    add-int/lit8 v0, v1, 0x1

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_f
.end method

.method public playing()Ljava/lang/String;
    .registers 2

    .prologue
    .line 107
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->linked()Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, ""

    .line 109
    :goto_8
    return-object v0

    .line 108
    :cond_9
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->seesFront()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->nowPkg:Ljava/lang/String;

    goto :goto_8

    .line 109
    :cond_12
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->startedPkg:Ljava/lang/String;

    goto :goto_8
.end method

.method public playingLabel()Ljava/lang/String;
    .registers 5

    .prologue
    .line 114
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->playing()Ljava/lang/String;

    move-result-object v1

    .line 115
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, ""

    .line 120
    :goto_c
    return-object v0

    .line 116
    :cond_d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->nowPkg:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->nowLabel:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_20

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->nowLabel:Ljava/lang/String;

    goto :goto_c

    .line 117
    :cond_20
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->games:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_26
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;

    .line 118
    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;->pkg:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;->label:Ljava/lang/String;

    goto :goto_c

    :cond_3d
    move-object v0, v1

    .line 120
    goto :goto_c
.end method

.method public refresh()V
    .registers 4

    .prologue
    .line 146
    const/4 v0, 0x1

    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->id()I

    move-result v1

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->appCmd(IILjava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->send([B)V

    .line 147
    return-void
.end method

.method public seesFront()Z
    .registers 2

    .prologue
    .line 102
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->flags:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method startedAtMs()J
    .registers 3

    .prologue
    .line 124
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->startedAtMs:J

    return-wide v0
.end method
