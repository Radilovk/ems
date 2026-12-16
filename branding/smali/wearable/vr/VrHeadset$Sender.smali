.class final Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Sender;
.super Ljava/lang/Object;
.source "VrHeadset.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrHeadset;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Sender"
.end annotation


# instance fields
.field private final d:[B


# direct methods
.method constructor <init>([B)V
    .registers 2

    .prologue
    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Sender;->d:[B

    .line 167
    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 171
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x3

    if-ge v0, v1, :cond_10

    .line 172
    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->target()Ljava/net/InetSocketAddress;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->access$000()Ljava/net/InetSocketAddress;

    move-result-object v1

    .line 173
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->receiver()Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;

    move-result-object v2

    .line 174
    if-eqz v1, :cond_10

    if-nez v2, :cond_11

    .line 182
    :cond_10
    :goto_10
    return-void

    .line 175
    :cond_11
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Sender;->d:[B

    invoke-virtual {v1}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    invoke-virtual {v1}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v1

    invoke-virtual {v2, v3, v4, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTelemetryReceiver;->sendRaw([BLjava/net/InetAddress;I)V

    .line 177
    const-wide/16 v2, 0xfa

    :try_start_20
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_23
    .catch Ljava/lang/InterruptedException; {:try_start_20 .. :try_end_23} :catch_26

    .line 171
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 178
    :catch_26
    move-exception v0

    goto :goto_10
.end method
