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

.field private static boxBig:Landroid/widget/TextView;

.field private static boxCue:Landroid/widget/TextView;

.field private static boxPace:Landroid/widget/TextView;

.field private static boxSec:Landroid/widget/LinearLayout;

.field private static boxTaken:Landroid/widget/TextView;

.field private static ceiling:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

.field private static ceilingHint:Landroid/widget/TextView;

.field private static emsStart:Landroid/widget/TextView;

.field private static emsStop:Landroid/widget/TextView;

.field private static gPause:Landroid/widget/TextView;

.field private static gResume:Landroid/widget/TextView;

.field private static gStart:Landroid/widget/TextView;

.field private static gameSec:Landroid/widget/LinearLayout;

.field private static middleBtn:Landroid/view/View;

.field private static numbers:Landroid/widget/TextView;

.field private static placeHint:Landroid/widget/TextView;

.field private static refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;

.field private static saySec:Landroid/widget/LinearLayout;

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

    .line 406
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$ClearSent;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$ClearSent;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->CLEAR_SENT:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$ClearSent;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 73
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

.method static synthetic access$100()Landroid/widget/TextView;
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxCue:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1000()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1102(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .registers 1

    .prologue
    .line 33
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxSec:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$200()Landroid/app/Activity;
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$300(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 33
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 33
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->flashCue(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 33
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->flashSent(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600()Lcom/isaigu/gymapp/wearable/vr/VrTwinView;
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->twin:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    return-object v0
.end method

.method static synthetic access$602(Lcom/isaigu/gymapp/wearable/vr/VrTwinView;)Lcom/isaigu/gymapp/wearable/vr/VrTwinView;
    .registers 1

    .prologue
    .line 33
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->twin:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    return-object p0
.end method

.method static synthetic access$700()Lcom/isaigu/gymapp/widget/XemsUi$Shell;
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    return-object v0
.end method

.method static synthetic access$702(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)Lcom/isaigu/gymapp/widget/XemsUi$Shell;
    .registers 1

    .prologue
    .line 33
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    return-object p0
.end method

.method static synthetic access$800()V
    .registers 0

    .prologue
    .line 33
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refreshNow()V

    return-void
.end method

.method static synthetic access$900()Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;

    return-object v0
.end method

.method static synthetic access$902(Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;)Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;
    .registers 1

    .prologue
    .line 33
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;

    return-object p0
.end method

.method private static boxSection(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .registers 11

    .prologue
    const/4 v9, 0x4

    const/4 v8, 0x1

    const/4 v7, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    .line 237
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 238
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 239
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 240
    const-string v2, "\u0420\u0443\u043d\u0434\u044a\u0442"

    const-string v3, "The round"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    const-string v2, "\u21ba \u041d\u043e\u0432 \u0440\u0443\u043d\u0434"

    const-string v3, "\u21ba New round"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v3, -0xa39440

    invoke-static {p0, v2, v5, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v2

    .line 243
    new-instance v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    const/16 v4, 0x11

    invoke-direct {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 244
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 245
    const/16 v2, 0xe

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 246
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 247
    const/16 v2, 0x50

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 248
    const-string v2, ""

    const/high16 v3, 0x41d00000    # 26.0f

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {p0, v2, v3, v4, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxBig:Landroid/widget/TextView;

    .line 249
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxBig:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 250
    const-string v2, ""

    const/high16 v3, 0x41700000    # 15.0f

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {p0, v2, v3, v4, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxPace:Landroid/widget/TextView;

    .line 251
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxPace:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 252
    invoke-static {p0, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    const-string v1, ""

    const/high16 v2, 0x41600000    # 14.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {p0, v1, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    sput-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxTaken:Landroid/widget/TextView;

    .line 254
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxTaken:Landroid/widget/TextView;

    const/4 v2, 0x2

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 256
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 257
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 258
    const-string v2, "\u0421\u0438\u0433\u043d\u0430\u043b \u0432 \u0440\u044a\u043a\u0430\u0442\u0430 (\u0432\u0438\u0431\u0440\u0438\u0440\u0430)"

    const-string v3, "Cue in the hand (vibrates)"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 260
    const-string v2, ""

    const/high16 v3, 0x41480000    # 12.5f

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    invoke-static {p0, v2, v3, v4, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxCue:Landroid/widget/TextView;

    .line 261
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxCue:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 262
    const/16 v2, 0xe

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 263
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 264
    const-string v2, "\ud83d\udcf3 \u041b\u044f\u0432\u0430"

    const-string v3, "\ud83d\udcf3 Left"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x12

    invoke-static {p0, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->small(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v6, v5, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 265
    const-string v2, "\ud83d\udcf3\ud83d\udcf3 \u0414\u0432\u0435\u0442\u0435"

    const-string v3, "\ud83d\udcf3\ud83d\udcf3 Both"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x14

    invoke-static {p0, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->small(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x8

    invoke-static {v6, v3, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 266
    const-string v2, "\ud83d\udcf3 \u0414\u044f\u0441\u043d\u0430"

    const-string v3, "\ud83d\udcf3 Right"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x13

    invoke-static {p0, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->small(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x8

    invoke-static {v6, v3, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 267
    const/4 v2, 0x6

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 268
    const-string v1, "\u0423\u0433\u043e\u0432\u043e\u0440\u0435\u0442\u0435 \u0437\u043d\u0430\u043a\u0430 \u043f\u0440\u0435\u0434\u0438 \u0440\u0443\u043d\u0434\u0430: \u043b\u044f\u0432\u0430 / \u0434\u044f\u0441\u043d\u0430 = \u0443\u0434\u0430\u0440\u0438 \u0441 \u043d\u0435\u044f, \u0434\u0432\u0435\u0442\u0435 = \u0433\u0430\u0440\u0434 \u0438 \u043d\u0430\u0437\u0430\u0434"

    const-string v2, "Agree on it before the round: left / right = punch with it, both = guard up and step back"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41400000    # 12.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    invoke-static {p0, v1, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 270
    invoke-static {p0, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 268
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    const-string v1, "\ud83d\udc4a \u0423\u0434\u0430\u0440 \u0432\u044a\u0432 VR \u2014 \u0441\u0438\u043b\u0430 \u0438 \u0443\u0441\u0435\u0449\u0430\u043d\u0435"

    const-string v2, "\ud83d\udc4a VR hit \u2014 strength and feel"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x15

    invoke-static {p0, v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->small(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 272
    const/16 v2, 0xa

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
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

    .line 92
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->isShown()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 230
    :goto_d
    return-void

    .line 95
    :cond_e
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->activity:Landroid/app/Activity;

    .line 96
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->load(Landroid/content/Context;)V

    .line 97
    const-string v0, "\u041f\u0443\u043b\u0442 VR"

    const-string v3, "VR coach"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, ""

    const/16 v4, 0x640

    invoke-static {p0, v0, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v5

    .line 98
    sput-object v5, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 99
    invoke-static {v5}, Lcom/isaigu/gymapp/widget/XemsUi;->fullScreen(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    .line 100
    iget-object v0, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->info:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 101
    iget-object v0, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->info:Landroid/widget/TextView;

    new-instance v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    invoke-direct {v3, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 102
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 103
    int-to-float v0, v0

    const v3, 0x3f3d70a4    # 0.74f

    mul-float/2addr v0, v3

    float-to-int v0, v0

    .line 105
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 106
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 109
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 110
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 111
    const/16 v7, 0x10

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 112
    const-string v7, ""

    const/high16 v8, 0x41b00000    # 22.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {p0, v7, v8, v9, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    sput-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->state:Landroid/widget/TextView;

    .line 113
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->state:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v1, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    const-string v7, ""

    const/high16 v8, 0x41600000    # 14.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {p0, v7, v8, v9, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    sput-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->numbers:Landroid/widget/TextView;

    .line 115
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->numbers:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 116
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 117
    new-instance v4, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    invoke-direct {v4, p0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;-><init>(Landroid/content/Context;Z)V

    sput-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->twin:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    .line 118
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v4, v7, v1, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 119
    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {p0, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 120
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->twin:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    invoke-virtual {v3, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const v7, 0x3faccccd    # 1.35f

    invoke-direct {v4, v1, v0, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 125
    invoke-virtual {v3, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 126
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 127
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 128
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v1, v0, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 129
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 130
    invoke-virtual {v6, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    const-string v0, "\u041a\u043e\u0441\u0442\u044e\u043c"

    const-string v3, "Suit"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 134
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 135
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 136
    const-string v7, "\u275a\u275a \u0421\u043f\u0440\u0438 \u0415\u041c\u0421"

    const-string v8, "\u275a\u275a Stop EMS"

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x4

    invoke-static {p0, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v7

    sput-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->emsStop:Landroid/widget/TextView;

    .line 137
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->emsStop:Landroid/widget/TextView;

    new-instance v8, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    invoke-direct {v8, v11}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 138
    const-string v7, "\u25b6 \u041f\u0443\u0441\u043d\u0438 \u0415\u041c\u0421"

    const-string v8, "\u25b6 Start EMS"

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v7, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v7

    sput-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->emsStart:Landroid/widget/TextView;

    .line 139
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->emsStart:Landroid/widget/TextView;

    new-instance v8, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    invoke-direct {v8, v11}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->emsStop:Landroid/widget/TextView;

    invoke-virtual {v3, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 141
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->emsStart:Landroid/widget/TextView;

    invoke-virtual {v3, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 142
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v1, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    const-string v3, "\u2014"

    const-string v7, "\u0442\u0430\u0432\u0430\u043d"

    const-string v8, "ceiling"

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x41a00000    # 20.0f

    new-instance v9, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Step;

    invoke-direct {v9}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Step;-><init>()V

    invoke-static {p0, v3, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->stepper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FLcom/isaigu/gymapp/widget/XemsUi$OnStep;)Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v3

    sput-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->ceiling:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    .line 144
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 145
    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {p0, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 146
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->ceiling:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    iget-object v7, v7, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    const/4 v3, 0x6

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    const-string v0, ""

    const/high16 v3, 0x41400000    # 12.0f

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    invoke-static {p0, v0, v3, v7, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->ceilingHint:Landroid/widget/TextView;

    .line 149
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->ceilingHint:Landroid/widget/TextView;

    const/4 v3, 0x4

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxSection(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxSec:Landroid/widget/LinearLayout;

    .line 152
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxSec:Landroid/widget/LinearLayout;

    invoke-static {p0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gameSec:Landroid/widget/LinearLayout;

    .line 155
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gameSec:Landroid/widget/LinearLayout;

    invoke-static {p0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gameSec:Landroid/widget/LinearLayout;

    const-string v3, "\u0418\u0433\u0440\u0430\u0442\u0430"

    const-string v7, "The game"

    invoke-static {v3, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    const/16 v7, 0xe

    invoke-static {p0, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 157
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 158
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 159
    const-string v7, "\u25b6 \u0421\u0442\u0430\u0440\u0442"

    const-string v8, "\u25b6 Start"

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v7, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v7

    sput-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gStart:Landroid/widget/TextView;

    .line 160
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gStart:Landroid/widget/TextView;

    new-instance v8, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    const/4 v9, 0x2

    invoke-direct {v8, v9}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    const-string v7, "\u275a\u275a \u041f\u0430\u0443\u0437\u0430"

    const-string v8, "\u275a\u275a Pause"

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x2

    invoke-static {p0, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v7

    sput-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gPause:Landroid/widget/TextView;

    .line 162
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gPause:Landroid/widget/TextView;

    new-instance v8, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    const/4 v9, 0x3

    invoke-direct {v8, v9}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 163
    const-string v7, "\u25b6 \u041f\u0440\u043e\u0434\u044a\u043b\u0436\u0438"

    const-string v8, "\u25b6 Go on"

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v7, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v7

    sput-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gResume:Landroid/widget/TextView;

    .line 164
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gResume:Landroid/widget/TextView;

    new-instance v8, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    const/4 v9, 0x4

    invoke-direct {v8, v9}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 165
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gStart:Landroid/widget/TextView;

    invoke-virtual {v3, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 166
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gPause:Landroid/widget/TextView;

    invoke-virtual {v3, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 167
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gResume:Landroid/widget/TextView;

    invoke-virtual {v3, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 168
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const v8, 0x3fa66666    # 1.3f

    invoke-direct {v7, v1, v12, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    const-string v3, "\u041d\u0438\u0432\u043e \u2212"

    const-string v7, "Level \u2212"

    invoke-static {v3, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x5

    invoke-static {p0, v3, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->small(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v10, v2, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    const-string v3, "\u041d\u0438\u0432\u043e +"

    const-string v7, "Level +"

    invoke-static {v3, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x6

    invoke-static {p0, v3, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->small(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v10, v2, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    const-string v3, "\u25a0 \u041a\u0440\u0430\u0439"

    const-string v7, "\u25a0 Finish"

    invoke-static {v3, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x7

    invoke-static {p0, v3, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->small(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v10, v2, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    sget-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gameSec:Landroid/widget/LinearLayout;

    const/4 v7, 0x6

    invoke-static {p0, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v3, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    new-array v0, v11, [Landroid/widget/LinearLayout;

    .line 174
    sget-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gameSec:Landroid/widget/LinearLayout;

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->chipRow(Landroid/content/Context;[Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;

    move-result-object v7

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v3, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    aget-object v3, v0, v1

    const-string v7, "\u23ed \u041f\u0440\u0435\u0441\u043a\u043e\u0447\u0438 \u043e\u0431\u044f\u0441\u043d\u0435\u043d\u0438\u0435\u0442\u043e"

    const-string v8, "\u23ed Skip the explanation"

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v3, v7, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->chip(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 176
    aget-object v3, v0, v1

    const-string v7, "? \u041f\u043e\u043a\u0430\u0436\u0438 \u043e\u0431\u044f\u0441\u043d\u0435\u043d\u0438\u0435\u0442\u043e"

    const-string v8, "? Show the explanation"

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x9

    invoke-static {p0, v3, v7, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->chip(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 177
    aget-object v3, v0, v1

    const-string v7, "\u266b \u0414\u0440\u0443\u0433\u0430 \u043f\u0435\u0441\u0435\u043d"

    const-string v8, "\u266b Next song"

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xa

    invoke-static {p0, v3, v7, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->chip(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 178
    aget-object v0, v0, v1

    const-string v3, "\u21bb \u0414\u0440\u0443\u0433\u0430 \u0437\u0430\u043b\u0430"

    const-string v7, "\u21bb Next room"

    invoke-static {v3, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v7, 0xb

    invoke-static {p0, v0, v3, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->chip(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 180
    const-string v0, "\u041f\u043e\u0441\u043e\u043a\u0430 \u0438 \u043c\u044f\u0441\u0442\u043e"

    const-string v3, "Direction and place"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v3, 0xe

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 182
    const-string v3, "\u2316 \u0426\u0435\u043d\u0442\u0440\u0438\u0440\u0430\u0439"

    const-string v7, "\u2316 Centre"

    invoke-static {v3, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v7, 0xc

    invoke-static {p0, v3, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->small(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v10, v1, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 183
    const-string v3, "\u25ce \u0412\u044a\u0440\u043d\u0438 \u0432 \u0441\u0440\u0435\u0434\u0430\u0442\u0430"

    const-string v7, "\u25ce Back to the middle"

    invoke-static {v3, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v7, 0xd

    invoke-static {p0, v3, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->small(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    sput-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->middleBtn:Landroid/view/View;

    .line 184
    sget-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->middleBtn:Landroid/view/View;

    invoke-static {v10, v2, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    const/4 v3, 0x6

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    const-string v0, ""

    const/high16 v3, 0x41400000    # 12.0f

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    invoke-static {p0, v0, v3, v7, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->placeHint:Landroid/widget/TextView;

    .line 187
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->placeHint:Landroid/widget/TextView;

    const/4 v3, 0x4

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->saySec:Landroid/widget/LinearLayout;

    .line 190
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->saySec:Landroid/widget/LinearLayout;

    invoke-static {p0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 193
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 194
    const-string v3, "\u041a\u0430\u0436\u0438 \u043c\u0443 (\u043f\u0440\u0435\u0434 \u043e\u0447\u0438\u0442\u0435)"

    const-string v4, "Tell them (in front of the eyes)"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v1, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 196
    const-string v3, ""

    const/high16 v4, 0x41480000    # 12.5f

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    invoke-static {p0, v3, v4, v7, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    sput-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->sent:Landroid/widget/TextView;

    .line 197
    sget-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->sent:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 198
    sget-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->saySec:Landroid/widget/LinearLayout;

    const/16 v4, 0xe

    invoke-static {p0, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 200
    const/4 v0, 0x0

    move v4, v1

    .line 201
    :goto_358
    sget-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->SAY:[[Ljava/lang/String;

    array-length v3, v3

    if-ge v4, v3, :cond_3a1

    .line 202
    rem-int/lit8 v3, v4, 0x2

    if-nez v3, :cond_370

    .line 203
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 204
    if-nez v4, :cond_39d

    move v0, v1

    :goto_368
    invoke-static {p0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v3

    .line 206
    :cond_370
    sget-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->SAY:[[Ljava/lang/String;

    aget-object v3, v3, v4

    aget-object v3, v3, v1

    sget-object v8, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->SAY:[[Ljava/lang/String;

    aget-object v8, v8, v4

    aget-object v8, v8, v11

    invoke-static {v3, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v8, 0x2

    invoke-static {p0, v3, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v8

    .line 207
    new-instance v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Say;

    invoke-direct {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Say;-><init>(I)V

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 208
    rem-int/lit8 v3, v4, 0x2

    if-nez v3, :cond_39f

    move v3, v1

    :goto_392
    invoke-static {v10, v3, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 201
    add-int/lit8 v3, v4, 0x1

    move v4, v3

    goto :goto_358

    :cond_39d
    move v0, v2

    .line 204
    goto :goto_368

    :cond_39f
    move v3, v2

    .line 208
    goto :goto_392

    .line 210
    :cond_3a1
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->saySec:Landroid/widget/LinearLayout;

    const/4 v2, 0x6

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    iget-object v0, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    const/4 v2, 0x2

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    const-string v0, "\ud83d\udcfa \u041a\u0430\u0440\u0442\u0438\u043d\u0430 \u043e\u0442 \u043e\u0447\u0438\u0442\u0435"

    const-string v2, "\ud83d\udcfa The client\'s own view"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x3

    invoke-static {p0, v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 215
    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    const/16 v3, 0xe

    invoke-direct {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 216
    iget-object v2, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 217
    const-string v0, "\u2699 VR \u0445\u0430\u043f\u0442\u0438\u043a\u0430"

    const-string v2, "\u2699 VR haptics"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x3

    invoke-static {p0, v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 218
    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    const/16 v3, 0xf

    invoke-direct {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 219
    iget-object v2, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 220
    iget-object v0, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    const-string v0, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v2, "Done"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 222
    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    const/16 v2, 0x10

    invoke-direct {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 223
    iget-object v1, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x43480000    # 200.0f

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v3, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    iget-object v0, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Dismiss;

    invoke-direct {v1, v5}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Dismiss;-><init>(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 226
    iget-object v0, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 227
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refreshNow()V

    .line 228
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;

    .line 229
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_d
.end method

.method private static chip(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V
    .registers 6

    .prologue
    .line 283
    const/4 v0, 0x0

    const v1, -0xa39440

    invoke-static {p0, p2, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v0

    .line 284
    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    invoke-direct {v1, p3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 285
    invoke-static {p0, p1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->addChip(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 286
    return-void
.end method

.method static cmd(III)Z
    .registers 5

    .prologue
    .line 435
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->send(IIILjava/lang/String;)Z

    move-result v0

    .line 436
    if-nez v0, :cond_c

    .line 437
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->notLinked(Landroid/content/Context;)V

    .line 439
    :cond_c
    return v0
.end method

.method static cue(II)V
    .registers 5

    .prologue
    .line 417
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->buzz(II)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 418
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u2713 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u0412\u0438\u0431\u0440\u0438\u0440\u0430"

    const-string v2, "Buzzed"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->flashCue(Ljava/lang/String;)V

    .line 423
    :cond_24
    :goto_24
    return-void

    .line 419
    :cond_25
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->activity:Landroid/app/Activity;

    if-eqz v0, :cond_24

    .line 420
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->activity:Landroid/app/Activity;

    const-string v1, "\u041e\u0447\u0438\u043b\u0430\u0442\u0430 \u043d\u0435 \u0441\u0430 \u0441\u0432\u044a\u0440\u0437\u0430\u043d\u0438"

    const-string v2, "The headset is not linked"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 421
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_24
.end method

.method private static flashCue(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 409
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxCue:Landroid/widget/TextView;

    if-eqz v0, :cond_19

    .line 410
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxCue:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 411
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxCue:Landroid/widget/TextView;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->CLEAR_SENT:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$ClearSent;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 412
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxCue:Landroid/widget/TextView;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->CLEAR_SENT:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$ClearSent;

    const-wide/16 v2, 0x9c4

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 414
    :cond_19
    return-void
.end method

.method private static flashSent(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 399
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->sent:Landroid/widget/TextView;

    if-eqz v0, :cond_19

    .line 400
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->sent:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 401
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->sent:Landroid/widget/TextView;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->CLEAR_SENT:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$ClearSent;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 402
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->sent:Landroid/widget/TextView;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->CLEAR_SENT:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$ClearSent;

    const-wide/16 v2, 0x9c4

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 404
    :cond_19
    return-void
.end method

.method public static isShown()Z
    .registers 1

    .prologue
    .line 76
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 77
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
    .line 443
    if-eqz p0, :cond_12

    .line 444
    const-string v0, "\u0418\u0433\u0440\u0430\u0442\u0430 \u043d\u0435 \u0435 \u0441\u0432\u044a\u0440\u0437\u0430\u043d\u0430 \u2014 \u043f\u0443\u0441\u043d\u0438 XEMS Studio \u0432 \u043e\u0447\u0438\u043b\u0430\u0442\u0430"

    const-string v1, "The game is not linked \u2014 start XEMS Studio on the headset"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 445
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 447
    :cond_12
    return-void
.end method

.method private static numbersText(Lcom/isaigu/gymapp/wearable/vr/VrView;)Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v6, 0x2

    .line 384
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 385
    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->leftS:I

    if-ltz v1, :cond_3f

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrView;->playing()Z

    move-result v1

    if-eqz v1, :cond_3f

    .line 386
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

    .line 388
    :cond_3f
    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->score:I

    if-lez v1, :cond_5f

    .line 389
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_4e

    const-string v1, "  \u00b7  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 390
    :cond_4e
    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->score:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0442."

    const-string v3, " pts"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 392
    :cond_5f
    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->combo:I

    if-le v1, v6, :cond_7a

    .line 393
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

    .line 395
    :cond_7a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static open(Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 81
    if-nez p0, :cond_3

    .line 89
    :goto_2
    return-void

    .line 85
    :cond_3
    :try_start_3
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->build(Landroid/app/Activity;)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_6} :catch_7

    goto :goto_2

    .line 86
    :catch_7
    move-exception v0

    .line 87
    const-string v1, "VrCoachScreen.open"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2
.end method

.method private static refreshBox()V
    .registers 7

    .prologue
    .line 347
    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punchL:I

    .line 348
    sget v1, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punchR:I

    .line 349
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxBig:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\ud83d\udc4a "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int v5, v0, v1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u0443\u0434\u0430\u0440\u0430"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\ud83d\udc4a "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int v6, v0, v1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " punches"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "   "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u041b "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u00b7 \u0414 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "L "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " \u00b7 R "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 350
    invoke-static {v4, v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 349
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 351
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBox;->power()I

    move-result v0

    .line 352
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxPace:Landroid/widget/TextView;

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punches()I

    move-result v2

    if-lez v2, :cond_156

    .line 353
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 352
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBox;->perMinute()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/\u043c\u0438\u043d"

    const-string v4, "/min"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 353
    if-ltz v0, :cond_153

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " \u00b7 \u0441\u0438\u043b\u0430 "

    const-string v5, " \u00b7 power "

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "%"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_de
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 352
    :goto_e6
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 354
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxTaken:Landroid/widget/TextView;

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBox;->any()Z

    move-result v0

    if-eqz v0, :cond_159

    .line 355
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041f\u043e\u0435\u0442\u0438: \u0433\u043b\u0430\u0432\u0430 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->head:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 \u0442\u044f\u043b\u043e "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->body:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 \u0432 \u0433\u0430\u0440\u0434\u0430 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lcom/isaigu/gymapp/wearable/vr/VrBox;->blocked:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Taken: head "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/isaigu/gymapp/wearable/vr/VrBox;->head:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 body "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/isaigu/gymapp/wearable/vr/VrBox;->body:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 on the guard "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/isaigu/gymapp/wearable/vr/VrBox;->blocked:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 354
    :goto_14f
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 358
    return-void

    .line 353
    :cond_153
    const-string v0, ""

    goto :goto_de

    :cond_156
    const-string v0, ""

    goto :goto_e6

    .line 357
    :cond_159
    const-string v0, "\u041e\u0449\u0435 \u043d\u044f\u043c\u0430 \u0443\u0434\u0430\u0440\u0438 \u2014 \u0431\u0440\u043e\u044f\u0442 \u0441\u0435 \u043e\u0442 \u0445\u0430\u043f\u0442\u0438\u043a\u0430\u0442\u0430 \u043d\u0430 \u0438\u0433\u0440\u0430\u0442\u0430"

    const-string v2, "No hits yet \u2014 counted from the game\'s haptics"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_14f
.end method

.method private static refreshNow()V
    .registers 10

    .prologue
    const/4 v3, 0x1

    const/16 v5, 0x8

    const/4 v2, 0x4

    const/4 v1, 0x0

    .line 291
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->isShown()Z

    move-result v0

    if-nez v0, :cond_c

    .line 344
    :goto_b
    return-void

    .line 294
    :cond_c
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->view()Lcom/isaigu/gymapp/wearable/vr/VrView;

    move-result-object v6

    .line 295
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 296
    iget-object v4, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->badge:Landroid/widget/TextView;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 297
    if-nez v6, :cond_180

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBox;->active()Z

    move-result v4

    if-eqz v4, :cond_180

    .line 298
    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->badge:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u25cf "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "\u0423\u0434\u0430\u0440\u0438 \u043d\u0430 \u0436\u0438\u0432\u043e"

    const-string v8, "Hits live"

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    invoke-static {v0, v4, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->setBadge(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 299
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->state:Landroid/widget/TextView;

    const-string v4, "\u25b6 \u0411\u043e\u043a\u0441 \u2014 \u0431\u0440\u043e\u044f\u0442 \u0441\u0435 \u0443\u0434\u0430\u0440\u0438\u0442\u0435"

    const-string v7, "\u25b6 Boxing \u2014 hits are counted"

    invoke-static {v4, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 300
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->numbers:Landroid/widget/TextView;

    const-string v4, "\u0431\u0435\u0437 \u0441\u0445\u0435\u043c\u0430: \u0438\u0433\u0440\u0430\u0442\u0430 \u043d\u0435 \u043f\u0440\u0430\u0449\u0430 \u043f\u043e\u0437\u0430"

    const-string v7, "no picture: the game sends no pose"

    invoke-static {v4, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 311
    :goto_5b
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->emsRunning()Z

    move-result v4

    .line 312
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->emsStop:Landroid/widget/TextView;

    if-eqz v4, :cond_1ec

    move v0, v1

    :goto_64
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 313
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->emsStart:Landroid/widget/TextView;

    if-eqz v4, :cond_1ef

    move v0, v2

    :goto_6c
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 314
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->ceiling()I

    move-result v4

    .line 315
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->ceiling:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    if-ltz v4, :cond_1f2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, "%"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_8a
    const-string v8, "\u0442\u0430\u0432\u0430\u043d"

    const-string v9, "ceiling"

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v0, v8}, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 316
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->ceiling:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    iget-object v7, v0, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    if-ltz v4, :cond_1f6

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_9d
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 317
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->ceilingHint:Landroid/widget/TextView;

    if-ltz v4, :cond_1fb

    .line 318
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

    const-string v8, "Hits in the game move the strength up to the ceiling \u00b7 now "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 319
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->liveApplied()I

    move-result v8

    invoke-static {v1, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "%"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 318
    invoke-static {v0, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 317
    :goto_ea
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 321
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrSound;->INSTANCE:Lcom/isaigu/gymapp/wearable/vr/VrSound;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    invoke-virtual {v0, v8, v9}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->active(J)Z

    move-result v0

    if-eqz v0, :cond_11b

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sound()I

    move-result v0

    if-eqz v0, :cond_11b

    .line 322
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->ceilingHint:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\n"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->soundText()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 325
    :cond_11b
    if-eqz v6, :cond_205

    iget-boolean v0, v6, Lcom/isaigu/gymapp/wearable/vr/VrView;->layer:Z

    .line 326
    :goto_11f
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxSec:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_217

    move v4, v1

    :goto_124
    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 327
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gameSec:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_21a

    move v4, v5

    :goto_12c
    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 328
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->saySec:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_21d

    move v4, v5

    :goto_134
    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 329
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->middleBtn:Landroid/view/View;

    if-eqz v0, :cond_220

    :goto_13b
    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    .line 330
    sget-object v5, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->placeHint:Landroid/widget/TextView;

    if-eqz v0, :cond_223

    .line 331
    const-string v4, "\u2316 = \u043a\u0430\u0440\u0442\u0438\u043d\u0430\u0442\u0430 \u0442\u0443\u043a: \u0441\u0440\u0435\u0434\u0430\u0442\u0430 \u0435 \u043a\u044a\u0434\u0435\u0442\u043e \u0441\u0442\u043e\u0438, \u043d\u0430\u043f\u0440\u0435\u0434 \u0435 \u043a\u044a\u0434\u0435\u0442\u043e \u0433\u043b\u0435\u0434\u0430. \u0421\u0430\u043c\u0430\u0442\u0430 \u0438\u0433\u0440\u0430 \u0441\u0435 \u0446\u0435\u043d\u0442\u0440\u0438\u0440\u0430 \u0432 \u043e\u0447\u0438\u043b\u0430\u0442\u0430: \u0437\u0430\u0434\u0440\u044a\u0436 \u0431\u0443\u0442\u043e\u043d\u0430 Meta \u043d\u0430 \u0434\u0435\u0441\u043d\u0438\u044f \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u0435\u0440."

    const-string v7, "\u2316 = the picture here: the middle is where they stand, ahead is where they look. The game itself centres on the headset: hold the Meta button."

    invoke-static {v4, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 330
    :goto_14a
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 336
    if-eqz v0, :cond_152

    .line 337
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refreshBox()V

    .line 339
    :cond_152
    if-eqz v6, :cond_22d

    invoke-virtual {v6}, Lcom/isaigu/gymapp/wearable/vr/VrView;->playing()Z

    move-result v0

    if-eqz v0, :cond_22d

    move v4, v3

    .line 340
    :goto_15b
    if-eqz v6, :cond_230

    invoke-virtual {v6}, Lcom/isaigu/gymapp/wearable/vr/VrView;->paused()Z

    move-result v0

    if-eqz v0, :cond_230

    .line 341
    :goto_163
    sget-object v5, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gStart:Landroid/widget/TextView;

    if-nez v4, :cond_233

    if-nez v3, :cond_233

    move v0, v1

    :goto_16a
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 342
    sget-object v5, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gPause:Landroid/widget/TextView;

    if-eqz v4, :cond_236

    if-nez v3, :cond_236

    move v0, v1

    :goto_174
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 343
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->gResume:Landroid/widget/TextView;

    if-eqz v3, :cond_239

    :goto_17b
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_b

    .line 301
    :cond_180
    if-nez v6, :cond_1b6

    .line 302
    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->badge:Landroid/widget/TextView;

    const-string v4, "\u041d\u044f\u043c\u0430 \u0432\u0440\u044a\u0437\u043a\u0430"

    const-string v7, "Not linked"

    invoke-static {v4, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    invoke-static {v0, v4, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->setBadge(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 303
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->state:Landroid/widget/TextView;

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isLinked()Z

    move-result v0

    if-eqz v0, :cond_1ad

    const-string v0, "\u041e\u0447\u0438\u043b\u0430\u0442\u0430 \u0441\u0430 \u0441\u0432\u044a\u0440\u0437\u0430\u043d\u0438 \u2014 \u0438\u0433\u0440\u0430\u0442\u0430 \u043d\u0435 \u043f\u0440\u0430\u0449\u0430 \u043a\u0430\u0440\u0442\u0438\u043d\u0430"

    const-string v7, "Headset linked \u2014 the game sends no picture"

    invoke-static {v0, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1a1
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 305
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->numbers:Landroid/widget/TextView;

    const-string v4, ""

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_5b

    .line 304
    :cond_1ad
    const-string v0, "\u0427\u0430\u043a\u0430 XEMS Studio"

    const-string v7, "Waiting for XEMS Studio"

    invoke-static {v0, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1a1

    .line 307
    :cond_1b6
    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->badge:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u25cf "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "\u041d\u0430 \u0436\u0438\u0432\u043e"

    const-string v8, "Live"

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    invoke-static {v0, v4, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->setBadge(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 308
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->state:Landroid/widget/TextView;

    invoke-static {v6}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->stateText(Lcom/isaigu/gymapp/wearable/vr/VrView;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 309
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->numbers:Landroid/widget/TextView;

    invoke-static {v6}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->numbersText(Lcom/isaigu/gymapp/wearable/vr/VrView;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_5b

    :cond_1ec
    move v0, v2

    .line 312
    goto/16 :goto_64

    :cond_1ef
    move v0, v1

    .line 313
    goto/16 :goto_6c

    .line 315
    :cond_1f2
    const-string v0, "\u2014"

    goto/16 :goto_8a

    .line 316
    :cond_1f6
    const v0, 0x3ee66666    # 0.45f

    goto/16 :goto_9d

    .line 320
    :cond_1fb
    const-string v0, "\u0422\u0430\u0432\u0430\u043d\u044a\u0442 \u0441\u0435 \u043c\u0435\u043d\u0438, \u0434\u043e\u043a\u0430\u0442\u043e \u0438\u0433\u0440\u0430\u0442\u0430 \u0432\u043e\u0434\u0438 \u0441\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u043f\u0443\u0441\u043d\u0430\u0442 \u0440\u0435\u0434"

    const-string v4, "The ceiling changes while the game drives a running row"

    invoke-static {v0, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_ea

    .line 325
    :cond_205
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBox;->active()Z

    move-result v0

    if-nez v0, :cond_211

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBox;->any()Z

    move-result v0

    if-eqz v0, :cond_214

    :cond_211
    move v0, v3

    goto/16 :goto_11f

    :cond_214
    move v0, v1

    goto/16 :goto_11f

    :cond_217
    move v4, v5

    .line 326
    goto/16 :goto_124

    :cond_21a
    move v4, v1

    .line 327
    goto/16 :goto_12c

    :cond_21d
    move v4, v1

    .line 328
    goto/16 :goto_134

    :cond_220
    move v5, v1

    .line 329
    goto/16 :goto_13b

    .line 334
    :cond_223
    const-string v4, "\u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u043f\u043e\u0434\u0430 \u043d\u0430 \u043a\u0430\u0440\u0442\u0438\u043d\u0430\u0442\u0430 \u2014 \u0442\u0430\u043c \u0441\u0432\u0435\u0442\u0432\u0430 \u0437\u043b\u0430\u0442\u0435\u043d \u043a\u0440\u044a\u0433 \u201e\u0415\u043b\u0430 \u0442\u0443\u043a\u201c"

    const-string v7, "Tap the floor in the picture \u2014 a gold \"come here\" ring lights up there"

    invoke-static {v4, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_14a

    :cond_22d
    move v4, v1

    .line 339
    goto/16 :goto_15b

    :cond_230
    move v3, v1

    .line 340
    goto/16 :goto_163

    :cond_233
    move v0, v2

    .line 341
    goto/16 :goto_16a

    :cond_236
    move v0, v2

    .line 342
    goto/16 :goto_174

    :cond_239
    move v1, v2

    .line 343
    goto/16 :goto_17b
.end method

.method private static small(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;
    .registers 5

    .prologue
    .line 277
    const/4 v0, 0x2

    invoke-static {p0, p1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 278
    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;

    invoke-direct {v1, p2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Click;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 279
    return-object v0
.end method

.method static stateText(Lcom/isaigu/gymapp/wearable/vr/VrView;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 361
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->layer:Z

    if-eqz v0, :cond_2c

    .line 362
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->shortAppName()Ljava/lang/String;

    move-result-object v0

    .line 363
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u25b6 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_23

    :cond_1b
    const-string v0, "\u0418\u0433\u0440\u0430\u0442\u0430 \u0432 \u043e\u0447\u0438\u043b\u0430\u0442\u0430"

    const-string v2, "The headset game"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_23
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 379
    :goto_2b
    return-object v0

    .line 365
    :cond_2c
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrView;->paused()Z

    move-result v0

    if-eqz v0, :cond_60

    .line 366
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

    goto :goto_2b

    .line 368
    :cond_60
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->st:I

    packed-switch v0, :pswitch_data_ac

    .line 379
    const-string v0, "\u0412 \u043c\u0435\u043d\u044e\u0442\u043e"

    const-string v1, "In the menu"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2b

    .line 370
    :pswitch_6e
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

    goto :goto_2b

    .line 372
    :pswitch_90
    const-string v0, "\u0411\u0440\u043e\u0438 \u0434\u043e \u0441\u0442\u0430\u0440\u0442\u0430"

    const-string v1, "Counting down"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2b

    .line 375
    :pswitch_99
    const-string v0, "\u0423\u0447\u0438 \u043f\u0440\u0430\u0432\u0438\u043b\u0430\u0442\u0430"

    const-string v1, "Learning the rules"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2b

    .line 377
    :pswitch_a2
    const-string v0, "\u0420\u0435\u0437\u0443\u043b\u0442\u0430\u0442 \u043e\u0442 \u043d\u0438\u0432\u043e\u0442\u043e"

    const-string v1, "Level result"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2b

    .line 368
    nop

    :pswitch_data_ac
    .packed-switch 0x2
        :pswitch_99
        :pswitch_99
        :pswitch_90
        :pswitch_6e
        :pswitch_a2
    .end packed-switch
.end method

.method private static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 450
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/widget/XemsLang;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
