.class final Lcom/isaigu/gymapp/widget/XemsNav$DwModeChanged;
.super Ljava/lang/Object;
.source "XemsNav.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/widget/XemsNav;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DwModeChanged"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 206
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 210
    :try_start_0
    # getter for: Lcom/isaigu/gymapp/widget/XemsNav;->menu:Lcom/isaigu/gymapp/widget/XemsNav$MenuLayer;
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->access$000()Lcom/isaigu/gymapp/widget/XemsNav$MenuLayer;

    move-result-object v0

    if-eqz v0, :cond_17

    # getter for: Lcom/isaigu/gymapp/widget/XemsNav;->menu:Lcom/isaigu/gymapp/widget/XemsNav$MenuLayer;
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->access$000()Lcom/isaigu/gymapp/widget/XemsNav$MenuLayer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/widget/XemsNav$MenuLayer;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 211
    # getter for: Lcom/isaigu/gymapp/widget/XemsNav;->menu:Lcom/isaigu/gymapp/widget/XemsNav$MenuLayer;
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->access$000()Lcom/isaigu/gymapp/widget/XemsNav$MenuLayer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/widget/XemsNav$MenuLayer;->dismiss()V

    .line 213
    :cond_17
    # getter for: Lcom/isaigu/gymapp/widget/XemsNav;->barView:Landroid/widget/LinearLayout;
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->access$100()Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_27

    .line 214
    # getter for: Lcom/isaigu/gymapp/widget/XemsNav;->barView:Landroid/widget/LinearLayout;
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->access$100()Landroid/widget/LinearLayout;

    move-result-object v0

    # invokes: Lcom/isaigu/gymapp/widget/XemsNav;->fillBar(Landroid/widget/LinearLayout;)V
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsNav;->access$200(Landroid/widget/LinearLayout;)V

    .line 215
    # invokes: Lcom/isaigu/gymapp/widget/XemsNav;->refreshTiles()V
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->access$300()V

    .line 217
    :cond_27
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->dwOnly()Z

    move-result v0

    if-eqz v0, :cond_4c

    # getter for: Lcom/isaigu/gymapp/widget/XemsNav;->mainRoot:Landroid/view/View;
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->access$400()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_4c

    # getter for: Lcom/isaigu/gymapp/widget/XemsNav;->mainRoot:Landroid/view/View;
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->access$400()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_4c

    .line 218
    # getter for: Lcom/isaigu/gymapp/widget/XemsNav;->mainRoot:Landroid/view/View;
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->access$400()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->open(Landroid/app/Activity;)V
    :try_end_4c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_4c} :catch_4d

    .line 223
    :cond_4c
    :goto_4c
    return-void

    .line 220
    :catch_4d
    move-exception v0

    .line 221
    const-string v1, "XemsNav.dwMode"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4c
.end method
