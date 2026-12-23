.class final Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;
.super Ljava/lang/Object;
.source "DayScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/DayScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Sheet"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;

.field out:Lcom/isaigu/gymapp/wearable/DayCore$Out;

.field final pick:[Z

.field final s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

.field to:[I

.field final u:Lcom/isaigu/gymapp/bean/TrainUser;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/isaigu/gymapp/bean/TrainUser;Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V
    .registers 5

    .prologue
    .line 272
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 268
    const/4 v0, 0x4

    new-array v0, v0, [Z

    fill-array-data v0, :array_12

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->pick:[Z

    .line 273
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    .line 274
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->u:Lcom/isaigu/gymapp/bean/TrainUser;

    .line 275
    iput-object p3, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 276
    return-void

    .line 268
    :array_12
    .array-data 1
        0x1t
        0x1t
        0x1t
        0x1t
    .end array-data
.end method

.method private done(III)Landroid/view/View;
    .registers 11

    .prologue
    const/4 v6, 0x1

    const/high16 v3, 0x40c00000    # 6.0f

    const/4 v5, 0x0

    .line 444
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 445
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 446
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v5, v1, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 447
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {p1, p2, p3}, Lcom/isaigu/gymapp/wearable/DayScreen;->title(III)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41700000    # 15.0f

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v1, v2, v3, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 449
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const-string v2, "\u2713"

    const/high16 v3, 0x41900000    # 18.0f

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    invoke-static {v1, v2, v3, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 450
    return-object v0
.end method

.method private empty()Landroid/view/View;
    .registers 10

    .prologue
    const/16 v8, 0x11

    const/4 v7, 0x1

    const/high16 v6, 0x42800000    # 64.0f

    const/high16 v3, 0x41c00000    # 24.0f

    const/4 v5, 0x0

    .line 312
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 313
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 314
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v5, v1, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 315
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 316
    new-instance v2, Lcom/isaigu/gymapp/widget/XemsIcon;

    const/16 v3, 0x18

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    invoke-direct {v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsIcon;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 317
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v3, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 318
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const-string v2, "\u041d\u044f\u043c\u0430 \u044f\u0441\u043d\u0438 \u0434\u0430\u043d\u043d\u0438 \u043e\u0442 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0442\u0435 24 \u0447\u0430\u0441\u0430"

    const-string v3, "Nothing clear from the last 24 hours"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41980000    # 19.0f

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v1, v2, v3, v4, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 320
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 321
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 322
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const-string v2, "\u041a\u043b\u0438\u0435\u043d\u0442\u044a\u0442 \u0433\u0438 \u0432\u043a\u043b\u044e\u0447\u0432\u0430 \u0432 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435\u0442\u043e XB-Studio: \u041f\u0440\u043e\u0444\u0438\u043b \u2192 \u0410\u043a\u0442\u0438\u0432\u043d\u043e\u0441\u0442 \u0437\u0430 \u0442\u0440\u0435\u043d\u044c\u043e\u0440\u0430."

    const-string v3, "The client turns them on in the XB-Studio app: Profile \u2192 Activity for the trainer."

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41700000    # 15.0f

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v1, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 324
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 325
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/4 v3, 0x6

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 326
    return-object v0
.end method

.method private head()Landroid/view/View;
    .registers 10

    .prologue
    const/4 v8, 0x0

    .line 330
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 331
    const/16 v0, 0x10

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 332
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->out:Lcom/isaigu/gymapp/wearable/DayCore$Out;

    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->overall:I

    .line 333
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 334
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/DayScreen;->overall(I)Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x41c00000    # 24.0f

    if-lez v2, :cond_5e

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/DayScreen;->tint(I)I

    move-result v0

    :goto_24
    const/4 v7, 0x1

    invoke-static {v4, v5, v6, v0, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 335
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/DayScreen;->advice(I)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41700000    # 15.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v0, v4, v5, v6, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/4 v5, 0x2

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 336
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v0, v8, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 337
    if-lez v2, :cond_5d

    .line 338
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/16 v3, 0x14

    const/4 v4, 0x7

    invoke-static {v0, v2, v3, v4}, Lcom/isaigu/gymapp/wearable/DayScreen;->dots(Landroid/content/Context;III)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 340
    :cond_5d
    return-object v1

    .line 334
    :cond_5e
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    goto :goto_24
.end method

.method private impulse()Landroid/view/View;
    .registers 16

    .prologue
    const/high16 v6, 0x41900000    # 18.0f

    const/4 v14, 0x2

    const/4 v13, 0x4

    const/4 v1, 0x1

    const/4 v4, 0x0

    .line 377
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->surface(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 378
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 379
    invoke-virtual {v2, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 380
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const-string v3, "\u0418\u043c\u043f\u0443\u043b\u0441\u0438\u0442\u0435 \u0434\u043d\u0435\u0441"

    const-string v5, "The impulse today"

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v3, v6, v5, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 381
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->u:Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/DayScreen;->row(Lcom/isaigu/gymapp/bean/TrainUser;)Lcom/isaigu/gymapp/train/model/TrainItem;

    move-result-object v5

    .line 382
    if-nez v5, :cond_84

    .line 383
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->out:Lcom/isaigu/gymapp/wearable/DayCore$Out;

    const/16 v3, 0x55

    const/16 v5, 0x12c

    invoke-static {v0, v13, v3, v5, v13}, Lcom/isaigu/gymapp/wearable/DayCore;->adapt(Lcom/isaigu/gymapp/wearable/DayCore$Out;IIII)[I

    move-result-object v0

    aget v0, v0, v4

    if-eq v0, v13, :cond_79

    .line 384
    :goto_3e
    if-eqz v1, :cond_7b

    const-string v0, "\u0429\u043e\u043c \u043a\u043b\u0438\u0435\u043d\u0442\u044a\u0442 \u0435 \u043d\u0430 \u043a\u043e\u0441\u0442\u044e\u043c, \u0442\u0443\u043a \u0438\u0437\u0431\u0438\u0440\u0430\u0448 \u043a\u0430\u043a\u0432\u043e \u0434\u0430 \u0441\u0435 \u043e\u0431\u043b\u0435\u043a\u0447\u0438."

    const-string v3, "Once the client is on a suit, choose here what to ease."

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_48
    invoke-direct {p0, v2, v0}, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->say(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 387
    if-eqz v1, :cond_77

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->u:Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/QuickStart;->slotFor(Lcom/isaigu/gymapp/bean/TrainUser;)I

    move-result v0

    if-ltz v0, :cond_77

    .line 388
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const-string v1, "\u0421\u043b\u043e\u0436\u0438 \u043d\u0430 \u043a\u043e\u0441\u0442\u044e\u043c"

    const-string v3, "Put on a suit"

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 389
    new-instance v1, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v3, v14}, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;-><init>(Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;Lcom/isaigu/gymapp/train/model/TrainItem;I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 390
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/16 v3, 0xe

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_77
    move-object v0, v2

    .line 436
    :goto_78
    return-object v0

    :cond_79
    move v1, v4

    .line 383
    goto :goto_3e

    .line 386
    :cond_7b
    const-string v0, "\u041d\u044f\u043c\u0430 \u043a\u0430\u043a\u0432\u043e \u0434\u0430 \u0441\u0435 \u043f\u0440\u043e\u043c\u0435\u043d\u044f \u2014 \u0442\u0440\u0435\u043d\u0438\u0440\u0430\u0439 \u043f\u043e \u043f\u043b\u0430\u043d."

    const-string v3, "Nothing to change \u2014 train as planned."

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_48

    .line 394
    :cond_84
    invoke-static {}, Lcom/isaigu/gymapp/ai/OutputOwner;->holder()Ljava/lang/String;

    move-result-object v0

    .line 395
    if-eqz v0, :cond_9f

    const-string v3, "music"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9f

    .line 396
    const-string v0, "\u0421\u0435\u0433\u0430 \u0438\u043c\u043f\u0443\u043b\u0441\u0438\u0442\u0435 \u0433\u0438 \u0432\u043e\u0434\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430. \u041e\u0442\u0442\u0443\u043a \u0441\u0435 \u043f\u0440\u043e\u043c\u0435\u043d\u044f\u0442 \u043f\u0440\u0438 \u0440\u044a\u0447\u043d\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430."

    const-string v1, "The program drives the impulse now. It can be changed here in a manual training."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v2, v0}, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->say(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    move-object v0, v2

    .line 398
    goto :goto_78

    .line 400
    :cond_9f
    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/DayAdapt;->base(Lcom/isaigu/gymapp/train/model/TrainItem;)[I

    move-result-object v6

    .line 401
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->out:Lcom/isaigu/gymapp/wearable/DayCore$Out;

    aget v3, v6, v4

    aget v7, v6, v1

    aget v8, v6, v14

    const/4 v9, 0x3

    aget v9, v6, v9

    invoke-static {v0, v3, v7, v8, v9}, Lcom/isaigu/gymapp/wearable/DayCore;->adapt(Lcom/isaigu/gymapp/wearable/DayCore$Out;IIII)[I

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->to:[I

    .line 403
    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/DayAdapt;->any(Lcom/isaigu/gymapp/train/model/TrainItem;)Z

    move-result v7

    .line 404
    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/DayAdapt;->rec(Lcom/isaigu/gymapp/train/model/TrainItem;)Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;

    move-result-object v8

    move v3, v4

    move v0, v4

    .line 405
    :goto_be
    if-ge v3, v13, :cond_129

    .line 406
    invoke-static {v5, v3}, Lcom/isaigu/gymapp/wearable/DayAdapt;->eased(Lcom/isaigu/gymapp/train/model/TrainItem;I)Z

    move-result v9

    if-eqz v9, :cond_e0

    .line 407
    iget-object v9, v8, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->base:[I

    aget v9, v9, v3

    iget-object v10, v8, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->written:[I

    aget v10, v10, v3

    invoke-direct {p0, v3, v9, v10}, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->done(III)Landroid/view/View;

    move-result-object v9

    iget-object v10, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/16 v11, 0x8

    invoke-static {v10, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v2, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 405
    :goto_dd
    add-int/lit8 v3, v3, 0x1

    goto :goto_be

    .line 408
    :cond_e0
    iget-object v9, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->to:[I

    aget v9, v9, v3

    aget v10, v6, v3

    if-eq v9, v10, :cond_122

    if-eqz v8, :cond_f8

    iget-object v9, v8, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->on:[Z

    aget-boolean v9, v9, v3

    if-eqz v9, :cond_f8

    aget v9, v6, v3

    iget-object v10, v8, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->base:[I

    aget v10, v10, v3

    if-ne v9, v10, :cond_122

    .line 410
    :cond_f8
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    aget v9, v6, v3

    iget-object v10, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->to:[I

    aget v10, v10, v3

    invoke-static {v3, v9, v10}, Lcom/isaigu/gymapp/wearable/DayScreen;->title(III)Ljava/lang/String;

    move-result-object v9

    invoke-static {v3}, Lcom/isaigu/gymapp/wearable/DayScreen;->why(I)Ljava/lang/String;

    move-result-object v10

    iget-object v11, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->pick:[Z

    aget-boolean v11, v11, v3

    new-instance v12, Lcom/isaigu/gymapp/wearable/DayScreen$Pick;

    invoke-direct {v12, p0, v3}, Lcom/isaigu/gymapp/wearable/DayScreen$Pick;-><init>(Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;I)V

    invoke-static {v0, v9, v10, v11, v12}, Lcom/isaigu/gymapp/widget/XemsUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLcom/isaigu/gymapp/widget/XemsUi$OnToggle;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v9, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/16 v10, 0x8

    .line 411
    invoke-static {v9, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    .line 410
    invoke-virtual {v2, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v0, v1

    goto :goto_dd

    .line 413
    :cond_122
    iget-object v9, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->to:[I

    aget v10, v6, v3

    aput v10, v9, v3

    goto :goto_dd

    .line 416
    :cond_129
    if-nez v0, :cond_14a

    if-nez v7, :cond_14a

    .line 417
    aget v0, v6, v1

    const/16 v1, 0x14

    if-ge v0, v1, :cond_141

    const-string v0, "\u0418\u043c\u043f\u0443\u043b\u0441\u044a\u0442 \u0438 \u0431\u0435\u0437 \u0442\u043e\u0432\u0430 \u0435 \u043b\u0435\u043a \u2014 \u043d\u044f\u043c\u0430 \u043a\u0430\u043a\u0432\u043e \u0434\u0430 \u0441\u0435 \u043f\u0440\u043e\u043c\u0435\u043d\u044f."

    const-string v1, "The impulse is light already \u2014 nothing to change."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_13b
    invoke-direct {p0, v2, v0}, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->say(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    move-object v0, v2

    .line 420
    goto/16 :goto_78

    .line 419
    :cond_141
    const-string v0, "\u041d\u044f\u043c\u0430 \u043a\u0430\u043a\u0432\u043e \u0434\u0430 \u0441\u0435 \u043f\u0440\u043e\u043c\u0435\u043d\u044f \u2014 \u0442\u0440\u0435\u043d\u0438\u0440\u0430\u0439 \u043f\u043e \u043f\u043b\u0430\u043d."

    const-string v1, "Nothing to change \u2014 train as planned."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_13b

    .line 422
    :cond_14a
    if-eqz v0, :cond_16d

    .line 423
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const-string v3, "\u0410\u0434\u0430\u043f\u0442\u0438\u0440\u0430\u0439 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430\u0442\u0430"

    const-string v6, "Adapt the training"

    invoke-static {v3, v6}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 424
    new-instance v3, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;

    invoke-direct {v3, p0, v5, v4}, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;-><init>(Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;Lcom/isaigu/gymapp/train/model/TrainItem;I)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 425
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/16 v6, 0xe

    invoke-static {v3, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 427
    :cond_16d
    if-eqz v7, :cond_190

    .line 428
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const-string v3, "\u0412\u044a\u0440\u043d\u0438 \u043a\u0430\u043a\u0442\u043e \u0431\u0435\u0448\u0435"

    const-string v6, "Put it back"

    invoke-static {v3, v6}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v14}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 429
    new-instance v3, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;

    invoke-direct {v3, p0, v5, v1}, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;-><init>(Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;Lcom/isaigu/gymapp/train/model/TrainItem;I)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 430
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/16 v3, 0xa

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 432
    :cond_190
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const-string v1, "\u0421\u0438\u043b\u0430\u0442\u0430 \u043e\u0441\u0442\u0430\u0432\u0430 \u0442\u0432\u043e\u044f. \u0412\u0430\u0436\u0438 \u0441\u0430\u043c\u043e \u0437\u0430 \u0434\u043d\u0435\u0441."

    const-string v3, "The strength stays yours. For today only."

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v3, 0x41500000    # 13.0f

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v0, v1, v3, v5, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 434
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 435
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/16 v3, 0xa

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v2

    .line 436
    goto/16 :goto_78
.end method

.method private line(Lcom/isaigu/gymapp/wearable/DayCore$Line;)Landroid/view/View;
    .registers 14

    .prologue
    const/4 v11, 0x1

    const/high16 v10, 0x41600000    # 14.0f

    const v9, 0x800005

    const/4 v8, -0x2

    const/4 v7, 0x0

    .line 344
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 345
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 346
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v7, v1, v7, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 347
    iget v1, p1, Lcom/isaigu/gymapp/wearable/DayCore$Line;->level:I

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tint(I)I

    move-result v1

    .line 348
    new-instance v2, Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 349
    new-instance v3, Lcom/isaigu/gymapp/widget/XemsIcon;

    iget v4, p1, Lcom/isaigu/gymapp/wearable/DayCore$Line;->kind:I

    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/DayScreen;->icon(I)I

    move-result v4

    invoke-direct {v3, v4, v1}, Lcom/isaigu/gymapp/widget/XemsIcon;-><init>(II)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 350
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/high16 v5, 0x41d00000    # 26.0f

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/high16 v6, 0x41d00000    # 26.0f

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 351
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 352
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v3, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v3, v7, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 353
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    iget v4, p1, Lcom/isaigu/gymapp/wearable/DayCore$Line;->kind:I

    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/DayScreen;->name(I)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41880000    # 17.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v3, v4, v5, v6, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 354
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/DayScreen;->value(Lcom/isaigu/gymapp/wearable/DayCore$Line;)Ljava/lang/String;

    move-result-object v4

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v3, v4, v10, v5, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v4, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 355
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v7, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 356
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 357
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 358
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 360
    iput v9, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 361
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    iget v5, p1, Lcom/isaigu/gymapp/wearable/DayCore$Line;->level:I

    const/16 v6, 0xe

    const/4 v7, 0x5

    invoke-static {v4, v5, v6, v7}, Lcom/isaigu/gymapp/wearable/DayScreen;->dots(Landroid/content/Context;III)Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 362
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/DayScreen;->word(Lcom/isaigu/gymapp/wearable/DayCore$Line;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v10, v1, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 363
    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 364
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 366
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 367
    iput v9, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 368
    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 369
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 370
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p1, Lcom/isaigu/gymapp/wearable/DayCore$Line;->kind:I

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/DayScreen;->name(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/DayScreen;->value(Lcom/isaigu/gymapp/wearable/DayCore$Line;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/DayScreen;->word(Lcom/isaigu/gymapp/wearable/DayCore$Line;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/isaigu/gymapp/wearable/DayCore$Line;->level:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/5"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 371
    return-object v0
.end method

.method private say(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 7

    .prologue
    .line 440
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/high16 v1, 0x41700000    # 15.0f

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v3, 0x0

    invoke-static {v0, p2, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    const/16 v2, 0x8

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 441
    return-void
.end method


# virtual methods
.method build()Landroid/view/View;
    .registers 9

    .prologue
    const/4 v2, 0x0

    .line 289
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->u:Lcom/isaigu/gymapp/bean/TrainUser;

    iget-object v1, v1, Lcom/isaigu/gymapp/bean/TrainUser;->email:Ljava/lang/String;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->u:Lcom/isaigu/gymapp/bean/TrainUser;

    iget-object v3, v3, Lcom/isaigu/gymapp/bean/TrainUser;->phone:Ljava/lang/String;

    invoke-static {v0, v1, v3}, Lcom/isaigu/gymapp/widget/XemsPhoneActivity;->last(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 290
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->u:Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-static {v1, v3, v0}, Lcom/isaigu/gymapp/wearable/DayScreen;->input(Landroid/content/Context;Lcom/isaigu/gymapp/bean/TrainUser;Lorg/json/JSONObject;)Lcom/isaigu/gymapp/wearable/DayCore$In;

    move-result-object v0

    .line 291
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/DayCore;->read(Lcom/isaigu/gymapp/wearable/DayCore$In;)Lcom/isaigu/gymapp/wearable/DayCore$Out;

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->out:Lcom/isaigu/gymapp/wearable/DayCore$Out;

    .line 292
    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->at:J

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-lez v1, :cond_55

    .line 293
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v1, v1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->subtitle:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->u:Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/ClientRow;->twoNames(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u00b7 \u043e\u0442 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0432 "

    const-string v5, " \u00b7 from the phone at "

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/DayCore$In;->at:J

    .line 294
    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/ClientRow;->hm(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 293
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 296
    :cond_55
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->out:Lcom/isaigu/gymapp/wearable/DayCore$Out;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_64

    .line 297
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->empty()Landroid/view/View;

    move-result-object v0

    .line 308
    :goto_63
    return-object v0

    .line 299
    :cond_64
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 300
    const/16 v0, 0x30

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 301
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 302
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->head()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v1, v2

    .line 303
    :goto_7d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->out:Lcom/isaigu/gymapp/wearable/DayCore$Out;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_a8

    .line 304
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->out:Lcom/isaigu/gymapp/wearable/DayCore$Out;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/DayCore$Line;

    invoke-direct {p0, v0}, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->line(Lcom/isaigu/gymapp/wearable/DayCore$Line;)Landroid/view/View;

    move-result-object v5

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    if-nez v1, :cond_a6

    const/16 v0, 0xc

    :goto_9b
    invoke-static {v6, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v4, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 303
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_7d

    :cond_a6
    move v0, v2

    .line 304
    goto :goto_9b

    .line 306
    :cond_a8
    const v0, 0x3faccccd    # 1.35f

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v0, v2, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 307
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->impulse()Landroid/view/View;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/16 v2, 0x14

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    invoke-static {v1, v2, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v3

    .line 308
    goto :goto_63
.end method

.method rebuild()V
    .registers 4

    .prologue
    .line 280
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 281
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->build()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 282
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    const v2, 0x3f70a3d7    # 0.94f

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->fitHeight(Landroid/app/Activity;Lcom/isaigu/gymapp/widget/XemsUi$Shell;F)V
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1c} :catch_1d

    .line 286
    :goto_1c
    return-void

    .line 283
    :catch_1d
    move-exception v0

    .line 284
    const-string v1, "DayScreen.rebuild"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1c
.end method
