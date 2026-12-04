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

    fill-array-data v0, :array_16

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->CHANNEL:[I

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->MAIN:Landroid/os/Handler;

    return-void

    .line 34
    nop

    :array_16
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
    .line 56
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

    .line 120
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    if-eqz v0, :cond_11

    .line 122
    :try_start_a
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_11} :catch_119

    .line 126
    :cond_11
    :goto_11
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->activity:Landroid/app/Activity;

    .line 127
    const-string v0, "VR \u0445\u0430\u043f\u0442\u0438\u043a\u0430"

    const-string v1, "VR haptics"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    const/16 v2, 0x410

    invoke-static {p0, v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v0

    .line 128
    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 129
    iget-object v1, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->info:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 130
    iget-object v1, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->info:Landroid/widget/TextView;

    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Click;

    invoke-direct {v2, v7}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Click;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 133
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 134
    const/16 v2, 0x30

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 135
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->nowColumn(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->feel:Landroid/widget/LinearLayout;

    .line 137
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3fa00000    # 1.25f

    invoke-direct {v2, v4, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 138
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 139
    sget-object v3, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->feel:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    iget-object v2, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    const/4 v3, 0x4

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->fillFeel()V

    .line 143
    const-string v1, "\ud83c\udfae \u041f\u0443\u043b\u0442 VR"

    const-string v2, "\ud83c\udfae VR coach"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 144
    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Click;

    invoke-direct {v2, v8}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Click;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 145
    iget-object v2, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 146
    const-string v1, "\u041f\u043e \u043f\u043e\u0434\u0440\u0430\u0437\u0431\u0438\u0440\u0430\u043d\u0435"

    const-string v2, "Defaults"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    sput-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->reset:Landroid/widget/TextView;

    .line 147
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->reset:Landroid/widget/TextView;

    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Click;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Click;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 148
    iget-object v1, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->reset:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 149
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->updateReset()V

    .line 150
    const-string v1, "\u2713 \u041f\u0430\u0437\u0438 \u0441\u0435 \u0441\u0430\u043c\u043e, \u0437\u0430 \u0432\u0441\u0438\u0447\u043a\u0438 \u043a\u043b\u0438\u0435\u043d\u0442\u0438"

    const-string v2, "\u2713 Saved by itself, for every client"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41480000    # 12.5f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    invoke-static {p0, v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 152
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 153
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v4, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 154
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 155
    iget-object v3, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    const-string v1, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v2, "Done"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 157
    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Click;

    invoke-direct {v2, v4}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Click;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    iget-object v2, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x43480000    # 200.0f

    invoke-static {p0, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    iget-object v1, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Dismiss;

    invoke-direct {v2, v0}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Dismiss;-><init>(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 161
    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 162
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Refresh;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Refresh;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrPanel$Refresh;

    .line 163
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrPanel$Refresh;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 164
    return-void

    .line 123
    :catch_119
    move-exception v0

    goto/16 :goto_11
.end method

.method private static channelNames()[Ljava/lang/String;
    .registers 4

    .prologue
    .line 335
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u041f\u0440\u0430\u0441\u0435\u0446"

    const-string v3, "Calf"

    .line 336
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

    .line 337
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

    .line 338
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

    .line 335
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

    .line 224
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->activity:Landroid/app/Activity;

    .line 225
    sget-object v5, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->feel:Landroid/widget/LinearLayout;

    .line 226
    if-eqz v4, :cond_e

    if-nez v5, :cond_f

    .line 295
    :cond_e
    :goto_e
    return-void

    .line 229
    :cond_f
    invoke-virtual {v5}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 230
    const-string v0, "\u041f\u0430\u0440\u0430\u043c\u0435\u0442\u0440\u0438 \u043d\u0430 \u0443\u0434\u0430\u0440\u0430: \u0441\u0438\u043b\u0430, \u0447\u0435\u0441\u0442\u043e\u0442\u0430, \u0434\u044a\u043b\u0431\u043e\u0447\u0438\u043d\u0430, Mastogo \u203a"

    const-string v2, "Hit parameters: strength, frequency, depth, Mastogo \u203a"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 232
    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel$OpenHit;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$OpenHit;-><init>()V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 233
    const/16 v2, 0xe

    invoke-static {v4, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    const-string v0, "\ud83d\udd0a \u0417\u0432\u0443\u043a\u044a\u0442 \u043e\u0442 \u043e\u0447\u0438\u043b\u0430\u0442\u0430 \u0432 \u043a\u043e\u0441\u0442\u044e\u043c\u0430"

    const-string v2, "\ud83d\udd0a The headset\'s sound in the suit"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 237
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "\u0418\u0437\u043a\u043b."

    const-string v3, "Off"

    .line 238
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

    .line 239
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sound()I

    move-result v2

    new-instance v3, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Pick;

    invoke-direct {v3, v11}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Pick;-><init>(I)V

    .line 237
    invoke-static {v4, v0, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->segmented(Landroid/content/Context;[Ljava/lang/String;ILcom/isaigu/gymapp/widget/XemsUi$OnIndex;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 240
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 241
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 242
    const-string v2, ""

    const/high16 v3, 0x41500000    # 13.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v4, v2, v3, v6, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->soundLine:Landroid/widget/TextView;

    .line 243
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->soundLine:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v9, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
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

    .line 246
    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->nudgeStepper:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    .line 247
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x43660000    # 230.0f

    invoke-static {v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v3, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 248
    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 249
    iget-object v2, v2, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 250
    const/16 v2, 0x8

    invoke-static {v4, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 252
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

    .line 253
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "\u0421\u0430\u043c\u043e \u0441\u0438\u043b\u043d\u0438"

    const-string v3, "Strong only"

    .line 254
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

    .line 255
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sensitivity()I

    move-result v2

    new-instance v3, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Pick;

    invoke-direct {v3, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Pick;-><init>(I)V

    .line 253
    invoke-static {v4, v0, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->segmented(Landroid/content/Context;[Ljava/lang/String;ILcom/isaigu/gymapp/widget/XemsUi$OnIndex;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 257
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 258
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 259
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 260
    const-string v3, "\u041d\u0430\u0439-\u0441\u043b\u0430\u0431 \u0443\u0434\u0430\u0440"

    const-string v6, "Weakest hit"

    invoke-static {v3, v6}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 261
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

    .line 262
    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x41b00000    # 22.0f

    new-instance v8, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Step;

    invoke-direct {v8}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Step;-><init>()V

    .line 261
    invoke-static {v4, v3, v6, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->stepper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FLcom/isaigu/gymapp/widget/XemsUi$OnStep;)Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v3

    .line 263
    iget-object v6, v3, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 264
    sput-object v3, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->floorStepper:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    .line 265
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v9, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 266
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 267
    const-string v3, "\u0421\u043f\u0430\u0434\u0430\u043d\u0435"

    const-string v6, "Fall"

    invoke-static {v3, v6}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 268
    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    const-string v6, "\u0420\u044f\u0437\u043a\u043e"

    const-string v7, "Sharp"

    .line 269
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

    .line 270
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->smoothIndex()I

    move-result v6

    new-instance v7, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Pick;

    invoke-direct {v7, v12}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Pick;-><init>(I)V

    .line 268
    invoke-static {v4, v3, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->segmented(Landroid/content/Context;[Ljava/lang/String;ILcom/isaigu/gymapp/widget/XemsUi$OnIndex;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 271
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const v6, 0x3f99999a    # 1.2f

    invoke-direct {v3, v1, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 272
    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 273
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    const/16 v2, 0x12

    invoke-static {v4, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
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

    .line 277
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->channelNames()[Ljava/lang/String;

    move-result-object v6

    move v3, v1

    .line 278
    :goto_1db
    if-ge v3, v11, :cond_264

    .line 279
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 280
    mul-int/lit8 v0, v3, 0x5

    move v2, v0

    :goto_1e4
    mul-int/lit8 v0, v3, 0x5

    add-int/lit8 v0, v0, 0x5

    if-ge v2, v0, :cond_252

    .line 281
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->CHANNEL:[I

    aget v8, v0, v2

    .line 282
    invoke-static {v8}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->rests(I)Z

    move-result v9

    .line 283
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

    .line 284
    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 285
    const/high16 v0, 0x41500000    # 13.0f

    invoke-virtual {v9, v11, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 286
    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {v4, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v10, 0x40800000    # 4.0f

    invoke-static {v4, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v9, v0, v1, v10, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 287
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Chip;

    invoke-direct {v0, v8}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Chip;-><init>(I)V

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 288
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v0, 0x42400000    # 48.0f

    invoke-static {v4, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-direct {v8, v1, v0, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 289
    rem-int/lit8 v0, v2, 0x5

    const/4 v10, 0x4

    if-ne v0, v10, :cond_24b

    move v0, v1

    :goto_23f
    iput v0, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 290
    invoke-virtual {v7, v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 280
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1e4

    .line 283
    :cond_248
    const-string v0, ""

    goto :goto_1fb

    .line 289
    :cond_24b
    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {v4, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    goto :goto_23f

    .line 292
    :cond_252
    if-nez v3, :cond_261

    move v0, v1

    :goto_255
    invoke-static {v4, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v5, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto/16 :goto_1db

    .line 292
    :cond_261
    const/16 v0, 0x8

    goto :goto_255

    .line 294
    :cond_264
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->updateReset()V

    goto/16 :goto_e
.end method

.method private static hint()Ljava/lang/String;
    .registers 2

    .prologue
    .line 397
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 398
    const-string v0, "\u0418\u0433\u0440\u0430\u0442\u0430 \u043d\u0435 \u043f\u0438\u043f\u0430 \u0441\u0438\u043b\u0430\u0442\u0430, \u0434\u043e\u043a\u0430\u0442\u043e \u043d\u0435 \u044f \u0432\u043a\u043b\u044e\u0447\u0438\u0448 \u043f\u0430\u043a"

    const-string v1, "The game leaves the strength alone until you switch it on"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 412
    :goto_e
    return-object v0

    .line 400
    :cond_f
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isYieldedToMusic()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 401
    const-string v0, "\u041c\u0443\u0437\u0438\u043a\u0430\u0442\u0430 \u0432\u043e\u0434\u0438 \u0441\u0438\u043b\u0430\u0442\u0430 \u2014 \u0441\u043f\u0440\u0438 \u043f\u043b\u0435\u0439\u044a\u0440\u0430, \u0437\u0430 \u0434\u0430 \u043f\u043e\u0435\u043c\u0435 \u0438\u0433\u0440\u0430\u0442\u0430"

    const-string v1, "Music drives the strength \u2014 stop the player to let the game lead"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    .line 403
    :cond_1e
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isDriving()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 404
    const-string v0, "\u0423\u0434\u0430\u0440\u0438\u0442\u0435 \u0432 \u0438\u0433\u0440\u0430\u0442\u0430 \u0434\u0432\u0438\u0436\u0430\u0442 \u0441\u0438\u043b\u0430\u0442\u0430 \u0434\u043e \u0442\u0430\u0432\u0430\u043d\u0430 \u043d\u0430 \u0442\u0440\u0435\u043d\u044c\u043e\u0440\u0430"

    const-string v1, "Hits in the game move the strength up to the trainer\'s ceiling"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    .line 406
    :cond_2d
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isLinked()Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 407
    const-string v0, "\u041f\u0443\u0441\u043d\u0438 \u0440\u0435\u0434\u0430 \u2014 \u0438\u0433\u0440\u0430\u0442\u0430 \u0449\u0435 \u043f\u043e\u0435\u043c\u0435 \u0441\u0438\u043b\u0430\u0442\u0430"

    const-string v1, "Start the row \u2014 the game takes over the strength"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    .line 409
    :cond_3c
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBridge;->isListening()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 410
    const-string v0, "\u041f\u0443\u0441\u043d\u0438 \u043f\u043e\u0434\u0433\u043e\u0442\u0432\u0435\u043d\u0430\u0442\u0430 \u0438\u0433\u0440\u0430 \u0432 \u0448\u043b\u0435\u043c\u0430"

    const-string v1, "Start the prepared game on the headset"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    .line 412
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

    .line 168
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 169
    const-string v3, "\u0421\u0435\u0433\u0430"

    const-string v4, "Now"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 171
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->surface(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 172
    const-string v4, ""

    const/high16 v5, 0x41880000    # 17.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {p0, v4, v5, v6, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    sput-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->game:Landroid/widget/TextView;

    .line 173
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->game:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 174
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->game:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 177
    const/16 v5, 0x50

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 178
    sput-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->heroRow:Landroid/view/View;

    .line 179
    const-string v5, "\u2014"

    const/high16 v6, 0x42400000    # 48.0f

    invoke-static {p0, v5, v6, v11, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    sput-object v5, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hero:Landroid/widget/TextView;

    .line 180
    sget-object v5, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hero:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 181
    const-string v5, ""

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {p0, v5, v13, v6, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    sput-object v5, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->heroUnit:Landroid/widget/TextView;

    .line 182
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 184
    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 185
    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 186
    sget-object v6, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->heroUnit:Landroid/widget/TextView;

    invoke-virtual {v4, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    const/16 v5, 0xa

    invoke-static {p0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 191
    sput-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->levelBox:Landroid/view/View;

    .line 192
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 193
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    .line 194
    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v8, 0x1e

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v7

    invoke-static {v7, v6, v1, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/FrameLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 195
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    sput-object v7, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->levelFill:Landroid/view/View;

    .line 196
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v9, 0x2

    new-array v9, v9, [I

    const/16 v10, 0xaa

    .line 197
    invoke-static {v11, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v10

    aput v10, v9, v1

    aput v11, v9, v0

    invoke-direct {v7, v8, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 198
    invoke-virtual {v7, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 199
    sget-object v6, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->levelFill:Landroid/view/View;

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 200
    sget-object v6, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->levelFill:Landroid/view/View;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v1, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 201
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-static {p0, v12}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    const-string v5, "\u0441\u0438\u043b\u0430 \u043e\u0442 \u0438\u0433\u0440\u0430\u0442\u0430"

    const-string v6, "strength from the game"

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    invoke-static {p0, v5, v12, v6, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 203
    const/4 v6, 0x4

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    const/4 v5, 0x6

    invoke-static {p0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    const-string v4, ""

    const/high16 v5, 0x41800000    # 16.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {p0, v4, v5, v6, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    sput-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->next:Landroid/widget/TextView;

    .line 208
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->next:Landroid/widget/TextView;

    const/4 v5, 0x0

    const v6, 0x3f933333    # 1.15f

    invoke-virtual {v4, v5, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 209
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->next:Landroid/widget/TextView;

    const/16 v5, 0xa

    invoke-static {p0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    const-string v4, ""

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {p0, v4, v13, v5, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    sput-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->counts:Landroid/widget/TextView;

    .line 212
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->counts:Landroid/widget/TextView;

    const/16 v5, 0xc

    invoke-static {p0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 215
    const-string v3, "\u0418\u0433\u0440\u0430\u0442\u0430 \u0443\u043f\u0440\u0430\u0432\u043b\u044f\u0432\u0430 \u0441\u0438\u043b\u0430\u0442\u0430"

    const-string v4, "The game drives the strength"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u0418\u0437\u043a\u043b\u044e\u0447\u0438 \u0437\u0430 \u043c\u043e\u043c\u0435\u043d\u0442 \u2014 \u0440\u0435\u0434\u044a\u0442 \u043f\u0440\u043e\u0434\u044a\u043b\u0436\u0430\u0432\u0430 \u0441\u044a\u0441 \u0441\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u0442\u0440\u0435\u043d\u044c\u043e\u0440\u0430"

    const-string v5, "Switch off for a moment \u2014 the row goes on at the trainer\'s strength"

    .line 216
    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 217
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->isPaused()Z

    move-result v5

    if-nez v5, :cond_15a

    :goto_147
    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Toggle;

    invoke-direct {v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Toggle;-><init>()V

    .line 215
    invoke-static {p0, v3, v4, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLcom/isaigu/gymapp/widget/XemsUi$OnToggle;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 218
    const/16 v1, 0xe

    invoke-static {p0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    return-object v2

    :cond_15a
    move v0, v1

    .line 217
    goto :goto_147
.end method

.method private static nudgeText()Ljava/lang/String;
    .registers 3

    .prologue
    .line 298
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->nudgeMs()I

    move-result v1

    .line 299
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
    .line 83
    :try_start_0
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 84
    if-eqz v0, :cond_f

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 85
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->fillFeel()V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_10

    .line 90
    :cond_f
    :goto_f
    return-void

    .line 87
    :catch_10
    move-exception v0

    .line 88
    const-string v1, "VrPanel.remote"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_f
.end method

.method public static open(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 60
    if-eqz p0, :cond_c

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->linked()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 61
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->open(Landroid/app/Activity;)V

    .line 65
    :goto_b
    return-void

    .line 64
    :cond_c
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->openSettings(Landroid/app/Activity;)V

    goto :goto_b
.end method

.method public static openSettings(Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 69
    if-nez p0, :cond_3

    .line 78
    :goto_2
    return-void

    .line 73
    :cond_3
    :try_start_3
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->load(Landroid/content/Context;)V

    .line 74
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->build(Landroid/app/Activity;)V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_9} :catch_a

    goto :goto_2

    .line 75
    :catch_a
    move-exception v0

    .line 76
    const-string v1, "VrPanel.open"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2
.end method

.method private static refreshNow()V
    .registers 8

    .prologue
    const/4 v2, 0x1

    const/16 v4, 0x8

    const/4 v3, 0x0

    .line 345
    sget-object v5, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 346
    if-eqz v5, :cond_10

    iget-object v0, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_11

    .line 393
    :cond_10
    :goto_10
    return-void

    .line 349
    :cond_11
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tileState()I

    move-result v6

    .line 352
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_158

    .line 353
    const-string v0, "\u23f8 \u041f\u0430\u0443\u0437\u0430"

    const-string v1, "\u23f8 Paused"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 354
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    .line 365
    :goto_25
    iget-object v7, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->badge:Landroid/widget/TextView;

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 366
    iget-object v7, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->badge:Landroid/widget/TextView;

    invoke-static {v7, v1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->setBadge(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 367
    iget-object v0, v5, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 369
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->game:Landroid/widget/TextView;

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isLinked()Z

    move-result v0

    if-eqz v0, :cond_188

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->shortAppName()Ljava/lang/String;

    move-result-object v0

    :goto_40
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 370
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->liveApplied()I

    move-result v1

    .line 371
    if-ne v6, v2, :cond_192

    if-ltz v1, :cond_192

    move v0, v2

    .line 372
    :goto_4c
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hero:Landroid/widget/TextView;

    if-eqz v0, :cond_195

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

    .line 373
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->heroUnit:Landroid/widget/TextView;

    if-eqz v0, :cond_199

    const-string v1, "\u0432 \u043a\u043e\u0441\u0442\u044e\u043c\u0430"

    const-string v5, "in the suit"

    invoke-static {v1, v5}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_72
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 374
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->heroRow:Landroid/view/View;

    if-eqz v0, :cond_19d

    move v1, v3

    :goto_7a
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 375
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->levelBox:Landroid/view/View;

    if-eqz v0, :cond_82

    move v4, v3

    :cond_82
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 376
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->next:Landroid/widget/TextView;

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hint()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 377
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->next:Landroid/widget/TextView;

    if-eqz v0, :cond_1a0

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    :goto_94
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 378
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->next:Landroid/widget/TextView;

    const/4 v2, 0x2

    if-eqz v0, :cond_1a4

    const/high16 v0, 0x41500000    # 13.0f

    :goto_9e
    invoke-virtual {v1, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 379
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->levelFill:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 380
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

    .line 381
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->levelFill:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 382
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v2, v0, :cond_cf

    .line 383
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 384
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->levelFill:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 386
    :cond_cf
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->soundLine:Landroid/widget/TextView;

    if-eqz v0, :cond_dc

    .line 387
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->soundLine:Landroid/widget/TextView;

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->soundText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 389
    :cond_dc
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->counts:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isLinked()Z

    move-result v0

    if-eqz v0, :cond_1a8

    .line 391
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u2713 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 390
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

    .line 391
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 392
    :goto_126
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isLinked()Z

    move-result v0

    if-nez v0, :cond_134

    sget v0, Lcom/isaigu/gymapp/wearable/vr/VrZoneRouter;->taken:I

    if-lez v0, :cond_1ac

    :cond_134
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

    :goto_14b
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 389
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_10

    .line 355
    :cond_158
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isDriving()Z

    move-result v0

    if-eqz v0, :cond_16a

    .line 356
    const-string v0, "\u25cf \u0412\u043e\u0434\u0438 \u0441\u0438\u043b\u0430\u0442\u0430"

    const-string v1, "\u25cf Driving"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 357
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    goto/16 :goto_25

    .line 358
    :cond_16a
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isLinked()Z

    move-result v0

    if-eqz v0, :cond_17c

    .line 359
    const-string v0, "\u0421\u0432\u044a\u0440\u0437\u0430\u043d"

    const-string v1, "Linked"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 360
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto/16 :goto_25

    .line 362
    :cond_17c
    const-string v0, "\u041d\u044f\u043c\u0430 \u0432\u0440\u044a\u0437\u043a\u0430"

    const-string v1, "Not linked"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 363
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    goto/16 :goto_25

    .line 369
    :cond_188
    const-string v0, "\u041d\u044f\u043c\u0430 \u0438\u0433\u0440\u0430"

    const-string v5, "No game"

    invoke-static {v0, v5}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_40

    :cond_192
    move v0, v3

    .line 371
    goto/16 :goto_4c

    .line 372
    :cond_195
    const-string v1, ""

    goto/16 :goto_63

    .line 373
    :cond_199
    const-string v1, ""

    goto/16 :goto_72

    :cond_19d
    move v1, v4

    .line 374
    goto/16 :goto_7a

    .line 377
    :cond_1a0
    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    goto/16 :goto_94

    .line 378
    :cond_1a4
    const/high16 v0, 0x41800000    # 16.0f

    goto/16 :goto_9e

    .line 392
    :cond_1a8
    const-string v0, ""

    goto/16 :goto_126

    :cond_1ac
    const-string v0, ""

    goto :goto_14b
.end method

.method static soundText()Ljava/lang/String;
    .registers 5

    .prologue
    .line 304
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrSound;->INSTANCE:Lcom/isaigu/gymapp/wearable/vr/VrSound;

    .line 305
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 306
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->sound()I

    move-result v0

    if-nez v0, :cond_15

    .line 307
    const-string v0, "\u0418\u0437\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u043a\u043e\u0441\u0442\u044e\u043c\u044a\u0442 \u0441\u043b\u0435\u0434\u0432\u0430 \u0441\u0430\u043c\u043e \u0443\u0434\u0430\u0440\u0438\u0442\u0435 \u043d\u0430 \u0438\u0433\u0440\u0430\u0442\u0430"

    const-string v1, "Off \u2014 the suit follows only the game\'s hits"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 324
    :goto_14
    return-object v0

    .line 309
    :cond_15
    invoke-virtual {v1, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->active(J)Z

    move-result v0

    if-nez v0, :cond_24

    .line 310
    const-string v0, "\u041d\u044f\u043c\u0430 \u0437\u0432\u0443\u043a \u2014 \u0432 \u043e\u0447\u0438\u043b\u0430\u0442\u0430: XEMS \u0441\u043b\u0443\u0448\u0430\u0442\u0435\u043b \u2192 \u201e\ud83d\udd0a \u0417\u0432\u0443\u043a \u043a\u044a\u043c \u043a\u043e\u0441\u0442\u044e\u043c\u0430\u201c"

    const-string v1, "No sound \u2014 on the headset: XEMS listener \u2192 \"\ud83d\udd0a Sound to the suit\""

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    .line 313
    :cond_24
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v0, "\u266a "

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 314
    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->bpm()I

    move-result v0

    .line 315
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

    .line 317
    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->lagMs()I

    move-result v0

    .line 318
    if-ltz v0, :cond_73

    .line 319
    const-string v3, " \u00b7 Wi-Fi "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " ms"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 321
    :cond_73
    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/vr/VrSound;->source()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_85

    .line 322
    const-string v0, " \u00b7 \u043c\u0438\u043a\u0440\u043e\u0444\u043e\u043d (\u0438\u0433\u0440\u0430\u0442\u0430 \u043d\u0435 \u0434\u0430\u0434\u0435 \u0437\u0432\u0443\u043a\u0430 \u0441\u0438)"

    const-string v1, " \u00b7 microphone (the game kept its sound)"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 324
    :cond_85
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    .line 316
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
    .line 94
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 95
    const-string v0, "\u23f8 \u041d\u0430 \u043f\u0430\u0443\u0437\u0430"

    const-string v1, "\u23f8 Paused"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 103
    :goto_e
    return-object v0

    .line 97
    :cond_f
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isLinked()Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 98
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isYieldedToMusic()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 99
    const-string v0, "\u0427\u0430\u043a\u0430 \u2014 \u043c\u0443\u0437\u0438\u043a\u0430\u0442\u0430 \u0432\u043e\u0434\u0438"

    const-string v1, "Waiting \u2014 music leads"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    .line 101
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

    .line 103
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

    .line 108
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->isPaused()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 114
    :cond_7
    :goto_7
    return v0

    .line 111
    :cond_8
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isLinked()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 112
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrDrive;->isDriving()Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v0, 0x1

    goto :goto_7

    .line 114
    :cond_16
    const/4 v0, 0x0

    goto :goto_7
.end method

.method private static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 416
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/widget/XemsLang;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static updateReset()V
    .registers 2

    .prologue
    .line 328
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->reset:Landroid/widget/TextView;

    if-eqz v0, :cond_1e

    .line 329
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->reset:Landroid/widget/TextView;

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->isDefault()Z

    move-result v0

    if-eqz v0, :cond_1f

    const v0, 0x3ecccccd    # 0.4f

    :goto_f
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 330
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->reset:Landroid/widget/TextView;

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->isDefault()Z

    move-result v0

    if-nez v0, :cond_22

    const/4 v0, 0x1

    :goto_1b
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 332
    :cond_1e
    return-void

    .line 329
    :cond_1f
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_f

    .line 330
    :cond_22
    const/4 v0, 0x0

    goto :goto_1b
.end method
