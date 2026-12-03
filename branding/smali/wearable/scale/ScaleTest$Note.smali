.class final Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Note;
.super Ljava/lang/Object;
.source "ScaleTest.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/ScaleTest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Note"
.end annotation


# instance fields
.field final p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;)V
    .registers 2

    .prologue
    .line 601
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 602
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Note;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    .line 603
    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 5

    .prologue
    .line 615
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Note;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tags(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    .line 617
    :try_start_8
    invoke-interface {p1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 618
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_23

    .line 619
    const-string v1, "note"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_1b} :catch_29

    .line 625
    :goto_1b
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Note;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->saveTags(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 626
    return-void

    .line 621
    :cond_23
    :try_start_23
    const-string v2, "note"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_23 .. :try_end_28} :catch_29

    goto :goto_1b

    .line 623
    :catch_29
    move-exception v1

    goto :goto_1b
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .prologue
    .line 607
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .prologue
    .line 611
    return-void
.end method
