.class final Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Up;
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
    name = "Up"
.end annotation


# instance fields
.field final s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;)V
    .registers 2

    .prologue
    .line 385
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 386
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Up;->s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

    .line 387
    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .prologue
    const/4 v8, 0x0

    .line 391
    .line 393
    :try_start_1
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Up;->s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->d:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;

    .line 394
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Up;->s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    const-wide/16 v2, -0x8

    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleStore;->list(Landroid/content/Context;J)Lorg/json/JSONArray;

    move-result-object v1

    .line 395
    const/4 v0, -0x1

    .line 396
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_16
    if-ltz v2, :cond_d8

    .line 397
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 398
    if-eqz v3, :cond_63

    const-string v4, "fat"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_63

    .line 403
    :goto_26
    if-gez v2, :cond_66

    .line 404
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "no weigh-in"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_30
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_30} :catch_30

    .line 415
    :catch_30
    move-exception v0

    move-object v1, v0

    .line 416
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 417
    const-string v2, "scale"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "guest upload: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/isaigu/gymapp/wearable/WearableBleDiagLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, v8

    .line 419
    :goto_4f
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Shown;

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Up;->s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

    invoke-direct {v3, v4, v1, v0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Shown;-><init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 420
    return-void

    .line 396
    :cond_63
    add-int/lit8 v2, v2, -0x1

    goto :goto_16

    .line 406
    :cond_66
    :try_start_66
    const-string v0, ""

    iget-boolean v3, v9, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->male:Z

    iget v4, v9, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->age:I

    iget v5, v9, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->height:I

    const/4 v6, 0x0

    const/4 v7, 0x1

    invoke-static/range {v0 .. v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleShare;->page(Ljava/lang/String;Lorg/json/JSONArray;IZIILandroid/graphics/Bitmap;Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleUploader;->noScript(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 407
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 408
    const-string v4, "male"

    iget-boolean v5, v9, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->male:Z

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "age"

    iget v6, v9, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->age:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "h"

    iget v6, v9, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->height:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "goal"

    iget-object v6, v9, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->goal:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "m"

    iget-boolean v6, v9, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->male:Z

    iget v7, v9, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->age:I

    iget v9, v9, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->height:I

    .line 409
    invoke-static {v1, v2, v6, v7, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleUploader;->item(Lorg/json/JSONArray;IZII)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 410
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Up;->s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->studio(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 411
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_bf

    .line 412
    const-string v5, "studio"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 414
    :cond_bf
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Up;->s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "t"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v6, v7, v0, v1}, Lcom/isaigu/gymapp/widget/XemsLicenseClient;->postGuest(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_d4
    .catch Ljava/lang/Throwable; {:try_start_66 .. :try_end_d4} :catch_30

    move-result-object v1

    move-object v0, v8

    .line 418
    goto/16 :goto_4f

    :cond_d8
    move v2, v0

    goto/16 :goto_26
.end method
