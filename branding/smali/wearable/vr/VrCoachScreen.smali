.class public final Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;
.super Ljava/lang/Object;
.source "VrCoachScreen.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;,
        Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;,
        Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Step;,
        Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Say;,
        Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Dismiss;,
        Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$ClearSent;
    }
.end annotation


# static fields
.field private static final CLEAR_SENT:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$ClearSent;

.field private static final MAIN:Landroid/os/Handler;

.field private static final REFRESH_MS:J = 0xfaL

.field static final SAY:[[Ljava/lang/String;

.field private static activity:Landroid/app/Activity;

.field private static ceiling:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

.field private static ceilingHint:Landroid/widget/TextView;

.field private static emsStart:Landroid/widget/TextView;

.field private static emsStop:Landroid/widget/TextView;

.field private static gPause:Landroid/widget/TextView;

.field private static gResume:Landroid/widget/TextView;

.field private static gStart:Landroid/widget/TextView;

.field private static numbers:Landroid/widget/TextView;

.field private static refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;

.field private static sent:Landroid/widget/TextView;

.field private static shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

.field private static state:Landroid/widget/TextView;

.field private static twin:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .prologue
    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->MAIN:Landroid/os/Handler;

    .line 37
    const/16 v0, 0x8

    new-array v0, v0, [[Ljava/lang/String;

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "\u0411\u0440\u0430\u0432\u043e! \ud83d\udcaa"

    aput-object v2, v1, v4

    const-string v2, "Great! \ud83d\udcaa"

    aput-object v2, v1, v5

    aput-object v1, v0, v4

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "\u0414\u0438\u0448\u0430\u0439 \u0441\u043f\u043e\u043a\u043e\u0439\u043d\u043e"

    aput-object v2, v1, v4

    const-string v2, "Breathe calmly"

    aput-object v2, v1, v5

    aput-object v1, v0, v5

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "\u0421\u0432\u0438\u0439 \u043a\u043e\u043b\u0435\u043d\u0435\u0442\u0435"

    aput-object v2, v1, v4

    const-string v2, "Bend your knees"

    aput-object v2, v1, v5

    aput-object v1, v0, v6

    const/4 v1, 0x3

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "\u041f\u043e-\u0441\u0438\u043b\u043d\u043e!"

    aput-object v3, v2, v4

    const-string v3, "Harder!"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/4 v1, 0x4

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "\u0413\u043b\u0435\u0434\u0430\u0439 \u043d\u0430\u043f\u0440\u0435\u0434"

    aput-object v3, v2, v4

    const-string v3, "Look ahead"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/4 v1, 0x5

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "\u041e\u0442\u043f\u0443\u0441\u043d\u0438 \u0440\u0430\u043c\u0435\u043d\u0435\u0442\u0435"

    aput-object v3, v2, v4

    const-string v3, "Relax your shoulders"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "\u041e\u0449\u0435 \u043c\u0430\u043b\u043a\u043e!"

    aput-object v3, v2, v4

    const-string v3, "A little more!"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "\u041f\u043e\u0447\u0438\u0432\u043a\u0430 \u2014 \u043f\u0438\u0439 \u0432\u043e\u0434\u0430"

    aput-object v3, v2, v4

    const-string v3, "Rest \u2014 drink water"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->SAY:[[Ljava/lang/String;

    .line 304
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$ClearSent;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$ClearSent;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->CLEAR_SENT:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$ClearSent;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/widget/TextView;
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->sent:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$100()Landroid/app/Activity;
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$200(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 33
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$300(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 33
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->flashSent(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400()Lcom/isaigu/gymapp/wearable/vr/VrTwinView;
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->twin:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    return-object v0
.end method

.method static synthetic access$402(Lcom/isaigu/gymapp/wearable/vr/VrTwinView;)Lcom/isaigu/gymapp/wearable/vr/VrTwinView;
    .registers 1

    .prologue
    .line 33
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->twin:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    return-object p0
.end method

.method static synthetic access$500()Lcom/isaigu/gymapp/widget/XemsUi$Shell;
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    return-object v0
.end method

.method static synthetic access$502(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)Lcom/isaigu/gymapp/widget/XemsUi$Shell;
    .registers 1

    .prologue
    .line 33
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    return-object p0
.end method

.method static synthetic access$600()V
    .registers 0

    .prologue
    .line 33
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refreshNow()V

    return-void
.end method

.method static synthetic access$700()Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;

    return-object v0
.end method

.method static synthetic access$702(Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;)Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;
    .registers 1

    .prologue
    .line 33
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;

    return-object p0
.end method

.method static synthetic access$800()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method private static build(Landroid/app/Activity;)V
    .registers 14

    .prologue
    const/4 v12, -0x2

    const/4 v11, 0x1

    const/16 v2, 0x8

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 82
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->isShown()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 212
    :goto_d
    return-void

    .line 85
    :cond_e
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->activity:Landroid/app/Activity;

    .line 86
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->load(Landroid/content/Context;)V

    .line 87
    const-string v0, "\u041f\u0443\u043b\u0442 VR"

    const-string v3, "VR coach"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, ""

    const/16 v4, 0x640

    invoke-static {p0, v0, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v5

    .line 88
    sput-object v5, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 89
    invoke-static {v5}, Lcom/isaigu/gymapp/widget/XemsUi;->fullScreen(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    .line 90
    iget-object v0, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->info:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 91
    iget-object v0, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->info:Landroid/widget/TextView;

    new-instance v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    invoke-direct {v3, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 92
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 93
    int-to-float v0, v0

    const v3, 0x3f3d70a4    # 0.74f

    mul-float/2addr v0, v3

    float-to-int v0, v0

    .line 95
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 96
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 99
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 100
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 101
    const/16 v7, 0x10

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 102
    const-string v7, ""

    const/high16 v8, 0x41b00000    # 22.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {p0, v7, v8, v9, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    sput-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->state:Landroid/widget/TextView;

    .line 103
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->state:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v1, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    const-string v7, ""

    const/high16 v8, 0x41600000    # 14.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {p0, v7, v8, v9, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    sput-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->numbers:Landroid/widget/TextView;

    .line 105
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->numbers:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    new-instance v4, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    invoke-direct {v4, p0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;-><init>(Landroid/content/Context;Z)V

    sput-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->twin:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    .line 108
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v4, v7, v1, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 109
    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {p0, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 110
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->twin:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    invoke-virtual {v3, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const v7, 0x3faccccd    # 1.35f

    invoke-direct {v4, v1, v0, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 115
    invoke-virtual {v3, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 116
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 117
    invoke-virtual {v3, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 118
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v1, v0, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 119
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 120
    invoke-virtual {v6, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    const-string v0, "\u041a\u043e\u0441\u0442\u044e\u043c"

    const-string v3, "Suit"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 123
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 124
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 125
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 126
    const-string v4, "\u275a\u275a \u0421\u043f\u0440\u0438 \u0415\u041c\u0421"

    const-string v8, "\u275a\u275a Stop EMS"

    invoke-static {v4, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v8, 0x4

    invoke-static {p0, v4, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    sput-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->emsStop:Landroid/widget/TextView;

    .line 127
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->emsStop:Landroid/widget/TextView;

    new-instance v8, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    invoke-direct {v8, v11}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 128
    const-string v4, "\u25b6 \u041f\u0443\u0441\u043d\u0438 \u0415\u041c\u0421"

    const-string v8, "\u25b6 Start EMS"

    invoke-static {v4, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    sput-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->emsStart:Landroid/widget/TextView;

    .line 129
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->emsStart:Landroid/widget/TextView;

    new-instance v8, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    invoke-direct {v8, v11}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->emsStop:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 131
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->emsStart:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 132
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v1, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    const-string v3, "\u2014"

    const-string v4, "\u0442\u0430\u0432\u0430\u043d"

    const-string v8, "ceiling"

    invoke-static {v4, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/high16 v8, 0x41a00000    # 20.0f

    new-instance v9, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Step;

    invoke-direct {v9}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Step;-><init>()V

    invoke-static {p0, v3, v4, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->stepper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FLcom/isaigu/gymapp/widget/XemsUi$OnStep;)Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v3

    sput-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->ceiling:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    .line 134
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 135
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p0, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 136
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->ceiling:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    iget-object v4, v4, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    const/4 v3, 0x6

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v7, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    const-string v0, ""

    const/high16 v3, 0x41400000    # 12.0f

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    invoke-static {p0, v0, v3, v4, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->ceilingHint:Landroid/widget/TextView;

    .line 139
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->ceilingHint:Landroid/widget/TextView;

    const/4 v3, 0x4

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v7, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    const-string v0, "\u0418\u0433\u0440\u0430\u0442\u0430"

    const-string v3, "The game"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v3, 0xe

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v7, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 143
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 144
    const-string v4, "\u25b6 \u0421\u0442\u0430\u0440\u0442"

    const-string v8, "\u25b6 Start"

    invoke-static {v4, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    sput-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gStart:Landroid/widget/TextView;

    .line 145
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gStart:Landroid/widget/TextView;

    new-instance v8, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    const/4 v9, 0x2

    invoke-direct {v8, v9}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 146
    const-string v4, "\u275a\u275a \u041f\u0430\u0443\u0437\u0430"

    const-string v8, "\u275a\u275a Pause"

    invoke-static {v4, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v8, 0x2

    invoke-static {p0, v4, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    sput-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gPause:Landroid/widget/TextView;

    .line 147
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gPause:Landroid/widget/TextView;

    new-instance v8, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    const/4 v9, 0x3

    invoke-direct {v8, v9}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 148
    const-string v4, "\u25b6 \u041f\u0440\u043e\u0434\u044a\u043b\u0436\u0438"

    const-string v8, "\u25b6 Go on"

    invoke-static {v4, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    sput-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gResume:Landroid/widget/TextView;

    .line 149
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gResume:Landroid/widget/TextView;

    new-instance v8, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    const/4 v9, 0x4

    invoke-direct {v8, v9}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 150
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gStart:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 151
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gPause:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 152
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gResume:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 153
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const v8, 0x3fa66666    # 1.3f

    invoke-direct {v4, v1, v12, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    const-string v3, "\u041d\u0438\u0432\u043e \u2212"

    const-string v4, "Level \u2212"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x5

    invoke-static {p0, v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->small(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v10, v2, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    const-string v3, "\u041d\u0438\u0432\u043e +"

    const-string v4, "Level +"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x6

    invoke-static {p0, v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->small(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v10, v2, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    const-string v3, "\u25a0 \u041a\u0440\u0430\u0439"

    const-string v4, "\u25a0 Finish"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x7

    invoke-static {p0, v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->small(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v10, v2, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 157
    const/4 v3, 0x6

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v7, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    new-array v0, v11, [Landroid/widget/LinearLayout;

    .line 159
    invoke-static {p0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->chipRow(Landroid/content/Context;[Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;

    move-result-object v3

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    aget-object v3, v0, v1

    const-string v4, "\u23ed \u041f\u0440\u0435\u0441\u043a\u043e\u0447\u0438 \u043e\u0431\u044f\u0441\u043d\u0435\u043d\u0438\u0435\u0442\u043e"

    const-string v8, "\u23ed Skip the explanation"

    invoke-static {v4, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v3, v4, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->chip(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 161
    aget-object v3, v0, v1

    const-string v4, "? \u041f\u043e\u043a\u0430\u0436\u0438 \u043e\u0431\u044f\u0441\u043d\u0435\u043d\u0438\u0435\u0442\u043e"

    const-string v8, "? Show the explanation"

    invoke-static {v4, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v8, 0x9

    invoke-static {p0, v3, v4, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->chip(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 162
    aget-object v3, v0, v1

    const-string v4, "\u266b \u0414\u0440\u0443\u0433\u0430 \u043f\u0435\u0441\u0435\u043d"

    const-string v8, "\u266b Next song"

    invoke-static {v4, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v8, 0xa

    invoke-static {p0, v3, v4, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->chip(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 163
    aget-object v0, v0, v1

    const-string v3, "\u21bb \u0414\u0440\u0443\u0433\u0430 \u0437\u0430\u043b\u0430"

    const-string v4, "\u21bb Next room"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xb

    invoke-static {p0, v0, v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->chip(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 165
    const-string v0, "\u041f\u043e\u0441\u043e\u043a\u0430 \u0438 \u043c\u044f\u0441\u0442\u043e"

    const-string v3, "Direction and place"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v3, 0xe

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v7, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 167
    const-string v3, "\u2316 \u0426\u0435\u043d\u0442\u0440\u0438\u0440\u0430\u0439"

    const-string v4, "\u2316 Centre"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc

    invoke-static {p0, v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->small(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v10, v1, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    const-string v3, "\u25ce \u0412\u044a\u0440\u043d\u0438 \u0432 \u0441\u0440\u0435\u0434\u0430\u0442\u0430"

    const-string v4, "\u25ce Back to the middle"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xd

    invoke-static {p0, v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->small(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v10, v2, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    const/4 v3, 0x6

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v7, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    const-string v0, "\u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u043f\u043e\u0434\u0430 \u043d\u0430 \u043a\u0430\u0440\u0442\u0438\u043d\u0430\u0442\u0430 \u2014 \u0442\u0430\u043c \u0441\u0432\u0435\u0442\u0432\u0430 \u0437\u043b\u0430\u0442\u0435\u043d \u043a\u0440\u044a\u0433 \u201e\u0415\u043b\u0430 \u0442\u0443\u043a\u201c"

    const-string v3, "Tap the floor in the picture \u2014 a gold \"come here\" ring lights up there"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v3, 0x41400000    # 12.0f

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    invoke-static {p0, v0, v3, v4, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/4 v3, 0x4

    .line 172
    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 170
    invoke-virtual {v7, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 175
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 176
    const-string v3, "\u041a\u0430\u0436\u0438 \u043c\u0443 (\u043f\u0440\u0435\u0434 \u043e\u0447\u0438\u0442\u0435)"

    const-string v4, "Tell them (in front of the eyes)"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v1, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    const-string v3, ""

    const/high16 v4, 0x41480000    # 12.5f

    sget v8, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    invoke-static {p0, v3, v4, v8, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    sput-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->sent:Landroid/widget/TextView;

    .line 179
    sget-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->sent:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 180
    const/16 v3, 0xe

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v7, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 182
    const/4 v0, 0x0

    move v4, v1

    .line 183
    :goto_321
    sget-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->SAY:[[Ljava/lang/String;

    array-length v3, v3

    if-ge v4, v3, :cond_36a

    .line 184
    rem-int/lit8 v3, v4, 0x2

    if-nez v3, :cond_339

    .line 185
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 186
    if-nez v4, :cond_366

    move v0, v1

    :goto_331
    invoke-static {p0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v3

    .line 188
    :cond_339
    sget-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->SAY:[[Ljava/lang/String;

    aget-object v3, v3, v4

    aget-object v3, v3, v1

    sget-object v9, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->SAY:[[Ljava/lang/String;

    aget-object v9, v9, v4

    aget-object v9, v9, v11

    invoke-static {v3, v9}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v9, 0x2

    invoke-static {p0, v3, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v9

    .line 189
    new-instance v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Say;

    invoke-direct {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Say;-><init>(I)V

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 190
    rem-int/lit8 v3, v4, 0x2

    if-nez v3, :cond_368

    move v3, v1

    :goto_35b
    invoke-static {v10, v3, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 183
    add-int/lit8 v3, v4, 0x1

    move v4, v3

    goto :goto_321

    :cond_366
    move v0, v2

    .line 186
    goto :goto_331

    :cond_368
    move v3, v2

    .line 190
    goto :goto_35b

    .line 192
    :cond_36a
    const/4 v0, 0x6

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    iget-object v0, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    const/4 v2, 0x2

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 196
    const-string v0, "\ud83d\udcfa \u041a\u0430\u0440\u0442\u0438\u043d\u0430 \u043e\u0442 \u043e\u0447\u0438\u0442\u0435"

    const-string v2, "\ud83d\udcfa The client\'s own view"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x3

    invoke-static {p0, v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 197
    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    const/16 v3, 0xe

    invoke-direct {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 198
    iget-object v2, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 199
    const-string v0, "\u2699 VR \u0445\u0430\u043f\u0442\u0438\u043a\u0430"

    const-string v2, "\u2699 VR haptics"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x3

    invoke-static {p0, v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 200
    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    const/16 v3, 0xf

    invoke-direct {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 201
    iget-object v2, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 202
    iget-object v0, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 203
    const-string v0, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v2, "Done"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 204
    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    const/16 v2, 0x10

    invoke-direct {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 205
    iget-object v1, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x43480000    # 200.0f

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v3, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    iget-object v0, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Dismiss;

    invoke-direct {v1, v5}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Dismiss;-><init>(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 208
    iget-object v0, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 209
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refreshNow()V

    .line 210
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;

    .line 211
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_d
.end method

.method private static chip(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V
    .registers 6

    .prologue
    .line 221
    const/4 v0, 0x0

    const v1, -0xa39440

    invoke-static {p0, p2, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v0

    .line 222
    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    invoke-direct {v1, p3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 223
    invoke-static {p0, p1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->addChip(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 224
    return-void
.end method

.method static cmd(III)Z
    .registers 5

    .prologue
    .line 315
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->send(IIILjava/lang/String;)Z

    move-result v0

    .line 316
    if-nez v0, :cond_c

    .line 317
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->notLinked(Landroid/content/Context;)V

    .line 319
    :cond_c
    return v0
.end method

.method private static flashSent(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 297
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->sent:Landroid/widget/TextView;

    if-eqz v0, :cond_19

    .line 298
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->sent:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 299
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->sent:Landroid/widget/TextView;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->CLEAR_SENT:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$ClearSent;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 300
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->sent:Landroid/widget/TextView;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->CLEAR_SENT:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$ClearSent;

    const-wide/16 v2, 0x9c4

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 302
    :cond_19
    return-void
.end method

.method public static isShown()Z
    .registers 1

    .prologue
    .line 66
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 67
    if-eqz v0, :cond_e

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method static notLinked(Landroid/content/Context;)V
    .registers 3

    .prologue
    .line 323
    if-eqz p0, :cond_12

    .line 324
    const-string v0, "\u0418\u0433\u0440\u0430\u0442\u0430 \u043d\u0435 \u0435 \u0441\u0432\u044a\u0440\u0437\u0430\u043d\u0430 \u2014 \u043f\u0443\u0441\u043d\u0438 XEMS Studio \u0432 \u043e\u0447\u0438\u043b\u0430\u0442\u0430"

    const-string v1, "The game is not linked \u2014 start XEMS Studio on the headset"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 325
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 327
    :cond_12
    return-void
.end method

.method private static numbersText(Lcom/isaigu/gymapp/wearable/vr/VrView;)Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v6, 0x2

    .line 282
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 283
    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->leftS:I

    if-ltz v1, :cond_3f

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrView;->playing()Z

    move-result v1

    if-eqz v1, :cond_3f

    .line 284
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "%d:%02d "

    new-array v3, v6, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget v5, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->leftS:I

    div-int/lit8 v5, v5, 0x3c

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget v5, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->leftS:I

    rem-int/lit8 v5, v5, 0x3c

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u043e\u0441\u0442\u0430\u0432\u0430\u0442"

    const-string v3, "left"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 286
    :cond_3f
    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->score:I

    if-lez v1, :cond_5f

    .line 287
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_4e

    const-string v1, "  \u00b7  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 288
    :cond_4e
    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->score:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0442."

    const-string v3, " pts"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 290
    :cond_5f
    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->combo:I

    if-le v1, v6, :cond_7a

    .line 291
    const-string v1, "  \u00b7  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u0441\u0435\u0440\u0438\u044f "

    const-string v3, "combo "

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->combo:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 293
    :cond_7a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static open(Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 71
    if-nez p0, :cond_3

    .line 79
    :goto_2
    return-void

    .line 75
    :cond_3
    :try_start_3
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->build(Landroid/app/Activity;)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_6} :catch_7

    goto :goto_2

    .line 76
    :catch_7
    move-exception v0

    .line 77
    const-string v1, "VrCoachScreen.open"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2
.end method

.method private static refreshNow()V
    .registers 9

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x4

    const/4 v1, 0x0

    .line 229
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->isShown()Z

    move-result v0

    if-nez v0, :cond_a

    .line 260
    :goto_9
    return-void

    .line 232
    :cond_a
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->view()Lcom/isaigu/gymapp/wearable/vr/VrView;

    move-result-object v5

    .line 233
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 234
    iget-object v4, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->badge:Landroid/widget/TextView;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 235
    if-nez v5, :cond_10b

    .line 236
    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->badge:Landroid/widget/TextView;

    const-string v4, "\u041d\u044f\u043c\u0430 \u0432\u0440\u044a\u0437\u043a\u0430"

    const-string v6, "Not linked"

    invoke-static {v4, v6}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    invoke-static {v0, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->setBadge(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 237
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->state:Landroid/widget/TextView;

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isLinked()Z

    move-result v0

    if-eqz v0, :cond_101

    const-string v0, "\u041e\u0447\u0438\u043b\u0430\u0442\u0430 \u0441\u0430 \u0441\u0432\u044a\u0440\u0437\u0430\u043d\u0438 \u2014 \u0438\u0433\u0440\u0430\u0442\u0430 \u043d\u0435 \u043f\u0440\u0430\u0449\u0430 \u043a\u0430\u0440\u0442\u0438\u043d\u0430"

    const-string v6, "Headset linked \u2014 the game sends no picture"

    invoke-static {v0, v6}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_36
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 239
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->numbers:Landroid/widget/TextView;

    const-string v4, ""

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 245
    :goto_40
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->emsRunning()Z

    move-result v4

    .line 246
    sget-object v6, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->emsStop:Landroid/widget/TextView;

    if-eqz v4, :cond_141

    move v0, v1

    :goto_49
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 247
    sget-object v6, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->emsStart:Landroid/widget/TextView;

    if-eqz v4, :cond_144

    move v0, v2

    :goto_51
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 248
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->ceiling()I

    move-result v4

    .line 249
    sget-object v6, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->ceiling:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    if-ltz v4, :cond_147

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, "%"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_6f
    const-string v7, "\u0442\u0430\u0432\u0430\u043d"

    const-string v8, "ceiling"

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v0, v7}, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->ceiling:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    iget-object v6, v0, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    if-ltz v4, :cond_14b

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_82
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 251
    sget-object v6, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->ceilingHint:Landroid/widget/TextView;

    if-ltz v4, :cond_150

    .line 252
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0423\u0434\u0430\u0440\u0438\u0442\u0435 \u0432 \u0438\u0433\u0440\u0430\u0442\u0430 \u0434\u0432\u0438\u0436\u0430\u0442 \u0441\u0438\u043b\u0430\u0442\u0430 \u0434\u043e \u0442\u0430\u0432\u0430\u043d\u0430 \u00b7 \u0441\u0435\u0433\u0430 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->liveApplied()I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "%"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Hits in the game move the strength up to the ceiling \u00b7 now "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 253
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->liveApplied()I

    move-result v7

    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "%"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 252
    invoke-static {v0, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 251
    :goto_cf
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 255
    if-eqz v5, :cond_15a

    invoke-virtual {v5}, Lcom/isaigu/gymapp/wearable/vr/VrView;->playing()Z

    move-result v0

    if-eqz v0, :cond_15a

    move v4, v3

    .line 256
    :goto_db
    if-eqz v5, :cond_15c

    invoke-virtual {v5}, Lcom/isaigu/gymapp/wearable/vr/VrView;->paused()Z

    move-result v0

    if-eqz v0, :cond_15c

    move v0, v3

    .line 257
    :goto_e4
    sget-object v5, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gStart:Landroid/widget/TextView;

    if-nez v4, :cond_15e

    if-nez v0, :cond_15e

    move v3, v1

    :goto_eb
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 258
    sget-object v5, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gPause:Landroid/widget/TextView;

    if-eqz v4, :cond_160

    if-nez v0, :cond_160

    move v3, v1

    :goto_f5
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 259
    sget-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gResume:Landroid/widget/TextView;

    if-eqz v0, :cond_162

    :goto_fc
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_9

    .line 238
    :cond_101
    const-string v0, "\u0427\u0430\u043a\u0430 XEMS Studio"

    const-string v6, "Waiting for XEMS Studio"

    invoke-static {v0, v6}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_36

    .line 241
    :cond_10b
    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->badge:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u25cf "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "\u041d\u0430 \u0436\u0438\u0432\u043e"

    const-string v7, "Live"

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    invoke-static {v0, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->setBadge(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 242
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->state:Landroid/widget/TextView;

    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->stateText(Lcom/isaigu/gymapp/wearable/vr/VrView;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 243
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->numbers:Landroid/widget/TextView;

    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->numbersText(Lcom/isaigu/gymapp/wearable/vr/VrView;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_40

    :cond_141
    move v0, v2

    .line 246
    goto/16 :goto_49

    :cond_144
    move v0, v1

    .line 247
    goto/16 :goto_51

    .line 249
    :cond_147
    const-string v0, "\u2014"

    goto/16 :goto_6f

    .line 250
    :cond_14b
    const v0, 0x3ee66666    # 0.45f

    goto/16 :goto_82

    .line 254
    :cond_150
    const-string v0, "\u0422\u0430\u0432\u0430\u043d\u044a\u0442 \u0441\u0435 \u043c\u0435\u043d\u0438, \u0434\u043e\u043a\u0430\u0442\u043e \u0438\u0433\u0440\u0430\u0442\u0430 \u0432\u043e\u0434\u0438 \u0441\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u043f\u0443\u0441\u043d\u0430\u0442 \u0440\u0435\u0434"

    const-string v4, "The ceiling changes while the game drives a running row"

    invoke-static {v0, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_cf

    :cond_15a
    move v4, v1

    .line 255
    goto :goto_db

    :cond_15c
    move v0, v1

    .line 256
    goto :goto_e4

    :cond_15e
    move v3, v2

    .line 257
    goto :goto_eb

    :cond_160
    move v3, v2

    .line 258
    goto :goto_f5

    :cond_162
    move v1, v2

    .line 259
    goto :goto_fc
.end method

.method private static small(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;
    .registers 5

    .prologue
    .line 215
    const/4 v0, 0x2

    invoke-static {p0, p1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 216
    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    invoke-direct {v1, p2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 217
    return-object v0
.end method

.method static stateText(Lcom/isaigu/gymapp/wearable/vr/VrView;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 263
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrView;->paused()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u275a\u275a \u041f\u0430\u0443\u0437\u0430"

    const-string v2, "\u275a\u275a Paused"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u043d\u0438\u0432\u043e "

    const-string v2, "level "

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 277
    :goto_33
    return-object v0

    .line 266
    :cond_34
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->st:I

    packed-switch v0, :pswitch_data_80

    .line 277
    const-string v0, "\u0412 \u043c\u0435\u043d\u044e\u0442\u043e"

    const-string v1, "In the menu"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_33

    .line 268
    :pswitch_42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u25b6 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u0418\u0433\u0440\u0430\u0435 \u00b7 \u043d\u0438\u0432\u043e "

    const-string v2, "Playing \u00b7 level "

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_33

    .line 270
    :pswitch_64
    const-string v0, "\u0411\u0440\u043e\u0438 \u0434\u043e \u0441\u0442\u0430\u0440\u0442\u0430"

    const-string v1, "Counting down"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_33

    .line 273
    :pswitch_6d
    const-string v0, "\u0423\u0447\u0438 \u043f\u0440\u0430\u0432\u0438\u043b\u0430\u0442\u0430"

    const-string v1, "Learning the rules"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_33

    .line 275
    :pswitch_76
    const-string v0, "\u0420\u0435\u0437\u0443\u043b\u0442\u0430\u0442 \u043e\u0442 \u043d\u0438\u0432\u043e\u0442\u043e"

    const-string v1, "Level result"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_33

    .line 266
    nop

    :pswitch_data_80
    .packed-switch 0x2
        :pswitch_6d
        :pswitch_6d
        :pswitch_64
        :pswitch_42
        :pswitch_76
    .end packed-switch
.end method

.method private static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 330
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/widget/XemsLang;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
