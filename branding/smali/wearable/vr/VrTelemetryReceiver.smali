.class public final Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;
.super Ljava/lang/Object;
.source "VrTelemetryReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final DEFAULT_MAX_STALE_MS:I = 0x3c

.field public static final LINK_TIMEOUT_MS:I = 0x1388

.field public static final LISTENER:Ljava/lang/String; = "xems-bhaptics-spy"

.field public static final PING_INTERVAL_MS:I = 0xfa

.field private static final TAG:Ljava/lang/String; = "XemsVr"


# instance fields
.field private auxAddr:Ljava/net/InetAddress;

.field private auxHaveSeq:Z

.field private auxLastRxNs:J

.field private auxLastSeq:I

.field private auxPort:I

.field private auxSession:I

.field private auxUp:Z

.field private final clock:Lcom/isaigu/gymapp/wearable/vr/VrClockSync;

.field private final context:Landroid/content/Context;

.field private volatile control:Lcom/isaigu/gymapp/wearable/vr/VrControlSink;

.field private haveSeq:Z

.field private volatile headset:Lcom/isaigu/gymapp/wearable/vr/VrHeadsetSink;

.field private lastRxNs:J

.field private lastSeq:I

.field private volatile listenerTo:Ljava/net/InetSocketAddress;

.field private final maxStaleNs:J

.field private mcLock:Landroid/net/wifi/WifiManager$MulticastLock;

.field private nextPingNs:J

.field private peerAddr:Ljava/net/InetAddress;

.field private peerApp:Ljava/lang/String;

.field private peerPort:I

.field private peerSession:I

.field private peerUp:Z

.field private final port:I

.field private volatile poses:Lcom/isaigu/gymapp/wearable/vr/VrPoseSink;

.field private volatile running:Z

.field private final rx:[B

.field private final rxb:Ljava/nio/ByteBuffer;

.field private final rxp:Ljava/net/DatagramPacket;

.field private final sink:Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;

.field private volatile socket:Ljava/net/DatagramSocket;

.field private volatile sounds:Lcom/isaigu/gymapp/wearable/vr/VrSoundSink;

.field private volatile statHaptics:J

.field private volatile statLastLatencyNs:J

.field private volatile statReordered:J

.field private volatile statRttNs:J

.field private volatile statStale:J

.field private final stx:[B

.field private final stxb:Ljava/nio/ByteBuffer;

.field private final stxp:Ljava/net/DatagramPacket;

.field private thread:Ljava/lang/Thread;

.field private final tx:[B

.field private txSeq:I

.field private final txb:Ljava/nio/ByteBuffer;

.field private final txp:Ljava/net/DatagramPacket;

.field private volatile views:Lcom/isaigu/gymapp/wearable/vr/VrViewSink;

.field private wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

.field private volatile zones:Lcom/isaigu/gymapp/wearable/vr/VrZoneSink;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;)V
    .registers 5

    .prologue
    .line 94
    const v0, 0xbab8

    const/16 v1, 0x3c

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;II)V

    .line 95
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;II)V
    .registers 11

    .prologue
    const-wide/16 v4, -0x1

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrClockSync;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/vr/VrClockSync;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->clock:Lcom/isaigu/gymapp/wearable/vr/VrClockSync;

    .line 38
    const/16 v0, 0x5dc

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    .line 39
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    .line 40
    const/16 v0, 0x18

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->tx:[B

    .line 41
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->tx:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->txb:Ljava/nio/ByteBuffer;

    .line 42
    new-instance v0, Ljava/net/DatagramPacket;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    array-length v2, v2

    invoke-direct {v0, v1, v2}, Ljava/net/DatagramPacket;-><init>([BI)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxp:Ljava/net/DatagramPacket;

    .line 43
    new-instance v0, Ljava/net/DatagramPacket;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->tx:[B

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->tx:[B

    array-length v2, v2

    invoke-direct {v0, v1, v2}, Ljava/net/DatagramPacket;-><init>([BI)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->txp:Ljava/net/DatagramPacket;

    .line 44
    const/16 v0, 0x30

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stx:[B

    .line 45
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stx:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stxb:Ljava/nio/ByteBuffer;

    .line 46
    new-instance v0, Ljava/net/DatagramPacket;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stx:[B

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stx:[B

    array-length v2, v2

    invoke-direct {v0, v1, v2}, Ljava/net/DatagramPacket;-><init>([BI)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stxp:Ljava/net/DatagramPacket;

    .line 78
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerApp:Ljava/lang/String;

    .line 89
    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->statLastLatencyNs:J

    .line 90
    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->statRttNs:J

    .line 98
    if-nez p1, :cond_85

    const/4 v0, 0x0

    :goto_77
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->context:Landroid/content/Context;

    .line 99
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sink:Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;

    .line 100
    iput p3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->port:I

    .line 101
    int-to-long v0, p4

    const-wide/32 v2, 0xf4240

    mul-long/2addr v0, v2

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->maxStaleNs:J

    .line 102
    return-void

    .line 98
    :cond_85
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_77
.end method

.method private acquireWifi()V
    .registers 4

    .prologue
    .line 527
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->context:Landroid/content/Context;

    if-nez v0, :cond_5

    .line 542
    :cond_4
    :goto_4
    return-void

    .line 529
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->context:Landroid/content/Context;

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 530
    if-eqz v0, :cond_4

    .line 531
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_48

    const/4 v1, 0x4

    .line 533
    :goto_18
    const-string v2, "xems-vr"

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/WifiManager;->createWifiLock(ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    .line 534
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiManager$WifiLock;->setReferenceCounted(Z)V

    .line 535
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager$WifiLock;->acquire()V

    .line 536
    const-string v1, "xems-vr"

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->createMulticastLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$MulticastLock;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->mcLock:Landroid/net/wifi/WifiManager$MulticastLock;

    .line 537
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->mcLock:Landroid/net/wifi/WifiManager$MulticastLock;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager$MulticastLock;->setReferenceCounted(Z)V

    .line 538
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->mcLock:Landroid/net/wifi/WifiManager$MulticastLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->acquire()V
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_3e} :catch_3f

    goto :goto_4

    .line 539
    :catch_3f
    move-exception v0

    .line 540
    const-string v1, "XemsVr"

    const-string v2, "wifi locks"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4

    .line 532
    :cond_48
    const/4 v1, 0x3

    goto :goto_18
.end method

.method private adopt(Ljava/net/InetAddress;II)V
    .registers 8

    .prologue
    const-wide/16 v2, -0x1

    .line 468
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerUp:Z

    if-eqz v0, :cond_9

    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->linkDown()V

    .line 469
    :cond_9
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerAddr:Ljava/net/InetAddress;

    .line 470
    iput p2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerPort:I

    .line 471
    iput p3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerSession:I

    .line 472
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->haveSeq:Z

    .line 473
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->clock:Lcom/isaigu/gymapp/wearable/vr/VrClockSync;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/vr/VrClockSync;->reset()V

    .line 474
    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->statRttNs:J

    .line 475
    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->statLastLatencyNs:J

    .line 476
    return-void
.end method

.method private auxDown()V
    .registers 3

    .prologue
    .line 400
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxUp:Z

    if-eqz v0, :cond_b

    const-string v0, "XemsVr"

    const-string v1, "listener gone"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    :cond_b
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxUp:Z

    .line 402
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerUp:Z

    if-eqz v0, :cond_1c

    const-string v0, "xems-bhaptics-spy"

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerApp:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    :cond_1c
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->listenerTo:Ljava/net/InetSocketAddress;

    .line 403
    :cond_1f
    return-void
.end method

.method private handle(Ljava/net/DatagramSocket;IJ)V
    .registers 24

    .prologue
    .line 243
    const/16 v4, 0x18

    move/from16 v0, p2

    if-ge v0, v4, :cond_7

    .line 360
    :cond_6
    :goto_6
    return-void

    .line 244
    :cond_7
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    const v5, 0x48525658    # 215385.38f

    if-ne v4, v5, :cond_6

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    const/4 v5, 0x4

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    const/4 v5, 0x1

    if-ne v4, v5, :cond_6

    .line 245
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    const/4 v5, 0x5

    aget-byte v4, v4, v5

    and-int/lit16 v12, v4, 0xff

    .line 246
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v9

    .line 247
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v5, 0xc

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v13

    .line 248
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v10

    .line 249
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxp:Ljava/net/DatagramPacket;

    invoke-virtual {v4}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v7

    .line 250
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxp:Ljava/net/DatagramPacket;

    invoke-virtual {v4}, Ljava/net/DatagramPacket;->getPort()I

    move-result v8

    .line 252
    const/4 v4, 0x5

    if-ne v12, v4, :cond_a3

    .line 254
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->control:Lcom/isaigu/gymapp/wearable/vr/VrControlSink;

    .line 255
    const/16 v4, 0x20

    move/from16 v0, p2

    if-lt v0, v4, :cond_6

    if-eqz v6, :cond_6

    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerUp:Z

    if-eqz v4, :cond_6

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerAddr:Ljava/net/InetAddress;

    invoke-virtual {v7, v4}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 256
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    const/16 v5, 0x18

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    const/16 v10, 0x19

    aget-byte v5, v5, v10

    and-int/lit16 v5, v5, 0xff

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v11, 0x1c

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v10

    invoke-interface {v6, v4, v5, v10}, Lcom/isaigu/gymapp/wearable/vr/VrControlSink;->onVrControl(III)V

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move-wide/from16 v10, p3

    .line 257
    invoke-direct/range {v4 .. v11}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sendState(Ljava/net/DatagramSocket;Lcom/isaigu/gymapp/wearable/vr/VrControlSink;Ljava/net/InetAddress;IIJ)V

    goto/16 :goto_6

    .line 261
    :cond_a3
    const/4 v4, 0x7

    if-ne v12, v4, :cond_d4

    .line 263
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->views:Lcom/isaigu/gymapp/wearable/vr/VrViewSink;

    .line 264
    const/16 v5, 0xa8

    move/from16 v0, p2

    if-lt v0, v5, :cond_6

    if-eqz v4, :cond_6

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerUp:Z

    if-eqz v5, :cond_6

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerAddr:Ljava/net/InetAddress;

    invoke-virtual {v7, v5}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 265
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const-wide/32 v10, 0xf4240

    div-long v10, p3, v10

    invoke-static {v5, v10, v11}, Lcom/isaigu/gymapp/wearable/vr/VrView;->parse(Ljava/nio/ByteBuffer;J)Lcom/isaigu/gymapp/wearable/vr/VrView;

    move-result-object v5

    invoke-interface {v4, v5, v7, v8}, Lcom/isaigu/gymapp/wearable/vr/VrViewSink;->onVrView(Lcom/isaigu/gymapp/wearable/vr/VrView;Ljava/net/InetAddress;I)V

    goto/16 :goto_6

    .line 269
    :cond_d4
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerUp:Z

    if-eqz v4, :cond_11e

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerSession:I

    if-ne v9, v4, :cond_11e

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerPort:I

    if-ne v8, v4, :cond_11e

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerAddr:Ljava/net/InetAddress;

    invoke-virtual {v7, v4}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11e

    const/4 v4, 0x1

    .line 270
    :goto_f1
    if-nez v4, :cond_1c2

    .line 271
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxUp:Z

    if-eqz v5, :cond_120

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxSession:I

    if-ne v9, v5, :cond_120

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxPort:I

    if-ne v8, v5, :cond_120

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxAddr:Ljava/net/InetAddress;

    invoke-virtual {v7, v5}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_120

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move v7, v12

    move/from16 v8, p2

    move v9, v13

    move-wide/from16 v10, p3

    .line 272
    invoke-direct/range {v5 .. v11}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->handleAux(Ljava/net/DatagramSocket;IIIJ)V

    goto/16 :goto_6

    .line 269
    :cond_11e
    const/4 v4, 0x0

    goto :goto_f1

    .line 276
    :cond_120
    const/4 v5, 0x3

    if-ne v12, v5, :cond_6

    const/16 v5, 0x78

    move/from16 v0, p2

    if-lt v0, v5, :cond_6

    .line 277
    invoke-direct/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->helloName()Ljava/lang/String;

    move-result-object v5

    .line 278
    const-string v6, "xems-bhaptics-spy"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1a9

    move-object/from16 v0, p0

    iget-boolean v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerUp:Z

    if-eqz v6, :cond_1a9

    const-string v6, "xems-bhaptics-spy"

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerApp:Ljava/lang/String;

    invoke-virtual {v6, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1a9

    .line 280
    move-object/from16 v0, p0

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxAddr:Ljava/net/InetAddress;

    .line 281
    move-object/from16 v0, p0

    iput v8, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxPort:I

    .line 282
    move-object/from16 v0, p0

    iput v9, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxSession:I

    .line 283
    const/4 v4, 0x1

    move-object/from16 v0, p0

    iput-boolean v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxUp:Z

    .line 284
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput-boolean v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxHaveSeq:Z

    .line 285
    move-wide/from16 v0, p3

    move-object/from16 v2, p0

    iput-wide v0, v2, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxLastRxNs:J

    .line 286
    new-instance v4, Ljava/net/InetSocketAddress;

    invoke-direct {v4, v7, v8}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->listenerTo:Ljava/net/InetSocketAddress;

    .line 287
    const-string v4, "XemsVr"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "listener beside "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerApp:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " @"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v7}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    const/16 v13, 0x81

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-wide/from16 v14, p3

    move-object/from16 v16, v7

    move/from16 v17, v8

    move/from16 v18, v9

    invoke-direct/range {v11 .. v18}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sendSmallTo(Ljava/net/DatagramSocket;IJLjava/net/InetAddress;II)V

    goto/16 :goto_6

    .line 291
    :cond_1a9
    move-object/from16 v0, p0

    invoke-direct {v0, v7, v8, v9}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->adopt(Ljava/net/InetAddress;II)V

    .line 292
    const-string v6, "xems-bhaptics-spy"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1e5

    .line 293
    invoke-direct/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxDown()V

    .line 294
    new-instance v5, Ljava/net/InetSocketAddress;

    invoke-direct {v5, v7, v8}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    move-object/from16 v0, p0

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->listenerTo:Ljava/net/InetSocketAddress;

    .line 299
    :cond_1c2
    :goto_1c2
    move-wide/from16 v0, p3

    move-object/from16 v2, p0

    iput-wide v0, v2, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->lastRxNs:J

    .line 301
    packed-switch v12, :pswitch_data_3c6

    :pswitch_1cb
    goto/16 :goto_6

    .line 320
    :pswitch_1cd
    const/16 v4, 0x28

    move/from16 v0, p2

    if-lt v0, v4, :cond_6

    move-object/from16 v0, p0

    invoke-direct {v0, v13}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->inOrder(I)Z

    move-result v4

    if-eqz v4, :cond_6

    move-object/from16 v8, p0

    move v9, v13

    move-wide/from16 v12, p3

    .line 321
    invoke-direct/range {v8 .. v13}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->onHaptic(IJJ)V

    goto/16 :goto_6

    .line 295
    :cond_1e5
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->listenerTo:Ljava/net/InetSocketAddress;

    if-eqz v5, :cond_1c2

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxUp:Z

    if-nez v5, :cond_1c2

    .line 296
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->listenerTo:Ljava/net/InetSocketAddress;

    goto :goto_1c2

    .line 303
    :pswitch_1f7
    if-nez v4, :cond_246

    .line 304
    invoke-direct/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->helloName()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, p0

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerApp:Ljava/lang/String;

    .line 305
    const/4 v5, 0x1

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerUp:Z

    .line 306
    const-string v5, "XemsVr"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "link up "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerApp:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, " @"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v7}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ":"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sink:Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;

    const/4 v6, 0x1

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerApp:Ljava/lang/String;

    invoke-interface {v5, v6, v7}, Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;->onVrLink(ZLjava/lang/String;)V

    .line 309
    :cond_246
    const/16 v5, 0x81

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p3

    invoke-direct {v0, v1, v5, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sendSmall(Ljava/net/DatagramSocket;IJ)V

    .line 310
    if-nez v4, :cond_6

    .line 311
    const/16 v4, 0x82

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v4, v6, v7}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sendSmall(Ljava/net/DatagramSocket;IJ)V

    .line 312
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    const-wide/32 v6, 0xee6b280

    add-long/2addr v4, v6

    move-object/from16 v0, p0

    iput-wide v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->nextPingNs:J

    goto/16 :goto_6

    .line 316
    :pswitch_26e
    const/16 v4, 0x28

    move/from16 v0, p2

    if-lt v0, v4, :cond_6

    .line 317
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->clock:Lcom/isaigu/gymapp/wearable/vr/VrClockSync;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v6, 0x18

    invoke-virtual {v4, v6}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v6

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v8, 0x20

    invoke-virtual {v4, v8}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v8

    move-wide/from16 v12, p3

    invoke-virtual/range {v5 .. v13}, Lcom/isaigu/gymapp/wearable/vr/VrClockSync;->add(JJJJ)Z

    move-result v4

    if-eqz v4, :cond_6

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->clock:Lcom/isaigu/gymapp/wearable/vr/VrClockSync;

    invoke-virtual {v4}, Lcom/isaigu/gymapp/wearable/vr/VrClockSync;->rttNs()J

    move-result-wide v4

    move-object/from16 v0, p0

    iput-wide v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->statRttNs:J

    goto/16 :goto_6

    .line 324
    :pswitch_2a2
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->poses:Lcom/isaigu/gymapp/wearable/vr/VrPoseSink;

    .line 325
    const/16 v5, 0x50

    move/from16 v0, p2

    if-lt v0, v5, :cond_6

    if-eqz v4, :cond_6

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const-wide/32 v10, 0xf4240

    div-long v10, p3, v10

    invoke-static {v5, v10, v11}, Lcom/isaigu/gymapp/wearable/vr/VrPose;->parse(Ljava/nio/ByteBuffer;J)Lcom/isaigu/gymapp/wearable/vr/VrPose;

    move-result-object v5

    invoke-interface {v4, v5, v7, v8}, Lcom/isaigu/gymapp/wearable/vr/VrPoseSink;->onVrPose(Lcom/isaigu/gymapp/wearable/vr/VrPose;Ljava/net/InetAddress;I)V

    goto/16 :goto_6

    .line 329
    :pswitch_2c0
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sounds:Lcom/isaigu/gymapp/wearable/vr/VrSoundSink;

    .line 330
    const/16 v4, 0x48

    move/from16 v0, p2

    if-lt v0, v4, :cond_6

    if-eqz v5, :cond_6

    .line 331
    const/16 v4, 0x8

    new-array v13, v4, [F

    .line 332
    const/4 v4, 0x0

    :goto_2d1
    const/16 v6, 0x8

    if-ge v4, v6, :cond_2e6

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    mul-int/lit8 v7, v4, 0x4

    add-int/lit8 v7, v7, 0x20

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v6

    aput v6, v13, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2d1

    .line 334
    :cond_2e6
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->clock:Lcom/isaigu/gymapp/wearable/vr/VrClockSync;

    invoke-virtual {v4}, Lcom/isaigu/gymapp/wearable/vr/VrClockSync;->synced()Z

    move-result v4

    if-eqz v4, :cond_32f

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->clock:Lcom/isaigu/gymapp/wearable/vr/VrClockSync;

    invoke-virtual {v4, v10, v11}, Lcom/isaigu/gymapp/wearable/vr/VrClockSync;->toTablet(J)J

    move-result-wide v6

    .line 335
    :goto_2f8
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    const/16 v8, 0x18

    aget-byte v4, v4, v8

    and-int/lit16 v10, v4, 0xff

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v8, 0x1c

    invoke-virtual {v4, v8}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    int-to-long v8, v4

    const-wide v14, 0xffffffffL

    and-long v11, v8, v14

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v8, 0x40

    invoke-virtual {v4, v8}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v14

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v8, 0x44

    .line 336
    invoke-virtual {v4, v8}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v15

    move-wide/from16 v8, p3

    .line 335
    invoke-interface/range {v5 .. v15}, Lcom/isaigu/gymapp/wearable/vr/VrSoundSink;->onVrSound(JJIJ[FFF)V

    goto/16 :goto_6

    .line 334
    :cond_32f
    const-wide/32 v6, 0xe4e1c0

    sub-long v6, p3, v6

    goto :goto_2f8

    .line 340
    :pswitch_335
    const/16 v4, 0x40

    move/from16 v0, p2

    if-lt v0, v4, :cond_6

    move-object/from16 v0, p0

    invoke-direct {v0, v13}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->inOrder(I)Z

    move-result v4

    if-eqz v4, :cond_6

    move-object/from16 v8, p0

    move v9, v13

    move-wide/from16 v12, p3

    .line 341
    invoke-direct/range {v8 .. v13}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->onZoneHit(IJJ)V

    goto/16 :goto_6

    .line 345
    :pswitch_34d
    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-direct {v0, v12, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->onHeadset(II)V

    goto/16 :goto_6

    .line 348
    :pswitch_356
    const/16 v4, 0x1c

    move/from16 v0, p2

    if-lt v0, v4, :cond_6

    move-object/from16 v0, p0

    invoke-direct {v0, v13}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->inOrder(I)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 350
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    const/16 v5, 0x19

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    .line 351
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sink:Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    const/16 v7, 0x18

    aget-byte v6, v6, v7

    and-int/lit16 v6, v6, 0xff

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->clock:Lcom/isaigu/gymapp/wearable/vr/VrClockSync;

    invoke-virtual {v7}, Lcom/isaigu/gymapp/wearable/vr/VrClockSync;->synced()Z

    move-result v7

    if-eqz v7, :cond_38e

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->clock:Lcom/isaigu/gymapp/wearable/vr/VrClockSync;

    invoke-virtual {v7, v10, v11}, Lcom/isaigu/gymapp/wearable/vr/VrClockSync;->toTablet(J)J

    move-result-wide p3

    :cond_38e
    move-wide/from16 v0, p3

    invoke-interface {v5, v6, v4, v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;->onVrStop(IIJ)V

    .line 352
    const/4 v5, 0x2

    if-ne v4, v5, :cond_6

    .line 353
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput-boolean v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerUp:Z

    .line 354
    const-string v4, "XemsVr"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "link closed "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerApp:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sink:Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerApp:Ljava/lang/String;

    invoke-interface {v4, v5, v6}, Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;->onVrLink(ZLjava/lang/String;)V

    goto/16 :goto_6

    .line 301
    nop

    :pswitch_data_3c6
    .packed-switch 0x1
        :pswitch_1cd
        :pswitch_356
        :pswitch_1f7
        :pswitch_26e
        :pswitch_1cb
        :pswitch_335
        :pswitch_1cb
        :pswitch_2a2
        :pswitch_2c0
        :pswitch_34d
        :pswitch_34d
    .end packed-switch
.end method

.method private handleAux(Ljava/net/DatagramSocket;IIIJ)V
    .registers 22

    .prologue
    .line 369
    move-wide/from16 v0, p5

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxLastRxNs:J

    .line 370
    packed-switch p2, :pswitch_data_a0

    .line 397
    :cond_7
    :goto_7
    :pswitch_7
    return-void

    .line 372
    :pswitch_8
    const/16 v5, 0x81

    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxAddr:Ljava/net/InetAddress;

    iget v9, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxPort:I

    iget v10, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxSession:I

    move-object v3, p0

    move-object/from16 v4, p1

    move-wide/from16 v6, p5

    invoke-direct/range {v3 .. v10}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sendSmallTo(Ljava/net/DatagramSocket;IJLjava/net/InetAddress;II)V

    goto :goto_7

    .line 375
    :pswitch_19
    const/16 v2, 0x40

    move/from16 v0, p3

    if-lt v0, v2, :cond_7

    .line 376
    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxHaveSeq:Z

    if-eqz v2, :cond_29

    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxLastSeq:I

    sub-int v2, p4, v2

    if-lez v2, :cond_7

    .line 377
    :cond_29
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxHaveSeq:Z

    .line 378
    move/from16 v0, p4

    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxLastSeq:I

    .line 379
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v4

    move-object v2, p0

    move/from16 v3, p4

    move-wide/from16 v6, p5

    invoke-direct/range {v2 .. v7}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->onZoneHit(IJJ)V

    goto :goto_7

    .line 382
    :pswitch_41
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sounds:Lcom/isaigu/gymapp/wearable/vr/VrSoundSink;

    .line 383
    const/16 v2, 0x48

    move/from16 v0, p3

    if-lt v0, v2, :cond_7

    if-eqz v3, :cond_7

    .line 384
    const/16 v2, 0x8

    new-array v11, v2, [F

    .line 385
    const/4 v2, 0x0

    :goto_50
    const/16 v4, 0x8

    if-ge v2, v4, :cond_63

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    mul-int/lit8 v5, v2, 0x4

    add-int/lit8 v5, v5, 0x20

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v4

    aput v4, v11, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_50

    .line 387
    :cond_63
    const-wide/32 v4, 0xe4e1c0

    sub-long v4, p5, v4

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    const/16 v6, 0x18

    aget-byte v2, v2, v6

    and-int/lit16 v8, v2, 0xff

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v6, 0x1c

    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    int-to-long v6, v2

    const-wide v12, 0xffffffffL

    and-long v9, v6, v12

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v6, 0x40

    .line 388
    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v12

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v6, 0x44

    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v13

    move-wide/from16 v6, p5

    .line 387
    invoke-interface/range {v3 .. v13}, Lcom/isaigu/gymapp/wearable/vr/VrSoundSink;->onVrSound(JJIJ[FFF)V

    goto/16 :goto_7

    .line 393
    :pswitch_97
    move/from16 v0, p2

    move/from16 v1, p3

    invoke-direct {p0, v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->onHeadset(II)V

    goto/16 :goto_7

    .line 370
    :pswitch_data_a0
    .packed-switch 0x3
        :pswitch_8
        :pswitch_7
        :pswitch_7
        :pswitch_19
        :pswitch_7
        :pswitch_7
        :pswitch_41
        :pswitch_97
        :pswitch_97
    .end packed-switch
.end method

.method private helloName()Ljava/lang/String;
    .registers 6

    .prologue
    .line 363
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    const/16 v1, 0x1a

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x5d

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 364
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    const/16 v3, 0x1b

    const-string v4, "UTF-8"

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-direct {v1, v2, v3, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v1
.end method

.method private inOrder(I)Z
    .registers 6

    .prologue
    const/4 v0, 0x1

    .line 458
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->haveSeq:Z

    if-eqz v1, :cond_14

    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->lastSeq:I

    sub-int v1, p1, v1

    if-gtz v1, :cond_14

    .line 459
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->statReordered:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->statReordered:J

    .line 460
    const/4 v0, 0x0

    .line 464
    :goto_13
    return v0

    .line 462
    :cond_14
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->haveSeq:Z

    .line 463
    iput p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->lastSeq:I

    goto :goto_13
.end method

.method private linkDown()V
    .registers 7

    .prologue
    const/4 v3, 0x0

    .line 479
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerUp:Z

    .line 480
    const-string v0, "xems-bhaptics-spy"

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerApp:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxUp:Z

    if-nez v0, :cond_14

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->listenerTo:Ljava/net/InetSocketAddress;

    .line 481
    :cond_14
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxUp:Z

    .line 482
    const-string v0, "XemsVr"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "link down "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerApp:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 483
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sink:Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;

    const/4 v1, 0x3

    const/4 v2, 0x2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    invoke-interface {v0, v1, v2, v4, v5}, Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;->onVrStop(IIJ)V

    .line 484
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sink:Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerApp:Ljava/lang/String;

    invoke-interface {v0, v3, v1}, Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;->onVrLink(ZLjava/lang/String;)V

    .line 485
    return-void
.end method

.method private onHaptic(IJJ)V
    .registers 24

    .prologue
    .line 421
    .line 422
    const-wide/16 v12, -0x1

    .line 423
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->clock:Lcom/isaigu/gymapp/wearable/vr/VrClockSync;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/vr/VrClockSync;->synced()Z

    move-result v2

    if-eqz v2, :cond_32

    .line 424
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->clock:Lcom/isaigu/gymapp/wearable/vr/VrClockSync;

    move-wide/from16 v0, p2

    invoke-virtual {v2, v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrClockSync;->toTablet(J)J

    move-result-wide v10

    .line 425
    const-wide/16 v2, 0x0

    sub-long v4, p4, v10

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    .line 426
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->maxStaleNs:J

    cmp-long v2, v12, v2

    if-lez v2, :cond_34

    .line 427
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->statStale:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    move-object/from16 v0, p0

    iput-wide v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->statStale:J

    .line 441
    :goto_31
    return-void

    :cond_32
    move-wide/from16 v10, p4

    .line 431
    :cond_34
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    const/16 v3, 0x18

    aget-byte v2, v2, v3

    and-int/lit16 v3, v2, 0xff

    .line 432
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    const/16 v4, 0x19

    aget-byte v2, v2, v4

    and-int/lit16 v8, v2, 0xff

    .line 433
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v4, 0x1c

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v4

    .line 434
    const/4 v2, 0x0

    cmpl-float v2, v4, v2

    if-gtz v2, :cond_97

    const/4 v4, 0x0

    .line 436
    :cond_58
    :goto_58
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v5, 0x20

    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    int-to-long v6, v2

    const-wide v14, 0xffffffffL

    and-long v5, v6, v14

    .line 437
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v7, 0x24

    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v7

    .line 438
    move-object/from16 v0, p0

    iput-wide v12, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->statLastLatencyNs:J

    .line 439
    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->statHaptics:J

    const-wide/16 v16, 0x1

    add-long v14, v14, v16

    move-object/from16 v0, p0

    iput-wide v14, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->statHaptics:J

    .line 440
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sink:Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;

    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrHapticEvent;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerApp:Ljava/lang/String;

    move/from16 v9, p1

    invoke-direct/range {v2 .. v14}, Lcom/isaigu/gymapp/wearable/vr/VrHapticEvent;-><init>(IFJFIIJJLjava/lang/String;)V

    invoke-interface {v15, v2}, Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;->onVrHaptic(Lcom/isaigu/gymapp/wearable/vr/VrHapticEvent;)V

    goto :goto_31

    .line 435
    :cond_97
    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, v4, v2

    if-lez v2, :cond_58

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_58
.end method

.method private onHeadset(II)V
    .registers 11

    .prologue
    const/16 v7, 0x1c

    const/16 v5, 0x19

    const/16 v4, 0x18

    .line 406
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->headset:Lcom/isaigu/gymapp/wearable/vr/VrHeadsetSink;

    .line 407
    if-nez v0, :cond_b

    .line 418
    :cond_a
    :goto_a
    return-void

    .line 408
    :cond_b
    const-string v1, "UTF-8"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    .line 409
    const/16 v2, 0xb

    if-ne p1, v2, :cond_36

    .line 410
    const/16 v2, 0xa0

    if-lt p2, v2, :cond_a

    .line 411
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    aget-byte v2, v2, v5

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0x80

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 412
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    new-instance v4, Ljava/lang/String;

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    invoke-direct {v4, v5, v7, v2, v1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v0, v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrHeadsetSink;->onHeadsetNow(ILjava/lang/String;)V

    goto :goto_a

    .line 414
    :cond_36
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v3, 0x1a

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v2

    const v3, 0xffff

    and-int/2addr v2, v3

    add-int/lit8 v3, p2, -0x1c

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 415
    if-ltz v2, :cond_a

    .line 416
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    new-instance v5, Ljava/lang/String;

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    invoke-direct {v5, v6, v7, v2, v1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v0, v3, v4, v5}, Lcom/isaigu/gymapp/wearable/vr/VrHeadsetSink;->onHeadsetApps(IILjava/lang/String;)V

    goto :goto_a
.end method

.method private onZoneHit(IJJ)V
    .registers 16

    .prologue
    .line 444
    iget-object v9, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->zones:Lcom/isaigu/gymapp/wearable/vr/VrZoneSink;

    .line 445
    if-nez v9, :cond_5

    .line 454
    :goto_4
    return-void

    .line 447
    :cond_5
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    const/16 v1, 0x1c

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x20

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 448
    new-array v3, v1, [I

    .line 449
    const/4 v0, 0x0

    :goto_16
    if-ge v0, v1, :cond_2b

    .line 450
    const/16 v2, 0x64

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    add-int/lit8 v5, v0, 0x20

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    aput v2, v3, v0

    .line 449
    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    .line 452
    :cond_2b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->clock:Lcom/isaigu/gymapp/wearable/vr/VrClockSync;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/vr/VrClockSync;->synced()Z

    move-result v0

    if-eqz v0, :cond_60

    const-wide/16 v0, 0x0

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->clock:Lcom/isaigu/gymapp/wearable/vr/VrClockSync;

    invoke-virtual {v2, p2, p3}, Lcom/isaigu/gymapp/wearable/vr/VrClockSync;->toTablet(J)J

    move-result-wide v4

    sub-long v4, p4, v4

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    .line 453
    :goto_41
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrZoneHit;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    const/16 v2, 0x18

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxb:Ljava/nio/ByteBuffer;

    const/16 v4, 0x1a

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v2

    const v4, 0xffff

    and-int/2addr v2, v4

    move-wide v4, p4

    move v6, p1

    invoke-direct/range {v0 .. v8}, Lcom/isaigu/gymapp/wearable/vr/VrZoneHit;-><init>(II[IJIJ)V

    invoke-interface {v9, v0}, Lcom/isaigu/gymapp/wearable/vr/VrZoneSink;->onVrZoneHit(Lcom/isaigu/gymapp/wearable/vr/VrZoneHit;)V

    goto :goto_4

    .line 452
    :cond_60
    const-wide/16 v7, -0x1

    goto :goto_41
.end method

.method private releaseWifi()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 546
    :try_start_1
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->release()V

    .line 547
    :cond_12
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->mcLock:Landroid/net/wifi/WifiManager$MulticastLock;

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->mcLock:Landroid/net/wifi/WifiManager$MulticastLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->mcLock:Landroid/net/wifi/WifiManager$MulticastLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->release()V
    :try_end_23
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_23} :catch_28

    .line 550
    :cond_23
    :goto_23
    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    .line 551
    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->mcLock:Landroid/net/wifi/WifiManager$MulticastLock;

    .line 552
    return-void

    .line 548
    :catch_28
    move-exception v0

    goto :goto_23
.end method

.method private sendSmall(Ljava/net/DatagramSocket;IJ)V
    .registers 14

    .prologue
    .line 488
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerAddr:Ljava/net/InetAddress;

    iget v7, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerPort:I

    iget v8, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerSession:I

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    invoke-direct/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sendSmallTo(Ljava/net/DatagramSocket;IJLjava/net/InetAddress;II)V

    .line 489
    return-void
.end method

.method private sendSmallTo(Ljava/net/DatagramSocket;IJLjava/net/InetAddress;II)V
    .registers 13

    .prologue
    const/4 v3, 0x0

    .line 492
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->txb:Ljava/nio/ByteBuffer;

    const v1, 0x48525658    # 215385.38f

    invoke-virtual {v0, v3, v1}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 493
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->tx:[B

    const/4 v1, 0x4

    const/4 v2, 0x1

    aput-byte v2, v0, v1

    .line 494
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->tx:[B

    const/4 v1, 0x5

    int-to-byte v2, p2

    aput-byte v2, v0, v1

    .line 495
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->txb:Ljava/nio/ByteBuffer;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, v3}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    .line 496
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->txb:Ljava/nio/ByteBuffer;

    const/16 v1, 0x8

    invoke-virtual {v0, v1, p7}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 497
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->txb:Ljava/nio/ByteBuffer;

    const/16 v1, 0xc

    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->txSeq:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->txSeq:I

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 498
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->txb:Ljava/nio/ByteBuffer;

    const/16 v1, 0x10

    invoke-virtual {v0, v1, p3, p4}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    .line 499
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->txp:Ljava/net/DatagramPacket;

    invoke-virtual {v0, p5}, Ljava/net/DatagramPacket;->setAddress(Ljava/net/InetAddress;)V

    .line 500
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->txp:Ljava/net/DatagramPacket;

    invoke-virtual {v0, p6}, Ljava/net/DatagramPacket;->setPort(I)V

    .line 502
    :try_start_40
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->txp:Ljava/net/DatagramPacket;

    invoke-virtual {p1, v0}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_45} :catch_46

    .line 506
    :cond_45
    :goto_45
    return-void

    .line 503
    :catch_46
    move-exception v0

    .line 504
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->running:Z

    if-eqz v1, :cond_45

    const-string v1, "XemsVr"

    const-string v2, "send"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_45
.end method

.method private sendState(Ljava/net/DatagramSocket;Lcom/isaigu/gymapp/wearable/vr/VrControlSink;Ljava/net/InetAddress;IIJ)V
    .registers 12

    .prologue
    const/4 v3, 0x0

    .line 509
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stxb:Ljava/nio/ByteBuffer;

    const v1, 0x48525658    # 215385.38f

    invoke-virtual {v0, v3, v1}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 510
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stx:[B

    const/4 v1, 0x4

    const/4 v2, 0x1

    aput-byte v2, v0, v1

    .line 511
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stx:[B

    const/4 v1, 0x5

    const/16 v2, -0x7d

    aput-byte v2, v0, v1

    .line 512
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stxb:Ljava/nio/ByteBuffer;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, v3}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    .line 513
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stxb:Ljava/nio/ByteBuffer;

    const/16 v1, 0x8

    invoke-virtual {v0, v1, p5}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 514
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stxb:Ljava/nio/ByteBuffer;

    const/16 v1, 0xc

    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->txSeq:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->txSeq:I

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 515
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stxb:Ljava/nio/ByteBuffer;

    const/16 v1, 0x10

    invoke-virtual {v0, v1, p6, p7}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    .line 516
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stxb:Ljava/nio/ByteBuffer;

    const/16 v1, 0x18

    invoke-interface {p2, v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrControlSink;->fillState(Ljava/nio/ByteBuffer;I)V

    .line 517
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stxp:Ljava/net/DatagramPacket;

    invoke-virtual {v0, p3}, Ljava/net/DatagramPacket;->setAddress(Ljava/net/InetAddress;)V

    .line 518
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stxp:Ljava/net/DatagramPacket;

    invoke-virtual {v0, p4}, Ljava/net/DatagramPacket;->setPort(I)V

    .line 520
    :try_start_48
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stxp:Ljava/net/DatagramPacket;

    invoke-virtual {p1, v0}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_48 .. :try_end_4d} :catch_4e

    .line 524
    :cond_4d
    :goto_4d
    return-void

    .line 521
    :catch_4e
    move-exception v0

    .line 522
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->running:Z

    if-eqz v1, :cond_4d

    const-string v1, "XemsVr"

    const-string v2, "send state"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4d
.end method


# virtual methods
.method public droppedReordered()J
    .registers 3

    .prologue
    .line 195
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->statReordered:J

    return-wide v0
.end method

.method public droppedStale()J
    .registers 3

    .prologue
    .line 191
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->statStale:J

    return-wide v0
.end method

.method public haptics()J
    .registers 3

    .prologue
    .line 187
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->statHaptics:J

    return-wide v0
.end method

.method public isLinked()Z
    .registers 2

    .prologue
    .line 183
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerUp:Z

    return v0
.end method

.method public lastLatencyNs()J
    .registers 3

    .prologue
    .line 200
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->statLastLatencyNs:J

    return-wide v0
.end method

.method public listener()Ljava/net/InetSocketAddress;
    .registers 2

    .prologue
    .line 136
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->listenerTo:Ljava/net/InetSocketAddress;

    return-object v0
.end method

.method public rttNs()J
    .registers 3

    .prologue
    .line 204
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->statRttNs:J

    return-wide v0
.end method

.method public run()V
    .registers 11

    .prologue
    const-wide v8, 0x12a05f200L

    .line 210
    const/16 v0, -0x13

    :try_start_7
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_a} :catch_9c

    .line 213
    :goto_a
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->socket:Ljava/net/DatagramSocket;

    .line 214
    :goto_c
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->running:Z

    if-eqz v0, :cond_94

    .line 215
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 216
    iget-boolean v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerUp:Z

    if-eqz v3, :cond_23

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->lastRxNs:J

    sub-long v4, v0, v4

    cmp-long v3, v4, v8

    if-lez v3, :cond_23

    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->linkDown()V

    .line 217
    :cond_23
    iget-boolean v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxUp:Z

    if-eqz v3, :cond_32

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxLastRxNs:J

    sub-long v4, v0, v4

    cmp-long v3, v4, v8

    if-lez v3, :cond_32

    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->auxDown()V

    .line 218
    :cond_32
    iget-boolean v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerUp:Z

    if-eqz v3, :cond_47

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->nextPingNs:J

    cmp-long v3, v0, v4

    if-ltz v3, :cond_47

    .line 219
    const/16 v3, 0x82

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sendSmall(Ljava/net/DatagramSocket;IJ)V

    .line 220
    const-wide/32 v4, 0xee6b280

    add-long/2addr v0, v4

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->nextPingNs:J

    .line 222
    :cond_47
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerUp:Z

    if-eqz v0, :cond_84

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->nextPingNs:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long/2addr v0, v4

    .line 224
    :goto_52
    const-wide/16 v4, 0x1

    const-wide/32 v6, 0xf4240

    :try_start_57
    div-long/2addr v0, v6

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    invoke-virtual {v2, v0}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    .line 225
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxp:Ljava/net/DatagramPacket;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rx:[B

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/net/DatagramPacket;->setLength(I)V

    .line 226
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxp:Ljava/net/DatagramPacket;

    invoke-virtual {v2, v0}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V
    :try_end_6d
    .catch Ljava/net/SocketTimeoutException; {:try_start_57 .. :try_end_6d} :catch_9f
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_6d} :catch_88

    .line 234
    :try_start_6d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->rxp:Ljava/net/DatagramPacket;

    invoke-virtual {v0}, Ljava/net/DatagramPacket;->getLength()I

    move-result v0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    invoke-direct {p0, v2, v0, v4, v5}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->handle(Ljava/net/DatagramSocket;IJ)V
    :try_end_7a
    .catch Ljava/lang/RuntimeException; {:try_start_6d .. :try_end_7a} :catch_7b

    goto :goto_c

    .line 235
    :catch_7b
    move-exception v0

    .line 236
    const-string v1, "XemsVr"

    const-string v3, "dispatch"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_c

    .line 222
    :cond_84
    const-wide/32 v0, 0x3b9aca00

    goto :goto_52

    .line 229
    :catch_88
    move-exception v0

    .line 230
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->running:Z

    if-eqz v1, :cond_94

    const-string v1, "XemsVr"

    const-string v2, "receive"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 239
    :cond_94
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->peerUp:Z

    if-eqz v0, :cond_9b

    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->linkDown()V

    .line 240
    :cond_9b
    return-void

    .line 211
    :catch_9c
    move-exception v0

    goto/16 :goto_a

    .line 227
    :catch_9f
    move-exception v0

    goto/16 :goto_c
.end method

.method public sendRaw([BLjava/net/InetAddress;I)V
    .registers 7

    .prologue
    .line 141
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->socket:Ljava/net/DatagramSocket;

    .line 142
    if-eqz v0, :cond_a

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->running:Z

    if-eqz v1, :cond_a

    if-nez p2, :cond_b

    .line 148
    :cond_a
    :goto_a
    return-void

    .line 144
    :cond_b
    :try_start_b
    new-instance v1, Ljava/net/DatagramPacket;

    array-length v2, p1

    invoke-direct {v1, p1, v2, p2, p3}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    invoke-virtual {v0, v1}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_a

    .line 145
    :catch_15
    move-exception v0

    .line 146
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->running:Z

    if-eqz v1, :cond_a

    const-string v1, "XemsVr"

    const-string v2, "send cmd"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_a
.end method

.method public setControl(Lcom/isaigu/gymapp/wearable/vr/VrControlSink;)V
    .registers 2

    .prologue
    .line 111
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->control:Lcom/isaigu/gymapp/wearable/vr/VrControlSink;

    .line 112
    return-void
.end method

.method public setHeadsetSink(Lcom/isaigu/gymapp/wearable/vr/VrHeadsetSink;)V
    .registers 2

    .prologue
    .line 131
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->headset:Lcom/isaigu/gymapp/wearable/vr/VrHeadsetSink;

    .line 132
    return-void
.end method

.method public setPoseSink(Lcom/isaigu/gymapp/wearable/vr/VrPoseSink;)V
    .registers 2

    .prologue
    .line 121
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->poses:Lcom/isaigu/gymapp/wearable/vr/VrPoseSink;

    .line 122
    return-void
.end method

.method public setSoundSink(Lcom/isaigu/gymapp/wearable/vr/VrSoundSink;)V
    .registers 2

    .prologue
    .line 126
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sounds:Lcom/isaigu/gymapp/wearable/vr/VrSoundSink;

    .line 127
    return-void
.end method

.method public setViewSink(Lcom/isaigu/gymapp/wearable/vr/VrViewSink;)V
    .registers 2

    .prologue
    .line 116
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->views:Lcom/isaigu/gymapp/wearable/vr/VrViewSink;

    .line 117
    return-void
.end method

.method public setZoneSink(Lcom/isaigu/gymapp/wearable/vr/VrZoneSink;)V
    .registers 2

    .prologue
    .line 107
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->zones:Lcom/isaigu/gymapp/wearable/vr/VrZoneSink;

    .line 108
    return-void
.end method

.method public declared-synchronized start()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/SocketException;
        }
    .end annotation

    .prologue
    .line 151
    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->running:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_40

    if-eqz v0, :cond_7

    .line 166
    :goto_5
    monitor-exit p0

    return-void

    .line 152
    :cond_7
    :try_start_7
    new-instance v0, Ljava/net/DatagramSocket;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/net/DatagramSocket;-><init>(Ljava/net/SocketAddress;)V

    .line 153
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/DatagramSocket;->setReuseAddress(Z)V

    .line 154
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/DatagramSocket;->setBroadcast(Z)V

    .line 155
    const/high16 v1, 0x10000

    invoke-virtual {v0, v1}, Ljava/net/DatagramSocket;->setReceiveBufferSize(I)V
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_40

    .line 157
    const/16 v1, 0xb8

    :try_start_1c
    invoke-virtual {v0, v1}, Ljava/net/DatagramSocket;->setTrafficClass(I)V
    :try_end_1f
    .catch Ljava/net/SocketException; {:try_start_1c .. :try_end_1f} :catch_43
    .catchall {:try_start_1c .. :try_end_1f} :catchall_40

    .line 160
    :goto_1f
    :try_start_1f
    new-instance v1, Ljava/net/InetSocketAddress;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->port:I

    invoke-direct {v1, v2}, Ljava/net/InetSocketAddress;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/net/DatagramSocket;->bind(Ljava/net/SocketAddress;)V

    .line 161
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->socket:Ljava/net/DatagramSocket;

    .line 162
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->acquireWifi()V

    .line 163
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->running:Z

    .line 164
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "xems-vr-rx"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->thread:Ljava/lang/Thread;

    .line 165
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_3f
    .catchall {:try_start_1f .. :try_end_3f} :catchall_40

    goto :goto_5

    .line 151
    :catchall_40
    move-exception v0

    monitor-exit p0

    throw v0

    .line 158
    :catch_43
    move-exception v1

    goto :goto_1f
.end method

.method public declared-synchronized stop()V
    .registers 5

    .prologue
    .line 169
    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->running:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_23

    if-nez v0, :cond_7

    .line 180
    :goto_5
    monitor-exit p0

    return-void

    .line 170
    :cond_7
    const/4 v0, 0x0

    :try_start_8
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->running:Z

    .line 171
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->socket:Ljava/net/DatagramSocket;

    .line 172
    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V
    :try_end_11
    .catchall {:try_start_8 .. :try_end_11} :catchall_23

    .line 174
    :cond_11
    :try_start_11
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->thread:Ljava/lang/Thread;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->thread:Ljava/lang/Thread;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v2, v3}, Ljava/lang/Thread;->join(J)V
    :try_end_1c
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_1c} :catch_26
    .catchall {:try_start_11 .. :try_end_1c} :catchall_23

    .line 178
    :cond_1c
    :goto_1c
    const/4 v0, 0x0

    :try_start_1d
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->thread:Ljava/lang/Thread;

    .line 179
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->releaseWifi()V
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_23

    goto :goto_5

    .line 169
    :catchall_23
    move-exception v0

    monitor-exit p0

    throw v0

    .line 175
    :catch_26
    move-exception v0

    .line 176
    :try_start_27
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_2e
    .catchall {:try_start_27 .. :try_end_2e} :catchall_23

    goto :goto_1c
.end method
