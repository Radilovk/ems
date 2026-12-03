.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;
.super Ljava/lang/Object;
.source "BluetensFace.java"

# interfaces
.implements Lcom/isaigu/gymapp/wearable/face/FaceDevice;


# instance fields
.field private altName:Z

.field private begun:Z

.field private ended:Z

.field private endedAt:J

.field private minutes:I

.field private final page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

.field private program:I

.field private sculptAt:J

.field private stopped:Z

.field private final timeline:[Lcom/isaigu/gymapp/wearable/face/FaceTimeline;

.field private widthUs:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;)V
    .registers 3

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/4 v0, 0x6

    new-array v0, v0, [Lcom/isaigu/gymapp/wearable/face/FaceTimeline;

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->timeline:[Lcom/isaigu/gymapp/wearable/face/FaceTimeline;

    .line 17
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->program:I

    .line 24
    const/16 v0, 0xa

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->minutes:I

    .line 33
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    .line 34
    return-void
.end method

.method private carrier()Z
    .registers 2

    .prologue
    .line 223
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->program:I

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->get(I)Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    move-result-object v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->carrier()Z

    move-result v0

    return v0
.end method

.method static fullUs(I)I
    .registers 2

    .prologue
    const/16 v0, 0x96

    .line 43
    packed-switch p0, :pswitch_data_e

    .line 48
    :pswitch_5
    const/16 v0, 0x64

    :goto_7
    :pswitch_7
    return v0

    .line 45
    :pswitch_8
    const/16 v0, 0x32

    goto :goto_7

    .line 47
    :pswitch_b
    const/16 v0, 0x3e8

    goto :goto_7

    .line 43
    :pswitch_data_e
    .packed-switch 0x7
        :pswitch_7
        :pswitch_5
        :pswitch_5
        :pswitch_8
        :pswitch_7
        :pswitch_b
    .end packed-switch
.end method

.method static isFace(I)Z
    .registers 2

    .prologue
    .line 54
    const/4 v0, 0x5

    if-eq p0, v0, :cond_29

    const/4 v0, 0x6

    if-eq p0, v0, :cond_29

    const/4 v0, 0x7

    if-eq p0, v0, :cond_29

    const/16 v0, 0x8

    if-eq p0, v0, :cond_29

    const/16 v0, 0x9

    if-eq p0, v0, :cond_29

    const/16 v0, 0xa

    if-eq p0, v0, :cond_29

    const/16 v0, 0xb

    if-eq p0, v0, :cond_29

    const/16 v0, 0xc

    if-eq p0, v0, :cond_29

    const/16 v0, 0xd

    if-eq p0, v0, :cond_29

    const/16 v0, 0xe

    if-eq p0, v0, :cond_29

    const/16 v0, 0xf

    if-ne p0, v0, :cond_2b

    :cond_29
    const/4 v0, 0x1

    :goto_2a
    return v0

    :cond_2b
    const/4 v0, 0x0

    goto :goto_2a
.end method

.method private pad(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;
    .registers 7

    .prologue
    .line 87
    const/4 v0, 0x0

    .line 88
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v1, v0

    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 89
    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_26

    .line 90
    if-ne v1, p1, :cond_20

    .line 96
    :goto_1f
    return-object v0

    .line 93
    :cond_20
    add-int/lit8 v0, v1, 0x1

    :goto_22
    move v1, v0

    .line 95
    goto :goto_a

    .line 96
    :cond_24
    const/4 v0, 0x0

    goto :goto_1f

    :cond_26
    move v0, v1

    goto :goto_22
.end method

.method static padProgram(III)I
    .registers 4

    .prologue
    .line 38
    invoke-static {p0, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->faceFile(III)I

    move-result v0

    return v0
.end method

.method private ready()I
    .registers 5

    .prologue
    .line 77
    const/4 v0, 0x0

    .line 78
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v1, v0

    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 79
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_22

    .line 80
    add-int/lit8 v0, v1, 0x1

    :goto_1f
    move v1, v0

    .line 82
    goto :goto_a

    .line 83
    :cond_21
    return v1

    :cond_22
    move v0, v1

    goto :goto_1f
.end method

.method private sculpt()Z
    .registers 3

    .prologue
    .line 212
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->program:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method private sites()[I
    .registers 2

    .prologue
    .line 100
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->program:I

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->get(I)Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    move-result-object v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->bluetensSites()[I

    move-result-object v0

    return-object v0
.end method

.method private stateOf(IJ)Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;
    .registers 10

    .prologue
    const-wide/16 v0, 0x0

    .line 376
    if-ltz p1, :cond_29

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->timeline:[Lcom/isaigu/gymapp/wearable/face/FaceTimeline;

    array-length v2, v2

    if-ge p1, v2, :cond_29

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->timeline:[Lcom/isaigu/gymapp/wearable/face/FaceTimeline;

    aget-object v2, v2, p1

    move-object v3, v2

    .line 377
    :goto_e
    if-eqz v3, :cond_2c

    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sculpt()Z

    move-result v2

    if-eqz v2, :cond_2c

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->begun:Z

    if-eqz v2, :cond_2c

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sculptAt:J

    cmp-long v2, v4, v0

    if-lez v2, :cond_2c

    .line 378
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sculptAt:J

    sub-long v0, p2, v0

    invoke-virtual {v3, v0, v1}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline;->at(J)Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    move-result-object v0

    .line 385
    :goto_28
    return-object v0

    .line 376
    :cond_29
    const/4 v2, 0x0

    move-object v3, v2

    goto :goto_e

    .line 380
    :cond_2c
    if-eqz v3, :cond_3c

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v2, :cond_3c

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-wide v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->startedAt:J

    cmp-long v2, v4, v0

    if-gtz v2, :cond_4b

    .line 381
    :cond_3c
    new-instance v2, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;-><init>()V

    .line 382
    if-eqz v3, :cond_47

    invoke-virtual {v3}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline;->totalMs()J

    move-result-wide v0

    :cond_47
    iput-wide v0, v2, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->totalMs:J

    move-object v0, v2

    .line 383
    goto :goto_28

    .line 385
    :cond_4b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->startedAt:J

    sub-long v0, p2, v0

    invoke-virtual {v3, v0, v1}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline;->at(J)Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    move-result-object v0

    goto :goto_28
.end method

.method private static timelineOf(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;II)Lcom/isaigu/gymapp/wearable/face/FaceTimeline;
    .registers 4

    .prologue
    .line 217
    const/16 v0, 0xd

    if-eq p1, v0, :cond_c

    const/16 v0, 0xe

    if-eq p1, v0, :cond_c

    const/16 v0, 0xf

    if-ne p1, v0, :cond_16

    :cond_c
    const/4 v0, 0x1

    .line 219
    :goto_d
    if-eqz v0, :cond_18

    sget-object v0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->SCULPT_STAGES:[J

    :goto_11
    invoke-static {p0, p2, v0}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline;->of(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;I[J)Lcom/isaigu/gymapp/wearable/face/FaceTimeline;

    move-result-object v0

    return-object v0

    .line 217
    :cond_16
    const/4 v0, 0x0

    goto :goto_d

    .line 219
    :cond_18
    const/4 v0, 0x0

    goto :goto_11
.end method


# virtual methods
.method public active()Z
    .registers 2

    .prologue
    .line 286
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_16

    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sculpt()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->begun:Z

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->finished()Z

    move-result v0

    if-nez v0, :cond_18

    :cond_16
    const/4 v0, 0x1

    :goto_17
    return v0

    :cond_18
    const/4 v0, 0x0

    goto :goto_17
.end method

.method public battery(I)I
    .registers 3

    .prologue
    .line 153
    invoke-direct {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->pad(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    move-result-object v0

    .line 154
    if-eqz v0, :cond_f

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryPct()I

    move-result v0

    :goto_e
    return v0

    :cond_f
    const/4 v0, -0x1

    goto :goto_e
.end method

.method public canPause()Z
    .registers 2

    .prologue
    .line 294
    const/4 v0, 0x0

    return v0
.end method

.method public canStart()Z
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 276
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v1, :cond_e

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->strength(I)I

    move-result v1

    if-lez v1, :cond_e

    const/4 v0, 0x1

    :cond_e
    return v0
.end method

.method public cancel()V
    .registers 2

    .prologue
    .line 412
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->begun:Z

    if-nez v0, :cond_f

    .line 413
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->stopAll()V

    .line 415
    :cond_f
    return-void
.end method

.method public channelName(IZ)Ljava/lang/String;
    .registers 4

    .prologue
    .line 117
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->siteOf(I)I

    move-result v0

    invoke-static {v0, p2}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->siteName(IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public channels()I
    .registers 3

    .prologue
    .line 104
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sites()[I

    move-result-object v0

    array-length v0, v0

    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->ready()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method public chinChannel()I
    .registers 4

    .prologue
    .line 367
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->channels()I

    move-result v1

    if-ge v0, v1, :cond_13

    .line 368
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->siteOf(I)I

    move-result v1

    const/16 v2, 0x9

    if-ne v1, v2, :cond_10

    .line 372
    :goto_f
    return v0

    .line 367
    :cond_10
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 372
    :cond_13
    const/4 v0, -0x1

    goto :goto_f
.end method

.method public clientName()Ljava/lang/String;
    .registers 2

    .prologue
    .line 73
    const-string v0, ""

    return-object v0
.end method

.method public courseKey()Ljava/lang/String;
    .registers 2

    .prologue
    .line 69
    const-string v0, "bt"

    return-object v0
.end method

.method public doneShare()D
    .registers 11

    .prologue
    const-wide/16 v8, 0x0

    const/4 v5, 0x0

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    const-wide/16 v2, 0x0

    .line 333
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sculpt()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 334
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->ended:Z

    if-eqz v0, :cond_1b

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->endedAt:J

    .line 335
    :goto_13
    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sculptAt:J

    cmp-long v4, v4, v8

    if-gtz v4, :cond_20

    move-wide v0, v2

    .line 341
    :goto_1a
    return-wide v0

    .line 334
    :cond_1b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    goto :goto_13

    .line 335
    :cond_20
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sculptAt:J

    sub-long/2addr v0, v2

    long-to-double v0, v0

    invoke-static {}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->sculptMs()J

    move-result-wide v2

    long-to-double v2, v2

    div-double/2addr v0, v2

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    goto :goto_1a

    .line 337
    :cond_2f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->timeline:[Lcom/isaigu/gymapp/wearable/face/FaceTimeline;

    aget-object v0, v0, v5

    if-eqz v0, :cond_3d

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->startedAt:J

    cmp-long v0, v0, v8

    if-gtz v0, :cond_3f

    :cond_3d
    move-wide v0, v2

    .line 338
    goto :goto_1a

    .line 340
    :cond_3f
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->ended:Z

    if-eqz v0, :cond_60

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->endedAt:J

    .line 341
    :goto_45
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-wide v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->startedAt:J

    sub-long/2addr v0, v2

    long-to-double v0, v0

    const-wide/16 v2, 0x1

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->timeline:[Lcom/isaigu/gymapp/wearable/face/FaceTimeline;

    aget-object v4, v4, v5

    invoke-virtual {v4}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline;->totalMs()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-double v2, v2

    div-double/2addr v0, v2

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    goto :goto_1a

    .line 340
    :cond_60
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    goto :goto_45
.end method

.method public finished()Z
    .registers 9

    .prologue
    const-wide/16 v4, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 315
    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->ended:Z

    if-nez v2, :cond_55

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->begun:Z

    if-eqz v2, :cond_55

    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sculpt()Z

    move-result v2

    if-eqz v2, :cond_55

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sculptAt:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_55

    .line 316
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sculptAt:J

    sub-long/2addr v2, v4

    .line 318
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v4, :cond_36

    sget-object v4, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->SCULPT_STAGES:[J

    aget-wide v4, v4, v0

    sget-object v6, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->SCULPT_STAGES:[J

    aget-wide v6, v6, v1

    add-long/2addr v4, v6

    const-wide/16 v6, 0x1388

    sub-long/2addr v4, v6

    cmp-long v4, v2, v4

    if-gez v4, :cond_36

    move v0, v1

    .line 319
    :cond_36
    invoke-static {}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->sculptMs()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-gez v2, :cond_4a

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->stopped:Z

    if-eqz v2, :cond_48

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v2, :cond_4a

    :cond_48
    if-eqz v0, :cond_52

    .line 320
    :cond_4a
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->ended:Z

    .line 321
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->endedAt:J

    .line 323
    :cond_52
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->ended:Z

    .line 329
    :goto_54
    return v0

    .line 325
    :cond_55
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->ended:Z

    if-nez v0, :cond_73

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->begun:Z

    if-eqz v0, :cond_73

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_73

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->startedAt:J

    cmp-long v0, v2, v4

    if-lez v0, :cond_73

    .line 326
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->ended:Z

    .line 327
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->endedAt:J

    .line 329
    :cond_73
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->ended:Z

    goto :goto_54
.end method

.method public hasMaster()Z
    .registers 2

    .prologue
    .line 121
    const/4 v0, 0x0

    return v0
.end method

.method public kind()I
    .registers 2

    .prologue
    .line 61
    const/4 v0, 0x1

    return v0
.end method

.method public level(IJ)F
    .registers 6

    .prologue
    .line 389
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->strength(I)I

    move-result v0

    if-lez v0, :cond_d

    invoke-direct {p0, p1, p2, p3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->stateOf(IJ)Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    move-result-object v0

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->level:F

    :goto_c
    return v0

    :cond_d
    const/4 v0, 0x0

    goto :goto_c
.end method

.method public maxStrength()I
    .registers 2

    .prologue
    .line 149
    const/16 v0, 0x3c

    return v0
.end method

.method public notReady(IZ)Ljava/lang/String;
    .registers 7

    .prologue
    .line 130
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->program:I

    .line 131
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->ready()I

    move-result v0

    .line 132
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sites()[I

    move-result-object v1

    array-length v1, v1

    .line 133
    if-nez v0, :cond_15

    .line 134
    if-eqz p2, :cond_12

    const-string v0, "\u0412\u043a\u043b\u044e\u0447\u0438 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e Bluetens \u2014 \u0442\u043e \u0441\u0435 \u0441\u0432\u044a\u0440\u0437\u0432\u0430 \u0441\u0430\u043c\u043e"

    .line 140
    :goto_11
    return-object v0

    .line 134
    :cond_12
    const-string v0, "Switch on a Bluetens pad \u2014 it connects by itself"

    goto :goto_11

    .line 136
    :cond_15
    if-ge v0, v1, :cond_5b

    .line 137
    if-eqz p2, :cond_3d

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0421\u0432\u044a\u0440\u0437\u0430\u043d\u0438 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u043e\u0442 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430: \u0449\u0435 \u0440\u0430\u0431\u043e\u0442\u044f\u0442 \u043f\u044a\u0440\u0432\u0438\u0442\u0435 \u043c\u0435\u0441\u0442\u0430. \u0417\u0430 \u0432\u0441\u0438\u0447\u043a\u0438 \u2014 \u0432\u043a\u043b\u044e\u0447\u0438 \u043e\u0449\u0435."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    .line 138
    :cond_3d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " of "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " pads connected: the first sites work. For all \u2014 switch on more."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    .line 140
    :cond_5b
    const/4 v0, 0x0

    goto :goto_11
.end method

.method public pause()V
    .registers 1

    .prologue
    .line 303
    return-void
.end method

.method public paused()Z
    .registers 2

    .prologue
    .line 298
    const/4 v0, 0x0

    return v0
.end method

.method public phases()[J
    .registers 11

    .prologue
    const/4 v3, 0x3

    const/4 v2, 0x0

    .line 393
    new-array v4, v3, [J

    .line 394
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sculpt()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 395
    :goto_a
    if-ge v2, v3, :cond_15

    .line 396
    sget-object v0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->SCULPT_STAGES:[J

    aget-wide v0, v0, v2

    aput-wide v0, v4, v2

    .line 395
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_15
    move-object v0, v4

    .line 408
    :goto_16
    return-object v0

    .line 400
    :cond_17
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->timeline:[Lcom/isaigu/gymapp/wearable/face/FaceTimeline;

    aget-object v0, v0, v2

    if-nez v0, :cond_1f

    move-object v0, v4

    .line 401
    goto :goto_16

    .line 403
    :cond_1f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->program:I

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->minutes:I

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->build(II)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    move-result-object v5

    move v1, v2

    .line 404
    :goto_2c
    iget-object v0, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->sections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_60

    .line 405
    if-nez v1, :cond_50

    move v3, v2

    .line 406
    :goto_37
    aget-wide v6, v4, v3

    iget-object v0, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->sections:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    add-long/2addr v6, v8

    aput-wide v6, v4, v3

    .line 404
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2c

    .line 405
    :cond_50
    iget-object v0, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->sections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne v1, v0, :cond_5d

    const/4 v0, 0x2

    move v3, v0

    goto :goto_37

    :cond_5d
    const/4 v0, 0x1

    move v3, v0

    goto :goto_37

    :cond_60
    move-object v0, v4

    .line 408
    goto :goto_16
.end method

.method public prepare(IIZ)Ljava/lang/String;
    .registers 16

    .prologue
    const-wide/16 v4, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    .line 165
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->program:I

    .line 166
    iput p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->minutes:I

    .line 167
    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->widthUs:I

    .line 168
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->channels()I

    move-result v0

    .line 169
    if-nez v0, :cond_15

    .line 170
    invoke-virtual {p0, p1, p3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->notReady(IZ)Ljava/lang/String;

    move-result-object v0

    .line 208
    :goto_14
    return-object v0

    .line 172
    :cond_15
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v2, :cond_28

    .line 174
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->stopAll()V

    .line 175
    if-eqz p3, :cond_25

    const-string v0, "\u041d\u0430 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e \u0432\u044a\u0440\u0432\u0435\u0448\u0435 \u0434\u0440\u0443\u0433\u0430 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430 \u2014 \u0441\u043f\u0440\u044f\u043d\u0430 \u0435. \u041d\u0430\u0442\u0438\u0441\u043d\u0438 \u201e\u041d\u0430\u0437\u0430\u0434\u201c \u0438 \u043f\u0430\u043a \u201e\u043a\u044a\u043c \u0441\u0438\u043b\u0430\u0442\u0430\u201c."

    goto :goto_14

    .line 176
    :cond_25
    const-string v0, "Another program was running on the pad \u2014 it is stopped. Tap Back, then to the strength again."

    goto :goto_14

    .line 178
    :cond_28
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->mine:Z

    .line 179
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->live:Z

    .line 180
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->libTab:Z

    .line 181
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->siteOf(I)I

    move-result v2

    invoke-static {p1, v2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->padProgram(III)I

    move-result v2

    .line 182
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput v2, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->program:I

    .line 183
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput p2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->minutes:I

    .line 184
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v6, "program"

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget v7, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->program:I

    invoke-interface {v2, v6, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v6, "minutes"

    invoke-interface {v2, v6, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v6, "mine"

    invoke-interface {v2, v6, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v6, "live"

    .line 185
    invoke-interface {v2, v6, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v6, "lib"

    invoke-interface {v2, v6, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 186
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->begun:Z

    .line 187
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->ended:Z

    .line 188
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->stopped:Z

    .line 189
    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sculptAt:J

    move v2, v3

    .line 192
    :goto_7a
    if-ge v2, v0, :cond_b9

    .line 193
    invoke-direct {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->pad(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    move-result-object v6

    .line 194
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->siteOf(I)I

    move-result v7

    invoke-static {p1, v7, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->padProgram(III)I

    move-result v7

    .line 195
    invoke-static {v7, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->build(II)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    move-result-object v8

    .line 196
    iget-object v9, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->timeline:[Lcom/isaigu/gymapp/wearable/face/FaceTimeline;

    invoke-static {v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->fullUs(I)I

    move-result v10

    invoke-static {v8, v7, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->timelineOf(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;II)Lcom/isaigu/gymapp/wearable/face/FaceTimeline;

    move-result-object v10

    aput-object v10, v9, v2

    .line 197
    invoke-virtual {v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->ms()D

    move-result-wide v10

    double-to-long v10, v10

    invoke-static {v4, v5, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    .line 198
    if-eqz v6, :cond_b6

    .line 199
    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-static {v7, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->fileName(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->build()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ascii(Ljava/lang/String;)[B

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->start(Ljava/lang/String;[B)V

    .line 192
    :cond_b6
    add-int/lit8 v2, v2, 0x1

    goto :goto_7a

    .line 202
    :cond_b9
    :goto_b9
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->timeline:[Lcom/isaigu/gymapp/wearable/face/FaceTimeline;

    array-length v2, v2

    if-ge v0, v2, :cond_c5

    .line 203
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->timeline:[Lcom/isaigu/gymapp/wearable/face/FaceTimeline;

    aput-object v1, v2, v0

    .line 202
    add-int/lit8 v0, v0, 0x1

    goto :goto_b9

    .line 205
    :cond_c5
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-wide v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->lengthMs:J

    .line 206
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->finished:Z

    .line 207
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    move-object v0, v1

    .line 208
    goto/16 :goto_14
.end method

.method public programs()[I
    .registers 2

    .prologue
    .line 65
    sget-object v0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->BLUETENS:[I

    return-object v0
.end method

.method public running()Z
    .registers 2

    .prologue
    .line 290
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->begun:Z

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_16

    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sculpt()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->finished()Z

    move-result v0

    if-nez v0, :cond_18

    :cond_16
    const/4 v0, 0x1

    :goto_17
    return v0

    :cond_18
    const/4 v0, 0x0

    goto :goto_17
.end method

.method public select(I)V
    .registers 2

    .prologue
    .line 126
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->program:I

    .line 127
    return-void
.end method

.method public setWidth(I)V
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 239
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->channels()I

    move-result v3

    .line 240
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->begun:Z

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_11

    if-nez v3, :cond_12

    .line 261
    :cond_11
    :goto_11
    return-void

    .line 243
    :cond_12
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->widthMin()I

    move-result v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->widthMax()I

    move-result v2

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->widthUs:I

    .line 244
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->altName:Z

    if-nez v0, :cond_93

    const/4 v0, 0x1

    :goto_29
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->altName:Z

    move v2, v1

    .line 245
    :goto_2c
    if-ge v2, v3, :cond_b4

    .line 246
    invoke-direct {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->pad(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    move-result-object v4

    .line 247
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->program:I

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->siteOf(I)I

    move-result v1

    invoke-static {v0, v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->padProgram(III)I

    move-result v1

    .line 249
    const/16 v0, 0xc

    if-ne v1, v0, :cond_95

    .line 250
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->minutes:I

    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->widthUs:I

    div-int/lit16 v5, v5, 0x3e8

    invoke-static {v0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->aussie(II)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    move-result-object v0

    .line 251
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->timeline:[Lcom/isaigu/gymapp/wearable/face/FaceTimeline;

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->fullUs(I)I

    move-result v1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline;->of(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;I)Lcom/isaigu/gymapp/wearable/face/FaceTimeline;

    move-result-object v1

    aput-object v1, v5, v2

    move-object v1, v0

    .line 256
    :goto_57
    if-eqz v4, :cond_8f

    iget-object v0, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v0, :cond_8f

    .line 257
    iget-object v0, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "XF"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->altName:Z

    if-eqz v0, :cond_b1

    const-string v0, "A"

    :goto_76
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->widthUs:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->build()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ascii(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v4, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swap(Ljava/lang/String;[B)V

    .line 245
    :cond_8f
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_2c

    :cond_93
    move v0, v1

    .line 244
    goto :goto_29

    .line 253
    :cond_95
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->minutes:I

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->build(II)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    move-result-object v0

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->fullUs(I)I

    move-result v5

    iget v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->widthUs:I

    invoke-static {v0, v5, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->withWidth(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;II)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    move-result-object v0

    .line 254
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->timeline:[Lcom/isaigu/gymapp/wearable/face/FaceTimeline;

    iget v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->widthUs:I

    invoke-static {v0, v1, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->timelineOf(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;II)Lcom/isaigu/gymapp/wearable/face/FaceTimeline;

    move-result-object v1

    aput-object v1, v5, v2

    move-object v1, v0

    goto :goto_57

    .line 257
    :cond_b1
    const-string v0, "B"

    goto :goto_76

    .line 260
    :cond_b4
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->startedAt:J

    goto/16 :goto_11
.end method

.method public siteOf(I)I
    .registers 5

    .prologue
    .line 108
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sites()[I

    move-result-object v0

    .line 109
    const/4 v1, 0x0

    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    aget v0, v0, v1

    return v0
.end method

.method public socket(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 113
    add-int/lit8 v0, p1, 0x1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public start(Landroid/content/Context;)V
    .registers 6

    .prologue
    .line 280
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->begun:Z

    .line 282
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->startedAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_14

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->startedAt:J

    :goto_11
    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sculptAt:J

    .line 283
    return-void

    .line 282
    :cond_14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    goto :goto_11
.end method

.method public state(J)Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;
    .registers 12

    .prologue
    const/4 v0, 0x0

    .line 345
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sculpt()Z

    move-result v1

    if-eqz v1, :cond_57

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->begun:Z

    if-eqz v1, :cond_57

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sculptAt:J

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-lez v1, :cond_57

    .line 346
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->sculptAt:J

    sub-long v4, p1, v2

    .line 347
    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->sculptStage(J)I

    move-result v3

    .line 349
    const/4 v1, 0x2

    if-ge v3, v1, :cond_4b

    move v2, v0

    .line 350
    :goto_1f
    if-ltz v2, :cond_51

    invoke-direct {p0, v2, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->stateOf(IJ)Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    move-result-object v1

    .line 351
    :goto_25
    if-ltz v2, :cond_2b

    iget-boolean v2, v1, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->done:Z

    if-eqz v2, :cond_36

    .line 352
    :cond_2b
    iput-boolean v0, v1, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->on:Z

    .line 353
    const/4 v2, 0x0

    iput v2, v1, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->level:F

    .line 354
    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->sculptStageLeft(J)J

    move-result-wide v6

    iput-wide v6, v1, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->leftMs:J

    .line 356
    :cond_36
    iput-wide v4, v1, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->elapsedMs:J

    .line 357
    invoke-static {}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->sculptMs()J

    move-result-wide v6

    iput-wide v6, v1, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->totalMs:J

    .line 358
    iput v3, v1, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->phase:I

    .line 359
    iget-wide v2, v1, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->totalMs:J

    cmp-long v2, v4, v2

    if-ltz v2, :cond_47

    const/4 v0, 0x1

    :cond_47
    iput-boolean v0, v1, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->done:Z

    move-object v0, v1

    .line 362
    :goto_4a
    return-object v0

    .line 349
    :cond_4b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->chinChannel()I

    move-result v1

    move v2, v1

    goto :goto_1f

    .line 350
    :cond_51
    new-instance v1, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    invoke-direct {v1}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;-><init>()V

    goto :goto_25

    .line 362
    :cond_57
    invoke-direct {p0, v0, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->stateOf(IJ)Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    move-result-object v0

    goto :goto_4a
.end method

.method public step(II)V
    .registers 5

    .prologue
    .line 158
    invoke-direct {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->pad(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    move-result-object v0

    .line 159
    if-eqz v0, :cond_b

    .line 160
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v1, v0, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->step(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    .line 162
    :cond_b
    return-void
.end method

.method public stop()V
    .registers 2

    .prologue
    .line 306
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->stopped:Z

    .line 307
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->page:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->stopAll()V

    .line 308
    return-void
.end method

.method public stopLabel(Z)Ljava/lang/String;
    .registers 3

    .prologue
    .line 311
    if-eqz p1, :cond_5

    const-string v0, "\u25a0  \u041a\u0440\u0430\u0439"

    :goto_4
    return-object v0

    :cond_5
    const-string v0, "\u25a0  End"

    goto :goto_4
.end method

.method public strength(I)I
    .registers 4

    .prologue
    .line 144
    invoke-direct {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->pad(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    move-result-object v0

    .line 145
    if-eqz v0, :cond_15

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v1, :cond_15

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    :goto_14
    return v0

    :cond_15
    const/4 v0, 0x0

    goto :goto_14
.end method

.method public width()I
    .registers 5

    .prologue
    .line 228
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->carrier()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 229
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->widthUs:I

    if-lez v0, :cond_d

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->widthUs:I

    .line 231
    :goto_c
    return v0

    .line 229
    :cond_d
    const/16 v0, 0xfa0

    goto :goto_c

    .line 231
    :cond_10
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->widthUs:I

    if-lez v0, :cond_17

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->widthUs:I

    goto :goto_c

    :cond_17
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->program:I

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->siteOf(I)I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->channels()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->padProgram(III)I

    move-result v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->fullUs(I)I

    move-result v0

    goto :goto_c
.end method

.method public widthMax()I
    .registers 2

    .prologue
    .line 268
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->carrier()Z

    move-result v0

    if-eqz v0, :cond_9

    const/16 v0, 0xfa0

    :goto_8
    return v0

    :cond_9
    const/16 v0, 0x96

    goto :goto_8
.end method

.method public widthMin()I
    .registers 2

    .prologue
    .line 264
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->carrier()Z

    move-result v0

    if-eqz v0, :cond_9

    const/16 v0, 0x7d0

    :goto_8
    return v0

    :cond_9
    const/16 v0, 0x14

    goto :goto_8
.end method

.method public widthStep()I
    .registers 2

    .prologue
    .line 272
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensFace;->carrier()Z

    move-result v0

    if-eqz v0, :cond_9

    const/16 v0, 0x3e8

    :goto_8
    return v0

    :cond_9
    const/4 v0, 0x5

    goto :goto_8
.end method
