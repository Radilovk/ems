.class final Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;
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
    name = "Watch"
.end annotation


# instance fields
.field final d:Lcom/isaigu/gymapp/bodytech/DwDevices;

.field waited:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwDevices;)V
    .registers 2

    .prologue
    .line 253
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 254
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    .line 255
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 259
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwDevices;->closed:Z

    if-eqz v0, :cond_8

    .line 273
    :goto_7
    return-void

    .line 260
    :cond_8
    invoke-static {v2, v2}, Lcom/isaigu/gymapp/bodytech/BtBridge;->connectedMac(Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object v0

    .line 261
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwDevices;->connecting:Ljava/lang/String;

    if-eqz v1, :cond_29

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwDevices;->connecting:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 262
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwDevices;->dismiss()V

    .line 263
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwDevices;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    goto :goto_7

    .line 266
    :cond_29
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwDevices;->connecting:Ljava/lang/String;

    if-eqz v0, :cond_4e

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;->waited:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;->waited:I

    const/16 v1, 0x1e

    if-le v0, v1, :cond_4e

    .line 267
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    iput-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwDevices;->connecting:Ljava/lang/String;

    .line 268
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;->waited:I

    .line 269
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwDevices;->state:Landroid/widget/TextView;

    const-string v1, "\u0423\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e \u043d\u0435 \u043e\u0442\u0433\u043e\u0432\u043e\u0440\u0438 \u2014 \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u043b\u0438 \u0435? \u041e\u043f\u0438\u0442\u0430\u0439 \u043f\u0430\u043a."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 270
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwDevices;->fill()V

    .line 272
    :cond_4e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwDevices;->main:Landroid/os/Handler;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_7
.end method
