.class final Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Ems;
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
    name = "Ems"
.end annotation


# instance fields
.field final p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;)V
    .registers 2

    .prologue
    .line 587
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 588
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Ems;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    .line 589
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 10

    .prologue
    .line 593
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 594
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Ems;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    const-string v2, "emsT"

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Ems;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tags(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "emsT"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-lez v0, :cond_20

    const/4 v0, 0x0

    :goto_1c
    invoke-virtual {v1, v2, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->change(Ljava/lang/String;Ljava/lang/Object;)V

    .line 595
    return-void

    .line 594
    :cond_20
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_1c
.end method
