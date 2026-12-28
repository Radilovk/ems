.class final Lcom/isaigu/gymapp/bodytech/DwDevices$Over;
.super Ljava/lang/Object;
.source "DwDevices.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwDevices;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Over"
.end annotation


# instance fields
.field final cb:Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;

.field final d:Lcom/isaigu/gymapp/bodytech/DwDevices;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwDevices;Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;)V
    .registers 3

    .prologue
    .line 231
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 232
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Over;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    .line 233
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Over;->cb:Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;

    .line 234
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 238
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Over;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwDevices;->closed:Z

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Over;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwDevices;->cb:Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Over;->cb:Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;

    if-eq v0, v1, :cond_f

    .line 245
    :cond_e
    :goto_e
    return-void

    .line 239
    :cond_f
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Over;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwDevices;->stopScan()V

    .line 240
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Over;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwDevices;->connecting:Ljava/lang/String;

    if-nez v0, :cond_e

    .line 241
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Over;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwDevices;->state:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Over;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwDevices;->macs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 242
    const-string v0, "\u041d\u0435 \u043d\u0430\u043c\u0438\u0440\u0430\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e. \u0412\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u043b\u0438 \u0435? \u041d\u0430 \u0442\u0430\u0431\u043b\u0435\u0442\u0430: Bluetooth \u0438 \u043c\u0435\u0441\u0442\u043e\u043f\u043e\u043b\u043e\u0436\u0435\u043d\u0438\u0435\u0442\u043e \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u0438."

    .line 241
    :goto_2a
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_e

    .line 243
    :cond_2e
    const-string v0, "\u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e, \u0437\u0430 \u0434\u0430 \u0433\u043e \u0441\u0432\u044a\u0440\u0436\u0435\u0448."

    goto :goto_2a
.end method
