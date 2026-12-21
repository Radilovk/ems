.class final Lcom/isaigu/gymapp/widget/XemsSnapshot$Done;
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
    name = "Done"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;

.field msg:Ljava/lang/String;

.field final then:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 3

    .prologue
    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 175
    iput-object p1, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Done;->a:Landroid/app/Activity;

    .line 176
    iput-object p2, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Done;->then:Ljava/lang/Runnable;

    .line 177
    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 182
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Done;->a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Done;->msg:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 183
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Done;->then:Ljava/lang/Runnable;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Done;->then:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_15} :catch_16

    .line 186
    :cond_15
    :goto_15
    return-void

    .line 184
    :catch_16
    move-exception v0

    goto :goto_15
.end method
