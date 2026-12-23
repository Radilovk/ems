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

.field studioF:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    const/16 v0, 0x23

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->age:I

    const/16 v0, 0xa6

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->height:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->goal:I

    .line 94
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    .line 95
    return-void
.end method


# virtual methods
.method go()V
    .registers 11

    .prologue
    .line 166
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->studioF:Landroid/widget/EditText;

    if-eqz v0, :cond_44

    .line 167
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->studioF:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 168
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_39

    const-string v1, "[a-z0-9-]{2,40}"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_39

    .line 169
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const-string v1, "\u041a\u043e\u0434\u044a\u0442 \u043d\u0430 \u0441\u0442\u0443\u0434\u0438\u043e\u0442\u043e: \u043c\u0430\u043b\u043a\u0438 \u043b\u0430\u0442\u0438\u043d\u0441\u043a\u0438 \u0431\u0443\u043a\u0432\u0438, \u0446\u0438\u0444\u0440\u0438, \u0442\u0438\u0440\u0435"

    const-string v2, "The studio\'s code: small latin letters, digits, dash"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 193
    :goto_38
    return-void

    .line 172
    :cond_39
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_44

    .line 173
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->setStudio(Landroid/content/Context;Ljava/lang/String;)V

    .line 176
    :cond_44
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->goal:I

    if-gez v0, :cond_5b

    .line 177
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const-string v1, "\u0418\u0437\u0431\u0435\u0440\u0435\u0442\u0435 \u0446\u0435\u043b\u0442\u0430"

    const-string v2, "Choose the goal"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_38

    .line 181
    :cond_5b
    :try_start_5b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 182
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const-wide/16 v2, -0x8

    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleStore;->forget(Landroid/content/Context;J)V

    .line 183
    new-instance v6, Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-direct {v6}, Lcom/isaigu/gymapp/bean/TrainUser;-><init>()V

    .line 184
    const-wide/16 v0, -0x8

    iput-wide v0, v6, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    .line 185
    const-string v0, ""

    iput-object v0, v6, Lcom/isaigu/gymapp/bean/TrainUser;->name:Ljava/lang/String;

    .line 186
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->male:Z

    if-eqz v0, :cond_cc

    sget-object v0, Lcom/isaigu/gymapp/bean/Gender;->Male:Lcom/isaigu/gymapp/bean/Gender;

    :goto_7c
    iput-object v0, v6, Lcom/isaigu/gymapp/bean/TrainUser;->gender:Lcom/isaigu/gymapp/bean/Gender;

    .line 187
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

    .line 188
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->height:I

    iput v0, v6, Lcom/isaigu/gymapp/bean/TrainUser;->height:I

    .line 189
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
    :try_end_c2
    .catch Ljava/lang/Throwable; {:try_start_5b .. :try_end_c2} :catch_c4

    goto/16 :goto_38

    .line 190
    :catch_c4
    move-exception v0

    .line 191
    const-string v1, "GuestWeigh.go"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_38

    .line 186
    :cond_cc
    :try_start_cc
    sget-object v0, Lcom/isaigu/gymapp/bean/Gender;->Female:Lcom/isaigu/gymapp/bean/Gender;
    :try_end_ce
    .catch Ljava/lang/Throwable; {:try_start_cc .. :try_end_ce} :catch_c4

    goto :goto_7c
.end method

.method paintGoals()V
    .registers 11

    .prologue
    const/high16 v9, 0x3f800000    # 1.0f

    const/16 v2, 0x8

    const/4 v1, 0x0

    .line 146
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->goals:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 147
    const/4 v0, 0x0

    .line 148
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsLang;->isBg()Z

    move-result v6

    move v5, v1

    .line 149
    :goto_10
    sget-object v3, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->GOALS:[Ljava/lang/String;

    array-length v3, v3

    if-ge v5, v3, :cond_76

    .line 150
    rem-int/lit8 v3, v5, 0x4

    if-nez v3, :cond_2e

    .line 151
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 152
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->goals:Landroid/widget/LinearLayout;

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    if-nez v5, :cond_6b

    move v0, v1

    :goto_26
    invoke-static {v7, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v4, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v3

    .line 154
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

    .line 155
    const/16 v3, 0x11

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 156
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/high16 v7, 0x42500000    # 52.0f

    invoke-static {v3, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 157
    new-instance v3, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Pick;

    invoke-direct {v3, p0, v5}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Pick;-><init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;I)V

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    rem-int/lit8 v3, v5, 0x4

    if-nez v3, :cond_74

    move v3, v1

    :goto_5e
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-static {v9, v3, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    add-int/lit8 v3, v5, 0x1

    move v5, v3

    goto :goto_10

    :cond_6b
    move v0, v2

    .line 152
    goto :goto_26

    .line 154
    :cond_6d
    sget-object v3, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->GOAL_EN:[Ljava/lang/String;

    aget-object v3, v3, v5

    goto :goto_36

    :cond_72
    move v4, v1

    goto :goto_3b

    :cond_74
    move v3, v2

    .line 158
    goto :goto_5e

    .line 160
    :cond_76
    sget-object v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->GOALS:[Ljava/lang/String;

    array-length v1, v1

    rem-int/lit8 v1, v1, 0x4

    :goto_7b
    if-lez v1, :cond_93

    const/4 v3, 0x4

    if-ge v1, v3, :cond_93

    .line 161
    new-instance v3, Landroid/view/View;

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-static {v9, v2, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    add-int/lit8 v1, v1, 0x1

    goto :goto_7b

    .line 163
    :cond_93
    return-void
.end method

.method show()V
    .registers 8

    .prologue
    .line 99
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->init(Landroid/content/Context;)V

    .line 100
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const-string v1, "\u0413\u043e\u0441\u0442 \u043d\u0430 \u043a\u0430\u043d\u0442\u0430\u0440\u0430"

    const-string v2, "Guest on the scale"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0411\u0435\u0437 \u043f\u0440\u043e\u0444\u0438\u043b \u00b7 \u0430\u043d\u0430\u043b\u0438\u0437\u044a\u0442 \u0441\u0435 \u043f\u0440\u0430\u0449\u0430 \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0441 QR \u043a\u043e\u0434"

    const-string v3, "No profile \u00b7 the analysis goes to the phone by QR code"

    .line 101
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x280

    .line 100
    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 102
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->studio(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 103
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_200

    .line 104
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const-string v2, "\u0421\u0442\u0443\u0434\u0438\u043e \u0432 XB-Studio \u2014 \u0432\u0435\u0434\u043d\u044a\u0436 \u0437\u0430 \u0442\u043e\u0437\u0438 \u0442\u0430\u0431\u043b\u0435\u0442"

    const-string v3, "Studio in XB-Studio \u2014 once for this tablet"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->studioF:Landroid/widget/EditText;

    .line 106
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->studioF:Landroid/widget/EditText;

    const-string v1, "\u043a\u043e\u0434\u044a\u0442 \u043d\u0430 \u0441\u0442\u0443\u0434\u0438\u043e\u0442\u043e, \u043d\u0430\u043f\u0440. ergoline"

    const-string v2, "the studio\'s code, e.g. ergoline"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 107
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->studioF:Landroid/widget/EditText;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 108
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->studioF:Landroid/widget/EditText;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 109
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->studioF:Landroid/widget/EditText;

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 110
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->studioF:Landroid/widget/EditText;

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 111
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->studioF:Landroid/widget/EditText;

    const v1, 0x80011

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 112
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->studioF:Landroid/widget/EditText;

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->STROKE:I

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 113
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->studioF:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 114
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->studioF:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    :goto_d3
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 122
    const/16 v0, 0x10

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 123
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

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

    invoke-static {v0, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->segmented(Landroid/content/Context;[Ljava/lang/String;ILcom/isaigu/gymapp/widget/XemsUi$OnIndex;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    .line 124
    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 123
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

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

    invoke-static {v0, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->stepper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FLcom/isaigu/gymapp/widget/XemsUi$OnStep;)Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->ageS:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    .line 126
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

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

    invoke-static {v0, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->stepper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FLcom/isaigu/gymapp/widget/XemsUi$OnStep;)Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->heightS:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    .line 127
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->ageS:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    const/high16 v2, 0x3f800000    # 1.0f

    const/16 v3, 0xe

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->heightS:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    const/high16 v2, 0x3f800000    # 1.0f

    const/16 v3, 0xe

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v2, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->studioF:Landroid/widget/EditText;

    if-eqz v0, :cond_263

    const/16 v0, 0x10

    :goto_179
    invoke-static {v3, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v2, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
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

    .line 131
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->goals:Landroid/widget/LinearLayout;

    .line 132
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->goals:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 133
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->goals:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/4 v3, 0x6

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->paintGoals()V

    .line 135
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

    .line 136
    new-instance v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Go;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Go;-><init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 137
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v1, v1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/16 v3, 0x12

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 142
    :goto_1ff
    return-void

    .line 116
    :cond_200
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0421\u0442\u0443\u0434\u0438\u043e: "

    const-string v4, "Studio: "

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "   \u00b7   "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u0421\u043c\u0435\u043d\u0438"

    const-string v3, "Change"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v2, 0x41500000    # 13.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v4, 0x0

    invoke-static {v1, v0, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 117
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 118
    new-instance v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Change;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Change;-><init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v1, v1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_25a
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_25a} :catch_25c

    goto/16 :goto_d3

    .line 139
    :catch_25c
    move-exception v0

    .line 140
    const-string v1, "GuestWeigh.ask"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1ff

    .line 129
    :cond_263
    const/4 v0, 0x4

    goto/16 :goto_179
.end method
