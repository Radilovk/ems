.class final Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;
.super Ljava/lang/Object;
.source "FaceStudio.java"

# interfaces
.implements Lcom/isaigu/gymapp/wearable/face/FaceView$Source;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/face/FaceStudio;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Scene"
.end annotation


# instance fields
.field private final v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;)V
    .registers 2

    .prologue
    .line 1342
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1343
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    .line 1344
    return-void
.end method

.method static level(Lcom/isaigu/gymapp/wearable/face/FaceProgram;Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;)F
    .registers 6

    .prologue
    .line 1450
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->sensory:Z

    if-eqz v0, :cond_16

    .line 1451
    iget-boolean v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->on:Z

    if-nez v0, :cond_10

    iget-wide v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->leftMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_14

    :cond_10
    const v0, 0x3f4ccccd    # 0.8f

    .line 1453
    :goto_13
    return v0

    .line 1451
    :cond_14
    const/4 v0, 0x0

    goto :goto_13

    .line 1453
    :cond_16
    iget v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->level:F

    goto :goto_13
.end method

.method static steady()Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;
    .registers 2

    .prologue
    .line 1457
    new-instance v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;-><init>()V

    .line 1458
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->on:Z

    .line 1459
    const v1, 0x3f4ccccd    # 0.8f

    iput v1, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->level:F

    .line 1460
    return-object v0
.end method


# virtual methods
.method public fill(Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;J)V
    .registers 14

    .prologue
    .line 1348
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->prog()Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    move-result-object v9

    .line 1349
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->dev:Lcom/isaigu/gymapp/wearable/face/FaceDevice;

    invoke-interface {v0}, Lcom/isaigu/gymapp/wearable/face/FaceDevice;->kind()I

    move-result v0

    if-nez v0, :cond_85

    const/4 v0, 0x1

    .line 1350
    :goto_11
    invoke-virtual {p1}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->clear()V

    .line 1351
    iget v1, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->hz:I

    iput v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->hz:I

    .line 1352
    const/4 v1, 0x1

    iput-boolean v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->pads:Z

    .line 1353
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_87

    const/4 v1, 0x1

    :goto_23
    iput-boolean v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->nogo:Z

    .line 1354
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_89

    const/4 v1, 0x1

    :goto_2d
    iput-boolean v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->placing:Z

    .line 1355
    const/4 v1, 0x1

    iput-boolean v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->muscle:Z

    .line 1356
    iget v1, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_8b

    const/4 v1, 0x1

    :goto_38
    iput-boolean v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->drain:Z

    .line 1357
    const/4 v1, 0x0

    iput v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->light:F

    .line 1358
    const/4 v1, -0x1

    iput v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->maskZone:I

    .line 1359
    const/4 v1, 0x0

    iput-object v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->maskMark:[I

    .line 1360
    const/4 v1, 0x0

    iput-object v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->maskKnown:[Z

    .line 1361
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_9e

    .line 1363
    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->light:F

    .line 1364
    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->muscle:Z

    .line 1365
    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->pads:Z

    .line 1366
    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->nogo:Z

    .line 1367
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->map:Lcom/isaigu/gymapp/wearable/face/MaskMap;

    .line 1368
    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pair()[I

    move-result-object v0

    .line 1369
    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pinAsk()I

    move-result v1

    .line 1370
    if-eqz v0, :cond_8d

    .line 1371
    iput-object v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->maskMark:[I

    .line 1375
    :cond_6a
    :goto_6a
    const/16 v0, 0x10

    new-array v0, v0, [Z

    iput-object v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->maskKnown:[Z

    .line 1376
    const/4 v0, 0x0

    move v1, v0

    :goto_72
    const/16 v0, 0x10

    if-ge v1, v0, :cond_1e9

    .line 1377
    iget-object v3, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->maskKnown:[Z

    invoke-virtual {v2, v1}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->netOf(I)I

    move-result v0

    if-ltz v0, :cond_9c

    const/4 v0, 0x1

    :goto_7f
    aput-boolean v0, v3, v1

    .line 1376
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_72

    .line 1349
    :cond_85
    const/4 v0, 0x0

    goto :goto_11

    .line 1353
    :cond_87
    const/4 v1, 0x0

    goto :goto_23

    .line 1354
    :cond_89
    const/4 v1, 0x0

    goto :goto_2d

    .line 1356
    :cond_8b
    const/4 v1, 0x0

    goto :goto_38

    .line 1372
    :cond_8d
    if-ltz v1, :cond_6a

    .line 1373
    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v3, 0x0

    invoke-static {v2, v1}, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->firstOf(Lcom/isaigu/gymapp/wearable/face/MaskMap;I)I

    move-result v1

    aput v1, v0, v3

    iput-object v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->maskMark:[I

    goto :goto_6a

    .line 1377
    :cond_9c
    const/4 v0, 0x0

    goto :goto_7f

    .line 1381
    :cond_9e
    iget-boolean v1, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->sensory:Z

    iput-boolean v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->sensory:Z

    .line 1382
    iput-boolean v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->small:Z

    .line 1383
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_b2

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_104

    :cond_b2
    const/4 v1, 0x1

    :goto_b3
    iput-boolean v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->outline:Z

    .line 1385
    if-eqz v0, :cond_106

    invoke-virtual {v9}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->xemsSites()[I

    move-result-object v1

    move-object v8, v1

    .line 1386
    :goto_bc
    if-eqz v0, :cond_10c

    array-length v1, v8

    .line 1387
    :goto_bf
    const/4 v2, 0x0

    :goto_c0
    array-length v3, v8

    if-ge v2, v3, :cond_11e

    .line 1388
    iget-object v3, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    aget v4, v8, v2

    const/4 v5, 0x1

    aput-boolean v5, v3, v4

    .line 1389
    iget-object v4, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->label:[Ljava/lang/String;

    aget v5, v8, v2

    if-eqz v0, :cond_115

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "F"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v6, v8, v2

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_e7
    aput-object v3, v4, v5

    .line 1390
    iget-object v4, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->dim:[Z

    aget v5, v8, v2

    if-nez v0, :cond_11c

    if-lt v2, v1, :cond_11c

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    if-eqz v3, :cond_11c

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v6, 0x1

    if-eq v3, v6, :cond_11c

    const/4 v3, 0x1

    :goto_ff
    aput-boolean v3, v4, v5

    .line 1387
    add-int/lit8 v2, v2, 0x1

    goto :goto_c0

    .line 1383
    :cond_104
    const/4 v1, 0x0

    goto :goto_b3

    .line 1385
    :cond_106
    invoke-virtual {v9}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->bluetensSites()[I

    move-result-object v1

    move-object v8, v1

    goto :goto_bc

    .line 1386
    :cond_10c
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->dev:Lcom/isaigu/gymapp/wearable/face/FaceDevice;

    invoke-interface {v1}, Lcom/isaigu/gymapp/wearable/face/FaceDevice;->channels()I

    move-result v1

    goto :goto_bf

    .line 1389
    :cond_115
    add-int/lit8 v3, v2, 0x1

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_e7

    .line 1390
    :cond_11c
    const/4 v3, 0x0

    goto :goto_ff

    .line 1392
    :cond_11e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    if-eqz v0, :cond_12b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1e2

    .line 1394
    :cond_12b
    const/4 v0, 0x0

    move v7, v0

    :goto_12d
    array-length v0, v8

    if-ge v7, v0, :cond_1e9

    .line 1396
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_142

    .line 1397
    const/4 v0, 0x0

    .line 1414
    :goto_138
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->level:[F

    aget v2, v8, v7

    aput v0, v1, v2

    .line 1394
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_12d

    .line 1398
    :cond_142
    iget-boolean v0, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->sensory:Z

    if-eqz v0, :cond_14a

    .line 1399
    const v0, 0x3f4ccccd    # 0.8f

    goto :goto_138

    .line 1400
    :cond_14a
    iget v0, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_174

    .line 1402
    iget v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->t:F

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    float-to-long v2, v0

    aget v0, v8, v7

    const/16 v1, 0x9

    if-ne v0, v1, :cond_172

    const/16 v0, 0xbb8

    :goto_15d
    int-to-long v0, v0

    add-long/2addr v0, v2

    .line 1403
    const/4 v2, 0x3

    const/4 v3, 0x3

    const/16 v4, 0x1f4

    const/16 v5, 0x1f4

    iget v6, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->hz:I

    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline;->cycle(JIIIII)Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    move-result-object v0

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->level:F

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v0, v1

    .line 1404
    goto :goto_138

    .line 1402
    :cond_172
    const/4 v0, 0x0

    goto :goto_15d

    .line 1404
    :cond_174
    iget v0, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_1a2

    .line 1406
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    if-nez v0, :cond_1a0

    const v0, 0x3f333333    # 0.7f

    :goto_183
    iput v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->light:F

    .line 1407
    iget v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->t:F

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    float-to-long v0, v0

    iget v2, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->onS:I

    iget v3, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->offS:I

    const/16 v4, 0x1f4

    const/16 v5, 0x1f4

    iget v6, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->hz:I

    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline;->cycle(JIIIII)Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    move-result-object v0

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->level:F

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v0, v1

    goto :goto_138

    .line 1406
    :cond_1a0
    const/4 v0, 0x0

    goto :goto_183

    .line 1408
    :cond_1a2
    iget v0, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1c6

    .line 1410
    iget v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->t:F

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    float-to-long v0, v0

    int-to-long v2, v7

    const-wide/16 v4, 0x258

    mul-long/2addr v2, v4

    sub-long/2addr v0, v2

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/16 v4, 0x12c

    const/16 v5, 0x12c

    iget v6, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->hz:I

    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline;->cycle(JIIIII)Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    move-result-object v0

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->level:F

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v0, v1

    goto/16 :goto_138

    .line 1412
    :cond_1c6
    iget v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->t:F

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    float-to-long v0, v0

    iget v2, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->onS:I

    iget v3, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->offS:I

    const/16 v4, 0x1f4

    const/16 v5, 0x1f4

    iget v6, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->hz:I

    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline;->cycle(JIIIII)Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    move-result-object v0

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->level:F

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v0, v1

    goto/16 :goto_138

    .line 1418
    :cond_1e2
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1ea

    .line 1446
    :cond_1e9
    return-void

    .line 1421
    :cond_1ea
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->dev:Lcom/isaigu/gymapp/wearable/face/FaceDevice;

    invoke-interface {v0}, Lcom/isaigu/gymapp/wearable/face/FaceDevice;->active()Z

    move-result v0

    if-eqz v0, :cond_258

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->dev:Lcom/isaigu/gymapp/wearable/face/FaceDevice;

    invoke-interface {v0, p2, p3}, Lcom/isaigu/gymapp/wearable/face/FaceDevice;->state(J)Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    move-result-object v0

    .line 1422
    :goto_1fc
    iget v1, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->hz:I

    if-lez v1, :cond_204

    .line 1423
    iget v1, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->hz:I

    iput v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->hz:I

    .line 1425
    :cond_204
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->dev:Lcom/isaigu/gymapp/wearable/face/FaceDevice;

    invoke-interface {v1}, Lcom/isaigu/gymapp/wearable/face/FaceDevice;->active()Z

    move-result v1

    if-eqz v1, :cond_1e9

    .line 1428
    iget v1, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/16 v2, 0x9

    if-ne v1, v2, :cond_262

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_262

    .line 1429
    iget v1, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->phase:I

    if-nez v1, :cond_25e

    const/4 v1, 0x1

    :goto_220
    iput-boolean v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->drain:Z

    .line 1430
    iget v1, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->phase:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_260

    const/high16 v1, 0x3f800000    # 1.0f

    :goto_229
    iput v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->light:F

    .line 1431
    iget v1, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->phase:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_262

    .line 1433
    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->elapsedMs:J

    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->SCULPT_STAGES:[J

    const/4 v3, 0x0

    aget-wide v2, v2, v3

    sub-long/2addr v0, v2

    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->SCULPT_STAGES:[J

    const/4 v3, 0x1

    aget-wide v2, v2, v3

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->maskZoneAt(J)I

    move-result v0

    iput v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->maskZone:I

    .line 1435
    const/4 v0, 0x0

    :goto_245
    array-length v1, v8

    if-ge v0, v1, :cond_262

    .line 1436
    aget v1, v8, v0

    const/16 v2, 0x9

    if-eq v1, v2, :cond_255

    .line 1437
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    aget v2, v8, v0

    const/4 v3, 0x0

    aput-boolean v3, v1, v2

    .line 1435
    :cond_255
    add-int/lit8 v0, v0, 0x1

    goto :goto_245

    .line 1421
    :cond_258
    new-instance v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;-><init>()V

    goto :goto_1fc

    .line 1429
    :cond_25e
    const/4 v1, 0x0

    goto :goto_220

    .line 1430
    :cond_260
    const/4 v1, 0x0

    goto :goto_229

    .line 1442
    :cond_262
    const/4 v0, 0x0

    :goto_263
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->dev:Lcom/isaigu/gymapp/wearable/face/FaceDevice;

    invoke-interface {v1}, Lcom/isaigu/gymapp/wearable/face/FaceDevice;->channels()I

    move-result v1

    if-ge v0, v1, :cond_1e9

    .line 1443
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->dev:Lcom/isaigu/gymapp/wearable/face/FaceDevice;

    invoke-interface {v1, v0, p2, p3}, Lcom/isaigu/gymapp/wearable/face/FaceDevice;->level(IJ)F

    move-result v1

    .line 1444
    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->level:[F

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->dev:Lcom/isaigu/gymapp/wearable/face/FaceDevice;

    invoke-interface {v3, v0}, Lcom/isaigu/gymapp/wearable/face/FaceDevice;->siteOf(I)I

    move-result v3

    iget-boolean v4, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->sensory:Z

    if-eqz v4, :cond_28b

    const/4 v4, 0x0

    cmpl-float v1, v1, v4

    if-lez v1, :cond_290

    const v1, 0x3f4ccccd    # 0.8f

    :cond_28b
    :goto_28b
    aput v1, v2, v3

    .line 1442
    add-int/lit8 v0, v0, 0x1

    goto :goto_263

    .line 1444
    :cond_290
    const/4 v1, 0x0

    goto :goto_28b
.end method
