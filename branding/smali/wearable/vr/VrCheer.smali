.class public final Lcom/isaigu/gymapp/wearable/vr/VrCheer;
.super Ljava/lang/Object;
.source "VrCheer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;,
        Lcom/isaigu/gymapp/wearable/vr/VrCheer$Tick;
    }
.end annotation


# static fields
.field public static final BISCUIT:I = 0x2d

.field private static final CORE:Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;

.field public static final IDLE_END_MS:J = 0x15f90L

.field public static final MIN_GAP_MS:J = 0xea60L

.field private static final OPEN:[Ljava/lang/String;

.field public static final STEP:I = 0x87

.field public static final WALK_GAP_MS:J = 0x3a980L

.field public static final WALK_KCAL_PER_KG_KM:D = 0.7

.field private static volatile lastAtMs:J

.field private static volatile lastText:Ljava/lang/String;

.field private static volatile thread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 62
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u0418\u0437\u0433\u043e\u0440\u0438"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\u0412\u0435\u0447\u0435 \u0438\u0437\u0433\u043e\u0440\u0438"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "\u0411\u0440\u0430\u0432\u043e! \u0418\u0437\u0433\u043e\u0440\u0438"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->OPEN:[Ljava/lang/String;

    .line 148
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->CORE:Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;

    .line 150
    const-string v0, ""

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->lastText:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()[Ljava/lang/String;
    .registers 1

    .prologue
    .line 12
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->OPEN:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/Thread;
    .registers 1

    .prologue
    .line 12
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->thread:Ljava/lang/Thread;

    return-object v0
.end method

.method static synthetic access$200()Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;
    .registers 1

    .prologue
    .line 12
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->CORE:Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;

    return-object v0
.end method

.method static synthetic access$300(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 12
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->show(Ljava/lang/String;)V

    return-void
.end method

.method static chocolate(I)Ljava/lang/String;
    .registers 5

    .prologue
    const/4 v3, 0x1

    .line 43
    div-int/lit8 v1, p0, 0x4

    .line 44
    rem-int/lit8 v2, p0, 0x4

    .line 45
    if-ne v2, v3, :cond_1f

    const-string v0, "\u00bc"

    .line 46
    :goto_9
    if-nez v1, :cond_2e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0448\u043e\u043a\u043e\u043b\u0430\u0434"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 48
    :goto_1e
    return-object v0

    .line 45
    :cond_1f
    const/4 v0, 0x2

    if-ne v2, v0, :cond_25

    const-string v0, "\u00bd"

    goto :goto_9

    :cond_25
    const/4 v0, 0x3

    if-ne v2, v0, :cond_2b

    const-string v0, "\u00be"

    goto :goto_9

    :cond_2b
    const-string v0, ""

    goto :goto_9

    .line 47
    :cond_2e
    if-ne v1, v3, :cond_35

    if-nez v2, :cond_35

    const-string v0, "\u0446\u044f\u043b \u0448\u043e\u043a\u043e\u043b\u0430\u0434"

    goto :goto_1e

    .line 48
    :cond_35
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0448\u043e\u043a\u043e\u043b\u0430\u0434\u0430"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1e
.end method

.method static km(D)Ljava/lang/String;
    .registers 8

    .prologue
    .line 58
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, p1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    cmpl-double v0, p0, v2

    if-nez v0, :cond_21

    double-to-int v0, p0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_12
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u043a\u043c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_21
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "%.1f"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v0, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x2e

    const/16 v3, 0x2c

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    goto :goto_12
.end method

.method public static lastAtMs()J
    .registers 2

    .prologue
    .line 161
    sget-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->lastAtMs:J

    return-wide v0
.end method

.method public static lastText()Ljava/lang/String;
    .registers 1

    .prologue
    .line 157
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->lastText:Ljava/lang/String;

    return-object v0
.end method

.method static milestone(I)I
    .registers 2

    .prologue
    .line 26
    const/4 v0, 0x5

    if-gt p0, v0, :cond_6

    mul-int/lit8 v0, p0, 0x2d

    :goto_5
    return v0

    :cond_6
    add-int/lit8 v0, p0, -0x4

    mul-int/lit16 v0, v0, 0x87

    goto :goto_5
.end method

.method static onTrainingStopped()V
    .registers 4

    .prologue
    .line 182
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->CORE:Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;

    monitor-enter v1

    .line 183
    :try_start_3
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->CORE:Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;

    sget-wide v2, Lcom/isaigu/gymapp/ai/AiEnergy;->lastWeightKg:D

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->end(D)Ljava/lang/String;

    move-result-object v0

    .line 184
    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_10

    .line 185
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->show(Ljava/lang/String;)V

    .line 186
    return-void

    .line 184
    :catchall_10
    move-exception v0

    :try_start_11
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_10

    throw v0
.end method

.method private static pizza(I)Ljava/lang/String;
    .registers 4

    .prologue
    .line 38
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x1

    if-ne p0, v0, :cond_19

    const-string v0, "1 \u043f\u0430\u0440\u0447\u0435 \u043f\u0438\u0446\u0430"

    :goto_a
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \ud83c\udf55"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u043f\u0430\u0440\u0447\u0435\u0442\u0430 \u043f\u0438\u0446\u0430"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a
.end method

.method private static show(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 189
    if-eqz p0, :cond_a

    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->INSTANCE:Lcom/isaigu/gymapp/wearable/vr/VrHeadset;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->linked()Z

    move-result v0

    if-nez v0, :cond_b

    .line 193
    :cond_a
    :goto_a
    return-void

    .line 190
    :cond_b
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->lastText:Ljava/lang/String;

    .line 191
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->lastAtMs:J

    .line 192
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->INSTANCE:Lcom/isaigu/gymapp/wearable/vr/VrHeadset;

    invoke-virtual {v0, p0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->note(Ljava/lang/String;)V

    goto :goto_a
.end method

.method static declared-synchronized start()V
    .registers 4

    .prologue
    .line 165
    const-class v1, Lcom/isaigu/gymapp/wearable/vr/VrCheer;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->thread:Ljava/lang/Thread;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_1f

    if-eqz v0, :cond_9

    .line 170
    :goto_7
    monitor-exit v1

    return-void

    .line 166
    :cond_9
    :try_start_9
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Tick;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Tick;-><init>()V

    const-string v3, "xems-vr-cheer"

    invoke-direct {v0, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 167
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 168
    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->thread:Ljava/lang/Thread;

    .line 169
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1e
    .catchall {:try_start_9 .. :try_end_1e} :catchall_1f

    goto :goto_7

    .line 165
    :catchall_1f
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static declared-synchronized stop()V
    .registers 4

    .prologue
    .line 173
    const-class v1, Lcom/isaigu/gymapp/wearable/vr/VrCheer;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->thread:Ljava/lang/Thread;

    .line 174
    const/4 v2, 0x0

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->thread:Ljava/lang/Thread;

    .line 175
    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 176
    :cond_d
    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/isaigu/gymapp/ai/AiEnergy;->vrMet:D
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_13

    .line 177
    monitor-exit v1

    return-void

    .line 173
    :catchall_13
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static sweet(I)Ljava/lang/String;
    .registers 4

    .prologue
    .line 31
    const/4 v0, 0x5

    if-gt p0, v0, :cond_23

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_20

    const-string v0, " \u0431\u0438\u0441\u043a\u0432\u0438\u0442\u0430"

    :goto_11
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \ud83c\udf6a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 34
    :goto_1f
    return-object v0

    .line 31
    :cond_20
    const-string v0, " \u0431\u0438\u0441\u043a\u0432\u0438\u0442\u0438"

    goto :goto_11

    .line 32
    :cond_23
    add-int/lit8 v0, p0, -0x4

    .line 33
    rem-int/lit8 v1, v0, 0x4

    const/4 v2, 0x2

    if-ne v1, v2, :cond_31

    div-int/lit8 v0, v0, 0x2

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->pizza(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1f

    .line 34
    :cond_31
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->chocolate(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \ud83c\udf6b"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1f
.end method

.method static walkKm(DD)D
    .registers 8

    .prologue
    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    .line 53
    const-wide/high16 v0, 0x403e000000000000L    # 30.0

    cmpl-double v0, p2, v0

    if-lez v0, :cond_17

    .line 54
    :goto_8
    const-wide v0, 0x3fe6666666666666L    # 0.7

    mul-double/2addr v0, p2

    div-double v0, p0, v0

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    div-double/2addr v0, v2

    return-wide v0

    .line 53
    :cond_17
    const-wide p2, 0x4052c00000000000L    # 75.0

    goto :goto_8
.end method
