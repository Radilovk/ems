.class final Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Water;
.super Ljava/lang/Object;
.source "ScaleTest.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/ScaleTest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Water"
.end annotation


# instance fields
.field final ml:I

.field final p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;I)V
    .registers 3

    .prologue
    .line 549
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 550
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Water;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    .line 551
    iput p2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Water;->ml:I

    .line 552
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 556
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 557
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Water;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tags(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    .line 559
    :try_start_b
    iget v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Water;->ml:I

    if-gez v1, :cond_3c

    .line 560
    const-string v1, "preWater"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 561
    const-string v2, "drinkMl"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 562
    const-string v2, "drinkT"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 563
    if-eqz v1, :cond_33

    .line 564
    const-string v1, "preWater"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_26} :catch_3a

    .line 578
    :goto_26
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Water;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->saveTags(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 579
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Water;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->build()V

    .line 580
    return-void

    .line 566
    :cond_33
    :try_start_33
    const-string v1, "preWater"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    goto :goto_26

    .line 576
    :catch_3a
    move-exception v1

    goto :goto_26

    .line 568
    :cond_3c
    const-string v1, "drinkMl"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iget v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Water;->ml:I

    if-ne v1, v2, :cond_52

    .line 569
    const-string v1, "drinkMl"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 570
    const-string v1, "drinkT"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    goto :goto_26

    .line 572
    :cond_52
    const-string v1, "preWater"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 573
    const-string v1, "drinkMl"

    iget v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Water;->ml:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 574
    const-string v1, "drinkT"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_67
    .catch Ljava/lang/Throwable; {:try_start_33 .. :try_end_67} :catch_3a

    goto :goto_26
.end method
