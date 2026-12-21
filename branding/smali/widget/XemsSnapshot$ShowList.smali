.class final Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;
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
    name = "ShowList"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;

.field error:Ljava/lang/String;

.field final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 315
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 312
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;->items:Ljava/util/List;

    .line 316
    iput-object p1, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;->a:Landroid/app/Activity;

    .line 317
    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .prologue
    .line 322
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;->error:Ljava/lang/String;

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 323
    :cond_c
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u041d\u044f\u043c\u0430 \u043a\u043e\u043f\u0438\u0435"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 324
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;->error:Ljava/lang/String;

    if-eqz v0, :cond_47

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041d\u0435 \u0441\u0442\u0430\u043d\u0430: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;->error:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_38
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0414\u043e\u0431\u0440\u0435"

    const/4 v2, 0x0

    .line 327
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 345
    :goto_46
    return-void

    .line 325
    :cond_47
    const-string v0, "\u041d\u0438\u043a\u043e\u0439 \u0434\u0440\u0443\u0433 \u0442\u0430\u0431\u043b\u0435\u0442 \u0441 \u0442\u043e\u0437\u0438 \u043b\u0438\u0446\u0435\u043d\u0437 \u043d\u0435 \u0435 \u043a\u0430\u0447\u0438\u043b \u043a\u043e\u043f\u0438\u0435. \u041d\u0430 \u0441\u0442\u0430\u0440\u0438\u044f \u0442\u0430\u0431\u043b\u0435\u0442: \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u00ab\u0422\u0430\u0431\u043b\u0435\u0442 \u0438 \u0434\u0430\u043d\u043d\u0438\u00bb \u2192 \u00ab\u041a\u0430\u0447\u0438 \u043a\u043e\u043f\u0438\u0435 \u0441\u0435\u0433\u0430\u00bb (\u0438\u043b\u0438 \u0438\u0437\u0447\u0430\u043a\u0430\u0439 \u2014 \u043a\u0430\u0447\u0432\u0430 \u0441\u0435 \u0441\u0430\u043c)."

    goto :goto_38

    .line 330
    :cond_4a
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v3, v0, [Ljava/lang/String;

    .line 331
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v0, "dd.MM.yyyy, HH:mm"

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v4, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 332
    const/4 v0, 0x0

    move v2, v0

    :goto_5d
    array-length v0, v3

    if-ge v2, v0, :cond_ee

    .line 333
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;->items:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 334
    const-string v1, "model"

    const-string v5, ""

    invoke-virtual {v0, v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 335
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_d4

    :goto_7b
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "\n"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "clients"

    .line 336
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " \u043a\u043b\u0438\u0435\u043d\u0442\u0430 \u00b7 "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v5, Ljava/util/Date;

    const-string v6, "created_at"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    mul-long/2addr v6, v8

    invoke-direct {v5, v6, v7}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " \u00b7 "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-wide/16 v6, 0x1

    const-string v5, "size"

    .line 337
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    const/16 v0, 0x14

    shr-long/2addr v8, v0

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " MB"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v2

    .line 332
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_5d

    .line 335
    :cond_d4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0422\u0430\u0431\u043b\u0435\u0442 "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "device"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_7b

    .line 339
    :cond_ee
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u041e\u0442 \u043a\u043e\u0439 \u0442\u0430\u0431\u043b\u0435\u0442?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/isaigu/gymapp/widget/XemsSnapshot$Chosen;

    iget-object v2, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;->a:Landroid/app/Activity;

    iget-object v4, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;->items:Ljava/util/List;

    invoke-direct {v1, v2, v4}, Lcom/isaigu/gymapp/widget/XemsSnapshot$Chosen;-><init>(Landroid/app/Activity;Ljava/util/List;)V

    .line 340
    invoke-virtual {v0, v3, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043a\u0430\u0437"

    const/4 v2, 0x0

    .line 341
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_112
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_112} :catch_114

    goto/16 :goto_46

    .line 342
    :catch_114
    move-exception v0

    .line 343
    const-string v1, "xems_snapshot"

    const-string v2, "list"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_46
.end method
