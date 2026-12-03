.class public final Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;
.super Ljava/lang/Object;
.source "ScaleTest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/ScaleTest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Panel"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;

.field final host:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Host;

.field note:Landroid/widget/EditText;

.field public final root:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Host;)V
    .registers 8

    .prologue
    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v4, 0x41200000    # 10.0f

    .line 349
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 350
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    .line 351
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->host:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Host;

    .line 352
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->root:Landroid/widget/LinearLayout;

    .line 353
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->root:Landroid/widget/LinearLayout;

    invoke-static {p1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 354
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->root:Landroid/widget/LinearLayout;

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    const/16 v2, 0x18

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    const/16 v4, 0x99

    .line 355
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {p1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 354
    invoke-static {v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 356
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->build()V

    .line 357
    return-void
.end method

.method static pick(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 360
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 361
    if-gez v0, :cond_8

    :goto_7
    return-object p0

    :cond_8
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_7
.end method


# virtual methods
.method public build()V
    .registers 16

    .prologue
    const/4 v11, -0x1

    const/4 v14, 0x3

    const/4 v8, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 365
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 366
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tags(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v4

    .line 367
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 368
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 369
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\ud83e\uddea \u0422\u0415\u0421\u0422 \u00b7 "

    const-string v7, "\ud83e\uddea TEST \u00b7 "

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->count(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u0437\u0430\u043f\u0438\u0441\u0430"

    const-string v7, " records"

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u00b7 \u043d\u0435 \u0432\u043b\u0438\u0437\u0430\u0442 \u0432 \u0438\u0441\u0442\u043e\u0440\u0438\u044f\u0442\u0430"

    const-string v7, " \u00b7 not in the history"

    .line 370
    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x41600000    # 14.0f

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    .line 369
    invoke-static {v3, v5, v6, v7, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 371
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 372
    const-string v3, "\u0418\u0437\u043f\u0440\u0430\u0442\u0438"

    const-string v5, "Send"

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;

    invoke-direct {v5, p0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;I)V

    invoke-virtual {p0, v3, v8, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->button(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 373
    const-string v3, "\u0418\u0437\u0447\u0438\u0441\u0442\u0438"

    const-string v5, "Clear"

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;

    invoke-direct {v5, p0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;I)V

    invoke-virtual {p0, v3, v14, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->button(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 374
    const-string v3, "\u0418\u0437\u043a\u043b\u044e\u0447\u0438"

    const-string v5, "Off"

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;

    invoke-direct {v5, p0, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;I)V

    invoke-virtual {p0, v3, v14, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->button(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 375
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 377
    const-string v0, "\u041f\u043e\u0437\u0430"

    const-string v3, "Posture"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v3, v8, [Ljava/lang/String;

    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->POSE:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->pick(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v2

    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->POSE:[Ljava/lang/String;

    aget-object v5, v5, v1

    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->pick(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v1

    const-string v5, "pose"

    const-string v6, "pose"

    invoke-virtual {v4, v6, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {p0, v0, v3, v5, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->row(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;I)V

    .line 378
    const-string v0, "\u0422\u043e\u0430\u043b\u0435\u0442\u043d\u0430"

    const-string v3, "Toilet"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/String;

    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->TOILET:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->pick(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v2

    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->TOILET:[Ljava/lang/String;

    aget-object v5, v5, v1

    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->pick(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v1

    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->TOILET:[Ljava/lang/String;

    aget-object v5, v5, v8

    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->pick(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v8

    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->TOILET:[Ljava/lang/String;

    aget-object v5, v5, v14

    .line 379
    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->pick(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v14

    const-string v5, "toilet"

    const-string v6, "toilet"

    invoke-virtual {v4, v6, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 378
    invoke-virtual {p0, v0, v3, v5, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->row(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;I)V

    .line 381
    new-array v5, v1, [Landroid/widget/LinearLayout;

    .line 382
    const-string v0, "\u0414\u0440\u0435\u0445\u0438"

    const-string v3, "Clothes"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->rowHead(Ljava/lang/String;[Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;

    move-result-object v3

    .line 383
    const-string v0, "clothes"

    invoke-virtual {v4, v0, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 384
    aget-object v7, v5, v2

    const-string v0, "\u0431\u0435\u0437 \u0434\u0440\u0435\u0445\u0438"

    const-string v8, "no clothes"

    invoke-static {v0, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v6, :cond_23a

    move v0, v1

    :goto_130
    new-instance v9, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Set;

    const-string v10, "clothes"

    invoke-direct {v9, p0, v10, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Set;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;Ljava/lang/String;I)V

    invoke-virtual {p0, v7, v8, v0, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->chip(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)V

    .line 385
    aget-object v7, v5, v2

    const-string v0, "\u0441 \u0434\u0440\u0435\u0445\u0438"

    const-string v8, "clothes"

    invoke-static {v0, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-ne v6, v1, :cond_23d

    move v0, v1

    :goto_147
    new-instance v9, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Set;

    const-string v10, "clothes"

    invoke-direct {v9, p0, v10, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Set;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;Ljava/lang/String;I)V

    invoke-virtual {p0, v7, v8, v0, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->chip(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)V

    .line 386
    if-ne v6, v1, :cond_1c2

    .line 387
    aget-object v0, v5, v2

    const-string v6, "\u2212"

    new-instance v7, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Kg;

    const-wide v8, -0x4046666666666666L    # -0.1

    invoke-direct {v7, p0, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Kg;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;D)V

    invoke-virtual {p0, v0, v6, v2, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->chip(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)V

    .line 388
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "clothesKg"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_240

    const-string v0, "clothesKg"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    :goto_17d
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " \u043a\u0433"

    const-string v8, " kg"

    .line 389
    invoke-static {v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v7, 0x41700000    # 15.0f

    sget v8, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    .line 388
    invoke-static {v6, v0, v7, v8, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 390
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v0, v6, v2, v7, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 391
    aget-object v6, v5, v2

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 392
    aget-object v0, v5, v2

    const-string v6, "+"

    new-instance v7, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Kg;

    const-wide v8, 0x3fb999999999999aL    # 0.1

    invoke-direct {v7, p0, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Kg;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;D)V

    invoke-virtual {p0, v0, v6, v2, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->chip(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)V

    .line 394
    :cond_1c2
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->root:Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    const/4 v7, 0x6

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v0, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 396
    const-string v0, "\u0412\u043e\u0434\u0430"

    const-string v3, "Water"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->rowHead(Ljava/lang/String;[Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;

    move-result-object v6

    .line 397
    const-string v0, "drinkMl"

    invoke-virtual {v4, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    .line 398
    aget-object v0, v5, v2

    const-string v3, "\u043f\u0440\u0435\u0434\u0438 \u0432\u043e\u0434\u0430"

    const-string v8, "before water"

    invoke-static {v3, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v8, "preWater"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    new-instance v9, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Water;

    invoke-direct {v9, p0, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Water;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;I)V

    invoke-virtual {p0, v0, v3, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->chip(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)V

    .line 399
    const/4 v0, 0x4

    new-array v8, v0, [I

    fill-array-data v8, :array_414

    .line 400
    array-length v9, v8

    move v3, v2

    :goto_200
    if-ge v3, v9, :cond_246

    aget v10, v8, v3

    .line 401
    aget-object v11, v5, v2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u0438\u0437\u043f\u0438\u0445 "

    const-string v13, "drank "

    invoke-static {v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, " \u043c\u043b"

    const-string v13, " ml"

    invoke-static {v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    if-ne v7, v10, :cond_244

    move v0, v1

    :goto_22e
    new-instance v13, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Water;

    invoke-direct {v13, p0, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Water;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;I)V

    invoke-virtual {p0, v11, v12, v0, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->chip(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)V

    .line 400
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_200

    :cond_23a
    move v0, v2

    .line 384
    goto/16 :goto_130

    :cond_23d
    move v0, v2

    .line 385
    goto/16 :goto_147

    .line 388
    :cond_240
    const-string v0, "?"

    goto/16 :goto_17d

    :cond_244
    move v0, v2

    .line 401
    goto :goto_22e

    .line 403
    :cond_246
    aget-object v0, v5, v2

    const-string v3, "\u0436\u0430\u0434\u0435\u043d"

    const-string v8, "thirsty"

    invoke-static {v3, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v8, "thirsty"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    new-instance v9, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Flag;

    const-string v10, "thirsty"

    invoke-direct {v9, p0, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Flag;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;Ljava/lang/String;)V

    invoke-virtual {p0, v0, v3, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->chip(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)V

    .line 404
    if-lez v7, :cond_2b2

    const-string v0, "drinkT"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    const-wide/16 v10, 0x0

    cmp-long v0, v8, v10

    if-lez v0, :cond_2b2

    .line 405
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "  "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    const-string v7, "drinkT"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v10

    sub-long/2addr v8, v10

    long-to-double v8, v8

    const-wide v10, 0x40ed4c0000000000L    # 60000.0

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, " \u043c\u0438\u043d \u043e\u0442 \u043f\u0438\u0435\u043d\u0435\u0442\u043e"

    const-string v8, " min since drinking"

    .line 406
    invoke-static {v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/high16 v7, 0x41500000    # 13.0f

    sget v8, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    .line 405
    invoke-static {v0, v3, v7, v8, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 407
    aget-object v3, v5, v2

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 409
    :cond_2b2
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->root:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    const/4 v7, 0x6

    invoke-static {v3, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 411
    const-string v0, "\u0422\u044f\u043b\u043e"

    const-string v3, "Body"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->rowHead(Ljava/lang/String;[Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;

    move-result-object v6

    .line 412
    aget-object v7, v5, v2

    const-string v0, "emsT"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    const-wide/16 v10, 0x0

    cmp-long v0, v8, v10

    if-lez v0, :cond_407

    .line 413
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0441\u043b\u0435\u0434 EMS "

    const-string v8, "after EMS "

    .line 412
    invoke-static {v3, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    const-string v3, "emsT"

    .line 413
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v10

    sub-long/2addr v8, v10

    long-to-double v8, v8

    const-wide v10, 0x40ed4c0000000000L    # 60000.0

    div-double/2addr v8, v10

    .line 412
    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u043c\u0438\u043d"

    const-string v8, " min"

    .line 413
    invoke-static {v3, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_313
    const-string v3, "emsT"

    .line 414
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    const-wide/16 v10, 0x0

    cmp-long v3, v8, v10

    if-lez v3, :cond_411

    move v3, v1

    :goto_320
    new-instance v8, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Ems;

    invoke-direct {v8, p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Ems;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;)V

    .line 412
    invoke-virtual {p0, v7, v0, v3, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->chip(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)V

    .line 415
    aget-object v0, v5, v2

    const-string v3, "\u0441\u0442\u0443\u0434\u0435\u043d\u0438 \u0440\u044a\u0446\u0435"

    const-string v7, "cold hands"

    invoke-static {v3, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "coldHands"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    new-instance v8, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Flag;

    const-string v9, "coldHands"

    invoke-direct {v8, p0, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Flag;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;Ljava/lang/String;)V

    invoke-virtual {p0, v0, v3, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->chip(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)V

    .line 416
    aget-object v0, v5, v2

    const-string v3, "\u0441\u0442\u0443\u0434\u0435\u043d\u0438 \u043a\u0440\u0430\u043a\u0430"

    const-string v7, "cold feet"

    invoke-static {v3, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "coldFeet"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    new-instance v8, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Flag;

    const-string v9, "coldFeet"

    invoke-direct {v8, p0, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Flag;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;Ljava/lang/String;)V

    invoke-virtual {p0, v0, v3, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->chip(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)V

    .line 417
    aget-object v0, v5, v2

    const-string v3, "\u043d\u0443\u043b\u0438\u0440\u0430\u0439 \u0432\u0441\u0438\u0447\u043a\u043e"

    const-string v5, "reset all"

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;

    invoke-direct {v5, p0, v14}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;I)V

    invoke-virtual {p0, v0, v3, v2, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->chip(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)V

    .line 418
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->root:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    const/4 v5, 0x6

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 420
    new-instance v0, Landroid/widget/EditText;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-direct {v0, v3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->note:Landroid/widget/EditText;

    .line 421
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->note:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 422
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->note:Landroid/widget/EditText;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 423
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->note:Landroid/widget/EditText;

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 424
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->note:Landroid/widget/EditText;

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 425
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->note:Landroid/widget/EditText;

    const-string v1, "\u0431\u0435\u043b\u0435\u0436\u043a\u0430 (\u043f\u043e \u0436\u0435\u043b\u0430\u043d\u0438\u0435) \u2014 \u043d\u0430\u043f\u0440. \u201e\u0441\u043b\u0435\u0434 \u0434\u0443\u0448\u201c"

    const-string v3, "note (optional) \u2014 e.g. \"after a shower\""

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 426
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->note:Landroid/widget/EditText;

    const-string v1, "note"

    const-string v3, ""

    invoke-virtual {v4, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 427
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->note:Landroid/widget/EditText;

    new-instance v1, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Note;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Note;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 428
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->note:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    const/4 v4, 0x4

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 429
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0421\u0435\u0433\u0430 \u0441\u0435 \u0437\u0430\u043f\u0438\u0441\u0432\u0430: "

    const-string v4, "Recording now: "

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->snapshotNow()Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->label(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v3, 0x41500000    # 13.0f

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v1, v3, v4, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 431
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    const/4 v3, 0x4

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 432
    return-void

    .line 413
    :cond_407
    const-string v0, "EMS \u0442\u043e\u043a\u0443-\u0449\u043e \u0441\u0432\u044a\u0440\u0448\u0438"

    const-string v3, "EMS just ended"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_313

    :cond_411
    move v3, v2

    .line 414
    goto/16 :goto_320

    .line 399
    :array_414
    .array-data 4
        0xfa
        0x1f4
        0x2ee
        0x3e8
    .end array-data
.end method

.method button(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .registers 8

    .prologue
    const/4 v2, -0x2

    .line 443
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v0, p1, p2}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 444
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 445
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 447
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 448
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 449
    return-object v0
.end method

.method change(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    .prologue
    .line 477
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tags(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    .line 479
    if-nez p2, :cond_14

    .line 480
    :try_start_8
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_b} :catch_18

    .line 486
    :goto_b
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->saveTags(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 487
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->build()V

    .line 488
    return-void

    .line 482
    :cond_14
    :try_start_14
    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_17} :catch_18

    goto :goto_b

    .line 484
    :catch_18
    move-exception v1

    goto :goto_b
.end method

.method chip(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)V
    .registers 7

    .prologue
    .line 471
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    invoke-static {v0, p2, p3, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v0

    .line 472
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 473
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v1, p1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->addChip(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 474
    return-void
.end method

.method row(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;I)V
    .registers 14

    .prologue
    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 462
    new-array v4, v3, [Landroid/widget/LinearLayout;

    .line 463
    invoke-virtual {p0, p1, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->rowHead(Ljava/lang/String;[Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;

    move-result-object v5

    move v0, v1

    .line 464
    :goto_9
    array-length v2, p2

    if-ge v0, v2, :cond_20

    .line 465
    aget-object v6, v4, v1

    aget-object v7, p2, v0

    if-ne p4, v0, :cond_1e

    move v2, v3

    :goto_13
    new-instance v8, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Set;

    invoke-direct {v8, p0, p3, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Set;-><init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;Ljava/lang/String;I)V

    invoke-virtual {p0, v6, v7, v2, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->chip(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)V

    .line 464
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_1e
    move v2, v1

    .line 465
    goto :goto_13

    .line 467
    :cond_20
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    const/4 v2, 0x6

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 468
    return-void
.end method

.method rowHead(Ljava/lang/String;[Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;
    .registers 9

    .prologue
    const/4 v5, 0x0

    .line 453
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v0, p2}, Lcom/isaigu/gymapp/widget/XemsUi;->chipRow(Landroid/content/Context;[Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;

    move-result-object v0

    .line 454
    aget-object v1, p2, v5

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 455
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    const/high16 v2, 0x41500000    # 13.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v4, 0x1

    invoke-static {v1, p1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 456
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    const/high16 v3, 0x428c0000    # 70.0f

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 457
    aget-object v2, p2, v5

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 458
    return-object v0
.end method

.method snapshotNow()Lorg/json/JSONObject;
    .registers 5

    .prologue
    .line 436
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tags(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->snapshot(Lorg/json/JSONObject;J)Lorg/json/JSONObject;
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_d} :catch_f

    move-result-object v0

    .line 438
    :goto_e
    return-object v0

    .line 437
    :catch_f
    move-exception v0

    .line 438
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    goto :goto_e
.end method
