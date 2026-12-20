.class final Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Shown;
.super Ljava/lang/Object;
.source "GuestWeigh.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Shown"
.end annotation


# instance fields
.field final e:Ljava/lang/String;

.field final s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

.field final u:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 360
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 361
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Shown;->s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

    .line 362
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Shown;->u:Ljava/lang/String;

    .line 363
    iput-object p3, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Shown;->e:Ljava/lang/String;

    .line 364
    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 369
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Shown;->s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 370
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Shown;->s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Shown;->u:Ljava/lang/String;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Shown;->e:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->shown(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_15} :catch_16

    .line 375
    :cond_15
    :goto_15
    return-void

    .line 372
    :catch_16
    move-exception v0

    .line 373
    const-string v1, "GuestWeigh.shown"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_15
.end method
