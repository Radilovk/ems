.class public final Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;
.super Ljava/lang/Object;
.source "VrCoachOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Refresh;,
        Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Click;,
        Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;
    }
.end annotation


# static fields
.field private static final BUBBLE_DP:I = 0x38

.field private static final CARD_DP:I = 0x110

.field static final HORIZON:Ljava/lang/String; = "com.oculus.twilight"

.field private static final MAIN:Landroid/os/Handler;

.field private static final REFRESH_MS:J = 0xfaL

.field private static app:Landroid/content/Context;

.field private static bubble:Landroid/widget/TextView;

.field private static card:Landroid/widget/LinearLayout;

.field private static cueBoth:Landroid/widget/TextView;

.field private static cueL:Landroid/widget/TextView;

.field private static cueR:Landroid/widget/TextView;

.field private static emsStart:Landroid/widget/TextView;

.field private static emsStop:Landroid/widget/TextView;

.field private static gPause:Landroid/widget/TextView;

.field private static gResume:Landroid/widget/TextView;

.field private static lp:Landroid/view/WindowManager$LayoutParams;

.field private static middle:Landroid/widget/TextView;

.field private static refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Refresh;

.field private static root:Landroid/widget/FrameLayout;

.field private static sayPraise:Landroid/widget/TextView;

.field private static wm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 40
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/widget/LinearLayout;
    .registers 1

    .prologue
    .line 35
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->card:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic access$100()Landroid/widget/TextView;
    .registers 1

    .prologue
    .line 35
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->bubble:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1000()Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Refresh;
    .registers 1

    .prologue
    .line 35
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Refresh;

    return-object v0
.end method

.method static synthetic access$1100()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 35
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$200(I)V
    .registers 1

    .prologue
    .line 35
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->resize(I)V

    return-void
.end method

.method static synthetic access$300(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 35
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400()V
    .registers 0

    .prologue
    .line 35
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->toBack()V

    return-void
.end method

.method static synthetic access$500()Landroid/content/Context;
    .registers 1

    .prologue
    .line 35
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->app:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$600()V
    .registers 0

    .prologue
    .line 35
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->refreshNow()V

    return-void
.end method

.method static synthetic access$700()Landroid/view/WindowManager$LayoutParams;
    .registers 1

    .prologue
    .line 35
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->lp:Landroid/view/WindowManager$LayoutParams;

    return-object v0
.end method

.method static synthetic access$800()Landroid/widget/FrameLayout;
    .registers 1

    .prologue
    .line 35
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->root:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$900()Landroid/view/WindowManager;
    .registers 1

    .prologue
    .line 35
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->wm:Landroid/view/WindowManager;

    return-object v0
.end method

.method private static btn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 7

    .prologue
    .line 195
    invoke-static {p0, p1, p2}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 196
    const/4 v1, 0x2

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 197
    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Click;

    invoke-direct {v1, p3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Click;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 198
    return-object v0
.end method

.method public static hide()V
    .registers 2

    .prologue
    const/4 v1, 0x0

    .line 183
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->root:Landroid/widget/FrameLayout;

    .line 184
    sput-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->root:Landroid/widget/FrameLayout;

    .line 185
    sput-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Refresh;

    .line 186
    if-eqz v0, :cond_12

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->wm:Landroid/view/WindowManager;

    if-eqz v1, :cond_12

    .line 188
    :try_start_d
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_12} :catch_13

    .line 192
    :cond_12
    :goto_12
    return-void

    .line 189
    :catch_13
    move-exception v0

    goto :goto_12
.end method

.method public static isShown()Z
    .registers 1

    .prologue
    .line 62
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method private static refreshNow()V
    .registers 8

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x4

    const/4 v1, 0x0

    .line 202
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_8

    .line 221
    :goto_7
    return-void

    .line 205
    :cond_8
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->emsRunning()Z

    move-result v4

    .line 206
    sget-object v5, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->emsStop:Landroid/widget/TextView;

    if-eqz v4, :cond_87

    move v0, v1

    :goto_11
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 207
    sget-object v5, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->emsStart:Landroid/widget/TextView;

    if-eqz v4, :cond_89

    move v0, v2

    :goto_19
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 208
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->view()Lcom/isaigu/gymapp/wearable/vr/VrView;

    move-result-object v6

    .line 209
    if-eqz v6, :cond_8b

    invoke-virtual {v6}, Lcom/isaigu/gymapp/wearable/vr/VrView;->paused()Z

    move-result v0

    if-eqz v0, :cond_8b

    move v5, v3

    .line 210
    :goto_29
    if-eqz v6, :cond_8d

    iget-boolean v0, v6, Lcom/isaigu/gymapp/wearable/vr/VrView;->layer:Z

    if-eqz v0, :cond_8d

    move v0, v3

    .line 211
    :goto_30
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->gPause:Landroid/widget/TextView;

    if-nez v0, :cond_8f

    if-nez v5, :cond_8f

    move v4, v1

    :goto_37
    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 212
    sget-object v7, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->gResume:Landroid/widget/TextView;

    if-nez v0, :cond_91

    if-eqz v5, :cond_91

    move v4, v1

    :goto_41
    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 213
    sget-object v5, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->cueBoth:Landroid/widget/TextView;

    if-eqz v0, :cond_93

    move v4, v1

    :goto_49
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 214
    sget-object v5, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->middle:Landroid/widget/TextView;

    if-eqz v0, :cond_95

    move v4, v2

    :goto_51
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 215
    sget-object v5, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->cueL:Landroid/widget/TextView;

    if-eqz v0, :cond_97

    move v4, v1

    :goto_59
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 216
    sget-object v5, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->sayPraise:Landroid/widget/TextView;

    if-eqz v0, :cond_99

    move v4, v2

    :goto_61
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 217
    sget-object v4, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->cueR:Landroid/widget/TextView;

    if-eqz v0, :cond_69

    move v2, v1

    :cond_69
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 218
    invoke-static {v6, v3}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->alert(Lcom/isaigu/gymapp/wearable/vr/VrView;Z)Ljava/lang/String;

    move-result-object v0

    .line 219
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->bubble:Landroid/widget/TextView;

    if-eqz v0, :cond_9b

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    :goto_76
    sget-object v3, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->app:Landroid/content/Context;

    const/high16 v4, 0x41e00000    # 28.0f

    .line 220
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    .line 219
    invoke-static {v0, v3, v1, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_7

    :cond_87
    move v0, v2

    .line 206
    goto :goto_11

    :cond_89
    move v0, v1

    .line 207
    goto :goto_19

    :cond_8b
    move v5, v1

    .line 209
    goto :goto_29

    :cond_8d
    move v0, v1

    .line 210
    goto :goto_30

    :cond_8f
    move v4, v2

    .line 211
    goto :goto_37

    :cond_91
    move v4, v2

    .line 212
    goto :goto_41

    :cond_93
    move v4, v2

    .line 213
    goto :goto_49

    :cond_95
    move v4, v1

    .line 214
    goto :goto_51

    :cond_97
    move v4, v2

    .line 215
    goto :goto_59

    :cond_99
    move v4, v1

    .line 216
    goto :goto_61

    .line 219
    :cond_9b
    if-eqz v6, :cond_a0

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO:I

    goto :goto_76

    :cond_a0
    const v0, -0xa39440

    goto :goto_76
.end method

.method private static resize(I)V
    .registers 4

    .prologue
    .line 228
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->lp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_8

    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_9

    .line 236
    :cond_8
    :goto_8
    return-void

    .line 231
    :cond_9
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->lp:Landroid/view/WindowManager$LayoutParams;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->app:Landroid/content/Context;

    int-to-float v2, p0

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 233
    :try_start_14
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->root:Landroid/widget/FrameLayout;

    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_1d} :catch_1e

    goto :goto_8

    .line 234
    :catch_1e
    move-exception v0

    goto :goto_8
.end method

.method static show(Landroid/content/Context;)V
    .registers 12

    .prologue
    const/high16 v10, 0x42000000    # 32.0f

    const/4 v9, 0x6

    const/4 v8, 0x0

    const/4 v7, 0x2

    const/high16 v6, 0x3f800000    # 1.0f

    .line 100
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_c

    .line 180
    :goto_b
    return-void

    .line 103
    :cond_c
    sput-object p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->app:Landroid/content/Context;

    .line 104
    const-string v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->wm:Landroid/view/WindowManager;

    .line 105
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_2e4

    const/16 v3, 0x7f6

    .line 107
    :goto_20
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/high16 v1, 0x43880000    # 272.0f

    invoke-static {p0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, -0x2

    const/16 v4, 0x8

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 109
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->lp:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x800035

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 110
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->lp:Landroid/view/WindowManager$LayoutParams;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 111
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->lp:Landroid/view/WindowManager$LayoutParams;

    const/high16 v1, 0x42700000    # 60.0f

    invoke-static {p0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 113
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->root:Landroid/widget/FrameLayout;

    .line 114
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->card:Landroid/widget/LinearLayout;

    .line 115
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->card:Landroid/widget/LinearLayout;

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    const/16 v2, 0xf0

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v1

    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->STROKE:I

    .line 116
    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 115
    invoke-static {v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 117
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->card:Landroid/widget/LinearLayout;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p0, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 119
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 120
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 121
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u22ee\u22ee  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u041f\u0443\u043b\u0442 VR"

    const-string v3, "VR coach"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41600000    # 14.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v4, 0x1

    invoke-static {p0, v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 122
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v8, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    const-string v1, "\u2013"

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v4, 0x20

    invoke-static {p0, v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    .line 124
    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Click;

    invoke-direct {v2, v8}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Click;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    const-string v1, "\u2715"

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v4, 0x20

    invoke-static {p0, v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    .line 127
    new-instance v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Click;

    invoke-direct {v2, v7}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Click;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 128
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 129
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 130
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;

    invoke-direct {v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 132
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;-><init>(Landroid/content/Context;Z)V

    .line 135
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x437a0000    # 250.0f

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x433e0000    # 190.0f

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 136
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 137
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 140
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 141
    const-string v2, "\u275a\u275a \u0415\u041c\u0421"

    const-string v3, "\u275a\u275a EMS"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    const/4 v4, 0x3

    invoke-static {p0, v2, v3, v4}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->btn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->emsStop:Landroid/widget/TextView;

    .line 142
    const-string v2, "\u25b6 \u0415\u041c\u0421"

    const-string v3, "\u25b6 EMS"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    invoke-static {p0, v2, v8, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->btn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->emsStart:Landroid/widget/TextView;

    .line 143
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->emsStop:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 144
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->emsStart:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 145
    invoke-static {v6, v8, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 147
    const-string v2, "\u275a\u275a \u0418\u0433\u0440\u0430"

    const-string v3, "\u275a\u275a Game"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {p0, v2, v7, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->btn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->gPause:Landroid/widget/TextView;

    .line 148
    const-string v2, "\u25b6 \u0418\u0433\u0440\u0430"

    const-string v3, "\u25b6 Game"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x5

    invoke-static {p0, v2, v8, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->btn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->gResume:Landroid/widget/TextView;

    .line 149
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->gPause:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 150
    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->gResume:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 151
    const-string v2, "\ud83d\udcf3 \u0414\u0432\u0435\u0442\u0435"

    const-string v3, "\ud83d\udcf3 Both"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xa

    invoke-static {p0, v2, v7, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->btn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->cueBoth:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 152
    invoke-static {v6, v9, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->card:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 155
    const-string v1, "\u2316 \u0426\u0435\u043d\u0442\u0440\u0438\u0440\u0430\u0439"

    const-string v2, "\u2316 Centre"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v7, v9}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->btn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v6, v8, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 157
    const-string v2, "\u25ce \u0421\u0440\u0435\u0434\u0430\u0442\u0430"

    const-string v3, "\u25ce Middle"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x7

    invoke-static {p0, v2, v7, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->btn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->middle:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 158
    const-string v2, "\ud83d\udcf3 \u041b\u044f\u0432\u0430"

    const-string v3, "\ud83d\udcf3 Left"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xb

    invoke-static {p0, v2, v7, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->btn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->cueL:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 159
    invoke-static {v6, v9, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->card:Landroid/widget/LinearLayout;

    invoke-static {p0, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 162
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 163
    const-string v2, "\ud83d\udc4d \u0411\u0440\u0430\u0432\u043e!"

    const-string v3, "\ud83d\udc4d Great!"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x8

    invoke-static {p0, v2, v7, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->btn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->sayPraise:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 164
    const-string v2, "\ud83d\udcf3 \u0414\u044f\u0441\u043d\u0430"

    const-string v3, "\ud83d\udcf3 Right"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xc

    invoke-static {p0, v2, v7, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->btn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->cueR:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 165
    invoke-static {v6, v8, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    const-string v1, "\u21a9 XEMS"

    const-string v2, "\u21a9 XEMS"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    const/16 v3, 0x9

    invoke-static {p0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->btn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v6, v9, p0}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->card:Landroid/widget/LinearLayout;

    invoke-static {p0, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->root:Landroid/widget/FrameLayout;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 170
    const-string v0, "VR"

    const v1, -0xa39440

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->ON_ACCENT:I

    const/16 v3, 0x38

    invoke-static {p0, v0, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->bubble:Landroid/widget/TextView;

    .line 171
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->bubble:Landroid/widget/TextView;

    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Click;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Click;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 172
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->bubble:Landroid/widget/TextView;

    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;

    invoke-direct {v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 173
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->bubble:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 174
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->root:Landroid/widget/FrameLayout;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->bubble:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x42600000    # 56.0f

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x42600000    # 56.0f

    invoke-static {p0, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->root:Landroid/widget/FrameLayout;

    sget-object v2, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->refreshNow()V

    .line 178
    new-instance v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Refresh;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Refresh;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Refresh;

    .line 179
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Refresh;

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_b

    .line 106
    :cond_2e4
    const/16 v3, 0x7d2

    goto/16 :goto_20
.end method

.method public static startCast(Landroid/app/Activity;)V
    .registers 5

    .prologue
    .line 67
    if-nez p0, :cond_3

    .line 97
    :goto_2
    return-void

    .line 71
    :cond_3
    :try_start_3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_4c

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_4c

    .line 72
    const-string v0, "\u0420\u0430\u0437\u0440\u0435\u0448\u0438 \u201e\u041f\u043e\u043a\u0430\u0437\u0432\u0430\u043d\u0435 \u0432\u044a\u0440\u0445\u0443 \u0434\u0440\u0443\u0433\u0438 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f\u201c \u2014 \u0442\u0430\u043a\u0430 \u043f\u0443\u043b\u0442\u044a\u0442 \u0441\u0442\u043e\u0438 \u0432\u044a\u0440\u0445\u0443 \u043a\u0430\u0440\u0442\u0438\u043d\u0430\u0442\u0430"

    const-string v1, "Allow \"Display over other apps\" \u2014 so the pult stays over the picture"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 73
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 74
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 75
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 74
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_44
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_44} :catch_45

    goto :goto_2

    .line 94
    :catch_45
    move-exception v0

    .line 95
    const-string v1, "VrCoachOverlay.startCast"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2

    .line 78
    :cond_4c
    :try_start_4c
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "com.oculus.twilight"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 79
    if-nez v0, :cond_7b

    .line 80
    const-string v0, "\u0418\u043d\u0441\u0442\u0430\u043b\u0438\u0440\u0430\u0439 Meta Horizon \u043d\u0430 \u0442\u0430\u0431\u043b\u0435\u0442\u0430 \u2014 \u0441 \u043d\u0435\u0433\u043e \u043e\u0447\u0438\u043b\u0430\u0442\u0430 \u043f\u0440\u0430\u0449\u0430\u0442 \u043a\u0430\u0440\u0442\u0438\u043d\u0430\u0442\u0430"

    const-string v1, "Install Meta Horizon on the tablet \u2014 the headset casts to it"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 81
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_68
    .catch Ljava/lang/Throwable; {:try_start_4c .. :try_end_68} :catch_45

    .line 83
    :try_start_68
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    const-string v2, "market://details?id=com.oculus.twilight"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_78
    .catch Ljava/lang/Throwable; {:try_start_68 .. :try_end_78} :catch_79

    goto :goto_2

    .line 84
    :catch_79
    move-exception v0

    goto :goto_2

    .line 88
    :cond_7b
    :try_start_7b
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->show(Landroid/content/Context;)V

    .line 89
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 90
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 91
    const-string v0, "\u0412 \u043e\u0447\u0438\u043b\u0430\u0442\u0430: \u041a\u0430\u043c\u0435\u0440\u0430 \u2192 Cast \u2192 Meta Horizon app"

    const-string v1, "On the headset: Camera \u2192 Cast \u2192 Meta Horizon app"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 92
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 93
    const-string v0, "vr"

    const-string v1, "coach cast: overlay + Horizon"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/WearableBleDiagLog;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a1
    .catch Ljava/lang/Throwable; {:try_start_7b .. :try_end_a1} :catch_45

    goto/16 :goto_2
.end method

.method private static toBack()V
    .registers 3

    .prologue
    .line 239
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->app:Landroid/content/Context;

    .line 240
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->hide()V

    .line 241
    if-nez v0, :cond_8

    .line 249
    :cond_7
    :goto_7
    return-void

    .line 244
    :cond_8
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 245
    if-eqz v1, :cond_7

    .line 246
    const/high16 v2, 0x10020000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 247
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_7
.end method

.method private static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 224
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/widget/XemsLang;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
