.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;
.super Landroid/view/View;
.source "BluetensPulseView.java"


# static fields
.field static final AFTER_MS:I = 0xb54

.field static final BEFORE_MS:I = 0x514

.field static final GLOW_MS:I = 0xdc


# instance fields
.field private final d:F

.field private frameAt:J

.field private live:Z

.field private padMs:I

.field private final paint:Landroid/graphics/Paint;

.field private result:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

.field private soundMs:I

.field private final text:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    .prologue
    const/4 v2, 0x1

    .line 43
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 31
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    .line 32
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    .line 35
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->padMs:I

    .line 39
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->soundMs:I

    .line 44
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    .line 45
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 46
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 47
    return-void
.end method

.method private at(Ljava/util/List;IZ)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;",
            ">;IZ)",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;"
        }
    .end annotation

    .prologue
    const/4 v5, 0x0

    .line 113
    .line 115
    const/4 v3, 0x0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v1, v0, -0x1

    .line 116
    :goto_8
    if-ge v3, v1, :cond_22

    .line 117
    add-int v0, v3, v1

    add-int/lit8 v0, v0, 0x1

    ushr-int/lit8 v2, v0, 0x1

    .line 118
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    if-gt v0, p2, :cond_1e

    move v0, v1

    :goto_1b
    move v1, v0

    move v3, v2

    .line 123
    goto :goto_8

    .line 121
    :cond_1e
    add-int/lit8 v0, v2, -0x1

    move v2, v3

    goto :goto_1b

    :cond_22
    move v4, v3

    move-object v1, v5

    move-object v2, v5

    .line 124
    :goto_25
    if-ltz v4, :cond_5e

    add-int/lit8 v0, v3, -0xc

    if-lt v4, v0, :cond_5e

    .line 125
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 126
    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v6, 0x4

    if-eq v5, v6, :cond_5c

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    if-le v5, p2, :cond_3f

    move-object v0, v2

    .line 124
    :cond_3b
    :goto_3b
    add-int/lit8 v4, v4, -0x1

    move-object v2, v0

    goto :goto_25

    .line 129
    :cond_3f
    if-nez v1, :cond_42

    move-object v1, v0

    .line 132
    :cond_42
    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    sub-int v5, p2, v5

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->ms()I

    move-result v6

    add-int/lit16 v6, v6, 0xdc

    if-gt v5, v6, :cond_5c

    if-eqz v2, :cond_3b

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->rank(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;)F

    move-result v5

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->rank(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;)F

    move-result v6

    cmpl-float v5, v5, v6

    if-gtz v5, :cond_3b

    :cond_5c
    move-object v0, v2

    goto :goto_3b

    .line 136
    :cond_5e
    if-nez v2, :cond_62

    if-eqz p3, :cond_63

    :cond_62
    move-object v1, v2

    :cond_63
    return-object v1
.end method

.method private drawLane(Landroid/graphics/Canvas;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;IFFFF)V
    .registers 36

    .prologue
    .line 188
    sub-float v2, p6, p4

    .line 189
    const/high16 v3, 0x41200000    # 10.0f

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v3, v4

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_e

    .line 257
    :cond_d
    :goto_d
    return-void

    .line 192
    :cond_e
    const v3, 0x45834000    # 4200.0f

    div-float v18, v2, v3

    .line 193
    const v2, 0x44a28000    # 1300.0f

    mul-float v2, v2, v18

    add-float v19, p4, v2

    .line 194
    const/high16 v2, 0x41500000    # 13.0f

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v2, v3

    .line 195
    const/high16 v3, 0x40000000    # 2.0f

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v3, v4

    sub-float v6, p7, v3

    .line 196
    add-float v2, v2, p5

    const/high16 v3, 0x40c00000    # 6.0f

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 197
    sub-float v20, v6, v2

    .line 198
    if-eqz p2, :cond_1f1

    if-ltz p3, :cond_1f1

    .line 199
    move/from16 v0, p3

    add-int/lit16 v0, v0, -0x514

    move/from16 v21, v0

    move/from16 v0, p3

    add-int/lit16 v0, v0, 0xb54

    move/from16 v22, v0

    .line 200
    const v2, -0x319194d8    # -1.0E9f

    .line 201
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    const/high16 v4, 0x41200000    # 10.0f

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v4, v5

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 202
    const/4 v3, 0x0

    move/from16 v17, v3

    :goto_5a
    const/4 v3, 0x2

    move/from16 v0, v17

    if-ge v0, v3, :cond_1f1

    .line 203
    move-object/from16 v0, p2

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v23

    move v15, v2

    :cond_68
    :goto_68
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1ea

    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 204
    iget v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v4, 0x4

    if-eq v3, v4, :cond_68

    iget v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_122

    const/4 v3, 0x1

    move v4, v3

    :goto_80
    if-nez v17, :cond_126

    const/4 v3, 0x1

    :goto_83
    if-ne v4, v3, :cond_68

    .line 207
    iget v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    move/from16 v24, v0

    .line 208
    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->ms()I

    move-result v3

    add-int v3, v3, v24

    move/from16 v0, v21

    if-lt v3, v0, :cond_68

    move/from16 v0, v24

    move/from16 v1, v22

    if-gt v0, v1, :cond_68

    .line 211
    sub-int v3, v24, v21

    int-to-float v3, v3

    mul-float v3, v3, v18

    add-float v3, v3, p4

    .line 212
    const/high16 v4, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v4, v5

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->ms()I

    move-result v5

    int-to-float v5, v5

    mul-float v5, v5, v18

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v25

    .line 213
    const v4, 0x3df5c28f    # 0.12f

    const/high16 v5, 0x3f800000    # 1.0f

    iget v7, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    invoke-static {v5, v7}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    mul-float v26, v20, v4

    .line 214
    iget v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->color(I)I

    move-result v27

    .line 215
    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->ms()I

    move-result v4

    add-int v4, v4, v24

    move/from16 v0, p3

    if-ge v4, v0, :cond_129

    const/4 v4, 0x1

    move/from16 v16, v4

    .line 216
    :goto_d6
    move/from16 v0, v24

    move/from16 v1, p3

    if-gt v0, v1, :cond_12d

    sub-int v4, p3, v24

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->ms()I

    move-result v5

    add-int/lit16 v5, v5, 0xdc

    if-gt v4, v5, :cond_12d

    const/4 v4, 0x1

    .line 217
    :goto_e7
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 218
    if-nez v17, :cond_12f

    .line 219
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0x30

    move/from16 v0, v27

    invoke-static {v0, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 220
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v2, v2, v26

    sub-float v4, v6, v2

    add-float v5, v3, v25

    const/high16 v2, 0x40000000    # 2.0f

    move-object/from16 v0, p0

    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v7, v2

    const/high16 v2, 0x40000000    # 2.0f

    move-object/from16 v0, p0

    iget v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v8, v2

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto/16 :goto_68

    .line 204
    :cond_122
    const/4 v3, 0x0

    move v4, v3

    goto/16 :goto_80

    :cond_126
    const/4 v3, 0x0

    goto/16 :goto_83

    .line 215
    :cond_129
    const/4 v4, 0x0

    move/from16 v16, v4

    goto :goto_d6

    .line 216
    :cond_12d
    const/4 v4, 0x0

    goto :goto_e7

    .line 223
    :cond_12f
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    if-eqz v16, :cond_1d3

    const/16 v5, 0x50

    :goto_137
    move/from16 v0, v27

    invoke-static {v0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v5

    invoke-virtual {v7, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 224
    if-eqz v4, :cond_1dd

    const/high16 v4, 0x40400000    # 3.0f

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v4, v5

    .line 225
    :goto_149
    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v4, v5

    sub-float v8, v3, v5

    sub-float v5, v6, v26

    sub-float v9, v5, v4

    add-float v5, v3, v25

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v4, v7

    add-float v10, v5, v4

    const/high16 v4, 0x40400000    # 3.0f

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float v12, v4, v5

    const/high16 v4, 0x40400000    # 3.0f

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float v13, v4, v5

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    move-object/from16 v7, p1

    move v11, v6

    invoke-virtual/range {v7 .. v14}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 226
    sub-float v4, v3, v15

    const/high16 v5, 0x41a00000    # 20.0f

    move-object/from16 v0, p0

    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v5, v7

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_336

    move/from16 v0, p3

    add-int/lit16 v4, v0, -0xc8

    move/from16 v0, v24

    if-lt v0, v4, :cond_336

    .line 227
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    if-eqz v16, :cond_1e0

    const/16 v4, 0x70

    :goto_191
    move/from16 v0, v27

    invoke-static {v0, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v4

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 228
    iget v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    const/16 v5, 0x3e8

    if-lt v4, v5, :cond_1e3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    div-int/lit16 v2, v2, 0x3e8

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "k"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_1b7
    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v25, v4

    add-float/2addr v4, v3

    sub-float v5, v6, v26

    const/high16 v7, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v7, v8

    sub-float/2addr v5, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v4, v5, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move v2, v3

    :goto_1d0
    move v15, v2

    .line 231
    goto/16 :goto_68

    .line 223
    :cond_1d3
    if-eqz v4, :cond_1d9

    const/16 v5, 0xff

    goto/16 :goto_137

    :cond_1d9
    const/16 v5, 0xd0

    goto/16 :goto_137

    .line 224
    :cond_1dd
    const/4 v4, 0x0

    goto/16 :goto_149

    .line 227
    :cond_1e0
    const/16 v4, 0xff

    goto :goto_191

    .line 228
    :cond_1e3
    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1b7

    .line 202
    :cond_1ea
    add-int/lit8 v3, v17, 0x1

    move/from16 v17, v3

    move v2, v15

    goto/16 :goto_5a

    .line 235
    :cond_1f1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 236
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 237
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 238
    const/high16 v2, 0x3fc00000    # 1.5f

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v2, v3

    sub-float v3, v19, v2

    const/high16 v2, 0x3fc00000    # 1.5f

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v2, v4

    add-float v5, v19, v2

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    move/from16 v4, p5

    move/from16 v6, p7

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 240
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->soundMs:I

    const/high16 v3, -0x80000000

    if-eq v2, v3, :cond_d

    .line 241
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->soundMs:I

    int-to-float v2, v2

    mul-float v2, v2, v18

    add-float v2, v2, v19

    move/from16 v0, p6

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    move/from16 v0, p4

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 242
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->soundMs:I

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/16 v3, 0x28

    if-gt v2, v3, :cond_31f

    const/4 v2, 0x1

    move v3, v2

    .line 243
    :goto_255
    if-eqz v3, :cond_323

    const v2, -0xdd3aa2

    .line 244
    :goto_25a
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 245
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    .line 246
    const/high16 v6, 0x40c00000    # 6.0f

    move-object/from16 v0, p0

    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v6, v7

    sub-float v6, v4, v6

    move/from16 v0, p5

    invoke-virtual {v5, v6, v0}, Landroid/graphics/Path;->moveTo(FF)V

    .line 247
    const/high16 v6, 0x40c00000    # 6.0f

    move-object/from16 v0, p0

    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v6, v7

    add-float/2addr v6, v4

    move/from16 v0, p5

    invoke-virtual {v5, v6, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 248
    const/high16 v6, 0x41100000    # 9.0f

    move-object/from16 v0, p0

    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v6, v7

    add-float v6, v6, p5

    invoke-virtual {v5, v4, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 249
    invoke-virtual {v5}, Landroid/graphics/Path;->close()V

    .line 250
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v6}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 251
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    const/high16 v6, 0x41380000    # 11.5f

    move-object/from16 v0, p0

    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v6, v7

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 252
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 253
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u266a "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-eqz v3, :cond_328

    const-string v2, "\u2713 "

    :goto_2bd
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->soundMs:I

    if-lez v2, :cond_32b

    const-string v2, "+"

    :goto_2c9
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->soundMs:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u043c\u0441"

    const-string v5, " ms"

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 254
    const/high16 v2, 0x42200000    # 40.0f

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v2, v5

    add-float v5, p4, v2

    const/high16 v2, 0x42200000    # 40.0f

    move-object/from16 v0, p0

    iget v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v2, v6

    sub-float v6, p6, v2

    cmpl-float v2, v4, v19

    if-lez v2, :cond_32e

    const/high16 v2, 0x42300000    # 44.0f

    move-object/from16 v0, p0

    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v2, v7

    :goto_302
    add-float/2addr v2, v4

    invoke-static {v6, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 255
    const/high16 v4, 0x41200000    # 10.0f

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v4, v5

    add-float v4, v4, p5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v3, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_d

    .line 242
    :cond_31f
    const/4 v2, 0x0

    move v3, v2

    goto/16 :goto_255

    .line 243
    :cond_323
    const v2, -0xa4fdf

    goto/16 :goto_25a

    .line 253
    :cond_328
    const-string v2, ""

    goto :goto_2bd

    :cond_32b
    const-string v2, ""

    goto :goto_2c9

    .line 254
    :cond_32e
    const/high16 v2, -0x3dd00000    # -44.0f

    move-object/from16 v0, p0

    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v2, v7

    goto :goto_302

    :cond_336
    move v2, v15

    goto/16 :goto_1d0
.end method

.method private drawOrb(Landroid/graphics/Canvas;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;IFFF)V
    .registers 25

    .prologue
    .line 144
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 145
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x40000000    # 2.0f

    move-object/from16 v0, p0

    iget v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v5, v6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 146
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/16 v6, 0x40

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 147
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, p4

    move/from16 v2, p5

    move/from16 v3, p6

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 148
    if-eqz p2, :cond_83

    if-ltz p3, :cond_83

    move-object/from16 v0, p2

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_83

    move-object/from16 v0, p2

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p3

    invoke-direct {v0, v4, v1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->at(Ljava/util/List;IZ)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v4

    move-object v13, v4

    .line 149
    :goto_51
    if-nez v13, :cond_86

    .line 150
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 151
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    const v5, 0x3e99999a    # 0.3f

    mul-float v5, v5, p6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 152
    const-string v4, "\u0438\u043c\u043f\u0443\u043b\u0441\u0438"

    const-string v5, "impulses"

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const v5, 0x3dcccccd    # 0.1f

    mul-float v5, v5, p6

    add-float v5, v5, p5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, p4

    invoke-virtual {v0, v4, v1, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 185
    :goto_82
    return-void

    .line 148
    :cond_83
    const/4 v4, 0x0

    move-object v13, v4

    goto :goto_51

    .line 155
    :cond_86
    iget v4, v13, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->color(I)I

    move-result v12

    .line 156
    iget v4, v13, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    sub-int v14, p3, v4

    .line 157
    invoke-virtual {v13}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->ms()I

    move-result v15

    .line 158
    add-int/lit16 v4, v15, 0xdc

    if-gt v14, v4, :cond_18b

    const/4 v4, 0x1

    .line 159
    :goto_99
    if-nez v4, :cond_18e

    const/4 v4, 0x0

    move v11, v4

    .line 160
    :goto_9d
    const/high16 v4, 0x3e800000    # 0.25f

    const/high16 v5, 0x3f800000    # 1.0f

    iget v6, v13, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 161
    const/4 v5, 0x0

    cmpl-float v5, v11, v5

    if-lez v5, :cond_1a1

    .line 162
    const v5, 0x3f0ccccd    # 0.55f

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v4, v6

    add-float/2addr v4, v5

    mul-float v4, v4, p6

    const v5, 0x3f6b851f    # 0.92f

    const v6, 0x3da3d70a    # 0.08f

    mul-float/2addr v6, v11

    add-float/2addr v5, v6

    mul-float v16, v4, v5

    .line 163
    const/high16 v4, 0x43600000    # 224.0f

    mul-float/2addr v4, v11

    float-to-int v5, v4

    .line 164
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 165
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    move-object/from16 v17, v0

    new-instance v4, Landroid/graphics/RadialGradient;

    const/high16 v6, 0x3fa00000    # 1.25f

    mul-float v7, v16, v6

    const/4 v6, 0x3

    new-array v8, v6, [I

    const/4 v6, 0x0

    invoke-static {v12, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v9

    aput v9, v8, v6

    const/4 v6, 0x1

    div-int/lit8 v5, v5, 0x3

    .line 166
    invoke-static {v12, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v5

    aput v5, v8, v6

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v12, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v6

    aput v6, v8, v5

    const/4 v5, 0x3

    new-array v9, v5, [F

    fill-array-data v9, :array_21c

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v5, p4

    move/from16 v6, p5

    invoke-direct/range {v4 .. v10}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 165
    move-object/from16 v0, v17

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 167
    const/high16 v4, 0x3fa00000    # 1.25f

    mul-float v4, v4, v16

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, p4

    move/from16 v2, p5

    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 168
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 170
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 171
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    const v5, 0x400ccccd    # 2.2f

    move-object/from16 v0, p0

    iget v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v5, v6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 172
    const/4 v4, 0x5

    const/4 v5, 0x1

    iget v6, v13, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 173
    const/4 v4, 0x0

    :goto_14a
    if-ge v4, v5, :cond_1a1

    .line 174
    int-to-float v6, v14

    const/16 v7, 0x3c

    add-int/lit16 v8, v15, 0xdc

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v6, v7

    int-to-float v7, v4

    int-to-float v8, v5

    div-float/2addr v7, v8

    add-float/2addr v6, v7

    const/high16 v7, 0x3f800000    # 1.0f

    rem-float/2addr v6, v7

    .line 175
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    const/high16 v8, 0x43400000    # 192.0f

    mul-float/2addr v8, v11

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float/2addr v9, v6

    mul-float/2addr v8, v9

    float-to-int v8, v8

    invoke-static {v12, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 176
    const v7, 0x3ee66666    # 0.45f

    const v8, 0x3f19999a    # 0.6f

    mul-float/2addr v6, v8

    add-float/2addr v6, v7

    mul-float v6, v6, p6

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, p4

    move/from16 v2, p5

    invoke-virtual {v0, v1, v2, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 173
    add-int/lit8 v4, v4, 0x1

    goto :goto_14a

    .line 158
    :cond_18b
    const/4 v4, 0x0

    goto/16 :goto_99

    .line 159
    :cond_18e
    if-gt v14, v15, :cond_195

    const/high16 v4, 0x3f800000    # 1.0f

    move v11, v4

    goto/16 :goto_9d

    :cond_195
    const/high16 v4, 0x3f800000    # 1.0f

    sub-int v5, v14, v15

    int-to-float v5, v5

    const/high16 v6, 0x435c0000    # 220.0f

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    move v11, v4

    goto/16 :goto_9d

    .line 179
    :cond_1a1
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    const/4 v4, 0x0

    cmpl-float v4, v11, v4

    if-lez v4, :cond_211

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    :goto_1ac
    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 180
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    const v5, 0x3ecccccd    # 0.4f

    mul-float v5, v5, p6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 181
    iget v4, v13, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->hz(I)Ljava/lang/String;

    move-result-object v4

    const v5, 0x3dcccccd    # 0.1f

    mul-float v5, v5, p6

    add-float v5, v5, p5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, p4

    invoke-virtual {v0, v4, v1, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 182
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    const/high16 v5, 0x41200000    # 10.0f

    move-object/from16 v0, p0

    iget v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v5, v6

    const v6, 0x3e2e147b    # 0.17f

    mul-float v6, v6, p6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 183
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    const/4 v4, 0x0

    cmpl-float v4, v11, v4

    if-lez v4, :cond_214

    move v4, v12

    :goto_1f4
    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 184
    iget v4, v13, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->kindName(I)Ljava/lang/String;

    move-result-object v4

    const v5, 0x3ed70a3d    # 0.42f

    mul-float v5, v5, p6

    add-float v5, v5, p5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->text:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, p4

    invoke-virtual {v0, v4, v1, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_82

    .line 179
    :cond_211
    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    goto :goto_1ac

    .line 183
    :cond_214
    const/16 v4, 0x99

    invoke-static {v12, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v4

    goto :goto_1f4

    .line 166
    nop

    :array_21c
    .array-data 4
        0x0
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static hz(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 89
    const/16 v0, 0x3e8

    if-lt p0, v0, :cond_1a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit16 v1, p0, 0x3e8

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " kHz"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_19
    return-object v0

    :cond_1a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Hz"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_19
.end method

.method static kindName(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 74
    packed-switch p0, :pswitch_data_2a

    .line 84
    const-string v0, ""

    :goto_5
    return-object v0

    .line 76
    :pswitch_6
    const-string v0, "\u0431\u0430\u0441 \u00b7 \u0434\u044a\u043b\u0431\u043e\u043a\u043e"

    const-string v1, "bass \u00b7 deep"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 78
    :pswitch_f
    const-string v0, "\u0443\u0434\u0430\u0440"

    const-string v1, "punch"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 80
    :pswitch_18
    const-string v0, "\u0432\u0438\u0441\u043e\u043a\u0438 \u00b7 \u043b\u0435\u043a\u043e"

    const-string v1, "highs \u00b7 light"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 82
    :pswitch_21
    const-string v0, "\u043c\u0435\u043b\u043e\u0434\u0438\u044f"

    const-string v1, "melody"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 74
    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_6
        :pswitch_f
        :pswitch_18
        :pswitch_21
    .end packed-switch
.end method

.method static rank(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;)F
    .registers 3

    .prologue
    .line 140
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_a

    const/4 v0, 0x0

    :goto_6
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    add-float/2addr v0, v1

    return v0

    :cond_a
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_6
.end method


# virtual methods
.method public frame(IZI)V
    .registers 6

    .prologue
    .line 59
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->padMs:I

    .line 60
    if-eqz p2, :cond_15

    if-ltz p1, :cond_15

    const/4 v0, 0x1

    :goto_7
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->live:Z

    .line 61
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->frameAt:J

    .line 62
    iput p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->soundMs:I

    .line 63
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->invalidate()V

    .line 64
    return-void

    .line 60
    :cond_15
    const/4 v0, 0x0

    goto :goto_7
.end method

.method now()I
    .registers 9

    .prologue
    .line 67
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->padMs:I

    if-gez v0, :cond_6

    .line 68
    const/4 v0, -0x1

    .line 70
    :goto_5
    return v0

    :cond_6
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->live:Z

    if-eqz v0, :cond_1c

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->padMs:I

    const-wide/16 v2, 0x190

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->frameAt:J

    sub-long/2addr v4, v6

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v1, v2

    add-int/2addr v0, v1

    goto :goto_5

    :cond_1c
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->padMs:I

    goto :goto_5
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .prologue
    const/high16 v11, 0x41000000    # 8.0f

    const/high16 v10, 0x40000000    # 2.0f

    const/4 v1, 0x0

    .line 94
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->getWidth()I

    move-result v8

    .line 95
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->getHeight()I

    move-result v9

    .line 96
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 97
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 98
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 99
    const/high16 v0, 0x41600000    # 14.0f

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float v5, v0, v2

    .line 100
    int-to-float v3, v8

    int-to-float v4, v9

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    move v2, v1

    move v6, v5

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 101
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->result:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    .line 102
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->now()I

    move-result v3

    .line 103
    int-to-float v0, v9

    int-to-float v1, v8

    const v4, 0x3ea3d70a    # 0.32f

    mul-float/2addr v1, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 104
    div-float v4, v7, v10

    int-to-float v0, v9

    div-float v5, v0, v10

    const v0, 0x3ed70a3d    # 0.42f

    mul-float v6, v7, v0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->drawOrb(Landroid/graphics/Canvas;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;IFFF)V

    .line 105
    const/high16 v0, 0x40c00000    # 6.0f

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v0, v1

    add-float v4, v7, v0

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float v5, v11, v0

    int-to-float v0, v8

    const/high16 v1, 0x41200000    # 10.0f

    iget v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v1, v6

    sub-float v6, v0, v1

    int-to-float v0, v9

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->d:F

    mul-float/2addr v1, v11

    sub-float v7, v0, v1

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->drawLane(Landroid/graphics/Canvas;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;IFFFF)V

    .line 106
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->live:Z

    if-eqz v0, :cond_7b

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 107
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->postInvalidateOnAnimation()V

    .line 109
    :cond_7b
    return-void
.end method

.method public set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V
    .registers 4

    .prologue
    .line 50
    if-eqz p1, :cond_c

    .line 51
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$ByStart;

    invoke-direct {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$ByStart;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 53
    :cond_c
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->result:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    .line 54
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->invalidate()V

    .line 55
    return-void
.end method
