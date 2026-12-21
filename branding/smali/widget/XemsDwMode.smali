.class public final Lcom/isaigu/gymapp/widget/XemsDwMode;
.super Ljava/lang/Object;
.source "XemsDwMode.java"


# static fields
.field public static final MENU:I = 0x1

.field public static final OFF:I = 0x0

.field public static final ONLY:I = 0x2

.field private static final PREFS:Ljava/lang/String; = "xems_deepwave_mode"

.field private static cached:I

.field public static onChange:Ljava/lang/Runnable;

.field public static service:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 26
    const/4 v0, -0x1

    sput v0, Lcom/isaigu/gymapp/widget/XemsDwMode;->cached:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static apply(Landroid/content/Context;I)V
    .registers 5

    .prologue
    .line 89
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->mode(Landroid/content/Context;)I

    move-result v0

    if-ne p1, v0, :cond_7

    .line 97
    :cond_6
    :goto_6
    return-void

    .line 90
    :cond_7
    sput p1, Lcom/isaigu/gymapp/widget/XemsDwMode;->cached:I

    .line 92
    :try_start_9
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "mode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_1a} :catch_2b

    .line 95
    :goto_1a
    sget-object v0, Lcom/isaigu/gymapp/widget/XemsDwMode;->onChange:Ljava/lang/Runnable;

    .line 96
    if-eqz v0, :cond_6

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_6

    .line 93
    :catch_2b
    move-exception v0

    goto :goto_1a
.end method

.method public static mode(Landroid/content/Context;)I
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 35
    sget v0, Lcom/isaigu/gymapp/widget/XemsDwMode;->cached:I

    if-gez v0, :cond_12

    .line 37
    :try_start_5
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "mode"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/isaigu/gymapp/widget/XemsDwMode;->cached:I
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_12} :catch_15

    .line 42
    :cond_12
    :goto_12
    sget v0, Lcom/isaigu/gymapp/widget/XemsDwMode;->cached:I

    return v0

    .line 38
    :catch_15
    move-exception v0

    .line 39
    sput v3, Lcom/isaigu/gymapp/widget/XemsDwMode;->cached:I

    goto :goto_12
.end method

.method public static onRefresh(Landroid/content/Context;Ljava/lang/Object;)V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 57
    .line 59
    :try_start_1
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_1f

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_a} :catch_2b

    move-result v0

    .line 64
    :goto_b
    const/4 v2, 0x1

    if-eq v0, v2, :cond_45

    const/4 v2, 0x2

    if-eq v0, v2, :cond_45

    .line 67
    :goto_11
    :try_start_11
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "srv"

    const/4 v3, -0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_1b} :catch_43

    move-result v0

    .line 68
    if-ne v1, v0, :cond_2e

    .line 74
    :goto_1e
    return-void

    .line 60
    :cond_1f
    if-eqz p1, :cond_47

    :try_start_21
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_28} :catch_2b

    move-result-wide v2

    double-to-int v0, v2

    goto :goto_b

    .line 61
    :catch_2b
    move-exception v0

    move v0, v1

    .line 62
    goto :goto_b

    .line 69
    :cond_2e
    :try_start_2e
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "srv"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3f
    .catch Ljava/lang/Throwable; {:try_start_2e .. :try_end_3f} :catch_43

    .line 73
    invoke-static {p0, v1}, Lcom/isaigu/gymapp/widget/XemsDwMode;->apply(Landroid/content/Context;I)V

    goto :goto_1e

    .line 70
    :catch_43
    move-exception v0

    goto :goto_1e

    :cond_45
    move v1, v0

    goto :goto_11

    :cond_47
    move v0, v1

    goto :goto_b
.end method

.method public static only(Landroid/content/Context;)Z
    .registers 3

    .prologue
    .line 52
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->mode(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_d

    sget-boolean v0, Lcom/isaigu/gymapp/widget/XemsDwMode;->service:Z

    if-nez v0, :cond_d

    const/4 v0, 0x1

    :goto_c
    return v0

    :cond_d
    const/4 v0, 0x0

    goto :goto_c
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 4

    .prologue
    .line 100
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "xems_deepwave_mode"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static set(Landroid/content/Context;I)V
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 78
    const/4 v1, 0x1

    if-eq p1, v1, :cond_8

    const/4 v1, 0x2

    if-eq p1, v1, :cond_8

    move p1, v0

    .line 82
    :cond_8
    :try_start_8
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "srv"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-gez v0, :cond_27

    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "srv"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_27} :catch_2b

    .line 85
    :cond_27
    :goto_27
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/widget/XemsDwMode;->apply(Landroid/content/Context;I)V

    .line 86
    return-void

    .line 83
    :catch_2b
    move-exception v0

    goto :goto_27
.end method

.method public static visible(Landroid/content/Context;)Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 47
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->mode(Landroid/content/Context;)I

    move-result v1

    if-lt v1, v0, :cond_8

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method
