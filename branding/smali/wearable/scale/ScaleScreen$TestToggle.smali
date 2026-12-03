.class final Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$TestToggle;
.super Ljava/lang/Object;
.source "ScaleScreen.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/ScaleScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TestToggle"
.end annotation


# instance fields
.field final v:Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$Page;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$Page;)V
    .registers 2

    .prologue
    .line 2816
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2817
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$TestToggle;->v:Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$Page;

    .line 2818
    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 6

    .prologue
    const/4 v1, 0x1

    .line 2822
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 2823
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$TestToggle;->v:Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->on(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2d

    move v0, v1

    .line 2824
    :goto_f
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$TestToggle;->v:Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->setOn(Landroid/content/Context;Z)V

    .line 2825
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$TestToggle;->v:Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$Page;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$Page;->testShow()V

    .line 2826
    if-eqz v0, :cond_2f

    .line 2827
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$TestToggle;->v:Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$Page;

    const-string v2, "\ud83e\uddea \u0422\u0435\u0441\u0442\u043e\u0432 \u0440\u0435\u0436\u0438\u043c \u2014 \u043e\u0442\u0431\u0435\u043b\u0435\u0436\u0435\u0442\u0435 \u0441\u0438\u0442\u0443\u0430\u0446\u0438\u044f\u0442\u0430 \u0438 \u0441\u0442\u044a\u043f\u0435\u0442\u0435; \u043d\u0438\u0449\u043e \u043d\u0435 \u0432\u043b\u0438\u0437\u0430 \u0432 \u0438\u0441\u0442\u043e\u0440\u0438\u044f\u0442\u0430"

    const-string v3, "\ud83e\uddea Test mode \u2014 mark the situation and step on; nothing enters the history"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$Page;->say(Ljava/lang/String;I)V

    .line 2832
    :goto_2c
    return v1

    .line 2823
    :cond_2d
    const/4 v0, 0x0

    goto :goto_f

    .line 2830
    :cond_2f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$TestToggle;->v:Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleScreen$Page;->testOff()V

    goto :goto_2c
.end method
