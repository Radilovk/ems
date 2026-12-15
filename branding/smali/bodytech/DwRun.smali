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

.field wave:I

.field final zoneOn:[Z


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwStore;Ljava/lang/Runnable;)V
    .registers 8

    .prologue
    const/4 v4, 0x1

    const/16 v3, 0x9

    const/4 v2, 0x3

    .line 51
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
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    .line 53
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->ui:Ljava/lang/Runnable;

    .line 54
    return-void
.end method

.method static channels(I)Ljava/lang/String;
    .registers 4

    .prologue
    .line 91
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 92
    const/4 v0, 0x1

    :goto_6
    const/16 v2, 0x8

    if-gt v0, v2, :cond_28

    .line 93
    invoke-static {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->inZone(II)Z

    move-result v2

    if-nez v2, :cond_13

    .line 92
    :goto_10
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 94
    :cond_13
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_1e

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    :cond_1e
    const/16 v2, 0x43

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_10

    .line 97
    :cond_28
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private enter(IDJ)V
    .registers 12

    .prologue
    .line 229
    iput p1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 230
    iput-wide p2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    .line 231
    iput-wide p4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->softFrom:J

    .line 232
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v0, v0, p1

    iget v2, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->kind:I

    .line 233
    const/4 v0, 0x0

    move v1, v0

    :goto_10
    const/4 v0, 0x3

    if-ge v1, v0, :cond_36

    .line 234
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

    .line 233
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_10

    .line 234
    :cond_29
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->uid:J

    invoke-virtual {v0, v4, v5, v2, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->level(JII)I

    move-result v0

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/bodytech/DwModel;->startLevel(II)I

    move-result v0

    goto :goto_23

    .line 236
    :cond_36
    const-wide/16 v0, 0x0

    cmpl-double v0, p2, v0

    if-lez v0, :cond_3f

    .line 238
    :try_start_3c
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBeep;->start()V
    :try_end_3f
    .catch Ljava/lang/Throwable; {:try_start_3c .. :try_end_3f} :catch_40

    .line 242
    :cond_3f
    :goto_3f
    return-void

    .line 239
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

    .line 222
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

    .line 223
    :goto_10
    const/4 v2, 0x3

    if-ge v0, v2, :cond_1b

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    const/4 v4, 0x0

    aput v4, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    .line 224
    :cond_1b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    move-object v2, v1

    move v4, v3

    move v5, v3

    move v6, v3

    move v8, v3

    invoke-static/range {v0 .. v8}, Lcom/isaigu/gymapp/bodytech/BtBridge;->program(Ljava/lang/String;[I[IIIIIIZ)Ljava/lang/String;

    .line 225
    iput-boolean v7, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    .line 226
    return-void
.end method

.method static hasChannel(I)Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 85
    move v1, v0

    :goto_2
    const/16 v2, 0x8

    if-gt v1, v2, :cond_10

    invoke-static {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->inZone(II)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 86
    :goto_c
    return v0

    .line 85
    :cond_d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 86
    :cond_10
    const/4 v0, 0x0

    goto :goto_c
.end method

.method static inZone(II)Z
    .registers 3

    .prologue
    .line 81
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
    .line 206
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_5

    .line 211
    :cond_4
    :goto_4
    return-void

    .line 207
    :cond_5
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    aget-object v0, v0, v1

    iget v4, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->kind:I

    .line 208
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->session:[[I

    aget-object v0, v0, v4

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v1, v1, p1

    aput v1, v0, p1

    .line 209
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->uid:J

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v6, v0, p1

    move v5, p1

    invoke-virtual/range {v1 .. v6}, Lcom/isaigu/gymapp/bodytech/DwStore;->setLevel(JIII)V

    .line 210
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
    .line 190
    if-ltz p1, :cond_b

    const/4 v0, 0x3

    if-ge p1, v0, :cond_b

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_c

    .line 193
    :cond_b
    :goto_b
    return-void

    .line 191
    :cond_c
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v1, v1, p1

    invoke-static {v1, p2}, Lcom/isaigu/gymapp/bodytech/DwModel;->step(II)I

    move-result v1

    aput v1, v0, p1

    .line 192
    invoke-direct {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwRun;->remember(I)V

    goto :goto_b
.end method

.method adjustAll(I)V
    .registers 4

    .prologue
    .line 197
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

    .line 198
    :cond_10
    return-void
.end method

.method inPhase()D
    .registers 7

    .prologue
    .line 125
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
    .line 202
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x3

    if-ge v0, v1, :cond_10

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_d

    invoke-direct {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->remember(I)V

    :cond_d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 203
    :cond_10
    return-void
.end method

.method kind()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;
    .registers 3

    .prologue
    .line 109
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_10

    const/4 v0, 0x0

    .line 110
    :goto_5
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v0, v1, v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v0

    return-object v0

    .line 109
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

    .line 57
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 58
    iput-wide p2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->uid:J

    .line 59
    iget-object v0, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v0, v0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->n:I

    .line 60
    invoke-virtual {p1}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->minutesArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    move v3, v2

    .line 61
    :goto_13
    const/4 v0, 0x3

    if-ge v3, v0, :cond_3a

    .line 62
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

    .line 63
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aput v2, v0, v3

    .line 64
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->top:[I

    aput v2, v0, v3

    .line 65
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    const/4 v4, 0x0

    aput v4, v0, v3

    .line 61
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_13

    :cond_38
    move v0, v2

    .line 62
    goto :goto_25

    .line 67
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

    .line 68
    :cond_48
    iput v6, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 69
    iput v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 70
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 71
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    .line 72
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    .line 73
    iput v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->wave:I

    .line 74
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwStore;->smooth()Z

    move-result v0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    .line 75
    return-void
.end method

.method pause()V
    .registers 3

    .prologue
    .line 151
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    .line 156
    :goto_5
    return-void

    .line 152
    :cond_6
    const/4 v0, 0x2

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 153
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 154
    invoke-direct {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->halt()V

    .line 155
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->ui:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_5
.end method

.method phaseLeft()D
    .registers 9

    .prologue
    .line 120
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_1a

    const/4 v0, 0x0

    .line 121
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

    .line 120
    :cond_1a
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    goto :goto_5
.end method

.method recordIfDone()V
    .registers 11

    .prologue
    .line 214
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-nez v0, :cond_9

    .line 219
    :cond_8
    :goto_8
    return-void

    .line 215
    :cond_9
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v2

    const-wide v4, 0x3fe3333340000000L    # 0.6000000238418579

    mul-double/2addr v2, v4

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_8

    .line 216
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

    .line 217
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    goto :goto_8
.end method

.method public run()V
    .registers 13

    .prologue
    .line 246
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    .line 301
    :goto_5
    return-void

    .line 247
    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 248
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->last:J

    sub-long v0, v4, v0

    .line 249
    iput-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->last:J

    .line 250
    const-wide/16 v2, 0x3e8

    cmp-long v2, v0, v2

    if-lez v2, :cond_18

    const-wide/16 v0, 0x3e8

    .line 251
    :cond_18
    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    long-to-double v0, v0

    const-wide v6, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v6

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 252
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwModel;->phaseAt([ID)[I

    move-result-object v0

    .line 253
    const/4 v1, 0x0

    aget v1, v0, v1

    if-gez v1, :cond_49

    .line 254
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 255
    invoke-direct {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->halt()V

    .line 256
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->recordIfDone()V

    .line 257
    const/4 v0, 0x3

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 259
    :try_start_40
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBeep;->stop()V
    :try_end_43
    .catch Ljava/lang/Throwable; {:try_start_40 .. :try_end_43} :catch_142

    .line 262
    :goto_43
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->ui:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_5

    .line 265
    :cond_49
    const/4 v1, 0x0

    aget v1, v0, v1

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-eq v1, v2, :cond_5b

    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    aget v0, v0, v2

    int-to-double v2, v0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/isaigu/gymapp/bodytech/DwRun;->enter(IDJ)V

    .line 266
    :cond_5b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v7

    .line 267
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    sub-double v8, v0, v2

    .line 268
    const/high16 v0, 0x3f800000    # 1.0f

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->softFrom:J

    sub-long v2, v4, v2

    long-to-float v1, v2

    const v2, 0x451c4000    # 2500.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v10

    .line 270
    const/4 v2, 0x0

    :goto_7d
    const/4 v0, 0x3

    if-ge v2, v0, :cond_9b

    iget-object v11, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_99

    iget v1, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    iget-boolean v6, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    move-wide v4, v8

    invoke-static/range {v1 .. v6}, Lcom/isaigu/gymapp/bodytech/DwModel;->zoneFactor(II[ZDZ)F

    move-result v0

    mul-float/2addr v0, v10

    :goto_94
    aput v0, v11, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7d

    :cond_99
    const/4 v0, 0x0

    goto :goto_94

    .line 271
    :cond_9b
    const/4 v0, 0x0

    const/4 v8, 0x0

    .line 272
    const/4 v1, 0x1

    :goto_9e
    const/16 v2, 0x8

    if-gt v1, v2, :cond_df

    .line 273
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    const/4 v3, 0x0

    aput v3, v2, v1

    .line 274
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->hzs:[I

    iget v3, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->carrier:I

    aput v3, v2, v1

    .line 275
    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/BtSettings;->slider(I)I

    move-result v2

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/DwModel;->zoneOfSlider(I)I

    move-result v2

    .line 276
    if-ltz v2, :cond_bd

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v3, v3, v2

    if-nez v3, :cond_c0

    .line 272
    :cond_bd
    :goto_bd
    add-int/lit8 v1, v1, 0x1

    goto :goto_9e

    .line 277
    :cond_c0
    const/4 v3, 0x1

    add-int/lit8 v4, v1, -0x1

    shl-int/2addr v3, v4

    or-int/2addr v8, v3

    .line 278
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

    .line 279
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    aget v2, v2, v1

    add-int/2addr v0, v2

    goto :goto_bd

    .line 281
    :cond_df
    if-nez v0, :cond_103

    .line 282
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    if-nez v0, :cond_f5

    .line 283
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

    .line 284
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    .line 299
    :cond_f5
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->ui:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 300
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    const-wide/16 v2, 0x96

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_5

    .line 287
    :cond_103
    invoke-virtual {v7}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->burst()[I

    move-result-object v6

    .line 288
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->pcts:[I

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->hzs:[I

    iget v3, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->carrier:I

    iget v4, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->us:I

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

    .line 290
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    .line 291
    const-string v1, "ok"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f5

    .line 292
    const-string v1, "no_suit"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13f

    .line 293
    const-string v0, "\u041a\u043e\u0441\u0442\u044e\u043c\u044a\u0442 \u043d\u0435 \u0435 \u0441\u0432\u044a\u0440\u0437\u0430\u043d \u2014 \u0441\u0432\u044a\u0440\u0436\u0438 \u0433\u043e \u043e\u0442 \u0435\u043a\u0440\u0430\u043d\u0430 \u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430"

    .line 294
    :goto_138
    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    .line 295
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->pause()V

    goto/16 :goto_5

    .line 294
    :cond_13f
    const-string v0, "\u041d\u0430 \u043a\u043e\u0441\u0442\u044e\u043c\u0430 \u0432\u044a\u0440\u0432\u0438 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430 \u2014 \u0441\u043f\u0440\u0438 \u044f, \u0437\u0430 \u0434\u0430 \u043f\u0443\u0441\u043d\u0435\u0448 Deep Wave"

    goto :goto_138

    .line 260
    :catch_142
    move-exception v0

    goto/16 :goto_43
.end method

.method skip()V
    .registers 8

    .prologue
    const/4 v6, 0x1

    const-wide/high16 v4, 0x404e000000000000L    # 60.0

    .line 176
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v6, :cond_c

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_10

    :cond_c
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_11

    .line 186
    :cond_10
    :goto_10
    return-void

    .line 177
    :cond_11
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    sub-double/2addr v0, v2

    div-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    .line 178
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

    .line 179
    :cond_2f
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseStart:D

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iget v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    aget v2, v2, v3

    int-to-double v2, v2

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 180
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-ne v0, v6, :cond_4b

    .line 181
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 182
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_10

    .line 184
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

    .line 131
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v3, :cond_10

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneCount()I

    move-result v0

    if-nez v0, :cond_11

    .line 148
    :cond_10
    :goto_10
    return-void

    .line 132
    :cond_11
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    .line 133
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eqz v0, :cond_1d

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_29

    .line 134
    :cond_1d
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    .line 135
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 136
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    .line 138
    :try_start_26
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBeep;->start()V
    :try_end_29
    .catch Ljava/lang/Throwable; {:try_start_26 .. :try_end_29} :catch_42

    .line 142
    :cond_29
    :goto_29
    iput v3, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 143
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->last:J

    .line 144
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->last:J

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->softFrom:J

    .line 145
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->sentOff:Z

    .line 146
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 147
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_10

    .line 139
    :catch_42
    move-exception v0

    goto :goto_29
.end method

.method stop()V
    .registers 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 160
    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v2, v0, :cond_b

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2c

    .line 161
    :cond_b
    :goto_b
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->handler:Landroid/os/Handler;

    invoke-virtual {v2, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 162
    invoke-direct {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->halt()V

    .line 163
    if-eqz v0, :cond_1b

    .line 164
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwRun;->recordIfDone()V

    .line 166
    :try_start_18
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBeep;->stop()V
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_1b} :catch_2e

    .line 170
    :cond_1b
    :goto_1b
    if-eqz v0, :cond_22

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    if-eqz v0, :cond_22

    const/4 v1, 0x3

    :cond_22
    iput v1, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 171
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-nez v0, :cond_2b

    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    .line 172
    :cond_2b
    return-void

    :cond_2c
    move v0, v1

    .line 160
    goto :goto_b

    .line 167
    :catch_2e
    move-exception v2

    goto :goto_1b
.end method

.method totalSec()D
    .registers 11

    .prologue
    .line 114
    const-wide/16 v2, 0x0

    .line 115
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

    .line 116
    :cond_12
    return-wide v2
.end method

.method zoneCount()I
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 101
    move v1, v2

    move v0, v2

    .line 102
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

    .line 103
    :cond_11
    return v0
.end method
