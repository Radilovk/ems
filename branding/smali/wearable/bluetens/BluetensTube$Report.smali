.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;
.super Ljava/lang/Object;
.source "BluetensTube.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Report"
.end annotation


# instance fields
.field final dur:D

.field final rate:D

.field final sec:D

.field final st:I

.field final t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

.field final title:Ljava/lang/String;

.field final vid:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;DDIDLjava/lang/String;Ljava/lang/String;)V
    .registers 11

    .prologue
    .line 380
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 381
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    .line 382
    iput-wide p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;->sec:D

    .line 383
    iput-wide p4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;->dur:D

    .line 384
    iput p6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;->st:I

    .line 385
    iput-wide p7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;->rate:D

    .line 386
    iput-object p9, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;->vid:Ljava/lang/String;

    .line 387
    iput-object p10, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;->title:Ljava/lang/String;

    .line 388
    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .prologue
    .line 392
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;->sec:D

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;->dur:D

    iget v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;->st:I

    iget-wide v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;->rate:D

    iget-object v9, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;->vid:Ljava/lang/String;

    iget-object v10, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;->title:Ljava/lang/String;

    invoke-virtual/range {v1 .. v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->report(DDIDLjava/lang/String;Ljava/lang/String;)V

    .line 393
    return-void
.end method
