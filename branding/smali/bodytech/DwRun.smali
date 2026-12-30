.class final Lcom/isaigu/gymapp/bodytech/DwRun;
.super Ljava/lang/Object;
.source "DwRun.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field static final DONE:I = 0x3

.field static final IDLE:I = 0x0

.field static final PAUSE:I = 0x2

.field static final RUN:I = 0x1

.field static final SOFT_MS:J = 0x9c4L

.field static final TICK_MS:J = 0x96L


# instance fields
.field cur:I

.field elapsed:D

.field error:Ljava/lang/String;

.field final handler:Landroid/os/Handler;

.field private final hzs:[I

.field private last:J

.field final level:[I

.field final live:[F

.field private logged:Z

.field mac:Ljava/lang/String;

.field minutes:[I

.field n:I

.field pauseMassage:Z

.field pausePct:I

.field final pcts:[I

.field phaseStart:D

.field prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

.field recorded:Z

.field private sentOff:Z

.field private final session:[[I

.field smooth:Z

.field private softFrom:J

.field state:I

.field final store:Lcom/isaigu/gymapp/bodytech/DwStore;

.field final top:[I

.field final twitch:[F

.field final ui:Ljava/lang/Runnable;

.field uid:J

.field wallStart:J

.field wave:I

.field who:Ljava/lang/String;

.field final zoneOn:[Z


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwStore;Ljava/lang/Runnable;)V
    .registers 8

    .prologue
    const/16 v4, 0x9

    const/4 v3, 0x1

    const/4 v2, 0x5

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    .line 29
    new-array v0, v2, [Z

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    .line 31
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    .line 32
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->top:[I

    .line 34
    filled-new-array {v4, v2}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->session:[[I

    .line 36
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    .line 38
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->twitch:[F

    .line 39
    iput-boolean v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pauseMassage:Z

    .line 41
    const/16 v0, 0x32

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pausePct:I

    .line 42
    new-array v0, v4, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    .line 43
    new-array v0, v4, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->hzs:[I

    .line 45
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 46
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 51
    iput v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->wave:I

    .line 53
    iput-boolean v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    .line 58
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->who:Ljava/lang/String;

    .line 62
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    .line 63
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->ui:Ljava/lang/Runnable;

    .line 64
    return-void
.end method

.method static channels(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 107
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->channels(IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static channels(IZ)Ljava/lang/String;
    .registers 8

    .prologue
    .line 112
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 113
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE_SLIDERS:[[I

    aget-object v4, v0, p0

    .line 114
    const/4 v0, 0x0

    :goto_a
    array-length v1, v4

    if-ge v0, v1, :cond_47

    .line 115
    const/4 v1, 0x1

    move v2, v1

    :goto_f
    const/16 v1, 0x8

    if-gt v2, v1, :cond_44

    .line 116
    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/BtSettings;->slider(I)I

    move-result v1

    aget v5, v4, v0

    if-eq v1, v5, :cond_1f

    .line 115
    :cond_1b
    :goto_1b
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_f

    .line 117
    :cond_1f
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_2a

    const-string v1, " \u00b7 "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    :cond_2a
    const/16 v1, 0x43

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 119
    if-eqz p1, :cond_1b

    array-length v1, v4

    const/4 v5, 0x2

    if-ne v1, v5, :cond_1b

    if-nez v0, :cond_41

    const-string v1, " \u043b\u044f\u0432\u043e"

    :goto_3d
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1b

    :cond_41
    const-string v1, " \u0434\u044f\u0441\u043d\u043e"

    goto :goto_3d

    .line 114
    :cond_44
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 122
    :cond_47
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private enter(IDJ)V
    .registers 16

    .prologue
    .line 295
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-ltz v0, :cond_3e

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v1, v1

    if-ge v0, v1, :cond_3e

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    aget-object v0, v0, v1

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->kind:I

    .line 296
    :goto_17
    iput p1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 297
    iput-wide p2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    .line 298
    iput-wide p4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->softFrom:J

    .line 299
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v1, v1, p1

    iget v2, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->kind:I

    .line 300
    const/4 v1, 0x0

    :goto_26
    const/4 v3, 0x5

    if-ge v1, v3, :cond_78

    .line 301
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->session:[[I

    aget-object v3, v3, v2

    aget v3, v3, v1

    if-ltz v3, :cond_40

    .line 302
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->session:[[I

    aget-object v4, v4, v2

    aget v4, v4, v1

    aput v4, v3, v1

    .line 300
    :goto_3b
    add-int/lit8 v1, v1, 0x1

    goto :goto_26

    .line 295
    :cond_3e
    const/4 v0, -0x1

    goto :goto_17

    .line 303
    :cond_40
    if-ltz v0, :cond_67

    if-eq v0, v2, :cond_67

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v3, v3, v1

    if-lez v3, :cond_67

    .line 305
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v4, v4, v1

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->uid:J

    invoke-virtual {v5, v6, v7, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->level(JII)I

    move-result v5

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v8, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->uid:J

    invoke-virtual {v6, v8, v9, v2, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->level(JII)I

    move-result v6

    invoke-static {v4, v0, v2, v5, v6}, Lcom/isaigu/gymapp/bodytech/DwModel;->carry(IIIII)I

    move-result v4

    aput v4, v3, v1

    goto :goto_3b

    .line 307
    :cond_67
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->uid:J

    invoke-virtual {v4, v6, v7, v2, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->level(JII)I

    move-result v4

    invoke-static {v4, v2}, Lcom/isaigu/gymapp/bodytech/DwModel;->startLevel(II)I

    move-result v4

    aput v4, v3, v1

    goto :goto_3b

    .line 310
    :cond_78
    const-wide/16 v0, 0x0

    cmpl-double v0, p2, v0

    if-lez v0, :cond_81

    .line 312
    :try_start_7e
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBeep;->start()V
    :try_end_81
    .catch Ljava/lang/Throwable; {:try_start_7e .. :try_end_81} :catch_82

    .line 316
    :cond_81
    :goto_81
    return-void

    .line 313
    :catch_82
    move-exception v0

    goto :goto_81
.end method

.method private halt()V
    .registers 10

    .prologue
    const/4 v1, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x1

    const/4 v3, 0x0

    .line 262
    move v0, v7

    :goto_5
    const/16 v2, 0x8

    if-gt v0, v2, :cond_10

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    aput v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_10
    move v0, v3

    .line 263
    :goto_11
    const/4 v2, 0x5

    if-ge v0, v2, :cond_1f

    .line 264
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aput v4, v2, v0

    .line 265
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->twitch:[F

    aput v4, v2, v0

    .line 263
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 267
    :cond_1f
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    move-object v2, v1

    move v4, v3

    move v5, v3

    move v6, v3

    move v8, v3

    invoke-static/range {v0 .. v8}, Lcom/isaigu/gymapp/bodytech/BtBridge;->program(Ljava/lang/String;[I[IIIIIIZ)Ljava/lang/String;

    .line 268
    iput-boolean v7, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    .line 269
    return-void
.end method

.method static hasChannel(I)Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 98
    move v1, v0

    :goto_2
    const/16 v2, 0x8

    if-gt v1, v2, :cond_10

    invoke-static {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->inZone(II)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 99
    :goto_c
    return v0

    .line 98
    :cond_d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 99
    :cond_10
    const/4 v0, 0x0

    goto :goto_c
.end method

.method static inZone(II)Z
    .registers 3

    .prologue
    .line 94
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/BtSettings;->slider(I)I

    move-result v0

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwModel;->zoneOfSlider(I)I

    move-result v0

    if-ne v0, p1, :cond_c

    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method private logUse(Z)V
    .registers 24

    .prologue
    .line 251
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->logged:Z

    if-nez v2, :cond_20

    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->wallStart:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_20

    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpg-double v2, v2, v4

    if-ltz v2, :cond_20

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-nez v2, :cond_21

    .line 259
    :cond_20
    :goto_20
    return-void

    .line 252
    :cond_21
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->logged:Z

    .line 254
    const/4 v3, 0x0

    :try_start_27
    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->wallStart:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 255
    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    long-to-int v8, v8

    const-string v9, "deepwave"

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v10, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->name:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-wide v11, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->uid:J

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->who:Ljava/lang/String;

    const-string v14, "bodytech"

    if-eqz p1, :cond_65

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    move-wide/from16 v16, v0

    .line 256
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v18

    const-wide/high16 v20, 0x403e000000000000L    # 30.0

    sub-double v18, v18, v20

    cmpg-double v2, v16, v18

    if-gez v2, :cond_65

    const/4 v15, 0x1

    .line 254
    :goto_5f
    invoke-static/range {v3 .. v15}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->record(Landroid/content/Context;JJILjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Z)V
    :try_end_62
    .catch Ljava/lang/Throwable; {:try_start_27 .. :try_end_62} :catch_63

    goto :goto_20

    .line 257
    :catch_63
    move-exception v2

    goto :goto_20

    .line 256
    :cond_65
    const/4 v15, 0x0

    goto :goto_5f
.end method

.method private remember(I)V
    .registers 9

    .prologue
    .line 234
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_5

    .line 239
    :cond_4
    :goto_4
    return-void

    .line 235
    :cond_5
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    aget-object v0, v0, v1

    iget v4, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->kind:I

    .line 236
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->session:[[I

    aget-object v0, v0, v4

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v1, v1, p1

    aput v1, v0, p1

    .line 237
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->uid:J

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v6, v0, p1

    move v5, p1

    invoke-virtual/range {v1 .. v6}, Lcom/isaigu/gymapp/bodytech/DwStore;->setLevel(JIII)V

    .line 238
    invoke-static {v4}, Lcom/isaigu/gymapp/bodytech/DwModel;->kind(I)Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->motor()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v0, v0, p1

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->top:[I

    aget v1, v1, p1

    if-le v0, v1, :cond_4

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->top:[I

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v1, v1, p1

    aput v1, v0, p1

    goto :goto_4
.end method


# virtual methods
.method adjust(II)V
    .registers 5

    .prologue
    .line 218
    if-ltz p1, :cond_b

    const/4 v0, 0x5

    if-ge p1, v0, :cond_b

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_c

    .line 221
    :cond_b
    :goto_b
    return-void

    .line 219
    :cond_c
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v1, v1, p1

    invoke-static {v1, p2}, Lcom/isaigu/gymapp/bodytech/DwModel;->step(II)I

    move-result v1

    aput v1, v0, p1

    .line 220
    invoke-direct {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwRun;->remember(I)V

    goto :goto_b
.end method

.method adjustAll(I)V
    .registers 4

    .prologue
    .line 225
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x5

    if-ge v0, v1, :cond_10

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_d

    invoke-virtual {p0, v0, p1}, Lcom/isaigu/gymapp/bodytech/DwRun;->adjust(II)V

    :cond_d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 226
    :cond_10
    return-void
.end method

.method adjustPause(I)V
    .registers 7

    .prologue
    const/4 v2, 0x0

    const/high16 v4, 0x42c80000    # 100.0f

    .line 280
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwModel;->pauseTurn([Z)I

    move-result v3

    move v1, v2

    move v0, v2

    .line 281
    :goto_b
    const/4 v2, 0x5

    if-ge v1, v2, :cond_25

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_22

    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/DwModel;->turn(I)I

    move-result v2

    if-ne v2, v3, :cond_22

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v2, v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 282
    :cond_25
    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pausePct:I

    .line 283
    if-lez v0, :cond_5a

    .line 284
    mul-int/2addr v1, v0

    int-to-float v1, v1

    div-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v1, p1}, Lcom/isaigu/gymapp/bodytech/DwModel;->step(II)I

    move-result v1

    .line 285
    int-to-float v1, v1

    mul-float/2addr v1, v4

    int-to-float v0, v0

    div-float v0, v1, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 286
    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pausePct:I

    if-ne v0, v1, :cond_42

    add-int/2addr v0, p1

    .line 290
    :cond_42
    :goto_42
    const/16 v1, 0x14

    const/16 v2, 0x64

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pausePct:I

    .line 291
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->uid:J

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pausePct:I

    invoke-virtual {v0, v2, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->setPausePct(JI)V

    .line 292
    return-void

    .line 288
    :cond_5a
    mul-int/lit8 v0, p1, 0x5

    add-int/2addr v0, v1

    goto :goto_42
.end method

.method inPhase()D
    .registers 7

    .prologue
    .line 150
    const-wide/16 v0, 0x0

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    sub-double/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    return-wide v0
.end method

.method keepAll()V
    .registers 3

    .prologue
    .line 230
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x5

    if-ge v0, v1, :cond_10

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_d

    invoke-direct {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->remember(I)V

    :cond_d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 231
    :cond_10
    return-void
.end method

.method kind()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;
    .registers 3

    .prologue
    .line 134
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_10

    const/4 v0, 0x0

    .line 135
    :goto_5
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v0, v1, v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v0

    return-object v0

    .line 134
    :cond_10
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    goto :goto_5
.end method

.method load(Lcom/isaigu/gymapp/bodytech/DwModel$Program;J)V
    .registers 12

    .prologue
    const/4 v1, 0x1

    const/4 v6, -0x1

    const/4 v5, 0x0

    const/4 v2, 0x0

    .line 67
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 68
    iput-wide p2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->uid:J

    .line 69
    iget-object v0, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v0, v0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->n:I

    .line 70
    invoke-virtual {p1}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->minutesArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    move v3, v2

    .line 71
    :goto_14
    const/4 v0, 0x5

    if-ge v3, v0, :cond_3e

    .line 72
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    iget-object v0, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->zones:[Z

    aget-boolean v0, v0, v3

    if-eqz v0, :cond_3c

    invoke-static {v3}, Lcom/isaigu/gymapp/bodytech/DwRun;->hasChannel(I)Z

    move-result v0

    if-eqz v0, :cond_3c

    move v0, v1

    :goto_26
    aput-boolean v0, v4, v3

    .line 73
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aput v2, v0, v3

    .line 74
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->top:[I

    aput v2, v0, v3

    .line 75
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aput v5, v0, v3

    .line 76
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->twitch:[F

    aput v5, v0, v3

    .line 71
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_14

    :cond_3c
    move v0, v2

    .line 72
    goto :goto_26

    .line 78
    :cond_3e
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->session:[[I

    array-length v4, v3

    move v0, v2

    :goto_42
    if-ge v0, v4, :cond_4c

    aget-object v5, v3, v0

    invoke-static {v5, v6}, Ljava/util/Arrays;->fill([II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 79
    :cond_4c
    iput v6, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 80
    iput v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 81
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 82
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    .line 83
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    .line 84
    iput v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->wave:I

    .line 85
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwStore;->smooth()Z

    move-result v0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    .line 86
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwStore;->pauseMassage()Z

    move-result v0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pauseMassage:Z

    .line 87
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v0, p2, p3}, Lcom/isaigu/gymapp/bodytech/DwStore;->pausePct(J)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pausePct:I

    .line 88
    return-void
.end method

.method pause()V
    .registers 3

    .prologue
    .line 178
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    .line 183
    :goto_5
    return-void

    .line 179
    :cond_6
    const/4 v0, 0x2

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 180
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 181
    invoke-direct {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->halt()V

    .line 182
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->ui:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_5
.end method

.method pauseLevel()I
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 273
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwModel;->pauseTurn([Z)I

    move-result v3

    move v1, v2

    move v0, v2

    .line 274
    :goto_9
    const/4 v2, 0x5

    if-ge v1, v2, :cond_23

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_20

    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/DwModel;->turn(I)I

    move-result v2

    if-ne v2, v3, :cond_20

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v2, v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    :cond_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 275
    :cond_23
    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pausePct:I

    mul-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method phaseLeft()D
    .registers 9

    .prologue
    .line 145
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_1a

    const/4 v0, 0x0

    .line 146
    :goto_5
    const-wide/16 v2, 0x0

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    aget v0, v1, v0

    int-to-double v0, v0

    const-wide/high16 v6, 0x404e000000000000L    # 60.0

    mul-double/2addr v0, v6

    add-double/2addr v0, v4

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    sub-double/2addr v0, v4

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    return-wide v0

    .line 145
    :cond_1a
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    goto :goto_5
.end method

.method recordIfDone()V
    .registers 11

    .prologue
    .line 242
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-nez v0, :cond_9

    .line 247
    :cond_8
    :goto_8
    return-void

    .line 243
    :cond_9
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v2

    const-wide v4, 0x3fe3333340000000L    # 0.6000000238418579

    mul-double/2addr v2, v4

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_8

    .line 244
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->uid:J

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    const-wide/high16 v8, 0x404e000000000000L    # 60.0

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    long-to-int v5, v6

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->top:[I

    invoke-virtual/range {v1 .. v6}, Lcom/isaigu/gymapp/bodytech/DwStore;->record(JLjava/lang/String;I[I)V

    .line 245
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    goto :goto_8
.end method

.method public run()V
    .registers 14

    .prologue
    .line 320
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    .line 382
    :goto_5
    return-void

    .line 321
    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 322
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->last:J

    sub-long v0, v4, v0

    .line 323
    iput-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->last:J

    .line 324
    const-wide/16 v2, 0x3e8

    cmp-long v2, v0, v2

    if-lez v2, :cond_18

    const-wide/16 v0, 0x3e8

    .line 325
    :cond_18
    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    long-to-double v0, v0

    const-wide v6, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v6

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 326
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwModel;->phaseAt([ID)[I

    move-result-object v0

    .line 327
    const/4 v1, 0x0

    aget v1, v0, v1

    if-gez v1, :cond_4d

    .line 328
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 329
    invoke-direct {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->halt()V

    .line 330
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->recordIfDone()V

    .line 331
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->logUse(Z)V

    .line 332
    const/4 v0, 0x3

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 334
    :try_start_44
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBeep;->stop()V
    :try_end_47
    .catch Ljava/lang/Throwable; {:try_start_44 .. :try_end_47} :catch_193

    .line 337
    :goto_47
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->ui:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_5

    .line 340
    :cond_4d
    const/4 v1, 0x0

    aget v1, v0, v1

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-eq v1, v2, :cond_5f

    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    aget v0, v0, v2

    int-to-double v2, v0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/isaigu/gymapp/bodytech/DwRun;->enter(IDJ)V

    .line 341
    :cond_5f
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v9

    .line 342
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    sub-double v10, v0, v2

    .line 343
    const/high16 v0, 0x3f800000    # 1.0f

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->softFrom:J

    sub-long v2, v4, v2

    long-to-float v1, v2

    const v2, 0x451c4000    # 2500.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 345
    const/4 v2, 0x0

    :goto_81
    const/4 v0, 0x5

    if-ge v2, v0, :cond_9f

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_9d

    iget v1, v9, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    iget-boolean v6, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    move-wide v4, v10

    invoke-static/range {v1 .. v6}, Lcom/isaigu/gymapp/bodytech/DwModel;->zoneFactor(II[ZDZ)F

    move-result v0

    mul-float/2addr v0, v8

    :goto_98
    aput v0, v7, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_81

    :cond_9d
    const/4 v0, 0x0

    goto :goto_98

    .line 346
    :cond_9f
    const/4 v0, 0x0

    .line 347
    const/4 v2, 0x0

    move v7, v0

    :goto_a2
    const/4 v0, 0x5

    if-ge v2, v0, :cond_d9

    .line 348
    iget-object v12, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->twitch:[F

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pauseMassage:Z

    if-eqz v0, :cond_d5

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_d5

    .line 349
    iget v1, v9, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    iget-boolean v6, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    move-wide v4, v10

    .line 348
    invoke-static/range {v1 .. v6}, Lcom/isaigu/gymapp/bodytech/DwModel;->pauseFactor(II[ZDZ)F

    move-result v0

    mul-float/2addr v0, v8

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pausePct:I

    int-to-float v1, v1

    mul-float/2addr v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    .line 349
    :goto_c4
    aput v0, v12, v2

    .line 350
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->twitch:[F

    aget v0, v0, v2

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_d7

    const/4 v0, 0x1

    :goto_d0
    or-int/2addr v0, v7

    .line 347
    add-int/lit8 v2, v2, 0x1

    move v7, v0

    goto :goto_a2

    .line 349
    :cond_d5
    const/4 v0, 0x0

    goto :goto_c4

    .line 350
    :cond_d7
    const/4 v0, 0x0

    goto :goto_d0

    .line 352
    :cond_d9
    const/4 v1, 0x0

    const/4 v8, 0x0

    .line 353
    const/4 v0, 0x1

    move v2, v0

    :goto_dd
    const/16 v0, 0x8

    if-gt v2, v0, :cond_127

    .line 354
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    const/4 v3, 0x0

    aput v3, v0, v2

    .line 355
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->hzs:[I

    iget v3, v9, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->carrier:I

    aput v3, v0, v2

    .line 356
    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/BtSettings;->slider(I)I

    move-result v0

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwModel;->zoneOfSlider(I)I

    move-result v0

    .line 357
    if-ltz v0, :cond_196

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v3, v3, v0

    if-nez v3, :cond_101

    move v0, v1

    .line 353
    :goto_fd
    add-int/lit8 v2, v2, 0x1

    move v1, v0

    goto :goto_dd

    .line 358
    :cond_101
    const/4 v3, 0x1

    add-int/lit8 v4, v2, -0x1

    shl-int/2addr v3, v4

    or-int/2addr v8, v3

    .line 359
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v4, v4, v0

    if-eqz v7, :cond_122

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->twitch:[F

    aget v0, v5, v0

    :goto_112
    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/BtSettings;->chGain(I)I

    move-result v5

    invoke-static {v4, v0, v5}, Lcom/isaigu/gymapp/bodytech/DwModel;->pct(IFI)I

    move-result v0

    aput v0, v3, v2

    .line 360
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    aget v0, v0, v2

    add-int/2addr v0, v1

    goto :goto_fd

    .line 359
    :cond_122
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v0, v5, v0

    goto :goto_112

    .line 362
    :cond_127
    if-nez v1, :cond_14b

    .line 363
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    if-nez v0, :cond_13d

    .line 364
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-static/range {v0 .. v8}, Lcom/isaigu/gymapp/bodytech/BtBridge;->program(Ljava/lang/String;[I[IIIIIIZ)Ljava/lang/String;

    .line 365
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    .line 380
    :cond_13d
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->ui:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 381
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    const-wide/16 v2, 0x96

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_5

    .line 368
    :cond_14b
    if-eqz v7, :cond_18a

    invoke-static {}, Lcom/isaigu/gymapp/bodytech/DwModel;->pauseBurst()[I

    move-result-object v0

    move-object v6, v0

    .line 369
    :goto_152
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->hzs:[I

    iget v3, v9, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->carrier:I

    iget v4, v9, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->us:I

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/bodytech/BtAus;->widthFor(II)I

    move-result v3

    iget v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->wave:I

    const/4 v5, 0x0

    aget v5, v6, v5

    const/4 v7, 0x1

    aget v6, v6, v7

    const/4 v7, 0x1

    const/4 v9, 0x1

    invoke-static/range {v0 .. v9}, Lcom/isaigu/gymapp/bodytech/BtBridge;->program(Ljava/lang/String;[I[IIIIIIIZ)Ljava/lang/String;

    move-result-object v0

    .line 371
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    .line 372
    const-string v1, "ok"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13d

    .line 373
    const-string v1, "no_suit"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_190

    .line 374
    const-string v0, "\u0423\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e \u043d\u0435 \u0435 \u0441\u0432\u044a\u0440\u0437\u0430\u043d\u043e \u2014 \u201e\u0421\u0432\u044a\u0440\u0436\u0438 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u201c \u0433\u043e\u0440\u0435"

    .line 375
    :goto_183
    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    .line 376
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->pause()V

    goto/16 :goto_5

    .line 368
    :cond_18a
    invoke-virtual {v9}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->burst()[I

    move-result-object v0

    move-object v6, v0

    goto :goto_152

    .line 375
    :cond_190
    const-string v0, "\u041d\u0430 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e \u0432\u044a\u0440\u0432\u0438 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430 \u2014 \u0441\u043f\u0440\u0438 \u044f, \u0437\u0430 \u0434\u0430 \u043f\u0443\u0441\u043d\u0435\u0448 Deep Wave"

    goto :goto_183

    .line 335
    :catch_193
    move-exception v0

    goto/16 :goto_47

    :cond_196
    move v0, v1

    goto/16 :goto_fd
.end method

.method skip()V
    .registers 8

    .prologue
    const/4 v6, 0x1

    const-wide/high16 v4, 0x404e000000000000L    # 60.0

    .line 204
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v6, :cond_c

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_10

    :cond_c
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_11

    .line 214
    :cond_10
    :goto_10
    return-void

    .line 205
    :cond_11
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    sub-double/2addr v0, v2

    div-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    .line 206
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    aget v1, v1, v2

    if-ge v0, v1, :cond_2f

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    const/4 v3, 0x0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, v1, v2

    .line 207
    :cond_2f
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iget v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    aget v2, v2, v3

    int-to-double v2, v2

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 208
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-ne v0, v6, :cond_4b

    .line 209
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 210
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_10

    .line 212
    :cond_4b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->ui:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_10
.end method

.method start()V
    .registers 5

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 156
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v3, :cond_10

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneCount()I

    move-result v0

    if-nez v0, :cond_11

    .line 175
    :cond_10
    :goto_10
    return-void

    .line 157
    :cond_11
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    .line 158
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eqz v0, :cond_1d

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_31

    .line 159
    :cond_1d
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 160
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 161
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    .line 162
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->wallStart:J

    .line 163
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->logged:Z

    .line 165
    :try_start_2e
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBeep;->start()V
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_2e .. :try_end_31} :catch_4a

    .line 169
    :cond_31
    :goto_31
    iput v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 170
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->last:J

    .line 171
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->last:J

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->softFrom:J

    .line 172
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    .line 173
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 174
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_10

    .line 166
    :catch_4a
    move-exception v0

    goto :goto_31
.end method

.method stop()V
    .registers 5

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 187
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v2, :cond_b

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_30

    :cond_b
    move v0, v2

    .line 188
    :goto_c
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v3, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 189
    invoke-direct {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->halt()V

    .line 190
    if-eqz v0, :cond_1f

    .line 191
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->recordIfDone()V

    .line 192
    invoke-direct {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwRun;->logUse(Z)V

    .line 194
    :try_start_1c
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBeep;->stop()V
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_1f} :catch_32

    .line 198
    :cond_1f
    :goto_1f
    if-eqz v0, :cond_26

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    if-eqz v0, :cond_26

    const/4 v1, 0x3

    :cond_26
    iput v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 199
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-nez v0, :cond_2f

    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 200
    :cond_2f
    return-void

    :cond_30
    move v0, v1

    .line 187
    goto :goto_c

    .line 195
    :catch_32
    move-exception v2

    goto :goto_1f
.end method

.method totalSec()D
    .registers 11

    .prologue
    .line 139
    const-wide/16 v2, 0x0

    .line 140
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    array-length v4, v1

    const/4 v0, 0x0

    :goto_6
    if-ge v0, v4, :cond_12

    aget v5, v1, v0

    int-to-double v6, v5

    const-wide/high16 v8, 0x404e000000000000L    # 60.0

    mul-double/2addr v6, v8

    add-double/2addr v2, v6

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 141
    :cond_12
    return-wide v2
.end method

.method zoneCount()I
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 126
    move v1, v2

    move v0, v2

    .line 127
    :goto_3
    const/4 v2, 0x5

    if-ge v1, v2, :cond_11

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_e

    add-int/lit8 v0, v0, 0x1

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 128
    :cond_11
    return v0
.end method
