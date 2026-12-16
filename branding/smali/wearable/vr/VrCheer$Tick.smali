.class final Lcom/isaigu/gymapp/wearable/vr/VrCheer$Tick;
.super Ljava/lang/Object;
.source "VrCheer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrCheer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Tick"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .prologue
    .line 198
    :goto_0
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCheer;->thread:Ljava/lang/Thread;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->access$100()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_45

    .line 200
    :try_start_a
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->INSTANCE:Lcom/isaigu/gymapp/wearable/vr/VrHeadset;

    .line 201
    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->linked()Z

    move-result v8

    .line 202
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 203
    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->playing()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_46

    const/4 v0, 0x1

    :goto_1f
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrMotion;->now(Z)D

    move-result-wide v0

    sput-wide v0, Lcom/isaigu/gymapp/ai/AiEnergy;->vrMet:D

    .line 204
    sput-wide v2, Lcom/isaigu/gymapp/ai/AiEnergy;->vrMetAtMs:J

    .line 205
    invoke-static {}, Lcom/isaigu/gymapp/wearable/HrGuard;->liveKcal()D

    move-result-wide v4

    .line 207
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCheer;->CORE:Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->access$200()Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;

    move-result-object v9

    monitor-enter v9
    :try_end_30
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_30} :catch_4b

    .line 208
    :try_start_30
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCheer;->CORE:Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->access$200()Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;

    move-result-object v1

    sget-wide v6, Lcom/isaigu/gymapp/ai/AiEnergy;->lastWeightKg:D

    invoke-virtual/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->step(JDDZ)Ljava/lang/String;

    move-result-object v0

    .line 209
    monitor-exit v9
    :try_end_3b
    .catchall {:try_start_30 .. :try_end_3b} :catchall_48

    .line 210
    :try_start_3b
    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCheer;->show(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->access$300(Ljava/lang/String;)V
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_3e} :catch_4b

    .line 215
    :goto_3e
    const-wide/16 v0, 0x3e8

    :try_start_40
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_43
    .catch Ljava/lang/InterruptedException; {:try_start_40 .. :try_end_43} :catch_44

    goto :goto_0

    .line 216
    :catch_44
    move-exception v0

    .line 220
    :cond_45
    return-void

    .line 203
    :cond_46
    const/4 v0, 0x0

    goto :goto_1f

    .line 209
    :catchall_48
    move-exception v0

    :try_start_49
    monitor-exit v9
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_48

    :try_start_4a
    throw v0
    :try_end_4b
    .catch Ljava/lang/Throwable; {:try_start_4a .. :try_end_4b} :catch_4b

    .line 211
    :catch_4b
    move-exception v0

    .line 212
    const-string v1, "VrCheer.tick"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3e
.end method
