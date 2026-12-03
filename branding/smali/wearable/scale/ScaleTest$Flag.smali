.class final Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Flag;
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
    name = "Flag"
.end annotation


# instance fields
.field final key:Ljava/lang/String;

.field final p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 514
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 515
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Flag;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    .line 516
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Flag;->key:Ljava/lang/String;

    .line 517
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 521
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 522
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Flag;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Flag;->key:Ljava/lang/String;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Flag;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tags(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Flag;->key:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 v0, 0x0

    :goto_18
    invoke-virtual {v1, v2, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->change(Ljava/lang/String;Ljava/lang/Object;)V

    .line 523
    return-void

    .line 522
    :cond_1c
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_18
.end method
