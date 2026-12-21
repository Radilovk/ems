.class final Lcom/isaigu/gymapp/widget/XemsSnapshot$Take;
.super Ljava/lang/Object;
.source "XemsSnapshot.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/widget/XemsSnapshot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Take"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;

.field final from:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 372
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 373
    iput-object p1, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Take;->a:Landroid/app/Activity;

    .line 374
    iput-object p2, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Take;->from:Ljava/lang/String;

    .line 375
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .prologue
    .line 379
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Take;->a:Landroid/app/Activity;

    const-string v1, "\u0422\u0435\u0433\u043b\u044f \u0432\u0441\u0438\u0447\u043a\u043e\u2026 \u043e\u0441\u0442\u0430\u0432\u0438 \u0442\u0430\u0431\u043b\u0435\u0442\u0430 \u0432\u043a\u043b\u044e\u0447\u0435\u043d."

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 380
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "xems-snapshot"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 381
    return-void
.end method

.method public run()V
    .registers 5

    .prologue
    .line 385
    new-instance v1, Lcom/isaigu/gymapp/widget/XemsSnapshot$Applied;

    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Take;->a:Landroid/app/Activity;

    invoke-direct {v1, v0}, Lcom/isaigu/gymapp/widget/XemsSnapshot$Applied;-><init>(Landroid/app/Activity;)V

    .line 387
    :try_start_7
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Take;->a:Landroid/app/Activity;

    iget-object v2, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Take;->from:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->download(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    iput-object v0, v1, Lcom/isaigu/gymapp/widget/XemsSnapshot$Applied;->tmp:Ljava/io/File;
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_11} :catch_19

    .line 392
    :goto_11
    # getter for: Lcom/isaigu/gymapp/widget/XemsSnapshot;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->access$100()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 393
    return-void

    .line 388
    :catch_19
    move-exception v0

    .line 389
    const-string v2, "xems_snapshot"

    const-string v3, "take"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 390
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/isaigu/gymapp/widget/XemsSnapshot$Applied;->error:Ljava/lang/String;

    goto :goto_11
.end method
