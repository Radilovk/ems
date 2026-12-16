.class final Lcom/isaigu/gymapp/wearable/scale/ScaleLink$KnownScan;
.super Landroid/bluetooth/le/ScanCallback;
.source "ScaleLink.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/ScaleLink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "KnownScan"
.end annotation


# instance fields
.field final link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/ScaleLink;)V
    .registers 2

    .prologue
    .line 1501
    invoke-direct {p0}, Landroid/bluetooth/le/ScanCallback;-><init>()V

    .line 1502
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$KnownScan;->link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;

    .line 1503
    return-void
.end method


# virtual methods
.method public onScanFailed(I)V
    .registers 6

    .prologue
    .line 1522
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "known scan failed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLink;->log(Ljava/lang/String;)V

    .line 1523
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$KnownScan;->link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$Widen;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$KnownScan;->link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;

    const/4 v3, -0x1

    invoke-direct {v1, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$Widen;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleLink;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1524
    return-void
.end method

.method public onScanResult(ILandroid/bluetooth/le/ScanResult;)V
    .registers 7

    .prologue
    .line 1508
    :try_start_0
    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    .line 1509
    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getScanRecord()Landroid/bluetooth/le/ScanRecord;

    move-result-object v0

    if-eqz v0, :cond_3a

    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getScanRecord()Landroid/bluetooth/le/ScanRecord;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/le/ScanRecord;->getBytes()[B

    move-result-object v0

    .line 1510
    :goto_12
    if-eqz v1, :cond_1d

    .line 1511
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$KnownScan;->link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;

    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getRssi()I

    move-result v3

    invoke-virtual {v2, v1, v3, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLink;->saw(Landroid/bluetooth/BluetoothDevice;I[B)V

    .line 1513
    :cond_1d
    if-eqz v1, :cond_39

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$KnownScan;->link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;

    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getRssi()I

    move-result v3

    invoke-virtual {v2, v1, v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleLink;->isScale(Landroid/bluetooth/BluetoothDevice;[BI)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 1514
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$KnownScan;->link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$Found;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$KnownScan;->link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;

    invoke-direct {v2, v3, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$Found;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleLink;Landroid/bluetooth/BluetoothDevice;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1518
    :cond_39
    :goto_39
    return-void

    .line 1509
    :cond_3a
    const/4 v0, 0x0

    new-array v0, v0, [B
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3d} :catch_3e

    goto :goto_12

    .line 1516
    :catch_3e
    move-exception v0

    goto :goto_39
.end method
