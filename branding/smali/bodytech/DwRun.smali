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

.field static final TICK_MS:J = 0xc8L


# instance fields
.field cur:I

.field elapsed:D

.field error:Ljava/lang/String;

.field final handler:Landroid/os/Handler;

.field private final hzs:[I

.field private last:J

.field final level:[I

.field final live:[F

.field mac:Ljava/lang/String;

.field minutes:[I

.field n:I

.field final pcts:[I

.field phaseStart:D

.field prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

.field recorded:Z

.field private sentOff:Z

.field private final session:[[I

.field private softFrom:J

.field state:I

.field final store:Lcom/isaigu/gymapp/bodytech/DwStore;

.field final top:[I

.field final ui:Ljava/lang/Runnable;

.field uid:J

.field wave:I

.field final zoneOn:[Z


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwStore;Ljava/lang/Runnable;)V
    .registers 7

    .prologue
    const/16 v3, 0x9

    const/4 v2, 0x3

    .line 49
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
    const/4 v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->wave:I

    .line 50
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    .line 51
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->ui:Ljava/lang/Runnable;

    .line 52
    return-void
.end method

.method static channels(I)Ljava/lang/String;
    .registers 4

    .prologue
    .line 88
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 89
    const/4 v0, 0x1

    :goto_6
    const/16 v2, 0x8

    if-gt v0, v2, :cond_28

    .line 90
    invoke-static {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->inZone(II)Z

    move-result v2

    if-nez v2, :cond_13

    .line 89
    :goto_10
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 91
    :cond_13
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_1e

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    :cond_1e
    const/16 v2, 0x43

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_10

    .line 94
    :cond_28
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private enter(IDJ)V
    .registers 12

    .prologue
    .line 221
    iput p1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 222
    iput-wide p2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    .line 223
    iput-wide p4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->softFrom:J

    .line 224
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v0, v0, p1

    iget v2, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->kind:I

    .line 225
    const/4 v0, 0x0

    move v1, v0

    :goto_10
    const/4 v0, 0x3

    if-ge v1, v0, :cond_36

    .line 226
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

    .line 225
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_10

    .line 226
    :cond_29
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->uid:J

    invoke-virtual {v0, v4, v5, v2, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->level(JII)I

    move-result v0

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/bodytech/DwModel;->startLevel(II)I

    move-result v0

    goto :goto_23

    .line 228
    :cond_36
    const-wide/16 v0, 0x0

    cmpl-double v0, p2, v0

    if-lez v0, :cond_3f

    .line 230
    :try_start_3c
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBeep;->start()V
    :try_end_3f
    .catch Ljava/lang/Throwable; {:try_start_3c .. :try_end_3f} :catch_40

    .line 234
    :cond_3f
    :goto_3f
    return-void

    .line 231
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

    .line 214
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

    .line 215
    :goto_10
    const/4 v2, 0x3

    if-ge v0, v2, :cond_1b

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    const/4 v4, 0x0

    aput v4, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    .line 216
    :cond_1b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    move-object v2, v1

    move v4, v3

    move v5, v3

    move v6, v3

    move v8, v3

    invoke-static/range {v0 .. v8}, Lcom/isaigu/gymapp/bodytech/BtBridge;->program(Ljava/lang/String;[I[IIIIIIZ)Ljava/lang/String;

    .line 217
    iput-boolean v7, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    .line 218
    return-void
.end method

.method static hasChannel(I)Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 82
    move v1, v0

    :goto_2
    const/16 v2, 0x8

    if-gt v1, v2, :cond_10

    invoke-static {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->inZone(II)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 83
    :goto_c
    return v0

    .line 82
    :cond_d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 83
    :cond_10
    const/4 v0, 0x0

    goto :goto_c
.end method

.method static inZone(II)Z
    .registers 3

    .prologue
    .line 78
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

.method private remember(I)V
    .registers 9

    .prologue
    .line 198
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_5

    .line 203
    :cond_4
    :goto_4
    return-void

    .line 199
    :cond_5
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    aget-object v0, v0, v1

    iget v4, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->kind:I

    .line 200
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->session:[[I

    aget-object v0, v0, v4

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v1, v1, p1

    aput v1, v0, p1

    .line 201
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->uid:J

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v6, v0, p1

    move v5, p1

    invoke-virtual/range {v1 .. v6}, Lcom/isaigu/gymapp/bodytech/DwStore;->setLevel(JIII)V

    .line 202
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
    .line 187
    if-ltz p1, :cond_b

    const/4 v0, 0x3

    if-ge p1, v0, :cond_b

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_c

    .line 190
    :cond_b
    :goto_b
    return-void

    .line 188
    :cond_c
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v1, v1, p1

    invoke-static {v1, p2}, Lcom/isaigu/gymapp/bodytech/DwModel;->step(II)I

    move-result v1

    aput v1, v0, p1

    .line 189
    invoke-direct {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwRun;->remember(I)V

    goto :goto_b
.end method

.method adjustAll(I)V
    .registers 4

    .prologue
    .line 194
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x3

    if-ge v0, v1, :cond_10

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_d

    invoke-virtual {p0, v0, p1}, Lcom/isaigu/gymapp/bodytech/DwRun;->adjust(II)V

    :cond_d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 195
    :cond_10
    return-void
.end method

.method inPhase()D
    .registers 7

    .prologue
    .line 122
    const-wide/16 v0, 0x0

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    sub-double/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    return-wide v0
.end method

.method kind()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;
    .registers 3

    .prologue
    .line 106
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_10

    const/4 v0, 0x0

    .line 107
    :goto_5
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v0, v1, v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v0

    return-object v0

    .line 106
    :cond_10
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    goto :goto_5
.end method

.method load(Lcom/isaigu/gymapp/bodytech/DwModel$Program;J)V
    .registers 10

    .prologue
    const/4 v5, -0x1

    const/4 v1, 0x0

    .line 55
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 56
    iput-wide p2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->uid:J

    .line 57
    iget-object v0, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v0, v0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->n:I

    .line 58
    invoke-virtual {p1}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->minutesArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    move v2, v1

    .line 59
    :goto_12
    const/4 v0, 0x3

    if-ge v2, v0, :cond_39

    .line 60
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    iget-object v0, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->zones:[Z

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_37

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/DwRun;->hasChannel(I)Z

    move-result v0

    if-eqz v0, :cond_37

    const/4 v0, 0x1

    :goto_24
    aput-boolean v0, v3, v2

    .line 61
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aput v1, v0, v2

    .line 62
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->top:[I

    aput v1, v0, v2

    .line 63
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    const/4 v3, 0x0

    aput v3, v0, v2

    .line 59
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_12

    :cond_37
    move v0, v1

    .line 60
    goto :goto_24

    .line 65
    :cond_39
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->session:[[I

    array-length v3, v2

    move v0, v1

    :goto_3d
    if-ge v0, v3, :cond_47

    aget-object v4, v2, v0

    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3d

    .line 66
    :cond_47
    iput v5, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 67
    iput v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 68
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 69
    iput-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    .line 70
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    .line 71
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwStore;->wave()I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->wave:I

    .line 72
    return-void
.end method

.method pause()V
    .registers 3

    .prologue
    .line 148
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    .line 153
    :goto_5
    return-void

    .line 149
    :cond_6
    const/4 v0, 0x2

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 150
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 151
    invoke-direct {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->halt()V

    .line 152
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->ui:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_5
.end method

.method phaseLeft()D
    .registers 9

    .prologue
    .line 117
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_1a

    const/4 v0, 0x0

    .line 118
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

    .line 117
    :cond_1a
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    goto :goto_5
.end method

.method recordIfDone()V
    .registers 11

    .prologue
    .line 206
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-nez v0, :cond_9

    .line 211
    :cond_8
    :goto_8
    return-void

    .line 207
    :cond_9
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v2

    const-wide v4, 0x3fe3333340000000L    # 0.6000000238418579

    mul-double/2addr v2, v4

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_8

    .line 208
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

    .line 209
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    goto :goto_8
.end method

.method public run()V
    .registers 16

    .prologue
    const-wide/16 v0, 0x3e8

    const/4 v14, 0x0

    const/4 v11, 0x3

    const/4 v7, 0x1

    const/4 v10, 0x0

    .line 238
    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v2, v7, :cond_b

    .line 293
    :goto_a
    return-void

    .line 239
    :cond_b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 240
    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->last:J

    sub-long v2, v4, v2

    .line 241
    iput-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->last:J

    .line 242
    cmp-long v6, v2, v0

    if-lez v6, :cond_136

    .line 243
    :goto_19
    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    long-to-double v0, v0

    const-wide v8, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v8

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 244
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwModel;->phaseAt([ID)[I

    move-result-object v0

    .line 245
    aget v1, v0, v10

    if-gez v1, :cond_48

    .line 246
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 247
    invoke-direct {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->halt()V

    .line 248
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->recordIfDone()V

    .line 249
    iput v11, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 251
    :try_start_3f
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBeep;->stop()V
    :try_end_42
    .catch Ljava/lang/Throwable; {:try_start_3f .. :try_end_42} :catch_133

    .line 254
    :goto_42
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->ui:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_a

    .line 257
    :cond_48
    aget v1, v0, v10

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-eq v1, v2, :cond_57

    aget v1, v0, v10

    aget v0, v0, v7

    int-to-double v2, v0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/isaigu/gymapp/bodytech/DwRun;->enter(IDJ)V

    .line 258
    :cond_57
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v3

    .line 259
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iget-wide v8, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    sub-double v8, v0, v8

    .line 260
    const/high16 v0, 0x3f800000    # 1.0f

    iget-wide v12, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->softFrom:J

    sub-long/2addr v4, v12

    long-to-float v1, v4

    const v2, 0x451c4000    # 2500.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    move v1, v10

    .line 262
    :goto_78
    if-ge v1, v11, :cond_93

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_91

    iget v0, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    invoke-static {v0, v1, v5, v8, v9}, Lcom/isaigu/gymapp/bodytech/DwModel;->zoneFactor(II[ZD)F

    move-result v0

    mul-float/2addr v0, v2

    :goto_8b
    aput v0, v4, v1

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_78

    :cond_91
    const/4 v0, 0x0

    goto :goto_8b

    :cond_93
    move v1, v7

    move v8, v10

    move v0, v10

    .line 264
    :goto_96
    const/16 v2, 0x8

    if-gt v1, v2, :cond_d6

    .line 265
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    aput v10, v2, v1

    .line 266
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->hzs:[I

    iget v4, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->carrier:I

    aput v4, v2, v1

    .line 267
    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/BtSettings;->slider(I)I

    move-result v2

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/DwModel;->zoneOfSlider(I)I

    move-result v2

    .line 268
    if-ltz v2, :cond_b4

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v4, v4, v2

    if-nez v4, :cond_b7

    .line 264
    :cond_b4
    :goto_b4
    add-int/lit8 v1, v1, 0x1

    goto :goto_96

    .line 269
    :cond_b7
    add-int/lit8 v4, v1, -0x1

    shl-int v4, v7, v4

    or-int/2addr v8, v4

    .line 270
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v5, v5, v2

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v2, v6, v2

    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/BtSettings;->chGain(I)I

    move-result v6

    invoke-static {v5, v2, v6}, Lcom/isaigu/gymapp/bodytech/DwModel;->pct(IFI)I

    move-result v2

    aput v2, v4, v1

    .line 271
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    aget v2, v2, v1

    add-int/2addr v0, v2

    goto :goto_b4

    .line 273
    :cond_d6
    if-nez v0, :cond_f8

    .line 274
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    if-nez v0, :cond_ea

    .line 275
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    move-object v1, v14

    move-object v2, v14

    move v3, v10

    move v4, v10

    move v5, v10

    move v6, v10

    move v8, v10

    invoke-static/range {v0 .. v8}, Lcom/isaigu/gymapp/bodytech/BtBridge;->program(Ljava/lang/String;[I[IIIIIIZ)Ljava/lang/String;

    .line 276
    iput-boolean v7, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    .line 291
    :cond_ea
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->ui:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 292
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_a

    .line 279
    :cond_f8
    invoke-virtual {v3}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->burst()[I

    move-result-object v6

    .line 280
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->hzs:[I

    iget v4, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->carrier:I

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->us:I

    invoke-static {v4, v3}, Lcom/isaigu/gymapp/bodytech/BtAus;->widthFor(II)I

    move-result v3

    iget v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->wave:I

    aget v5, v6, v10

    aget v6, v6, v7

    move v9, v7

    invoke-static/range {v0 .. v9}, Lcom/isaigu/gymapp/bodytech/BtBridge;->program(Ljava/lang/String;[I[IIIIIIIZ)Ljava/lang/String;

    move-result-object v0

    .line 282
    iput-boolean v10, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    .line 283
    const-string v1, "ok"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_ea

    .line 284
    const-string v1, "no_suit"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_130

    .line 285
    const-string v0, "\u041a\u043e\u0441\u0442\u044e\u043c\u044a\u0442 \u043d\u0435 \u0435 \u0441\u0432\u044a\u0440\u0437\u0430\u043d \u2014 \u0441\u0432\u044a\u0440\u0436\u0438 \u0433\u043e \u043e\u0442 \u0435\u043a\u0440\u0430\u043d\u0430 \u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430"

    .line 286
    :goto_129
    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    .line 287
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->pause()V

    goto/16 :goto_a

    .line 286
    :cond_130
    const-string v0, "\u041d\u0430 \u043a\u043e\u0441\u0442\u044e\u043c\u0430 \u0432\u044a\u0440\u0432\u0438 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430 \u2014 \u0441\u043f\u0440\u0438 \u044f, \u0437\u0430 \u0434\u0430 \u043f\u0443\u0441\u043d\u0435\u0448 Deep Wave"

    goto :goto_129

    .line 252
    :catch_133
    move-exception v0

    goto/16 :goto_42

    :cond_136
    move-wide v0, v2

    goto/16 :goto_19
.end method

.method skip()V
    .registers 8

    .prologue
    const/4 v6, 0x1

    const-wide/high16 v4, 0x404e000000000000L    # 60.0

    .line 173
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v6, :cond_c

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_10

    :cond_c
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_11

    .line 183
    :cond_10
    :goto_10
    return-void

    .line 174
    :cond_11
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    sub-double/2addr v0, v2

    div-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    .line 175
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

    .line 176
    :cond_2f
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iget v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    aget v2, v2, v3

    int-to-double v2, v2

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 177
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-ne v0, v6, :cond_4b

    .line 178
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 179
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_10

    .line 181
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

    .line 128
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v3, :cond_10

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneCount()I

    move-result v0

    if-nez v0, :cond_11

    .line 145
    :cond_10
    :goto_10
    return-void

    .line 129
    :cond_11
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    .line 130
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eqz v0, :cond_1d

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_29

    .line 131
    :cond_1d
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 132
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 133
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    .line 135
    :try_start_26
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBeep;->start()V
    :try_end_29
    .catch Ljava/lang/Throwable; {:try_start_26 .. :try_end_29} :catch_42

    .line 139
    :cond_29
    :goto_29
    iput v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 140
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->last:J

    .line 141
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->last:J

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->softFrom:J

    .line 142
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    .line 143
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 144
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_10

    .line 136
    :catch_42
    move-exception v0

    goto :goto_29
.end method

.method stop()V
    .registers 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 157
    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v2, v0, :cond_b

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2c

    .line 158
    :cond_b
    :goto_b
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v2, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 159
    invoke-direct {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->halt()V

    .line 160
    if-eqz v0, :cond_1b

    .line 161
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->recordIfDone()V

    .line 163
    :try_start_18
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBeep;->stop()V
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_1b} :catch_2e

    .line 167
    :cond_1b
    :goto_1b
    if-eqz v0, :cond_22

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    if-eqz v0, :cond_22

    const/4 v1, 0x3

    :cond_22
    iput v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 168
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-nez v0, :cond_2b

    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 169
    :cond_2b
    return-void

    :cond_2c
    move v0, v1

    .line 157
    goto :goto_b

    .line 164
    :catch_2e
    move-exception v2

    goto :goto_1b
.end method

.method totalSec()D
    .registers 11

    .prologue
    .line 111
    const-wide/16 v2, 0x0

    .line 112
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

    .line 113
    :cond_12
    return-wide v2
.end method

.method zoneCount()I
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 98
    move v1, v2

    move v0, v2

    .line 99
    :goto_3
    const/4 v2, 0x3

    if-ge v1, v2, :cond_11

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_e

    add-int/lit8 v0, v0, 0x1

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 100
    :cond_11
    return v0
.end method
