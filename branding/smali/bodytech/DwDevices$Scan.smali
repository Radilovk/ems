.class final Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;
.super Landroid/bluetooth/le/ScanCallback;
.source "DwDevices.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwDevices;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Scan"
.end annotation


# instance fields
.field final d:Lcom/isaigu/gymapp/bodytech/DwDevices;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwDevices;)V
    .registers 2

    .prologue
    .line 189
    invoke-direct {p0}, Landroid/bluetooth/le/ScanCallback;-><init>()V

    .line 190
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    .line 191
    return-void
.end method


# virtual methods
.method public onScanResult(ILandroid/bluetooth/le/ScanResult;)V
    .registers 11

    .prologue
    const/4 v5, 0x0

    .line 195
    if-eqz p2, :cond_9

    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    if-nez v0, :cond_a

    .line 203
    :cond_9
    :goto_9
    return-void

    .line 196
    :cond_a
    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getScanRecord()Landroid/bluetooth/le/ScanRecord;

    move-result-object v6

    .line 197
    if-eqz v6, :cond_46

    invoke-virtual {v6}, Landroid/bluetooth/le/ScanRecord;->getDeviceName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_46

    invoke-virtual {v6}, Landroid/bluetooth/le/ScanRecord;->getDeviceName()Ljava/lang/String;

    move-result-object v0

    .line 199
    :goto_1a
    if-nez v0, :cond_24

    :try_start_1c
    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;
    :try_end_23
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_23} :catch_48

    move-result-object v0

    :cond_24
    move-object v3, v0

    .line 202
    :goto_25
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwDevices;->main:Landroid/os/Handler;

    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwDevices$Found;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v2

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getRssi()I

    move-result v4

    if-eqz v6, :cond_3f

    invoke-virtual {v6}, Landroid/bluetooth/le/ScanRecord;->getBytes()[B

    move-result-object v5

    :cond_3f
    invoke-direct/range {v0 .. v5}, Lcom/isaigu/gymapp/bodytech/DwDevices$Found;-><init>(Lcom/isaigu/gymapp/bodytech/DwDevices;Ljava/lang/String;Ljava/lang/String;I[B)V

    invoke-virtual {v7, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_9

    :cond_46
    move-object v0, v5

    .line 197
    goto :goto_1a

    .line 200
    :catch_48
    move-exception v1

    move-object v3, v0

    goto :goto_25
.end method
