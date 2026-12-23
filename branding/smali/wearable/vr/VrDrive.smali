.class public final Lcom/isaigu/gymapp/wearable/vr/VrDrive;
.super Ljava/lang/Object;
.source "VrDrive.java"


# static fields
.field private static final ACCENT_MAX_POINTS:I = 0x8

.field private static final ACCENT_SHARE:F = 0.1f

.field private static final MAIN:Landroid/os/Handler;

.field private static final RISE_TIME_MAX_MS:I = 0x258

.field private static final TICK:Lcom/isaigu/gymapp/wearable/vr/VrMainCall;

.field static final TICK_MS:J = 0xaL

.field private static final UI_INTERVAL_MS:J = 0x50L

.field private static app:Ljava/lang/String;

.field private static context:Landroid/content/Context;

.field private static driving:Z

.field private static lastSent:I

.field private static lastUiMs:J

.field private static linked:Z

.field private static volatile liveApplied:I

.field private static volatile liveLevel:I

.field private static savedFloor:I

.field private static slewLastMs:J

.field private static slewLevel:F

.field private static yieldedToMusic:Z


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .prologue
    const/4 v3, 0x0

    const/4 v2, -0x1

    .line 33
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->MAIN:Landroid/os/Handler;

    .line 34
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrMainCall;

    const/4 v1, 0x0

    invoke-direct {v0, v3, v3, v1}, Lcom/isaigu/gymapp/wearable/vr/VrMainCall;-><init>(IZLjava/lang/String;)V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->TICK:Lcom/isaigu/gymapp/wearable/vr/VrMainCall;

    .line 40
    const-string v0, ""

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->app:Ljava/lang/String;

    .line 41
    sput v2, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->lastSent:I

    .line 46
    sput v2, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->savedFloor:I

    .line 49
    sput v2, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->liveApplied:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static appName()Ljava/lang/String;
    .registers 1

    .prologue
    .line 260
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->linked:Z

    if-eqz v0, :cond_7

    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->app:Ljava/lang/String;

    :goto_6
    return-object v0

    :cond_7
    const-string v0, ""

    goto :goto_6
.end method

.method static context()Landroid/content/Context;
    .registers 1

    .prologue
    .line 54
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->context:Landroid/content/Context;

    return-object v0
.end method

.method private static engage(Lcom/isaigu/gymapp/train/model/TrainItem;)V
    .registers 4

    .prologue
    const/4 v2, 0x1

    .line 189
    invoke-static {}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->captureCeilingFromSlider()I

    .line 190
    invoke-static {}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->getFloorPercent()I

    move-result v0

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->savedFloor:I

    .line 191
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->floorPercent()I

    move-result v0

    invoke-static {v0}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->setFloorPercent(I)V

    .line 192
    invoke-static {v2}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->setSyncActive(Z)V

    .line 193
    invoke-static {}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->ensureMaMode()V

    .line 194
    invoke-static {}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->resetApplied()V

    .line 195
    const/4 v0, -0x1

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->lastSent:I

    .line 196
    const/4 v0, 0x0

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->slewLevel:F

    .line 197
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->slewLastMs:J

    .line 198
    sput-boolean v2, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->driving:Z

    .line 199
    sput-boolean v2, Lcom/isaigu/gymapp/train/model/SoftRamp;->vrNoRamp:Z

    .line 200
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrZones;->engage(Lcom/isaigu/gymapp/train/model/TrainItem;)V

    .line 201
    return-void
.end method

.method public static hitsDropped()I
    .registers 1

    .prologue
    .line 285
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrHapticRouter;->dropped:I

    return v0
.end method

.method public static hitsPassed()I
    .registers 1

    .prologue
    .line 281
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrHapticRouter;->passed:I

    return v0
.end method

.method public static isDriving()Z
    .registers 1

    .prologue
    .line 255
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->driving:Z

    return v0
.end method

.method public static isLinked()Z
    .registers 1

    .prologue
    .line 251
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->linked:Z

    return v0
.end method

.method public static isYieldedToMusic()Z
    .registers 1

    .prologue
    .line 277
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->linked:Z

    if-eqz v0, :cond_a

    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->yieldedToMusic:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method private static limitRise(I)I
    .registers 11

    .prologue
    const/4 v2, 0x1

    .line 237
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 238
    sget-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->slewLastMs:J

    const-wide/16 v6, 0x0

    cmp-long v0, v0, v6

    if-nez v0, :cond_45

    const-wide/16 v0, 0xa

    .line 239
    :goto_f
    sput-wide v4, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->slewLastMs:J

    .line 240
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->smoothness()I

    move-result v3

    mul-int/lit16 v3, v3, 0x258

    div-int/lit8 v3, v3, 0x64

    .line 241
    if-lez v3, :cond_4a

    int-to-float v4, p0

    sget v5, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->slewLevel:F

    cmpg-float v4, v4, v5

    if-gez v4, :cond_4a

    .line 242
    int-to-float v4, p0

    sget v5, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->slewLevel:F

    const/high16 v6, 0x42c80000    # 100.0f

    const-wide/16 v8, 0x1

    invoke-static {v8, v9, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-float v0, v0

    mul-float/2addr v0, v6

    int-to-float v1, v3

    div-float/2addr v0, v1

    sub-float v0, v5, v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->slewLevel:F

    .line 246
    :goto_39
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->slewLevel:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 247
    if-lez p0, :cond_44

    if-ge v0, v2, :cond_44

    move v0, v2

    :cond_44
    return v0

    .line 238
    :cond_45
    sget-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->slewLastMs:J

    sub-long v0, v4, v0

    goto :goto_f

    .line 244
    :cond_4a
    int-to-float v0, p0

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->slewLevel:F

    goto :goto_39
.end method

.method static link(ZLjava/lang/String;)V
    .registers 5

    .prologue
    .line 91
    :try_start_0
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->linked:Z

    if-ne p0, v0, :cond_5

    .line 110
    :goto_4
    return-void

    .line 94
    :cond_5
    sput-boolean p0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->linked:Z

    .line 95
    if-eqz p1, :cond_64

    :goto_9
    sput-object p1, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->app:Ljava/lang/String;

    .line 96
    const-string v1, "vr"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p0, :cond_67

    const-string v0, "link up "

    :goto_16
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->app:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/WearableBleDiagLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    if-eqz p0, :cond_6a

    .line 98
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->TICK:Lcom/isaigu/gymapp/wearable/vr/VrMainCall;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 99
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->TICK:Lcom/isaigu/gymapp/wearable/vr/VrMainCall;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VR \u0435 \u0441\u0432\u044a\u0440\u0437\u0430\u043d: "

    const-string v2, "VR connected: "

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsLang;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->app:Ljava/lang/String;

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->shortName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->toast(Ljava/lang/String;)V

    .line 101
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->onVrLinked()V
    :try_end_5c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5c} :catch_5d

    goto :goto_4

    .line 107
    :catch_5d
    move-exception v0

    .line 108
    const-string v1, "VrDrive.link"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4

    .line 95
    :cond_64
    :try_start_64
    const-string p1, ""

    goto :goto_9

    .line 96
    :cond_67
    const-string v0, "link down "

    goto :goto_16

    .line 103
    :cond_6a
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->TICK:Lcom/isaigu/gymapp/wearable/vr/VrMainCall;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 104
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->release()V

    .line 105
    const-string v0, "VR \u0432\u0440\u044a\u0437\u043a\u0430\u0442\u0430 \u0441\u043f\u0440\u044f"

    const-string v1, "VR disconnected"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsLang;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->toast(Ljava/lang/String;)V
    :try_end_7f
    .catch Ljava/lang/Throwable; {:try_start_64 .. :try_end_7f} :catch_5d

    goto :goto_4
.end method

.method public static liveApplied()I
    .registers 1

    .prologue
    .line 272
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->liveApplied:I

    return v0
.end method

.method public static liveLevel()I
    .registers 1

    .prologue
    .line 268
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->driving:Z

    if-eqz v0, :cond_7

    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->liveLevel:I

    :goto_6
    return v0

    :cond_7
    const/4 v0, 0x0

    goto :goto_6
.end method

.method static onSettingsChanged()V
    .registers 5

    .prologue
    .line 65
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_18

    .line 66
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrMainCall;

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrMainCall;-><init>(IZLjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 82
    :cond_17
    :goto_17
    return-void

    .line 70
    :cond_18
    :try_start_18
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->driving:Z

    if-eqz v0, :cond_17

    .line 73
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 74
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->release()V
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_25} :catch_26

    goto :goto_17

    .line 79
    :catch_26
    move-exception v0

    .line 80
    const-string v1, "VrDrive.settings"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_17

    .line 77
    :cond_2d
    :try_start_2d
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->floorPercent()I

    move-result v0

    invoke-static {v0}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->setFloorPercent(I)V

    .line 78
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrZones;->reapply()V
    :try_end_37
    .catch Ljava/lang/Throwable; {:try_start_2d .. :try_end_37} :catch_26

    goto :goto_17
.end method

.method public static onTrainingStopped()V
    .registers 2

    .prologue
    .line 114
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrHapticRouter;->PULSES:Lcom/isaigu/gymapp/wearable/vr/VrPulses;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPulses;->stop(I)V

    .line 115
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->driving:Z

    if-eqz v0, :cond_d

    .line 116
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->release()V

    .line 118
    :cond_d
    return-void
.end method

.method static postLink(ZLjava/lang/String;)V
    .registers 5

    .prologue
    .line 86
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrMainCall;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p0, p1}, Lcom/isaigu/gymapp/wearable/vr/VrMainCall;-><init>(IZLjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 87
    return-void
.end method

.method private static release()V
    .registers 4

    .prologue
    const/4 v3, -0x1

    const/4 v2, 0x0

    .line 205
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->driving:Z

    if-nez v0, :cond_7

    .line 225
    :goto_6
    return-void

    .line 208
    :cond_7
    sput-boolean v2, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->driving:Z

    .line 209
    sput v2, Lcom/isaigu/gymapp/wearable/vr/VrHitParams;->soundHz:I

    .line 210
    sput-boolean v2, Lcom/isaigu/gymapp/train/model/SoftRamp;->vrNoRamp:Z

    .line 211
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrZones;->release()V

    .line 212
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->savedFloor:I

    if-ltz v0, :cond_1b

    .line 213
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->savedFloor:I

    invoke-static {v0}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->setFloorPercent(I)V

    .line 214
    sput v3, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->savedFloor:I

    .line 216
    :cond_1b
    sput v2, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->liveLevel:I

    .line 217
    sput v3, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->liveApplied:I

    .line 218
    invoke-static {}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->getCeiling()I

    move-result v0

    .line 219
    invoke-static {v2}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->sendImpulseLevel(I)V

    .line 220
    invoke-static {v2}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->setSyncActive(Z)V

    .line 221
    invoke-static {}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->resetApplied()V

    .line 222
    const/4 v1, 0x1

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->setMasterStrength(IZZ)V

    .line 223
    sput v3, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->lastSent:I

    .line 224
    const/4 v0, 0x0

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->slewLevel:F

    goto :goto_6
.end method

.method static setContext(Landroid/content/Context;)V
    .registers 2

    .prologue
    .line 58
    if-eqz p0, :cond_13

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    :goto_6
    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->context:Landroid/content/Context;

    .line 59
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->load(Landroid/content/Context;)V

    .line 60
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrHitSettings;->load(Landroid/content/Context;)V

    .line 61
    return-void

    .line 58
    :cond_13
    const/4 v0, 0x0

    goto :goto_6
.end method

.method public static shortAppName()Ljava/lang/String;
    .registers 1

    .prologue
    .line 264
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->appName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->shortName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static shortName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 289
    const-string v0, "xems-bhaptics"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 290
    const-string v0, "\u041e\u0447\u0438\u043b\u0430\u0442\u0430 (\u0441\u043b\u0443\u0448\u0430\u0442\u0435\u043b)"

    const-string v1, "Headset (listener)"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsLang;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 293
    :cond_10
    :goto_10
    return-object p0

    .line 292
    :cond_11
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 293
    if-ltz v0, :cond_10

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_10

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_10
.end method

.method private static soundHz(F)I
    .registers 4

    .prologue
    .line 229
    invoke-static {}, Lcom/isaigu/gymapp/train/utils/MusicSync;->getHzBass()I

    move-result v0

    .line 230
    invoke-static {}, Lcom/isaigu/gymapp/train/utils/MusicSync;->getHzTreble()I

    move-result v1

    .line 231
    int-to-float v2, v0

    sub-int v0, v1, v0

    int-to-float v0, v0

    mul-float/2addr v0, p0

    add-float/2addr v0, v2

    const/high16 v1, 0x40a00000    # 5.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x5

    .line 232
    const/4 v1, 0x5

    const/16 v2, 0x78

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private static step()V
    .registers 12

    .prologue
    const/4 v4, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 133
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    .line 134
    invoke-static {}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->getTarget()Lcom/isaigu/gymapp/train/model/TrainItem;

    move-result-object v5

    .line 135
    invoke-static {}, Lcom/isaigu/gymapp/train/utils/MusicSync;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 136
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->driving:Z

    if-eqz v0, :cond_18

    .line 137
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->release()V

    .line 139
    :cond_18
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->yieldedToMusic:Z

    if-nez v0, :cond_29

    .line 140
    sput-boolean v1, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->yieldedToMusic:Z

    .line 141
    const-string v0, "VR \u0447\u0430\u043a\u0430 \u2014 \u043c\u0443\u0437\u0438\u043a\u0430\u0442\u0430 \u0443\u043f\u0440\u0430\u0432\u043b\u044f\u0432\u0430 \u0441\u0438\u043b\u0430\u0442\u0430"

    const-string v1, "VR waits \u2014 music drives the strength"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsLang;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->toast(Ljava/lang/String;)V

    .line 185
    :cond_29
    :goto_29
    return-void

    .line 145
    :cond_2a
    sput-boolean v2, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->yieldedToMusic:Z

    .line 146
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->isPaused()Z

    move-result v0

    if-nez v0, :cond_3e

    if-eqz v5, :cond_3e

    iget-object v0, v5, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    if-eqz v0, :cond_3e

    iget-object v0, v5, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->start:Z

    if-nez v0, :cond_46

    .line 147
    :cond_3e
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->driving:Z

    if-eqz v0, :cond_29

    .line 148
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->release()V

    goto :goto_29

    .line 152
    :cond_46
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->driving:Z

    if-nez v0, :cond_4d

    .line 153
    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->engage(Lcom/isaigu/gymapp/train/model/TrainItem;)V

    .line 155
    :cond_4d
    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/vr/VrZoneRouter;->focusAt(J)I

    move-result v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrZones;->setFocus(I)V

    .line 156
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrHapticRouter;->PULSES:Lcom/isaigu/gymapp/wearable/vr/VrPulses;

    invoke-virtual {v0, v6, v7}, Lcom/isaigu/gymapp/wearable/vr/VrPulses;->level(J)F

    move-result v8

    .line 157
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sound()I

    move-result v9

    .line 158
    sget-object v10, Lcom/isaigu/gymapp/wearable/vr/VrSound;->INSTANCE:Lcom/isaigu/gymapp/wearable/vr/VrSound;

    .line 159
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->nudgeMs()I

    move-result v0

    invoke-virtual {v10, v0}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->setNudgeMs(I)V

    .line 160
    if-eqz v9, :cond_e8

    invoke-virtual {v10, v6, v7}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->level(J)F

    move-result v0

    move v3, v0

    .line 161
    :goto_6e
    cmpl-float v0, v3, v4

    if-lez v0, :cond_ea

    cmpl-float v0, v3, v8

    if-ltz v0, :cond_ea

    move v0, v1

    .line 162
    :goto_77
    invoke-static {v8, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v3, v8

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v8

    .line 163
    invoke-static {v8}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->limitRise(I)I

    move-result v3

    invoke-static {v3}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->scaleFromSound(I)I

    move-result v3

    .line 164
    if-eqz v0, :cond_b4

    const/4 v11, 0x2

    if-ne v9, v11, :cond_b4

    if-lez v3, :cond_b4

    .line 166
    invoke-virtual {v10, v6, v7}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->accent(J)F

    move-result v6

    .line 167
    cmpl-float v4, v6, v4

    if-lez v4, :cond_b4

    .line 168
    const/16 v4, 0x8

    invoke-static {}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->getCeiling()I

    move-result v7

    int-to-float v7, v7

    const v9, 0x3dcccccd    # 0.1f

    mul-float/2addr v7, v9

    mul-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 169
    const/16 v6, 0x64

    add-int/2addr v3, v4

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 172
    :cond_b4
    if-eqz v0, :cond_ec

    invoke-virtual {v10}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->tone()F

    move-result v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->soundHz(F)I

    move-result v0

    :goto_be
    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrHitParams;->soundHz:I

    .line 173
    sput v8, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->liveLevel:I

    .line 174
    sput v3, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->liveApplied:I

    .line 175
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->lastSent:I

    if-eq v3, v0, :cond_29

    invoke-virtual {v5}, Lcom/isaigu/gymapp/train/model/TrainItem;->isSenderBusy()Z

    move-result v0

    if-nez v0, :cond_29

    .line 178
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 179
    sget-wide v6, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->lastUiMs:J

    sub-long v6, v4, v6

    const-wide/16 v8, 0x50

    cmp-long v0, v6, v8

    if-ltz v0, :cond_dd

    move v2, v1

    .line 180
    :cond_dd
    if-eqz v2, :cond_e1

    .line 181
    sput-wide v4, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->lastUiMs:J

    .line 183
    :cond_e1
    invoke-static {v3, v2, v1}, Lcom/isaigu/gymapp/train/utils/MasterStrengthControl;->setMasterStrength(IZZ)V

    .line 184
    sput v3, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->lastSent:I

    goto/16 :goto_29

    :cond_e8
    move v3, v4

    .line 160
    goto :goto_6e

    :cond_ea
    move v0, v2

    .line 161
    goto :goto_77

    :cond_ec
    move v0, v2

    .line 172
    goto :goto_be
.end method

.method static tick()V
    .registers 4

    .prologue
    .line 121
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->linked:Z

    if-nez v0, :cond_5

    .line 130
    :goto_4
    return-void

    .line 125
    :cond_5
    :try_start_5
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->step()V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_8} :catch_12

    .line 129
    :goto_8
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->TICK:Lcom/isaigu/gymapp/wearable/vr/VrMainCall;

    const-wide/16 v2, 0xa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_4

    .line 126
    :catch_12
    move-exception v0

    .line 127
    const-string v1, "VrDrive.tick"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8
.end method

.method private static toast(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 297
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->context:Landroid/content/Context;

    .line 298
    if-eqz v0, :cond_c

    .line 299
    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 301
    :cond_c
    return-void
.end method
