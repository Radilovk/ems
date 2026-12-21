.class final Lcom/isaigu/gymapp/bodytech/DwArt$Ring;
.super Landroid/view/View;
.source "DwArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Ring"
.end annotation


# instance fields
.field private final arc:Landroid/graphics/Paint;

.field private final box:Landroid/graphics/RectF;

.field colors:[I

.field elapsed:D

.field private final head:Landroid/graphics/Paint;

.field live:F

.field liveColor:I

.field minutes:[I

.field private final th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V
    .registers 6

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 1096
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1085
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->arc:Landroid/graphics/Paint;

    .line 1086
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->head:Landroid/graphics/Paint;

    .line 1087
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->box:Landroid/graphics/RectF;

    .line 1088
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->minutes:[I

    .line 1089
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->colors:[I

    .line 1093
    const v0, -0xff5111

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->liveColor:I

    .line 1097
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    .line 1098
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->arc:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1099
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->arc:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1100
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->head:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1101
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 26

    .prologue
    .line 1105
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 1106
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->getWidth()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->getHeight()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v3, v3

    .line 1107
    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v2, v4

    const v4, 0x3d6147ae    # 0.055f

    mul-float/2addr v4, v3

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v14

    .line 1108
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float v15, v2, v4

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float v16, v2, v4

    .line 1109
    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v3, v2

    sub-float v17, v2, v14

    .line 1110
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->box:Landroid/graphics/RectF;

    sub-float v3, v15, v17

    sub-float v4, v16, v17

    add-float v5, v15, v17

    add-float v6, v16, v17

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1111
    const-wide/16 v4, 0x0

    .line 1112
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->minutes:[I

    array-length v6, v3

    const/4 v2, 0x0

    move-wide v12, v4

    :goto_52
    if-ge v2, v6, :cond_5f

    aget v4, v3, v2

    int-to-double v4, v4

    const-wide/high16 v8, 0x404e000000000000L    # 60.0

    mul-double/2addr v4, v8

    add-double/2addr v4, v12

    add-int/lit8 v2, v2, 0x1

    move-wide v12, v4

    goto :goto_52

    .line 1113
    :cond_5f
    const-wide/16 v2, 0x0

    cmpg-double v2, v12, v2

    if-gtz v2, :cond_66

    .line 1157
    :cond_65
    :goto_65
    return-void

    .line 1114
    :cond_66
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->minutes:[I

    array-length v2, v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_c8

    const v2, 0x400ccccd    # 2.2f

    move v8, v2

    .line 1115
    :goto_72
    const/high16 v4, -0x3d4c0000    # -90.0f

    .line 1116
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->elapsed:D

    invoke-static {v2, v3, v12, v13}, Ljava/lang/Math;->min(DD)D

    move-result-wide v18

    .line 1117
    const/high16 v2, -0x3d4c0000    # -90.0f

    div-double v6, v18, v12

    const-wide v10, 0x4076800000000000L    # 360.0

    mul-double/2addr v6, v10

    double-to-float v3, v6

    add-float v20, v2, v3

    .line 1118
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->arc:Landroid/graphics/Paint;

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1119
    const-wide/16 v6, 0x0

    .line 1120
    const/4 v2, 0x0

    move v9, v2

    move-wide v10, v6

    :goto_95
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->minutes:[I

    array-length v2, v2

    if-ge v9, v2, :cond_135

    .line 1121
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->minutes:[I

    aget v2, v2, v9

    int-to-double v2, v2

    const-wide/high16 v6, 0x404e000000000000L    # 60.0

    mul-double v22, v2, v6

    .line 1122
    div-double v2, v22, v12

    const-wide v6, 0x4076800000000000L    # 360.0

    mul-double/2addr v2, v6

    double-to-float v2, v2

    sub-float v5, v2, v8

    .line 1123
    const/4 v2, 0x0

    cmpg-float v2, v5, v2

    if-gtz v2, :cond_cb

    .line 1124
    add-double v6, v10, v22

    .line 1125
    div-double v2, v22, v12

    const-wide v10, 0x4076800000000000L    # 360.0

    mul-double/2addr v2, v10

    double-to-float v2, v2

    add-float/2addr v4, v2

    .line 1120
    :goto_c3
    add-int/lit8 v2, v9, 0x1

    move v9, v2

    move-wide v10, v6

    goto :goto_95

    .line 1114
    :cond_c8
    const/4 v2, 0x0

    move v8, v2

    goto :goto_72

    .line 1128
    :cond_cb
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->colors:[I

    aget v21, v2, v9

    .line 1129
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->arc:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v2, :cond_132

    const/16 v2, 0x38

    :goto_df
    move/from16 v0, v21

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1130
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->box:Landroid/graphics/RectF;

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->arc:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 1131
    const-wide/16 v2, 0x0

    sub-double v6, v18, v10

    move-wide/from16 v0, v22

    invoke-static {v0, v1, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v6

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    .line 1132
    const-wide/16 v2, 0x0

    cmpl-double v2, v6, v2

    if-lez v2, :cond_125

    .line 1133
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->arc:Landroid/graphics/Paint;

    move/from16 v0, v21

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1134
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->box:Landroid/graphics/RectF;

    div-double v6, v6, v22

    double-to-float v2, v6

    mul-float/2addr v5, v2

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->arc:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 1136
    :cond_125
    add-double v6, v10, v22

    .line 1137
    div-double v2, v22, v12

    const-wide v10, 0x4076800000000000L    # 360.0

    mul-double/2addr v2, v10

    double-to-float v2, v2

    add-float/2addr v4, v2

    goto :goto_c3

    .line 1129
    :cond_132
    const/16 v2, 0x40

    goto :goto_df

    .line 1140
    :cond_135
    move/from16 v0, v20

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    .line 1141
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float v2, v2, v17

    add-float v3, v15, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v2, v4

    mul-float v2, v2, v17

    add-float v4, v16, v2

    .line 1142
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->head:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/RadialGradient;

    const v5, 0x3fcccccd    # 1.6f

    mul-float/2addr v5, v14

    const/4 v6, 0x3

    new-array v6, v6, [I

    const/4 v7, 0x0

    const/4 v8, -0x1

    aput v8, v6, v7

    const/4 v7, 0x1

    move-object/from16 v0, p0

    iget v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->liveColor:I

    const/16 v10, 0x99

    invoke-static {v8, v10}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v8

    aput v8, v6, v7

    const/4 v7, 0x2

    move-object/from16 v0, p0

    iget v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->liveColor:I

    const/4 v10, 0x0

    .line 1143
    invoke-static {v8, v10}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v8

    aput v8, v6, v7

    const/4 v7, 0x3

    new-array v7, v7, [F

    fill-array-data v7, :array_22c

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 1142
    invoke-virtual {v9, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1144
    const v2, 0x3fcccccd    # 1.6f

    mul-float/2addr v2, v14

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->head:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1145
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->head:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1147
    const v2, 0x3fb33333    # 1.4f

    mul-float/2addr v2, v14

    sub-float v4, v17, v2

    .line 1148
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->arc:Landroid/graphics/Paint;

    const v3, 0x3eb33333    # 0.35f

    mul-float/2addr v3, v14

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1149
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->arc:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->liveColor:I

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v2, :cond_229

    const/16 v2, 0x24

    :goto_1be
    invoke-static {v5, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1150
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->arc:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, v16

    invoke-virtual {v0, v15, v1, v4, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1151
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->live:F

    const v3, 0x3c23d70a    # 0.01f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_65

    .line 1152
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->arc:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->liveColor:I

    const/high16 v5, 0x42b40000    # 90.0f

    const/high16 v6, 0x43200000    # 160.0f

    move-object/from16 v0, p0

    iget v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->live:F

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    float-to-int v5, v5

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1153
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->arc:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1154
    new-instance v3, Landroid/graphics/RectF;

    sub-float v2, v15, v4

    sub-float v5, v16, v4

    add-float v6, v15, v4

    add-float v4, v4, v16

    invoke-direct {v3, v2, v5, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v4, -0x3d4c0000    # -90.0f

    const/high16 v2, 0x43b40000    # 360.0f

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->live:F

    mul-float/2addr v5, v2

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->arc:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 1155
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->arc:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    goto/16 :goto_65

    .line 1149
    :cond_229
    const/16 v2, 0x2a

    goto :goto_1be

    .line 1143
    :array_22c
    .array-data 4
        0x0
        0x3ecccccd    # 0.4f
        0x3f800000    # 1.0f
    .end array-data
.end method
