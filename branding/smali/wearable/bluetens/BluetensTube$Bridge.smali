.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Bridge;
.super Ljava/lang/Object;
.source "BluetensTube.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Bridge"
.end annotation


# instance fields
.field final t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V
    .registers 2

    .prologue
    .line 387
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 388
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Bridge;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    .line 389
    return-void
.end method


# virtual methods
.method public info(Ljava/lang/String;)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 410
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Bridge;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Info;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Bridge;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-direct {v1, v2, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Info;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 411
    return-void
.end method

.method public lat(D)V
    .registers 8
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 403
    const-wide/high16 v0, 0x4014000000000000L    # 5.0

    cmpl-double v0, p1, v0

    if-lez v0, :cond_18

    const-wide v0, 0x408f400000000000L    # 1000.0

    cmpg-double v0, p1, v0

    if-gez v0, :cond_18

    .line 404
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Bridge;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-static {p1, p2}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v1, v2

    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->outLatencyMs:I

    .line 406
    :cond_18
    return-void
.end method

.method public learn(Ljava/lang/String;D)V
    .registers 10
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 398
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Bridge;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Rows;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Bridge;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    double-to-long v4, p2

    invoke-direct {v1, v2, p1, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Rows;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;Ljava/lang/String;J)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 399
    return-void
.end method

.method public learnEnd()V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 420
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Bridge;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$End;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Bridge;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-direct {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$End;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 421
    return-void
.end method

.method public learnQ(D)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 415
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Bridge;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iput-wide p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->quality:D

    .line 416
    return-void
.end method

.method public t(DDIDLjava/lang/String;Ljava/lang/String;)V
    .registers 23
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 393
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Bridge;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v11, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->main:Landroid/os/Handler;

    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Bridge;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-wide v2, p1

    move-wide/from16 v4, p3

    move/from16 v6, p5

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;DDIDLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 394
    return-void
.end method
