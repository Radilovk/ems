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
    .line 23
    const/4 v0, -0x1

    sput v0, Lcom/isaigu/gymapp/widget/XemsDwMode;->cached:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static mode(Landroid/content/Context;)I
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 32
    sget v0, Lcom/isaigu/gymapp/widget/XemsDwMode;->cached:I

    if-gez v0, :cond_12

    .line 34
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

    .line 39
    :cond_12
    :goto_12
    sget v0, Lcom/isaigu/gymapp/widget/XemsDwMode;->cached:I

    return v0

    .line 35
    :catch_15
    move-exception v0

    .line 36
    sput v3, Lcom/isaigu/gymapp/widget/XemsDwMode;->cached:I

    goto :goto_12
.end method

.method public static onRefresh(Landroid/content/Context;Ljava/lang/Object;)V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 54
    .line 56
    :try_start_1
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_18

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_a} :catch_24

    move-result v0

    .line 61
    :goto_b
    const/4 v2, 0x1

    if-eq v0, v2, :cond_4d

    const/4 v2, 0x2

    if-eq v0, v2, :cond_4d

    .line 62
    :goto_11
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->mode(Landroid/content/Context;)I

    move-result v0

    if-ne v1, v0, :cond_27

    .line 70
    :cond_17
    :goto_17
    return-void

    .line 57
    :cond_18
    if-eqz p1, :cond_4f

    :try_start_1a
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_1a .. :try_end_21} :catch_24

    move-result-wide v2

    double-to-int v0, v2

    goto :goto_b

    .line 58
    :catch_24
    move-exception v0

    move v0, v1

    .line 59
    goto :goto_b

    .line 63
    :cond_27
    sput v1, Lcom/isaigu/gymapp/widget/XemsDwMode;->cached:I

    .line 65
    :try_start_29
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "mode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3a
    .catch Ljava/lang/Throwable; {:try_start_29 .. :try_end_3a} :catch_4b

    .line 68
    :goto_3a
    sget-object v0, Lcom/isaigu/gymapp/widget/XemsDwMode;->onChange:Ljava/lang/Runnable;

    .line 69
    if-eqz v0, :cond_17

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_17

    .line 66
    :catch_4b
    move-exception v0

    goto :goto_3a

    :cond_4d
    move v1, v0

    goto :goto_11

    :cond_4f
    move v0, v1

    goto :goto_b
.end method

.method public static only(Landroid/content/Context;)Z
    .registers 3

    .prologue
    .line 49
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
    .line 73
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "xems_deepwave_mode"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static visible(Landroid/content/Context;)Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 44
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->mode(Landroid/content/Context;)I

    move-result v1

    if-lt v1, v0, :cond_8

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method
