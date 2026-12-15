.class public final Lcom/isaigu/gymapp/ai/AutoViews$Ground;
.super Landroid/graphics/drawable/Drawable;
.source "AutoViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/ai/AutoViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Ground"
.end annotation


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final dst:Landroid/graphics/RectF;

.field private final paint:Landroid/graphics/Paint;

.field private spot:Landroid/graphics/Bitmap;

.field private spotH:I

.field private spotLook:I

.field private spotW:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 899
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 894
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->paint:Landroid/graphics/Paint;

    .line 896
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spotLook:I

    .line 897
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->dst:Landroid/graphics/RectF;

    .line 900
    iput-object p1, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->ctx:Landroid/content/Context;

    .line 901
    return-void
.end method

.method static spot(III)Landroid/graphics/Bitmap;
    .registers 33

    .prologue
    .line 927
    const/16 v4, 0x10

    div-int/lit8 v5, p0, 0x4

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/16 v4, 0x10

    div-int/lit8 v5, p1, 0x4

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 928
    ushr-int/lit8 v8, p2, 0x18

    const v4, 0xffffff

    and-int v9, p2, v4

    .line 929
    int-to-float v4, v6

    const v5, 0x3ef0a3d7    # 0.47f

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

    .line 930
    const-wide v14, 0x4004cccccccccccdL    # 2.6

    .line 931
    mul-int v4, v6, v7

    new-array v0, v4, [I

    move-object/from16 v16, v0

    .line 932
    const/4 v4, 0x0

    move v5, v4

    :goto_39
    if-ge v5, v7, :cond_ca

    .line 933
    int-to-float v4, v5

    const/high16 v17, 0x3f000000    # 0.5f

    add-float v4, v4, v17

    sub-float/2addr v4, v13

    div-float/2addr v4, v11

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    float-to-double v0, v4

    move-wide/from16 v18, v0

    .line 934
    move-wide/from16 v0, v18

    invoke-static {v0, v1, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v18

    .line 935
    const/4 v4, 0x0

    :goto_50
    if-ge v4, v6, :cond_c5

    .line 936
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

    .line 937
    move-wide/from16 v0, v20

    invoke-static {v0, v1, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v20

    add-double v20, v20, v18

    const-wide/high16 v22, 0x3ff0000000000000L    # 1.0

    div-double v22, v22, v14

    invoke-static/range {v20 .. v23}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v20

    .line 938
    const-wide/16 v22, 0x0

    const-wide/high16 v24, 0x3ff0000000000000L    # 1.0

    const-wide v26, 0x3fc3333333333333L    # 0.15

    sub-double v20, v20, v26

    const-wide v26, 0x3feb333333333333L    # 0.85

    div-double v20, v20, v26

    move-wide/from16 v0, v24

    move-wide/from16 v2, v20

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v20

    move-wide/from16 v0, v22

    move-wide/from16 v2, v20

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v20

    .line 939
    const-wide/high16 v22, 0x3ff0000000000000L    # 1.0

    mul-double v24, v20, v20

    const-wide/high16 v26, 0x4008000000000000L    # 3.0

    const-wide/high16 v28, 0x4000000000000000L    # 2.0

    mul-double v20, v20, v28

    sub-double v20, v26, v20

    mul-double v20, v20, v24

    sub-double v20, v22, v20

    .line 940
    mul-int v17, v5, v6

    add-int v17, v17, v4

    int-to-double v0, v8

    move-wide/from16 v22, v0

    mul-double v22, v22, v20

    mul-double v20, v20, v22

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->round(D)J

    move-result-wide v20

    move-wide/from16 v0, v20

    long-to-int v0, v0

    move/from16 v20, v0

    shl-int/lit8 v20, v20, 0x18

    or-int v20, v20, v9

    aput v20, v16, v17

    .line 935
    add-int/lit8 v4, v4, 0x1

    goto :goto_50

    .line 932
    :cond_c5
    add-int/lit8 v4, v5, 0x1

    move v5, v4

    goto/16 :goto_39

    .line 943
    :cond_ca
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move-object/from16 v0, v16

    invoke-static {v0, v6, v7, v4}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    return-object v4
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 8

    .prologue
    const/4 v0, 0x1

    .line 905
    invoke-virtual {p0}, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 906
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v3

    .line 907
    if-lez v2, :cond_11

    if-gtz v3, :cond_12

    .line 919
    :cond_11
    :goto_11
    return-void

    .line 908
    :cond_12
    iget-object v4, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->ctx:Landroid/content/Context;

    invoke-static {v4}, Lcom/isaigu/gymapp/bodytech/FigureLook;->get(Landroid/content/Context;)I

    move-result v4

    .line 909
    if-ne v4, v0, :cond_50

    .line 910
    :goto_1a
    if-nez v0, :cond_20

    sget-boolean v5, Lcom/isaigu/gymapp/widget/XemsUi;->dark:Z

    if-eqz v5, :cond_11

    .line 911
    :cond_20
    iget-object v5, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spot:Landroid/graphics/Bitmap;

    if-eqz v5, :cond_30

    iget v5, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spotLook:I

    if-ne v5, v4, :cond_30

    iget v5, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spotW:I

    if-ne v5, v2, :cond_30

    iget v5, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spotH:I

    if-eq v5, v3, :cond_40

    .line 912
    :cond_30
    if-eqz v0, :cond_52

    const/high16 v0, -0x48000000

    :goto_34
    invoke-static {v2, v3, v0}, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spot(III)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spot:Landroid/graphics/Bitmap;

    .line 913
    iput v4, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spotLook:I

    .line 914
    iput v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spotW:I

    .line 915
    iput v3, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spotH:I

    .line 917
    :cond_40
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->dst:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 918
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->spot:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->dst:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/isaigu/gymapp/ai/AutoViews$Ground;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_11

    .line 909
    :cond_50
    const/4 v0, 0x0

    goto :goto_1a

    .line 912
    :cond_52
    const v0, 0x584d86c8

    goto :goto_34
.end method

.method public getOpacity()I
    .registers 2

    .prologue
    .line 956
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 2

    .prologue
    .line 948
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    .prologue
    .line 952
    return-void
.end method
