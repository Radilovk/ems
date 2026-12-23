.class final Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Set;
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
    name = "Set"
.end annotation


# instance fields
.field final key:Ljava/lang/String;

.field final p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

.field final v:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;Ljava/lang/String;I)V
    .registers 4

    .prologue
    .line 497
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 498
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Set;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    .line 499
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Set;->key:Ljava/lang/String;

    .line 500
    iput p3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Set;->v:I

    .line 501
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7

    .prologue
    .line 505
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 506
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Set;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Set;->key:Ljava/lang/String;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Set;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tags(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Set;->key:Ljava/lang/String;

    const/4 v4, -0x1

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iget v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Set;->v:I

    if-ne v0, v3, :cond_1f

    const/4 v0, 0x0

    :goto_1b
    invoke-virtual {v1, v2, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->change(Ljava/lang/String;Ljava/lang/Object;)V

    .line 507
    return-void

    .line 506
    :cond_1f
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Set;->v:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1b
.end method
