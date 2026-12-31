.class public final Lcom/isaigu/gymapp/bodytech/FigureTuner;
.super Ljava/lang/Object;
.source "FigureTuner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/bodytech/FigureTuner$Open;,
        Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;,
        Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;,
        Lcom/isaigu/gymapp/bodytech/FigureTuner$Slide;,
        Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;
    }
.end annotation


# static fields
.field static final GROUP:[Ljava/lang/String;

.field static final IN:[[I

.field static final LABEL:[Ljava/lang/String;

.field static final LOOKS:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "xems_figure_tuner"


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    const/4 v4, 0x4

    const/4 v3, 0x3

    .line 36
    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u041e\u0441\u043d\u043e\u0432\u043d\u0438"

    aput-object v1, v0, v5

    const-string v1, "\u0422\u043e\u043d \u2014 \u043e\u0449\u0435"

    aput-object v1, v0, v6

    const-string v1, "\u041e\u0441\u0442\u0440\u043e\u0442\u0430"

    aput-object v1, v0, v7

    const-string v1, "\u0426\u0432\u044f\u0442 \u043d\u0430 \u043c\u0430\u0442\u0435\u0440\u0438\u0430\u043b\u0430"

    aput-object v1, v0, v3

    const-string v1, "\u0411\u043b\u044f\u0441\u044a\u043a \u0438 \u043a\u0430\u043d\u0442"

    aput-object v1, v0, v4

    const/4 v1, 0x5

    const-string v2, "\u0421\u0442\u044a\u043a\u043b\u043e \u0438 \u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "\u041c\u0443\u0441\u043a\u0443\u043b\u0438 \u0432 \u043f\u043e\u043a\u043e\u0439"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "\u0426\u0432\u044f\u0442 \u043d\u0430 \u0440\u0430\u0431\u043e\u0442\u0435\u0449\u0438\u0442\u0435 \u0437\u043e\u043d\u0438"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/bodytech/FigureTuner;->GROUP:[Ljava/lang/String;

    .line 38
    const/16 v0, 0x8

    new-array v0, v0, [[I

    const/16 v1, 0x8

    new-array v1, v1, [I

    fill-array-data v1, :array_136

    aput-object v1, v0, v5

    new-array v1, v4, [I

    fill-array-data v1, :array_14a

    aput-object v1, v0, v6

    new-array v1, v6, [I

    const/16 v2, 0xc

    aput v2, v1, v5

    aput-object v1, v0, v7

    new-array v1, v3, [I

    fill-array-data v1, :array_156

    aput-object v1, v0, v3

    new-array v1, v4, [I

    fill-array-data v1, :array_160

    aput-object v1, v0, v4

    const/4 v1, 0x5

    new-array v2, v3, [I

    fill-array-data v2, :array_16c

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v7, [I

    fill-array-data v2, :array_176

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const/4 v2, 0x5

    new-array v2, v2, [I

    fill-array-data v2, :array_17e

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/bodytech/FigureTuner;->IN:[[I

    .line 40
    const/16 v0, 0x1e

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u042f\u0440\u043a\u043e\u0441\u0442"

    aput-object v1, v0, v5

    const-string v1, "\u041a\u043e\u043d\u0442\u0440\u0430\u0441\u0442"

    aput-object v1, v0, v6

    const-string v1, "\u0421\u0435\u043d\u043a\u0438: \u0438\u0437\u0441\u0432\u0435\u0442\u043b\u0438 (+) / \u0437\u0430\u0434\u044a\u043b\u0431\u043e\u0447\u0438 (\u2212)"

    aput-object v1, v0, v7

    const-string v1, "\u041e\u0442\u0431\u043b\u044f\u0441\u044a\u0446\u0438: \u0443\u0441\u0438\u043b\u0438 (+) / \u043f\u0440\u0438\u0433\u043b\u0443\u0448\u0438 (\u2212)"

    aput-object v1, v0, v3

    const-string v1, "\u0421\u0442\u0443\u0434\u0435\u043d\u043e (\u2212) \u2194 \u0442\u043e\u043f\u043b\u043e (+)"

    aput-object v1, v0, v4

    const/4 v1, 0x5

    const-string v2, "\u0413\u043b\u0430\u043d\u0446"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "\u041e\u0431\u0435\u043c: \u043f\u043b\u0430\u0432\u043d\u0438 \u043f\u0440\u0435\u0445\u043e\u0434\u0438 \u043d\u0430 \u0441\u0432\u0435\u0442\u043b\u0438\u043d\u0430\u0442\u0430"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "\u041f\u043b\u0430\u0432\u043d\u043e\u0441\u0442 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u0432 \u043f\u043e\u043a\u043e\u0439"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "\u041e\u043f\u043e\u0440\u0435\u043d \u0441\u0440\u0435\u0434\u0435\u043d \u0442\u043e\u043d (\u0437\u0430 \u043a\u043e\u043d\u0442\u0440\u0430\u0441\u0442\u0430)"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "\u0421\u0440\u0435\u0434\u043d\u0438 \u0442\u043e\u043d\u043e\u0432\u0435 (\u0433\u0430\u043c\u0430)"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "\u0427\u0435\u0440\u043d\u043e: \u043a\u043e\u043b\u043a\u043e \u0441\u0432\u0435\u0442\u043b\u043e \u0435 \u043d\u0430\u0439-\u0442\u044a\u043c\u043d\u043e\u0442\u043e"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "\u0411\u044f\u043b\u043e: \u0442\u0430\u0432\u0430\u043d \u043d\u0430 \u043d\u0430\u0439-\u0441\u0432\u0435\u0442\u043b\u043e\u0442\u043e"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "\u0424\u0438\u043d \u0434\u0435\u0442\u0430\u0439\u043b / \u043e\u0441\u0442\u0440\u043e\u0442\u0430"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "\u0417\u0435\u043b\u0435\u043d\u043e (\u2212) \u2194 \u043b\u0438\u043b\u0430\u0432\u043e (+)"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "\u041e\u0442\u0442\u0435\u043d\u044a\u043a (\u0446\u0432\u044f\u0442)"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "\u0421\u0438\u043b\u0430 \u043d\u0430 \u043e\u0442\u0442\u0435\u043d\u044a\u043a\u0430"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "\u0413\u043b\u0430\u043d\u0446\u044a\u0442 \u0437\u0430\u043f\u043e\u0447\u0432\u0430 \u043e\u0442 \u0442\u043e\u043d"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "\u041e\u0441\u0442\u0440\u043e\u0442\u0430 \u043d\u0430 \u0433\u043b\u0430\u043d\u0446\u0430"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "\u0421\u0432\u0435\u0442\u044a\u043b \u043a\u0430\u043d\u0442 \u043f\u043e \u043a\u043e\u043d\u0442\u0443\u0440\u0430"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "\u0426\u0432\u044f\u0442 \u043d\u0430 \u043a\u0430\u043d\u0442\u0430"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "\u041f\u043b\u044a\u0442\u043d\u043e\u0441\u0442 \u043d\u0430 \u0442\u044f\u043b\u043e\u0442\u043e (\u043f\u043e-\u043c\u0430\u043b\u043a\u043e = \u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e)"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "\u0420\u044a\u0431\u043e\u0432\u0435\u0442\u0435 \u043e\u0441\u0442\u0430\u0432\u0430\u0442 \u043f\u043b\u044a\u0442\u043d\u0438 (\u0441\u0442\u044a\u043a\u043b\u043e)"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "\u0422\u044a\u043c\u043d\u043e \u0441\u0442\u044a\u043a\u043b\u043e: \u043f\u043e\u0442\u044a\u043c\u043d\u0438 \u0442\u044f\u043b\u043e\u0442\u043e"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "\u042f\u0440\u043a\u043e\u0441\u0442 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "\u041a\u043e\u043d\u0442\u0440\u0430\u0441\u0442 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "\u0421\u0435\u043d\u043a\u0438 \u0432 \u0446\u0432\u0435\u0442\u0430: \u043a\u043e\u043b\u043a\u043e \u0441\u0432\u0435\u0442\u043b\u0438 (0 = \u0447\u0435\u0440\u043d\u0438)"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "\u0420\u0435\u043b\u0435\u0444 \u0432 \u0446\u0432\u0435\u0442\u0430"

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string v2, "\u041e\u0442\u0431\u043b\u044f\u0441\u044a\u043a \u0432 \u0446\u0432\u0435\u0442\u0430"

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    const-string v2, "\u041e\u0441\u0442\u0440\u043e\u0442\u0430 \u043d\u0430 \u043e\u0442\u0431\u043b\u044f\u0441\u044a\u043a\u0430"

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    const-string v2, "\u041f\u043b\u044a\u0442\u043d\u043e\u0441\u0442 \u043d\u0430 \u0446\u0432\u0435\u0442\u0430"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/bodytech/FigureTuner;->LABEL:[Ljava/lang/String;

    .line 51
    new-array v0, v4, [Ljava/lang/String;

    const-string v1, "\u0424\u0430\u0431\u0440\u0438\u0447\u0435\u043d"

    aput-object v1, v0, v5

    const-string v1, "\u0420\u0438\u0441\u0443\u043d\u043a\u0430\u0442\u0430, \u0431\u0435\u0437 \u043e\u0431\u0440\u0430\u0431\u043e\u0442\u043a\u0430"

    aput-object v1, v0, v6

    const-string v1, "\u0427\u0435\u0440\u043d\u043e \u0441\u0442\u044a\u043a\u043b\u043e"

    aput-object v1, v0, v7

    const-string v1, "\u0425\u043e\u043b\u043e\u0433\u0440\u0430\u043c\u0430"

    aput-object v1, v0, v3

    sput-object v0, Lcom/isaigu/gymapp/bodytech/FigureTuner;->LOOKS:[Ljava/lang/String;

    return-void

    .line 38
    nop

    :array_136
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
    .end array-data

    :array_14a
    .array-data 4
        0x8
        0x9
        0xa
        0xb
    .end array-data

    :array_156
    .array-data 4
        0xd
        0xe
        0xf
    .end array-data

    :array_160
    .array-data 4
        0x10
        0x11
        0x12
        0x13
    .end array-data

    :array_16c
    .array-data 4
        0x14
        0x15
        0x16
    .end array-data

    :array_176
    .array-data 4
        0x17
        0x18
    .end array-data

    :array_17e
    .array-data 4
        0x19
        0x1a
        0x1b
        0x1c
        0x1d
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach(Landroid/app/Activity;Landroid/view/View;)V
    .registers 11

    .prologue
    .line 76
    if-eqz p0, :cond_6

    :try_start_2
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_7

    .line 104
    :cond_6
    :goto_6
    return-void

    .line 77
    :cond_7
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/widget/XemsUi;->scrollContent(Landroid/content/Context;Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v1

    .line 78
    if-eqz v1, :cond_6

    .line 79
    const-string v0, "xems_figure_tuner"

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    .line 80
    if-eqz v2, :cond_26

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_26

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 81
    :cond_26
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->init(Landroid/content/Context;)V

    .line 82
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 83
    const-string v0, "xems_figure_tuner"

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 84
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 85
    const/16 v0, 0x10

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 86
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 87
    const-string v0, "\u0412\u0438\u0434 \u043d\u0430 \u0444\u0438\u0433\u0443\u0440\u0438\u0442\u0435"

    const/high16 v5, 0x41b00000    # 22.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v7, 0x1

    invoke-static {p0, v0, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 88
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->custom(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_ba

    .line 89
    const-string v0, "\u0422\u0432\u043e\u0439 \u043c\u0430\u0442\u0435\u0440\u0438\u0430\u043b \u2014 \u0442\u0430\u043a\u0430 \u0438\u0437\u0433\u043b\u0435\u0436\u0434\u0430\u0442 \u0442\u0435\u043b\u0430\u0442\u0430 \u043d\u0430 \u201e\u0424\u043e\u043a\u0443\u0441\u201c \u0438 \u0432 Deep Wave."

    .line 90
    :goto_55
    const/high16 v5, 0x41600000    # 14.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v7, 0x0

    .line 88
    invoke-static {p0, v0, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 91
    const/4 v5, 0x0

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual {v0, v5, v6, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 92
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v0, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    const-string v0, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439"

    const/4 v4, 0x2

    invoke-static {p0, v0, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 95
    new-instance v4, Lcom/isaigu/gymapp/bodytech/FigureTuner$Open;

    invoke-direct {v4, p0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Open;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 96
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x43340000    # 180.0f

    invoke-static {p0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x42480000    # 50.0f

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 97
    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {p0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 98
    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    const/16 v0, 0x1c

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_b0
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_b0} :catch_b2

    goto/16 :goto_6

    .line 101
    :catch_b2
    move-exception v0

    .line 102
    const-string v1, "FigureTuner.attach"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_6

    .line 90
    :cond_ba
    :try_start_ba
    const-string v0, "\u041c\u0430\u0442\u0435\u0440\u0438\u0430\u043b, \u0441\u0432\u0435\u0442\u043b\u0438\u043d\u0430 \u0438 \u0446\u0432\u044f\u0442 \u043d\u0430 \u0442\u0435\u043b\u0430\u0442\u0430 \u043d\u0430 \u201e\u0424\u043e\u043a\u0443\u0441\u201c \u0438 \u0432 Deep Wave."
    :try_end_bc
    .catch Ljava/lang/Throwable; {:try_start_ba .. :try_end_bc} :catch_b2

    goto :goto_55
.end method

.method static look(I)[F
    .registers 4

    .prologue
    const/16 v2, 0xd

    .line 56
    if-nez p0, :cond_d

    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->DEF:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 65
    :cond_c
    :goto_c
    return-object v0

    .line 57
    :cond_d
    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->RAW:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 58
    const/4 v1, 0x2

    if-ne p0, v1, :cond_26

    .line 59
    new-array v1, v2, [I

    fill-array-data v1, :array_38

    new-array v2, v2, [F

    fill-array-data v2, :array_56

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/bodytech/FigureTuner;->set([F[I[F)V

    goto :goto_c

    .line 61
    :cond_26
    const/4 v1, 0x3

    if-ne p0, v1, :cond_c

    .line 62
    new-array v1, v2, [I

    fill-array-data v1, :array_74

    new-array v2, v2, [F

    fill-array-data v2, :array_92

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/bodytech/FigureTuner;->set([F[I[F)V

    goto :goto_c

    .line 59
    nop

    :array_38
    .array-data 4
        0x14
        0x15
        0x16
        0x1
        0x3
        0x5
        0x10
        0x11
        0x12
        0x13
        0x19
        0x1b
        0x1c
    .end array-data

    :array_56
    .array-data 4
        0x3eb33333    # 0.35f
        0x3f59999a    # 0.85f
        0x3f400000    # 0.75f
        0x3fa66666    # 1.3f
        0x3e4ccccd    # 0.2f
        0x3f19999a    # 0.6f
        0x3f0ccccd    # 0.55f
        0x40600000    # 3.5f
        0x3ee66666    # 0.45f
        0x43430000    # 195.0f
        0x3e19999a    # 0.15f
        0x3ecccccd    # 0.4f
        0x40000000    # 2.0f
    .end array-data

    .line 62
    :array_74
    .array-data 4
        0x14
        0x15
        0x16
        0x4
        0xe
        0xf
        0x5
        0x10
        0x11
        0x12
        0x13
        0x19
        0x1b
    .end array-data

    :array_92
    .array-data 4
        0x3df5c28f    # 0.12f
        0x3f800000    # 1.0f
        0x3ecccccd    # 0.4f
        -0x41333333    # -0.4f
        0x43480000    # 200.0f
        0x3f000000    # 0.5f
        0x3e800000    # 0.25f
        0x3f19999a    # 0.6f
        0x40400000    # 3.0f
        0x3f666666    # 0.9f
        0x43430000    # 195.0f
        0x3e800000    # 0.25f
        0x3e99999a    # 0.3f
    .end array-data
.end method

.method static sel(Landroid/widget/TextView;Z)V
    .registers 7

    .prologue
    .line 268
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 269
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v2, v0

    .line 270
    if-eqz p1, :cond_39

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    :goto_f
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 271
    const/4 v3, 0x0

    if-eqz p1, :cond_3c

    const/4 v0, 0x1

    :goto_16
    invoke-virtual {p0, v3, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 272
    if-eqz p1, :cond_3e

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    const/16 v3, 0x2a

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v0

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    const/16 v4, 0xcc

    .line 273
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v3

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 272
    invoke-static {v0, v2, v3, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    :goto_35
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 275
    return-void

    .line 270
    :cond_39
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    goto :goto_f

    .line 271
    :cond_3c
    const/4 v0, 0x0

    goto :goto_16

    .line 274
    :cond_3e
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->STROKE:I

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v0, v2, v3, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto :goto_35
.end method

.method private static set([F[I[F)V
    .registers 6

    .prologue
    .line 69
    const/4 v0, 0x0

    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_d

    aget v1, p1, v0

    aget v2, p2, v0

    aput v2, p0, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 70
    :cond_d
    return-void
.end method
