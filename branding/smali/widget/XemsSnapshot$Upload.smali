.class final Lcom/isaigu/gymapp/widget/XemsSnapshot$Upload;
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
    name = "Upload"
.end annotation


# instance fields
.field final c:Landroid/content/Context;

.field final done:Lcom/isaigu/gymapp/widget/XemsSnapshot$Done;

.field final force:Z


# direct methods
.method constructor <init>(Landroid/content/Context;ZLcom/isaigu/gymapp/widget/XemsSnapshot$Done;)V
    .registers 4

    .prologue
    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 195
    iput-object p1, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Upload;->c:Landroid/content/Context;

    .line 196
    iput-boolean p2, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Upload;->force:Z

    .line 197
    iput-object p3, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Upload;->done:Lcom/isaigu/gymapp/widget/XemsSnapshot$Done;

    .line 198
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 204
    :try_start_1
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Upload;->c:Landroid/content/Context;

    iget-boolean v1, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Upload;->force:Z

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->upload(Landroid/content/Context;Z)Ljava/lang/String;
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_8} :catch_1e
    .catchall {:try_start_1 .. :try_end_8} :catchall_41

    move-result-object v0

    .line 209
    # setter for: Lcom/isaigu/gymapp/widget/XemsSnapshot;->busy:Z
    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->access$002(Z)Z

    .line 211
    :goto_c
    iget-object v1, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Upload;->done:Lcom/isaigu/gymapp/widget/XemsSnapshot$Done;

    if-eqz v1, :cond_1d

    .line 212
    iget-object v1, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Upload;->done:Lcom/isaigu/gymapp/widget/XemsSnapshot$Done;

    iput-object v0, v1, Lcom/isaigu/gymapp/widget/XemsSnapshot$Done;->msg:Ljava/lang/String;

    .line 213
    # getter for: Lcom/isaigu/gymapp/widget/XemsSnapshot;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->access$100()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$Upload;->done:Lcom/isaigu/gymapp/widget/XemsSnapshot$Done;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 215
    :cond_1d
    return-void

    .line 205
    :catch_1e
    move-exception v0

    .line 206
    :try_start_1f
    const-string v1, "xems_snapshot"

    const-string v2, "upload"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 207
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041a\u043e\u043f\u0438\u0435\u0442\u043e \u043d\u0435 \u0435 \u043a\u0430\u0447\u0435\u043d\u043e: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_3c
    .catchall {:try_start_1f .. :try_end_3c} :catchall_41

    move-result-object v0

    .line 209
    # setter for: Lcom/isaigu/gymapp/widget/XemsSnapshot;->busy:Z
    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->access$002(Z)Z

    goto :goto_c

    :catchall_41
    move-exception v0

    # setter for: Lcom/isaigu/gymapp/widget/XemsSnapshot;->busy:Z
    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->access$002(Z)Z

    .line 210
    throw v0
.end method
