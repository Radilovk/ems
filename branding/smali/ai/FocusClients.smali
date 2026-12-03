.class public final Lcom/isaigu/gymapp/ai/FocusClients;
.super Ljava/lang/Object;
.source "FocusClients.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/ai/FocusClients$Outside;,
        Lcom/isaigu/gymapp/ai/FocusClients$Typed;,
        Lcom/isaigu/gymapp/ai/FocusClients$SortPick;,
        Lcom/isaigu/gymapp/ai/FocusClients$Pick;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "xems_focus_clients"

.field private static all:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/ClientSort$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private static item:Lcom/isaigu/gymapp/train/model/TrainItem;

.field private static layer:Landroid/widget/FrameLayout;

.field private static list:Landroid/widget/LinearLayout;

.field private static query:Landroid/widget/EditText;

.field private static sorts:Landroid/widget/LinearLayout;


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    .prologue
    .line 39
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->fill()V

    return-void
.end method

.method static synthetic access$100()V
    .registers 0

    .prologue
    .line 39
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->paintSorts()V

    return-void
.end method

.method static synthetic access$200()V
    .registers 0

    .prologue
    .line 39
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->load()V

    return-void
.end method

.method static synthetic access$300()Lcom/isaigu/gymapp/train/model/TrainItem;
    .registers 1

    .prologue
    .line 39
    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->item:Lcom/isaigu/gymapp/train/model/TrainItem;

    return-object v0
.end method

.method static activity(Landroid/content/Context;)Landroid/app/Activity;
    .registers 3

    .prologue
    .line 52
    move-object v0, p0

    :goto_1
    instance-of v1, v0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_13

    .line 53
    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_c

    .line 54
    check-cast v0, Landroid/app/Activity;

    .line 58
    :goto_b
    return-object v0

    .line 56
    :cond_c
    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_1

    .line 58
    :cond_13
    const/4 v0, 0x0

    goto :goto_b
.end method

.method static close()V
    .registers 3

    .prologue
    const/4 v2, 0x0

    .line 67
    :try_start_1
    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->layer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1c

    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1c

    .line 68
    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v1, Lcom/isaigu/gymapp/ai/FocusClients;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1c} :catch_27

    .line 72
    :cond_1c
    :goto_1c
    sput-object v2, Lcom/isaigu/gymapp/ai/FocusClients;->layer:Landroid/widget/FrameLayout;

    .line 73
    sput-object v2, Lcom/isaigu/gymapp/ai/FocusClients;->list:Landroid/widget/LinearLayout;

    .line 74
    sput-object v2, Lcom/isaigu/gymapp/ai/FocusClients;->sorts:Landroid/widget/LinearLayout;

    .line 75
    sput-object v2, Lcom/isaigu/gymapp/ai/FocusClients;->query:Landroid/widget/EditText;

    .line 76
    sput-object v2, Lcom/isaigu/gymapp/ai/FocusClients;->all:Ljava/util/List;

    .line 77
    return-void

    .line 70
    :catch_27
    move-exception v0

    goto :goto_1c
.end method

.method private static fill()V
    .registers 14

    .prologue
    .line 219
    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->list:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_8

    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->all:Ljava/util/List;

    if-nez v0, :cond_9

    .line 252
    :cond_8
    :goto_8
    return-void

    .line 222
    :cond_9
    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    .line 223
    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 224
    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->query:Landroid/widget/EditText;

    if-eqz v0, :cond_59

    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->query:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .line 225
    :goto_27
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->ownId()J

    move-result-wide v8

    .line 226
    const/4 v4, -0x1

    .line 227
    const/4 v3, 0x0

    .line 228
    const/4 v0, 0x0

    move v2, v0

    :goto_2f
    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->all:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_d8

    .line 229
    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->all:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;

    .line 230
    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->user:Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/ClientSort;->nameOf(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v7

    .line 231
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_5d

    iget-boolean v5, v0, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->demo:Z

    if-nez v5, :cond_5d

    invoke-static {v7, v1}, Lcom/isaigu/gymapp/widget/XemsSearch;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5d

    .line 228
    :goto_55
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2f

    .line 224
    :cond_59
    const-string v0, ""

    move-object v1, v0

    goto :goto_27

    .line 234
    :cond_5d
    iget v5, v0, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->group:I

    if-eq v5, v4, :cond_9e

    iget v4, v0, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->group:I

    if-lez v4, :cond_9e

    .line 235
    iget v4, v0, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->group:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_bb

    const-string v4, "\u0414\u041d\u0415\u0421 \u041f\u041e \u0417\u0410\u041f\u0418\u0421\u0412\u0410\u041d\u0415"

    const-string v5, "TODAY\'S BOOKINGS"

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/ai/AiText;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 238
    :goto_72
    const/high16 v5, 0x41380000    # 11.5f

    sget v10, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v11, 0x1

    invoke-static {v6, v4, v5, v10, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 239
    const v4, 0x3da3d70a    # 0.08f

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 240
    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v6, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v10

    if-nez v3, :cond_d3

    const/high16 v4, 0x40000000    # 2.0f

    :goto_8b
    invoke-static {v6, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v11, 0x0

    const/high16 v12, 0x40800000    # 4.0f

    invoke-static {v6, v12}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v5, v10, v4, v11, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 241
    sget-object v4, Lcom/isaigu/gymapp/ai/FocusClients;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 243
    :cond_9e
    iget v5, v0, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->group:I

    .line 244
    sget-object v10, Lcom/isaigu/gymapp/ai/FocusClients;->list:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->user:Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v12, v4, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    cmp-long v4, v12, v8

    if-nez v4, :cond_d6

    const/4 v4, 0x1

    :goto_ab
    invoke-static {v6, v0, v7, v4}, Lcom/isaigu/gymapp/ai/FocusClients;->row(Landroid/content/Context;Lcom/isaigu/gymapp/wearable/ClientSort$Entry;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v0

    const/4 v4, 0x2

    invoke-static {v6, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v10, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    add-int/lit8 v3, v3, 0x1

    move v4, v5

    goto :goto_55

    .line 236
    :cond_bb
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_ca

    const-string v4, "\u041d\u0410\u041c\u0415\u0420\u0415\u041d\u0418"

    const-string v5, "FOUND"

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/ai/AiText;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_72

    .line 237
    :cond_ca
    const-string v4, "\u0412\u0421\u0418\u0427\u041a\u0418 \u041a\u041b\u0418\u0415\u041d\u0422\u0418"

    const-string v5, "ALL CLIENTS"

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/ai/AiText;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_72

    .line 240
    :cond_d3
    const/high16 v4, 0x41400000    # 12.0f

    goto :goto_8b

    .line 244
    :cond_d6
    const/4 v4, 0x0

    goto :goto_ab

    .line 247
    :cond_d8
    if-eqz v3, :cond_f8

    const/4 v0, 0x1

    if-ne v3, v0, :cond_8

    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->all:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_8

    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->all:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->demo:Z

    if-eqz v0, :cond_8

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_8

    .line 248
    :cond_f8
    const-string v0, "\u041d\u044f\u043c\u0430 \u0442\u0430\u043a\u044a\u0432 \u043a\u043b\u0438\u0435\u043d\u0442"

    const-string v1, "No such client"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/ai/AiText;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41600000    # 14.0f

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v3, 0x0

    invoke-static {v6, v0, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 249
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v6, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v6, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 250
    sget-object v1, Lcom/isaigu/gymapp/ai/FocusClients;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_8
.end method

.method private static hm(J)Ljava/lang/String;
    .registers 6

    .prologue
    .line 311
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static isOpen()Z
    .registers 1

    .prologue
    .line 62
    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->layer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_e

    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method private static load()V
    .registers 4

    .prologue
    .line 187
    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 188
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->ownId()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/ClientSort;->board(Landroid/content/Context;J)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->all:Ljava/util/List;

    .line 189
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->fill()V

    .line 190
    return-void
.end method

.method static open(Landroid/view/View;Lcom/isaigu/gymapp/train/model/TrainItem;)V
    .registers 13

    .prologue
    .line 81
    :try_start_0
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 82
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->close()V

    .line 179
    :cond_9
    :goto_9
    return-void

    .line 85
    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/ai/FocusClients;->activity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v1

    .line 86
    if-eqz v1, :cond_287

    const v0, 0x1020002

    invoke-virtual {v1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 87
    :goto_1d
    if-eqz v0, :cond_9

    if-eqz p1, :cond_9

    iget-object v2, p1, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    if-eqz v2, :cond_9

    .line 90
    sput-object p1, Lcom/isaigu/gymapp/ai/FocusClients;->item:Lcom/isaigu/gymapp/train/model/TrainItem;

    .line 92
    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->init(Landroid/content/Context;)V

    .line 93
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/isaigu/gymapp/ai/FocusClients;->layer:Landroid/widget/FrameLayout;

    .line 94
    sget-object v2, Lcom/isaigu/gymapp/ai/FocusClients;->layer:Landroid/widget/FrameLayout;

    const-string v3, "xems_focus_clients"

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 95
    sget-object v2, Lcom/isaigu/gymapp/ai/FocusClients;->layer:Landroid/widget/FrameLayout;

    const/high16 v3, 0x33000000

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 96
    sget-object v2, Lcom/isaigu/gymapp/ai/FocusClients;->layer:Landroid/widget/FrameLayout;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 97
    sget-object v2, Lcom/isaigu/gymapp/ai/FocusClients;->layer:Landroid/widget/FrameLayout;

    new-instance v3, Lcom/isaigu/gymapp/ai/FocusClients$Outside;

    invoke-direct {v3}, Lcom/isaigu/gymapp/ai/FocusClients$Outside;-><init>()V

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 100
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 101
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 102
    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 103
    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->BG:I

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    const v5, 0x3f19999a    # 0.6f

    invoke-static {v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->mix(IIF)I

    move-result v3

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {v1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->STROKE:I

    const/high16 v6, 0x3f800000    # 1.0f

    .line 104
    invoke-static {v1, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 103
    invoke-static {v3, v4, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 105
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 108
    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 109
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 110
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    sput-object v4, Lcom/isaigu/gymapp/ai/FocusClients;->query:Landroid/widget/EditText;

    .line 111
    sget-object v4, Lcom/isaigu/gymapp/ai/FocusClients;->query:Landroid/widget/EditText;

    const-string v5, "\ud83d\udd0d  \u0422\u044a\u0440\u0441\u0438 \u043a\u043b\u0438\u0435\u043d\u0442\u2026"

    const-string v6, "\ud83d\udd0d  Find a client\u2026"

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/ai/AiText;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 112
    sget-object v4, Lcom/isaigu/gymapp/ai/FocusClients;->query:Landroid/widget/EditText;

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 113
    sget-object v4, Lcom/isaigu/gymapp/ai/FocusClients;->query:Landroid/widget/EditText;

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setTextColor(I)V

    .line 114
    sget-object v4, Lcom/isaigu/gymapp/ai/FocusClients;->query:Landroid/widget/EditText;

    const/high16 v5, 0x41700000    # 15.0f

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setTextSize(F)V

    .line 115
    sget-object v4, Lcom/isaigu/gymapp/ai/FocusClients;->query:Landroid/widget/EditText;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 116
    sget-object v4, Lcom/isaigu/gymapp/ai/FocusClients;->query:Landroid/widget/EditText;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v1, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v6, 0x0

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v1, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 117
    sget-object v4, Lcom/isaigu/gymapp/ai/FocusClients;->query:Landroid/widget/EditText;

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v1, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->STROKE:I

    const/high16 v8, 0x3f800000    # 1.0f

    .line 118
    invoke-static {v1, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v8

    .line 117
    invoke-static {v5, v6, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 119
    sget-object v4, Lcom/isaigu/gymapp/ai/FocusClients;->query:Landroid/widget/EditText;

    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/SearchPad;->attachUsers(Landroid/widget/EditText;)V

    .line 120
    sget-object v4, Lcom/isaigu/gymapp/ai/FocusClients;->query:Landroid/widget/EditText;

    new-instance v5, Lcom/isaigu/gymapp/ai/FocusClients$Typed;

    invoke-direct {v5}, Lcom/isaigu/gymapp/ai/FocusClients$Typed;-><init>()V

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 121
    sget-object v4, Lcom/isaigu/gymapp/ai/FocusClients;->query:Landroid/widget/EditText;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    const/high16 v7, 0x42300000    # 44.0f

    invoke-static {v1, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    const-string v4, "\u2715"

    const/high16 v5, 0x41880000    # 17.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v7, 0x1

    invoke-static {v1, v4, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 123
    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 124
    const-string v5, "\u0417\u0430\u0442\u0432\u043e\u0440\u0438"

    const-string v6, "Close"

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/ai/AiText;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 125
    new-instance v5, Lcom/isaigu/gymapp/ai/FocusClients$Outside;

    invoke-direct {v5}, Lcom/isaigu/gymapp/ai/FocusClients$Outside;-><init>()V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 127
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42300000    # 44.0f

    invoke-static {v1, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x42300000    # 44.0f

    invoke-static {v1, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 128
    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {v1, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 129
    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    iget-object v3, p1, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v3, v3, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->macAddress:Ljava/lang/String;

    invoke-static {v1, v3, p1}, Lcom/isaigu/gymapp/bodytech/SuitStandard;->chooser(Landroid/content/Context;Ljava/lang/String;Lcom/isaigu/gymapp/train/model/TrainItem;)Landroid/view/View;

    move-result-object v3

    .line 135
    if-eqz v3, :cond_16a

    .line 136
    const/16 v4, 0x8

    invoke-static {v1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    :cond_16a
    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    sput-object v3, Lcom/isaigu/gymapp/ai/FocusClients;->sorts:Landroid/widget/LinearLayout;

    .line 141
    sget-object v3, Lcom/isaigu/gymapp/ai/FocusClients;->sorts:Landroid/widget/LinearLayout;

    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 142
    sget-object v3, Lcom/isaigu/gymapp/ai/FocusClients;->sorts:Landroid/widget/LinearLayout;

    const/16 v4, 0x8

    invoke-static {v1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->paintSorts()V

    .line 145
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 146
    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 147
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 148
    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    sput-object v4, Lcom/isaigu/gymapp/ai/FocusClients;->list:Landroid/widget/LinearLayout;

    .line 149
    sget-object v4, Lcom/isaigu/gymapp/ai/FocusClients;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 150
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 151
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v1, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 152
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    const/4 v3, 0x2

    new-array v3, v3, [I

    .line 156
    const/4 v4, 0x2

    new-array v4, v4, [I

    .line 157
    invoke-virtual {p0, v3}, Landroid/view/View;->getLocationInWindow([I)V

    .line 158
    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getLocationInWindow([I)V

    .line 159
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v5

    .line 160
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v6

    .line 161
    const/high16 v7, 0x43eb0000    # 470.0f

    invoke-static {v1, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41800000    # 16.0f

    invoke-static {v1, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v8

    sub-int v8, v5, v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 162
    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v1, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v8

    const/4 v9, 0x0

    aget v9, v3, v9

    const/4 v10, 0x0

    aget v10, v4, v10

    sub-int/2addr v9, v10

    sub-int/2addr v5, v7

    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v1, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v10

    sub-int/2addr v5, v10

    invoke-static {v9, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 163
    const/4 v8, 0x1

    aget v3, v3, v8

    const/4 v8, 0x1

    aget v4, v4, v8

    sub-int/2addr v3, v4

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v4

    add-int/2addr v3, v4

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    add-int/2addr v3, v4

    .line 164
    const/high16 v4, 0x43700000    # 240.0f

    invoke-static {v1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v8, 0x440c0000    # 560.0f

    invoke-static {v1, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v8

    sub-int v9, v6, v3

    const/high16 v10, 0x41400000    # 12.0f

    invoke-static {v1, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v10

    sub-int/2addr v9, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-static {v4, v8}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 165
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v7, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 166
    iput v5, v8, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 167
    const/4 v5, 0x0

    sub-int v4, v6, v4

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v1, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    sub-int/2addr v4, v6

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v8, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 168
    sget-object v3, Lcom/isaigu/gymapp/ai/FocusClients;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    sget-object v3, Lcom/isaigu/gymapp/ai/FocusClients;->layer:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x1

    invoke-direct {v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->load()V

    .line 172
    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 173
    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 174
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x8c

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_27a
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_27a} :catch_27c

    goto/16 :goto_9

    .line 175
    :catch_27c
    move-exception v0

    .line 176
    const-string v1, "FocusClients.open"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 177
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->close()V

    goto/16 :goto_9

    .line 86
    :cond_287
    const/4 v0, 0x0

    goto/16 :goto_1d
.end method

.method private static ownId()J
    .registers 2

    .prologue
    .line 182
    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->item:Lcom/isaigu/gymapp/train/model/TrainItem;

    if-eqz v0, :cond_15

    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->item:Lcom/isaigu/gymapp/train/model/TrainItem;

    iget-object v0, v0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    if-eqz v0, :cond_15

    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->item:Lcom/isaigu/gymapp/train/model/TrainItem;

    iget-object v0, v0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v0, v0, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    .line 183
    :goto_10
    if-eqz v0, :cond_17

    iget-wide v0, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    :goto_14
    return-wide v0

    .line 182
    :cond_15
    const/4 v0, 0x0

    goto :goto_10

    .line 183
    :cond_17
    const-wide/high16 v0, -0x8000000000000000L

    goto :goto_14
.end method

.method private static paintSorts()V
    .registers 12

    .prologue
    const/4 v1, 0x1

    const/high16 v11, 0x40c00000    # 6.0f

    const/high16 v10, 0x40800000    # 4.0f

    const/high16 v9, 0x41400000    # 12.0f

    const/4 v2, 0x0

    .line 193
    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->sorts:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 194
    sget-object v0, Lcom/isaigu/gymapp/ai/FocusClients;->sorts:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 195
    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/ClientSort;->sortOf(Landroid/content/Context;)I

    move-result v5

    .line 196
    const-string v0, "\u041f\u043e\u0434\u0440\u0435\u0434\u0438:"

    const-string v3, "Order:"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/ai/AiText;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v3, 0x41480000    # 12.5f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v4, v0, v3, v6, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 197
    invoke-static {v4, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v4, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v0, v3, v2, v6, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 198
    sget-object v3, Lcom/isaigu/gymapp/ai/FocusClients;->sorts:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v3, v2

    .line 199
    :goto_38
    const/4 v0, 0x4

    if-ge v3, v0, :cond_80

    .line 200
    invoke-static {v3}, Lcom/isaigu/gymapp/wearable/ClientSort;->sortLabel(I)Ljava/lang/String;

    move-result-object v6

    if-ne v3, v5, :cond_7e

    move v0, v1

    :goto_42
    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v4, v6, v0, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v0

    .line 201
    const/16 v6, 0x11

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 202
    invoke-static {v4, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v4, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v0, v6, v2, v7, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 203
    new-instance v6, Lcom/isaigu/gymapp/ai/FocusClients$SortPick;

    invoke-direct {v6, v3}, Lcom/isaigu/gymapp/ai/FocusClients$SortPick;-><init>(I)V

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 204
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 205
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x42080000    # 34.0f

    .line 206
    invoke-static {v4, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 207
    invoke-static {v4, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 208
    sget-object v7, Lcom/isaigu/gymapp/ai/FocusClients;->sorts:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_38

    :cond_7e
    move v0, v2

    .line 200
    goto :goto_42

    .line 210
    :cond_80
    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/ClientSort;->filtersOn(Landroid/content/Context;)I

    move-result v0

    .line 211
    if-lez v0, :cond_c2

    .line 212
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0444\u0438\u043b\u0442\u0440\u0438: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "filters: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/isaigu/gymapp/ai/AiText;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    invoke-static {v4, v0, v9, v3, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 213
    invoke-static {v4, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 214
    sget-object v1, Lcom/isaigu/gymapp/ai/FocusClients;->sorts:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 216
    :cond_c2
    return-void
.end method

.method private static row(Landroid/content/Context;Lcom/isaigu/gymapp/wearable/ClientSort$Entry;Ljava/lang/String;Z)Landroid/view/View;
    .registers 14

    .prologue
    const/high16 v6, 0x40e00000    # 7.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v8, 0x41400000    # 12.0f

    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 255
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 256
    const/16 v0, 0x10

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 257
    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v4, v0, v1, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 258
    invoke-static {p0, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v5, v0

    .line 259
    iget v0, p1, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->group:I

    if-ne v0, v2, :cond_116

    iget-boolean v0, p1, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->done:Z

    if-eqz v0, :cond_116

    move v1, v2

    .line 260
    :goto_34
    if-eqz p3, :cond_119

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    const/16 v6, 0x24

    invoke-static {v0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v0

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    .line 261
    invoke-static {p0, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    .line 260
    invoke-static {v0, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 261
    :goto_48
    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    .line 260
    invoke-static {v0, v6, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 263
    iget-boolean v0, p1, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->demo:Z

    if-eqz v0, :cond_11f

    const-string v0, "D"

    :goto_57
    const/high16 v5, 0x41700000    # 15.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {p0, v0, v5, v6, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 265
    const/16 v0, 0x11

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 266
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 267
    invoke-virtual {v6, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 268
    iget-boolean v0, p1, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->demo:Z

    if-eqz v0, :cond_133

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    .line 269
    :goto_72
    const/16 v7, 0x40

    invoke-static {v0, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 270
    invoke-static {p0, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v6, v7, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 271
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 272
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42100000    # 36.0f

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x42100000    # 36.0f

    invoke-static {p0, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v0, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 275
    invoke-static {p0, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v5, v0, v3, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 276
    iget-boolean v0, p1, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->demo:Z

    if-eqz v0, :cond_b6

    const-string v0, "\u0414\u0435\u043c\u043e"

    const-string v6, "Demo"

    invoke-static {v0, v6}, Lcom/isaigu/gymapp/ai/AiText;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_b6
    const/high16 v6, 0x41800000    # 16.0f

    if-eqz v1, :cond_13f

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    :goto_bc
    invoke-static {p0, p2, v6, v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 278
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 279
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 280
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 281
    invoke-static {p1}, Lcom/isaigu/gymapp/ai/FocusClients;->subline(Lcom/isaigu/gymapp/wearable/ClientSort$Entry;)Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {p0, v0, v8, v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 282
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 283
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 284
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v3, v1, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 286
    if-eqz p3, :cond_143

    const-string v0, "\u2713 \u0432 \u043a\u043e\u0441\u0442\u044e\u043c\u0430"

    const-string v1, "\u2713 on the suit"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/ai/AiText;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 288
    :goto_ee
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_105

    .line 289
    const/high16 v3, 0x41580000    # 13.5f

    if-nez p3, :cond_fc

    iget-boolean v1, p1, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->done:Z

    if-nez v1, :cond_16b

    :cond_fc
    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    :goto_fe
    invoke-static {p0, v0, v3, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 290
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 292
    :cond_105
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 293
    new-instance v0, Lcom/isaigu/gymapp/ai/FocusClients$Pick;

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->user:Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-direct {v0, v1, p3}, Lcom/isaigu/gymapp/ai/FocusClients$Pick;-><init>(Lcom/isaigu/gymapp/bean/TrainUser;Z)V

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 294
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 295
    return-object v4

    :cond_116
    move v1, v3

    .line 259
    goto/16 :goto_34

    .line 261
    :cond_119
    invoke-static {v3, v5, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto/16 :goto_48

    .line 263
    :cond_11f
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_12f

    invoke-virtual {p2, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_57

    :cond_12f
    const-string v0, "?"

    goto/16 :goto_57

    .line 268
    :cond_133
    iget v0, p1, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->group:I

    if-ne v0, v2, :cond_13b

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    goto/16 :goto_72

    :cond_13b
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    goto/16 :goto_72

    .line 276
    :cond_13f
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    goto/16 :goto_bc

    .line 286
    :cond_143
    iget v0, p1, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->group:I

    if-ne v0, v2, :cond_168

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v0, p1, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->done:Z

    if-eqz v0, :cond_165

    const-string v0, "\u2713 "

    :goto_152
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v6, p1, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->at:J

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/ai/FocusClients;->hm(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_ee

    :cond_165
    const-string v0, "\u23f0 "

    goto :goto_152

    .line 287
    :cond_168
    const-string v0, ""

    goto :goto_ee

    .line 289
    :cond_16b
    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    goto :goto_fe
.end method

.method private static subline(Lcom/isaigu/gymapp/wearable/ClientSort$Entry;)Ljava/lang/String;
    .registers 6

    .prologue
    .line 299
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->demo:Z

    if-eqz v0, :cond_d

    .line 300
    const-string v0, "\u043f\u0440\u043e\u0431\u043d\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430, \u0431\u0435\u0437 \u043a\u043b\u0438\u0435\u043d\u0442"

    const-string v1, "a try-out, no client"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/ai/AiText;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 307
    :goto_c
    return-object v0

    .line 302
    :cond_d
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->last:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_1e

    .line 303
    const-string v0, "\u043e\u0449\u0435 \u0431\u0435\u0437 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430"

    const-string v1, "no training yet"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/ai/AiText;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 305
    :cond_1e
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "d MMM"

    invoke-static {}, Lcom/isaigu/gymapp/ai/AiText;->bg()Z

    move-result v0

    if-eqz v0, :cond_8f

    new-instance v0, Ljava/util/Locale;

    const-string v3, "bg"

    const-string v4, "BG"

    invoke-direct {v0, v3, v4}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :goto_31
    invoke-direct {v1, v2, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v0, Ljava/util/Date;

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->last:J

    invoke-direct {v0, v2, v3}, Ljava/util/Date;-><init>(J)V

    .line 306
    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 307
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0430 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->count:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0442\u0440\u0435\u043d."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "last "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->count:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " sessions"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/ai/AiText;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 305
    :cond_8f
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    goto :goto_31
.end method
