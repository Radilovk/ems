.class public final Lcom/isaigu/gymapp/bodytech/BtAusTest;
.super Ljava/lang/Object;
.source "BtAusTest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/bodytech/BtAusTest$Dismiss;,
        Lcom/isaigu/gymapp/bodytech/BtAusTest$Stop;,
        Lcom/isaigu/gymapp/bodytech/BtAusTest$Close;,
        Lcom/isaigu/gymapp/bodytech/BtAusTest$Channel;,
        Lcom/isaigu/gymapp/bodytech/BtAusTest$Level;,
        Lcom/isaigu/gymapp/bodytech/BtAusTest$Depth;,
        Lcom/isaigu/gymapp/bodytech/BtAusTest$LevelPick;,
        Lcom/isaigu/gymapp/bodytech/BtAusTest$Carrier;,
        Lcom/isaigu/gymapp/bodytech/BtAusTest$Wave;,
        Lcom/isaigu/gymapp/bodytech/BtAusTest$Preset;,
        Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;
    }
.end annotation


# static fields
.field static final BURST_RATE:I = 0x32

.field static final CARRIERS:[I

.field static final DEPTHS:[I

.field static final LEVELS:[I

.field static final LOG:Ljava/lang/String; = "aus_face_log"

.field static final LOG_MAX:I = 0x28

.field static final PERIOD_MS:I = 0x14

.field static final PLAIN:I = 0x55

.field static final PREFS:Ljava/lang/String; = "xems_bodytech"

.field static final PRESETS:[[I

.field static final PRESET_NAMES:[Ljava/lang/String;

.field static final RAMP_MS:J = 0x5dcL

.field static final TICK_MS:J = 0xc8L


# instance fields
.field final a:Landroid/app/Activity;

.field carrier:I

.field depth:I

.field final handler:Landroid/os/Handler;

.field level:I

.field final mac:Ljava/lang/String;

.field peak:I

.field final prefs:Landroid/content/SharedPreferences;

.field rampFrom:J

.field running:I

.field final sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

.field status:Landroid/widget/TextView;

.field tick:Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;

.field wave:I


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    const/4 v4, 0x5

    const/4 v3, 0x3

    .line 41
    new-array v0, v4, [I

    fill-array-data v0, :array_6c

    sput-object v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->CARRIERS:[I

    .line 43
    const/4 v0, 0x7

    new-array v0, v0, [I

    fill-array-data v0, :array_7a

    sput-object v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->DEPTHS:[I

    .line 45
    const/16 v0, 0xb

    new-array v0, v0, [I

    fill-array-data v0, :array_8c

    sput-object v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->LEVELS:[I

    .line 50
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u0421\u0440\u0430\u0432\u043d\u0435\u043d\u0438\u0435 \u00b7 \u043e\u0431\u0438\u043a\u043d\u043e\u0432\u0435\u043d"

    aput-object v1, v0, v5

    const-string v1, "Aussie \u00b7 \u043a\u043e\u043c\u0444\u043e\u0440\u0442"

    aput-object v1, v0, v6

    const-string v1, "\u26a1 Aussie \u00b7 \u043c\u0430\u043a\u0441\u0438\u043c\u0443\u043c"

    aput-object v1, v0, v7

    const-string v1, "\u0420\u0443\u0441\u043a\u0438 \u0442\u043e\u043a"

    aput-object v1, v0, v3

    const/4 v1, 0x4

    const-string v2, "\u0414\u044a\u043b\u0431\u043e\u043a\u043e \u00b7 500 Hz"

    aput-object v2, v0, v1

    const-string v1, "\u041c\u0435\u043a\u043e \u00b7 4 kHz"

    aput-object v1, v0, v4

    sput-object v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESET_NAMES:[Ljava/lang/String;

    .line 52
    const/4 v0, 0x6

    new-array v0, v0, [[I

    new-array v1, v3, [I

    fill-array-data v1, :array_a6

    aput-object v1, v0, v5

    new-array v1, v3, [I

    fill-array-data v1, :array_b0

    aput-object v1, v0, v6

    new-array v1, v3, [I

    fill-array-data v1, :array_ba

    aput-object v1, v0, v7

    new-array v1, v3, [I

    fill-array-data v1, :array_c4

    aput-object v1, v0, v3

    const/4 v1, 0x4

    new-array v2, v3, [I

    fill-array-data v2, :array_ce

    aput-object v2, v0, v1

    new-array v1, v3, [I

    fill-array-data v1, :array_d8

    aput-object v1, v0, v4

    sput-object v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESETS:[[I

    return-void

    .line 41
    :array_6c
    .array-data 4
        0x55
        0x1f4
        0x3e8
        0x9c4
        0xfa0
    .end array-data

    .line 43
    :array_7a
    .array-data 4
        0x1
        0x2
        0x3
        0x4
        0x6
        0x8
        0xa
    .end array-data

    .line 45
    :array_8c
    .array-data 4
        0x1
        0x3
        0x5
        0x8
        0xc
        0x10
        0x14
        0x19
        0x1e
        0x28
        0x3c
    .end array-data

    .line 52
    :array_a6
    .array-data 4
        0x55
        0x0
        0x0
    .end array-data

    :array_b0
    .array-data 4
        0x3e8
        0x2
        0x1
    .end array-data

    :array_ba
    .array-data 4
        0x3e8
        0x4
        0x0
    .end array-data

    :array_c4
    .array-data 4
        0x9c4
        0xa
        0x0
    .end array-data

    :array_ce
    .array-data 4
        0x1f4
        0x4
        0x0
    .end array-data

    :array_d8
    .array-data 4
        0xfa0
        0x4
        0x0
    .end array-data
.end method

.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 7

    .prologue
    const/4 v3, 0x0

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->handler:Landroid/os/Handler;

    .line 60
    const/16 v0, 0x3e8

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    .line 61
    const/4 v0, 0x4

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    .line 63
    iput v3, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->wave:I

    .line 64
    const/4 v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->level:I

    .line 73
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    .line 74
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->mac:Ljava/lang/String;

    .line 75
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->init(Landroid/content/Context;)V

    .line 76
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "xems_bodytech"

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->prefs:Landroid/content/SharedPreferences;

    .line 77
    const-string v0, "Aussie \u0442\u0435\u0441\u0442 \u00b7 \u043b\u0438\u0446\u0435"

    const-string v1, "\u0415\u0434\u0438\u043d \u043a\u0430\u043d\u0430\u043b \u043d\u0430\u0432\u0435\u0434\u043d\u044a\u0436 \u00b7 \u0441\u0438\u043b\u0430 \u0438 \u0434\u044a\u043b\u0431\u043e\u0447\u0438\u043d\u0430"

    const/16 v2, 0x49c

    invoke-static {p1, v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 78
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/BtAusTest$Dismiss;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Dismiss;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 79
    const-string v0, "\u25a0  \u0421\u0442\u043e\u043f"

    const/4 v1, 0x2

    invoke-static {p1, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 80
    new-instance v1, Lcom/isaigu/gymapp/bodytech/BtAusTest$Stop;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Stop;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 81
    const-string v1, "\u0413\u043e\u0442\u043e\u0432\u043e"

    invoke-static {p1, v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 82
    new-instance v2, Lcom/isaigu/gymapp/bodytech/BtAusTest$Close;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Close;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 83
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v2, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 84
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 85
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 86
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->render()V

    .line 87
    return-void
.end method

.method static hz(I)Ljava/lang/String;
    .registers 4

    .prologue
    .line 101
    const/16 v0, 0x3e8

    if-lt p0, v0, :cond_2b

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    rem-int/lit16 v0, p0, 0x3e8

    if-nez v0, :cond_22

    div-int/lit16 v0, p0, 0x3e8

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_13
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " kHz"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_21
    return-object v0

    :cond_22
    int-to-float v0, p0

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    goto :goto_13

    .line 102
    :cond_2b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Hz"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_21
.end method

.method public static open(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 91
    new-instance v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-direct {v0, p0, p1}, Lcom/isaigu/gymapp/bodytech/BtAusTest;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    .line 92
    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v1, v1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 93
    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    const v1, 0x3f70a3d7    # 0.94f

    invoke-static {p0, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->fitHeight(Landroid/app/Activity;Lcom/isaigu/gymapp/widget/XemsUi$Shell;F)V

    .line 94
    return-void
.end method

.method static us(I)I
    .registers 3

    .prologue
    .line 97
    const/16 v0, 0x55

    if-ne p0, v0, :cond_7

    const/16 v0, 0x168

    :goto_6
    return v0

    :cond_7
    const/16 v0, 0x666

    const v1, 0x7a120

    div-int/2addr v1, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_6
.end method


# virtual methods
.method changed()V
    .registers 3

    .prologue
    .line 288
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    if-eqz v0, :cond_a

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->rampFrom:J

    .line 289
    :cond_a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->render()V

    .line 290
    return-void
.end method

.method charge()D
    .registers 9

    .prologue
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    .line 119
    const-wide v2, 0x40dde20000000000L    # 30600.0

    .line 120
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    const/16 v1, 0x55

    if-ne v0, v1, :cond_1b

    move-wide v0, v2

    .line 121
    :goto_e
    iget v6, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->wave:I

    const/4 v7, 0x1

    if-ne v6, v7, :cond_18

    const-wide v4, 0x3fe47ae147ae147bL    # 0.64

    :cond_18
    mul-double/2addr v0, v4

    div-double/2addr v0, v2

    return-wide v0

    .line 120
    :cond_1b
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    mul-int/2addr v0, v1

    int-to-double v0, v0

    const-wide v6, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v6

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    iget v6, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    invoke-static {v6}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->us(I)I

    move-result v6

    int-to-double v6, v6

    mul-double/2addr v0, v6

    const-wide/high16 v6, 0x4049000000000000L    # 50.0

    mul-double/2addr v0, v6

    goto :goto_e
.end method

.method note()V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 294
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->peak:I

    if-gtz v0, :cond_6

    .line 304
    :goto_5
    return-void

    .line 295
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "C"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/BtSettings;->name(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->hz(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 296
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    const/16 v3, 0x55

    if-ne v0, v3, :cond_93

    const-string v0, ""

    :goto_3f
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->waveName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 \u0434\u043e "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->peak:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " %"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 297
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "aus_face_log"

    const-string v4, ""

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 298
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_af

    new-array v0, v1, [Ljava/lang/String;

    .line 299
    :goto_79
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 300
    :goto_7e
    array-length v2, v0

    if-ge v1, v2, :cond_b6

    const/16 v2, 0x27

    if-ge v1, v2, :cond_b6

    .line 301
    const/16 v2, 0xa

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v4, v0, v1

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 300
    add-int/lit8 v1, v1, 0x1

    goto :goto_7e

    .line 296
    :cond_93
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " ms"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3f

    .line 298
    :cond_af
    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    goto :goto_79

    .line 303
    :cond_b6
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "aus_face_log"

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_5
.end method

.method params()Ljava/lang/String;
    .registers 3

    .prologue
    .line 110
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    const/16 v1, 0x55

    if-ne v0, v1, :cond_1e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u043e\u0431\u0438\u043a\u043d\u043e\u0432\u0435\u043d \u0438\u043c\u043f\u0443\u043b\u0441 85 Hz \u00b7 360 \u00b5s \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->waveName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 111
    :goto_1d
    return-object v0

    :cond_1e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->hz(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 \u043f\u0430\u043a\u0435\u0442 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms \u00d7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x32

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/s \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->us(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b5s "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->waveName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1d
.end method

.method render()V
    .registers 13

    .prologue
    .line 127
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 128
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 129
    const/16 v0, 0x30

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 132
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 133
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const-string v1, "\u041a\u0430\u043d\u0430\u043b \u2014 \u0434\u043e\u043a\u043e\u0441\u043d\u0438, \u0437\u0430 \u0434\u0430 \u0442\u0440\u044a\u0433\u043d\u0435 \u0441\u0430\u043c\u043e \u0442\u043e\u0439"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    const/4 v0, 0x0

    move v3, v0

    :goto_25
    const/4 v0, 0x4

    if-ge v3, v0, :cond_b7

    .line 135
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 136
    const/4 v0, 0x0

    move v2, v0

    :goto_30
    const/4 v0, 0x2

    if-ge v2, v0, :cond_a2

    .line 137
    mul-int/lit8 v0, v3, 0x2

    add-int/2addr v0, v2

    add-int/lit8 v7, v0, 0x1

    .line 138
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    if-ne v7, v0, :cond_9b

    const/4 v0, 0x1

    .line 139
    :goto_3d
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_9d

    const-string v1, "\u25a0  "

    :goto_48
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v9, "C"

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v9, " \u00b7 "

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v7}, Lcom/isaigu/gymapp/bodytech/BtSettings;->name(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 140
    if-eqz v0, :cond_a0

    const/4 v0, 0x0

    .line 139
    :goto_6b
    invoke-static {v8, v1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 141
    new-instance v1, Lcom/isaigu/gymapp/bodytech/BtAusTest$Channel;

    invoke-direct {v1, p0, v7}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Channel;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 142
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v9, 0x42800000    # 64.0f

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v1, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 143
    const/4 v7, 0x1

    if-ne v2, v7, :cond_94

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 144
    :cond_94
    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_30

    .line 138
    :cond_9b
    const/4 v0, 0x0

    goto :goto_3d

    .line 139
    :cond_9d
    const-string v1, "\u25b6  "

    goto :goto_48

    .line 140
    :cond_a0
    const/4 v0, 0x2

    goto :goto_6b

    .line 146
    :cond_a2
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    if-nez v3, :cond_b4

    const/16 v0, 0x8

    :goto_a8
    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v5, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto/16 :goto_25

    .line 146
    :cond_b4
    const/16 v0, 0xa

    goto :goto_a8

    .line 148
    :cond_b7
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const-string v1, ""

    const/high16 v2, 0x41700000    # 15.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v6, 0x1

    invoke-static {v0, v1, v2, v3, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    .line 149
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v2, v3, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 150
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 151
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->showStatus()V

    .line 152
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 156
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 157
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 158
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const-string v3, "\u0421\u0438\u043b\u0430"

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 159
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->level:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " %"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x0

    const/high16 v7, 0x41f00000    # 30.0f

    new-instance v8, Lcom/isaigu/gymapp/bodytech/BtAusTest$Level;

    invoke-direct {v8, p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Level;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;)V

    invoke-static {v1, v3, v6, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->stepper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FLcom/isaigu/gymapp/widget/XemsUi$OnStep;)Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v1

    iget-object v1, v1, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 160
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v1, v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 162
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const-string v1, "\u0414\u044a\u043b\u0431\u043e\u0447\u0438\u043d\u0430"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 163
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    const/16 v1, 0x55

    if-ne v0, v1, :cond_1c4

    const-string v0, "\u2014"

    :goto_156
    iget v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    const/16 v7, 0x55

    if-ne v1, v7, :cond_1db

    const-string v1, "\u0431\u0435\u0437 \u043f\u0430\u043a\u0435\u0442\u0438"

    :goto_15e
    const/high16 v7, 0x41f00000    # 30.0f

    new-instance v8, Lcom/isaigu/gymapp/bodytech/BtAusTest$Depth;

    invoke-direct {v8, p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Depth;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;)V

    invoke-static {v6, v0, v1, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->stepper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FLcom/isaigu/gymapp/widget/XemsUi$OnStep;)Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v0

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 165
    const/high16 v0, 0x3f800000    # 1.0f

    const/16 v1, 0xc

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0, v1, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 168
    const/4 v0, 0x1

    new-array v2, v0, [Landroid/widget/LinearLayout;

    .line 169
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->chipRow(Landroid/content/Context;[Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;

    move-result-object v3

    .line 170
    sget-object v6, Lcom/isaigu/gymapp/bodytech/BtAusTest;->LEVELS:[I

    array-length v7, v6

    const/4 v0, 0x0

    move v1, v0

    :goto_18c
    if-ge v1, v7, :cond_1e0

    aget v8, v6, v1

    .line 171
    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " %"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->level:I

    if-ne v8, v0, :cond_1de

    const/4 v0, 0x1

    :goto_1aa
    sget v11, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v9, v10, v0, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v0

    .line 172
    new-instance v9, Lcom/isaigu/gymapp/bodytech/BtAusTest$LevelPick;

    invoke-direct {v9, p0, v8}, Lcom/isaigu/gymapp/bodytech/BtAusTest$LevelPick;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;I)V

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 173
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/4 v9, 0x0

    aget-object v9, v2, v9

    invoke-static {v8, v9, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->addChip(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 170
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_18c

    .line 163
    :cond_1c4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_156

    :cond_1db
    const-string v1, "\u043f\u0430\u043a\u0435\u0442"

    goto :goto_15e

    .line 171
    :cond_1de
    const/4 v0, 0x0

    goto :goto_1aa

    .line 175
    :cond_1e0
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v5, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const-string v1, "\u041d\u043e\u0441\u0435\u0449\u0430 \u0447\u0435\u0441\u0442\u043e\u0442\u0430"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/16 v2, 0xe

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 179
    const/4 v0, 0x5

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "85 Hz\n\u043e\u0431\u0438\u043a\u043d\u043e\u0432\u0435\u043d"

    aput-object v1, v3, v0

    const/4 v0, 0x1

    const-string v1, "500 Hz\n\u043d\u0430\u0439-\u0434\u044a\u043b\u0431\u043e\u043a\u043e"

    aput-object v1, v3, v0

    const/4 v0, 0x2

    const-string v1, "1 kHz\nAussie"

    aput-object v1, v3, v0

    const/4 v0, 0x3

    const-string v1, "2,5 kHz\n\u0440\u0443\u0441\u043a\u0438"

    aput-object v1, v3, v0

    const/4 v0, 0x4

    const-string v1, "4 kHz\n\u043d\u0430\u0439-\u043c\u0435\u043a\u043e"

    aput-object v1, v3, v0

    .line 180
    const/4 v0, 0x0

    :goto_221
    sget-object v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->CARRIERS:[I

    array-length v1, v1

    if-ge v0, v1, :cond_285

    .line 181
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    aget-object v7, v3, v0

    sget-object v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->CARRIERS:[I

    aget v1, v1, v0

    iget v8, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    if-ne v1, v8, :cond_283

    const/4 v1, 0x1

    :goto_233
    sget v8, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v6, v7, v1, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v1

    .line 182
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v7, 0x40800000    # 4.0f

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v9, 0x40800000    # 4.0f

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v8

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v9, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v1, v6, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 183
    new-instance v6, Lcom/isaigu/gymapp/bodytech/BtAusTest$Carrier;

    sget-object v7, Lcom/isaigu/gymapp/bodytech/BtAusTest;->CARRIERS:[I

    aget v7, v7, v0

    invoke-direct {v6, p0, v7}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Carrier;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;I)V

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 184
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 185
    if-lez v0, :cond_27d

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 186
    :cond_27d
    invoke-virtual {v2, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    add-int/lit8 v0, v0, 0x1

    goto :goto_221

    .line 181
    :cond_283
    const/4 v1, 0x0

    goto :goto_233

    .line 188
    :cond_285
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/4 v1, 0x6

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v5, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const-string v1, "\u0424\u043e\u0440\u043c\u0430"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/16 v2, 0xe

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 191
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 192
    const/4 v0, 0x2

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "\u041f\u0440\u0430\u0432\u043e\u044a\u0433\u044a\u043b\u0435\u043d \u00b7 \u043f\u043e\u0432\u0435\u0447\u0435 \u0437\u0430\u0440\u044f\u0434"

    aput-object v1, v3, v0

    const/4 v0, 0x1

    const-string v1, "\u0421\u0438\u043d\u0443\u0441 \u00b7 \u043f\u043e-\u043c\u0435\u043a\u043e"

    aput-object v1, v3, v0

    .line 193
    const/4 v0, 0x2

    new-array v6, v0, [I

    fill-array-data v6, :array_4a0

    .line 194
    const/4 v0, 0x0

    move v1, v0

    :goto_2bd
    const/4 v0, 0x2

    if-ge v1, v0, :cond_2f9

    .line 195
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    aget-object v8, v3, v1

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->wave:I

    aget v9, v6, v1

    if-ne v0, v9, :cond_2f7

    const/4 v0, 0x1

    :goto_2cb
    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v7, v8, v0, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v0

    .line 196
    new-instance v7, Lcom/isaigu/gymapp/bodytech/BtAusTest$Wave;

    aget v8, v6, v1

    invoke-direct {v7, p0, v8}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Wave;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;I)V

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 197
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, 0x0

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v7, v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 198
    if-lez v1, :cond_2f0

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 199
    :cond_2f0
    invoke-virtual {v2, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2bd

    .line 195
    :cond_2f7
    const/4 v0, 0x0

    goto :goto_2cb

    .line 201
    :cond_2f9
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/4 v1, 0x6

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v5, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "\u0417\u0430\u0440\u044f\u0434 \u2248 \u00d7%.1f \u0441\u043f\u0440\u044f\u043c\u043e \u043e\u0431\u0438\u043a\u043d\u043e\u0432\u0435\u043d\u0438\u044f \u0438\u043c\u043f\u0443\u043b\u0441 (\u043f\u043e \u043f\u0430\u0440\u0430\u043c\u0435\u0442\u0440\u0438\u0442\u0435)"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v6, 0x0

    .line 203
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->charge()D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    aput-object v7, v3, v6

    .line 202
    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41500000    # 13.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v6, 0x1

    invoke-static {v0, v1, v2, v3, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 204
    const/4 v1, 0x0

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v2, v3, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 205
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 207
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const-string v1, "\u041f\u0440\u0435\u043f\u043e\u0440\u044a\u0447\u0430\u043d\u0438"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/16 v2, 0xe

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    const/4 v0, 0x0

    move v3, v0

    :goto_34a
    const/4 v0, 0x3

    if-ge v3, v0, :cond_41f

    .line 209
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 210
    const/4 v0, 0x0

    move v2, v0

    :goto_355
    const/4 v0, 0x2

    if-ge v2, v0, :cond_40b

    .line 211
    mul-int/lit8 v0, v3, 0x2

    add-int v7, v0, v2

    .line 212
    sget-object v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESETS:[[I

    aget-object v0, v0, v7

    const/4 v1, 0x0

    aget v0, v0, v1

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    if-ne v0, v1, :cond_3e8

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    const/16 v1, 0x55

    if-eq v0, v1, :cond_378

    sget-object v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESETS:[[I

    aget-object v0, v0, v7

    const/4 v1, 0x1

    aget v0, v0, v1

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    if-ne v0, v1, :cond_3e8

    :cond_378
    sget-object v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESETS:[[I

    aget-object v0, v0, v7

    const/4 v1, 0x2

    aget v0, v0, v1

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->wave:I

    if-ne v0, v1, :cond_3e8

    const/4 v0, 0x1

    .line 213
    :goto_384
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESET_NAMES:[Ljava/lang/String;

    aget-object v9, v9, v7

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v9, "\n"

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v9, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESETS:[[I

    aget-object v9, v9, v7

    const/4 v10, 0x0

    aget v9, v9, v10

    invoke-static {v9}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->hz(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 214
    sget-object v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESETS:[[I

    aget-object v1, v1, v7

    const/4 v10, 0x0

    aget v1, v1, v10

    const/16 v10, 0x55

    if-ne v1, v10, :cond_3ea

    const-string v1, " \u00b7 360 \u00b5s"

    :goto_3b5
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    .line 213
    invoke-static {v8, v1, v0, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v0

    .line 216
    new-instance v1, Lcom/isaigu/gymapp/bodytech/BtAusTest$Preset;

    invoke-direct {v1, p0, v7}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Preset;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 217
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v1, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 218
    if-lez v2, :cond_3e0

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 219
    :cond_3e0
    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto/16 :goto_355

    .line 212
    :cond_3e8
    const/4 v0, 0x0

    goto :goto_384

    .line 214
    :cond_3ea
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " \u00b7 "

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v10, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESETS:[[I

    aget-object v10, v10, v7

    const/4 v11, 0x1

    aget v10, v10, v11

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v10, " ms"

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3b5

    .line 221
    :cond_40b
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    if-nez v3, :cond_41c

    const/4 v0, 0x6

    :goto_410
    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v5, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto/16 :goto_34a

    .line 221
    :cond_41c
    const/16 v0, 0x8

    goto :goto_410

    .line 223
    :cond_41f
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const-string v1, "\u0414\u044a\u043b\u0431\u043e\u0447\u0438\u043d\u0430 = \u0434\u044a\u043b\u0436\u0438\u043d\u0430 \u043d\u0430 \u043f\u0430\u043a\u0435\u0442\u0430: \u043f\u043e\u0432\u0435\u0447\u0435 ms \u2014 \u043f\u043e\u0432\u0435\u0447\u0435 \u0437\u0430\u0440\u044f\u0434, \u043f\u043e-\u0434\u044a\u043b\u0431\u043e\u043a\u043e \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435 (2\u20134 ms \u0430\u0432\u0441\u0442\u0440\u0430\u043b\u0438\u0439\u0441\u043a\u0438, 10 ms \u0440\u0443\u0441\u043a\u0438). \u0411\u043e\u0446\u043a\u0430\u043d\u0435 \u0431\u0435\u0437 \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435 = \u043b\u043e\u0448 \u043a\u043e\u043d\u0442\u0430\u043a\u0442: \u0441\u0443\u0445 \u043c\u0435\u0442\u0430\u043b \u0434\u043e\u043f\u0438\u0440\u0430 \u043a\u043e\u0436\u0430\u0442\u0430 \u0432 \u043d\u044f\u043a\u043e\u043b\u043a\u043e \u0442\u043e\u0447\u043a\u0438 \u0438 \u0442\u043e\u043a\u044a\u0442 \u0441\u0435 \u0441\u044a\u0431\u0438\u0440\u0430 \u0432 \u0442\u044f\u0445 \u2014 \u043d\u0430\u0432\u043b\u0430\u0436\u043d\u0438 \u043a\u043e\u0436\u0430\u0442\u0430 \u0438\u043b\u0438 \u0442\u044a\u043d\u044a\u043a \u0441\u043b\u043e\u0439 \u0433\u0435\u043b. \u201e\u0421\u0440\u0430\u0432\u043d\u0435\u043d\u0438\u0435\u201c \u043f\u0443\u0441\u043a\u0430 \u043e\u0431\u0438\u043a\u043d\u043e\u0432\u0435\u043d\u0438\u044f \u0438\u043c\u043f\u0443\u043b\u0441 \u043d\u0430 \u0441\u044a\u0449\u0438\u044f \u043a\u0430\u043d\u0430\u043b: \u0430\u043a\u043e \u0442\u043e\u0439 \u0441\u0432\u0438\u0432\u0430, \u0430 Aussie \u043f\u0440\u0438 \u0441\u044a\u0449\u0430\u0442\u0430 \u0441\u0438\u043b\u0430 \u043d\u0435 \u2014 \u0433\u0440\u0430\u043d\u0438\u0446\u0430\u0442\u0430 \u0435 \u0432 \u043a\u043e\u0441\u0442\u044e\u043c\u0430. \u041f\u0440\u0438 \u0441\u043c\u044f\u043d\u0430 \u0441\u0438\u043b\u0430\u0442\u0430 \u0442\u0440\u044a\u0433\u0432\u0430 \u043f\u0430\u043a \u043e\u0442 0 \u0438 \u0441\u0435 \u043a\u0430\u0447\u0432\u0430 \u0437\u0430 1,5 s."

    const/high16 v2, 0x41400000    # 12.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    const/4 v6, 0x0

    invoke-static {v0, v1, v2, v3, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 229
    const/4 v1, 0x0

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v2, v3, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 230
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 231
    const v0, 0x3f8ccccd    # 1.1f

    const/16 v1, 0x18

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v4, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "aus_face_log"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 235
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_49e

    .line 236
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v1, v1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const-string v3, "\u041f\u0440\u043e\u0431\u0438 (\u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0430\u0442\u0430 \u043e\u0442\u0433\u043e\u0440\u0435)"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 237
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v2, 0x41500000    # 13.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v4, 0x0

    invoke-static {v1, v0, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 238
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 239
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v1, v1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/4 v3, 0x4

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    :cond_49e
    return-void

    .line 193
    nop

    :array_4a0
    .array-data 4
        0x0
        0x1
    .end array-data
.end method

.method showStatus()V
    .registers 4

    .prologue
    .line 244
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    if-nez v0, :cond_5

    .line 252
    :goto_4
    return-void

    .line 245
    :cond_5
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    if-nez v0, :cond_2d

    .line 246
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041d\u0438\u0449\u043e \u043d\u0435 \u0440\u0430\u0431\u043e\u0442\u0438 \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->params()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_4

    .line 249
    :cond_2d
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "C"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/BtSettings;->name(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2014 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->shown()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " %  \u00b7  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->params()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 250
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_4
.end method

.method shown()I
    .registers 5

    .prologue
    .line 256
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->rampFrom:J

    sub-long/2addr v0, v2

    .line 257
    const-wide/16 v2, 0x5dc

    cmp-long v2, v0, v2

    if-ltz v2, :cond_10

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->level:I

    .line 258
    :goto_f
    return v0

    :cond_10
    const/4 v2, 0x1

    iget v3, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->level:I

    int-to-float v3, v3

    long-to-float v0, v0

    const v1, 0x44bb8000    # 1500.0f

    div-float/2addr v0, v1

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_f
.end method

.method start(I)V
    .registers 4

    .prologue
    .line 264
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->stop()V

    .line 265
    :cond_7
    iput p1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    .line 266
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->peak:I

    .line 267
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->rampFrom:J

    .line 268
    new-instance v0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->tick:Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;

    .line 269
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->tick:Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->run()V

    .line 270
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->render()V

    .line 271
    return-void
.end method

.method stop()V
    .registers 11

    .prologue
    const/4 v1, 0x0

    .line 274
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->tick:Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;

    if-eqz v0, :cond_13

    .line 275
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->tick:Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;

    iput-boolean v1, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->live:Z

    .line 276
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->tick:Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 277
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->tick:Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;

    .line 279
    :cond_13
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    if-eqz v0, :cond_27

    .line 280
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->mac:Ljava/lang/String;

    const/4 v5, -0x1

    const/4 v8, 0x1

    move v2, v1

    move v3, v1

    move v4, v1

    move v6, v1

    move v7, v1

    move v9, v1

    invoke-static/range {v0 .. v9}, Lcom/isaigu/gymapp/bodytech/BtBridge;->test(Ljava/lang/String;IIIIIIIIZ)Ljava/lang/String;

    .line 281
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->note()V

    .line 283
    :cond_27
    iput v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    .line 284
    return-void
.end method

.method waveName()Ljava/lang/String;
    .registers 3

    .prologue
    .line 106
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->wave:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    const-string v0, "\u0441\u0438\u043d\u0443\u0441"

    :goto_7
    return-object v0

    :cond_8
    const-string v0, "\u043f\u0440\u0430\u0432\u043e\u044a\u0433\u044a\u043b\u0435\u043d"

    goto :goto_7
.end method
