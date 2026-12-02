.class final Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;
.super Ljava/lang/Object;
.source "VrTwinView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrTwinView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Tick"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/vr/VrTwinView;)V
    .registers 2

    .prologue
    .line 349
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;->this$0:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 352
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;->this$0:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->attached:Z
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->access$000(Lcom/isaigu/gymapp/wearable/vr/VrTwinView;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 357
    :goto_8
    return-void

    .line 355
    :cond_9
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;->this$0:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->invalidate()V

    .line 356
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;->this$0:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    const-wide/16 v2, 0x42

    invoke-virtual {v0, p0, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_8
.end method
