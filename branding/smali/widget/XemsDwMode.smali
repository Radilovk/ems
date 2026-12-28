.class public final Lcom/isaigu/gymapp/widget/XemsDwMode;
.super Ljava/lang/Object;
.source "XemsDwMode.java"


# static fields
.field public static final MENU:I = 0x1

.field public static final OFF:I = 0x0

.field public static final ONLY:I = 0x2

.field private static final PREFS:Ljava/lang/String; = "xems_deepwave_mode"

.field public static final STUDIO:I = 0x3

.field private static cached:I

.field public static onChange:Ljava/lang/Runnable;

.field public static service:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 31
    const/4 v0, -0x1

    sput v0, Lcom/isaigu/gymapp/widget/XemsDwMode;->cached:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static apply(Landroid/content/Context;I)V
    .registers 5

    .prologue
    .line 105
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->mode(Landroid/content/Context;)I

    move-result v0

    if-ne p1, v0, :cond_7

    .line 113
    :cond_6
    :goto_6
    return-void

    .line 106
    :cond_7
    sput p1, Lcom/isaigu/gymapp/widget/XemsDwMode;->cached:I

    .line 108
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

    .line 111
    :goto_1a
    sget-object v0, Lcom/isaigu/gymapp/widget/XemsDwMode;->onChange:Ljava/lang/Runnable;

    .line 112
    if-eqz v0, :cond_6

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_6

    .line 109
    :catch_2b
    move-exception v0

    goto :goto_1a
.end method

.method public static focused(Landroid/content/Context;)Z
    .registers 3

    .prologue
    .line 67
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->mode(Landroid/content/Context;)I

    move-result v0

    .line 68
    const/4 v1, 0x2

    if-eq v0, v1, :cond_a

    const/4 v1, 0x3

    if-ne v0, v1, :cond_10

    :cond_a
    sget-boolean v0, Lcom/isaigu/gymapp/widget/XemsDwMode;->service:Z

    if-nez v0, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method public static mode(Landroid/content/Context;)I
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 40
    sget v0, Lcom/isaigu/gymapp/widget/XemsDwMode;->cached:I

    if-gez v0, :cond_12

    .line 42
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

    .line 47
    :cond_12
    :goto_12
    sget v0, Lcom/isaigu/gymapp/widget/XemsDwMode;->cached:I

    return v0

    .line 43
    :catch_15
    move-exception v0

    .line 44
    sput v3, Lcom/isaigu/gymapp/widget/XemsDwMode;->cached:I

    goto :goto_12
.end method

.method public static onRefresh(Landroid/content/Context;Ljava/lang/Object;)V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 73
    .line 75
    :try_start_1
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_22

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_a} :catch_2e

    move-result v0

    .line 80
    :goto_b
    const/4 v2, 0x1

    if-eq v0, v2, :cond_48

    const/4 v2, 0x2

    if-eq v0, v2, :cond_48

    const/4 v2, 0x3

    if-eq v0, v2, :cond_48

    .line 83
    :goto_14
    :try_start_14
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "srv"

    const/4 v3, -0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_1e} :catch_46

    move-result v0

    .line 84
    if-ne v1, v0, :cond_31

    .line 90
    :goto_21
    return-void

    .line 76
    :cond_22
    if-eqz p1, :cond_4a

    :try_start_24
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_24 .. :try_end_2b} :catch_2e

    move-result-wide v2

    double-to-int v0, v2

    goto :goto_b

    .line 77
    :catch_2e
    move-exception v0

    move v0, v1

    .line 78
    goto :goto_b

    .line 85
    :cond_31
    :try_start_31
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "srv"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_42
    .catch Ljava/lang/Throwable; {:try_start_31 .. :try_end_42} :catch_46

    .line 89
    invoke-static {p0, v1}, Lcom/isaigu/gymapp/widget/XemsDwMode;->apply(Landroid/content/Context;I)V

    goto :goto_21

    .line 86
    :catch_46
    move-exception v0

    goto :goto_21

    :cond_48
    move v1, v0

    goto :goto_14

    :cond_4a
    move v0, v1

    goto :goto_b
.end method

.method public static only(Landroid/content/Context;)Z
    .registers 3

    .prologue
    .line 57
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
    .line 116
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

    .line 94
    const/4 v1, 0x1

    if-eq p1, v1, :cond_b

    const/4 v1, 0x2

    if-eq p1, v1, :cond_b

    const/4 v1, 0x3

    if-eq p1, v1, :cond_b

    move p1, v0

    .line 98
    :cond_b
    :try_start_b
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "srv"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-gez v0, :cond_2a

    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "srv"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_2a} :catch_2e

    .line 101
    :cond_2a
    :goto_2a
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/widget/XemsDwMode;->apply(Landroid/content/Context;I)V

    .line 102
    return-void

    .line 99
    :catch_2e
    move-exception v0

    goto :goto_2a
.end method

.method public static studio(Landroid/content/Context;)Z
    .registers 3

    .prologue
    .line 62
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->mode(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x3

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

.method public static visible(Landroid/content/Context;)Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 52
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->mode(Landroid/content/Context;)I

    move-result v1

    if-lt v1, v0, :cond_8

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method
