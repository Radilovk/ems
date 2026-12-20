.class final Lcom/isaigu/gymapp/wearable/ClientSort$Place;
.super Ljava/lang/Object;
.source "ClientSort.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/ClientSort;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Place"
.end annotation


# instance fields
.field private final et:Landroid/widget/EditText;

.field private final owner:Ljava/lang/Object;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 407
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 408
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Place;->et:Landroid/widget/EditText;

    .line 409
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Place;->owner:Ljava/lang/Object;

    .line 410
    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .prologue
    const/4 v1, 0x0

    .line 415
    :try_start_1
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Place;->et:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_c

    .line 473
    :cond_b
    :goto_b
    return-void

    .line 418
    :cond_c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Place;->et:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 419
    const-string v2, "xems_client_sort"

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_b

    .line 422
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Place;->et:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 423
    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->init(Landroid/content/Context;)V

    .line 424
    const-string v2, ""

    const/4 v4, 0x0

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    invoke-static {v3, v2, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v4

    .line 425
    const-string v2, "xems_client_sort"

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 426
    const/4 v2, 0x1

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 427
    new-instance v2, Lcom/isaigu/gymapp/wearable/ClientSort$Open;

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Place;->et:Landroid/widget/EditText;

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Place;->owner:Ljava/lang/Object;

    invoke-direct {v2, v5, v6}, Lcom/isaigu/gymapp/wearable/ClientSort$Open;-><init>(Landroid/widget/EditText;Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 428
    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/ClientSort;->paint(Landroid/widget/TextView;)V

    .line 429
    const/high16 v2, 0x42200000    # 40.0f

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 430
    instance-of v2, v0, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_9a

    .line 431
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 432
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 433
    const/16 v2, 0x10

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 434
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Place;->et:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v4, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 435
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Place;->owner:Ljava/lang/Object;

    if-nez v1, :cond_b

    .line 436
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 437
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 438
    const/16 v2, 0x10

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 439
    invoke-static {v3}, Lcom/isaigu/gymapp/wearable/ClientSort;->guestChip(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v0, v2, v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_90
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_90} :catch_92

    goto/16 :goto_b

    .line 470
    :catch_92
    move-exception v0

    .line 471
    const-string v1, "ClientSort.bar"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_b

    .line 441
    :cond_9a
    :try_start_9a
    instance-of v2, v0, Landroid/widget/RelativeLayout;

    if-eqz v2, :cond_b

    .line 443
    const-string v2, "xems_refresh"

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    .line 444
    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v3, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    if-eqz v2, :cond_13f

    const/high16 v2, 0x42480000    # 50.0f

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    :goto_b2
    add-int/2addr v2, v6

    .line 445
    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v4, v6, v7}, Landroid/widget/TextView;->measure(II)V

    .line 446
    invoke-virtual {v4}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v6

    const/high16 v7, 0x42800000    # 64.0f

    invoke-static {v3, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/high16 v7, 0x41c00000    # 24.0f

    invoke-static {v3, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    add-int/2addr v6, v7

    .line 447
    new-instance v7, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v7, v6, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 448
    const/16 v8, 0xb

    invoke-virtual {v7, v8}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 449
    const/16 v8, 0xf

    invoke-virtual {v7, v8}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 450
    iput v2, v7, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 451
    invoke-virtual {v0, v4, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 453
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Place;->owner:Ljava/lang/Object;

    if-nez v4, :cond_119

    .line 455
    invoke-static {v3}, Lcom/isaigu/gymapp/wearable/ClientSort;->guestChip(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v4

    .line 456
    const/4 v1, 0x0

    const/4 v7, 0x0

    invoke-virtual {v4, v1, v7}, Landroid/widget/TextView;->measure(II)V

    .line 457
    invoke-virtual {v4}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v1

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v3, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    add-int/2addr v1, v7

    .line 458
    new-instance v7, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v4}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v8

    invoke-direct {v7, v8, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 459
    const/16 v5, 0xb

    invoke-virtual {v7, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 460
    const/16 v5, 0xf

    invoke-virtual {v7, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 461
    add-int/2addr v2, v6

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    add-int/2addr v2, v5

    iput v2, v7, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 462
    invoke-virtual {v0, v4, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 464
    :cond_119
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Place;->et:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_b

    .line 465
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Place;->et:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 466
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v2, v6

    add-int/2addr v1, v2

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr v1, v2

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 467
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Place;->et:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_13d
    .catch Ljava/lang/Throwable; {:try_start_9a .. :try_end_13d} :catch_92

    goto/16 :goto_b

    :cond_13f
    move v2, v1

    .line 444
    goto/16 :goto_b2
.end method
