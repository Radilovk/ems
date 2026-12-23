.class final Lcom/isaigu/gymapp/wearable/vr/VrCoach$Send;
.super Ljava/lang/Object;
.source "VrCoach.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrCoach;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Send"
.end annotation


# instance fields
.field private final data:[B

.field private final port:I

.field private final to:Ljava/net/InetAddress;


# direct methods
.method constructor <init>([BLjava/net/InetAddress;I)V
    .registers 4

    .prologue
    .line 316
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 317
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoach$Send;->data:[B

    .line 318
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoach$Send;->to:Ljava/net/InetAddress;

    .line 319
    iput p3, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoach$Send;->port:I

    .line 320
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 324
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoach;->receiver:Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->access$000()Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

    move-result-object v0

    .line 325
    if-eqz v0, :cond_f

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoach$Send;->data:[B

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoach$Send;->to:Ljava/net/InetAddress;

    iget v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoach$Send;->port:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sendRaw([BLjava/net/InetAddress;I)V

    .line 326
    :cond_f
    return-void
.end method
