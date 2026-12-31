.class public final Lcom/isaigu/gymapp/bodytech/FigureMaterial;
.super Ljava/lang/Object;
.source "FigureMaterial.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;
    }
.end annotation


# static fields
.field static final BLACKS:I = 0xa

.field static final BROAD:I = 0x6

.field static final CONTRAST:I = 0x1

.field static final DEF:[F

.field static final EDGE_OPACITY:I = 0x15

.field static final EXPOSURE:I = 0x0

.field static final FINE:I = 0xc

.field static final GAMMA:I = 0x9

.field static final GLASS_DARK:I = 0x16

.field static final GLOSS:I = 0x5

.field static final GLOSS_FROM:I = 0x10

.field static final GLOSS_SHARP:I = 0x11

.field static final HIGHLIGHTS:I = 0x3

.field public static final KEYS:[Ljava/lang/String;

.field static final MAX:[F

.field static final MIN:[F

.field static final OPACITY:I = 0x14

.field static final P:[F

.field static final PIVOT:I = 0x8

.field private static final PREFS:Ljava/lang/String; = "xems_figure_mat"

.field static final RAW:[F

.field static final RIM:I = 0x12

.field static final RIM_HUE:I = 0x13

.field static final SHADOWS:I = 0x2

.field private static final SRC:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;",
            ">;"
        }
    .end annotation
.end field

.field static final TEMP:I = 0x4

.field static final TINT:I = 0xd

.field static final TONE_AMT:I = 0xf

.field static final TONE_HUE:I = 0xe

.field static final WHITES:I = 0xb

.field static final ZBRIGHT:I = 0x17

.field static final ZCONTRAST:I = 0x18

.field static final ZDEPTH:I = 0x19

.field static final ZOPACITY:I = 0x1d

.field static final ZRELIEF:I = 0x1a

.field static final ZSHEEN:I = 0x1b

.field static final ZSHEEN_SHARP:I = 0x1c

.field static final ZSMOOTH:I = 0x7

.field private static loaded:Z

.field private static version:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .prologue
    const/16 v3, 0x1e

    .line 20
    new-array v0, v3, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "exposure"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "contrast"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "shadows"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "highlights"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "temp"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "gloss"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "broad"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "zSmooth"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "pivot"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "gamma"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "blacks"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "whites"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "fine"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "tint"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "toneHue"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "toneAmt"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "glossFrom"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "glossSharp"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "rim"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "rimHue"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "opacity"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "edgeOpacity"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "glassDark"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "zBright"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "zContrast"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "zDepth"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "zRelief"

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string v2, "zSheen"

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    const-string v2, "zSheenSharp"

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    const-string v2, "zOpacity"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->KEYS:[Ljava/lang/String;

    .line 31
    new-array v0, v3, [F

    fill-array-data v0, :array_e0

    sput-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->DEF:[F

    .line 37
    new-array v0, v3, [F

    fill-array-data v0, :array_120

    sput-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->RAW:[F

    .line 42
    new-array v0, v3, [F

    fill-array-data v0, :array_160

    sput-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->MIN:[F

    .line 47
    new-array v0, v3, [F

    fill-array-data v0, :array_1a0

    sput-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->MAX:[F

    .line 54
    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->DEF:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    sput-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    .line 145
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->SRC:Ljava/util/HashMap;

    return-void

    .line 31
    :array_e0
    .array-data 4
        -0x435c28f6    # -0.02f
        0x3f933333    # 1.15f
        0x3df5c28f    # 0.12f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x0
        0x3fa51eb8    # 1.29f
        0x3ec7ae14    # 0.39f
        0x3e5c28f6    # 0.215f
        0x3f8ccccd    # 1.1f
        0x0
        0x3f6ccccd    # 0.925f
        0x3fa00000    # 1.25f
        0x3ec7ae14    # 0.39f
        0x43b40000    # 360.0f
        0x0
        0x3e851eb8    # 0.26f
        0x3f266666    # 0.65f
        0x3e0f5c29    # 0.14f
        0x43430000    # 195.0f
        0x3f666666    # 0.9f
        0x3f68f5c3    # 0.91f
        0x3df5c28f    # 0.12f
        0x0
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
        0x3fb1eb85    # 1.39f
        0x3eae147b    # 0.34f
        0x3fb9999a    # 1.45f
        0x3f7ae148    # 0.98f
    .end array-data

    .line 37
    :array_120
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x3e4ccccd    # 0.2f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x43570000    # 215.0f
        0x0
        0x3ee66666    # 0.45f
        0x40000000    # 2.0f
        0x0
        0x43430000    # 195.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3e99999a    # 0.3f
        0x3f800000    # 1.0f
        0x3e851eb8    # 0.26f
        0x3fb33333    # 1.4f
        0x3f800000    # 1.0f
    .end array-data

    .line 42
    :array_160
    .array-data 4
        -0x41666666    # -0.3f
        0x3e4ccccd    # 0.2f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x0
        0x0
        0x0
        0x3d4ccccd    # 0.05f
        0x3ecccccd    # 0.4f
        0x0
        0x3e19999a    # 0.15f
        0x0
        -0x40800000    # -1.0f
        0x0
        0x0
        0x3d4ccccd    # 0.05f
        0x3f000000    # 0.5f
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x41b33333    # -0.2f
        0x3dcccccd    # 0.1f
        0x0
        0x0
        0x0
        0x3f000000    # 0.5f
        0x0
    .end array-data

    .line 47
    :array_1a0
    .array-data 4
        0x3e99999a    # 0.3f
        0x40200000    # 2.5f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x40200000    # 2.5f
        0x3f800000    # 1.0f
        0x3f19999a    # 0.6f
        0x40200000    # 2.5f
        0x3eb33333    # 0.35f
        0x3f800000    # 1.0f
        0x40200000    # 2.5f
        0x3f800000    # 1.0f
        0x43b40000    # 360.0f
        0x3f800000    # 1.0f
        0x3f666666    # 0.9f
        0x40c00000    # 6.0f
        0x3f800000    # 1.0f
        0x43b40000    # 360.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3e4ccccd    # 0.2f
        0x40200000    # 2.5f
        0x3f800000    # 1.0f
        0x40200000    # 2.5f
        0x3f800000    # 1.0f
        0x40a00000    # 5.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static art(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 213
    :try_start_1
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->custom(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 221
    :cond_7
    :goto_7
    return-object v0

    .line 214
    :cond_8
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->src(Landroid/content/Context;Ljava/lang/String;)Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;

    move-result-object v1

    .line 215
    if-eqz v1, :cond_7

    .line 216
    iget v2, v1, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->w:I

    iget v3, v1, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->h:I

    mul-int/2addr v2, v3

    new-array v2, v2, [I

    .line 217
    sget-object v3, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    const/4 v4, 0x1

    invoke-static {v1, v3, v4, v2}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->render(Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;[FI[I)V

    .line 218
    iget v3, v1, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->w:I

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->h:I

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v1, v4}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    :try_end_24
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_24} :catch_26

    move-result-object v0

    goto :goto_7

    .line 219
    :catch_26
    move-exception v1

    .line 220
    const-string v2, "FigureMaterial.art"

    invoke-static {v2, v1}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_7
.end method

.method private static c255(F)I
    .registers 5

    .prologue
    .line 306
    const/4 v0, 0x0

    const/16 v1, 0xff

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v2, p0

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    float-to-int v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public static custom(Landroid/content/Context;)Z
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 104
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->ensure(Landroid/content/Context;)V

    move v0, v1

    .line 105
    :goto_5
    sget-object v2, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    array-length v2, v2

    if-ge v0, v2, :cond_1f

    sget-object v2, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    aget v2, v2, v0

    sget-object v3, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->DEF:[F

    aget v3, v3, v0

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x38d1b717    # 1.0E-4f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_20

    const/4 v1, 0x1

    .line 106
    :cond_1f
    return v1

    .line 105
    :cond_20
    add-int/lit8 v0, v0, 0x1

    goto :goto_5
.end method

.method private static decode(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 195
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 197
    :try_start_8
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 198
    const/4 v2, 0x0

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 199
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v2, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 200
    const/4 v2, 0x0

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inPremultiplied:Z

    .line 201
    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_20

    move-result-object v0

    .line 203
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 201
    return-object v0

    .line 203
    :catchall_20
    move-exception v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 204
    throw v0
.end method

.method static declared-synchronized ensure(Landroid/content/Context;)V
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 61
    const-class v1, Lcom/isaigu/gymapp/bodytech/FigureMaterial;

    monitor-enter v1

    :try_start_4
    sget-boolean v2, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->loaded:Z
    :try_end_6
    .catchall {:try_start_4 .. :try_end_6} :catchall_32

    if-nez v2, :cond_a

    if-nez p0, :cond_c

    .line 68
    :cond_a
    :goto_a
    monitor-exit v1

    return-void

    .line 62
    :cond_c
    const/4 v2, 0x1

    :try_start_d
    sput-boolean v2, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->loaded:Z
    :try_end_f
    .catchall {:try_start_d .. :try_end_f} :catchall_32

    .line 64
    :try_start_f
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "xems_figure_mat"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 65
    :goto_1a
    sget-object v3, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->KEYS:[Ljava/lang/String;

    array-length v3, v3

    if-ge v0, v3, :cond_a

    sget-object v3, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    sget-object v4, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->KEYS:[Ljava/lang/String;

    aget-object v4, v4, v0

    sget-object v5, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->DEF:[F

    aget v5, v5, v0

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v4

    aput v4, v3, v0
    :try_end_2f
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_2f} :catch_35
    .catchall {:try_start_f .. :try_end_2f} :catchall_32

    add-int/lit8 v0, v0, 0x1

    goto :goto_1a

    .line 61
    :catchall_32
    move-exception v0

    monitor-exit v1

    throw v0

    .line 66
    :catch_35
    move-exception v0

    goto :goto_a
.end method

.method public static get(Landroid/content/Context;I)F
    .registers 3

    .prologue
    .line 76
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->ensure(Landroid/content/Context;)V

    .line 77
    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    aget v0, v0, p1

    return v0
.end method

.method static hsl(FFF)[F
    .registers 13

    .prologue
    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v8, 0x3

    .line 226
    new-array v1, v8, [F

    .line 227
    new-array v2, v8, [I

    fill-array-data v2, :array_40

    .line 228
    sub-float v0, v9, p2

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float v3, p1, v0

    .line 229
    const/4 v0, 0x0

    :goto_13
    if-ge v0, v8, :cond_3e

    .line 230
    aget v4, v2, v0

    int-to-float v4, v4

    const/high16 v5, 0x41f00000    # 30.0f

    div-float v5, p0, v5

    add-float/2addr v4, v5

    const/high16 v5, 0x41400000    # 12.0f

    rem-float/2addr v4, v5

    .line 231
    const/high16 v5, -0x40800000    # -1.0f

    const/high16 v6, 0x40400000    # 3.0f

    sub-float v6, v4, v6

    const/high16 v7, 0x41100000    # 9.0f

    sub-float v4, v7, v4

    invoke-static {v6, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v4, v9}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    mul-float/2addr v4, v3

    sub-float v4, p2, v4

    aput v4, v1, v0

    .line 229
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    .line 233
    :cond_3e
    return-object v1

    .line 227
    nop

    :array_40
    .array-data 4
        0x0
        0x8
        0x4
    .end array-data
.end method

.method public static k(F)F
    .registers 5

    .prologue
    const/16 v3, 0x19

    .line 118
    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    aget v0, v0, v3

    const/high16 v1, 0x3f800000    # 1.0f

    sget-object v2, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    aget v2, v2, v3

    sub-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-static {p0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method public static relief(F)F
    .registers 7

    .prologue
    const/high16 v5, 0x3f000000    # 0.5f

    .line 113
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v2, p0, v5

    sget-object v3, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    const/16 v4, 0x1a

    aget v3, v3, v4

    mul-float/2addr v2, v3

    add-float/2addr v2, v5

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method static render(Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;[FI[I)V
    .registers 28

    .prologue
    .line 246
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->w:I

    div-int v8, v2, p2

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->h:I

    div-int v9, v2, p2

    .line 247
    const/16 v2, 0xe

    aget v2, p1, v2

    const v3, 0x3f0ccccd    # 0.55f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->hsl(FFF)[F

    move-result-object v10

    const/16 v2, 0x13

    aget v2, p1, v2

    const v3, 0x3f4ccccd    # 0.8f

    const v4, 0x3f266666    # 0.65f

    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->hsl(FFF)[F

    move-result-object v11

    .line 248
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x4

    aget v3, p1, v3

    const v4, 0x3e23d70a    # 0.16f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/16 v3, 0xd

    aget v3, p1, v3

    const v4, 0x3d4ccccd    # 0.05f

    mul-float/2addr v3, v4

    add-float v12, v2, v3

    const/high16 v2, 0x3f800000    # 1.0f

    const/16 v3, 0xd

    aget v3, p1, v3

    const v4, 0x3db851ec    # 0.09f

    mul-float/2addr v3, v4

    sub-float v13, v2, v3

    .line 249
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x4

    aget v3, p1, v3

    const v4, 0x3e23d70a    # 0.16f

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    const/16 v3, 0xd

    aget v3, p1, v3

    const v4, 0x3d4ccccd    # 0.05f

    mul-float/2addr v3, v4

    add-float v14, v2, v3

    .line 250
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const/16 v4, 0x9

    aget v4, p1, v4

    float-to-double v4, v4

    div-double v4, v2, v4

    .line 251
    const/high16 v2, 0x3f800000    # 1.0f

    const/16 v3, 0x16

    aget v3, p1, v3

    const v6, 0x3f59999a    # 0.85f

    mul-float/2addr v3, v6

    sub-float v15, v2, v3

    .line 253
    const/16 v2, 0x401

    new-array v0, v2, [F

    move-object/from16 v16, v0

    .line 254
    const/4 v2, 0x0

    :goto_77
    const/16 v3, 0x400

    if-gt v2, v3, :cond_8a

    int-to-double v6, v2

    const-wide/high16 v18, 0x4090000000000000L    # 1024.0

    div-double v6, v6, v18

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    double-to-float v3, v6

    aput v3, v16, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_77

    .line 255
    :cond_8a
    const/4 v2, 0x0

    move v7, v2

    :goto_8c
    if-ge v7, v9, :cond_2aa

    .line 256
    const/4 v2, 0x0

    move v6, v2

    :goto_90
    if-ge v6, v8, :cond_2a5

    .line 257
    mul-int v2, v7, p2

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->w:I

    mul-int/2addr v2, v3

    mul-int v3, v6, p2

    add-int v17, v2, v3

    .line 258
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->a:[B

    aget-byte v2, v2, v17

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    const/high16 v3, 0x437f0000    # 255.0f

    div-float v18, v2, v3

    .line 259
    const/4 v2, 0x0

    cmpg-float v2, v18, v2

    if-gtz v2, :cond_b9

    .line 260
    mul-int v2, v7, v8

    add-int/2addr v2, v6

    const/4 v3, 0x0

    aput v3, p3, v2

    .line 256
    :goto_b5
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    goto :goto_90

    .line 263
    :cond_b9
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->l:[B

    aget-byte v2, v2, v17

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    const/high16 v3, 0x437f0000    # 255.0f

    div-float/2addr v2, v3

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->b1:[B

    aget-byte v3, v3, v17

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    const/high16 v4, 0x437f0000    # 255.0f

    div-float/2addr v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->b2:[B

    aget-byte v4, v4, v17

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    const/high16 v5, 0x437f0000    # 255.0f

    div-float/2addr v4, v5

    .line 264
    sub-float v5, v3, v4

    const/16 v19, 0x6

    aget v19, p1, v19

    mul-float v5, v5, v19

    add-float/2addr v5, v4

    sub-float/2addr v2, v3

    const/16 v19, 0xc

    aget v19, p1, v19

    mul-float v2, v2, v19

    add-float/2addr v2, v5

    .line 265
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->zc:[B

    aget-byte v5, v5, v17

    and-int/lit16 v5, v5, 0xff

    int-to-float v5, v5

    const/high16 v19, 0x437f0000    # 255.0f

    div-float v5, v5, v19

    .line 266
    const/16 v19, 0x0

    cmpl-float v19, v5, v19

    if-lez v19, :cond_11c

    .line 267
    sub-float/2addr v3, v2

    const/16 v19, 0x7

    aget v19, p1, v19

    mul-float v3, v3, v19

    add-float/2addr v3, v2

    .line 268
    sub-float/2addr v3, v4

    const/16 v19, 0x18

    aget v19, p1, v19

    mul-float v3, v3, v19

    add-float/2addr v3, v4

    const/16 v4, 0x17

    aget v4, p1, v4

    add-float/2addr v3, v4

    .line 269
    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v4, v5

    mul-float/2addr v2, v4

    mul-float/2addr v3, v5

    add-float/2addr v2, v3

    .line 271
    :cond_11c
    const/4 v3, 0x0

    aget v3, p1, v3

    add-float/2addr v2, v3

    .line 272
    const/16 v3, 0x8

    aget v3, p1, v3

    const/16 v4, 0x8

    aget v4, p1, v4

    sub-float/2addr v2, v4

    const/4 v4, 0x1

    aget v4, p1, v4

    mul-float/2addr v2, v4

    add-float/2addr v2, v3

    .line 273
    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 274
    const/high16 v3, 0x44800000    # 1024.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    float-to-int v2, v2

    aget v2, v16, v2

    .line 275
    const/4 v3, 0x2

    aget v3, p1, v3

    const v4, 0x3e6147ae    # 0.22f

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const v19, 0x3ee66666    # 0.45f

    move/from16 v0, v19

    invoke-static {v5, v0, v2}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->sm(FFF)F

    move-result v5

    sub-float/2addr v4, v5

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 276
    const/4 v3, 0x3

    aget v3, p1, v3

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v3, v4

    const/high16 v4, 0x3e800000    # 0.25f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4, v5, v2}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->sm(FFF)F

    move-result v4

    mul-float/2addr v3, v4

    mul-float/2addr v3, v2

    add-float/2addr v2, v3

    .line 277
    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 278
    const/16 v3, 0xa

    aget v3, p1, v3

    const/16 v4, 0xb

    aget v4, p1, v4

    const/16 v5, 0xa

    aget v5, p1, v5

    sub-float/2addr v4, v5

    mul-float/2addr v2, v4

    add-float v19, v3, v2

    .line 279
    mul-float v2, v19, v12

    mul-float v4, v2, v15

    mul-float v2, v19, v13

    mul-float v3, v2, v15

    mul-float v2, v19, v14

    mul-float/2addr v2, v15

    const/4 v5, 0x0

    .line 280
    const/16 v20, 0xf

    aget v20, p1, v20

    const/16 v21, 0x0

    cmpl-float v20, v20, v21

    if-lez v20, :cond_1cf

    .line 281
    const/16 v20, 0xf

    aget v20, p1, v20

    .line 282
    const/16 v21, 0x0

    aget v21, v10, v21

    mul-float v21, v21, v19

    const/high16 v22, 0x40000000    # 2.0f

    mul-float v21, v21, v22

    sub-float v21, v21, v4

    mul-float v21, v21, v20

    add-float v4, v4, v21

    .line 283
    const/16 v21, 0x1

    aget v21, v10, v21

    mul-float v21, v21, v19

    const/high16 v22, 0x40000000    # 2.0f

    mul-float v21, v21, v22

    sub-float v21, v21, v3

    mul-float v21, v21, v20

    add-float v3, v3, v21

    .line 284
    const/16 v21, 0x2

    aget v21, v10, v21

    mul-float v21, v21, v19

    const/high16 v22, 0x40000000    # 2.0f

    mul-float v21, v21, v22

    sub-float v21, v21, v2

    mul-float v20, v20, v21

    add-float v2, v2, v20

    .line 286
    :cond_1cf
    const/16 v20, 0x5

    aget v20, p1, v20

    const/16 v21, 0x0

    cmpl-float v20, v20, v21

    if-lez v20, :cond_20a

    .line 287
    const/4 v5, 0x0

    const/16 v20, 0x10

    aget v20, p1, v20

    sub-float v19, v19, v20

    const/high16 v20, 0x3f800000    # 1.0f

    const/16 v21, 0x10

    aget v21, p1, v21

    sub-float v20, v20, v21

    div-float v19, v19, v20

    move/from16 v0, v19

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 288
    float-to-double v0, v5

    move-wide/from16 v20, v0

    const/16 v5, 0x11

    aget v5, p1, v5

    float-to-double v0, v5

    move-wide/from16 v22, v0

    invoke-static/range {v20 .. v23}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v20

    move-wide/from16 v0, v20

    double-to-float v5, v0

    const/16 v19, 0x5

    aget v19, p1, v19

    mul-float v5, v5, v19

    .line 289
    add-float/2addr v4, v5

    .line 290
    add-float/2addr v3, v5

    .line 291
    add-float/2addr v2, v5

    .line 293
    :cond_20a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->rim:[B

    move-object/from16 v19, v0

    aget-byte v19, v19, v17

    move/from16 v0, v19

    and-int/lit16 v0, v0, 0xff

    move/from16 v19, v0

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    const/high16 v20, 0x437f0000    # 255.0f

    div-float v19, v19, v20

    const/16 v20, 0x12

    aget v20, p1, v20

    mul-float v19, v19, v20

    const v20, 0x3f19999a    # 0.6f

    mul-float v19, v19, v20

    .line 294
    const/16 v20, 0x0

    aget v20, v11, v20

    mul-float v20, v20, v19

    add-float v4, v4, v20

    .line 295
    const/16 v20, 0x1

    aget v20, v11, v20

    mul-float v20, v20, v19

    add-float v3, v3, v20

    .line 296
    const/16 v20, 0x2

    aget v20, v11, v20

    mul-float v20, v20, v19

    add-float v2, v2, v20

    .line 297
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->fr:[B

    move-object/from16 v20, v0

    aget-byte v17, v20, v17

    move/from16 v0, v17

    and-int/lit16 v0, v0, 0xff

    move/from16 v17, v0

    move/from16 v0, v17

    int-to-float v0, v0

    move/from16 v17, v0

    const/high16 v20, 0x437f0000    # 255.0f

    div-float v17, v17, v20

    .line 298
    const/high16 v20, 0x3f800000    # 1.0f

    const/16 v21, 0x14

    aget v21, p1, v21

    const/high16 v22, 0x3f800000    # 1.0f

    const/16 v23, 0x14

    aget v23, p1, v23

    sub-float v22, v22, v23

    const/16 v23, 0x15

    aget v23, p1, v23

    mul-float v22, v22, v23

    mul-float v17, v17, v22

    add-float v17, v17, v21

    add-float v5, v5, v17

    add-float v5, v5, v19

    move/from16 v0, v20

    invoke-static {v0, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 299
    mul-float v5, v5, v18

    const/high16 v17, 0x437f0000    # 255.0f

    mul-float v5, v5, v17

    const/high16 v17, 0x3f000000    # 0.5f

    add-float v5, v5, v17

    float-to-int v5, v5

    .line 300
    mul-int v17, v7, v8

    add-int v17, v17, v6

    shl-int/lit8 v5, v5, 0x18

    invoke-static {v4}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->c255(F)I

    move-result v4

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v4, v5

    invoke-static {v3}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->c255(F)I

    move-result v3

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v3, v4

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->c255(F)I

    move-result v2

    or-int/2addr v2, v3

    aput v2, p3, v17

    goto/16 :goto_b5

    .line 255
    :cond_2a5
    add-int/lit8 v2, v7, 0x1

    move v7, v2

    goto/16 :goto_8c

    .line 303
    :cond_2aa
    return-void
.end method

.method static save(Landroid/content/Context;)V
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 88
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "xems_figure_mat"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 89
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 90
    :goto_10
    sget-object v2, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->KEYS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_23

    sget-object v2, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->KEYS:[Ljava/lang/String;

    aget-object v2, v2, v0

    sget-object v3, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    aget v3, v3, v0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    .line 91
    :cond_23
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_26} :catch_2d

    .line 94
    :goto_26
    sget v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->version:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->version:I

    .line 95
    return-void

    .line 92
    :catch_2d
    move-exception v0

    goto :goto_26
.end method

.method static setLive(IF)V
    .registers 5

    .prologue
    .line 82
    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    sget-object v1, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->MIN:[F

    aget v1, v1, p0

    sget-object v2, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->MAX:[F

    aget v2, v2, p0

    invoke-static {v2, p1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    aput v1, v0, p0

    .line 83
    return-void
.end method

.method public static shade(IFI)I
    .registers 11

    .prologue
    const/high16 v6, 0x437f0000    # 255.0f

    const/high16 v5, 0x3f800000    # 1.0f

    const/16 v7, 0xff

    .line 128
    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->relief(F)F

    move-result v0

    .line 129
    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->k(F)F

    move-result v1

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->sheen(F)F

    move-result v0

    .line 130
    shr-int/lit8 v2, p0, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, v1

    sub-float v3, v5, v0

    mul-float/2addr v2, v3

    mul-float v3, v6, v0

    add-float/2addr v2, v3

    float-to-int v2, v2

    .line 131
    shr-int/lit8 v3, p0, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, v1

    sub-float v4, v5, v0

    mul-float/2addr v3, v4

    mul-float v4, v6, v0

    add-float/2addr v3, v4

    float-to-int v3, v3

    .line 132
    and-int/lit16 v4, p0, 0xff

    int-to-float v4, v4

    mul-float/2addr v1, v4

    sub-float v4, v5, v0

    mul-float/2addr v1, v4

    mul-float/2addr v0, v6

    add-float/2addr v0, v1

    float-to-int v0, v0

    .line 133
    const/4 v1, 0x0

    int-to-float v4, p2

    sget-object v5, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    const/16 v6, 0x1d

    aget v5, v5, v6

    mul-float/2addr v4, v5

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    float-to-int v4, v4

    invoke-static {v7, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 134
    shl-int/lit8 v1, v1, 0x18

    invoke-static {v7, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v1, v2

    invoke-static {v7, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    invoke-static {v7, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    or-int/2addr v0, v1

    return v0
.end method

.method public static sheen(F)F
    .registers 7

    .prologue
    const/high16 v2, 0x3f000000    # 0.5f

    .line 123
    cmpl-float v0, p0, v2

    if-lez v0, :cond_1e

    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    const/16 v1, 0x1b

    aget v0, v0, v1

    sub-float v1, p0, v2

    div-float/2addr v1, v2

    float-to-double v2, v1

    sget-object v1, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    const/16 v4, 0x1c

    aget v1, v1, v4

    float-to-double v4, v1

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    double-to-float v1, v2

    mul-float/2addr v0, v1

    :goto_1d
    return v0

    :cond_1e
    const/4 v0, 0x0

    goto :goto_1d
.end method

.method private static sm(FFF)F
    .registers 7

    .prologue
    .line 237
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v2, p2, p0

    sub-float v3, p1, p0

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 238
    mul-float v1, v0, v0

    const/high16 v2, 0x40400000    # 3.0f

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v0, v3

    sub-float v0, v2, v0

    mul-float/2addr v0, v1

    return v0
.end method

.method static declared-synchronized src(Landroid/content/Context;Ljava/lang/String;)Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;
    .registers 16

    .prologue
    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 148
    const-class v11, Lcom/isaigu/gymapp/bodytech/FigureMaterial;

    monitor-enter v11

    :try_start_5
    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->SRC:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_111

    .line 149
    if-eqz v0, :cond_11

    .line 191
    :goto_f
    monitor-exit v11

    return-object v0

    .line 151
    :cond_11
    :try_start_11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "xems/figmat/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-mat.webp"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->decode(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 152
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "xems/figmat/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-edge.webp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->decode(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v12

    .line 153
    if-eqz v0, :cond_4f

    if-nez v12, :cond_51

    :cond_4f
    move-object v0, v9

    goto :goto_f

    .line 154
    :cond_51
    new-instance v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;

    invoke-direct {v8}, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;-><init>()V

    .line 155
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iput v1, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->w:I

    .line 156
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    iput v1, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->h:I

    .line 157
    iget v1, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->w:I

    iget v2, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->h:I

    mul-int v13, v1, v2

    .line 158
    new-array v1, v13, [I

    .line 159
    const/4 v2, 0x0

    iget v3, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->w:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget v6, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->w:I

    iget v7, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->h:I

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 160
    new-array v2, v13, [B

    iput-object v2, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->l:[B

    .line 161
    new-array v2, v13, [B

    iput-object v2, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->b1:[B

    .line 162
    new-array v2, v13, [B

    iput-object v2, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->b2:[B

    .line 163
    new-array v2, v13, [B

    iput-object v2, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->a:[B

    move v2, v10

    .line 164
    :goto_87
    if-ge v2, v13, :cond_a8

    .line 165
    aget v3, v1, v2

    .line 166
    iget-object v4, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->a:[B

    ushr-int/lit8 v5, v3, 0x18

    int-to-byte v5, v5

    aput-byte v5, v4, v2

    .line 167
    iget-object v4, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->l:[B

    shr-int/lit8 v5, v3, 0x10

    int-to-byte v5, v5

    aput-byte v5, v4, v2

    .line 168
    iget-object v4, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->b1:[B

    shr-int/lit8 v5, v3, 0x8

    int-to-byte v5, v5

    aput-byte v5, v4, v2

    .line 169
    iget-object v4, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->b2:[B

    int-to-byte v3, v3

    aput-byte v3, v4, v2

    .line 164
    add-int/lit8 v2, v2, 0x1

    goto :goto_87

    .line 171
    :cond_a8
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 172
    new-array v0, v13, [B

    iput-object v0, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->zc:[B

    .line 173
    new-array v0, v13, [B

    iput-object v0, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->rim:[B

    .line 174
    new-array v0, v13, [B

    iput-object v0, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->fr:[B

    .line 175
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget v2, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->w:I

    if-ne v0, v2, :cond_ef

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iget v2, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->h:I

    if-ne v0, v2, :cond_ef

    .line 176
    const/4 v2, 0x0

    iget v3, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->w:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget v6, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->w:I

    iget v7, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->h:I

    move-object v0, v12

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move v0, v10

    .line 177
    :goto_d5
    if-ge v0, v13, :cond_ef

    .line 178
    aget v2, v1, v0

    .line 179
    iget-object v3, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->zc:[B

    shr-int/lit8 v4, v2, 0x10

    int-to-byte v4, v4

    aput-byte v4, v3, v0

    .line 180
    iget-object v3, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->rim:[B

    shr-int/lit8 v4, v2, 0x8

    int-to-byte v4, v4

    aput-byte v4, v3, v0

    .line 181
    iget-object v3, v8, Lcom/isaigu/gymapp/bodytech/FigureMaterial$Src;->fr:[B

    int-to-byte v2, v2

    aput-byte v2, v3, v0

    .line 177
    add-int/lit8 v0, v0, 0x1

    goto :goto_d5

    .line 184
    :cond_ef
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V

    .line 185
    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->SRC:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_100

    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->SRC:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 186
    :cond_100
    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->SRC:Ljava/util/HashMap;

    invoke-virtual {v0, p1, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_105
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_105} :catch_108
    .catchall {:try_start_11 .. :try_end_105} :catchall_111

    move-object v0, v8

    .line 191
    goto/16 :goto_f

    .line 187
    :catch_108
    move-exception v0

    .line 188
    :try_start_109
    const-string v1, "FigureMaterial.src"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_10e
    .catchall {:try_start_109 .. :try_end_10e} :catchall_111

    move-object v0, v9

    .line 189
    goto/16 :goto_f

    .line 148
    :catchall_111
    move-exception v0

    monitor-exit v11

    throw v0
.end method

.method static use(Landroid/content/Context;[F)V
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 98
    sget-object v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    sget-object v1, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    array-length v1, v1

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 99
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->save(Landroid/content/Context;)V

    .line 100
    return-void
.end method

.method public static version()I
    .registers 1

    .prologue
    .line 72
    sget v0, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->version:I

    return v0
.end method
