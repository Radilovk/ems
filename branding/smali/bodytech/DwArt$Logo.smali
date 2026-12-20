.class final Lcom/isaigu/gymapp/bodytech/DwArt$Logo;
.super Landroid/view/View;
.source "DwArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Logo"
.end annotation


# instance fields
.field animate:Z

.field private centre:Z

.field private grad:Landroid/graphics/LinearGradient;

.field private letters:I

.field private final m:Landroid/graphics/Matrix;

.field private mark:Z

.field private final paint:Landroid/graphics/Paint;

.field private final shine:Landroid/graphics/Paint;

.field private final sm:Landroid/graphics/Matrix;


# direct methods
.method constructor <init>(Landroid/content/Context;IZZ)V
    .registers 7

    .prologue
    const/4 v1, 0x1

    .line 229
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 218
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->paint:Landroid/graphics/Paint;

    .line 219
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->shine:Landroid/graphics/Paint;

    .line 220
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->m:Landroid/graphics/Matrix;

    .line 221
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->sm:Landroid/graphics/Matrix;

    .line 222
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->letters:I

    .line 225
    iput-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->animate:Z

    .line 230
    iput p2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->letters:I

    .line 231
    iput-boolean p3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->mark:Z

    .line 232
    iput-boolean p4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->centre:Z

    .line 233
    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwArt;->loadLogo(Landroid/content/Context;)Z

    .line 234
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 15

    .prologue
    const/4 v12, 0x3

    const/high16 v3, 0x44610000    # 900.0f

    const/high16 v6, 0x40000000    # 2.0f

    const/4 v1, 0x0

    .line 243
    # getter for: Lcom/isaigu/gymapp/bodytech/DwArt;->logoPaths:[Landroid/graphics/Path;
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/DwArt;->access$000()[Landroid/graphics/Path;

    move-result-object v0

    if-nez v0, :cond_d

    .line 285
    :cond_c
    :goto_c
    return-void

    .line 244
    :cond_d
    new-instance v9, Landroid/graphics/RectF;

    # getter for: Lcom/isaigu/gymapp/bodytech/DwArt;->logoBox:Landroid/graphics/RectF;
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/DwArt;->access$100()Landroid/graphics/RectF;

    move-result-object v0

    invoke-direct {v9, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 245
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->mark:Z

    if-eqz v0, :cond_22

    iget v0, v9, Landroid/graphics/RectF;->left:F

    const v2, 0x44ec4000    # 1890.0f

    add-float/2addr v0, v2

    iput v0, v9, Landroid/graphics/RectF;->right:F

    .line 246
    :cond_22
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v4

    div-float/2addr v2, v4

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 247
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->centre:Z

    if-eqz v0, :cond_a2

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v4

    mul-float/2addr v4, v2

    sub-float/2addr v0, v4

    div-float/2addr v0, v6

    .line 248
    :goto_4a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v5

    mul-float/2addr v5, v2

    sub-float/2addr v4, v5

    div-float/2addr v4, v6

    .line 249
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 250
    invoke-virtual {p1, v0, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 251
    invoke-virtual {p1, v2, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 252
    iget v0, v9, Landroid/graphics/RectF;->left:F

    neg-float v0, v0

    iget v2, v9, Landroid/graphics/RectF;->top:F

    neg-float v2, v2

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 253
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->mark:Z

    if-eqz v0, :cond_6f

    invoke-virtual {p1, v9}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 254
    :cond_6f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    .line 255
    const/4 v0, 0x0

    move v8, v0

    :goto_75
    # getter for: Lcom/isaigu/gymapp/bodytech/DwArt;->logoPaths:[Landroid/graphics/Path;
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/DwArt;->access$000()[Landroid/graphics/Path;

    move-result-object v0

    array-length v0, v0

    if-ge v8, v0, :cond_126

    .line 256
    # getter for: Lcom/isaigu/gymapp/bodytech/DwArt;->logoRoles:[C
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/DwArt;->access$200()[C

    move-result-object v0

    aget-char v0, v0, v8

    .line 257
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 258
    const/16 v2, 0x4c

    if-ne v0, v2, :cond_a4

    .line 259
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->letters:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 260
    # getter for: Lcom/isaigu/gymapp/bodytech/DwArt;->logoPaths:[Landroid/graphics/Path;
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/DwArt;->access$000()[Landroid/graphics/Path;

    move-result-object v0

    aget-object v0, v0, v8

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 255
    :cond_9e
    :goto_9e
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_75

    :cond_a2
    move v0, v1

    .line 247
    goto :goto_4a

    .line 261
    :cond_a4
    const/16 v2, 0x41

    if-ne v0, v2, :cond_bc

    .line 262
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->paint:Landroid/graphics/Paint;

    const v2, -0x29e074

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 263
    # getter for: Lcom/isaigu/gymapp/bodytech/DwArt;->logoPaths:[Landroid/graphics/Path;
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/DwArt;->access$000()[Landroid/graphics/Path;

    move-result-object v0

    aget-object v0, v0, v8

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_9e

    .line 265
    :cond_bc
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->paint:Landroid/graphics/Paint;

    const v2, -0xff5111

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 266
    # getter for: Lcom/isaigu/gymapp/bodytech/DwArt;->logoPaths:[Landroid/graphics/Path;
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/DwArt;->access$000()[Landroid/graphics/Path;

    move-result-object v0

    aget-object v0, v0, v8

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 267
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->animate:Z

    if-eqz v0, :cond_9e

    .line 269
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->grad:Landroid/graphics/LinearGradient;

    if-nez v0, :cond_ec

    .line 270
    new-instance v0, Landroid/graphics/LinearGradient;

    new-array v5, v12, [I

    fill-array-data v5, :array_140

    new-array v6, v12, [F

    fill-array-data v6, :array_14a

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, v1

    move v4, v1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->grad:Landroid/graphics/LinearGradient;

    .line 273
    :cond_ec
    const-wide/16 v4, 0x1194

    rem-long v4, v10, v4

    long-to-float v0, v4

    const v2, 0x458ca000    # 4500.0f

    div-float/2addr v0, v2

    .line 274
    iget v2, v9, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v3

    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v4

    const/high16 v5, 0x44e10000    # 1800.0f

    add-float/2addr v4, v5

    mul-float/2addr v0, v4

    add-float/2addr v0, v2

    .line 275
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->sm:Landroid/graphics/Matrix;

    invoke-virtual {v2}, Landroid/graphics/Matrix;->reset()V

    .line 276
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->sm:Landroid/graphics/Matrix;

    invoke-virtual {v2, v0, v1}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 277
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->grad:Landroid/graphics/LinearGradient;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->sm:Landroid/graphics/Matrix;

    invoke-virtual {v0, v2}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 278
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->shine:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->grad:Landroid/graphics/LinearGradient;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 279
    # getter for: Lcom/isaigu/gymapp/bodytech/DwArt;->logoPaths:[Landroid/graphics/Path;
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/DwArt;->access$000()[Landroid/graphics/Path;

    move-result-object v0

    aget-object v0, v0, v8

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->shine:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_9e

    .line 283
    :cond_126
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 284
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->animate:Z

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->isShown()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwArt;->frameMs(Landroid/content/Context;)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->postInvalidateDelayed(J)V

    goto/16 :goto_c

    .line 270
    :array_140
    .array-data 4
        0xaeef
        -0x33000001    # -1.3421772E8f
        0xaeef
    .end array-data

    :array_14a
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method setLetters(I)V
    .registers 2

    .prologue
    .line 237
    iput p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->letters:I

    .line 238
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->invalidate()V

    .line 239
    return-void
.end method
