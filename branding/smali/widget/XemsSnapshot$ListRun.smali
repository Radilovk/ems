.class final Lcom/isaigu/gymapp/widget/XemsSnapshot$ListRun;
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
    name = "ListRun"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 284
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 285
    iput-object p1, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$ListRun;->a:Landroid/app/Activity;

    .line 286
    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    .line 290
    new-instance v1, Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;

    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$ListRun;->a:Landroid/app/Activity;

    invoke-direct {v1, v0}, Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;-><init>(Landroid/app/Activity;)V

    .line 292
    :try_start_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/isaigu/gymapp/widget/XemsSnapshot$ListRun;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsLicenseClient;->common(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",\"token\":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsLicense;->token()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsLicenseToken;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "}"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 293
    new-instance v2, Lorg/json/JSONObject;

    const-string v3, "POST"

    const-string v4, "/v1/snapshot/list"

    const/16 v5, 0x7530

    invoke-static {v3, v4, v0, v5}, Lcom/isaigu/gymapp/widget/XemsLicenseClient;->http(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 294
    const-string v0, "ok"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_61

    .line 295
    const-string v0, "message"

    const-string v3, "\u0441\u044a\u0440\u0432\u044a\u0440\u044a\u0442 \u043e\u0442\u043a\u0430\u0437\u0430"

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;->error:Ljava/lang/String;
    :try_end_59
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_59} :catch_84

    .line 306
    :cond_59
    :goto_59
    # getter for: Lcom/isaigu/gymapp/widget/XemsSnapshot;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->access$100()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 307
    return-void

    .line 297
    :cond_61
    :try_start_61
    const-string v0, "items"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 298
    const/4 v0, 0x0

    :goto_68
    if-eqz v2, :cond_59

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v0, v3, :cond_59

    .line 299
    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 300
    const-string v4, "mine"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_81

    iget-object v4, v1, Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;->items:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_81
    .catch Ljava/lang/Throwable; {:try_start_61 .. :try_end_81} :catch_84

    .line 298
    :cond_81
    add-int/lit8 v0, v0, 0x1

    goto :goto_68

    .line 303
    :catch_84
    move-exception v0

    .line 304
    const-string v0, "\u043d\u044f\u043c\u0430 \u0432\u0440\u044a\u0437\u043a\u0430 \u0441\u044a\u0441 \u0441\u044a\u0440\u0432\u044a\u0440\u0430"

    iput-object v0, v1, Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;->error:Ljava/lang/String;

    goto :goto_59
.end method
