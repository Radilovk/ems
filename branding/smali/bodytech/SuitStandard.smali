.class public final Lcom/isaigu/gymapp/bodytech/SuitStandard;
.super Ljava/lang/Object;
.source "SuitStandard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;,
        Lcom/isaigu/gymapp/bodytech/SuitStandard$MiniPick;,
        Lcom/isaigu/gymapp/bodytech/SuitStandard$Col;,
        Lcom/isaigu/gymapp/bodytech/SuitStandard$Pick;
    }
.end annotation


# static fields
.field static final BG:[Ljava/lang/String;

.field static final EN:[Ljava/lang/String;

.field private static final PREFS:Ljava/lang/String; = "xems_suit_standard"

.field private static final SWITCH_TAG:Ljava/lang/String; = "xems_suit_standard_switch"

.field private static final TAG:Ljava/lang/String; = "xems_suit_standard"

.field public static final XBODY:I = 0x1

.field static final XBODY_SRC:[I

.field public static final XEMS:I

.field private static app:Landroid/content/Context;

.field private static column:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/isaigu/gymapp/bodytech/SuitStandard$Col;",
            ">;"
        }
    .end annotation
.end field

.field private static editing:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/isaigu/gymapp/train/model/TrainItem;",
            ">;"
        }
    .end annotation
.end field

.field private static editingAt:J


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/16 v3, 0xa

    .line 38
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "\u0413\u044a\u0440\u0434\u0438"

    aput-object v1, v0, v4

    const-string v1, "\u041a\u043e\u0440\u0435\u043c"

    aput-object v1, v0, v5

    const-string v1, "\u041f\u0440\u0435\u0434\u043d\u043e \u0431\u0435\u0434\u0440\u043e"

    aput-object v1, v0, v6

    const-string v1, "\u041f\u0440\u0430\u0441\u0435\u0446"

    aput-object v1, v0, v7

    const/4 v1, 0x4

    const-string v2, "\u0420\u044a\u0446\u0435"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "\u0422\u0440\u0430\u043f\u0435\u0446"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "\u0413\u0440\u044a\u0431"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "\u041a\u0440\u044a\u0441\u0442"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "\u0413\u043b\u0443\u0442\u0435\u0443\u0441"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "\u0417\u0430\u0434\u043d\u043e \u0431\u0435\u0434\u0440\u043e"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/bodytech/SuitStandard;->BG:[Ljava/lang/String;

    .line 40
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "Chest"

    aput-object v1, v0, v4

    const-string v1, "Abs"

    aput-object v1, v0, v5

    const-string v1, "Front thigh"

    aput-object v1, v0, v6

    const-string v1, "Calf"

    aput-object v1, v0, v7

    const/4 v1, 0x4

    const-string v2, "Arms"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "Traps"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Back"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Lower back"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "Glutes"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "Back thigh"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/bodytech/SuitStandard;->EN:[Ljava/lang/String;

    .line 48
    new-array v0, v3, [I

    fill-array-data v0, :array_76

    sput-object v0, Lcom/isaigu/gymapp/bodytech/SuitStandard;->XBODY_SRC:[I

    return-void

    :array_76
    .array-data 4
        0x3
        0x9
        0x2
        0x0
        0x1
        0x7
        0x8
        0x6
        0x5
        0x4
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bodytech()Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 60
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/SuitStandard;->unlocked()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 65
    :cond_8
    :goto_8
    return v0

    .line 62
    :cond_9
    :try_start_9
    sget-object v2, Lcom/isaigu/gymapp/bodytech/SuitStandard;->app:Landroid/content/Context;

    if-eqz v2, :cond_19

    sget-object v2, Lcom/isaigu/gymapp/bodytech/SuitStandard;->app:Landroid/content/Context;

    .line 63
    :goto_f
    if-eqz v2, :cond_17

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsDwMode;->visible(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_8

    :cond_17
    move v0, v1

    goto :goto_8

    .line 62
    :cond_19
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBridge;->app()Landroid/content/Context;
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_1c} :catch_1e

    move-result-object v2

    goto :goto_f

    .line 64
    :catch_1e
    move-exception v0

    move v0, v1

    .line 65
    goto :goto_8
.end method

.method public static chooser(Landroid/content/Context;Ljava/lang/String;Lcom/isaigu/gymapp/train/model/TrainItem;)Landroid/view/View;
    .registers 13

    .prologue
    const/4 v9, 0x1

    const/high16 v8, 0x41600000    # 14.0f

    const/4 v2, 0x0

    .line 177
    if-eqz p0, :cond_14

    if-eqz p1, :cond_14

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_14

    invoke-static {}, Lcom/isaigu/gymapp/bodytech/SuitStandard;->unlocked()Z

    move-result v0

    if-nez v0, :cond_16

    :cond_14
    const/4 v0, 0x0

    .line 201
    :goto_15
    return-object v0

    .line 178
    :cond_16
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->init(Landroid/content/Context;)V

    .line 179
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 180
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 181
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 182
    const-string v1, "xems_suit_standard_switch"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 183
    const-string v1, "\u041a\u043e\u0441\u0442\u044e\u043c"

    const-string v3, "Suit"

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/widget/XemsLang;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {p0, v1, v8, v3, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 184
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v2, v2, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 185
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 186
    new-instance v3, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;

    invoke-direct {v3, p0, p1, p2}, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/isaigu/gymapp/train/model/TrainItem;)V

    move v1, v2

    .line 187
    :goto_4b
    const/4 v4, 0x2

    if-ge v1, v4, :cond_9c

    .line 188
    const-string v4, ""

    const/high16 v5, 0x41800000    # 16.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {p0, v4, v5, v6, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 189
    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 190
    const/high16 v5, 0x42c00000    # 96.0f

    invoke-static {p0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 191
    invoke-static {p0, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v4, v5, v2, v6, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 192
    new-instance v5, Lcom/isaigu/gymapp/bodytech/SuitStandard$MiniPick;

    invoke-direct {v5, v3, v1}, Lcom/isaigu/gymapp/bodytech/SuitStandard$MiniPick;-><init>(Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;I)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 193
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 194
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x42300000    # 44.0f

    .line 195
    invoke-static {p0, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 196
    if-ne v1, v9, :cond_92

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 197
    :cond_92
    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    iget-object v5, v3, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->tiles:[Landroid/widget/TextView;

    aput-object v4, v5, v1

    .line 187
    add-int/lit8 v1, v1, 0x1

    goto :goto_4b

    .line 200
    :cond_9c
    invoke-virtual {v3}, Lcom/isaigu/gymapp/bodytech/SuitStandard$Mini;->render()V

    goto/16 :goto_15
.end method

.method public static device(Lcom/isaigu/gymapp/bean/DeviceBean;)V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 286
    :try_start_1
    sget-object v0, Lcom/isaigu/gymapp/bodytech/SuitStandard;->column:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_11

    sget-object v0, Lcom/isaigu/gymapp/bodytech/SuitStandard;->column:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/SuitStandard$Col;

    move-object v2, v0

    .line 287
    :goto_e
    if-nez v2, :cond_13

    .line 293
    :goto_10
    return-void

    :cond_11
    move-object v2, v1

    .line 286
    goto :goto_e

    .line 288
    :cond_13
    if-eqz p0, :cond_24

    iget-object v0, p0, Lcom/isaigu/gymapp/bean/DeviceBean;->macAddress:Ljava/lang/String;

    :goto_17
    iput-object v0, v2, Lcom/isaigu/gymapp/bodytech/SuitStandard$Col;->mac:Ljava/lang/String;

    .line 289
    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/SuitStandard$Col;->render()V
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1c} :catch_1d

    goto :goto_10

    .line 290
    :catch_1d
    move-exception v0

    .line 291
    const-string v1, "SuitStandard.device"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_10

    :cond_24
    move-object v0, v1

    .line 288
    goto :goto_17
.end method

.method public static editing(Lcom/isaigu/gymapp/train/model/TrainItem;)V
    .registers 3

    .prologue
    .line 141
    if-eqz p0, :cond_10

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :goto_7
    sput-object v0, Lcom/isaigu/gymapp/bodytech/SuitStandard;->editing:Ljava/lang/ref/WeakReference;

    .line 142
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/isaigu/gymapp/bodytech/SuitStandard;->editingAt:J

    .line 143
    return-void

    .line 141
    :cond_10
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public static get(Ljava/lang/String;)I
    .registers 6

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 107
    if-eqz p0, :cond_a

    invoke-static {}, Lcom/isaigu/gymapp/bodytech/SuitStandard;->unlocked()Z

    move-result v2

    if-nez v2, :cond_c

    :cond_a
    move v0, v1

    .line 110
    :cond_b
    :goto_b
    return v0

    .line 108
    :cond_c
    const/4 v2, 0x0

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/SuitStandard;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 109
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/WiBridge;->isWiemsMac(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_26

    move v2, v0

    .line 110
    :goto_18
    if-eqz v3, :cond_24

    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/SuitStandard;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-eq v2, v0, :cond_b

    :cond_24
    move v0, v1

    goto :goto_b

    :cond_26
    move v2, v1

    .line 109
    goto :goto_18
.end method

.method public static inDialog(Landroid/view/ViewGroup;)V
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 151
    if-eqz p0, :cond_9

    :try_start_3
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/SuitStandard;->unlocked()Z

    move-result v1

    if-nez v1, :cond_a

    .line 170
    :cond_9
    :goto_9
    return-void

    .line 152
    :cond_a
    sget-object v1, Lcom/isaigu/gymapp/bodytech/SuitStandard;->editing:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_86

    sget-object v0, Lcom/isaigu/gymapp/bodytech/SuitStandard;->editing:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/train/model/TrainItem;

    move-object v1, v0

    .line 153
    :goto_17
    if-eqz v1, :cond_9

    iget-object v0, v1, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    if-eqz v0, :cond_9

    iget-object v0, v1, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v0, v0, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->macAddress:Ljava/lang/String;

    if-eqz v0, :cond_9

    .line 154
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lcom/isaigu/gymapp/bodytech/SuitStandard;->editingAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xfa0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_9

    .line 157
    const/4 v0, 0x0

    sput-object v0, Lcom/isaigu/gymapp/bodytech/SuitStandard;->editing:Ljava/lang/ref/WeakReference;

    .line 158
    iget-object v0, v1, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v0, v0, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->macAddress:Ljava/lang/String;

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/BtBridge;->isBodytechMac(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "xems_suit_standard_switch"

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_9

    .line 159
    const-string v0, "xems_param_header"

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 160
    instance-of v2, v0, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_9

    .line 161
    check-cast v0, Landroid/widget/LinearLayout;

    .line 162
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, v1, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v3, v3, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->macAddress:Ljava/lang/String;

    invoke-static {v2, v3, v1}, Lcom/isaigu/gymapp/bodytech/SuitStandard;->chooser(Landroid/content/Context;Ljava/lang/String;Lcom/isaigu/gymapp/train/model/TrainItem;)Landroid/view/View;

    move-result-object v1

    .line 163
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 165
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 166
    const/4 v3, 0x0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v0, v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_7e
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_7e} :catch_7f

    goto :goto_9

    .line 167
    :catch_7f
    move-exception v0

    .line 168
    const-string v1, "SuitStandard.inDialog"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_9

    :cond_86
    move-object v1, v0

    .line 152
    goto :goto_17
.end method

.method static key(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 94
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v0, "std_"

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    const/4 v0, 0x0

    :goto_8
    if-eqz p0, :cond_2e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_2e

    .line 96
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v2

    .line 97
    const/16 v3, 0x30

    if-lt v2, v3, :cond_20

    const/16 v3, 0x39

    if-le v2, v3, :cond_28

    :cond_20
    const/16 v3, 0x41

    if-lt v2, v3, :cond_2b

    const/16 v3, 0x46

    if-gt v2, v3, :cond_2b

    :cond_28
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 95
    :cond_2b
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 99
    :cond_2e
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static picker(Landroid/view/View;)V
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 260
    const/4 v2, 0x0

    :try_start_2
    sput-object v2, Lcom/isaigu/gymapp/bodytech/SuitStandard;->column:Ljava/lang/ref/WeakReference;

    .line 261
    if-eqz p0, :cond_c

    invoke-static {}, Lcom/isaigu/gymapp/bodytech/SuitStandard;->unlocked()Z

    move-result v2

    if-nez v2, :cond_d

    .line 281
    :cond_c
    :goto_c
    return-void

    .line 262
    :cond_d
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 263
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "devicelistview"

    const-string v5, "id"

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v3, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 264
    if-eqz v2, :cond_27

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    :cond_27
    move-object v3, v1

    .line 265
    :goto_28
    if-eqz v3, :cond_51

    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_51

    .line 266
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 267
    instance-of v2, v1, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_90

    move-object v0, v1

    check-cast v0, Landroid/widget/LinearLayout;

    move-object v2, v0

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v2

    if-nez v2, :cond_90

    move-object v0, v1

    check-cast v0, Landroid/widget/LinearLayout;

    move-object v2, v0

    .line 268
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/4 v5, 0x3

    if-lt v2, v5, :cond_90

    .line 271
    :cond_51
    if-eqz v3, :cond_c

    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_c

    .line 272
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 273
    const-string v2, "xems_suit_standard"

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    .line 274
    if-eqz v2, :cond_6c

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 275
    :cond_6c
    new-instance v2, Lcom/isaigu/gymapp/bodytech/SuitStandard$Col;

    invoke-direct {v2, v4, v3}, Lcom/isaigu/gymapp/bodytech/SuitStandard$Col;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 276
    iget-object v4, v2, Lcom/isaigu/gymapp/bodytech/SuitStandard$Col;->view:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v2, v3}, Lcom/isaigu/gymapp/bodytech/SuitStandard$Col;->params(Landroid/view/View;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v4, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 277
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/isaigu/gymapp/bodytech/SuitStandard;->column:Ljava/lang/ref/WeakReference;
    :try_end_87
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_87} :catch_88

    goto :goto_c

    .line 278
    :catch_88
    move-exception v1

    .line 279
    const-string v2, "SuitStandard.picker"

    invoke-static {v2, v1}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_c

    :cond_90
    move-object v3, v1

    .line 270
    goto :goto_28
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 6

    .prologue
    const/4 v1, 0x0

    const/4 v4, 0x0

    .line 82
    sget-object v0, Lcom/isaigu/gymapp/bodytech/SuitStandard;->app:Landroid/content/Context;

    if-nez v0, :cond_14

    if-eqz p0, :cond_14

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :cond_12
    sput-object p0, Lcom/isaigu/gymapp/bodytech/SuitStandard;->app:Landroid/content/Context;

    .line 83
    :cond_14
    sget-object v0, Lcom/isaigu/gymapp/bodytech/SuitStandard;->app:Landroid/content/Context;

    if-nez v0, :cond_37

    .line 85
    :try_start_18
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 86
    instance-of v2, v0, Landroid/content/Context;

    if-eqz v2, :cond_37

    check-cast v0, Landroid/content/Context;

    sput-object v0, Lcom/isaigu/gymapp/bodytech/SuitStandard;->app:Landroid/content/Context;
    :try_end_37
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_37} :catch_46

    .line 90
    :cond_37
    :goto_37
    sget-object v0, Lcom/isaigu/gymapp/bodytech/SuitStandard;->app:Landroid/content/Context;

    if-nez v0, :cond_3d

    move-object v0, v1

    :goto_3c
    return-object v0

    :cond_3d
    sget-object v0, Lcom/isaigu/gymapp/bodytech/SuitStandard;->app:Landroid/content/Context;

    const-string v1, "xems_suit_standard"

    invoke-virtual {v0, v1, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    goto :goto_3c

    .line 87
    :catch_46
    move-exception v0

    goto :goto_37
.end method

.method static set(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 6

    .prologue
    const/4 v0, 0x1

    .line 114
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/SuitStandard;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 115
    if-eqz v1, :cond_9

    if-nez p1, :cond_a

    .line 117
    :cond_9
    :goto_9
    return-void

    .line 116
    :cond_a
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/SuitStandard;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-ne p2, v0, :cond_1c

    :goto_14
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_9

    :cond_1c
    const/4 v0, 0x0

    goto :goto_14
.end method

.method public static toSuit(Lcom/clj/fastble/data/BleDevice;B[B)V
    .registers 9

    .prologue
    const/4 v0, 0x0

    const/16 v5, 0xa

    const/4 v3, 0x1

    .line 122
    if-ne p1, v3, :cond_f

    if-eqz p0, :cond_f

    if-eqz p2, :cond_f

    :try_start_a
    array-length v1, p2

    const/16 v2, 0xb

    if-ge v1, v2, :cond_10

    .line 131
    :cond_f
    :goto_f
    return-void

    .line 124
    :cond_10
    invoke-virtual {p0}, Lcom/clj/fastble/data/BleDevice;->getMac()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/SuitStandard;->get(Ljava/lang/String;)I

    move-result v1

    if-ne v1, v3, :cond_f

    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/BtBridge;->isBodytech(Lcom/clj/fastble/data/BleDevice;)Z

    move-result v1

    if-nez v1, :cond_f

    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/WiBridge;->isWiems(Lcom/clj/fastble/data/BleDevice;)Z

    move-result v1

    if-nez v1, :cond_f

    .line 125
    const/16 v1, 0xa

    new-array v1, v1, [B

    .line 126
    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0xa

    invoke-static {p2, v2, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 127
    :goto_31
    if-ge v0, v5, :cond_f

    add-int/lit8 v2, v0, 0x1

    sget-object v3, Lcom/isaigu/gymapp/bodytech/SuitStandard;->XBODY_SRC:[I

    aget v3, v3, v0

    aget-byte v3, v1, v3

    aput-byte v3, p2, v2
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_3d} :catch_40

    add-int/lit8 v0, v0, 0x1

    goto :goto_31

    .line 128
    :catch_40
    move-exception v0

    .line 129
    const-string v1, "SuitStandard.toSuit"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_f
.end method

.method public static unlocked()Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 73
    :try_start_1
    const-string v1, "com.isaigu.gymapp.widget.XemsLocalStore"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "isAdminSession"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    .line 74
    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 75
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1d} :catch_1f

    move-result v0

    .line 77
    :goto_1e
    return v0

    .line 76
    :catch_1f
    move-exception v1

    goto :goto_1e
.end method
