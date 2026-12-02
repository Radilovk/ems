.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Heard;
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
    name = "Heard"
.end annotation


# instance fields
.field final rows:Ljava/lang/String;

.field final t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 481
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 482
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Heard;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    .line 483
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Heard;->rows:Ljava/lang/String;

    .line 484
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 488
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Heard;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->hear:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Heard;->rows:Ljava/lang/String;

    if-eqz v0, :cond_13

    .line 489
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Heard;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->hear:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Heard;->rows:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->rows(Ljava/lang/String;)V

    .line 491
    :cond_13
    return-void
.end method
