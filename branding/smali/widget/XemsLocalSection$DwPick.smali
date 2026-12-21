.class final Lcom/isaigu/gymapp/widget/XemsLocalSection$DwPick;
.super Ljava/lang/Object;
.source "XemsLocalSection.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/widget/XemsLocalSection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DwPick"
.end annotation


# instance fields
.field private final a:Landroid/app/Activity;

.field private final mode:I

.field private final root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;I)V
    .registers 4

    .prologue
    .line 211
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 212
    iput-object p1, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwPick;->a:Landroid/app/Activity;

    .line 213
    iput-object p2, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwPick;->root:Landroid/view/View;

    .line 214
    iput p3, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwPick;->mode:I

    .line 215
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7

    .prologue
    const/4 v1, 0x2

    .line 219
    iget v0, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwPick;->mode:I

    if-ne v0, v1, :cond_d

    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwPick;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->mode(Landroid/content/Context;)I

    move-result v0

    if-ne v0, v1, :cond_1c

    .line 220
    :cond_d
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwPick;->a:Landroid/app/Activity;

    iget v1, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwPick;->mode:I

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsDwMode;->set(Landroid/content/Context;I)V

    .line 221
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwPick;->a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwPick;->root:Landroid/view/View;

    # invokes: Lcom/isaigu/gymapp/widget/XemsLocalSection;->build(Landroid/app/Activity;Landroid/view/View;)V
    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsLocalSection;->access$400(Landroid/app/Activity;Landroid/view/View;)V

    .line 232
    :goto_1b
    return-void

    .line 225
    :cond_1c
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwPick;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u0422\u0430\u0431\u043b\u0435\u0442 \u0441\u0430\u043c\u043e \u0437\u0430 Deep Wave?"

    .line 226
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u0432\u0430\u0440\u044f \u0441\u0435 \u043d\u0430\u043f\u0440\u0430\u0432\u043e Deep Wave, \u0434\u0440\u0443\u0433\u0438\u0442\u0435 \u0440\u0435\u0436\u0438\u043c\u0438 \u0441\u0435 \u0441\u043a\u0440\u0438\u0432\u0430\u0442. \u041a\u043e\u0441\u0442\u044e\u043c\u044a\u0442, \u043a\u043e\u0439\u0442\u043e \u0441\u0432\u044a\u0440\u0436\u0435\u0448, \u0441\u0435 \u0440\u0430\u0437\u0440\u0435\u0448\u0430\u0432\u0430 \u0441\u0430\u043c. \u0426\u0435\u043b\u0438\u044f\u0442 \u0442\u0430\u0431\u043b\u0435\u0442 \u2014 \u0441\u044a\u0441 \u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0435 \u043d\u0430 \u043b\u043e\u0433\u043e\u0442\u043e Deep Wave 5 \u0441\u0435\u043a\u0443\u043d\u0434\u0438."

    .line 227
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0414\u0430"

    new-instance v2, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwOnly;

    iget-object v3, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwPick;->a:Landroid/app/Activity;

    iget-object v4, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwPick;->root:Landroid/view/View;

    invoke-direct {v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwOnly;-><init>(Landroid/app/Activity;Landroid/view/View;)V

    .line 229
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043a\u0430\u0437"

    const/4 v2, 0x0

    .line 230
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 231
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_1b
.end method
