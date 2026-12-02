.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;
.super Landroid/view/View;
.source "BluetensMusicStrip.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip$Seek;
    }
.end annotation


# static fields
.field public static final C_BASS:I = -0x1fb430

.field public static final C_HIGH:I = -0xa4fdf

.field public static final C_MID:I = -0xc82f15


# instance fields
.field private head:F

.field private final paint:Landroid/graphics/Paint;

.field private result:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

.field private seek:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip$Seek;

.field private windowMs:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 65
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 59
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    .line 62
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head:F

    .line 66
    return-void
.end method

.method public static color(I)I
    .registers 2

    .prologue
    .line 115
    if-nez p0, :cond_6

    const v0, -0x1fb430

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x1

    if-ne p0, v0, :cond_d

    const v0, -0xc82f15

    goto :goto_5

    .line 116
    :cond_d
    const/4 v0, 0x2

    if-ne p0, v0, :cond_14

    const v0, -0xa4fdf

    goto :goto_5

    :cond_14
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    goto :goto_5
.end method

.method private drawWindow(Landroid/graphics/Canvas;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;IFF)V
    .registers 21

    .prologue
    .line 87
    const/4 v1, 0x0

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    move-object/from16 v0, p2

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    int-to-float v2, v2

    mul-float v10, v1, v2

    .line 88
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->windowMs:I

    int-to-float v1, v1

    const/high16 v2, 0x40400000    # 3.0f

    div-float/2addr v1, v2

    sub-float v11, v10, v1

    .line 89
    move/from16 v0, p3

    int-to-float v1, v0

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->windowMs:I

    int-to-float v2, v2

    div-float v12, v1, v2

    .line 90
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v13, v1, Landroid/util/DisplayMetrics;->density:F

    .line 91
    const/4 v1, 0x0

    move v9, v1

    :goto_2a
    const/4 v1, 0x2

    if-ge v9, v1, :cond_d9

    .line 92
    move-object/from16 v0, p2

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :cond_35
    :goto_35
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d4

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 93
    iget v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v3, 0x4

    if-eq v2, v3, :cond_35

    iget v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_c1

    const/4 v2, 0x1

    move v3, v2

    :goto_4d
    if-nez v9, :cond_c4

    const/4 v2, 0x1

    :goto_50
    if-ne v3, v2, :cond_35

    .line 96
    iget v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    move-object/from16 v0, p2

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    sub-int/2addr v2, v3

    int-to-float v4, v2

    .line 97
    const/high16 v2, 0x43480000    # 200.0f

    sub-float v2, v11, v2

    cmpg-float v2, v4, v2

    if-ltz v2, :cond_35

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->windowMs:I

    int-to-float v2, v2

    add-float/2addr v2, v11

    cmpl-float v2, v4, v2

    if-gtz v2, :cond_35

    .line 100
    sub-float v2, v4, v11

    mul-float/2addr v2, v12

    .line 101
    const/high16 v3, 0x40400000    # 3.0f

    mul-float/2addr v3, v13

    iget v5, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    int-to-float v5, v5

    const/high16 v6, 0x447a0000    # 1000.0f

    mul-float/2addr v5, v6

    iget v6, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    int-to-float v6, v6

    div-float/2addr v5, v6

    mul-float/2addr v5, v12

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 102
    const v3, 0x3da3d70a    # 0.08f

    const/high16 v6, 0x3f800000    # 1.0f

    iget v7, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v3

    mul-float v3, v3, p5

    sub-float v3, p4, v3

    .line 103
    cmpg-float v4, v4, v10

    if-gez v4, :cond_c6

    const/4 v4, 0x1

    .line 104
    :goto_97
    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->color(I)I

    move-result v6

    .line 105
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    if-nez v9, :cond_c8

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/16 v4, 0x40

    invoke-static {v1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v1

    :goto_a9
    invoke-virtual {v7, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 106
    add-float v4, v2, v5

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v6, v1, v13

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v7, v1, v13

    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v5, p4

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto/16 :goto_35

    .line 93
    :cond_c1
    const/4 v2, 0x0

    move v3, v2

    goto :goto_4d

    :cond_c4
    const/4 v2, 0x0

    goto :goto_50

    .line 103
    :cond_c6
    const/4 v4, 0x0

    goto :goto_97

    .line 105
    :cond_c8
    if-eqz v4, :cond_d1

    const/16 v1, 0x55

    :goto_cc
    invoke-static {v6, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v1

    goto :goto_a9

    :cond_d1
    const/16 v1, 0xf0

    goto :goto_cc

    .line 91
    :cond_d4
    add-int/lit8 v1, v9, 0x1

    move v9, v1

    goto/16 :goto_2a

    .line 109
    :cond_d9
    move/from16 v0, p3

    int-to-float v1, v0

    const/high16 v2, 0x40400000    # 3.0f

    div-float/2addr v1, v2

    .line 110
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 111
    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float/2addr v2, v13

    sub-float v2, v1, v2

    const/4 v3, 0x0

    const/high16 v4, 0x3fc00000    # 1.5f

    mul-float/2addr v4, v13

    add-float/2addr v4, v1

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->getHeight()I

    move-result v1

    int-to-float v5, v1

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 112
    return-void
.end method

.method public static personColor(I)I
    .registers 4

    .prologue
    .line 81
    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_10

    .line 82
    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    array-length v2, v0

    rem-int/2addr v1, v2

    aget v0, v0, v1

    return v0

    .line 81
    nop

    :array_10
    .array-data 4
        -0xc82f15
        -0x1fb430
        -0xa4fdf
        -0xdd3aa2
        -0x587406
        -0x48e7b
    .end array-data
.end method


# virtual methods
.method public head(F)V
    .registers 2

    .prologue
    .line 75
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head:F

    .line 76
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->invalidate()V

    .line 77
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 21

    .prologue
    .line 121
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->getWidth()I

    move-result v13

    .line 122
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->getHeight()I

    move-result v14

    .line 123
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 124
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 125
    int-to-float v1, v14

    const v2, 0x3df5c28f    # 0.12f

    mul-float/2addr v1, v2

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41400000    # 12.0f

    mul-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 126
    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v4, v13

    int-to-float v5, v14

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v7, v6

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 127
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->result:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    .line 128
    if-eqz v3, :cond_48

    iget v1, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    if-gtz v1, :cond_49

    .line 181
    :cond_48
    :goto_48
    return-void

    .line 131
    :cond_49
    int-to-float v1, v14

    const v2, 0x3da3d70a    # 0.08f

    mul-float/2addr v1, v2

    .line 132
    int-to-float v2, v14

    sub-float v5, v2, v1

    .line 133
    int-to-float v2, v14

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v1, v4

    sub-float v6, v2, v1

    .line 134
    const/high16 v1, 0x3fc00000    # 1.5f

    int-to-float v2, v13

    const/high16 v4, 0x44160000    # 600.0f

    div-float/2addr v2, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 135
    iget-object v4, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    .line 136
    move-object/from16 v0, p0

    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->windowMs:I

    if-lez v1, :cond_72

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move v4, v13

    .line 137
    invoke-direct/range {v1 .. v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->drawWindow(Landroid/graphics/Canvas;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;IFF)V

    goto :goto_48

    .line 142
    :cond_72
    const/4 v1, 0x1

    invoke-static {v1, v13}, Ljava/lang/Math;->max(II)I

    move-result v15

    .line 143
    new-array v0, v15, [F

    move-object/from16 v16, v0

    .line 144
    new-array v0, v15, [I

    move-object/from16 v17, v0

    .line 145
    new-array v0, v15, [F

    move-object/from16 v18, v0

    .line 146
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_87
    :goto_87
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 147
    iget v8, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v9, 0x4

    if-eq v8, v9, :cond_87

    .line 150
    iget v8, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    iget v9, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    sub-int/2addr v8, v9

    int-to-float v8, v8

    iget v9, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    int-to-float v9, v9

    div-float/2addr v8, v9

    int-to-float v9, v15

    mul-float/2addr v8, v9

    float-to-int v8, v8

    .line 151
    if-ltz v8, :cond_87

    if-ge v8, v15, :cond_87

    .line 154
    const v9, 0x3da3d70a    # 0.08f

    const/high16 v10, 0x3f800000    # 1.0f

    iget v11, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    invoke-static {v10, v11}, Ljava/lang/Math;->min(FF)F

    move-result v10

    invoke-static {v9, v10}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 155
    iget v10, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v11, 0x3

    if-ne v10, v11, :cond_c6

    .line 156
    aget v1, v18, v8

    invoke-static {v1, v9}, Ljava/lang/Math;->max(FF)F

    move-result v1

    aput v1, v18, v8

    goto :goto_87

    .line 157
    :cond_c6
    aget v10, v16, v8

    cmpl-float v10, v9, v10

    if-gtz v10, :cond_dc

    aget v10, v16, v8

    const v11, 0x3d4ccccd    # 0.05f

    sub-float/2addr v10, v11

    cmpl-float v10, v9, v10

    if-lez v10, :cond_87

    iget v10, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    aget v11, v17, v8

    if-ge v10, v11, :cond_87

    .line 158
    :cond_dc
    aput v9, v16, v8

    .line 159
    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    aput v1, v17, v8

    goto :goto_87

    .line 162
    :cond_e3
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 163
    const/4 v1, 0x0

    move v2, v1

    :goto_eb
    if-ge v2, v15, :cond_15a

    .line 164
    aget v1, v18, v2

    .line 165
    const/4 v7, 0x0

    cmpl-float v7, v1, v7

    if-lez v7, :cond_114

    .line 166
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    sget v8, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/16 v9, 0x44

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 167
    int-to-float v8, v2

    mul-float/2addr v1, v6

    sub-float v9, v5, v1

    int-to-float v1, v2

    add-float v10, v1, v3

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    move-object/from16 v7, p1

    move v11, v5

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 169
    :cond_114
    aget v1, v16, v2

    const/4 v7, 0x0

    cmpl-float v1, v1, v7

    if-lez v1, :cond_152

    .line 170
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    aget v7, v17, v2

    invoke-static {v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->color(I)I

    move-result v7

    const/16 v8, 0xe6

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v7

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 171
    int-to-float v8, v2

    aget v1, v16, v2

    mul-float/2addr v1, v6

    sub-float v9, v5, v1

    int-to-float v7, v2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v1

    div-int/lit8 v11, v15, 0x3

    if-ge v1, v11, :cond_156

    const/4 v1, 0x0

    :goto_140
    sub-float v1, v3, v1

    invoke-static {v10, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    add-float v10, v7, v1

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    move-object/from16 v7, p1

    move v11, v5

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 163
    :cond_152
    float-to-int v1, v3

    add-int/2addr v1, v2

    move v2, v1

    goto :goto_eb

    .line 171
    :cond_156
    const v1, 0x3ecccccd    # 0.4f

    goto :goto_140

    .line 174
    :cond_15a
    move-object/from16 v0, p0

    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_48

    move-object/from16 v0, p0

    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->windowMs:I

    if-gtz v1, :cond_48

    .line 175
    const/high16 v1, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    int-to-float v2, v13

    mul-float v4, v1, v2

    .line 176
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->BG:I

    const/16 v3, 0x88

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 177
    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v5, v14

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 178
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 179
    const/high16 v1, 0x3fc00000    # 1.5f

    sub-float v2, v4, v1

    const/4 v3, 0x0

    const/high16 v1, 0x3fc00000    # 1.5f

    add-float/2addr v4, v1

    int-to-float v5, v14

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_48
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 40
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->seek:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip$Seek;

    if-eqz v2, :cond_c

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->getWidth()I

    move-result v2

    if-gtz v2, :cond_e

    :cond_c
    move v0, v1

    .line 54
    :cond_d
    :goto_d
    return v0

    .line 43
    :cond_e
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 44
    if-eqz v2, :cond_19

    const/4 v3, 0x2

    if-eq v2, v3, :cond_19

    if-ne v2, v0, :cond_3c

    .line 46
    :cond_19
    const/4 v1, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 47
    if-ne v2, v0, :cond_36

    .line 48
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->seek:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip$Seek;

    invoke-interface {v2, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip$Seek;->onSeekEnd(F)V

    goto :goto_d

    .line 50
    :cond_36
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->seek:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip$Seek;

    invoke-interface {v2, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip$Seek;->onSeek(F)V

    goto :goto_d

    .line 54
    :cond_3c
    if-eqz v2, :cond_d

    move v0, v1

    goto :goto_d
.end method

.method public seekable(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip$Seek;)V
    .registers 2

    .prologue
    .line 35
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->seek:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip$Seek;

    .line 36
    return-void
.end method

.method public set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V
    .registers 3

    .prologue
    .line 69
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->result:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    .line 70
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head:F

    .line 71
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->invalidate()V

    .line 72
    return-void
.end method

.method public window(I)V
    .registers 2

    .prologue
    .line 30
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->windowMs:I

    .line 31
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->invalidate()V

    .line 32
    return-void
.end method
