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

.field public static final SPOT_CLASSIC:I = 0x584d86c8

.field public static final SPOT_GLASS:I = -0x48000000

.field private static cached:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 27
    const/4 v0, -0x1

    sput v0, Lcom/isaigu/gymapp/bodytech/FigureLook;->cached:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fit(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .registers 8

    .prologue
    const/4 v5, 0x1

    .line 215
    if-eqz p0, :cond_a

    const v0, 0x3f733333    # 0.95f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_c

    :cond_a
    move-object v0, p0

    .line 226
    :cond_b
    :goto_b
    return-object v0

    .line 216
    :cond_c
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v3

    move-object v0, p0

    .line 218
    :goto_29
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    if-lt v1, v2, :cond_50

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    if-lt v1, v3, :cond_50

    .line 219
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    invoke-static {v0, v1, v4, v5}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 220
    if-eq v0, p0, :cond_4e

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_4e
    move-object v0, v1

    .line 222
    goto :goto_29

    .line 223
    :cond_50
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ne v1, v2, :cond_5c

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-eq v1, v3, :cond_b

    .line 224
    :cond_5c
    invoke-static {v0, v2, v3, v5}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 225
    if-eq v0, p0, :cond_67

    if-eq v0, v1, :cond_67

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_67
    move-object v0, v1

    .line 226
    goto :goto_b
.end method

.method public static get(Landroid/content/Context;)I
    .registers 2

    .prologue
    .line 33
    const/4 v0, 0x0

    return v0
.end method

.method public static glass(Landroid/content/Context;)Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 37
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
    .line 46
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
    .registers 9

    .prologue
    const/4 v0, 0x0

    .line 51
    if-eqz p0, :cond_4

    .line 56
    :cond_3
    :goto_3
    return v0

    .line 52
    :cond_4
    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v1

    .line 53
    invoke-virtual {p0}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget v3, p0, Landroid/graphics/RectF;->top:F

    const v4, 0x3d8f5c29    # 0.07f

    mul-float/2addr v4, v1

    add-float/2addr v3, v4

    .line 54
    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v4

    const v5, 0x3e23d70a    # 0.16f

    mul-float/2addr v4, v5

    const v5, 0x3d75c28f    # 0.06f

    mul-float/2addr v5, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const v5, 0x3d99999a    # 0.075f

    mul-float/2addr v1, v5

    .line 55
    sub-float v2, p1, v2

    div-float/2addr v2, v4

    sub-float v3, p2, v3

    div-float v1, v3, v1

    .line 56
    mul-float/2addr v2, v2

    mul-float/2addr v1, v1

    add-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_3

    const/4 v0, 0x1

    goto :goto_3
.end method

.method public static spot(III)Landroid/graphics/Bitmap;
    .registers 33

    .prologue
    .line 163
    const/16 v4, 0x10

    div-int/lit8 v5, p0, 0x4

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/16 v4, 0x10

    div-int/lit8 v5, p1, 0x4

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 164
    ushr-int/lit8 v8, p2, 0x18

    const v4, 0xffffff

    and-int v9, p2, v4

    .line 165
    int-to-float v4, v6

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v10, v4, v5

    int-to-float v4, v7

    const v5, 0x3f051eb8    # 0.52f

    mul-float v11, v4, v5

    int-to-float v4, v6

    const/high16 v5, 0x40000000    # 2.0f

    div-float v12, v4, v5

    int-to-float v4, v7

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v13, v4, v5

    .line 166
    const-wide v14, 0x4004cccccccccccdL    # 2.6

    .line 167
    mul-int v4, v6, v7

    new-array v0, v4, [I

    move-object/from16 v16, v0

    .line 168
    const/4 v4, 0x0

    move v5, v4

    :goto_39
    if-ge v5, v7, :cond_b9

    .line 169
    int-to-float v4, v5

    const/high16 v17, 0x3f000000    # 0.5f

    add-float v4, v4, v17

    sub-float/2addr v4, v13

    div-float/2addr v4, v11

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    float-to-double v0, v4

    move-wide/from16 v18, v0

    move-wide/from16 v0, v18

    invoke-static {v0, v1, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v18

    .line 170
    const/4 v4, 0x0

    :goto_50
    if-ge v4, v6, :cond_b5

    .line 171
    int-to-float v0, v4

    move/from16 v17, v0

    const/high16 v20, 0x3f000000    # 0.5f

    add-float v17, v17, v20

    sub-float v17, v17, v12

    div-float v17, v17, v10

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->abs(F)F

    move-result v17

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v20, v0

    .line 172
    move-wide/from16 v0, v20

    invoke-static {v0, v1, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v20

    add-double v20, v20, v18

    const-wide/high16 v22, 0x3ff0000000000000L    # 1.0

    div-double v22, v22, v14

    invoke-static/range {v20 .. v23}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v20

    .line 173
    const-wide/16 v22, 0x0

    const-wide/high16 v24, 0x3ff0000000000000L    # 1.0

    move-wide/from16 v0, v24

    move-wide/from16 v2, v20

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v20

    move-wide/from16 v0, v22

    move-wide/from16 v2, v20

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v20

    .line 174
    const-wide/high16 v22, 0x3ff0000000000000L    # 1.0

    mul-double v24, v20, v20

    const-wide/high16 v26, 0x4008000000000000L    # 3.0

    const-wide/high16 v28, 0x4000000000000000L    # 2.0

    mul-double v20, v20, v28

    sub-double v20, v26, v20

    mul-double v20, v20, v24

    sub-double v20, v22, v20

    .line 175
    mul-int v17, v5, v6

    add-int v17, v17, v4

    int-to-double v0, v8

    move-wide/from16 v22, v0

    mul-double v20, v20, v22

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->round(D)J

    move-result-wide v20

    move-wide/from16 v0, v20

    long-to-int v0, v0

    move/from16 v20, v0

    shl-int/lit8 v20, v20, 0x18

    or-int v20, v20, v9

    aput v20, v16, v17

    .line 170
    add-int/lit8 v4, v4, 0x1

    goto :goto_50

    .line 168
    :cond_b5
    add-int/lit8 v4, v5, 0x1

    move v5, v4

    goto :goto_39

    .line 178
    :cond_b9
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move-object/from16 v0, v16

    invoke-static {v0, v6, v7, v4}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    return-object v4
.end method

.method public static spotColor(Z)I
    .registers 2

    .prologue
    .line 154
    if-eqz p0, :cond_5

    const/high16 v0, -0x48000000

    :goto_4
    return v0

    :cond_5
    const v0, 0x584d86c8

    goto :goto_4
.end method

.method public static spotWide(III)Landroid/graphics/Bitmap;
    .registers 35

    .prologue
    .line 191
    const/16 v4, 0x10

    div-int/lit8 v5, p0, 0x4

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/16 v4, 0x10

    div-int/lit8 v5, p1, 0x4

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 192
    ushr-int/lit8 v8, p2, 0x18

    const v4, 0xffffff

    and-int v9, p2, v4

    .line 193
    int-to-float v4, v6

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v10, v4, v5

    int-to-float v4, v7

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v11, v4, v5

    int-to-float v4, v6

    const/high16 v5, 0x40000000    # 2.0f

    div-float v12, v4, v5

    int-to-float v4, v7

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v13, v4, v5

    .line 194
    const-wide v14, 0x4003333333333333L    # 2.4

    .line 195
    mul-int v4, v6, v7

    new-array v0, v4, [I

    move-object/from16 v16, v0

    .line 196
    const/4 v4, 0x0

    move v5, v4

    :goto_38
    if-ge v5, v7, :cond_dd

    .line 197
    int-to-float v4, v5

    const/high16 v17, 0x3f000000    # 0.5f

    add-float v4, v4, v17

    sub-float/2addr v4, v13

    div-float/2addr v4, v11

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    float-to-double v0, v4

    move-wide/from16 v18, v0

    move-wide/from16 v0, v18

    invoke-static {v0, v1, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v18

    .line 198
    const/4 v4, 0x0

    :goto_4f
    if-ge v4, v6, :cond_d8

    .line 199
    int-to-float v0, v4

    move/from16 v17, v0

    const/high16 v20, 0x3f000000    # 0.5f

    add-float v17, v17, v20

    sub-float v17, v17, v12

    div-float v17, v17, v10

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->abs(F)F

    move-result v17

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v20, v0

    .line 200
    const-wide/high16 v22, 0x3ff0000000000000L    # 1.0

    move-wide/from16 v0, v20

    invoke-static {v0, v1, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v20

    add-double v20, v20, v18

    const-wide/high16 v24, 0x3ff0000000000000L    # 1.0

    div-double v24, v24, v14

    move-wide/from16 v0, v20

    move-wide/from16 v2, v24

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v20

    move-wide/from16 v0, v22

    move-wide/from16 v2, v20

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v20

    .line 201
    const-wide/16 v22, 0x0

    const-wide/high16 v24, 0x3ff0000000000000L    # 1.0

    const-wide v26, 0x3fe3333333333333L    # 0.6

    sub-double v26, v20, v26

    const-wide v28, 0x3fd999999999999aL    # 0.4

    div-double v26, v26, v28

    invoke-static/range {v24 .. v27}, Ljava/lang/Math;->min(DD)D

    move-result-wide v24

    invoke-static/range {v22 .. v25}, Ljava/lang/Math;->max(DD)D

    move-result-wide v22

    .line 202
    const-wide v24, -0x3ffccccccccccccdL    # -2.4

    mul-double v24, v24, v20

    mul-double v20, v20, v24

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->exp(D)D

    move-result-wide v20

    const-wide/high16 v24, 0x3ff0000000000000L    # 1.0

    mul-double v26, v22, v22

    const-wide/high16 v28, 0x4008000000000000L    # 3.0

    const-wide/high16 v30, 0x4000000000000000L    # 2.0

    mul-double v22, v22, v30

    sub-double v22, v28, v22

    mul-double v22, v22, v26

    sub-double v22, v24, v22

    mul-double v20, v20, v22

    .line 203
    mul-int v17, v5, v6

    add-int v17, v17, v4

    int-to-double v0, v8

    move-wide/from16 v22, v0

    mul-double v20, v20, v22

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->round(D)J

    move-result-wide v20

    move-wide/from16 v0, v20

    long-to-int v0, v0

    move/from16 v20, v0

    shl-int/lit8 v20, v20, 0x18

    or-int v20, v20, v9

    aput v20, v16, v17

    .line 198
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_4f

    .line 196
    :cond_d8
    add-int/lit8 v4, v5, 0x1

    move v5, v4

    goto/16 :goto_38

    .line 206
    :cond_dd
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move-object/from16 v0, v16

    invoke-static {v0, v6, v7, v4}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    return-object v4
.end method

.method public static spotWideColor(Z)I
    .registers 2

    .prologue
    .line 183
    if-eqz p0, :cond_5

    const/high16 v0, -0x28000000

    :goto_4
    return v0

    :cond_5
    const v0, 0x684d86c8

    goto :goto_4
.end method

.method public static toggle(Landroid/content/Context;)I
    .registers 2

    .prologue
    .line 42
    const/4 v0, 0x0

    return v0
.end method
