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
        Lcom/isaigu/gymapp/bodytech/BtAusTest$Preset;,
        Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;
    }
.end annotation


# static fields
.field static final BURST_RATE:I = 0x32

.field static final CARRIERS:[I

.field static final DEPTH_MAX:I = 0x4

.field static final DEPTH_MIN:I = 0x1

.field static final LEVELS:[I

.field static final LOG:Ljava/lang/String; = "aus_face_log"

.field static final LOG_MAX:I = 0x28

.field static final PERIOD_MS:I = 0x14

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


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .prologue
    const/4 v6, 0x4

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v3, 0x3

    const/4 v2, 0x2

    .line 37
    new-array v0, v3, [I

    fill-array-data v0, :array_4a

    sput-object v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->CARRIERS:[I

    .line 40
    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_54

    sput-object v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->LEVELS:[I

    .line 45
    new-array v0, v6, [Ljava/lang/String;

    const-string v1, "\u041d\u0430\u0447\u0430\u043b\u043e \u00b7 \u043d\u0430\u0439-\u043c\u0435\u043a\u043e"

    aput-object v1, v0, v4

    const-string v1, "\u041b\u0438\u0446\u0435 \u00b7 \u043c\u0435\u043a\u043e"

    aput-object v1, v0, v5

    const-string v1, "Aussie \u00b7 \u043a\u043e\u043c\u0444\u043e\u0440\u0442"

    aput-object v1, v0, v2

    const-string v1, "Aussie \u00b7 \u0441\u0438\u043b\u0430"

    aput-object v1, v0, v3

    sput-object v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESET_NAMES:[Ljava/lang/String;

    .line 46
    new-array v0, v6, [[I

    new-array v1, v2, [I

    fill-array-data v1, :array_6a

    aput-object v1, v0, v4

    new-array v1, v2, [I

    fill-array-data v1, :array_72

    aput-object v1, v0, v5

    new-array v1, v2, [I

    fill-array-data v1, :array_7a

    aput-object v1, v0, v2

    new-array v1, v2, [I

    fill-array-data v1, :array_82

    aput-object v1, v0, v3

    sput-object v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESETS:[[I

    return-void

    .line 37
    :array_4a
    .array-data 4
        0x3e8
        0x7d0
        0xfa0
    .end array-data

    .line 40
    :array_54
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
    .end array-data

    .line 46
    :array_6a
    .array-data 4
        0xfa0
        0x2
    .end array-data

    :array_72
    .array-data 4
        0x7d0
        0x2
    .end array-data

    :array_7a
    .array-data 4
        0x3e8
        0x2
    .end array-data

    :array_82
    .array-data 4
        0x3e8
        0x4
    .end array-data
.end method

.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 8

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->handler:Landroid/os/Handler;

    .line 53
    const/16 v0, 0xfa0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    .line 54
    iput v4, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    .line 55
    const/4 v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->level:I

    .line 64
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    .line 65
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->mac:Ljava/lang/String;

    .line 66
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->init(Landroid/content/Context;)V

    .line 67
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "xems_bodytech"

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->prefs:Landroid/content/SharedPreferences;

    .line 68
    const-string v0, "Aussie \u0442\u0435\u0441\u0442 \u00b7 \u043b\u0438\u0446\u0435"

    const-string v1, "\u0415\u0434\u0438\u043d \u043a\u0430\u043d\u0430\u043b \u043d\u0430\u0432\u0435\u0434\u043d\u044a\u0436 \u00b7 \u0441\u0438\u043b\u0430 \u0438 \u0434\u044a\u043b\u0431\u043e\u0447\u0438\u043d\u0430"

    const/16 v2, 0x49c

    invoke-static {p1, v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 69
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/BtAusTest$Dismiss;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Dismiss;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 70
    const-string v0, "\u25a0  \u0421\u0442\u043e\u043f"

    invoke-static {p1, v0, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 71
    new-instance v1, Lcom/isaigu/gymapp/bodytech/BtAusTest$Stop;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Stop;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    const-string v1, "\u0413\u043e\u0442\u043e\u0432\u043e"

    invoke-static {p1, v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 73
    new-instance v2, Lcom/isaigu/gymapp/bodytech/BtAusTest$Close;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Close;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v2, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 75
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 76
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 77
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->render()V

    .line 78
    return-void
.end method

.method public static open(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 82
    new-instance v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-direct {v0, p0, p1}, Lcom/isaigu/gymapp/bodytech/BtAusTest;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    .line 83
    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v1, v1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 84
    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    const v1, 0x3f70a3d7    # 0.94f

    invoke-static {p0, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->fitHeight(Landroid/app/Activity;Lcom/isaigu/gymapp/widget/XemsUi$Shell;F)V

    .line 85
    return-void
.end method

.method static us(I)I
    .registers 3

    .prologue
    .line 88
    const/16 v0, 0x1f4

    const v1, 0x7a120

    div-int/2addr v1, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method


# virtual methods
.method changed()V
    .registers 3

    .prologue
    .line 236
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    if-eqz v0, :cond_a

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->rampFrom:J

    .line 237
    :cond_a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->render()V

    .line 238
    return-void
.end method

.method note()V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 242
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->peak:I

    if-gtz v0, :cond_6

    .line 252
    :goto_5
    return-void

    .line 243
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

    div-int/lit16 v2, v2, 0x3e8

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " kHz \u00b7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ms \u00b7 \u0434\u043e "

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

    .line 245
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "aus_face_log"

    const-string v4, ""

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 246
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_83

    new-array v0, v1, [Ljava/lang/String;

    .line 247
    :goto_69
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 248
    :goto_6e
    array-length v2, v0

    if-ge v1, v2, :cond_8a

    const/16 v2, 0x27

    if-ge v1, v2, :cond_8a

    .line 249
    const/16 v2, 0xa

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v4, v0, v1

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    add-int/lit8 v1, v1, 0x1

    goto :goto_6e

    .line 246
    :cond_83
    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    goto :goto_69

    .line 251
    :cond_8a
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
    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    div-int/lit16 v1, v1, 0x3e8

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " kHz \u00b7 \u043f\u0430\u043a\u0435\u0442 "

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

    const-string v1, " \u00b5s \u0441\u0438\u043d\u0443\u0441"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method render()V
    .registers 13

    .prologue
    .line 98
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 99
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 100
    const/16 v0, 0x30

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 103
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 104
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const-string v1, "\u041a\u0430\u043d\u0430\u043b \u2014 \u0434\u043e\u043a\u043e\u0441\u043d\u0438, \u0437\u0430 \u0434\u0430 \u0442\u0440\u044a\u0433\u043d\u0435 \u0441\u0430\u043c\u043e \u0442\u043e\u0439"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 105
    const/4 v0, 0x0

    move v3, v0

    :goto_25
    const/4 v0, 0x4

    if-ge v3, v0, :cond_b7

    .line 106
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 107
    const/4 v0, 0x0

    move v2, v0

    :goto_30
    const/4 v0, 0x2

    if-ge v2, v0, :cond_a2

    .line 108
    mul-int/lit8 v0, v3, 0x2

    add-int/2addr v0, v2

    add-int/lit8 v7, v0, 0x1

    .line 109
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    if-ne v7, v0, :cond_9b

    const/4 v0, 0x1

    .line 110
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

    .line 111
    if-eqz v0, :cond_a0

    const/4 v0, 0x0

    .line 110
    :goto_6b
    invoke-static {v8, v1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 112
    new-instance v1, Lcom/isaigu/gymapp/bodytech/BtAusTest$Channel;

    invoke-direct {v1, p0, v7}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Channel;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v9, 0x42800000    # 64.0f

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v1, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 114
    const/4 v7, 0x1

    if-ne v2, v7, :cond_94

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 115
    :cond_94
    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_30

    .line 109
    :cond_9b
    const/4 v0, 0x0

    goto :goto_3d

    .line 110
    :cond_9d
    const-string v1, "\u25b6  "

    goto :goto_48

    .line 111
    :cond_a0
    const/4 v0, 0x2

    goto :goto_6b

    .line 117
    :cond_a2
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    if-nez v3, :cond_b4

    const/16 v0, 0x8

    :goto_a8
    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v5, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto/16 :goto_25

    .line 117
    :cond_b4
    const/16 v0, 0xa

    goto :goto_a8

    .line 119
    :cond_b7
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const-string v1, ""

    const/high16 v2, 0x41700000    # 15.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v6, 0x1

    invoke-static {v0, v1, v2, v3, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    .line 120
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v2, v3, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 121
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->showStatus()V

    .line 123
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 127
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 128
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 129
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const-string v5, "\u0421\u0438\u043b\u0430"

    invoke-static {v2, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 130
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->level:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " %"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/high16 v7, 0x41f00000    # 30.0f

    new-instance v8, Lcom/isaigu/gymapp/bodytech/BtAusTest$Level;

    invoke-direct {v8, p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Level;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;)V

    invoke-static {v2, v5, v6, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->stepper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FLcom/isaigu/gymapp/widget/XemsUi$OnStep;)Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v2

    iget-object v2, v2, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 131
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 133
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const-string v5, "\u0414\u044a\u043b\u0431\u043e\u0447\u0438\u043d\u0430"

    invoke-static {v2, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ms"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "\u043f\u0430\u043a\u0435\u0442"

    const/high16 v7, 0x41f00000    # 30.0f

    new-instance v8, Lcom/isaigu/gymapp/bodytech/BtAusTest$Depth;

    invoke-direct {v8, p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Depth;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;)V

    invoke-static {v2, v5, v6, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->stepper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FLcom/isaigu/gymapp/widget/XemsUi$OnStep;)Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v2

    iget-object v2, v2, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 135
    const/high16 v2, 0x3f800000    # 1.0f

    const/16 v5, 0xc

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v2, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    const/4 v0, 0x1

    new-array v2, v0, [Landroid/widget/LinearLayout;

    .line 139
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->chipRow(Landroid/content/Context;[Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;

    move-result-object v5

    .line 140
    sget-object v6, Lcom/isaigu/gymapp/bodytech/BtAusTest;->LEVELS:[I

    array-length v7, v6

    const/4 v0, 0x0

    move v1, v0

    :goto_193
    if-ge v1, v7, :cond_1cd

    aget v8, v6, v1

    .line 141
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

    if-ne v8, v0, :cond_1cb

    const/4 v0, 0x1

    :goto_1b1
    sget v11, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v9, v10, v0, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v0

    .line 142
    new-instance v9, Lcom/isaigu/gymapp/bodytech/BtAusTest$LevelPick;

    invoke-direct {v9, p0, v8}, Lcom/isaigu/gymapp/bodytech/BtAusTest$LevelPick;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;I)V

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/4 v9, 0x0

    aget-object v9, v2, v9

    invoke-static {v8, v9, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->addChip(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 140
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_193

    .line 141
    :cond_1cb
    const/4 v0, 0x0

    goto :goto_1b1

    .line 145
    :cond_1cd
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v3, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const-string v1, "\u041d\u043e\u0441\u0435\u0449\u0430 \u0447\u0435\u0441\u0442\u043e\u0442\u0430"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/16 v2, 0xe

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 149
    const/4 v0, 0x3

    new-array v5, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "1 kHz \u00b7 \u043d\u0430\u0439-\u0441\u0438\u043b\u043d\u043e"

    aput-object v1, v5, v0

    const/4 v0, 0x1

    const-string v1, "2 kHz"

    aput-object v1, v5, v0

    const/4 v0, 0x2

    const-string v1, "4 kHz \u00b7 \u043d\u0430\u0439-\u043c\u0435\u043a\u043e"

    aput-object v1, v5, v0

    .line 150
    const/4 v0, 0x0

    :goto_204
    sget-object v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->CARRIERS:[I

    array-length v1, v1

    if-ge v0, v1, :cond_245

    .line 151
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    aget-object v7, v5, v0

    sget-object v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->CARRIERS:[I

    aget v1, v1, v0

    iget v8, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    if-ne v1, v8, :cond_243

    const/4 v1, 0x1

    :goto_216
    sget v8, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v6, v7, v1, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v1

    .line 152
    new-instance v6, Lcom/isaigu/gymapp/bodytech/BtAusTest$Carrier;

    sget-object v7, Lcom/isaigu/gymapp/bodytech/BtAusTest;->CARRIERS:[I

    aget v7, v7, v0

    invoke-direct {v6, p0, v7}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Carrier;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;I)V

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 153
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 154
    if-lez v0, :cond_23d

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 155
    :cond_23d
    invoke-virtual {v2, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    add-int/lit8 v0, v0, 0x1

    goto :goto_204

    .line 151
    :cond_243
    const/4 v1, 0x0

    goto :goto_216

    .line 157
    :cond_245
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/4 v1, 0x6

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 159
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const-string v1, "\u041f\u0440\u0435\u043f\u043e\u0440\u044a\u0447\u0430\u043d\u0438"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/16 v2, 0xe

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    const/4 v0, 0x0

    move v2, v0

    :goto_264
    const/4 v0, 0x2

    if-ge v2, v0, :cond_30b

    .line 161
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 162
    const/4 v0, 0x0

    move v1, v0

    :goto_26f
    const/4 v0, 0x2

    if-ge v1, v0, :cond_2f7

    .line 163
    mul-int/lit8 v0, v2, 0x2

    add-int v6, v0, v1

    .line 164
    sget-object v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESETS:[[I

    aget-object v0, v0, v6

    const/4 v7, 0x0

    aget v0, v0, v7

    iget v7, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    if-ne v0, v7, :cond_2f5

    sget-object v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESETS:[[I

    aget-object v0, v0, v6

    const/4 v7, 0x1

    aget v0, v0, v7

    iget v7, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    if-ne v0, v7, :cond_2f5

    const/4 v0, 0x1

    .line 165
    :goto_28d
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESET_NAMES:[Ljava/lang/String;

    aget-object v9, v9, v6

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget-object v9, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESETS:[[I

    aget-object v9, v9, v6

    const/4 v10, 0x0

    aget v9, v9, v10

    div-int/lit16 v9, v9, 0x3e8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " kHz \u00b7 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget-object v9, Lcom/isaigu/gymapp/bodytech/BtAusTest;->PRESETS:[[I

    aget-object v9, v9, v6

    const/4 v10, 0x1

    aget v9, v9, v10

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " ms"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    invoke-static {v7, v8, v0, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v0

    .line 167
    new-instance v7, Lcom/isaigu/gymapp/bodytech/BtAusTest$Preset;

    invoke-direct {v7, p0, v6}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Preset;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;I)V

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 168
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 169
    if-lez v1, :cond_2ed

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 170
    :cond_2ed
    invoke-virtual {v5, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_26f

    .line 164
    :cond_2f5
    const/4 v0, 0x0

    goto :goto_28d

    .line 172
    :cond_2f7
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    if-nez v2, :cond_308

    const/4 v0, 0x6

    :goto_2fc
    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v3, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto/16 :goto_264

    .line 172
    :cond_308
    const/16 v0, 0x8

    goto :goto_2fc

    .line 174
    :cond_30b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const-string v1, "\u0414\u044a\u043b\u0431\u043e\u0447\u0438\u043d\u0430 = \u0434\u044a\u043b\u0436\u0438\u043d\u0430 \u043d\u0430 \u043f\u0430\u043a\u0435\u0442\u0430: \u043f\u043e\u0432\u0435\u0447\u0435 ms \u2014 \u043f\u043e-\u0441\u0438\u043b\u043d\u043e \u0438 \u043f\u043e-\u0434\u044a\u043b\u0431\u043e\u043a\u043e \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435. \u0417\u0430\u043f\u043e\u0447\u043d\u0438 \u043e\u0442 \u201e\u041d\u0430\u0447\u0430\u043b\u043e\u201c \u0438 \u043d\u0438\u0441\u043a\u0430 \u0441\u0438\u043b\u0430. \u041f\u0440\u0438 \u0441\u043c\u044f\u043d\u0430 \u0441\u0438\u043b\u0430\u0442\u0430 \u0442\u0440\u044a\u0433\u0432\u0430 \u043f\u0430\u043a \u043e\u0442 0 \u0438 \u0441\u0435 \u043a\u0430\u0447\u0432\u0430 \u0437\u0430 1,5 s."

    const/high16 v2, 0x41400000    # 12.0f

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    const/4 v6, 0x0

    invoke-static {v0, v1, v2, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 177
    const/4 v1, 0x0

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v2, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v2, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 178
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 179
    const v0, 0x3f8ccccd    # 1.1f

    const/16 v1, 0x18

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v4, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "aus_face_log"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 183
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_38a

    .line 184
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

    .line 185
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/high16 v2, 0x41500000    # 13.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v4, 0x0

    invoke-static {v1, v0, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 186
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 187
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v1, v1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->a:Landroid/app/Activity;

    const/4 v3, 0x4

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    :cond_38a
    return-void
.end method

.method showStatus()V
    .registers 4

    .prologue
    .line 192
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    if-nez v0, :cond_5

    .line 200
    :goto_4
    return-void

    .line 193
    :cond_5
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    if-nez v0, :cond_2d

    .line 194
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

    .line 195
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_4

    .line 197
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

    .line 198
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_4
.end method

.method shown()I
    .registers 5

    .prologue
    .line 204
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->rampFrom:J

    sub-long/2addr v0, v2

    .line 205
    const-wide/16 v2, 0x5dc

    cmp-long v2, v0, v2

    if-ltz v2, :cond_10

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->level:I

    .line 206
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
    .line 212
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->stop()V

    .line 213
    :cond_7
    iput p1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    .line 214
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->peak:I

    .line 215
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->rampFrom:J

    .line 216
    new-instance v0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;-><init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->tick:Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;

    .line 217
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->tick:Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->run()V

    .line 218
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->render()V

    .line 219
    return-void
.end method

.method stop()V
    .registers 11

    .prologue
    const/4 v1, 0x0

    .line 222
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->tick:Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;

    if-eqz v0, :cond_13

    .line 223
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->tick:Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;

    iput-boolean v1, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->live:Z

    .line 224
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->tick:Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 225
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->tick:Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;

    .line 227
    :cond_13
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    if-eqz v0, :cond_27

    .line 228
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

    .line 229
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->note()V

    .line 231
    :cond_27
    iput v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    .line 232
    return-void
.end method
