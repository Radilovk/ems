.class final Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;
.super Ljava/lang/Object;
.source "GuestWeigh.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Ask"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;

.field age:I

.field ageS:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

.field goal:I

.field goals:Landroid/widget/LinearLayout;

.field height:I

.field heightS:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

.field male:Z

.field s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    const/16 v0, 0x23

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->age:I

    const/16 v0, 0xa6

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->height:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->goal:I

    .line 76
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    .line 77
    return-void
.end method


# virtual methods
.method go()V
    .registers 11

    .prologue
    .line 129
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->goal:I

    if-gez v0, :cond_17

    .line 130
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const-string v1, "\u0418\u0437\u0431\u0435\u0440\u0435\u0442\u0435 \u0446\u0435\u043b\u0442\u0430"

    const-string v2, "Choose the goal"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 146
    :goto_16
    return-void

    .line 134
    :cond_17
    :try_start_17
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 135
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const-wide/16 v2, -0x8

    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleStore;->forget(Landroid/content/Context;J)V

    .line 136
    new-instance v6, Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-direct {v6}, Lcom/isaigu/gymapp/bean/TrainUser;-><init>()V

    .line 137
    const-wide/16 v0, -0x8

    iput-wide v0, v6, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    .line 138
    const-string v0, ""

    iput-object v0, v6, Lcom/isaigu/gymapp/bean/TrainUser;->name:Ljava/lang/String;

    .line 139
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->male:Z

    if-eqz v0, :cond_86

    sget-object v0, Lcom/isaigu/gymapp/bean/Gender;->Male:Lcom/isaigu/gymapp/bean/Gender;

    :goto_38
    iput-object v0, v6, Lcom/isaigu/gymapp/bean/TrainUser;->gender:Lcom/isaigu/gymapp/bean/Gender;

    .line 140
    new-instance v0, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->age:I

    int-to-double v4, v1

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    add-double/2addr v4, v8

    const-wide v8, 0x4076d40000000000L    # 365.25

    mul-double/2addr v4, v8

    const-wide/high16 v8, 0x4038000000000000L    # 24.0

    mul-double/2addr v4, v8

    const-wide v8, 0x40ac200000000000L    # 3600.0

    mul-double/2addr v4, v8

    const-wide v8, 0x408f400000000000L    # 1000.0

    mul-double/2addr v4, v8

    double-to-long v4, v4

    sub-long/2addr v2, v4

    invoke-direct {v0, v2, v3}, Ljava/util/Date;-><init>(J)V

    iput-object v0, v6, Lcom/isaigu/gymapp/bean/TrainUser;->birtyday:Ljava/util/Date;

    .line 141
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->height:I

    iput v0, v6, Lcom/isaigu/gymapp/bean/TrainUser;->height:I

    .line 142
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    new-instance v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->male:Z

    iget v3, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->age:I

    iget v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->height:I

    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->GOALS:[Ljava/lang/String;

    iget v8, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->goal:I

    aget-object v5, v5, v8

    invoke-direct/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;-><init>(Landroid/app/Activity;ZIILjava/lang/String;)V

    invoke-static {v7, v6, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleScreen;->open(Landroid/app/Activity;Lcom/isaigu/gymapp/bean/TrainUser;Ljava/lang/Runnable;)V
    :try_end_7e
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_7e} :catch_7f

    goto :goto_16

    .line 143
    :catch_7f
    move-exception v0

    .line 144
    const-string v1, "GuestWeigh.go"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_16

    .line 139
    :cond_86
    :try_start_86
    sget-object v0, Lcom/isaigu/gymapp/bean/Gender;->Female:Lcom/isaigu/gymapp/bean/Gender;
    :try_end_88
    .catch Ljava/lang/Throwable; {:try_start_86 .. :try_end_88} :catch_7f

    goto :goto_38
.end method

.method paintGoals()V
    .registers 11

    .prologue
    const/high16 v9, 0x3f800000    # 1.0f

    const/16 v2, 0x8

    const/4 v1, 0x0

    .line 109
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->goals:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 110
    const/4 v0, 0x0

    .line 111
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsLang;->isBg()Z

    move-result v6

    move v5, v1

    .line 112
    :goto_10
    sget-object v3, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->GOALS:[Ljava/lang/String;

    array-length v3, v3

    if-ge v5, v3, :cond_76

    .line 113
    rem-int/lit8 v3, v5, 0x4

    if-nez v3, :cond_2e

    .line 114
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 115
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->goals:Landroid/widget/LinearLayout;

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    if-nez v5, :cond_6b

    move v0, v1

    :goto_26
    invoke-static {v7, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v4, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v3

    .line 117
    :cond_2e
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    if-eqz v6, :cond_6d

    sget-object v3, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->GOAL_BG:[Ljava/lang/String;

    aget-object v3, v3, v5

    :goto_36
    iget v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->goal:I

    if-ne v5, v4, :cond_72

    const/4 v4, 0x1

    :goto_3b
    sget v8, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    invoke-static {v7, v3, v4, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v4

    .line 118
    const/16 v3, 0x11

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 119
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/high16 v7, 0x42500000    # 52.0f

    invoke-static {v3, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 120
    new-instance v3, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Pick;

    invoke-direct {v3, p0, v5}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Pick;-><init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;I)V

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 121
    rem-int/lit8 v3, v5, 0x4

    if-nez v3, :cond_74

    move v3, v1

    :goto_5e
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-static {v9, v3, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    add-int/lit8 v3, v5, 0x1

    move v5, v3

    goto :goto_10

    :cond_6b
    move v0, v2

    .line 115
    goto :goto_26

    .line 117
    :cond_6d
    sget-object v3, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->GOAL_EN:[Ljava/lang/String;

    aget-object v3, v3, v5

    goto :goto_36

    :cond_72
    move v4, v1

    goto :goto_3b

    :cond_74
    move v3, v2

    .line 121
    goto :goto_5e

    .line 123
    :cond_76
    sget-object v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->GOALS:[Ljava/lang/String;

    array-length v1, v1

    rem-int/lit8 v1, v1, 0x4

    :goto_7b
    if-lez v1, :cond_93

    const/4 v3, 0x4

    if-ge v1, v3, :cond_93

    .line 124
    new-instance v3, Landroid/view/View;

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-static {v9, v2, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    add-int/lit8 v1, v1, 0x1

    goto :goto_7b

    .line 126
    :cond_93
    return-void
.end method

.method show()V
    .registers 8

    .prologue
    .line 81
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->init(Landroid/content/Context;)V

    .line 82
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const-string v1, "\u0413\u043e\u0441\u0442 \u043d\u0430 \u043a\u0430\u043d\u0442\u0430\u0440\u0430"

    const-string v2, "Guest on the scale"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0411\u0435\u0437 \u043f\u0440\u043e\u0444\u0438\u043b \u00b7 \u0430\u043d\u0430\u043b\u0438\u0437\u044a\u0442 \u0441\u0435 \u043f\u0440\u0430\u0449\u0430 \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0441 QR \u043a\u043e\u0434"

    const-string v3, "No profile \u00b7 the analysis goes to the phone by QR code"

    .line 83
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x280

    .line 82
    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 84
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 85
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 86
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "\u0416\u0435\u043d\u0430"

    const-string v5, "Woman"

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "\u041c\u044a\u0436"

    const-string v5, "Man"

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x0

    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Sex;

    invoke-direct {v4, p0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Sex;-><init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;)V

    invoke-static {v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->segmented(Landroid/content/Context;[Ljava/lang/String;ILcom/isaigu/gymapp/widget/XemsUi$OnIndex;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    .line 87
    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 86
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->age:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u0433."

    const-string v4, "y"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41c00000    # 24.0f

    new-instance v5, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Step;

    const/4 v6, 0x0

    invoke-direct {v5, p0, v6}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Step;-><init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;I)V

    invoke-static {v1, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->stepper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FLcom/isaigu/gymapp/widget/XemsUi$OnStep;)Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->ageS:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    .line 89
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->height:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u0441\u043c"

    const-string v4, "cm"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41c00000    # 24.0f

    new-instance v5, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Step;

    const/4 v6, 0x1

    invoke-direct {v5, p0, v6}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Step;-><init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;I)V

    invoke-static {v1, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->stepper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FLcom/isaigu/gymapp/widget/XemsUi$OnStep;)Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->heightS:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    .line 90
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->ageS:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    iget-object v1, v1, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    const/high16 v2, 0x3f800000    # 1.0f

    const/16 v3, 0xe

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 91
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->heightS:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    iget-object v1, v1, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    const/high16 v2, 0x3f800000    # 1.0f

    const/16 v3, 0xe

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v1, v1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/4 v3, 0x4

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const-string v2, "\u0426\u0435\u043b\u0442\u0430"

    const-string v3, "The goal"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/16 v3, 0x12

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->goals:Landroid/widget/LinearLayout;

    .line 95
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->goals:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 96
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->goals:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/4 v3, 0x6

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 97
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->paintGoals()V

    .line 98
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2696  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u041a\u044a\u043c \u043a\u0430\u043d\u0442\u0430\u0440\u0430"

    const-string v3, "To the scale"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 99
    new-instance v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Go;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Go;-><init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v1, v1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/16 v3, 0x12

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    :try_end_146
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_146} :catch_147

    .line 105
    :goto_146
    return-void

    .line 102
    :catch_147
    move-exception v0

    .line 103
    const-string v1, "GuestWeigh.ask"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_146
.end method
