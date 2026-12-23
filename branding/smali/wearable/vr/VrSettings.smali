.class public final Lcom/isaigu/gymapp/wearable/vr/VrSettings;
.super Ljava/lang/Object;
.source "VrSettings.java"


# static fields
.field public static final CHANNELS:I = 0xa

.field public static final DEFAULT_FLOOR:I = 0x14

.field public static final DEFAULT_ZONES:I = 0xe8

.field public static final FLOOR_MAX:I = 0x5a

.field private static final K_FLOOR:Ljava/lang/String; = "floor"

.field private static final K_NUDGE:Ljava/lang/String; = "sound_nudge"

.field private static final K_SENS:Ljava/lang/String; = "sensitivity"

.field private static final K_SMOOTH:Ljava/lang/String; = "smooth"

.field private static final K_SOUND:Ljava/lang/String; = "sound"

.field private static final K_ZONES:Ljava/lang/String; = "zones"

.field public static final NUDGE_MAX:I = 0x50

.field public static final NUDGE_STEP:I = 0xa

.field private static final PREFS:Ljava/lang/String; = "xems_vr"

.field public static final SENS_ALL:I = 0x2

.field public static final SENS_NORMAL:I = 0x1

.field public static final SENS_STRONG:I = 0x0

.field public static final SMOOTHNESS:[I

.field public static final SMOOTH_NORMAL:I = 0x1

.field public static final SOUND_ACCENTS:I = 0x2

.field public static final SOUND_OFF:I = 0x0

.field public static final SOUND_ON:I = 0x1

.field private static volatile floor:I

.field private static loaded:Z

.field private static volatile nudge:I

.field private static volatile paused:Z

.field private static volatile sensitivity:I

.field private static volatile smooth:I

.field private static volatile sound:I

.field private static volatile zones:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/4 v1, 0x1

    .line 20
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_1a

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->SMOOTHNESS:[I

    .line 42
    const/4 v0, 0x2

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sound:I

    .line 46
    sput v1, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sensitivity:I

    .line 47
    const/16 v0, 0x14

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->floor:I

    .line 48
    sput v1, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->smooth:I

    .line 49
    const/16 v0, 0xe8

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->zones:I

    return-void

    .line 20
    nop

    :array_1a
    .array-data 4
        0x0
        0x14
        0x32
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static clamp(III)I
    .registers 4

    .prologue
    .line 181
    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public static floorPercent()I
    .registers 1

    .prologue
    .line 79
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->floor:I

    return v0
.end method

.method public static isDefault()Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 122
    sget v1, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sensitivity:I

    if-ne v1, v0, :cond_1f

    sget v1, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->floor:I

    const/16 v2, 0x14

    if-ne v1, v2, :cond_1f

    sget v1, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->smooth:I

    if-ne v1, v0, :cond_1f

    sget v1, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->zones:I

    const/16 v2, 0xe8

    if-ne v1, v2, :cond_1f

    sget v1, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sound:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1f

    sget v1, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->nudge:I

    if-nez v1, :cond_1f

    :goto_1e
    return v0

    :cond_1f
    const/4 v0, 0x0

    goto :goto_1e
.end method

.method public static isPaused()Z
    .registers 1

    .prologue
    .line 118
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->paused:Z

    return v0
.end method

.method public static declared-synchronized load(Landroid/content/Context;)V
    .registers 6

    .prologue
    .line 56
    const-class v1, Lcom/isaigu/gymapp/wearable/vr/VrSettings;

    monitor-enter v1

    :try_start_3
    sget-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->loaded:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7e

    if-nez v0, :cond_9

    if-nez p0, :cond_b

    .line 72
    :cond_9
    :goto_9
    monitor-exit v1

    return-void

    .line 60
    :cond_b
    :try_start_b
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 61
    const-string v2, "sensitivity"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->clamp(III)I

    move-result v2

    sput v2, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sensitivity:I

    .line 62
    const-string v2, "floor"

    const/16 v3, 0x14

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x0

    const/16 v4, 0x5a

    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->clamp(III)I

    move-result v2

    sput v2, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->floor:I

    .line 63
    const-string v2, "smooth"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x0

    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->SMOOTHNESS:[I

    array-length v4, v4

    add-int/lit8 v4, v4, -0x1

    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->clamp(III)I

    move-result v2

    sput v2, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->smooth:I

    .line 64
    const-string v2, "zones"

    const/16 v3, 0xe8

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    and-int/lit16 v2, v2, 0x3ff

    sput v2, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->zones:I

    .line 65
    const-string v2, "sound"

    const/4 v3, 0x2

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->clamp(III)I

    move-result v2

    sput v2, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sound:I

    .line 66
    const-string v2, "sound_nudge"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v2, -0x50

    const/16 v3, 0x50

    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->clamp(III)I

    move-result v0

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->nudge:I

    .line 67
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sensitivity:I

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrNoiseGate;->setPreset(I)V

    .line 68
    const/4 v0, 0x1

    sput-boolean v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->loaded:Z
    :try_end_76
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_76} :catch_77
    .catchall {:try_start_b .. :try_end_76} :catchall_7e

    goto :goto_9

    .line 69
    :catch_77
    move-exception v0

    .line 70
    :try_start_78
    const-string v2, "VrSettings.load"

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_7d
    .catchall {:try_start_78 .. :try_end_7d} :catchall_7e

    goto :goto_9

    .line 56
    :catchall_7e
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static nudgeMs()I
    .registers 1

    .prologue
    .line 104
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->nudge:I

    return v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 4

    .prologue
    .line 177
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "xems_vr"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static reset(Landroid/content/Context;)V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 154
    sput v1, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sensitivity:I

    .line 155
    const/16 v0, 0x14

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->floor:I

    .line 156
    sput v1, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->smooth:I

    .line 157
    const/16 v0, 0xe8

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->zones:I

    .line 158
    const/4 v0, 0x2

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sound:I

    .line 159
    const/4 v0, 0x0

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->nudge:I

    .line 160
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sensitivity:I

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrNoiseGate;->setPreset(I)V

    .line 161
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->save(Landroid/content/Context;)V

    .line 162
    return-void
.end method

.method public static restMask()I
    .registers 1

    .prologue
    .line 96
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->zones:I

    return v0
.end method

.method public static rests(I)Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 91
    sget v1, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->zones:I

    shl-int v2, v0, p0

    and-int/2addr v1, v2

    if-eqz v1, :cond_9

    :goto_8
    return v0

    :cond_9
    const/4 v0, 0x0

    goto :goto_8
.end method

.method private static save(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 166
    if-eqz p0, :cond_3d

    .line 167
    :try_start_2
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sensitivity"

    sget v2, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sensitivity:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "floor"

    sget v2, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->floor:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "smooth"

    sget v2, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->smooth:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "zones"

    sget v2, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->zones:I

    .line 168
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sound"

    sget v2, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sound:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sound_nudge"

    sget v2, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->nudge:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_3d} :catch_41

    .line 173
    :cond_3d
    :goto_3d
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->onSettingsChanged()V

    .line 174
    return-void

    .line 170
    :catch_41
    move-exception v0

    .line 171
    const-string v1, "VrSettings.save"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3d
.end method

.method public static sensitivity()I
    .registers 1

    .prologue
    .line 75
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sensitivity:I

    return v0
.end method

.method public static setFloorPercent(Landroid/content/Context;I)V
    .registers 4

    .prologue
    .line 133
    const/4 v0, 0x0

    const/16 v1, 0x5a

    invoke-static {p1, v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->clamp(III)I

    move-result v0

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->floor:I

    .line 134
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->save(Landroid/content/Context;)V

    .line 135
    return-void
.end method

.method public static setNudgeMs(Landroid/content/Context;I)V
    .registers 4

    .prologue
    .line 113
    const/16 v0, -0x50

    const/16 v1, 0x50

    invoke-static {p1, v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->clamp(III)I

    move-result v0

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->nudge:I

    .line 114
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->save(Landroid/content/Context;)V

    .line 115
    return-void
.end method

.method public static setPaused(Landroid/content/Context;Z)V
    .registers 2

    .prologue
    .line 148
    sput-boolean p1, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->paused:Z

    .line 149
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->onSettingsChanged()V

    .line 150
    return-void
.end method

.method public static setRests(Landroid/content/Context;IZ)V
    .registers 5

    .prologue
    const/4 v1, 0x1

    .line 143
    if-eqz p2, :cond_d

    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->zones:I

    shl-int/2addr v1, p1

    or-int/2addr v0, v1

    :goto_7
    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->zones:I

    .line 144
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->save(Landroid/content/Context;)V

    .line 145
    return-void

    .line 143
    :cond_d
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->zones:I

    shl-int/2addr v1, p1

    xor-int/lit8 v1, v1, -0x1

    and-int/2addr v0, v1

    goto :goto_7
.end method

.method public static setSensitivity(Landroid/content/Context;I)V
    .registers 4

    .prologue
    .line 127
    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p1, v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->clamp(III)I

    move-result v0

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sensitivity:I

    .line 128
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sensitivity:I

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrNoiseGate;->setPreset(I)V

    .line 129
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->save(Landroid/content/Context;)V

    .line 130
    return-void
.end method

.method public static setSmoothIndex(Landroid/content/Context;I)V
    .registers 4

    .prologue
    .line 138
    const/4 v0, 0x0

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->SMOOTHNESS:[I

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {p1, v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->clamp(III)I

    move-result v0

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->smooth:I

    .line 139
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->save(Landroid/content/Context;)V

    .line 140
    return-void
.end method

.method public static setSound(Landroid/content/Context;I)V
    .registers 4

    .prologue
    .line 108
    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p1, v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->clamp(III)I

    move-result v0

    sput v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sound:I

    .line 109
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->save(Landroid/content/Context;)V

    .line 110
    return-void
.end method

.method public static smoothIndex()I
    .registers 1

    .prologue
    .line 83
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->smooth:I

    return v0
.end method

.method public static smoothness()I
    .registers 2

    .prologue
    .line 87
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->SMOOTHNESS:[I

    sget v1, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->smooth:I

    aget v0, v0, v1

    return v0
.end method

.method public static sound()I
    .registers 1

    .prologue
    .line 100
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sound:I

    return v0
.end method
