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

.field pause:Z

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

    .line 1200
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1184
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->chip:Landroid/graphics/RectF;

    .line 1186
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    .line 1187
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    .line 1188
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    .line 1189
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    .line 1190
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->kind:I

    .line 1191
    const/4 v0, 0x5

    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    .line 1192
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->smooth:Z

    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->female:Z

    .line 1194
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->pause:Z

    .line 1196
    const-wide v0, 0x41cdcd6500000000L    # 1.0E9

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->left:D

    .line 1201
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    .line 1202
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1203
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1204
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1205
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1206
    return-void
.end method

.method private caption(D)Ljava/lang/String;
    .registers 14

    .prologue
    const-wide v2, 0x3fb999999999999aL    # 0.1

    .line 1260
    invoke-direct {p0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->working(D)I

    move-result v4

    .line 1261
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwModel;->turns([Z)I

    move-result v5

    .line 1262
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->left:D

    const-wide/high16 v6, 0x404e000000000000L    # 60.0

    invoke-static {v0, v1, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v6

    move-wide v0, v2

    .line 1263
    :goto_18
    cmpg-double v8, v0, v6

    if-gez v8, :cond_bc

    .line 1264
    add-double v8, p1, v0

    invoke-direct {p0, v8, v9}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->working(D)I

    move-result v8

    .line 1265
    if-eq v8, v4, :cond_b9

    .line 1266
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v1, v0

    .line 1267
    if-gez v8, :cond_52

    if-ltz v4, :cond_4f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4}, Lcom/isaigu/gymapp/bodytech/DwModel;->turnName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u0441\u0442\u044f\u0433\u0430 \u00b7 \u043e\u0449\u0435 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0441"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1273
    :goto_4e
    return-object v0

    .line 1267
    :cond_4f
    const-string v0, ""

    goto :goto_4e

    .line 1268
    :cond_52
    const/4 v0, 0x1

    if-eq v5, v0, :cond_57

    if-gez v4, :cond_85

    :cond_57
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-gez v4, :cond_82

    invoke-direct {p0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->twitching(D)Z

    move-result v0

    if-eqz v0, :cond_7f

    const-string v0, "\u043c\u0430\u0441\u0430\u0436 \u0432 \u043f\u0430\u0443\u0437\u0430\u0442\u0430 \u00b7 "

    :goto_66
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u0441\u043b\u0435\u0434\u0432\u0430\u0449\u043e \u0441\u0442\u044f\u0433\u0430\u043d\u0435 \u0441\u043b\u0435\u0434 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0441"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4e

    :cond_7f
    const-string v0, "\u043f\u043e\u0447\u0438\u0432\u043a\u0430 \u00b7 "

    goto :goto_66

    :cond_82
    const-string v0, ""

    goto :goto_66

    .line 1270
    :cond_85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4}, Lcom/isaigu/gymapp/bodytech/DwModel;->turnName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 \u0441\u043b\u0435\u0434\u0432\u0430 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v8}, Lcom/isaigu/gymapp/bodytech/DwModel;->turnName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u0441\u043b\u0435\u0434 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0441"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4e

    .line 1263
    :cond_b9
    add-double/2addr v0, v2

    goto/16 :goto_18

    .line 1273
    :cond_bc
    if-ltz v4, :cond_d7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4}, Lcom/isaigu/gymapp/bodytech/DwModel;->turnName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0440\u0430\u0431\u043e\u0442\u0438"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_4e

    :cond_d7
    invoke-direct {p0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->twitching(D)Z

    move-result v0

    if-eqz v0, :cond_e1

    const-string v0, "\u043c\u0430\u0441\u0430\u0436 \u0432 \u043f\u0430\u0443\u0437\u0430\u0442\u0430"

    goto/16 :goto_4e

    :cond_e1
    const-string v0, "\u043f\u043e\u0447\u0438\u0432\u043a\u0430"

    goto/16 :goto_4e
.end method

.method private f(ID)F
    .registers 12

    .prologue
    .line 1223
    const-wide/16 v0, 0x0

    cmpg-double v0, p2, v0

    if-gez v0, :cond_8

    const/4 v0, 0x0

    .line 1224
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

    .line 1239
    mul-double v0, p0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-double v0, v0

    div-double/2addr v0, v2

    .line 1240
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

.method private tw(ID)F
    .registers 12

    .prologue
    .line 1229
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->pause:Z

    if-eqz v0, :cond_a

    const-wide/16 v0, 0x0

    cmpg-double v0, p2, v0

    if-gez v0, :cond_c

    :cond_a
    const/4 v0, 0x0

    .line 1230
    :goto_b
    return v0

    :cond_c
    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->kind:I

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    iget-boolean v6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->smooth:Z

    move v2, p1

    move-wide v4, p2

    invoke-static/range {v1 .. v6}, Lcom/isaigu/gymapp/bodytech/DwModel;->pauseFactor(II[ZDZ)F

    move-result v0

    goto :goto_b
.end method

.method private twitching(D)Z
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 1234
    move v1, v0

    :goto_2
    const/4 v2, 0x5

    if-ge v1, v2, :cond_17

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_18

    invoke-direct {p0, v1, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->tw(ID)F

    move-result v2

    const v3, 0x3ca3d70a    # 0.02f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_18

    const/4 v0, 0x1

    .line 1235
    :cond_17
    return v0

    .line 1234
    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private working(D)I
    .registers 8

    .prologue
    .line 1245
    const/4 v2, -0x1

    .line 1246
    const v0, 0x3d4ccccd    # 0.05f

    .line 1247
    const/4 v3, 0x0

    :goto_5
    const/4 v1, 0x5

    if-ge v3, v1, :cond_1c

    .line 1248
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    aget-boolean v1, v1, v3

    if-nez v1, :cond_11

    .line 1247
    :cond_e
    :goto_e
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 1249
    :cond_11
    invoke-direct {p0, v3, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->f(ID)F

    move-result v1

    .line 1250
    cmpl-float v4, v1, v0

    if-lez v4, :cond_e

    move v0, v1

    move v2, v3

    .line 1252
    goto :goto_e

    .line 1255
    :cond_1c
    return v2
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 40

    .prologue
    .line 1278
    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->kind:I

    if-gez v4, :cond_7

    .line 1432
    :cond_6
    :goto_6
    return-void

    .line 1279
    :cond_7
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v0, v4, Landroid/util/DisplayMetrics;->density:F

    move/from16 v23, v0

    .line 1280
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->getWidth()I

    move-result v24

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->getHeight()I

    move-result v8

    .line 1281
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

    .line 1282
    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->left:D

    move-object/from16 v0, p0

    iget-wide v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->t:D

    sub-double v6, v26, v6

    sub-double v10, v4, v6

    .line 1283
    const/16 v16, 0x0

    .line 1284
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    array-length v7, v6

    const/4 v4, 0x0

    move v5, v4

    :goto_4c
    if-ge v5, v7, :cond_5c

    aget-boolean v4, v6, v5

    if-eqz v4, :cond_6ec

    add-int/lit8 v4, v16, 0x1

    :goto_54
    add-int/lit8 v5, v5, 0x1

    move/from16 v16, v4

    goto :goto_4c

    .line 1281
    :cond_59
    const-wide/16 v4, 0x0

    goto :goto_35

    .line 1286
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

    .line 1287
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

    .line 1289
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1290
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    const/high16 v5, 0x41500000    # 13.0f

    mul-float v5, v5, v23

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1291
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1292
    const-string v4, "\u0420\u0438\u0442\u044a\u043c \u0441\u0435\u0433\u0430"

    const/4 v5, 0x0

    const/high16 v6, 0x41600000    # 14.0f

    mul-float v6, v6, v23

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1293
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    const-string v5, "\u0420\u0438\u0442\u044a\u043c \u0441\u0435\u0433\u0430"

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    .line 1294
    move-object/from16 v0, p0

    move-wide/from16 v1, v26

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->caption(D)Ljava/lang/String;

    move-result-object v7

    .line 1295
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1296
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1297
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

    .line 1298
    :goto_f9
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    if-eqz v4, :cond_162

    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    :goto_101
    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1299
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

    .line 1300
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v7, 0x1

    invoke-static {v6, v7}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1301
    if-eqz v16, :cond_6

    .line 1302
    if-eqz v4, :cond_16d

    const/16 v4, 0x2e

    :goto_12c
    int-to-float v4, v4

    mul-float v28, v4, v23

    const/4 v4, 0x0

    .line 1303
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    const/high16 v6, 0x41300000    # 11.0f

    mul-float v6, v6, v23

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1304
    const/4 v5, 0x0

    :goto_13c
    const/4 v6, 0x5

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

    .line 1286
    :cond_15a
    const-wide/high16 v4, 0x4028000000000000L    # 12.0

    move-wide/from16 v18, v4

    goto/16 :goto_6e

    .line 1297
    :cond_160
    const/4 v4, 0x0

    goto :goto_f9

    .line 1298
    :cond_162
    sget-object v5, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    goto :goto_101

    .line 1299
    :cond_165
    move/from16 v0, v24

    int-to-float v5, v0

    move v6, v5

    goto :goto_108

    :cond_16a
    const/16 v5, 0xe

    goto :goto_10c

    .line 1302
    :cond_16d
    const/16 v4, 0x1c

    goto :goto_12c

    .line 1305
    :cond_170
    const/high16 v5, 0x41200000    # 10.0f

    mul-float v5, v5, v23

    add-float/2addr v5, v4

    move/from16 v0, v24

    int-to-float v7, v0

    .line 1307
    const/high16 v4, 0x42200000    # 40.0f

    mul-float v21, v4, v23

    .line 1308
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

    .line 1309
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

    .line 1310
    const/high16 v4, 0x41000000    # 8.0f

    mul-float v30, v4, v23

    .line 1311
    sub-float v4, v7, v5

    const/high16 v6, 0x40400000    # 3.0f

    div-float v6, v6, v25

    mul-float/2addr v4, v6

    add-float v31, v5, v4

    .line 1312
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

    .line 1313
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->female:Z

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v4, v6}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneColor(ZF)I

    move-result v33

    .line 1314
    const/16 v17, 0x0

    .line 1315
    const/4 v4, 0x0

    move/from16 v20, v4

    :goto_1db
    const/4 v4, 0x5

    move/from16 v0, v20

    if-ge v0, v4, :cond_46f

    .line 1316
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    aget-boolean v4, v4, v20

    if-nez v4, :cond_1fa

    move/from16 v4, v17

    .line 1315
    :goto_1ea
    add-int/lit8 v6, v20, 0x1

    move/from16 v20, v6

    move/from16 v17, v4

    goto :goto_1db

    .line 1308
    :cond_1f1
    const/4 v4, 0x0

    move/from16 v22, v4

    goto :goto_194

    .line 1309
    :cond_1f5
    const/4 v4, 0x0

    goto :goto_19b

    :cond_1f7
    const/16 v4, 0x78

    goto :goto_1a9

    .line 1317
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

    .line 1319
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    const/high16 v8, 0x3f800000    # 1.0f

    mul-float v8, v8, v23

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1320
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1321
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    move v8, v6

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1322
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1323
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1324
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

    .line 1326
    const/16 v34, 0x8c

    .line 1327
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 1328
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1330
    const/4 v4, 0x0

    :goto_270
    move/from16 v0, v34

    if-gt v4, v0, :cond_2a4

    .line 1331
    sub-float v8, v7, v5

    int-to-float v9, v4

    mul-float/2addr v8, v9

    move/from16 v0, v34

    int-to-float v9, v0

    div-float/2addr v8, v9

    add-float/2addr v8, v5

    .line 1332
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

    .line 1333
    move-object/from16 v0, p0

    move/from16 v1, v20

    invoke-direct {v0, v1, v12, v13}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->f(ID)F

    move-result v9

    .line 1334
    sub-float v11, v6, v10

    mul-float/2addr v9, v11

    sub-float v9, v6, v9

    .line 1335
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v11, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1330
    add-int/lit8 v4, v4, 0x1

    goto :goto_270

    .line 1337
    :cond_2a4
    move-object/from16 v0, p0

    move/from16 v1, v20

    move-wide/from16 v2, v26

    invoke-direct {v0, v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->f(ID)F

    move-result v35

    .line 1338
    sub-float v4, v6, v10

    mul-float v4, v4, v35

    sub-float v4, v6, v4

    .line 1339
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v4, v7, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1340
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 1343
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/4 v8, -0x1

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1344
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

    .line 1345
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1346
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1348
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 1349
    const/4 v4, 0x0

    :goto_308
    move/from16 v0, v34

    if-gt v4, v0, :cond_346

    .line 1350
    sub-float v8, v7, v5

    int-to-float v9, v4

    mul-float/2addr v8, v9

    move/from16 v0, v34

    int-to-float v9, v0

    div-float/2addr v8, v9

    add-float/2addr v8, v5

    .line 1351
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

    .line 1352
    sub-float v9, v6, v10

    move-object/from16 v0, p0

    move/from16 v1, v20

    invoke-direct {v0, v1, v12, v13}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->f(ID)F

    move-result v11

    mul-float/2addr v9, v11

    sub-float v9, v6, v9

    .line 1353
    if-nez v4, :cond_33e

    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v11, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1349
    :goto_33b
    add-int/lit8 v4, v4, 0x1

    goto :goto_308

    .line 1354
    :cond_33e
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v11, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_33b

    .line 1357
    :cond_346
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    const/high16 v8, 0x40e00000    # 7.0f

    mul-float v8, v8, v23

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1358
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    const/16 v8, 0x30

    move/from16 v0, v33

    invoke-static {v0, v8}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1359
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1360
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    const/high16 v8, 0x40000000    # 2.0f

    mul-float v8, v8, v23

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1361
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move/from16 v0, v33

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1362
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1364
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->pause:Z

    if-eqz v4, :cond_419

    .line 1365
    const/high16 v4, 0x41100000    # 9.0f

    mul-float v12, v4, v23

    .line 1366
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 1367
    const/4 v4, 0x0

    .line 1368
    const/4 v8, 0x0

    move v9, v5

    move v11, v8

    .line 1369
    :goto_3a3
    cmpg-float v8, v9, v7

    if-gtz v8, :cond_3f2

    .line 1370
    const-wide/high16 v14, 0x4008000000000000L    # 3.0

    sub-double v14, v26, v14

    sub-float v8, v9, v5

    mul-float v8, v8, v25

    sub-float v13, v7, v5

    div-float/2addr v8, v13

    float-to-double v0, v8

    move-wide/from16 v36, v0

    add-double v14, v14, v36

    .line 1371
    move-object/from16 v0, p0

    move/from16 v1, v20

    invoke-direct {v0, v1, v14, v15}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->tw(ID)F

    move-result v8

    .line 1372
    const v13, 0x3c23d70a    # 0.01f

    cmpg-float v13, v8, v13

    if-gtz v13, :cond_3d0

    .line 1373
    const/4 v4, 0x0

    .line 1369
    :goto_3c7
    const/high16 v8, 0x40000000    # 2.0f

    div-float v8, v12, v8

    add-float/2addr v8, v9

    add-int/lit8 v11, v11, 0x1

    move v9, v8

    goto :goto_3a3

    .line 1376
    :cond_3d0
    sub-float v13, v6, v10

    mul-float/2addr v13, v8

    and-int/lit8 v8, v11, 0x1

    if-nez v8, :cond_3ee

    const/high16 v8, 0x3f800000    # 1.0f

    :goto_3d9
    mul-float/2addr v8, v13

    sub-float v8, v6, v8

    .line 1377
    if-nez v4, :cond_3e6

    .line 1378
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v4, v9, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1379
    const/4 v4, 0x1

    .line 1381
    :cond_3e6
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v13, v9, v8}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_3c7

    .line 1376
    :cond_3ee
    const v8, 0x3eb33333    # 0.35f

    goto :goto_3d9

    .line 1383
    :cond_3f2
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    const/high16 v8, 0x3fc00000    # 1.5f

    mul-float v8, v8, v23

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1384
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    const/16 v8, 0xa0

    move/from16 v0, v33

    invoke-static {v0, v8}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1385
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1387
    :cond_419
    move-object/from16 v0, p0

    move/from16 v1, v20

    move-wide/from16 v2, v26

    invoke-direct {v0, v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->tw(ID)F

    move-result v4

    move/from16 v0, v35

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 1388
    sub-float v8, v6, v10

    mul-float/2addr v8, v4

    sub-float/2addr v6, v8

    .line 1390
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/16 v9, 0x55

    move/from16 v0, v33

    invoke-static {v0, v9}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 1391
    const/high16 v8, 0x40e00000    # 7.0f

    mul-float v8, v8, v23

    const v9, 0x3f19999a    # 0.6f

    const v10, 0x3ecccccd    # 0.4f

    mul-float/2addr v4, v10

    add-float/2addr v4, v9

    mul-float/2addr v4, v8

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, v31

    invoke-virtual {v0, v1, v6, v4, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1392
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/4 v8, -0x1

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1393
    const/high16 v4, 0x40400000    # 3.0f

    mul-float v4, v4, v23

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, v31

    invoke-virtual {v0, v1, v6, v4, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1394
    add-int/lit8 v4, v17, 0x1

    goto/16 :goto_1ea

    .line 1397
    :cond_46f
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/high16 v6, -0x1000000

    const/16 v8, 0x40

    invoke-static {v6, v8}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1398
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

    .line 1399
    cmpg-float v4, v32, v7

    if-gez v4, :cond_4bc

    .line 1400
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/high16 v5, -0x1000000

    const/16 v6, 0x80

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1401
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

    .line 1403
    :cond_4bc
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float v5, v5, v23

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1404
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/16 v6, 0x99

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1405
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

    .line 1406
    if-eqz v22, :cond_6d1

    .line 1407
    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->kind:I

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->smooth:Z

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/bodytech/DwModel;->env(IZ)[F

    move-result-object v5

    .line 1408
    const-wide/16 v6, 0x0

    invoke-static {v5}, Lcom/isaigu/gymapp/bodytech/DwModel;->on([F)F

    move-result v4

    float-to-double v8, v4

    sub-double v8, v18, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    .line 1409
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->pause:Z

    if-eqz v4, :cond_5ee

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->kind:I

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    move-object/from16 v0, p0

    iget-boolean v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->smooth:Z

    invoke-static {v4, v8, v9}, Lcom/isaigu/gymapp/bodytech/DwModel;->pauseSeconds(I[ZZ)D

    move-result-wide v8

    const-wide/16 v10, 0x0

    cmpl-double v4, v8, v10

    if-lez v4, :cond_5ee

    const/4 v4, 0x1

    .line 1410
    :goto_52c
    const/4 v8, 0x4

    new-array v8, v8, [Ljava/lang/String;

    const/4 v9, 0x0

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u2191 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/4 v11, 0x0

    aget v11, v5, v11

    float-to-double v12, v11

    invoke-static {v12, v13}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->num(D)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " \u0441"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v9

    const/4 v9, 0x1

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0435 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/4 v11, 0x1

    aget v11, v5, v11

    float-to-double v12, v11

    invoke-static {v12, v13}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->num(D)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " \u0441"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v9

    const/4 v9, 0x2

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u2193 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/4 v11, 0x2

    aget v5, v5, v11

    float-to-double v12, v5

    invoke-static {v12, v13}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->num(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, " \u0441"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v8, v9

    const/4 v5, 0x3

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 1411
    if-eqz v4, :cond_5f1

    const-string v4, "\u043f\u043e\u0447\u0438\u0432\u043a\u0430 \u0441 \u043c\u0430\u0441\u0430\u0436 "

    :goto_5a5
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->num(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " \u0441"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v8, v5

    .line 1412
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    const/high16 v5, 0x41400000    # 12.0f

    mul-float v5, v5, v23

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1413
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1414
    const/4 v5, 0x0

    .line 1415
    array-length v6, v8

    const/4 v4, 0x0

    :goto_5d4
    if-ge v4, v6, :cond_5f4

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

    goto :goto_5d4

    .line 1409
    :cond_5ee
    const/4 v4, 0x0

    goto/16 :goto_52c

    .line 1411
    :cond_5f1
    const-string v4, "\u043f\u043e\u0447\u0438\u0432\u043a\u0430 "

    goto :goto_5a5

    .line 1416
    :cond_5f4
    const/high16 v4, 0x3f800000    # 1.0f

    move/from16 v0, v24

    int-to-float v6, v0

    const/high16 v7, 0x41000000    # 8.0f

    mul-float v7, v7, v23

    add-float/2addr v6, v7

    div-float v5, v6, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 1417
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    const/high16 v5, 0x41400000    # 12.0f

    mul-float v5, v5, v23

    mul-float/2addr v5, v7

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1418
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

    .line 1419
    const/4 v4, 0x0

    :goto_624
    array-length v6, v8

    if-ge v4, v6, :cond_6c3

    .line 1420
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    aget-object v10, v8, v4

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    const/high16 v10, 0x41a00000    # 20.0f

    mul-float v10, v10, v23

    mul-float/2addr v10, v7

    add-float/2addr v10, v6

    .line 1421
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

    .line 1422
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/4 v6, 0x3

    if-ne v4, v6, :cond_6b3

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/16 v12, 0x10

    invoke-static {v6, v12}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    :goto_65e
    invoke-virtual {v11, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1423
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

    .line 1424
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1425
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    const/4 v6, 0x3

    if-ne v4, v6, :cond_6bc

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    :goto_68c
    invoke-virtual {v11, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1426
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

    .line 1427
    const/high16 v6, 0x41000000    # 8.0f

    mul-float v6, v6, v23

    mul-float/2addr v6, v7

    add-float/2addr v6, v10

    add-float/2addr v5, v6

    .line 1419
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_624

    .line 1422
    :cond_6b3
    const/16 v6, 0x22

    move/from16 v0, v33

    invoke-static {v0, v6}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    goto :goto_65e

    .line 1425
    :cond_6bc
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_68c

    .line 1429
    :cond_6c3
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v6, 0x1

    invoke-static {v5, v6}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1431
    :cond_6d1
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

    :cond_6ec
    move/from16 v4, v16

    goto/16 :goto_54
.end method

.method set(I[ZZDDZZZ)V
    .registers 15

    .prologue
    const/4 v2, 0x0

    .line 1210
    iput-boolean p10, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->pause:Z

    .line 1211
    iput p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->kind:I

    .line 1212
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    array-length v1, v1

    invoke-static {p2, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1213
    iput-boolean p3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->smooth:Z

    .line 1214
    iput-wide p4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->t:D

    .line 1215
    iput-wide p6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->left:D

    .line 1216
    iput-boolean p8, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->running:Z

    .line 1217
    iput-boolean p9, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->female:Z

    .line 1218
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->setAt:J

    .line 1219
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->invalidate()V

    .line 1220
    return-void
.end method
