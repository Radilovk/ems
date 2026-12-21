.class final Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;
.super Landroid/view/View;
.source "DwArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Rhythm"
.end annotation


# static fields
.field static final PAST_S:F = 3.0f


# instance fields
.field private final chip:Landroid/graphics/RectF;

.field female:Z

.field private final fill:Landroid/graphics/Paint;

.field kind:I

.field left:D

.field private final line:Landroid/graphics/Paint;

.field final on:[Z

.field private final path:Landroid/graphics/Path;

.field running:Z

.field setAt:J

.field smooth:Z

.field t:D

.field private final th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

.field private final txt:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V
    .registers 6

    .prologue
    const/4 v2, 0x1

    .line 1164
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1150
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->chip:Landroid/graphics/RectF;

    .line 1152
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    .line 1153
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    .line 1154
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    .line 1155
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    .line 1156
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->kind:I

    .line 1157
    const/4 v0, 0x4

    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    .line 1158
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->smooth:Z

    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->female:Z

    .line 1160
    const-wide v0, 0x41cdcd6500000000L    # 1.0E9

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->left:D

    .line 1165
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    .line 1166
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1167
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1168
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1169
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1170
    return-void
.end method

.method private caption(D)Ljava/lang/String;
    .registers 16

    .prologue
    const/4 v2, 0x0

    const-wide v4, 0x3fb999999999999aL    # 0.1

    .line 1211
    invoke-direct {p0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->working(D)I

    move-result v6

    .line 1213
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    array-length v7, v3

    move v1, v2

    move v0, v2

    :goto_f
    if-ge v1, v7, :cond_1a

    aget-boolean v2, v3, v1

    if-eqz v2, :cond_17

    add-int/lit8 v0, v0, 0x1

    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 1214
    :cond_1a
    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->left:D

    const-wide/high16 v8, 0x404e000000000000L    # 60.0

    invoke-static {v2, v3, v8, v9}, Ljava/lang/Math;->min(DD)D

    move-result-wide v8

    move-wide v2, v4

    .line 1215
    :goto_23
    cmpg-double v1, v2, v8

    if-gez v1, :cond_be

    .line 1216
    add-double v10, p1, v2

    invoke-direct {p0, v10, v11}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->working(D)I

    move-result v1

    .line 1217
    if-eq v1, v6, :cond_bb

    .line 1218
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    .line 1219
    if-gez v1, :cond_5d

    if-ltz v6, :cond_5a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v1, v1, v6

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0441\u0442\u044f\u0433\u0430 \u00b7 \u043e\u0449\u0435 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0441"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1224
    :goto_59
    return-object v0

    .line 1219
    :cond_5a
    const-string v0, ""

    goto :goto_59

    .line 1220
    :cond_5d
    const/4 v3, 0x1

    if-eq v0, v3, :cond_62

    if-gez v6, :cond_87

    :cond_62
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-gez v6, :cond_84

    const-string v0, "\u043f\u043e\u0447\u0438\u0432\u043a\u0430 \u00b7 "

    :goto_6b
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u0441\u043b\u0435\u0434\u0432\u0430\u0449\u043e \u0441\u0442\u044f\u0433\u0430\u043d\u0435 \u0441\u043b\u0435\u0434 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0441"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_59

    :cond_84
    const-string v0, ""

    goto :goto_6b

    .line 1221
    :cond_87
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v3, v3, v6

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u00b7 \u0441\u043b\u0435\u0434\u0432\u0430 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v1, v3, v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0441\u043b\u0435\u0434 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0441"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_59

    .line 1215
    :cond_bb
    add-double/2addr v2, v4

    goto/16 :goto_23

    .line 1224
    :cond_be
    if-ltz v6, :cond_d8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v1, v1, v6

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0440\u0430\u0431\u043e\u0442\u0438"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_59

    :cond_d8
    const-string v0, "\u043f\u043e\u0447\u0438\u0432\u043a\u0430"

    goto/16 :goto_59
.end method

.method private f(ID)F
    .registers 12

    .prologue
    .line 1185
    const-wide/16 v0, 0x0

    cmpg-double v0, p2, v0

    if-gez v0, :cond_8

    const/4 v0, 0x0

    .line 1186
    :goto_7
    return v0

    :cond_8
    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->kind:I

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    iget-boolean v6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->smooth:Z

    move v2, p1

    move-wide v4, p2

    invoke-static/range {v1 .. v6}, Lcom/isaigu/gymapp/bodytech/DwModel;->zoneFactor(II[ZDZ)F

    move-result v0

    goto :goto_7
.end method

.method static num(D)Ljava/lang/String;
    .registers 6

    .prologue
    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    .line 1190
    mul-double v0, p0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-double v0, v0

    div-double/2addr v0, v2

    .line 1191
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    cmpl-double v2, v0, v2

    if-nez v2, :cond_18

    double-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    :goto_17
    return-object v0

    :cond_18
    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    const/16 v2, 0x2c

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    goto :goto_17
.end method

.method private working(D)I
    .registers 8

    .prologue
    .line 1196
    const/4 v2, -0x1

    .line 1197
    const v0, 0x3d4ccccd    # 0.05f

    .line 1198
    const/4 v3, 0x0

    :goto_5
    const/4 v1, 0x4

    if-ge v3, v1, :cond_1c

    .line 1199
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    aget-boolean v1, v1, v3

    if-nez v1, :cond_11

    .line 1198
    :cond_e
    :goto_e
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 1200
    :cond_11
    invoke-direct {p0, v3, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->f(ID)F

    move-result v1

    .line 1201
    cmpl-float v4, v1, v0

    if-lez v4, :cond_e

    move v0, v1

    move v2, v3

    .line 1203
    goto :goto_e

    .line 1206
    :cond_1c
    return v2
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 42

    .prologue
    .line 1229
    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->kind:I

    if-gez v4, :cond_7

    .line 1349
    :cond_6
    :goto_6
    return-void

    .line 1230
    :cond_7
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v0, v4, Landroid/util/DisplayMetrics;->density:F

    move/from16 v23, v0

    .line 1231
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->getWidth()I

    move-result v24

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->getHeight()I

    move-result v8

    .line 1232
    move-object/from16 v0, p0

    iget-wide v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->t:D

    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->running:Z

    if-eqz v4, :cond_59

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    move-object/from16 v0, p0

    iget-wide v10, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->setAt:J

    sub-long/2addr v4, v10

    long-to-double v4, v4

    const-wide v10, 0x408f400000000000L    # 1000.0

    div-double/2addr v4, v10

    :goto_35
    add-double v26, v6, v4

    .line 1233
    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->left:D

    move-object/from16 v0, p0

    iget-wide v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->t:D

    sub-double v6, v26, v6

    sub-double v10, v4, v6

    .line 1234
    const/16 v16, 0x0

    .line 1235
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    array-length v7, v6

    const/4 v4, 0x0

    move v5, v4

    :goto_4c
    if-ge v5, v7, :cond_5c

    aget-boolean v4, v6, v5

    if-eqz v4, :cond_5fe

    add-int/lit8 v4, v16, 0x1

    :goto_54
    add-int/lit8 v5, v5, 0x1

    move/from16 v16, v4

    goto :goto_4c

    .line 1232
    :cond_59
    const-wide/16 v4, 0x0

    goto :goto_35

    .line 1237
    :cond_5c
    if-lez v16, :cond_15a

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->kind:I

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->smooth:Z

    move/from16 v0, v16

    invoke-static {v4, v0, v5}, Lcom/isaigu/gymapp/bodytech/DwModel;->cycle(IIZ)D

    move-result-wide v4

    move-wide/from16 v18, v4

    .line 1238
    :goto_6e
    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    const-wide v6, 0x4046800000000000L    # 45.0

    const-wide v12, 0x3ff2666666666666L    # 1.15

    mul-double v12, v12, v18

    const-wide/high16 v14, 0x4008000000000000L    # 3.0

    add-double/2addr v12, v14

    invoke-static {v6, v7, v12, v13}, Ljava/lang/Math;->min(DD)D

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    double-to-float v0, v4

    move/from16 v25, v0

    .line 1240
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1241
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    const/high16 v5, 0x41500000    # 13.0f

    mul-float v5, v5, v23

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1242
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1243
    const-string v4, "\u0420\u0438\u0442\u044a\u043c \u0441\u0435\u0433\u0430"

    const/4 v5, 0x0

    const/high16 v6, 0x41600000    # 14.0f

    mul-float v6, v6, v23

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1244
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    const-string v5, "\u0420\u0438\u0442\u044a\u043c \u0441\u0435\u0433\u0430"

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    .line 1245
    move-object/from16 v0, p0

    move-wide/from16 v1, v26

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->caption(D)Ljava/lang/String;

    move-result-object v7

    .line 1246
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1247
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1248
    const/high16 v5, 0x41800000    # 16.0f

    mul-float v5, v5, v23

    add-float/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v5

    add-float/2addr v4, v5

    move/from16 v0, v24

    int-to-float v5, v0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_160

    const/4 v4, 0x1

    .line 1249
    :goto_f9
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    if-eqz v4, :cond_162

    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    :goto_101
    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1250
    if-eqz v4, :cond_165

    const/4 v5, 0x0

    move v6, v5

    :goto_108
    if-eqz v4, :cond_16a

    const/16 v5, 0x21

    :goto_10c
    int-to-float v5, v5

    mul-float v5, v5, v23

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v7, v6, v5, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1251
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v7, 0x1

    invoke-static {v6, v7}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1252
    if-eqz v16, :cond_6

    .line 1253
    if-eqz v4, :cond_16d

    const/16 v4, 0x2e

    :goto_12c
    int-to-float v4, v4

    mul-float v28, v4, v23

    const/4 v4, 0x0

    .line 1254
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    const/high16 v6, 0x41300000    # 11.0f

    mul-float v6, v6, v23

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1255
    const/4 v5, 0x0

    :goto_13c
    const/4 v6, 0x4

    if-ge v5, v6, :cond_170

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    aget-boolean v6, v6, v5

    if-eqz v6, :cond_157

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v7, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v7, v7, v5

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    :cond_157
    add-int/lit8 v5, v5, 0x1

    goto :goto_13c

    .line 1237
    :cond_15a
    const-wide/high16 v4, 0x4028000000000000L    # 12.0

    move-wide/from16 v18, v4

    goto/16 :goto_6e

    .line 1248
    :cond_160
    const/4 v4, 0x0

    goto :goto_f9

    .line 1249
    :cond_162
    sget-object v5, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    goto :goto_101

    .line 1250
    :cond_165
    move/from16 v0, v24

    int-to-float v5, v0

    move v6, v5

    goto :goto_108

    :cond_16a
    const/16 v5, 0xe

    goto :goto_10c

    .line 1253
    :cond_16d
    const/16 v4, 0x1c

    goto :goto_12c

    .line 1256
    :cond_170
    const/high16 v5, 0x41200000    # 10.0f

    mul-float v5, v5, v23

    add-float/2addr v5, v4

    move/from16 v0, v24

    int-to-float v7, v0

    .line 1258
    const/high16 v4, 0x42200000    # 40.0f

    mul-float v21, v4, v23

    .line 1259
    int-to-float v4, v8

    sub-float v4, v4, v28

    move/from16 v0, v16

    int-to-float v6, v0

    div-float/2addr v4, v6

    const/high16 v6, 0x428c0000    # 70.0f

    mul-float v6, v6, v23

    move/from16 v0, v16

    int-to-float v9, v0

    div-float v9, v21, v9

    add-float/2addr v6, v9

    cmpl-float v4, v4, v6

    if-lez v4, :cond_1f1

    const/4 v4, 0x1

    move/from16 v22, v4

    .line 1260
    :goto_194
    int-to-float v4, v8

    sub-float v6, v4, v28

    if-eqz v22, :cond_1f5

    move/from16 v4, v21

    :goto_19b
    sub-float v4, v6, v4

    move/from16 v0, v16

    int-to-float v6, v0

    div-float v6, v4, v6

    const/4 v4, 0x1

    move/from16 v0, v16

    if-ne v0, v4, :cond_1f7

    const/16 v4, 0xdc

    :goto_1a9
    int-to-float v4, v4

    mul-float v4, v4, v23

    invoke-static {v6, v4}, Ljava/lang/Math;->min(FF)F

    move-result v29

    .line 1261
    const/high16 v4, 0x41000000    # 8.0f

    mul-float v30, v4, v23

    .line 1262
    sub-float v4, v7, v5

    const/high16 v6, 0x40400000    # 3.0f

    div-float v6, v6, v25

    mul-float/2addr v4, v6

    add-float v31, v5, v4

    .line 1263
    move/from16 v0, v31

    float-to-double v8, v0

    sub-float v4, v7, v5

    float-to-double v12, v4

    move/from16 v0, v25

    float-to-double v14, v0

    div-double/2addr v10, v14

    mul-double/2addr v10, v12

    add-double/2addr v8, v10

    double-to-float v0, v8

    move/from16 v32, v0

    .line 1264
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->female:Z

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v4, v6}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneColor(ZF)I

    move-result v33

    .line 1265
    const/16 v17, 0x0

    .line 1266
    const/4 v4, 0x0

    move/from16 v20, v4

    :goto_1db
    const/4 v4, 0x4

    move/from16 v0, v20

    if-ge v0, v4, :cond_3a6

    .line 1267
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    aget-boolean v4, v4, v20

    if-nez v4, :cond_1fa

    move/from16 v4, v17

    .line 1266
    :goto_1ea
    add-int/lit8 v6, v20, 0x1

    move/from16 v20, v6

    move/from16 v17, v4

    goto :goto_1db

    .line 1259
    :cond_1f1
    const/4 v4, 0x0

    move/from16 v22, v4

    goto :goto_194

    .line 1260
    :cond_1f5
    const/4 v4, 0x0

    goto :goto_19b

    :cond_1f7
    const/16 v4, 0x78

    goto :goto_1a9

    .line 1268
    :cond_1fa
    move/from16 v0, v17

    int-to-float v4, v0

    mul-float v4, v4, v29

    add-float v4, v4, v28

    add-float v6, v4, v29

    const/high16 v8, 0x40000000    # 2.0f

    div-float v8, v30, v8

    sub-float/2addr v6, v8

    const/high16 v8, 0x40000000    # 2.0f

    div-float v8, v30, v8

    add-float/2addr v4, v8

    const/high16 v8, 0x40000000    # 2.0f

    mul-float v8, v8, v23

    add-float v10, v4, v8

    .line 1270
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    const/high16 v8, 0x3f800000    # 1.0f

    mul-float v8, v8, v23

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1271
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1272
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    move v8, v6

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1273
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1274
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1275
    sget-object v4, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v4, v4, v20

    const/4 v8, 0x0

    const/high16 v9, 0x40400000    # 3.0f

    mul-float v9, v9, v23

    sub-float v9, v6, v9

    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v8, v9, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1277
    const/16 v34, 0x8c

    .line 1278
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 1279
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1281
    const/4 v4, 0x0

    :goto_270
    move/from16 v0, v34

    if-gt v4, v0, :cond_2a4

    .line 1282
    sub-float v8, v7, v5

    int-to-float v9, v4

    mul-float/2addr v8, v9

    move/from16 v0, v34

    int-to-float v9, v0

    div-float/2addr v8, v9

    add-float/2addr v8, v5

    .line 1283
    const-wide/high16 v12, 0x4008000000000000L    # 3.0

    sub-double v12, v26, v12

    int-to-float v9, v4

    mul-float v9, v9, v25

    float-to-double v14, v9

    move/from16 v0, v34

    int-to-double v0, v0

    move-wide/from16 v36, v0

    div-double v14, v14, v36

    add-double/2addr v12, v14

    .line 1284
    move-object/from16 v0, p0

    move/from16 v1, v20

    invoke-direct {v0, v1, v12, v13}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->f(ID)F

    move-result v9

    .line 1285
    sub-float v11, v6, v10

    mul-float/2addr v9, v11

    sub-float v9, v6, v9

    .line 1286
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v11, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1281
    add-int/lit8 v4, v4, 0x1

    goto :goto_270

    .line 1288
    :cond_2a4
    move-object/from16 v0, p0

    move/from16 v1, v20

    move-wide/from16 v2, v26

    invoke-direct {v0, v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->f(ID)F

    move-result v35

    .line 1289
    sub-float v4, v6, v10

    mul-float v4, v4, v35

    sub-float v36, v6, v4

    .line 1290
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v4, v7, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1291
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 1292
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/LinearGradient;

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x70

    move/from16 v0, v33

    invoke-static {v0, v12}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v13

    const/16 v12, 0x8

    move/from16 v0, v33

    invoke-static {v0, v12}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v14

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v12, v6

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1293
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1294
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1296
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 1297
    const/4 v4, 0x0

    :goto_300
    move/from16 v0, v34

    if-gt v4, v0, :cond_33e

    .line 1298
    sub-float v8, v7, v5

    int-to-float v9, v4

    mul-float/2addr v8, v9

    move/from16 v0, v34

    int-to-float v9, v0

    div-float/2addr v8, v9

    add-float/2addr v8, v5

    .line 1299
    const-wide/high16 v12, 0x4008000000000000L    # 3.0

    sub-double v12, v26, v12

    int-to-float v9, v4

    mul-float v9, v9, v25

    float-to-double v14, v9

    move/from16 v0, v34

    int-to-double v0, v0

    move-wide/from16 v38, v0

    div-double v14, v14, v38

    add-double/2addr v12, v14

    .line 1300
    sub-float v9, v6, v10

    move-object/from16 v0, p0

    move/from16 v1, v20

    invoke-direct {v0, v1, v12, v13}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->f(ID)F

    move-result v11

    mul-float/2addr v9, v11

    sub-float v9, v6, v9

    .line 1301
    if-nez v4, :cond_336

    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v11, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1297
    :goto_333
    add-int/lit8 v4, v4, 0x1

    goto :goto_300

    .line 1302
    :cond_336
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v11, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_333

    .line 1304
    :cond_33e
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    const/high16 v6, 0x40000000    # 2.0f

    mul-float v6, v6, v23

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1305
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move/from16 v0, v33

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1306
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v6}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1308
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/16 v6, 0x55

    move/from16 v0, v33

    invoke-static {v0, v6}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1309
    const/high16 v4, 0x40e00000    # 7.0f

    mul-float v4, v4, v23

    const v6, 0x3f19999a    # 0.6f

    const v8, 0x3ecccccd    # 0.4f

    mul-float v8, v8, v35

    add-float/2addr v6, v8

    mul-float/2addr v4, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, v31

    move/from16 v2, v36

    invoke-virtual {v0, v1, v2, v4, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1310
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/4 v6, -0x1

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1311
    const/high16 v4, 0x40400000    # 3.0f

    mul-float v4, v4, v23

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, v31

    move/from16 v2, v36

    invoke-virtual {v0, v1, v2, v4, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1312
    add-int/lit8 v4, v17, 0x1

    goto/16 :goto_1ea

    .line 1315
    :cond_3a6
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/high16 v6, -0x1000000

    const/16 v8, 0x40

    invoke-static {v6, v8}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1316
    move/from16 v0, v16

    int-to-float v4, v0

    mul-float v4, v4, v29

    add-float v12, v28, v4

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    move v9, v5

    move/from16 v10, v28

    move/from16 v11, v31

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1317
    cmpg-float v4, v32, v7

    if-gez v4, :cond_3f3

    .line 1318
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/high16 v5, -0x1000000

    const/16 v6, 0x80

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1319
    invoke-static/range {v31 .. v32}, Ljava/lang/Math;->max(FF)F

    move-result v5

    move/from16 v0, v16

    int-to-float v4, v0

    mul-float v4, v4, v29

    add-float v8, v28, v4

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    move/from16 v6, v28

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1321
    :cond_3f3
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float v5, v5, v23

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1322
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/16 v6, 0x99

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1323
    const/high16 v4, 0x40800000    # 4.0f

    mul-float v4, v4, v23

    sub-float v6, v28, v4

    move/from16 v0, v16

    int-to-float v4, v0

    mul-float v4, v4, v29

    add-float v8, v28, v4

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    move/from16 v5, v31

    move/from16 v7, v31

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1324
    if-eqz v22, :cond_5e3

    .line 1325
    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->kind:I

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->smooth:Z

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/bodytech/DwModel;->env(IZ)[F

    move-result-object v4

    .line 1326
    const-wide/16 v6, 0x0

    invoke-static {v4}, Lcom/isaigu/gymapp/bodytech/DwModel;->on([F)F

    move-result v5

    float-to-double v8, v5

    sub-double v8, v18, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    .line 1327
    const/4 v5, 0x4

    new-array v8, v5, [Ljava/lang/String;

    const/4 v5, 0x0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u2191 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/4 v10, 0x0

    aget v10, v4, v10

    float-to-double v10, v10

    invoke-static {v10, v11}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->num(D)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u0441"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v5

    const/4 v5, 0x1

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0435 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/4 v10, 0x1

    aget v10, v4, v10

    float-to-double v10, v10

    invoke-static {v10, v11}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->num(D)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u0441"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v5

    const/4 v5, 0x2

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u2193 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/4 v10, 0x2

    aget v4, v4, v10

    float-to-double v10, v4

    invoke-static {v10, v11}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->num(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, " \u0441"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v8, v5

    const/4 v4, 0x3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u043f\u043e\u0447\u0438\u0432\u043a\u0430 "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1328
    invoke-static {v6, v7}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->num(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u0441"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v8, v4

    .line 1329
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    const/high16 v5, 0x41400000    # 12.0f

    mul-float v5, v5, v23

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1330
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1331
    const/4 v5, 0x0

    .line 1332
    array-length v6, v8

    const/4 v4, 0x0

    :goto_4ec
    if-ge v4, v6, :cond_506

    aget-object v7, v8, v4

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    invoke-virtual {v9, v7}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    const/high16 v9, 0x41a00000    # 20.0f

    mul-float v9, v9, v23

    add-float/2addr v7, v9

    const/high16 v9, 0x41000000    # 8.0f

    mul-float v9, v9, v23

    add-float/2addr v7, v9

    add-float/2addr v5, v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_4ec

    .line 1333
    :cond_506
    const/high16 v4, 0x3f800000    # 1.0f

    move/from16 v0, v24

    int-to-float v6, v0

    const/high16 v7, 0x41000000    # 8.0f

    mul-float v7, v7, v23

    add-float/2addr v6, v7

    div-float v5, v6, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 1334
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    const/high16 v5, 0x41400000    # 12.0f

    mul-float v5, v5, v23

    mul-float/2addr v5, v7

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1335
    const/4 v5, 0x0

    move/from16 v0, v16

    int-to-float v4, v0

    mul-float v4, v4, v29

    add-float v4, v4, v28

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v21, v6

    add-float/2addr v4, v6

    const/high16 v6, 0x40800000    # 4.0f

    mul-float v6, v6, v23

    add-float v9, v4, v6

    .line 1336
    const/4 v4, 0x0

    :goto_536
    array-length v6, v8

    if-ge v4, v6, :cond_5d5

    .line 1337
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    aget-object v10, v8, v4

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    const/high16 v10, 0x41a00000    # 20.0f

    mul-float v10, v10, v23

    mul-float/2addr v10, v7

    add-float/2addr v10, v6

    .line 1338
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->chip:Landroid/graphics/RectF;

    const/high16 v11, 0x41500000    # 13.0f

    mul-float v11, v11, v23

    sub-float v11, v9, v11

    add-float v12, v5, v10

    const/high16 v13, 0x41500000    # 13.0f

    mul-float v13, v13, v23

    add-float/2addr v13, v9

    invoke-virtual {v6, v5, v11, v12, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1339
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/4 v6, 0x3

    if-ne v4, v6, :cond_5c5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/16 v12, 0x10

    invoke-static {v6, v12}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    :goto_570
    invoke-virtual {v11, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1340
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->chip:Landroid/graphics/RectF;

    const/high16 v11, 0x41500000    # 13.0f

    mul-float v11, v11, v23

    const/high16 v12, 0x41500000    # 13.0f

    mul-float v12, v12, v23

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v6, v11, v12, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1341
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1342
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    const/4 v6, 0x3

    if-ne v4, v6, :cond_5ce

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    :goto_59e
    invoke-virtual {v11, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1343
    aget-object v6, v8, v4

    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->chip:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->centerX()F

    move-result v11

    const/high16 v12, 0x40800000    # 4.0f

    mul-float v12, v12, v23

    mul-float/2addr v12, v7

    add-float/2addr v12, v9

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v6, v11, v12, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1344
    const/high16 v6, 0x41000000    # 8.0f

    mul-float v6, v6, v23

    mul-float/2addr v6, v7

    add-float/2addr v6, v10

    add-float/2addr v5, v6

    .line 1336
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_536

    .line 1339
    :cond_5c5
    const/16 v6, 0x22

    move/from16 v0, v33

    invoke-static {v0, v6}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    goto :goto_570

    .line 1342
    :cond_5ce
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_59e

    .line 1346
    :cond_5d5
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v6, 0x1

    invoke-static {v5, v6}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1348
    :cond_5e3
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->running:Z

    if-eqz v4, :cond_6

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->isShown()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/isaigu/gymapp/bodytech/DwArt;->frameMs(Landroid/content/Context;)J

    move-result-wide v4

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->postInvalidateDelayed(J)V

    goto/16 :goto_6

    :cond_5fe
    move/from16 v4, v16

    goto/16 :goto_54
.end method

.method set(I[ZZDDZZ)V
    .registers 14

    .prologue
    const/4 v2, 0x0

    .line 1173
    iput p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->kind:I

    .line 1174
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    array-length v1, v1

    invoke-static {p2, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1175
    iput-boolean p3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->smooth:Z

    .line 1176
    iput-wide p4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->t:D

    .line 1177
    iput-wide p6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->left:D

    .line 1178
    iput-boolean p8, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->running:Z

    .line 1179
    iput-boolean p9, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->female:Z

    .line 1180
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->setAt:J

    .line 1181
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->invalidate()V

    .line 1182
    return-void
.end method
