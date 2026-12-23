.class public final Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;
.super Ljava/lang/Object;
.source "GuestWeigh.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Wipe;,
        Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Close;,
        Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Share;,
        Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Again;,
        Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Shown;,
        Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Up;,
        Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;,
        Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;,
        Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Go;,
        Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Pick;,
        Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Step;,
        Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Sex;,
        Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Change;,
        Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;,
        Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Open;
    }
.end annotation


# static fields
.field static final GOALS:[Ljava/lang/String;

.field static final GOAL_BG:[Ljava/lang/String;

.field static final GOAL_EN:[Ljava/lang/String;

.field static final ID:J = -0x8L

.field static final PREFS:Ljava/lang/String; = "xems_guest"


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 43
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "fat"

    aput-object v1, v0, v3

    const-string v1, "tone"

    aput-object v1, v0, v4

    const-string v1, "belly"

    aput-object v1, v0, v5

    const-string v1, "cellulite"

    aput-object v1, v0, v6

    const-string v1, "drain"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "muscle"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "back"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "massage"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "energy"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "antiage"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->GOALS:[Ljava/lang/String;

    .line 44
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u041e\u0442\u0441\u043b\u0430\u0431\u0432\u0430\u043d\u0435"

    aput-object v1, v0, v3

    const-string v1, "\u0421\u0442\u044f\u0433\u0430\u043d\u0435 \u0438 \u0442\u043e\u043d\u0443\u0441"

    aput-object v1, v0, v4

    const-string v1, "\u041f\u043b\u043e\u0441\u044a\u043a \u043a\u043e\u0440\u0435\u043c"

    aput-object v1, v0, v5

    const-string v1, "\u0410\u043d\u0442\u0438\u0446\u0435\u043b\u0443\u043b\u0438\u0442\u0435\u043d \u0435\u0444\u0435\u043a\u0442"

    aput-object v1, v0, v6

    const-string v1, "\u041e\u0442\u0432\u043e\u0434\u043d\u044f\u0432\u0430\u043d\u0435"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "\u041c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043c\u0430\u0441\u0430 \u0438 \u0441\u0438\u043b\u0430"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "\u0417\u0434\u0440\u0430\u0432 \u0433\u0440\u044a\u0431 \u0438 \u0441\u0442\u043e\u0439\u043a\u0430"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "\u0412\u044a\u0437\u0441\u0442\u0430\u043d\u043e\u0432\u044f\u0432\u0430\u043d\u0435"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "\u0415\u043d\u0435\u0440\u0433\u0438\u044f \u0438 \u043f\u043e-\u043c\u0430\u043b\u043a\u043e \u0441\u0442\u0440\u0435\u0441"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "\u0421\u0442\u0435\u0433\u043d\u0430\u0442\u0430 \u043a\u043e\u0436\u0430"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->GOAL_BG:[Ljava/lang/String;

    .line 46
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Fat loss"

    aput-object v1, v0, v3

    const-string v1, "Tone"

    aput-object v1, v0, v4

    const-string v1, "Flat belly"

    aput-object v1, v0, v5

    const-string v1, "Cellulite"

    aput-object v1, v0, v6

    const-string v1, "Drainage"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "Muscle and strength"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Back and posture"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Recovery"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "Energy, less stress"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "Firm skin"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->GOAL_EN:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bitmap([[ZI)Landroid/graphics/Bitmap;
    .registers 14

    .prologue
    const/4 v1, 0x0

    .line 511
    array-length v5, p0

    add-int/lit8 v0, v5, 0x8

    const/4 v2, 0x1

    div-int v3, p1, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v6

    mul-int v7, v0, v6

    .line 512
    mul-int v0, v7, v7

    new-array v8, v0, [I

    move v0, v1

    .line 513
    :goto_12
    array-length v2, v8

    if-ge v0, v2, :cond_1b

    .line 514
    const/4 v2, -0x1

    aput v2, v8, v0

    .line 513
    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    :cond_1b
    move v4, v1

    .line 516
    :goto_1c
    if-ge v4, v5, :cond_4b

    move v3, v1

    .line 517
    :goto_1f
    if-ge v3, v5, :cond_47

    .line 518
    aget-object v0, p0, v4

    aget-boolean v0, v0, v3

    if-eqz v0, :cond_43

    move v2, v1

    .line 519
    :goto_28
    if-ge v2, v6, :cond_43

    .line 520
    add-int/lit8 v0, v4, 0x4

    mul-int/2addr v0, v6

    add-int/2addr v0, v2

    mul-int/2addr v0, v7

    add-int/lit8 v9, v3, 0x4

    mul-int/2addr v9, v6

    add-int/2addr v9, v0

    move v0, v1

    .line 521
    :goto_34
    if-ge v0, v6, :cond_3f

    .line 522
    add-int v10, v9, v0

    const/high16 v11, -0x1000000

    aput v11, v8, v10

    .line 521
    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    .line 519
    :cond_3f
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_28

    .line 517
    :cond_43
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1f

    .line 516
    :cond_47
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_1c

    .line 528
    :cond_4b
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v7, v7, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method static setStudio(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 62
    const-string v0, "xems_guest"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 63
    const-string v1, "studio"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 64
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 65
    return-void
.end method

.method static studio(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 58
    const-string v0, "xems_guest"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "studio"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 50
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/widget/XemsLang;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
