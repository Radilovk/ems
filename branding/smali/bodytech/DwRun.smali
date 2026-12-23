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
    const/4 v4, 0x1

    const/16 v3, 0x9

    const/4 v2, 0x5

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    .line 28
    new-array v0, v2, [Z

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    .line 30
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    .line 31
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->top:[I

    .line 33
    filled-new-array {v3, v2}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->session:[[I

    .line 35
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    .line 36
    new-array v0, v3, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    .line 37
    new-array v0, v3, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->hzs:[I

    .line 39
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 40
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 45
    iput v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->wave:I

    .line 47
    iput-boolean v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    .line 52
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->who:Ljava/lang/String;

    .line 56
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    .line 57
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->ui:Ljava/lang/Runnable;

    .line 58
    return-void
.end method

.method static channels(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 98
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->channels(IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static channels(IZ)Ljava/lang/String;
    .registers 8

    .prologue
    .line 103
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 104
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE_SLIDERS:[[I

    aget-object v4, v0, p0

    .line 105
    const/4 v0, 0x0

    :goto_a
    array-length v1, v4

    if-ge v0, v1, :cond_47

    .line 106
    const/4 v1, 0x1

    move v2, v1

    :goto_f
    const/16 v1, 0x8

    if-gt v2, v1, :cond_44

    .line 107
    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/BtSettings;->slider(I)I

    move-result v1

    aget v5, v4, v0

    if-eq v1, v5, :cond_1f

    .line 106
    :cond_1b
    :goto_1b
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_f

    .line 108
    :cond_1f
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_2a

    const-string v1, " \u00b7 "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    :cond_2a
    const/16 v1, 0x43

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 110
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

    .line 105
    :cond_44
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 113
    :cond_47
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private enter(IDJ)V
    .registers 12

    .prologue
    .line 260
    iput p1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 261
    iput-wide p2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    .line 262
    iput-wide p4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->softFrom:J

    .line 263
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v0, v0, p1

    iget v2, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->kind:I

    .line 264
    const/4 v0, 0x0

    move v1, v0

    :goto_10
    const/4 v0, 0x5

    if-ge v1, v0, :cond_36

    .line 265
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->session:[[I

    aget-object v0, v0, v2

    aget v0, v0, v1

    if-ltz v0, :cond_29

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->session:[[I

    aget-object v0, v0, v2

    aget v0, v0, v1

    :goto_23
    aput v0, v3, v1

    .line 264
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_10

    .line 265
    :cond_29
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->uid:J

    invoke-virtual {v0, v4, v5, v2, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->level(JII)I

    move-result v0

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/bodytech/DwModel;->startLevel(II)I

    move-result v0

    goto :goto_23

    .line 267
    :cond_36
    const-wide/16 v0, 0x0

    cmpl-double v0, p2, v0

    if-lez v0, :cond_3f

    .line 269
    :try_start_3c
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBeep;->start()V
    :try_end_3f
    .catch Ljava/lang/Throwable; {:try_start_3c .. :try_end_3f} :catch_40

    .line 273
    :cond_3f
    :goto_3f
    return-void

    .line 270
    :catch_40
    move-exception v0

    goto :goto_3f
.end method

.method private halt()V
    .registers 10

    .prologue
    const/4 v1, 0x0

    const/4 v7, 0x1

    const/4 v3, 0x0

    .line 253
    move v0, v7

    :goto_4
    const/16 v2, 0x8

    if-gt v0, v2, :cond_f

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    aput v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_f
    move v0, v3

    .line 254
    :goto_10
    const/4 v2, 0x5

    if-ge v0, v2, :cond_1b

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    const/4 v4, 0x0

    aput v4, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    .line 255
    :cond_1b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    move-object v2, v1

    move v4, v3

    move v5, v3

    move v6, v3

    move v8, v3

    invoke-static/range {v0 .. v8}, Lcom/isaigu/gymapp/bodytech/BtBridge;->program(Ljava/lang/String;[I[IIIIIIZ)Ljava/lang/String;

    .line 256
    iput-boolean v7, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    .line 257
    return-void
.end method

.method static hasChannel(I)Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 89
    move v1, v0

    :goto_2
    const/16 v2, 0x8

    if-gt v1, v2, :cond_10

    invoke-static {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->inZone(II)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 90
    :goto_c
    return v0

    .line 89
    :cond_d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 90
    :cond_10
    const/4 v0, 0x0

    goto :goto_c
.end method

.method static inZone(II)Z
    .registers 3

    .prologue
    .line 85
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
    .line 242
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

    .line 250
    :cond_20
    :goto_20
    return-void

    .line 243
    :cond_21
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->logged:Z

    .line 245
    const/4 v3, 0x0

    :try_start_27
    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->wallStart:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 246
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

    .line 247
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v18

    const-wide/high16 v20, 0x403e000000000000L    # 30.0

    sub-double v18, v18, v20

    cmpg-double v2, v16, v18

    if-gez v2, :cond_65

    const/4 v15, 0x1

    .line 245
    :goto_5f
    invoke-static/range {v3 .. v15}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->record(Landroid/content/Context;JJILjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Z)V
    :try_end_62
    .catch Ljava/lang/Throwable; {:try_start_27 .. :try_end_62} :catch_63

    goto :goto_20

    .line 248
    :catch_63
    move-exception v2

    goto :goto_20

    .line 247
    :cond_65
    const/4 v15, 0x0

    goto :goto_5f
.end method

.method private remember(I)V
    .registers 9

    .prologue
    .line 225
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_5

    .line 230
    :cond_4
    :goto_4
    return-void

    .line 226
    :cond_5
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    aget-object v0, v0, v1

    iget v4, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->kind:I

    .line 227
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->session:[[I

    aget-object v0, v0, v4

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v1, v1, p1

    aput v1, v0, p1

    .line 228
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->uid:J

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v6, v0, p1

    move v5, p1

    invoke-virtual/range {v1 .. v6}, Lcom/isaigu/gymapp/bodytech/DwStore;->setLevel(JIII)V

    .line 229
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
    .line 209
    if-ltz p1, :cond_b

    const/4 v0, 0x5

    if-ge p1, v0, :cond_b

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_c

    .line 212
    :cond_b
    :goto_b
    return-void

    .line 210
    :cond_c
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v1, v1, p1

    invoke-static {v1, p2}, Lcom/isaigu/gymapp/bodytech/DwModel;->step(II)I

    move-result v1

    aput v1, v0, p1

    .line 211
    invoke-direct {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwRun;->remember(I)V

    goto :goto_b
.end method

.method adjustAll(I)V
    .registers 4

    .prologue
    .line 216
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

    .line 217
    :cond_10
    return-void
.end method

.method inPhase()D
    .registers 7

    .prologue
    .line 141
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
    .line 221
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

    .line 222
    :cond_10
    return-void
.end method

.method kind()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;
    .registers 3

    .prologue
    .line 125
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_10

    const/4 v0, 0x0

    .line 126
    :goto_5
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v0, v1, v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v0

    return-object v0

    .line 125
    :cond_10
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    goto :goto_5
.end method

.method load(Lcom/isaigu/gymapp/bodytech/DwModel$Program;J)V
    .registers 12

    .prologue
    const/4 v1, 0x1

    const/4 v6, -0x1

    const/4 v2, 0x0

    .line 61
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 62
    iput-wide p2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->uid:J

    .line 63
    iget-object v0, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v0, v0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->n:I

    .line 64
    invoke-virtual {p1}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->minutesArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    move v3, v2

    .line 65
    :goto_13
    const/4 v0, 0x5

    if-ge v3, v0, :cond_3a

    .line 66
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    iget-object v0, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->zones:[Z

    aget-boolean v0, v0, v3

    if-eqz v0, :cond_38

    invoke-static {v3}, Lcom/isaigu/gymapp/bodytech/DwRun;->hasChannel(I)Z

    move-result v0

    if-eqz v0, :cond_38

    move v0, v1

    :goto_25
    aput-boolean v0, v4, v3

    .line 67
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aput v2, v0, v3

    .line 68
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->top:[I

    aput v2, v0, v3

    .line 69
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    const/4 v4, 0x0

    aput v4, v0, v3

    .line 65
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_13

    :cond_38
    move v0, v2

    .line 66
    goto :goto_25

    .line 71
    :cond_3a
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->session:[[I

    array-length v4, v3

    move v0, v2

    :goto_3e
    if-ge v0, v4, :cond_48

    aget-object v5, v3, v0

    invoke-static {v5, v6}, Ljava/util/Arrays;->fill([II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3e

    .line 72
    :cond_48
    iput v6, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 73
    iput v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 74
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 75
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    .line 76
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    .line 77
    iput v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->wave:I

    .line 78
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwStore;->smooth()Z

    move-result v0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    .line 79
    return-void
.end method

.method pause()V
    .registers 3

    .prologue
    .line 169
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    .line 174
    :goto_5
    return-void

    .line 170
    :cond_6
    const/4 v0, 0x2

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 171
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 172
    invoke-direct {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->halt()V

    .line 173
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->ui:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_5
.end method

.method phaseLeft()D
    .registers 9

    .prologue
    .line 136
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_1a

    const/4 v0, 0x0

    .line 137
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

    .line 136
    :cond_1a
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    goto :goto_5
.end method

.method recordIfDone()V
    .registers 11

    .prologue
    .line 233
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-nez v0, :cond_9

    .line 238
    :cond_8
    :goto_8
    return-void

    .line 234
    :cond_9
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v2

    const-wide v4, 0x3fe3333340000000L    # 0.6000000238418579

    mul-double/2addr v2, v4

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_8

    .line 235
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

    .line 236
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    goto :goto_8
.end method

.method public run()V
    .registers 16

    .prologue
    const-wide/16 v0, 0x3e8

    const/4 v14, 0x0

    const/4 v7, 0x1

    const/4 v10, 0x0

    .line 277
    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v2, v7, :cond_a

    .line 333
    :goto_9
    return-void

    .line 278
    :cond_a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 279
    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->last:J

    sub-long v2, v4, v2

    .line 280
    iput-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->last:J

    .line 281
    cmp-long v6, v2, v0

    if-lez v6, :cond_13d

    .line 282
    :goto_18
    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    long-to-double v0, v0

    const-wide v8, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v8

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 283
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwModel;->phaseAt([ID)[I

    move-result-object v0

    .line 284
    aget v1, v0, v10

    if-gez v1, :cond_4b

    .line 285
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 286
    invoke-direct {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->halt()V

    .line 287
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->recordIfDone()V

    .line 288
    invoke-direct {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwRun;->logUse(Z)V

    .line 289
    const/4 v0, 0x3

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 291
    :try_start_42
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBeep;->stop()V
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_42 .. :try_end_45} :catch_13a

    .line 294
    :goto_45
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->ui:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_9

    .line 297
    :cond_4b
    aget v1, v0, v10

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-eq v1, v2, :cond_5a

    aget v1, v0, v10

    aget v0, v0, v7

    int-to-double v2, v0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/isaigu/gymapp/bodytech/DwRun;->enter(IDJ)V

    .line 298
    :cond_5a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v9

    .line 299
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    sub-double v12, v0, v2

    .line 300
    const/high16 v0, 0x3f800000    # 1.0f

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->softFrom:J

    sub-long v2, v4, v2

    long-to-float v1, v2

    const v2, 0x451c4000    # 2500.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v8

    move v2, v10

    .line 302
    :goto_7c
    const/4 v0, 0x5

    if-ge v2, v0, :cond_9a

    iget-object v11, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_98

    iget v1, v9, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    iget-boolean v6, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    move-wide v4, v12

    invoke-static/range {v1 .. v6}, Lcom/isaigu/gymapp/bodytech/DwModel;->zoneFactor(II[ZDZ)F

    move-result v0

    mul-float/2addr v0, v8

    :goto_93
    aput v0, v11, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7c

    :cond_98
    const/4 v0, 0x0

    goto :goto_93

    :cond_9a
    move v1, v7

    move v8, v10

    move v0, v10

    .line 304
    :goto_9d
    const/16 v2, 0x8

    if-gt v1, v2, :cond_dd

    .line 305
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    aput v10, v2, v1

    .line 306
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->hzs:[I

    iget v3, v9, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->carrier:I

    aput v3, v2, v1

    .line 307
    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/BtSettings;->slider(I)I

    move-result v2

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/DwModel;->zoneOfSlider(I)I

    move-result v2

    .line 308
    if-ltz v2, :cond_bb

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v3, v3, v2

    if-nez v3, :cond_be

    .line 304
    :cond_bb
    :goto_bb
    add-int/lit8 v1, v1, 0x1

    goto :goto_9d

    .line 309
    :cond_be
    add-int/lit8 v3, v1, -0x1

    shl-int v3, v7, v3

    or-int/2addr v8, v3

    .line 310
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v4, v4, v2

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v2, v5, v2

    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/BtSettings;->chGain(I)I

    move-result v5

    invoke-static {v4, v2, v5}, Lcom/isaigu/gymapp/bodytech/DwModel;->pct(IFI)I

    move-result v2

    aput v2, v3, v1

    .line 311
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    aget v2, v2, v1

    add-int/2addr v0, v2

    goto :goto_bb

    .line 313
    :cond_dd
    if-nez v0, :cond_ff

    .line 314
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    if-nez v0, :cond_f1

    .line 315
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    move-object v1, v14

    move-object v2, v14

    move v3, v10

    move v4, v10

    move v5, v10

    move v6, v10

    move v8, v10

    invoke-static/range {v0 .. v8}, Lcom/isaigu/gymapp/bodytech/BtBridge;->program(Ljava/lang/String;[I[IIIIIIZ)Ljava/lang/String;

    .line 316
    iput-boolean v7, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    .line 331
    :cond_f1
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->ui:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 332
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    const-wide/16 v2, 0x96

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_9

    .line 319
    :cond_ff
    invoke-virtual {v9}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->burst()[I

    move-result-object v6

    .line 320
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->hzs:[I

    iget v3, v9, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->carrier:I

    iget v4, v9, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->us:I

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/bodytech/BtAus;->widthFor(II)I

    move-result v3

    iget v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->wave:I

    aget v5, v6, v10

    aget v6, v6, v7

    move v9, v7

    invoke-static/range {v0 .. v9}, Lcom/isaigu/gymapp/bodytech/BtBridge;->program(Ljava/lang/String;[I[IIIIIIIZ)Ljava/lang/String;

    move-result-object v0

    .line 322
    iput-boolean v10, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    .line 323
    const-string v1, "ok"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f1

    .line 324
    const-string v1, "no_suit"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_137

    .line 325
    const-string v0, "\u0423\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e \u043d\u0435 \u0435 \u0441\u0432\u044a\u0440\u0437\u0430\u043d\u043e \u2014 \u201e\u0421\u0432\u044a\u0440\u0436\u0438 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u201c \u0433\u043e\u0440\u0435"

    .line 326
    :goto_130
    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    .line 327
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->pause()V

    goto/16 :goto_9

    .line 326
    :cond_137
    const-string v0, "\u041d\u0430 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e \u0432\u044a\u0440\u0432\u0438 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430 \u2014 \u0441\u043f\u0440\u0438 \u044f, \u0437\u0430 \u0434\u0430 \u043f\u0443\u0441\u043d\u0435\u0448 Deep Wave"

    goto :goto_130

    .line 292
    :catch_13a
    move-exception v0

    goto/16 :goto_45

    :cond_13d
    move-wide v0, v2

    goto/16 :goto_18
.end method

.method skip()V
    .registers 8

    .prologue
    const/4 v6, 0x1

    const-wide/high16 v4, 0x404e000000000000L    # 60.0

    .line 195
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v6, :cond_c

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_10

    :cond_c
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_11

    .line 205
    :cond_10
    :goto_10
    return-void

    .line 196
    :cond_11
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    sub-double/2addr v0, v2

    div-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    .line 197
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

    .line 198
    :cond_2f
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iget v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    aget v2, v2, v3

    int-to-double v2, v2

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 199
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-ne v0, v6, :cond_4b

    .line 200
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 201
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_10

    .line 203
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

    .line 147
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v3, :cond_10

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneCount()I

    move-result v0

    if-nez v0, :cond_11

    .line 166
    :cond_10
    :goto_10
    return-void

    .line 148
    :cond_11
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    .line 149
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eqz v0, :cond_1d

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_31

    .line 150
    :cond_1d
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 151
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 152
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    .line 153
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->wallStart:J

    .line 154
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->logged:Z

    .line 156
    :try_start_2e
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBeep;->start()V
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_2e .. :try_end_31} :catch_4a

    .line 160
    :cond_31
    :goto_31
    iput v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 161
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->last:J

    .line 162
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->last:J

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->softFrom:J

    .line 163
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    .line 164
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 165
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_10

    .line 157
    :catch_4a
    move-exception v0

    goto :goto_31
.end method

.method stop()V
    .registers 5

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 178
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v2, :cond_b

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_30

    :cond_b
    move v0, v2

    .line 179
    :goto_c
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v3, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 180
    invoke-direct {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->halt()V

    .line 181
    if-eqz v0, :cond_1f

    .line 182
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->recordIfDone()V

    .line 183
    invoke-direct {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwRun;->logUse(Z)V

    .line 185
    :try_start_1c
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBeep;->stop()V
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_1f} :catch_32

    .line 189
    :cond_1f
    :goto_1f
    if-eqz v0, :cond_26

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    if-eqz v0, :cond_26

    const/4 v1, 0x3

    :cond_26
    iput v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 190
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-nez v0, :cond_2f

    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 191
    :cond_2f
    return-void

    :cond_30
    move v0, v1

    .line 178
    goto :goto_c

    .line 186
    :catch_32
    move-exception v2

    goto :goto_1f
.end method

.method totalSec()D
    .registers 11

    .prologue
    .line 130
    const-wide/16 v2, 0x0

    .line 131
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

    .line 132
    :cond_12
    return-wide v2
.end method

.method zoneCount()I
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 117
    move v1, v2

    move v0, v2

    .line 118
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

    .line 119
    :cond_11
    return v0
.end method
