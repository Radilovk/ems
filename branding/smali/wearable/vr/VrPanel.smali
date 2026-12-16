.class public final Lcom/isaigu/gymapp/wearable/vr/VrPanel;
.super Ljava/lang/Object;
.source "VrPanel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/vr/VrPanel$Refresh;,
        Lcom/isaigu/gymapp/wearable/vr/VrPanel$Click;,
        Lcom/isaigu/gymapp/wearable/vr/VrPanel$Dismiss;,
        Lcom/isaigu/gymapp/wearable/vr/VrPanel$Toggle;,
        Lcom/isaigu/gymapp/wearable/vr/VrPanel$Launch;,
        Lcom/isaigu/gymapp/wearable/vr/VrPanel$OpenHit;,
        Lcom/isaigu/gymapp/wearable/vr/VrPanel$Pick;,
        Lcom/isaigu/gymapp/wearable/vr/VrPanel$SoundStep;,
        Lcom/isaigu/gymapp/wearable/vr/VrPanel$Step;,
        Lcom/isaigu/gymapp/wearable/vr/VrPanel$Chip;
    }
.end annotation


# static fields
.field private static final CHANNEL:[I

.field private static final MAIN:Landroid/os/Handler;

.field private static final REFRESH_MS:J = 0x96L

.field public static final TINT:I = -0xa39440

.field private static activity:Landroid/app/Activity;

.field private static counts:Landroid/widget/TextView;

.field private static feel:Landroid/widget/LinearLayout;

.field private static floorStepper:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

.field private static game:Landroid/widget/TextView;

.field private static hero:Landroid/widget/TextView;

.field private static heroRow:Landroid/view/View;

.field private static heroUnit:Landroid/widget/TextView;

.field private static hsCheer:Landroid/widget/TextView;

.field private static hsGames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;",
            ">;"
        }
    .end annotation
.end field

.field private static hsLine:Landroid/widget/TextView;

.field private static hsPlaying:Ljava/lang/String;

.field private static hsRow:Landroid/widget/LinearLayout;

.field private static hsStrip:Landroid/view/View;

.field private static levelBox:Landroid/view/View;

.field private static levelFill:Landroid/view/View;

.field private static next:Landroid/widget/TextView;

.field private static nudgeStepper:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

.field private static refresh:Lcom/isaigu/gymapp/wearable/vr/VrPanel$Refresh;

.field private static reset:Landroid/widget/TextView;

.field private static shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

.field private static soundLine:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 34
    const/16 v0, 0xa

    new-array v0, v0, [I

    fill-array-data v0, :array_1a

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->CHANNEL:[I

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->MAIN:Landroid/os/Handler;

    .line 61
    const-string v0, ""

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsPlaying:Ljava/lang/String;

    return-void

    .line 34
    nop

    :array_1a
    .array-data 4
        0x3
        0x2
        0x9
        0x8
        0x1
        0x7
        0x6
        0x5
        0x0
        0x4
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/isaigu/gymapp/wearable/vr/VrPanel$Refresh;
    .registers 1

    .prologue
    .line 29
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrPanel$Refresh;

    return-object v0
.end method

.method static synthetic access$002(Lcom/isaigu/gymapp/wearable/vr/VrPanel$Refresh;)Lcom/isaigu/gymapp/wearable/vr/VrPanel$Refresh;
    .registers 1

    .prologue
    .line 29
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrPanel$Refresh;

    return-object p0
.end method

.method static synthetic access$100()V
    .registers 0

    .prologue
    .line 29
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->refreshNow()V

    return-void
.end method

.method static synthetic access$1000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 29
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1100()V
    .registers 0

    .prologue
    .line 29
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->updateReset()V

    return-void
.end method

.method static synthetic access$1200()Lcom/isaigu/gymapp/widget/XemsUi$Stepper;
    .registers 1

    .prologue
    .line 29
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->nudgeStepper:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    return-object v0
.end method

.method static synthetic access$1300()Ljava/lang/String;
    .registers 1

    .prologue
    .line 29
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->nudgeText()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1402(Ljava/util/List;)Ljava/util/List;
    .registers 1

    .prologue
    .line 29
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsGames:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 29
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$300()Lcom/isaigu/gymapp/widget/XemsUi$Shell;
    .registers 1

    .prologue
    .line 29
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    return-object v0
.end method

.method static synthetic access$302(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)Lcom/isaigu/gymapp/widget/XemsUi$Shell;
    .registers 1

    .prologue
    .line 29
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    return-object p0
.end method

.method static synthetic access$402(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .registers 1

    .prologue
    .line 29
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->feel:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$500()Lcom/isaigu/gymapp/widget/XemsUi$Stepper;
    .registers 1

    .prologue
    .line 29
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->floorStepper:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    return-object v0
.end method

.method static synthetic access$502(Lcom/isaigu/gymapp/widget/XemsUi$Stepper;)Lcom/isaigu/gymapp/widget/XemsUi$Stepper;
    .registers 1

    .prologue
    .line 29
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->floorStepper:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    return-object p0
.end method

.method static synthetic access$602(Landroid/view/View;)Landroid/view/View;
    .registers 1

    .prologue
    .line 29
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->heroRow:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$702(Landroid/view/View;)Landroid/view/View;
    .registers 1

    .prologue
    .line 29
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->levelBox:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$800()Landroid/app/Activity;
    .registers 1

    .prologue
    .line 29
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$802(Landroid/app/Activity;)Landroid/app/Activity;
    .registers 1

    .prologue
    .line 29
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$900()V
    .registers 0

    .prologue
    .line 29
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->fillFeel()V

    return-void
.end method

.method private static build(Landroid/app/Activity;)V
    .registers 10

    .prologue
    const/4 v8, 0x3

    const/4 v7, 0x2

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    const/4 v4, 0x0

    .line 127
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    if-eqz v0, :cond_11

    .line 129
    :try_start_a
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_11} :catch_119

    .line 133
    :cond_11
    :goto_11
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->activity:Landroid/app/Activity;

    .line 134
    const-string v0, "VR \u0445\u0430\u043f\u0442\u0438\u043a\u0430"

    const-string v1, "VR haptics"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    const/16 v2, 0x410

    invoke-static {p0, v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v0

    .line 135
    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 136
    iget-object v1, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->info:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 137
    iget-object v1, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->info:Landroid/widget/TextView;

    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Click;

    invoke-direct {v2, v7}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Click;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 140
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 141
    const/16 v2, 0x30

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 142
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->nowColumn(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->feel:Landroid/widget/LinearLayout;

    .line 144
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3fa00000    # 1.25f

    invoke-direct {v2, v4, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 145
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 146
    sget-object v3, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->feel:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    iget-object v2, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    const/4 v3, 0x4

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->fillFeel()V

    .line 150
    const-string v1, "\ud83c\udfae \u041f\u0443\u043b\u0442 VR"

    const-string v2, "\ud83c\udfae VR coach"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 151
    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Click;

    invoke-direct {v2, v8}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Click;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 152
    iget-object v2, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 153
    const-string v1, "\u041f\u043e \u043f\u043e\u0434\u0440\u0430\u0437\u0431\u0438\u0440\u0430\u043d\u0435"

    const-string v2, "Defaults"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    sput-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->reset:Landroid/widget/TextView;

    .line 154
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->reset:Landroid/widget/TextView;

    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Click;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Click;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    iget-object v1, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->reset:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 156
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->updateReset()V

    .line 157
    const-string v1, "\u2713 \u041f\u0430\u0437\u0438 \u0441\u0435 \u0441\u0430\u043c\u043e, \u0437\u0430 \u0432\u0441\u0438\u0447\u043a\u0438 \u043a\u043b\u0438\u0435\u043d\u0442\u0438"

    const-string v2, "\u2713 Saved by itself, for every client"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41480000    # 12.5f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    invoke-static {p0, v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 159
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 160
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v4, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 161
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 162
    iget-object v3, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    const-string v1, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v2, "Done"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 164
    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Click;

    invoke-direct {v2, v4}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Click;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 165
    iget-object v2, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x43480000    # 200.0f

    invoke-static {p0, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    iget-object v1, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Dismiss;

    invoke-direct {v2, v0}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Dismiss;-><init>(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 168
    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 169
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Refresh;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Refresh;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrPanel$Refresh;

    .line 170
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrPanel$Refresh;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 171
    return-void

    .line 130
    :catch_119
    move-exception v0

    goto/16 :goto_11
.end method

.method private static channelNames()[Ljava/lang/String;
    .registers 4

    .prologue
    .line 406
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u041f\u0440\u0430\u0441\u0435\u0446"

    const-string v3, "Calf"

    .line 407
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\u041f\u0440\u0435\u0434\u043d\u043e \u0431\u0435\u0434\u0440\u043e"

    const-string v3, "Front thigh"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "\u0417\u0430\u0434\u043d\u043e \u0431\u0435\u0434\u0440\u043e"

    const-string v3, "Back thigh"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "\u0421\u0435\u0434\u0430\u043b\u0438\u0449\u0435"

    const-string v3, "Glutes"

    .line 408
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "\u041a\u043e\u0440\u0435\u043c"

    const-string v3, "Abs"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "\u041a\u0440\u044a\u0441\u0442"

    const-string v3, "Lower back"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "\u0413\u0440\u044a\u0431"

    const-string v3, "Back"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "\u0422\u0440\u0430\u043f\u0435\u0446"

    const-string v3, "Traps"

    .line 409
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "\u0413\u044a\u0440\u0434\u0438"

    const-string v3, "Chest"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "\u0420\u044a\u0446\u0435"

    const-string v3, "Arms"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 406
    return-object v0
.end method

.method private static fillFeel()V
    .registers 14

    .prologue
    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v9, -0x2

    const/4 v12, 0x1

    const/4 v11, 0x2

    const/4 v1, 0x0

    .line 295
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->activity:Landroid/app/Activity;

    .line 296
    sget-object v5, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->feel:Landroid/widget/LinearLayout;

    .line 297
    if-eqz v4, :cond_e

    if-nez v5, :cond_f

    .line 366
    :cond_e
    :goto_e
    return-void

    .line 300
    :cond_f
    invoke-virtual {v5}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 301
    const-string v0, "\u041f\u0430\u0440\u0430\u043c\u0435\u0442\u0440\u0438 \u043d\u0430 \u0443\u0434\u0430\u0440\u0430: \u0441\u0438\u043b\u0430, \u0447\u0435\u0441\u0442\u043e\u0442\u0430, \u0434\u044a\u043b\u0431\u043e\u0447\u0438\u043d\u0430, Mastogo \u203a"

    const-string v2, "Hit parameters: strength, frequency, depth, Mastogo \u203a"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 303
    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel$OpenHit;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$OpenHit;-><init>()V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 304
    const/16 v2, 0xe

    invoke-static {v4, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 307
    const-string v0, "\ud83d\udd0a \u0417\u0432\u0443\u043a\u044a\u0442 \u043e\u0442 \u043e\u0447\u0438\u043b\u0430\u0442\u0430 \u0432 \u043a\u043e\u0441\u0442\u044e\u043c\u0430"

    const-string v2, "\ud83d\udd0a The headset\'s sound in the suit"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 308
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "\u0418\u0437\u043a\u043b."

    const-string v3, "Off"

    .line 309
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v2, "\u0420\u0438\u0442\u044a\u043c"

    const-string v3, "Rhythm"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v12

    const-string v2, "\u0420\u0438\u0442\u044a\u043c + \u0430\u043a\u0446\u0435\u043d\u0442\u0438"

    const-string v3, "Rhythm + accents"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v11

    .line 310
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sound()I

    move-result v2

    new-instance v3, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Pick;

    invoke-direct {v3, v11}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Pick;-><init>(I)V

    .line 308
    invoke-static {v4, v0, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->segmented(Landroid/content/Context;[Ljava/lang/String;ILcom/isaigu/gymapp/widget/XemsUi$OnIndex;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 311
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 312
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 313
    const-string v2, ""

    const/high16 v3, 0x41500000    # 13.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v4, v2, v3, v6, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->soundLine:Landroid/widget/TextView;

    .line 314
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->soundLine:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v9, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 315
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->nudgeText()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u2212 \u043f\u043e-\u0440\u0430\u043d\u043e \u00b7 + \u043f\u043e-\u043a\u044a\u0441\u043d\u043e"

    const-string v6, "\u2212 earlier \u00b7 + later"

    invoke-static {v3, v6}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/high16 v6, 0x41900000    # 18.0f

    new-instance v7, Lcom/isaigu/gymapp/wearable/vr/VrPanel$SoundStep;

    invoke-direct {v7}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$SoundStep;-><init>()V

    invoke-static {v4, v2, v3, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->stepper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FLcom/isaigu/gymapp/widget/XemsUi$OnStep;)Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v2

    .line 317
    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->nudgeStepper:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    .line 318
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x43660000    # 230.0f

    invoke-static {v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v3, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 319
    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 320
    iget-object v2, v2, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 321
    const/16 v2, 0x8

    invoke-static {v4, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 323
    const-string v0, "\u041a\u043e\u0438 \u0443\u0434\u0430\u0440\u0438 \u043c\u0438\u043d\u0430\u0432\u0430\u0442"

    const-string v2, "Which hits pass"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0x12

    invoke-static {v4, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 324
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "\u0421\u0430\u043c\u043e \u0441\u0438\u043b\u043d\u0438"

    const-string v3, "Strong only"

    .line 325
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v2, "\u041d\u043e\u0440\u043c\u0430\u043b\u043d\u043e"

    const-string v3, "Normal"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v12

    const-string v2, "\u0412\u0441\u0438\u0447\u043a\u0438"

    const-string v3, "All"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v11

    .line 326
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sensitivity()I

    move-result v2

    new-instance v3, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Pick;

    invoke-direct {v3, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Pick;-><init>(I)V

    .line 324
    invoke-static {v4, v0, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->segmented(Landroid/content/Context;[Ljava/lang/String;ILcom/isaigu/gymapp/widget/XemsUi$OnIndex;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 328
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 329
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 330
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 331
    const-string v3, "\u041d\u0430\u0439-\u0441\u043b\u0430\u0431 \u0443\u0434\u0430\u0440"

    const-string v6, "Weakest hit"

    invoke-static {v3, v6}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 332
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->floorPercent()I

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "%"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v6, "\u043e\u0442 \u0441\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u0442\u0440\u0435\u043d\u044c\u043e\u0440\u0430"

    const-string v7, "of the trainer\'s strength"

    .line 333
    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x41b00000    # 22.0f

    new-instance v8, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Step;

    invoke-direct {v8}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Step;-><init>()V

    .line 332
    invoke-static {v4, v3, v6, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->stepper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FLcom/isaigu/gymapp/widget/XemsUi$OnStep;)Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v3

    .line 334
    iget-object v6, v3, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 335
    sput-object v3, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->floorStepper:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    .line 336
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v9, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 337
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 338
    const-string v3, "\u0421\u043f\u0430\u0434\u0430\u043d\u0435"

    const-string v6, "Fall"

    invoke-static {v3, v6}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 339
    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    const-string v6, "\u0420\u044f\u0437\u043a\u043e"

    const-string v7, "Sharp"

    .line 340
    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v1

    const-string v6, "\u0421\u0440\u0435\u0434\u043d\u043e"

    const-string v7, "Medium"

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v12

    const-string v6, "\u041c\u0435\u043a\u043e"

    const-string v7, "Soft"

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v11

    .line 341
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->smoothIndex()I

    move-result v6

    new-instance v7, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Pick;

    invoke-direct {v7, v12}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Pick;-><init>(I)V

    .line 339
    invoke-static {v4, v3, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->segmented(Landroid/content/Context;[Ljava/lang/String;ILcom/isaigu/gymapp/widget/XemsUi$OnIndex;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 342
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const v6, 0x3f99999a    # 1.2f

    invoke-direct {v3, v1, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 343
    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 344
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 345
    const/16 v2, 0x12

    invoke-static {v4, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 347
    const-string v0, "\u041f\u043e\u0447\u0438\u0432\u0430\u0442 \u0432\u044a\u0432 VR"

    const-string v2, "Rest in VR"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0x12

    invoke-static {v4, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 348
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->channelNames()[Ljava/lang/String;

    move-result-object v6

    move v3, v1

    .line 349
    :goto_1db
    if-ge v3, v11, :cond_264

    .line 350
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 351
    mul-int/lit8 v0, v3, 0x5

    move v2, v0

    :goto_1e4
    mul-int/lit8 v0, v3, 0x5

    add-int/lit8 v0, v0, 0x5

    if-ge v2, v0, :cond_252

    .line 352
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->CHANNEL:[I

    aget v8, v0, v2

    .line 353
    invoke-static {v8}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->rests(I)Z

    move-result v9

    .line 354
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v9, :cond_248

    const-string v0, "\u2298 "

    :goto_1fb
    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object v10, v6, v2

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget v10, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    invoke-static {v4, v0, v9, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v9

    .line 355
    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 356
    const/high16 v0, 0x41500000    # 13.0f

    invoke-virtual {v9, v11, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 357
    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {v4, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v10, 0x40800000    # 4.0f

    invoke-static {v4, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v9, v0, v1, v10, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 358
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Chip;

    invoke-direct {v0, v8}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Chip;-><init>(I)V

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 359
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v0, 0x42400000    # 48.0f

    invoke-static {v4, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-direct {v8, v1, v0, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 360
    rem-int/lit8 v0, v2, 0x5

    const/4 v10, 0x4

    if-ne v0, v10, :cond_24b

    move v0, v1

    :goto_23f
    iput v0, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 361
    invoke-virtual {v7, v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 351
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1e4

    .line 354
    :cond_248
    const-string v0, ""

    goto :goto_1fb

    .line 360
    :cond_24b
    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {v4, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    goto :goto_23f

    .line 363
    :cond_252
    if-nez v3, :cond_261

    move v0, v1

    :goto_255
    invoke-static {v4, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v5, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 349
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto/16 :goto_1db

    .line 363
    :cond_261
    const/16 v0, 0x8

    goto :goto_255

    .line 365
    :cond_264
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->updateReset()V

    goto/16 :goto_e
.end method

.method private static headsetCard(Landroid/app/Activity;)Landroid/view/View;
    .registers 8

    .prologue
    const/16 v6, 0x8

    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 232
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->surface(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 233
    const-string v1, ""

    const/high16 v2, 0x41700000    # 15.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {p0, v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    sput-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsLine:Landroid/widget/TextView;

    .line 234
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsLine:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 235
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsLine:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 236
    new-array v1, v4, [Landroid/widget/LinearLayout;

    .line 237
    invoke-static {p0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->chipRow(Landroid/content/Context;[Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsStrip:Landroid/view/View;

    .line 238
    aget-object v1, v1, v5

    sput-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsRow:Landroid/widget/LinearLayout;

    .line 239
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsStrip:Landroid/view/View;

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    const-string v1, ""

    const/high16 v2, 0x41500000    # 13.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {p0, v1, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    sput-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsCheer:Landroid/widget/TextView;

    .line 241
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsCheer:Landroid/widget/TextView;

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    const/4 v1, 0x0

    sput-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsGames:Ljava/util/List;

    .line 243
    const-string v1, ""

    sput-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsPlaying:Ljava/lang/String;

    .line 244
    return-object v0
.end method

.method private static hint()Ljava/lang/String;
    .registers 2

    .prologue
    .line 469
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 470
    const-string v0, "\u0418\u0433\u0440\u0430\u0442\u0430 \u043d\u0435 \u043f\u0438\u043f\u0430 \u0441\u0438\u043b\u0430\u0442\u0430, \u0434\u043e\u043a\u0430\u0442\u043e \u043d\u0435 \u044f \u0432\u043a\u043b\u044e\u0447\u0438\u0448 \u043f\u0430\u043a"

    const-string v1, "The game leaves the strength alone until you switch it on"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 484
    :goto_e
    return-object v0

    .line 472
    :cond_f
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isYieldedToMusic()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 473
    const-string v0, "\u041c\u0443\u0437\u0438\u043a\u0430\u0442\u0430 \u0432\u043e\u0434\u0438 \u0441\u0438\u043b\u0430\u0442\u0430 \u2014 \u0441\u043f\u0440\u0438 \u043f\u043b\u0435\u0439\u044a\u0440\u0430, \u0437\u0430 \u0434\u0430 \u043f\u043e\u0435\u043c\u0435 \u0438\u0433\u0440\u0430\u0442\u0430"

    const-string v1, "Music drives the strength \u2014 stop the player to let the game lead"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    .line 475
    :cond_1e
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isDriving()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 476
    const-string v0, "\u0423\u0434\u0430\u0440\u0438\u0442\u0435 \u0432 \u0438\u0433\u0440\u0430\u0442\u0430 \u0434\u0432\u0438\u0436\u0430\u0442 \u0441\u0438\u043b\u0430\u0442\u0430 \u0434\u043e \u0442\u0430\u0432\u0430\u043d\u0430 \u043d\u0430 \u0442\u0440\u0435\u043d\u044c\u043e\u0440\u0430"

    const-string v1, "Hits in the game move the strength up to the trainer\'s ceiling"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    .line 478
    :cond_2d
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isLinked()Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 479
    const-string v0, "\u041f\u0443\u0441\u043d\u0438 \u0440\u0435\u0434\u0430 \u2014 \u0438\u0433\u0440\u0430\u0442\u0430 \u0449\u0435 \u043f\u043e\u0435\u043c\u0435 \u0441\u0438\u043b\u0430\u0442\u0430"

    const-string v1, "Start the row \u2014 the game takes over the strength"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    .line 481
    :cond_3c
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->isListening()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 482
    const-string v0, "\u041f\u0443\u0441\u043d\u0438 \u043f\u043e\u0434\u0433\u043e\u0442\u0432\u0435\u043d\u0430\u0442\u0430 \u0438\u0433\u0440\u0430 \u0432 \u0448\u043b\u0435\u043c\u0430"

    const-string v1, "Start the prepared game on the headset"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    .line 484
    :cond_4b
    const-string v0, "\u041e\u0442\u0432\u043e\u0440\u0438 \u0435\u043a\u0440\u0430\u043d\u0430 \u201e\u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430\u201c \u2014 \u0442\u0430\u0431\u043b\u0435\u0442\u044a\u0442 \u0441\u043b\u0443\u0448\u0430 \u043e\u0442\u0442\u0430\u043c"

    const-string v1, "Open the Training screen \u2014 the tablet listens there"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e
.end method

.method private static nowColumn(Landroid/app/Activity;)Landroid/view/View;
    .registers 15

    .prologue
    const/high16 v13, 0x41500000    # 13.0f

    const/high16 v12, 0x41400000    # 12.0f

    const v11, -0xa39440

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 175
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 176
    const-string v3, "\u0421\u0435\u0433\u0430"

    const-string v4, "Now"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 178
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->surface(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 179
    const-string v4, ""

    const/high16 v5, 0x41880000    # 17.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {p0, v4, v5, v6, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    sput-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->game:Landroid/widget/TextView;

    .line 180
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->game:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 181
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->game:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 183
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 184
    const/16 v5, 0x50

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 185
    sput-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->heroRow:Landroid/view/View;

    .line 186
    const-string v5, "\u2014"

    const/high16 v6, 0x42400000    # 48.0f

    invoke-static {p0, v5, v6, v11, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    sput-object v5, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hero:Landroid/widget/TextView;

    .line 187
    sget-object v5, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hero:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 188
    const-string v5, ""

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {p0, v5, v13, v6, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    sput-object v5, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->heroUnit:Landroid/widget/TextView;

    .line 189
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 191
    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 192
    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 193
    sget-object v6, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->heroUnit:Landroid/widget/TextView;

    invoke-virtual {v4, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    const/16 v5, 0xa

    invoke-static {p0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 197
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 198
    sput-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->levelBox:Landroid/view/View;

    .line 199
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 200
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    .line 201
    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v8, 0x1e

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v7

    invoke-static {v7, v6, v1, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/FrameLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 202
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    sput-object v7, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->levelFill:Landroid/view/View;

    .line 203
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v9, 0x2

    new-array v9, v9, [I

    const/16 v10, 0xaa

    .line 204
    invoke-static {v11, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v10

    aput v10, v9, v1

    aput v11, v9, v0

    invoke-direct {v7, v8, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 205
    invoke-virtual {v7, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 206
    sget-object v6, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->levelFill:Landroid/view/View;

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 207
    sget-object v6, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->levelFill:Landroid/view/View;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v1, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-static {p0, v12}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 209
    const-string v5, "\u0441\u0438\u043b\u0430 \u043e\u0442 \u0438\u0433\u0440\u0430\u0442\u0430"

    const-string v6, "strength from the game"

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    invoke-static {p0, v5, v12, v6, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 210
    const/4 v6, 0x4

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    const/4 v5, 0x6

    invoke-static {p0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    const-string v4, ""

    const/high16 v5, 0x41800000    # 16.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {p0, v4, v5, v6, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    sput-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->next:Landroid/widget/TextView;

    .line 215
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->next:Landroid/widget/TextView;

    const/4 v5, 0x0

    const v6, 0x3f933333    # 1.15f

    invoke-virtual {v4, v5, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 216
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->next:Landroid/widget/TextView;

    const/16 v5, 0xa

    invoke-static {p0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    const-string v4, ""

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {p0, v4, v13, v5, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    sput-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->counts:Landroid/widget/TextView;

    .line 219
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->counts:Landroid/widget/TextView;

    const/16 v5, 0xc

    invoke-static {p0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 221
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->headsetCard(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v3

    const/16 v4, 0xe

    invoke-static {p0, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 223
    const-string v3, "\u0418\u0433\u0440\u0430\u0442\u0430 \u0443\u043f\u0440\u0430\u0432\u043b\u044f\u0432\u0430 \u0441\u0438\u043b\u0430\u0442\u0430"

    const-string v4, "The game drives the strength"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u0418\u0437\u043a\u043b\u044e\u0447\u0438 \u0437\u0430 \u043c\u043e\u043c\u0435\u043d\u0442 \u2014 \u0440\u0435\u0434\u044a\u0442 \u043f\u0440\u043e\u0434\u044a\u043b\u0436\u0430\u0432\u0430 \u0441\u044a\u0441 \u0441\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u0442\u0440\u0435\u043d\u044c\u043e\u0440\u0430"

    const-string v5, "Switch off for a moment \u2014 the row goes on at the trainer\'s strength"

    .line 224
    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 225
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->isPaused()Z

    move-result v5

    if-nez v5, :cond_167

    :goto_154
    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Toggle;

    invoke-direct {v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Toggle;-><init>()V

    .line 223
    invoke-static {p0, v3, v4, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLcom/isaigu/gymapp/widget/XemsUi$OnToggle;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 226
    const/16 v1, 0xe

    invoke-static {p0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 227
    return-object v2

    :cond_167
    move v0, v1

    .line 225
    goto :goto_154
.end method

.method private static nudgeText()Ljava/lang/String;
    .registers 3

    .prologue
    .line 369
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->nudgeMs()I

    move-result v1

    .line 370
    if-nez v1, :cond_9

    const-string v0, "0 ms"

    :goto_8
    return-object v0

    :cond_9
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-lez v1, :cond_29

    const-string v0, "+"

    :goto_12
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_29
    const-string v0, "\u2212"

    goto :goto_12
.end method

.method static onRemoteChange()V
    .registers 2

    .prologue
    .line 90
    :try_start_0
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 91
    if-eqz v0, :cond_f

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 92
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->fillFeel()V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_10

    .line 97
    :cond_f
    :goto_f
    return-void

    .line 94
    :catch_10
    move-exception v0

    .line 95
    const-string v1, "VrPanel.remote"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_f
.end method

.method public static open(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 67
    if-eqz p0, :cond_c

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->linked()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 68
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->open(Landroid/app/Activity;)V

    .line 72
    :goto_b
    return-void

    .line 71
    :cond_c
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->openSettings(Landroid/app/Activity;)V

    goto :goto_b
.end method

.method public static openSettings(Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 76
    if-nez p0, :cond_3

    .line 85
    :goto_2
    return-void

    .line 80
    :cond_3
    :try_start_3
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->load(Landroid/content/Context;)V

    .line 81
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->build(Landroid/app/Activity;)V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_9} :catch_a

    goto :goto_2

    .line 82
    :catch_a
    move-exception v0

    .line 83
    const-string v1, "VrPanel.open"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2
.end method

.method private static refreshHeadset()V
    .registers 11

    .prologue
    const/16 v3, 0x8

    const v10, -0xa39440

    const/4 v2, 0x0

    .line 248
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsLine:Landroid/widget/TextView;

    if-nez v0, :cond_b

    .line 291
    :goto_a
    return-void

    .line 251
    :cond_b
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->INSTANCE:Lcom/isaigu/gymapp/wearable/vr/VrHeadset;

    .line 252
    invoke-virtual {v4}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->linked()Z

    move-result v5

    .line 253
    invoke-virtual {v4}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->playing()Ljava/lang/String;

    move-result-object v6

    .line 254
    if-nez v5, :cond_9c

    .line 255
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsLine:Landroid/widget/TextView;

    const-string v1, "\u041e\u0447\u0438\u043b\u0430\u0442\u0430: \u043e\u0442\u0432\u043e\u0440\u0438 \u201eXEMS bHaptics \u0441\u043b\u0443\u0448\u0430\u0442\u0435\u043b\u201c \u0432 \u0442\u044f\u0445"

    const-string v7, "Headset: open \"XEMS bHaptics listener\" there"

    invoke-static {v1, v7}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 261
    :goto_24
    invoke-virtual {v4}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->games()Ljava/util/List;

    move-result-object v0

    .line 262
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsGames:Ljava/util/List;

    if-ne v0, v1, :cond_34

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsPlaying:Ljava/lang/String;

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d8

    .line 263
    :cond_34
    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsGames:Ljava/util/List;

    .line 264
    sput-object v6, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsPlaying:Ljava/lang/String;

    .line 265
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 266
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->activity:Landroid/app/Activity;

    .line 267
    const-string v1, "\u2302 \u041d\u0430\u0447\u0430\u043b\u043e"

    const-string v8, "\u2302 Home"

    invoke-static {v1, v8}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1, v2, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v1

    .line 268
    new-instance v8, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Launch;

    const/4 v9, 0x0

    invoke-direct {v8, v9}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Launch;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 269
    sget-object v8, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsRow:Landroid/widget/LinearLayout;

    invoke-static {v7, v8, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->addChip(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 270
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_5d
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;

    .line 271
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v1, v0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;->vr:Z

    if-eqz v1, :cond_d5

    const-string v1, ""

    :goto_74
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;->label:Ljava/lang/String;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;->pkg:Ljava/lang/String;

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    invoke-static {v7, v1, v9, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v1

    .line 272
    new-instance v9, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Launch;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;->pkg:Ljava/lang/String;

    invoke-direct {v9, v0}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Launch;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 273
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsRow:Landroid/widget/LinearLayout;

    invoke-static {v7, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->addChip(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V

    goto :goto_5d

    .line 256
    :cond_9c
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c6

    .line 257
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsLine:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u25b6 \u0418\u0433\u0440\u0430\u0435: "

    const-string v8, "\u25b6 Playing: "

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v4}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->playingLabel()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_24

    .line 259
    :cond_c6
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsLine:Landroid/widget/TextView;

    const-string v1, "\u041e\u0447\u0438\u043b\u0430\u0442\u0430: \u0438\u0437\u0431\u0435\u0440\u0438 \u0438\u0433\u0440\u0430 \u2014 \u043f\u0443\u0441\u043a\u0430 \u0441\u0435 \u043e\u0442 \u0442\u0443\u043a"

    const-string v7, "Headset: pick a game \u2014 it starts from here"

    invoke-static {v1, v7}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_24

    .line 271
    :cond_d5
    const-string v1, "\u25ab "

    goto :goto_74

    .line 276
    :cond_d8
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsStrip:Landroid/view/View;

    if-eqz v5, :cond_150

    move v0, v2

    :goto_dd
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 277
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->lastText()Ljava/lang/String;

    move-result-object v1

    .line 278
    if-eqz v5, :cond_152

    invoke-virtual {v4}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->canLaunch()Z

    move-result v0

    if-nez v0, :cond_152

    .line 279
    const-string v0, "\u041f\u0443\u0441\u043a\u0430\u043d\u0435\u0442\u043e \u0438\u0441\u043a\u0430 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435: \u0438\u043d\u0441\u0442\u0430\u043b\u0438\u0440\u0430\u0439 \u0441\u043b\u0443\u0448\u0430\u0442\u0435\u043b\u044f \u043f\u0430\u043a \u043e\u0442 Launcher-\u0430"

    const-string v4, "Starting needs a permission: reinstall the listener from the Launcher"

    invoke-static {v0, v4}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 281
    :goto_f4
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_19a

    .line 282
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->lastAtMs()J

    move-result-wide v6

    sub-long/2addr v4, v6

    const-wide/32 v6, 0xea60

    div-long/2addr v4, v6

    .line 283
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_155

    const-string v0, ""

    :goto_114
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "\ud83d\udcac "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-wide/16 v6, 0x1

    cmp-long v0, v4, v6

    if-gez v0, :cond_169

    const-string v0, "\u0441\u0435\u0433\u0430"

    const-string v4, "now"

    invoke-static {v0, v4}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 284
    :goto_136
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 289
    :cond_13e
    :goto_13e
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsCheer:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 290
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsCheer:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1d2

    :goto_14b
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_a

    :cond_150
    move v0, v3

    .line 276
    goto :goto_dd

    .line 280
    :cond_152
    const-string v0, ""

    goto :goto_f4

    .line 283
    :cond_155
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, "\n"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_114

    .line 284
    :cond_169
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u043f\u0440\u0435\u0434\u0438 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " \u043c\u0438\u043d"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " min ago"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_136

    .line 285
    :cond_19a
    if-eqz v5, :cond_13e

    .line 286
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1be

    const-string v0, ""

    :goto_1a9
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\ud83d\udcac \u041d\u0430\u0441\u044a\u0440\u0447\u0430\u0432\u0430\u043d\u0435 \u0432 \u043e\u0447\u0438\u043b\u0430\u0442\u0430 \u2014 \u0441\u0430\u043c\u043e, \u0434\u043e\u043a\u0430\u0442\u043e \u043a\u043e\u0441\u0442\u044e\u043c\u044a\u0442 \u0440\u0430\u0431\u043e\u0442\u0438"

    const-string v4, "\ud83d\udcac Encouraging notes in the headset \u2014 by themselves while the suit runs"

    invoke-static {v1, v4}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_13e

    :cond_1be
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1a9

    :cond_1d2
    move v3, v2

    .line 290
    goto/16 :goto_14b
.end method

.method private static refreshNow()V
    .registers 8

    .prologue
    const/4 v2, 0x1

    const/16 v4, 0x8

    const/4 v3, 0x0

    .line 416
    sget-object v5, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 417
    if-eqz v5, :cond_10

    iget-object v0, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_11

    .line 465
    :cond_10
    :goto_10
    return-void

    .line 420
    :cond_11
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tileState()I

    move-result v6

    .line 423
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_15b

    .line 424
    const-string v0, "\u23f8 \u041f\u0430\u0443\u0437\u0430"

    const-string v1, "\u23f8 Paused"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 425
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    .line 436
    :goto_25
    iget-object v7, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->badge:Landroid/widget/TextView;

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 437
    iget-object v7, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->badge:Landroid/widget/TextView;

    invoke-static {v7, v1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->setBadge(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 438
    iget-object v0, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 440
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->game:Landroid/widget/TextView;

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isLinked()Z

    move-result v0

    if-eqz v0, :cond_18b

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->shortAppName()Ljava/lang/String;

    move-result-object v0

    :goto_40
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 441
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->liveApplied()I

    move-result v1

    .line 442
    if-ne v6, v2, :cond_195

    if-ltz v1, :cond_195

    move v0, v2

    .line 443
    :goto_4c
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hero:Landroid/widget/TextView;

    if-eqz v0, :cond_198

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "%"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_63
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 444
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->heroUnit:Landroid/widget/TextView;

    if-eqz v0, :cond_19c

    const-string v1, "\u0432 \u043a\u043e\u0441\u0442\u044e\u043c\u0430"

    const-string v5, "in the suit"

    invoke-static {v1, v5}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_72
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 445
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->heroRow:Landroid/view/View;

    if-eqz v0, :cond_1a0

    move v1, v3

    :goto_7a
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 446
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->levelBox:Landroid/view/View;

    if-eqz v0, :cond_82

    move v4, v3

    :cond_82
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 447
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->next:Landroid/widget/TextView;

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hint()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 448
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->next:Landroid/widget/TextView;

    if-eqz v0, :cond_1a3

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    :goto_94
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 449
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->next:Landroid/widget/TextView;

    const/4 v2, 0x2

    if-eqz v0, :cond_1a7

    const/high16 v0, 0x41500000    # 13.0f

    :goto_9e
    invoke-virtual {v1, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 450
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->levelFill:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 451
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    const/16 v1, 0x64

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->liveLevel()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    mul-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x64

    .line 452
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->levelFill:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 453
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v2, v0, :cond_cf

    .line 454
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 455
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->levelFill:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 457
    :cond_cf
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->soundLine:Landroid/widget/TextView;

    if-eqz v0, :cond_dc

    .line 458
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->soundLine:Landroid/widget/TextView;

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->soundText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 460
    :cond_dc
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->refreshHeadset()V

    .line 461
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->counts:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isLinked()Z

    move-result v0

    if-eqz v0, :cond_1ab

    .line 463
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u2713 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 462
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->hitsPassed()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u0443\u0434\u0430\u0440\u0430 \u043c\u0438\u043d\u0430\u0445\u0430"

    const-string v4, " hits passed"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "   \u2298 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->hitsDropped()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u043e\u0442\u0440\u044f\u0437\u0430\u043d\u0438"

    const-string v4, " dropped"

    .line 463
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 464
    :goto_129
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isLinked()Z

    move-result v0

    if-nez v0, :cond_137

    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrZoneRouter;->taken:I

    if-lez v0, :cond_1af

    :cond_137
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrZoneRouter;->status()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_14e
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 461
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_10

    .line 426
    :cond_15b
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isDriving()Z

    move-result v0

    if-eqz v0, :cond_16d

    .line 427
    const-string v0, "\u25cf \u0412\u043e\u0434\u0438 \u0441\u0438\u043b\u0430\u0442\u0430"

    const-string v1, "\u25cf Driving"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 428
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    goto/16 :goto_25

    .line 429
    :cond_16d
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isLinked()Z

    move-result v0

    if-eqz v0, :cond_17f

    .line 430
    const-string v0, "\u0421\u0432\u044a\u0440\u0437\u0430\u043d"

    const-string v1, "Linked"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 431
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto/16 :goto_25

    .line 433
    :cond_17f
    const-string v0, "\u041d\u044f\u043c\u0430 \u0432\u0440\u044a\u0437\u043a\u0430"

    const-string v1, "Not linked"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 434
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    goto/16 :goto_25

    .line 440
    :cond_18b
    const-string v0, "\u041d\u044f\u043c\u0430 \u0438\u0433\u0440\u0430"

    const-string v5, "No game"

    invoke-static {v0, v5}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_40

    :cond_195
    move v0, v3

    .line 442
    goto/16 :goto_4c

    .line 443
    :cond_198
    const-string v1, ""

    goto/16 :goto_63

    .line 444
    :cond_19c
    const-string v1, ""

    goto/16 :goto_72

    :cond_1a0
    move v1, v4

    .line 445
    goto/16 :goto_7a

    .line 448
    :cond_1a3
    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    goto/16 :goto_94

    .line 449
    :cond_1a7
    const/high16 v0, 0x41800000    # 16.0f

    goto/16 :goto_9e

    .line 464
    :cond_1ab
    const-string v0, ""

    goto/16 :goto_129

    :cond_1af
    const-string v0, ""

    goto :goto_14e
.end method

.method static soundText()Ljava/lang/String;
    .registers 5

    .prologue
    .line 375
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrSound;->INSTANCE:Lcom/isaigu/gymapp/wearable/vr/VrSound;

    .line 376
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 377
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sound()I

    move-result v0

    if-nez v0, :cond_15

    .line 378
    const-string v0, "\u0418\u0437\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u043a\u043e\u0441\u0442\u044e\u043c\u044a\u0442 \u0441\u043b\u0435\u0434\u0432\u0430 \u0441\u0430\u043c\u043e \u0443\u0434\u0430\u0440\u0438\u0442\u0435 \u043d\u0430 \u0438\u0433\u0440\u0430\u0442\u0430"

    const-string v1, "Off \u2014 the suit follows only the game\'s hits"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 395
    :goto_14
    return-object v0

    .line 380
    :cond_15
    invoke-virtual {v1, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->active(J)Z

    move-result v0

    if-nez v0, :cond_24

    .line 381
    const-string v0, "\u041d\u044f\u043c\u0430 \u0437\u0432\u0443\u043a \u2014 \u0432 \u043e\u0447\u0438\u043b\u0430\u0442\u0430: XEMS \u0441\u043b\u0443\u0448\u0430\u0442\u0435\u043b \u2192 \u201e\ud83d\udd0a \u0417\u0432\u0443\u043a \u043a\u044a\u043c \u043a\u043e\u0441\u0442\u044e\u043c\u0430\u201c"

    const-string v1, "No sound \u2014 on the headset: XEMS listener \u2192 \"\ud83d\udd0a Sound to the suit\""

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    .line 384
    :cond_24
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v0, "\u266a "

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 385
    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->bpm()I

    move-result v0

    .line 386
    if-lez v0, :cond_8a

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u0443\u0434\u0430\u0440\u0430/\u043c\u0438\u043d \u00b7 \u0432 \u0442\u0430\u043a\u0442 \u2713"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " BPM \u00b7 on the beat \u2713"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_5b
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 388
    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lagMs()I

    move-result v0

    .line 389
    if-ltz v0, :cond_73

    .line 390
    const-string v3, " \u00b7 Wi-Fi "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " ms"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 392
    :cond_73
    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->source()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_85

    .line 393
    const-string v0, " \u00b7 \u043c\u0438\u043a\u0440\u043e\u0444\u043e\u043d (\u0438\u0433\u0440\u0430\u0442\u0430 \u043d\u0435 \u0434\u0430\u0434\u0435 \u0437\u0432\u0443\u043a\u0430 \u0441\u0438)"

    const-string v1, " \u00b7 microphone (the game kept its sound)"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 395
    :cond_85
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    .line 387
    :cond_8a
    const-string v0, "\u0431\u0435\u0437 \u044f\u0441\u0435\u043d \u0442\u0430\u043a\u0442 \u2014 \u0441\u043b\u0435\u0434\u0432\u0430 \u0437\u0432\u0443\u043a\u0430"

    const-string v3, "no clear beat \u2014 follows the sound"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5b
.end method

.method public static status()Ljava/lang/String;
    .registers 2

    .prologue
    .line 101
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 102
    const-string v0, "\u23f8 \u041d\u0430 \u043f\u0430\u0443\u0437\u0430"

    const-string v1, "\u23f8 Paused"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 110
    :goto_e
    return-object v0

    .line 104
    :cond_f
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isLinked()Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 105
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isYieldedToMusic()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 106
    const-string v0, "\u0427\u0430\u043a\u0430 \u2014 \u043c\u0443\u0437\u0438\u043a\u0430\u0442\u0430 \u0432\u043e\u0434\u0438"

    const-string v1, "Waiting \u2014 music leads"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    .line 108
    :cond_24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u25cf "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->shortAppName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    .line 110
    :cond_3c
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->isListening()Z

    move-result v0

    if-eqz v0, :cond_4b

    const-string v0, "\u0427\u0430\u043a\u0430 \u0438\u0433\u0440\u0430\u0442\u0430"

    const-string v1, "Waiting for the game"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    :cond_4b
    const-string v0, "\u041d\u044f\u043c\u0430 \u0448\u043b\u0435\u043c"

    const-string v1, "No headset"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e
.end method

.method public static tileState()I
    .registers 2

    .prologue
    const/4 v0, 0x2

    .line 115
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->isPaused()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 121
    :cond_7
    :goto_7
    return v0

    .line 118
    :cond_8
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isLinked()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 119
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isDriving()Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v0, 0x1

    goto :goto_7

    .line 121
    :cond_16
    const/4 v0, 0x0

    goto :goto_7
.end method

.method private static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 488
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/widget/XemsLang;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static updateReset()V
    .registers 2

    .prologue
    .line 399
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->reset:Landroid/widget/TextView;

    if-eqz v0, :cond_1e

    .line 400
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->reset:Landroid/widget/TextView;

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->isDefault()Z

    move-result v0

    if-eqz v0, :cond_1f

    const v0, 0x3ecccccd    # 0.4f

    :goto_f
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 401
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->reset:Landroid/widget/TextView;

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->isDefault()Z

    move-result v0

    if-nez v0, :cond_22

    const/4 v0, 0x1

    :goto_1b
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 403
    :cond_1e
    return-void

    .line 400
    :cond_1f
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_f

    .line 401
    :cond_22
    const/4 v0, 0x0

    goto :goto_1b
.end method
