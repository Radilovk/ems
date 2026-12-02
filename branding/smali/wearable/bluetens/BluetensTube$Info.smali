.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Info;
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
    name = "Info"
.end annotation


# instance fields
.field final s:Ljava/lang/String;

.field final t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 467
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 468
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Info;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    .line 469
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Info;->s:Ljava/lang/String;

    .line 470
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 474
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Info;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Info;->s:Ljava/lang/String;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Info;->s:Ljava/lang/String;

    :goto_8
    iput-object v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->info:Ljava/lang/String;

    .line 475
    return-void

    .line 474
    :cond_b
    const-string v0, ""

    goto :goto_8
.end method
