.class final Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;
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
    name = "Act"
.end annotation


# static fields
.field static final CLEAR:I = 0x1

.field static final OFF:I = 0x2

.field static final RESET:I = 0x3

.field static final SEND:I


# instance fields
.field final p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

.field final what:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;I)V
    .registers 3

    .prologue
    .line 634
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 635
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    .line 636
    iput p2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;->what:I

    .line 637
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 641
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 642
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;->what:I

    if-nez v0, :cond_f

    .line 643
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->send(Landroid/app/Activity;)V

    .line 654
    :goto_e
    return-void

    .line 644
    :cond_f
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;->what:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_21

    .line 645
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->clear(Landroid/content/Context;)V

    .line 646
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->build()V

    goto :goto_e

    .line 647
    :cond_21
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;->what:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_38

    .line 648
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->saveTags(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 649
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->build()V

    goto :goto_e

    .line 651
    :cond_38
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->setOn(Landroid/content/Context;Z)V

    .line 652
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->host:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Host;

    invoke-interface {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Host;->testOff()V

    goto :goto_e
.end method
