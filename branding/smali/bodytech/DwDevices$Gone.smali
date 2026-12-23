.class final Lcom/isaigu/gymapp/bodytech/DwDevices$Gone;
.super Ljava/lang/Object;
.source "DwDevices.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwDevices;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Gone"
.end annotation


# instance fields
.field final d:Lcom/isaigu/gymapp/bodytech/DwDevices;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwDevices;)V
    .registers 2

    .prologue
    .line 309
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 310
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Gone;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    .line 311
    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 4

    .prologue
    .line 315
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Gone;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/isaigu/gymapp/bodytech/DwDevices;->closed:Z

    .line 316
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Gone;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwDevices;->stopScan()V

    .line 317
    return-void
.end method
