.class public final Lcom/isaigu/gymapp/wearable/vr/VrBridge;
.super Ljava/lang/Object;
.source "VrBridge.java"


# static fields
.field private static held:Z

.field private static volatile receiver:Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

.field private static trainingOpen:Z


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized attach(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 34
    const-class v1, Lcom/isaigu/gymapp/wearable/vr/VrBridge;

    monitor-enter v1

    :try_start_3
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->trainingOpen:Z

    if-nez v0, :cond_b

    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->held:Z

    if-nez v0, :cond_21

    :cond_b
    const/4 v0, 0x1

    :goto_c
    sput-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->trainingOpen:Z

    .line 35
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->receiver:Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

    if-eqz v0, :cond_19

    if-eqz p0, :cond_19

    .line 36
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->receiver:Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

    invoke-static {v0, p0}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->bind(Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;Landroid/content/Context;)V

    .line 38
    :cond_19
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->receiver:Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_6f

    if-nez v0, :cond_1f

    if-nez p0, :cond_23

    .line 59
    :cond_1f
    :goto_1f
    monitor-exit v1

    return-void

    .line 34
    :cond_21
    const/4 v0, 0x0

    goto :goto_c

    .line 42
    :cond_23
    :try_start_23
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->setContext(Landroid/content/Context;)V

    .line 43
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrHapticRouter;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/vr/VrHapticRouter;-><init>()V

    invoke-direct {v0, p0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/wearable/vr/VrHapticSink;)V

    .line 44
    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrControl;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/vr/VrControl;-><init>()V

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->setControl(Lcom/isaigu/gymapp/wearable/vr/VrControlSink;)V

    .line 45
    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrZoneRouter;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/vr/VrZoneRouter;-><init>()V

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->setZoneSink(Lcom/isaigu/gymapp/wearable/vr/VrZoneSink;)V

    .line 46
    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrCoach;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;-><init>()V

    .line 47
    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->setViewSink(Lcom/isaigu/gymapp/wearable/vr/VrViewSink;)V

    .line 48
    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->setPoseSink(Lcom/isaigu/gymapp/wearable/vr/VrPoseSink;)V

    .line 49
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrSound;->INSTANCE:Lcom/isaigu/gymapp/wearable/vr/VrSound;

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->setSoundSink(Lcom/isaigu/gymapp/wearable/vr/VrSoundSink;)V

    .line 50
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->INSTANCE:Lcom/isaigu/gymapp/wearable/vr/VrHeadset;

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->setHeadsetSink(Lcom/isaigu/gymapp/wearable/vr/VrHeadsetSink;)V

    .line 51
    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->start()V

    .line 52
    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->receiver:Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

    .line 53
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->start()V

    .line 54
    invoke-static {v0, p0}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->bind(Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;Landroid/content/Context;)V

    .line 55
    const-string v0, "vr"

    const-string v2, "listening udp 47800"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/WearableBleDiagLog;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_67
    .catch Ljava/lang/Throwable; {:try_start_23 .. :try_end_67} :catch_68
    .catchall {:try_start_23 .. :try_end_67} :catchall_6f

    goto :goto_1f

    .line 56
    :catch_68
    move-exception v0

    .line 57
    :try_start_69
    const-string v2, "VrBridge.attach"

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_6e
    .catchall {:try_start_69 .. :try_end_6e} :catchall_6f

    goto :goto_1f

    .line 34
    :catchall_6f
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized detach()V
    .registers 3

    .prologue
    .line 62
    const-class v1, Lcom/isaigu/gymapp/wearable/vr/VrBridge;

    monitor-enter v1

    const/4 v0, 0x0

    :try_start_4
    sput-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->trainingOpen:Z

    .line 63
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->held:Z
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_24

    if-eqz v0, :cond_c

    .line 78
    :cond_a
    :goto_a
    monitor-exit v1

    return-void

    .line 66
    :cond_c
    :try_start_c
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->receiver:Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

    .line 67
    const/4 v2, 0x0

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->receiver:Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

    .line 68
    if-eqz v0, :cond_a

    .line 71
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->unbind()V

    .line 72
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->stop()V
    :try_end_19
    .catchall {:try_start_c .. :try_end_19} :catchall_24

    .line 74
    :try_start_19
    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->stop()V
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_19 .. :try_end_1c} :catch_1d
    .catchall {:try_start_19 .. :try_end_1c} :catchall_24

    goto :goto_a

    .line 75
    :catch_1d
    move-exception v0

    .line 76
    :try_start_1e
    const-string v2, "VrBridge.detach"

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_23
    .catchall {:try_start_1e .. :try_end_23} :catchall_24

    goto :goto_a

    .line 62
    :catchall_24
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized hold(Landroid/content/Context;)V
    .registers 3

    .prologue
    .line 22
    const-class v1, Lcom/isaigu/gymapp/wearable/vr/VrBridge;

    monitor-enter v1

    const/4 v0, 0x1

    :try_start_4
    sput-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->held:Z

    .line 23
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->attach(Landroid/content/Context;)V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_b

    .line 24
    monitor-exit v1

    return-void

    .line 22
    :catchall_b
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized isListening()Z
    .registers 2

    .prologue
    .line 95
    const-class v1, Lcom/isaigu/gymapp/wearable/vr/VrBridge;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->receiver:Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_c

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    :goto_8
    monitor-exit v1

    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_8

    :catchall_c
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static onTrainingStopped()V
    .registers 2

    .prologue
    .line 81
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->onTrainingStopped()V

    .line 83
    :try_start_3
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->onTrainingStopped()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_6} :catch_7

    .line 87
    :goto_6
    return-void

    .line 84
    :catch_7
    move-exception v0

    .line 85
    const-string v1, "VrBridge.onTrainingStopped"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6
.end method

.method static receiver()Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;
    .registers 1

    .prologue
    .line 91
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->receiver:Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

    return-object v0
.end method

.method public static declared-synchronized unhold()V
    .registers 2

    .prologue
    .line 27
    const-class v1, Lcom/isaigu/gymapp/wearable/vr/VrBridge;

    monitor-enter v1

    const/4 v0, 0x0

    :try_start_4
    sput-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->held:Z

    .line 28
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->trainingOpen:Z

    if-nez v0, :cond_d

    .line 29
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->detach()V
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_f

    .line 31
    :cond_d
    monitor-exit v1

    return-void

    .line 27
    :catchall_f
    move-exception v0

    monitor-exit v1

    throw v0
.end method
