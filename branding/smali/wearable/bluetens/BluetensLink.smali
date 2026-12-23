.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;
.super Ljava/lang/Object;
.source "BluetensLink.java"

# interfaces
.implements Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Listener;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Gatt;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Retry;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$OpTimeout;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Pump;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Event;
    }
.end annotation


# static fields
.field static final CCCD:Ljava/util/UUID;

.field public static final CHAR:Ljava/util/UUID;

.field public static final CONNECTING:I = 0x1

.field static final GAP_MS:J = 0x1bL

.field public static final LOST:I = 0x3

.field static final MTU:I = 0x14

.field static final OP_TIMEOUT_MS:J = 0x5dcL

.field public static final READY:I = 0x2

.field static final RETRY_MS:J = 0x9c4L

.field public static final SERVICE:Ljava/util/UUID;


# instance fields
.field final app:Landroid/content/Context;

.field busy:Z

.field ch:Landroid/bluetooth/BluetoothGattCharacteristic;

.field closed:Z

.field public final device:Landroid/bluetooth/BluetoothDevice;

.field public final duo:Z

.field gatt:Landroid/bluetooth/BluetoothGatt;

.field inFlight:[B

.field final listener:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Listener;

.field public final mac:Ljava/lang/String;

.field final main:Landroid/os/Handler;

.field public notPad:Z

.field opToken:I

.field final out:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<[B>;"
        }
    .end annotation
.end field

.field refused:I

.field resends:I

.field public final shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

.field public state:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 34
    const-string v0, "0000ffe0-0000-1000-8000-00805f9b34fb"

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->SERVICE:Ljava/util/UUID;

    .line 35
    const-string v0, "0000ffe1-0000-1000-8000-00805f9b34fb"

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->CHAR:Ljava/util/UUID;

    .line 36
    const-string v0, "00002902-0000-1000-8000-00805f9b34fb"

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->CCCD:Ljava/util/UUID;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/bluetooth/BluetoothDevice;ZZLcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Listener;)V
    .registers 9

    .prologue
    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->main:Landroid/os/Handler;

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->out:Ljava/util/List;

    .line 68
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->app:Landroid/content/Context;

    .line 69
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->device:Landroid/bluetooth/BluetoothDevice;

    .line 70
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    .line 71
    iput-boolean p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->duo:Z

    .line 72
    iput-object p6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->listener:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Listener;

    .line 73
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-direct {v0, p0, p5, p4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;Z)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 74
    return-void
.end method

.method static log(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 77
    const-string v0, "bluetens"

    invoke-static {v0, p0}, Lcom/isaigu/gymapp/wearable/WearableBleDiagLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    return-void
.end method


# virtual methods
.method public close()V
    .registers 3

    .prologue
    .line 100
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->closed:Z

    .line 101
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->close()V

    .line 102
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 103
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->closeGatt()V

    .line 104
    return-void
.end method

.method closeGatt()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 107
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    .line 108
    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    .line 109
    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->ch:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 110
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->out:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 111
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->busy:Z

    .line 112
    if-eqz v0, :cond_17

    .line 114
    :try_start_11
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->disconnect()V
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_14} :catch_18

    .line 118
    :goto_14
    :try_start_14
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->close()V
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_17} :catch_1a

    .line 122
    :cond_17
    :goto_17
    return-void

    .line 115
    :catch_18
    move-exception v1

    goto :goto_14

    .line 119
    :catch_1a
    move-exception v0

    goto :goto_17
.end method

.method public connect()V
    .registers 6

    .prologue
    .line 81
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->closed:Z

    if-eqz v0, :cond_5

    .line 97
    :goto_4
    return-void

    .line 84
    :cond_5
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->closeGatt()V

    .line 85
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->setState(I)V

    .line 87
    :try_start_c
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_57

    .line 88
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->device:Landroid/bluetooth/BluetoothDevice;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->app:Landroid/content/Context;

    const/4 v2, 0x0

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Gatt;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Gatt;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;)V

    const/4 v4, 0x2

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/bluetooth/BluetoothDevice;->connectGatt(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;I)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->gatt:Landroid/bluetooth/BluetoothGatt;
    :try_end_23
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_23} :catch_24

    goto :goto_4

    .line 92
    :catch_24
    move-exception v0

    .line 93
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "connect "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->log(Ljava/lang/String;)V

    .line 94
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    .line 95
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Retry;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Retry;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;)V

    const-wide/16 v2, 0x9c4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_4

    .line 90
    :cond_57
    :try_start_57
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->device:Landroid/bluetooth/BluetoothDevice;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->app:Landroid/content/Context;

    const/4 v2, 0x0

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Gatt;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Gatt;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/bluetooth/BluetoothDevice;->connectGatt(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->gatt:Landroid/bluetooth/BluetoothGatt;
    :try_end_67
    .catch Ljava/lang/Throwable; {:try_start_57 .. :try_end_67} :catch_24

    goto :goto_4
.end method

.method public later(Ljava/lang/Runnable;J)V
    .registers 6

    .prologue
    .line 236
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->main:Landroid/os/Handler;

    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 237
    return-void
.end method

.method onConnection(Landroid/bluetooth/BluetoothGatt;II)V
    .registers 8

    .prologue
    .line 134
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-eq p1, v0, :cond_5

    .line 153
    :cond_4
    :goto_4
    return-void

    .line 137
    :cond_5
    const/4 v0, 0x2

    if-ne p3, v0, :cond_3c

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "connected "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->log(Ljava/lang/String;)V

    .line 140
    :try_start_20
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGatt;->discoverServices()Z
    :try_end_23
    .catch Ljava/lang/Throwable; {:try_start_20 .. :try_end_23} :catch_24

    goto :goto_4

    .line 141
    :catch_24
    move-exception v0

    .line 142
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "discover: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->log(Ljava/lang/String;)V

    goto :goto_4

    .line 144
    :cond_3c
    if-nez p3, :cond_4

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "disconnected "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->log(Ljava/lang/String;)V

    .line 146
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->closeGatt()V

    .line 147
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->setStopped()V

    .line 148
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->setState(I)V

    .line 149
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->closed:Z

    if-nez v0, :cond_4

    .line 150
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Retry;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Retry;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;)V

    const-wide/16 v2, 0x9c4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_4
.end method

.method onReady()V
    .registers 2

    .prologue
    .line 188
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->setState(I)V

    .line 189
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->hello()V

    .line 190
    return-void
.end method

.method onServices(Landroid/bluetooth/BluetoothGatt;)V
    .registers 6

    .prologue
    const/4 v2, 0x1

    .line 156
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-eq p1, v0, :cond_6

    .line 185
    :goto_5
    return-void

    .line 159
    :cond_6
    sget-object v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->SERVICE:Ljava/util/UUID;

    invoke-virtual {p1, v0}, Landroid/bluetooth/BluetoothGatt;->getService(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattService;

    move-result-object v0

    .line 160
    if-eqz v0, :cond_38

    sget-object v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->CHAR:Ljava/util/UUID;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothGattService;->getCharacteristic(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v0

    .line 161
    :goto_14
    if-nez v0, :cond_3a

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "no FFE0/FFE1 on "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->log(Ljava/lang/String;)V

    .line 163
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->notPad:Z

    .line 164
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->closeGatt()V

    .line 165
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->setState(I)V

    goto :goto_5

    .line 160
    :cond_38
    const/4 v0, 0x0

    goto :goto_14

    .line 168
    :cond_3a
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->ch:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 169
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FFE1 props 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->log(Ljava/lang/String;)V

    .line 171
    const/4 v1, 0x1

    :try_start_5b
    invoke-virtual {p1, v0, v1}, Landroid/bluetooth/BluetoothGatt;->setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z

    .line 172
    sget-object v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->CCCD:Ljava/util/UUID;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getDescriptor(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattDescriptor;

    move-result-object v0

    .line 173
    if-eqz v0, :cond_9f

    .line 174
    sget-object v1, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_NOTIFICATION_VALUE:[B

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothGattDescriptor;->setValue([B)Z

    .line 175
    invoke-virtual {p1, v0}, Landroid/bluetooth/BluetoothGatt;->writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z

    move-result v0

    if-eqz v0, :cond_9f

    .line 176
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->busy:Z

    .line 177
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$OpTimeout;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->opToken:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->opToken:I

    invoke-direct {v1, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$OpTimeout;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;I)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_86
    .catch Ljava/lang/Throwable; {:try_start_5b .. :try_end_86} :catch_88

    goto/16 :goto_5

    .line 181
    :catch_88
    move-exception v0

    .line 182
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notify: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->log(Ljava/lang/String;)V

    .line 184
    :cond_9f
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->onReady()V

    goto/16 :goto_5
.end method

.method onWriteDone()V
    .registers 2

    .prologue
    .line 193
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->onWriteDone(I)V

    .line 194
    return-void
.end method

.method onWriteDone(I)V
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 197
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v3, 0x2

    if-eq v0, v3, :cond_77

    move v0, v1

    .line 198
    :goto_8
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->busy:Z

    .line 199
    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->opToken:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->opToken:I

    .line 200
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->inFlight:[B

    if-eqz v3, :cond_65

    .line 201
    if-eqz p1, :cond_1b

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->resends:I

    const/4 v4, 0x3

    if-lt v3, v4, :cond_79

    .line 202
    :cond_1b
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->out:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_32

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->out:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->inFlight:[B

    if-ne v3, v4, :cond_32

    .line 203
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->out:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 205
    :cond_32
    if-eqz p1, :cond_60

    .line 206
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "write failed 4\u00d7, status "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->out:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " left"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->log(Ljava/lang/String;)V

    .line 208
    :cond_60
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->resends:I

    .line 212
    :goto_62
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->inFlight:[B

    .line 214
    :cond_65
    if-eqz v0, :cond_80

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz v0, :cond_80

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->ch:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz v0, :cond_80

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    if-ne v0, v1, :cond_80

    .line 215
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->onReady()V

    .line 219
    :goto_76
    return-void

    :cond_77
    move v0, v2

    .line 197
    goto :goto_8

    .line 210
    :cond_79
    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->resends:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->resends:I

    goto :goto_62

    .line 218
    :cond_80
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Pump;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Pump;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;)V

    const-wide/16 v2, 0x1b

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_76
.end method

.method pump()V
    .registers 7

    .prologue
    const/4 v1, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 240
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->busy:Z

    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->ch:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz v0, :cond_13

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    if-eq v0, v1, :cond_14

    .line 271
    :cond_13
    :goto_13
    return-void

    .line 243
    :cond_14
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->out:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    .line 244
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->out:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 247
    :try_start_24
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->ch:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {v4}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v4

    and-int/lit8 v4, v4, 0x8

    if-eqz v4, :cond_5e

    move v4, v3

    .line 248
    :goto_2f
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->ch:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz v4, :cond_60

    :goto_33
    invoke-virtual {v5, v1}, Landroid/bluetooth/BluetoothGattCharacteristic;->setWriteType(I)V

    .line 250
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->ch:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {v1, v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->setValue([B)Z

    .line 251
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->gatt:Landroid/bluetooth/BluetoothGatt;

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->ch:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {v1, v4}, Landroid/bluetooth/BluetoothGatt;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z
    :try_end_42
    .catch Ljava/lang/Throwable; {:try_start_24 .. :try_end_42} :catch_62

    move-result v1

    .line 255
    :goto_43
    if-eqz v1, :cond_7b

    .line 256
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->busy:Z

    .line 257
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->inFlight:[B

    .line 258
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->refused:I

    .line 259
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$OpTimeout;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->opToken:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->opToken:I

    invoke-direct {v1, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$OpTimeout;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;I)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_13

    :cond_5e
    move v4, v2

    .line 247
    goto :goto_2f

    :cond_60
    move v1, v3

    .line 249
    goto :goto_33

    .line 252
    :catch_62
    move-exception v1

    .line 253
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "write: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->log(Ljava/lang/String;)V

    move v1, v2

    goto :goto_43

    .line 263
    :cond_7b
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->refused:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->refused:I

    const/16 v1, 0x64

    if-gt v0, v1, :cond_92

    .line 264
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Pump;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Pump;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;)V

    const-wide/16 v2, 0x28

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_13

    .line 267
    :cond_92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "write refused 100\u00d7, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->out:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " left \u2014 dropped"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->log(Ljava/lang/String;)V

    .line 268
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->out:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 269
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->refused:I

    goto/16 :goto_13
.end method

.method public send([B)V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 225
    move v0, v1

    :goto_2
    array-length v2, p1

    if-ge v0, v2, :cond_1a

    .line 226
    const/16 v2, 0x14

    array-length v3, p1

    sub-int/2addr v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 227
    new-array v3, v2, [B

    .line 228
    invoke-static {p1, v0, v3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 229
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->out:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 225
    add-int/lit8 v0, v0, 0x14

    goto :goto_2

    .line 231
    :cond_1a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->pump()V

    .line 232
    return-void
.end method

.method setState(I)V
    .registers 3

    .prologue
    .line 125
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    if-eq v0, p1, :cond_b

    .line 126
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    .line 127
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->listener:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Listener;

    invoke-interface {v0, p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink$Listener;->onLinkState(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;I)V

    .line 129
    :cond_b
    return-void
.end method
