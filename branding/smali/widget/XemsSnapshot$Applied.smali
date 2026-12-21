.class final Lcom/isaigu/gymapp/widget/XemsSnapshot$Applied;
.super Ljava/lang/Object;
.source "XemsSnapshot.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/widget/XemsSnapshot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Applied"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;

.field error:Ljava/lang/String;

.field tmp:Ljava/io/File;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 455
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 456
    iput-object p1, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Applied;->a:Landroid/app/Activity;

    .line 457
    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 461
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Applied;->tmp:Ljava/io/File;

    if-nez v0, :cond_3b

    .line 462
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Applied;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u041d\u0435 \u0441\u0442\u0430\u043d\u0430"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041a\u043e\u043f\u0438\u0435\u0442\u043e \u043d\u0435 \u0435 \u0432\u0437\u0435\u0442\u043e: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Applied;->error:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". \u041d\u0438\u0449\u043e \u043d\u0430 \u0442\u043e\u0437\u0438 \u0442\u0430\u0431\u043b\u0435\u0442 \u043d\u0435 \u0435 \u043f\u0440\u043e\u043c\u0435\u043d\u0435\u043d\u043e."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 463
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0414\u043e\u0431\u0440\u0435"

    const/4 v2, 0x0

    .line 464
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 473
    :goto_3a
    return-void

    .line 468
    :cond_3b
    :try_start_3b
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Applied;->a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Applied;->tmp:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->apply(Landroid/content/Context;Ljava/io/File;)V
    :try_end_42
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_42} :catch_48

    .line 472
    :goto_42
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Applied;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->restart(Landroid/app/Activity;)V

    goto :goto_3a

    .line 469
    :catch_48
    move-exception v0

    .line 470
    const-string v1, "xems_snapshot"

    const-string v2, "apply"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_42
.end method
