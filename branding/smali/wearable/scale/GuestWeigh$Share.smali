.class final Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Share;
.super Ljava/lang/Object;
.source "GuestWeigh.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Share"
.end annotation


# instance fields
.field final s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;)V
    .registers 2

    .prologue
    .line 395
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 396
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Share;->s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

    .line 397
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7

    .prologue
    .line 401
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 403
    :try_start_3
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 404
    const-string v1, "text/plain"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 405
    const-string v1, "android.intent.extra.SUBJECT"

    const-string v2, "\u0410\u043d\u0430\u043b\u0438\u0437 \u043d\u0430 \u0442\u044f\u043b\u043e\u0442\u043e"

    const-string v3, "Body analysis"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 406
    const-string v1, "android.intent.extra.TEXT"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0412\u0430\u0448\u0438\u044f\u0442 \u0430\u043d\u0430\u043b\u0438\u0437 \u043e\u0442 \u043a\u0430\u043d\u0442\u0430\u0440\u0430: "

    const-string v4, "Your body analysis: "

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Share;->s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->url:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 407
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Share;->s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    const-string v2, "\u0418\u0437\u043f\u0440\u0430\u0442\u0438 \u043d\u0430 \u043a\u043b\u0438\u0435\u043d\u0442\u0430"

    const-string v3, "Send to the client"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_51
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_51} :catch_52

    .line 411
    :goto_51
    return-void

    .line 408
    :catch_52
    move-exception v0

    .line 409
    const-string v1, "GuestWeigh.share"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_51
.end method
