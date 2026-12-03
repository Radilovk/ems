.class final Lcom/isaigu/gymapp/ai/FocusBoard$LockClick;
.super Ljava/lang/Object;
.source "FocusBoard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/ai/FocusBoard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "LockClick"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 660
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 663
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 664
    # getter for: Lcom/isaigu/gymapp/ai/FocusBoard;->locked:Z
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusBoard;->access$700()Z

    move-result v2

    if-nez v2, :cond_c

    move v0, v1

    :cond_c
    # setter for: Lcom/isaigu/gymapp/ai/FocusBoard;->locked:Z
    invoke-static {v0}, Lcom/isaigu/gymapp/ai/FocusBoard;->access$702(Z)Z

    .line 665
    # getter for: Lcom/isaigu/gymapp/ai/FocusBoard;->RATIO:Ljava/util/WeakHashMap;
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusBoard;->access$800()Ljava/util/WeakHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    .line 666
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusBoard;->current()Lcom/isaigu/gymapp/train/model/TrainItem;

    move-result-object v0

    .line 667
    invoke-static {v0}, Lcom/isaigu/gymapp/ai/FocusBoard;->bean(Lcom/isaigu/gymapp/train/model/TrainItem;)Lcom/isaigu/gymapp/bean/ProgramDataBean;

    move-result-object v2

    .line 668
    # getter for: Lcom/isaigu/gymapp/ai/FocusBoard;->locked:Z
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusBoard;->access$700()Z

    move-result v3

    if-eqz v3, :cond_38

    if-eqz v2, :cond_38

    .line 669
    iget v3, v2, Lcom/isaigu/gymapp/bean/ProgramDataBean;->strenth:I

    iget v2, v2, Lcom/isaigu/gymapp/bean/ProgramDataBean;->pauseStrenthPercent:I

    # invokes: Lcom/isaigu/gymapp/ai/FocusBoard;->ratio(Lcom/isaigu/gymapp/train/model/TrainItem;II)F
    invoke-static {v0, v3, v2}, Lcom/isaigu/gymapp/ai/FocusBoard;->access$900(Lcom/isaigu/gymapp/train/model/TrainItem;II)F

    .line 670
    const-string v0, "\u0421\u044a\u043e\u0442\u043d\u043e\u0448\u0435\u043d\u0438\u0435\u0442\u043e \u0435 \u0437\u0430\u043a\u043b\u044e\u0447\u0435\u043d\u043e: 1 \u0438 2 \u0441\u0435 \u0434\u0432\u0438\u0436\u0430\u0442 \u0437\u0430\u0435\u0434\u043d\u043e \u2014 \u0435\u0434\u0438\u043d \u0434\u043e\u043f\u0438\u0440 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b \u043c\u0435\u043d\u0438 \u0438 \u0434\u0432\u0430\u0442\u0430."

    const-string v2, "Ratio locked: 1 and 2 move together \u2014 one tap on a muscle changes both."

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/ai/AiText;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/isaigu/gymapp/ai/FocusBoard;->hint(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/isaigu/gymapp/ai/FocusBoard;->access$600(Ljava/lang/String;)V

    .line 673
    :cond_38
    # getter for: Lcom/isaigu/gymapp/ai/FocusBoard;->locked:Z
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusBoard;->access$700()Z

    move-result v0

    if-eqz v0, :cond_47

    .line 674
    invoke-static {}, Lcom/isaigu/gymapp/wearable/PartPick;->allGreen()V

    .line 675
    # setter for: Lcom/isaigu/gymapp/ai/FocusBoard;->pick:I
    invoke-static {v1}, Lcom/isaigu/gymapp/ai/FocusBoard;->access$1002(I)I

    .line 676
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusBoard;->refresh()V

    .line 679
    :cond_47
    :try_start_47
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "xems_focus"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "lock"

    # getter for: Lcom/isaigu/gymapp/ai/FocusBoard;->locked:Z
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusBoard;->access$700()Z

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 680
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_63
    .catch Ljava/lang/Throwable; {:try_start_47 .. :try_end_63} :catch_6b

    .line 683
    :goto_63
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    # invokes: Lcom/isaigu/gymapp/ai/FocusBoard;->paintLock(Landroid/content/Context;)V
    invoke-static {v0}, Lcom/isaigu/gymapp/ai/FocusBoard;->access$1100(Landroid/content/Context;)V

    .line 684
    return-void

    .line 681
    :catch_6b
    move-exception v0

    goto :goto_63
.end method
