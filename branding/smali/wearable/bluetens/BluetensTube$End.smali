.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$End;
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
    name = "End"
.end annotation


# instance fields
.field final t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V
    .registers 2

    .prologue
    .line 512
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 513
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$End;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    .line 514
    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 518
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$End;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learnEnd()V

    .line 519
    return-void
.end method
