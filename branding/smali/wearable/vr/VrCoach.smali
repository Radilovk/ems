.class public final Lcom/isaigu/gymapp/wearable/vr/VrCoach;
.super Ljava/lang/Object;
.source "VrCoach.java"

# interfaces
.implements Lcom/isaigu/gymapp/wearable/vr/VrViewSink;
.implements Lcom/isaigu/gymapp/wearable/vr/VrPoseSink;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/vr/VrCoach$OnLink;,
        Lcom/isaigu/gymapp/wearable/vr/VrCoach$Send;
    }
.end annotation


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final NEW_LINK_MS:J = 0xea60L

.field private static final RESEND_MAX:I = 0x6

.field private static final RESEND_MS:J = 0x96L

.field static final STALE_MS:J = 0x7d0L

.field private static final TWIN:Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;

.field private static final UTF8:Ljava/nio/charset/Charset;

.field private static activity:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile gameAddr:Ljava/net/InetAddress;

.field private static volatile gamePort:I

.field private static volatile last:Lcom/isaigu/gymapp/wearable/vr/VrView;

.field private static volatile layerAddr:Ljava/net/InetAddress;

.field private static volatile layerPort:I

.field private static nextId:I

.field private static volatile openedThisLink:Z

.field private static pending:[B

.field private static pendingAt:J

.field private static pendingId:J

.field private static pendingTries:I

.field private static volatile receiver:Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

.field private static tx:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .prologue
    .line 37
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->UTF8:Ljava/nio/charset/Charset;

    .line 38
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->MAIN:Landroid/os/Handler;

    .line 44
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->activity:Ljava/lang/ref/WeakReference;

    .line 50
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->TWIN:Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;

    .line 53
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0x3fffffff

    and-long/2addr v0, v2

    long-to-int v0, v0

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nextId:I

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->receiver:Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

    return-object v0
.end method

.method static declared-synchronized bind(Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 63
    const-class v1, Lcom/isaigu/gymapp/wearable/vr/VrCoach;

    monitor-enter v1

    :try_start_3
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->receiver:Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

    .line 64
    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_12

    .line 65
    new-instance v0, Ljava/lang/ref/WeakReference;

    check-cast p1, Landroid/app/Activity;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->activity:Ljava/lang/ref/WeakReference;
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_14

    .line 67
    :cond_12
    monitor-exit v1

    return-void

    .line 63
    :catchall_14
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static buzz(II)Z
    .registers 8

    .prologue
    .line 173
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->layerAddr:Ljava/net/InetAddress;

    .line 174
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->receiver:Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

    .line 175
    if-eqz v0, :cond_e

    if-eqz v1, :cond_e

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isLinked()Z

    move-result v1

    if-nez v1, :cond_10

    .line 176
    :cond_e
    const/4 v0, 0x0

    .line 180
    :goto_f
    return v0

    .line 178
    :cond_10
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->txHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrCoach$Send;

    const/16 v3, 0xa0

    const/16 v4, 0x8c

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {p0, p1, v3, v4, v5}, Lcom/isaigu/gymapp/wearable/vr/VrPose;->buzzPacket(IIIIF)[B

    move-result-object v3

    sget v4, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->layerPort:I

    invoke-direct {v2, v3, v0, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoach$Send;-><init>([BLjava/net/InetAddress;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 179
    const-string v0, "vr"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "coach buzz hand "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00d7"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/WearableBleDiagLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    const/4 v0, 0x1

    goto :goto_f
.end method

.method public static ceiling()I
    .registers 1

    .prologue
    .line 280
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isDriving()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->getCeiling()I

    move-result v0

    :goto_a
    return v0

    :cond_b
    const/4 v0, -0x1

    goto :goto_a
.end method

.method public static centreTwin()Z
    .registers 1

    .prologue
    .line 161
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->layerOnly()Z

    move-result v0

    if-nez v0, :cond_8

    .line 162
    const/4 v0, 0x0

    .line 165
    :goto_7
    return v0

    .line 164
    :cond_8
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->TWIN:Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->recentre()V

    .line 165
    const/4 v0, 0x1

    goto :goto_7
.end method

.method public static emsPlayPause()V
    .registers 3

    .prologue
    .line 258
    :try_start_0
    invoke-static {}, Lcom/isaigu/gymapp/ai/AiSession;->getEngine()Lcom/isaigu/gymapp/ai/AiEngine;

    move-result-object v0

    .line 259
    invoke-static {}, Lcom/isaigu/gymapp/ai/AiSession;->getStage()Lcom/isaigu/gymapp/ai/AiSession$Stage;

    move-result-object v1

    sget-object v2, Lcom/isaigu/gymapp/ai/AiSession$Stage;->RUNNING:Lcom/isaigu/gymapp/ai/AiSession$Stage;

    if-ne v1, v2, :cond_32

    if-eqz v0, :cond_32

    .line 260
    invoke-virtual {v0}, Lcom/isaigu/gymapp/ai/AiEngine;->getState()Lcom/isaigu/gymapp/ai/AiEngine$State;

    move-result-object v1

    sget-object v2, Lcom/isaigu/gymapp/ai/AiEngine$State;->REST:Lcom/isaigu/gymapp/ai/AiEngine$State;

    if-ne v1, v2, :cond_27

    invoke-virtual {v0}, Lcom/isaigu/gymapp/ai/AiEngine;->isRestReady()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 261
    invoke-static {}, Lcom/isaigu/gymapp/ai/AiSession;->continueBlock()V

    .line 268
    :goto_1f
    const-string v0, "vr"

    const-string v1, "coach ems play/pause"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/WearableBleDiagLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    :goto_26
    return-void

    .line 263
    :cond_27
    invoke-static {}, Lcom/isaigu/gymapp/ai/AiSession;->togglePause()V
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_2a} :catch_2b

    goto :goto_1f

    .line 269
    :catch_2b
    move-exception v0

    .line 270
    const-string v1, "VrCoach.ems"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_26

    .line 266
    :cond_32
    const/4 v0, 0x0

    :try_start_33
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsPanel;->press(I)Z
    :try_end_36
    .catch Ljava/lang/Throwable; {:try_start_33 .. :try_end_36} :catch_2b

    goto :goto_1f
.end method

.method public static emsRunning()Z
    .registers 3

    .prologue
    .line 248
    invoke-static {}, Lcom/isaigu/gymapp/ai/AiSession;->getEngine()Lcom/isaigu/gymapp/ai/AiEngine;

    move-result-object v0

    .line 249
    invoke-static {}, Lcom/isaigu/gymapp/ai/AiSession;->getStage()Lcom/isaigu/gymapp/ai/AiSession$Stage;

    move-result-object v1

    sget-object v2, Lcom/isaigu/gymapp/ai/AiSession$Stage;->RUNNING:Lcom/isaigu/gymapp/ai/AiSession$Stage;

    if-ne v1, v2, :cond_22

    if-eqz v0, :cond_22

    .line 250
    invoke-virtual {v0}, Lcom/isaigu/gymapp/ai/AiEngine;->getState()Lcom/isaigu/gymapp/ai/AiEngine$State;

    move-result-object v1

    sget-object v2, Lcom/isaigu/gymapp/ai/AiEngine$State;->RUN:Lcom/isaigu/gymapp/ai/AiEngine$State;

    if-eq v1, v2, :cond_1e

    invoke-virtual {v0}, Lcom/isaigu/gymapp/ai/AiEngine;->getState()Lcom/isaigu/gymapp/ai/AiEngine$State;

    move-result-object v0

    sget-object v1, Lcom/isaigu/gymapp/ai/AiEngine$State;->STIM_PAUSE:Lcom/isaigu/gymapp/ai/AiEngine$State;

    if-ne v0, v1, :cond_20

    :cond_1e
    const/4 v0, 0x1

    .line 252
    :goto_1f
    return v0

    .line 250
    :cond_20
    const/4 v0, 0x0

    goto :goto_1f

    .line 252
    :cond_22
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsPanel;->isRunning()Z

    move-result v0

    goto :goto_1f
.end method

.method public static layerOnly()Z
    .registers 1

    .prologue
    .line 155
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->view()Lcom/isaigu/gymapp/wearable/vr/VrView;

    move-result-object v0

    .line 156
    if-eqz v0, :cond_c

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->layer:Z

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method public static linked()Z
    .registers 1

    .prologue
    .line 83
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->view()Lcom/isaigu/gymapp/wearable/vr/VrView;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public static mark(II)Z
    .registers 6

    .prologue
    const v1, 0xffff

    .line 231
    and-int v0, p0, v1

    and-int/2addr v1, p1

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    .line 232
    const/16 v1, 0x9

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v1, v2, v0, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->send(IIILjava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static nowMs()J
    .registers 4

    .prologue
    .line 87
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    return-wide v0
.end method

.method static onLink()V
    .registers 2

    .prologue
    .line 287
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->openedThisLink:Z

    if-nez v0, :cond_10

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->isShown()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->isShown()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 296
    :cond_10
    :goto_10
    return-void

    .line 290
    :cond_11
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 291
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_10

    invoke-virtual {v0}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v1

    if-eqz v1, :cond_10

    .line 294
    const/4 v1, 0x1

    sput-boolean v1, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->openedThisLink:Z

    .line 295
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->open(Landroid/app/Activity;)V

    goto :goto_10
.end method

.method public static say(Ljava/lang/String;)Z
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 226
    const/4 v0, 0x6

    invoke-static {v0, v1, v1, p0}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->send(IIILjava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static send(IIILjava/lang/String;)Z
    .registers 14

    .prologue
    .line 187
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->view()Lcom/isaigu/gymapp/wearable/vr/VrView;

    move-result-object v0

    .line 188
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->gameAddr:Ljava/net/InetAddress;

    .line 189
    if-eqz v0, :cond_12

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->layer:Z

    if-nez v0, :cond_12

    if-eqz v4, :cond_12

    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->receiver:Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

    if-nez v0, :cond_14

    .line 190
    :cond_12
    const/4 v0, 0x0

    .line 222
    :goto_13
    return v0

    .line 192
    :cond_14
    if-nez p3, :cond_30

    const/4 v0, 0x0

    new-array v0, v0, [B

    .line 193
    :goto_19
    array-length v1, v0

    const/16 v2, 0x3f

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 194
    :goto_20
    if-lez v1, :cond_37

    array-length v2, v0

    if-ge v1, v2, :cond_37

    aget-byte v2, v0, v1

    and-int/lit16 v2, v2, 0xc0

    const/16 v3, 0x80

    if-ne v2, v3, :cond_37

    add-int/lit8 v1, v1, -0x1

    goto :goto_20

    .line 192
    :cond_30
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {p3, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    goto :goto_19

    .line 195
    :cond_37
    const/16 v2, 0x64

    new-array v5, v2, [B

    .line 196
    invoke-static {v5}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 198
    const-class v7, Lcom/isaigu/gymapp/wearable/vr/VrCoach;

    monitor-enter v7

    .line 199
    :try_start_48
    sget v2, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nextId:I

    add-int/lit8 v3, v2, 0x1

    sput v3, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nextId:I

    int-to-long v2, v2

    const-wide v8, 0xffffffffL

    and-long/2addr v2, v8

    .line 200
    const-wide/16 v8, 0x0

    cmp-long v8, v2, v8

    if-nez v8, :cond_68

    sget v2, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nextId:I

    add-int/lit8 v3, v2, 0x1

    sput v3, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nextId:I

    int-to-long v2, v2

    const-wide v8, 0xffffffffL

    and-long/2addr v2, v8

    .line 201
    :cond_68
    monitor-exit v7
    :try_end_69
    .catchall {:try_start_48 .. :try_end_69} :catchall_11b

    .line 202
    const/4 v7, 0x0

    const v8, 0x48525658    # 215385.38f

    invoke-virtual {v6, v7, v8}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 203
    const/4 v7, 0x4

    const/4 v8, 0x1

    aput-byte v8, v5, v7

    .line 204
    const/4 v7, 0x5

    const/16 v8, -0x7c

    aput-byte v8, v5, v7

    .line 205
    const/16 v7, 0x8

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 206
    const/16 v7, 0xc

    long-to-int v8, v2

    invoke-virtual {v6, v7, v8}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 207
    const/16 v7, 0x10

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    invoke-virtual {v6, v7, v8, v9}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    .line 208
    const/16 v7, 0x18

    int-to-byte v8, p0

    aput-byte v8, v5, v7

    .line 209
    const/16 v7, 0x19

    int-to-byte v8, p1

    aput-byte v8, v5, v7

    .line 210
    const/16 v7, 0x1c

    long-to-int v8, v2

    invoke-virtual {v6, v7, v8}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 211
    const/16 v7, 0x20

    invoke-virtual {v6, v7, p2}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 212
    const/16 v6, 0x24

    int-to-byte v7, v1

    aput-byte v7, v5, v6

    .line 213
    const/4 v6, 0x0

    const/16 v7, 0x25

    invoke-static {v0, v6, v5, v7, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 214
    const-class v6, Lcom/isaigu/gymapp/wearable/vr/VrCoach;

    monitor-enter v6

    .line 215
    :try_start_b1
    sput-object v5, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->pending:[B

    .line 216
    sput-wide v2, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->pendingId:J

    .line 217
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nowMs()J

    move-result-wide v2

    sput-wide v2, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->pendingAt:J

    .line 218
    const/4 v0, 0x0

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->pendingTries:I

    .line 219
    monitor-exit v6
    :try_end_bf
    .catchall {:try_start_b1 .. :try_end_bf} :catchall_11e

    .line 220
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->txHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrCoach$Send;

    sget v3, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->gamePort:I

    invoke-direct {v2, v5, v4, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoach$Send;-><init>([BLjava/net/InetAddress;I)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 221
    const-string v2, "vr"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "coach cmd "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    if-lez v1, :cond_121

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " \u00ab"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00bb"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_10d
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/wearable/WearableBleDiagLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    const/4 v0, 0x1

    goto/16 :goto_13

    .line 201
    :catchall_11b
    move-exception v0

    :try_start_11c
    monitor-exit v7
    :try_end_11d
    .catchall {:try_start_11c .. :try_end_11d} :catchall_11b

    throw v0

    .line 219
    :catchall_11e
    move-exception v0

    :try_start_11f
    monitor-exit v6
    :try_end_120
    .catchall {:try_start_11f .. :try_end_120} :catchall_11e

    throw v0

    .line 221
    :cond_121
    const-string v0, ""

    goto :goto_10d
.end method

.method public static strength(I)V
    .registers 3

    .prologue
    .line 276
    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Lcom/isaigu/gymapp/wearable/vr/VrControl;->apply(III)V

    .line 277
    return-void
.end method

.method private static declared-synchronized txHandler()Landroid/os/Handler;
    .registers 3

    .prologue
    .line 236
    const-class v1, Lcom/isaigu/gymapp/wearable/vr/VrCoach;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->tx:Landroid/os/Handler;

    if-nez v0, :cond_1c

    .line 237
    new-instance v0, Landroid/os/HandlerThread;

    const-string v2, "xems-vr-coach-tx"

    invoke-direct {v0, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 238
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 239
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->tx:Landroid/os/Handler;

    .line 241
    :cond_1c
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->tx:Landroid/os/Handler;
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_20

    monitor-exit v1

    return-object v0

    .line 236
    :catchall_20
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static declared-synchronized unbind()V
    .registers 2

    .prologue
    .line 70
    const-class v1, Lcom/isaigu/gymapp/wearable/vr/VrCoach;

    monitor-enter v1

    const/4 v0, 0x0

    :try_start_4
    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->receiver:Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

    .line 71
    const/4 v0, 0x0

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->last:Lcom/isaigu/gymapp/wearable/vr/VrView;
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_b

    .line 72
    monitor-exit v1

    return-void

    .line 70
    :catchall_b
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static view()Lcom/isaigu/gymapp/wearable/vr/VrView;
    .registers 6

    .prologue
    .line 78
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->last:Lcom/isaigu/gymapp/wearable/vr/VrView;

    .line 79
    if-eqz v0, :cond_12

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nowMs()J

    move-result-wide v2

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->atMs:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x7d0

    cmp-long v1, v2, v4

    if-gez v1, :cond_12

    :goto_11
    return-object v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method


# virtual methods
.method public onVrPose(Lcom/isaigu/gymapp/wearable/vr/VrPose;Ljava/net/InetAddress;I)V
    .registers 10

    .prologue
    .line 131
    sput-object p2, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->layerAddr:Ljava/net/InetAddress;

    .line 132
    sput p3, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->layerPort:I

    .line 133
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->last:Lcom/isaigu/gymapp/wearable/vr/VrView;

    .line 134
    if-eqz v0, :cond_19

    iget-boolean v1, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->layer:Z

    if-nez v1, :cond_19

    iget-wide v2, p1, Lcom/isaigu/gymapp/wearable/vr/VrPose;->atMs:J

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->atMs:J

    sub-long v0, v2, v0

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    if-gez v0, :cond_19

    .line 151
    :cond_18
    :goto_18
    return-void

    .line 137
    :cond_19
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->TWIN:Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/wearable/vr/VrPoseTwin;->toView(Lcom/isaigu/gymapp/wearable/vr/VrPose;)Lcom/isaigu/gymapp/wearable/vr/VrView;

    move-result-object v0

    .line 138
    if-eqz v0, :cond_18

    .line 141
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->linked()Z

    move-result v1

    .line 142
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->last:Lcom/isaigu/gymapp/wearable/vr/VrView;

    .line 143
    if-eqz v2, :cond_36

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->atMs:J

    iget-wide v2, v2, Lcom/isaigu/gymapp/wearable/vr/VrView;->atMs:J

    sub-long v2, v4, v2

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-lez v2, :cond_39

    .line 144
    :cond_36
    const/4 v2, 0x0

    sput-boolean v2, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->openedThisLink:Z

    .line 146
    :cond_39
    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->last:Lcom/isaigu/gymapp/wearable/vr/VrView;

    .line 147
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrBox;->onPose(Lcom/isaigu/gymapp/wearable/vr/VrView;)V

    .line 148
    if-nez v1, :cond_18

    .line 149
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrCoach$OnLink;

    invoke-direct {v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoach$OnLink;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_18
.end method

.method public onVrView(Lcom/isaigu/gymapp/wearable/vr/VrView;Ljava/net/InetAddress;I)V
    .registers 12

    .prologue
    const/4 v0, 0x0

    .line 94
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->linked()Z

    move-result v1

    .line 95
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->last:Lcom/isaigu/gymapp/wearable/vr/VrView;

    .line 96
    if-eqz v2, :cond_16

    iget-wide v4, p1, Lcom/isaigu/gymapp/wearable/vr/VrView;->atMs:J

    iget-wide v2, v2, Lcom/isaigu/gymapp/wearable/vr/VrView;->atMs:J

    sub-long v2, v4, v2

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-lez v2, :cond_19

    .line 97
    :cond_16
    const/4 v2, 0x0

    sput-boolean v2, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->openedThisLink:Z

    .line 99
    :cond_19
    sput-object p1, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->last:Lcom/isaigu/gymapp/wearable/vr/VrView;

    .line 100
    sput-object p2, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->gameAddr:Ljava/net/InetAddress;

    .line 101
    sput p3, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->gamePort:I

    .line 103
    const-class v2, Lcom/isaigu/gymapp/wearable/vr/VrCoach;

    monitor-enter v2

    .line 104
    :try_start_22
    sget-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->pending:[B

    if-eqz v3, :cond_31

    .line 105
    iget-wide v4, p1, Lcom/isaigu/gymapp/wearable/vr/VrView;->ack:J

    sget-wide v6, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->pendingId:J

    cmp-long v3, v4, v6

    if-nez v3, :cond_48

    .line 106
    const/4 v3, 0x0

    sput-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->pending:[B

    .line 117
    :cond_31
    :goto_31
    monitor-exit v2
    :try_end_32
    .catchall {:try_start_22 .. :try_end_32} :catchall_80

    .line 118
    if-eqz v0, :cond_3b

    .line 119
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->receiver:Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

    .line 120
    if-eqz v2, :cond_3b

    invoke-virtual {v2, v0, p2, p3}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sendRaw([BLjava/net/InetAddress;I)V

    .line 122
    :cond_3b
    if-nez v1, :cond_47

    .line 123
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrCoach$OnLink;

    invoke-direct {v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoach$OnLink;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 125
    :cond_47
    return-void

    .line 107
    :cond_48
    :try_start_48
    iget-wide v4, p1, Lcom/isaigu/gymapp/wearable/vr/VrView;->atMs:J

    sget-wide v6, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->pendingAt:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x96

    cmp-long v3, v4, v6

    if-ltz v3, :cond_31

    .line 108
    sget v3, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->pendingTries:I

    add-int/lit8 v3, v3, 0x1

    sput v3, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->pendingTries:I

    const/4 v4, 0x6

    if-le v3, v4, :cond_83

    .line 109
    const-string v3, "vr"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "coach cmd "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-wide v6, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->pendingId:J

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " not acked"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/WearableBleDiagLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    const/4 v3, 0x0

    sput-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->pending:[B

    goto :goto_31

    .line 117
    :catchall_80
    move-exception v0

    monitor-exit v2
    :try_end_82
    .catchall {:try_start_48 .. :try_end_82} :catchall_80

    throw v0

    .line 112
    :cond_83
    :try_start_83
    iget-wide v4, p1, Lcom/isaigu/gymapp/wearable/vr/VrView;->atMs:J

    sput-wide v4, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->pendingAt:J

    .line 113
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->pending:[B
    :try_end_89
    .catchall {:try_start_83 .. :try_end_89} :catchall_80

    goto :goto_31
.end method
