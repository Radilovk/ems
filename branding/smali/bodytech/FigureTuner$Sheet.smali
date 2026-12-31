.class final Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;
.super Ljava/lang/Object;
.source "FigureTuner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/FigureTuner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Sheet"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;

.field final bars:[Landroid/widget/SeekBar;

.field final controls:Landroid/widget/LinearLayout;

.field female:Landroid/widget/TextView;

.field final lookChips:[Landroid/widget/TextView;

.field male:Landroid/widget/TextView;

.field final open:[Z

.field final pv:Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;

.field final sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

.field final values:[Landroid/widget/TextView;

.field zones:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 13

    .prologue
    const/high16 v10, 0x41b00000    # 22.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v8, -0x1

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 130
    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureTuner;->GROUP:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->open:[Z

    .line 131
    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->values:[Landroid/widget/TextView;

    .line 132
    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->bars:[Landroid/widget/SeekBar;

    .line 133
    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureTuner;->LOOKS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->lookChips:[Landroid/widget/TextView;

    .line 137
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    .line 138
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->init(Landroid/content/Context;)V

    .line 139
    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->ensure(Landroid/content/Context;)V

    .line 140
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->open:[Z

    aput-boolean v7, v0, v6

    .line 141
    const-string v0, "\u0412\u0438\u0434 \u043d\u0430 \u0444\u0438\u0433\u0443\u0440\u0438\u0442\u0435"

    const-string v1, "\u041c\u0435\u0441\u0442\u0438\u0448 \u043f\u043b\u044a\u0437\u0433\u0430\u0447\u0430 \u2014 \u0444\u0438\u0433\u0443\u0440\u0438\u0442\u0435 \u0441\u0435 \u0441\u043c\u0435\u043d\u044f\u0442 \u0432\u0435\u0434\u043d\u0430\u0433\u0430. \u0412\u0430\u0436\u0438 \u0437\u0430 \u201e\u0424\u043e\u043a\u0443\u0441\u201c \u0438 Deep Wave \u043d\u0430 \u0442\u043e\u0437\u0438 \u0442\u0430\u0431\u043b\u0435\u0442."

    const/16 v2, 0x578

    invoke-static {p1, v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 142
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->fullScreen(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    .line 144
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 145
    const/16 v0, 0x30

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 146
    invoke-static {p1, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {p1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p1, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v0, v2, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 147
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 148
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 149
    const-string v3, "\u0416\u0435\u043d\u0430"

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {p1, v3, v7, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->female:Landroid/widget/TextView;

    .line 150
    const-string v3, "\u041c\u044a\u0436"

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {p1, v3, v6, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->male:Landroid/widget/TextView;

    .line 151
    const-string v3, "\u0420\u0430\u0431\u043e\u0442\u0435\u0449\u0438 \u0437\u043e\u043d\u0438"

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {p1, v3, v7, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->zones:Landroid/widget/TextView;

    .line 152
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->female:Landroid/widget/TextView;

    new-instance v4, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;

    invoke-direct {v4, p0, v6, v6}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;-><init>(Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;II)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 153
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->male:Landroid/widget/TextView;

    new-instance v4, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;

    invoke-direct {v4, p0, v7, v6}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;-><init>(Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;II)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 154
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->zones:Landroid/widget/TextView;

    new-instance v4, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;

    const/4 v5, 0x2

    invoke-direct {v4, p0, v5, v6}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;-><init>(Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;II)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->female:Landroid/widget/TextView;

    invoke-static {p1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->addChip(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 156
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->male:Landroid/widget/TextView;

    invoke-static {p1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->addChip(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 157
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->zones:Landroid/widget/TextView;

    invoke-static {p1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->addChip(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 158
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 159
    new-instance v2, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;

    invoke-direct {v2, p1}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->pv:Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;

    .line 160
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 161
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 162
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {p1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 163
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->pv:Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const v3, 0x3f933333    # 1.15f

    invoke-direct {v2, v6, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 166
    invoke-virtual {v0, v7}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 167
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->controls:Landroid/widget/LinearLayout;

    .line 168
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->controls:Landroid/widget/LinearLayout;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {p1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {p1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {p1, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v2, v3, v6, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 169
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->controls:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 170
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 171
    invoke-static {p1, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 172
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 175
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v2, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v2

    .line 176
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v3, v3, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 177
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 178
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->renderControls()V

    .line 179
    const-string v0, "\u0412\u044a\u0440\u043d\u0438 \u0444\u0430\u0431\u0440\u0438\u0447\u043d\u0438\u044f \u0432\u0438\u0434"

    const/4 v1, 0x2

    invoke-static {p1, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 180
    new-instance v1, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2, v6}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;-><init>(Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 181
    const-string v1, "\u0413\u043e\u0442\u043e\u0432\u043e"

    invoke-static {p1, v1, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 182
    new-instance v2, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;

    const/4 v3, 0x5

    invoke-direct {v2, p0, v3, v6}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;-><init>(Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;II)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v2, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 184
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 185
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 186
    return-void
.end method

.method static fmt(F)Ljava/lang/String;
    .registers 6

    .prologue
    .line 253
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_13

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_12
    return-object v0

    :cond_13
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.2f"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_12
.end method

.method static fromBar(II)F
    .registers 5

    .prologue
    .line 248
    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->MIN:[F

    aget v0, v0, p0

    sget-object v1, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->MAX:[F

    aget v1, v1, p0

    .line 249
    sub-float/2addr v1, v0

    int-to-float v2, p1

    mul-float/2addr v1, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method static toBar(IF)I
    .registers 5

    .prologue
    .line 243
    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->MIN:[F

    aget v0, v0, p0

    sget-object v1, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->MAX:[F

    aget v1, v1, p0

    .line 244
    sub-float v2, p1, v0

    sub-float v0, v1, v0

    div-float v0, v2, v0

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method


# virtual methods
.method renderControls()V
    .registers 11

    .prologue
    const/4 v9, 0x4

    const/4 v8, 0x1

    const/4 v1, 0x0

    .line 193
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->controls:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 194
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->controls:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    const-string v3, "\u0413\u043e\u0442\u043e\u0432 \u0432\u0438\u0434 \u2014 \u043f\u043e\u0441\u043b\u0435 \u0434\u043e\u0438\u0437\u043f\u0438\u043f\u0430\u0439 \u0441 \u043f\u043b\u044a\u0437\u0433\u0430\u0447\u0438\u0442\u0435"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 195
    new-array v2, v8, [Landroid/widget/LinearLayout;

    .line 196
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->chipRow(Landroid/content/Context;[Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;

    move-result-object v3

    move v0, v1

    .line 197
    :goto_1e
    sget-object v4, Lcom/isaigu/gymapp/bodytech/FigureTuner;->LOOKS:[Ljava/lang/String;

    array-length v4, v4

    if-ge v0, v4, :cond_4e

    .line 198
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->lookChips:[Landroid/widget/TextView;

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    sget-object v6, Lcom/isaigu/gymapp/bodytech/FigureTuner;->LOOKS:[Ljava/lang/String;

    aget-object v6, v6, v0

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v5, v6, v1, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v5

    aput-object v5, v4, v0

    .line 199
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->lookChips:[Landroid/widget/TextView;

    aget-object v4, v4, v0

    new-instance v5, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;

    const/4 v6, 0x3

    invoke-direct {v5, p0, v6, v0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;-><init>(Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;II)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 200
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    aget-object v5, v2, v1

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->lookChips:[Landroid/widget/TextView;

    aget-object v6, v6, v0

    invoke-static {v4, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->addChip(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 197
    add-int/lit8 v0, v0, 0x1

    goto :goto_1e

    .line 202
    :cond_4e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->controls:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v0, v1

    .line 203
    :goto_54
    sget-object v2, Lcom/isaigu/gymapp/bodytech/FigureTuner;->GROUP:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_ec

    .line 204
    if-ne v0, v8, :cond_77

    .line 205
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    const-string v3, "\u041f\u043e-\u0444\u0438\u043d\u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2014 \u0441\u0430\u043c\u043e \u0430\u043a\u043e \u043e\u0441\u043d\u043e\u0432\u043d\u0438\u0442\u0435 \u043d\u0435 \u0441\u0442\u0438\u0433\u0430\u0442"

    const/high16 v4, 0x41500000    # 13.0f

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    invoke-static {v2, v3, v4, v5, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 207
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v1, v3, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 208
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->controls:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 210
    :cond_77
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->open:[Z

    aget-boolean v2, v2, v0

    if-eqz v2, :cond_cd

    const-string v2, "\u25be  "

    :goto_86
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v4, Lcom/isaigu/gymapp/bodytech/FigureTuner;->GROUP:[Ljava/lang/String;

    aget-object v4, v4, v0

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v4, 0x41880000    # 17.0f

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v3, v2, v4, v5, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 211
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v1, v3, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 212
    new-instance v3, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;

    invoke-direct {v3, p0, v9, v0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;-><init>(Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;II)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 213
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->controls:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    invoke-static {v4, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->open:[Z

    aget-boolean v2, v2, v0

    if-nez v2, :cond_d0

    .line 203
    :cond_ca
    add-int/lit8 v0, v0, 0x1

    goto :goto_54

    .line 210
    :cond_cd
    const-string v2, "\u25b8  "

    goto :goto_86

    .line 215
    :cond_d0
    sget-object v2, Lcom/isaigu/gymapp/bodytech/FigureTuner;->IN:[[I

    aget-object v3, v2, v0

    array-length v4, v3

    move v2, v1

    :goto_d6
    if-ge v2, v4, :cond_ca

    aget v5, v3, v2

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->controls:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->row(I)Landroid/view/View;

    move-result-object v5

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    invoke-static {v7, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v6, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_d6

    .line 217
    :cond_ec
    return-void
.end method

.method row(I)Landroid/view/View;
    .registers 10

    .prologue
    const/4 v7, 0x0

    .line 220
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 221
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 222
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    sget-object v3, Lcom/isaigu/gymapp/bodytech/FigureTuner;->LABEL:[Ljava/lang/String;

    aget-object v3, v3, p1

    const/high16 v4, 0x41600000    # 14.0f

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v2, v3, v4, v5, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->values:[Landroid/widget/TextView;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    sget-object v4, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    aget v4, v4, p1

    invoke-static {v4}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->fmt(F)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41500000    # 13.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v3, v4, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, p1

    .line 225
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->values:[Landroid/widget/TextView;

    aget-object v2, v2, p1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 226
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 227
    new-instance v1, Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 228
    const/16 v2, 0x3e8

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 229
    sget-object v2, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    aget v2, v2, p1

    invoke-static {p1, v2}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->toBar(IF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 231
    :try_start_5d
    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 232
    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 233
    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->STROKE:I

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V
    :try_end_78
    .catch Ljava/lang/Throwable; {:try_start_5d .. :try_end_78} :catch_96

    .line 236
    :goto_78
    new-instance v2, Lcom/isaigu/gymapp/bodytech/FigureTuner$Slide;

    invoke-direct {v2, p0, p1}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Slide;-><init>(Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;I)V

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 237
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->bars:[Landroid/widget/SeekBar;

    aput-object v1, v2, p1

    .line 238
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    const/high16 v5, 0x42200000    # 40.0f

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 239
    return-object v0

    .line 234
    :catch_96
    move-exception v2

    goto :goto_78
.end method

.method show()V
    .registers 2

    .prologue
    .line 189
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 190
    return-void
.end method

.method useLook(I)V
    .registers 5

    .prologue
    .line 257
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/FigureTuner;->look(I)[F

    move-result-object v1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->use(Landroid/content/Context;[F)V

    .line 258
    const/4 v0, 0x0

    :goto_a
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->bars:[Landroid/widget/SeekBar;

    array-length v1, v1

    if-ge v0, v1, :cond_3c

    .line 259
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->bars:[Landroid/widget/SeekBar;

    aget-object v1, v1, v0

    if-eqz v1, :cond_24

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->bars:[Landroid/widget/SeekBar;

    aget-object v1, v1, v0

    sget-object v2, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    aget v2, v2, v0

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->toBar(IF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 260
    :cond_24
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->values:[Landroid/widget/TextView;

    aget-object v1, v1, v0

    if-eqz v1, :cond_39

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->values:[Landroid/widget/TextView;

    aget-object v1, v1, v0

    sget-object v2, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    aget v2, v2, v0

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->fmt(F)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 258
    :cond_39
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 262
    :cond_3c
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->pv:Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->changed()V

    .line 263
    return-void
.end method
