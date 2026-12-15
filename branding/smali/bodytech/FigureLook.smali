.class public final Lcom/isaigu/gymapp/bodytech/FigureLook;
.super Ljava/lang/Object;
.source "FigureLook.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;,
        Lcom/isaigu/gymapp/bodytech/FigureLook$OnLook;
    }
.end annotation


# static fields
.field public static final CLASSIC:I = 0x0

.field public static final GLASS:I = 0x1

.field public static final HOLD_MS:J = 0xbb8L

.field private static final PREFS:Ljava/lang/String; = "xems_figure"

.field static final SHOW_MS:J = 0x15eL

.field private static cached:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 25
    const/4 v0, -0x1

    sput v0, Lcom/isaigu/gymapp/bodytech/FigureLook;->cached:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get(Landroid/content/Context;)I
    .registers 5

    .prologue
    const/4 v3, 0x1

    .line 30
    sget v0, Lcom/isaigu/gymapp/bodytech/FigureLook;->cached:I

    if-gez v0, :cond_19

    .line 32
    :try_start_5
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "xems_figure"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "look"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/isaigu/gymapp/bodytech/FigureLook;->cached:I
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_19} :catch_1c

    .line 37
    :cond_19
    :goto_19
    sget v0, Lcom/isaigu/gymapp/bodytech/FigureLook;->cached:I

    return v0

    .line 33
    :catch_1c
    move-exception v0

    .line 34
    sput v3, Lcom/isaigu/gymapp/bodytech/FigureLook;->cached:I

    goto :goto_19
.end method

.method public static glass(Landroid/content/Context;)Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 41
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/FigureLook;->get(Landroid/content/Context;)I

    move-result v1

    if-ne v1, v0, :cond_8

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public static name(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 56
    const/4 v0, 0x1

    if-ne p0, v0, :cond_6

    const-string v0, "\u0421\u0442\u044a\u043a\u043b\u043e"

    :goto_5
    return-object v0

    :cond_6
    const-string v0, "\u0410\u043d\u0442\u0440\u0430\u0446\u0438\u0442"

    goto :goto_5
.end method

.method public static onHead(Landroid/graphics/RectF;FF)Z
    .registers 8

    .prologue
    .line 61
    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v0

    .line 62
    invoke-virtual {p0}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget v2, p0, Landroid/graphics/RectF;->top:F

    const v3, 0x3d8f5c29    # 0.07f

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    .line 63
    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v3

    const v4, 0x3e23d70a    # 0.16f

    mul-float/2addr v3, v4

    const v4, 0x3d75c28f    # 0.06f

    mul-float/2addr v4, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v4, 0x3d99999a    # 0.075f

    mul-float/2addr v0, v4

    .line 64
    sub-float v1, p1, v1

    div-float/2addr v1, v3

    sub-float v2, p2, v2

    div-float v0, v2, v0

    .line 65
    mul-float/2addr v1, v1

    mul-float/2addr v0, v0

    add-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_35

    const/4 v0, 0x1

    :goto_34
    return v0

    :cond_35
    const/4 v0, 0x0

    goto :goto_34
.end method

.method public static toggle(Landroid/content/Context;)I
    .registers 5

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 46
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/FigureLook;->get(Landroid/content/Context;)I

    move-result v2

    if-ne v2, v1, :cond_23

    .line 47
    :goto_8
    sput v0, Lcom/isaigu/gymapp/bodytech/FigureLook;->cached:I

    .line 49
    :try_start_a
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "xems_figure"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "look"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_22} :catch_25

    .line 52
    :goto_22
    return v0

    :cond_23
    move v0, v1

    .line 46
    goto :goto_8

    .line 50
    :catch_25
    move-exception v1

    goto :goto_22
.end method
