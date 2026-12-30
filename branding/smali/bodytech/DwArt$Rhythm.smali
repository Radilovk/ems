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

.field static final RIPPLE:I = -0x836301

.field static final STOPS:I = 0x48

.field static final WORK:I = -0xff5111


# instance fields
.field private final chip:Landroid/graphics/RectF;

.field female:Z

.field private final fill:Landroid/graphics/Paint;

.field headTaken:Z

.field kind:I

.field left:D

.field private final line:Landroid/graphics/Paint;

.field final on:[Z

.field private final path:Landroid/graphics/Path;

.field pause:Z

.field private rippleS:D

.field running:Z

.field setAt:J

.field share:F

.field smooth:Z

.field t:D

.field private final th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

.field private final txt:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V
    .registers 6

    .prologue
    const/4 v2, 0x1

    .line 1221
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1201
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->chip:Landroid/graphics/RectF;

    .line 1203
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    .line 1204
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    .line 1205
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    .line 1206
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    .line 1207
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->kind:I

    .line 1208
    const/4 v0, 0x5

    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    .line 1209
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->smooth:Z

    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->female:Z

    .line 1211
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->pause:Z

    .line 1213
    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->share:F

    .line 1217
    const-wide v0, 0x41cdcd6500000000L    # 1.0E9

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->left:D

    .line 1256
    const-wide v0, 0x3fb999999999999aL    # 0.1

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->rippleS:D

    .line 1222
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    .line 1223
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1224
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1225
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1226
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1227
    return-void
.end method

.method private caption(D)Ljava/lang/String;
    .registers 14

    .prologue
    const-wide v2, 0x3fb999999999999aL    # 0.1

    .line 1344
    invoke-direct {p0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->working(D)I

    move-result v4

    .line 1345
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwModel;->turns([Z)I

    move-result v5

    .line 1346
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->left:D

    const-wide/high16 v6, 0x404e000000000000L    # 60.0

    invoke-static {v0, v1, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v6

    move-wide v0, v2

    .line 1347
    :goto_18
    cmpg-double v8, v0, v6

    if-gez v8, :cond_bc

    .line 1348
    add-double v8, p1, v0

    invoke-direct {p0, v8, v9}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->working(D)I

    move-result v8

    .line 1349
    if-eq v8, v4, :cond_b9

    .line 1350
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v1, v0

    .line 1351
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

    .line 1357
    :goto_4e
    return-object v0

    .line 1351
    :cond_4f
    const-string v0, ""

    goto :goto_4e

    .line 1352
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

    const-string v0, "\u0432\u0442\u043e\u0440\u0438 \u0438\u043c\u043f\u0443\u043b\u0441 \u00b7 "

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

    .line 1354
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

    .line 1347
    :cond_b9
    add-double/2addr v0, v2

    goto/16 :goto_18

    .line 1357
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

    const-string v0, "\u0432\u0442\u043e\u0440\u0438 \u0438\u043c\u043f\u0443\u043b\u0441"

    goto/16 :goto_4e

    :cond_e1
    const-string v0, "\u043f\u043e\u0447\u0438\u0432\u043a\u0430"

    goto/16 :goto_4e
.end method

.method private f(ID)F
    .registers 12

    .prologue
    .line 1245
    const-wide/16 v0, 0x0

    cmpg-double v0, p2, v0

    if-gez v0, :cond_8

    const/4 v0, 0x0

    .line 1246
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

.method private g(ID)F
    .registers 12

    .prologue
    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    .line 1263
    invoke-direct {p0, p1, p2, p3}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->f(ID)F

    move-result v0

    invoke-direct {p0, p1, p2, p3}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->tw(ID)F

    move-result v1

    .line 1264
    const/4 v2, 0x0

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_10

    .line 1267
    :goto_f
    return v0

    .line 1265
    :cond_10
    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v2, p2

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->rippleS:D

    div-double/2addr v2, v4

    .line 1267
    const v4, 0x3ea3d70a    # 0.32f

    const v5, 0x3e6147ae    # 0.22f

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    mul-double/2addr v2, v6

    sub-double v2, v6, v2

    double-to-float v2, v2

    mul-float/2addr v2, v5

    add-float/2addr v2, v4

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_f
.end method

.method private laneColours(IDFI)[I
    .registers 16

    .prologue
    .line 1277
    const/16 v4, 0x120

    .line 1278
    const/16 v0, 0x121

    new-array v5, v0, [F

    .line 1279
    const/4 v0, 0x0

    move v1, v0

    :goto_8
    if-gt v1, v4, :cond_3e

    .line 1280
    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    sub-double v2, p2, v2

    int-to-float v0, v1

    mul-float/2addr v0, p4

    float-to-double v6, v0

    int-to-double v8, v4

    div-double/2addr v6, v8

    add-double/2addr v2, v6

    .line 1281
    invoke-direct {p0, p1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->tw(ID)F

    move-result v0

    invoke-direct {p0, p1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->f(ID)F

    move-result v2

    .line 1282
    const v3, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v3

    if-lez v0, :cond_32

    const v0, 0x3d4ccccd    # 0.05f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_32

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_2c
    aput v0, v5, v1

    .line 1279
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_8

    .line 1282
    :cond_32
    const v0, 0x3c23d70a    # 0.01f

    cmpl-float v0, v2, v0

    if-lez v0, :cond_3b

    const/4 v0, 0x0

    goto :goto_2c

    :cond_3b
    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_2c

    .line 1285
    :cond_3e
    const/4 v0, 0x0

    .line 1286
    const/4 v1, 0x0

    :goto_40
    if-gt v1, v4, :cond_54

    aget v2, v5, v1

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_4e

    aget v0, v5, v1

    :goto_4b
    add-int/lit8 v1, v1, 0x1

    goto :goto_40

    :cond_4e
    const/high16 v2, -0x40000000    # -2.0f

    sub-float/2addr v2, v0

    aput v2, v5, v1

    goto :goto_4b

    .line 1287
    :cond_54
    const/4 v1, 0x0

    move v2, v4

    .line 1288
    :goto_56
    if-ltz v2, :cond_77

    .line 1289
    aget v0, v5, v2

    const/4 v3, 0x0

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_65

    aget v1, v5, v2

    .line 1288
    :goto_61
    add-int/lit8 v0, v2, -0x1

    move v2, v0

    goto :goto_56

    .line 1291
    :cond_65
    const/high16 v0, -0x40000000    # -2.0f

    aget v3, v5, v2

    sub-float/2addr v0, v3

    .line 1292
    cmpl-float v3, v0, v1

    if-nez v3, :cond_72

    move v0, v1

    :goto_6f
    aput v0, v5, v2

    goto :goto_61

    :cond_72
    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    mul-float/2addr v0, v3

    goto :goto_6f

    .line 1295
    :cond_77
    const/4 v0, 0x1

    int-to-float v1, v4

    const v2, 0x3ecccccd    # 0.4f

    mul-float/2addr v1, v2

    div-float/2addr v1, p4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 1296
    const/16 v0, 0x48

    new-array v7, v0, [I

    .line 1297
    const/4 v0, 0x0

    move v3, v0

    :goto_8c
    const/16 v0, 0x48

    if-ge v3, v0, :cond_c4

    .line 1298
    mul-int v0, v3, v4

    div-int/lit8 v8, v0, 0x47

    .line 1299
    const/4 v2, 0x0

    .line 1300
    const/4 v1, 0x0

    .line 1301
    const/4 v0, 0x0

    sub-int v9, v8, v6

    invoke-static {v0, v9}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_9d
    add-int v9, v8, v6

    invoke-static {v4, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    if-gt v0, v9, :cond_ad

    .line 1302
    aget v9, v5, v0

    add-float/2addr v2, v9

    .line 1303
    add-int/lit8 v1, v1, 0x1

    .line 1301
    add-int/lit8 v0, v0, 0x1

    goto :goto_9d

    .line 1305
    :cond_ad
    const v0, -0xff5111

    const v8, -0x836301

    int-to-float v1, v1

    div-float v1, v2, v1

    invoke-static {v0, v8, v1}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v0

    invoke-static {v0, p5}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v0

    aput v0, v7, v3

    .line 1297
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_8c

    .line 1307
    :cond_c4
    return-object v7
.end method

.method static num(D)Ljava/lang/String;
    .registers 6

    .prologue
    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    .line 1323
    mul-double v0, p0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-double v0, v0

    div-double/2addr v0, v2

    .line 1324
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
    .line 1251
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->pause:Z

    if-eqz v0, :cond_a

    const-wide/16 v0, 0x0

    cmpg-double v0, p2, v0

    if-gez v0, :cond_c

    :cond_a
    const/4 v0, 0x0

    .line 1252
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

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->share:F

    mul-float/2addr v0, v1

    goto :goto_b
.end method

.method private twitching(D)Z
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 1318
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

    .line 1319
    :cond_17
    return v0

    .line 1318
    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private working(D)I
    .registers 8

    .prologue
    .line 1329
    const/4 v2, -0x1

    .line 1330
    const v0, 0x3d4ccccd    # 0.05f

    .line 1331
    const/4 v3, 0x0

    :goto_5
    const/4 v1, 0x5

    if-ge v3, v1, :cond_1c

    .line 1332
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    aget-boolean v1, v1, v3

    if-nez v1, :cond_11

    .line 1331
    :cond_e
    :goto_e
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 1333
    :cond_11
    invoke-direct {p0, v3, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->f(ID)F

    move-result v1

    .line 1334
    cmpl-float v4, v1, v0

    if-lez v4, :cond_e

    move v0, v1

    move v2, v3

    .line 1336
    goto :goto_e

    .line 1339
    :cond_1c
    return v2
.end method


# virtual methods
.method captionNow()Ljava/lang/String;
    .registers 7

    .prologue
    .line 1312
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->kind:I

    if-gez v0, :cond_7

    const-string v0, ""

    .line 1314
    :goto_6
    return-object v0

    .line 1313
    :cond_7
    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->t:D

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->running:Z

    if-eqz v0, :cond_21

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->setAt:J

    sub-long/2addr v0, v4

    long-to-double v0, v0

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v4

    :goto_1b
    add-double/2addr v0, v2

    .line 1314
    invoke-direct {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->caption(D)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 1313
    :cond_21
    const-wide/16 v0, 0x0

    goto :goto_1b
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 39

    .prologue
    .line 1362
    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->kind:I

    if-gez v4, :cond_7

    .line 1488
    :cond_6
    :goto_6
    return-void

    .line 1363
    :cond_7
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v0, v4, Landroid/util/DisplayMetrics;->density:F

    move/from16 v27, v0

    .line 1364
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->getWidth()I

    move-result v6

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->getHeight()I

    move-result v8

    .line 1365
    move-object/from16 v0, p0

    iget-wide v10, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->t:D

    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->running:Z

    if-eqz v4, :cond_58

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->setAt:J

    sub-long/2addr v4, v12

    long-to-double v4, v4

    const-wide v12, 0x408f400000000000L    # 1000.0

    div-double/2addr v4, v12

    :goto_35
    add-double/2addr v10, v4

    .line 1366
    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->left:D

    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->t:D

    sub-double v12, v10, v12

    sub-double v14, v4, v12

    .line 1367
    const/16 v24, 0x0

    .line 1368
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    array-length v9, v7

    const/4 v4, 0x0

    move v5, v4

    :goto_4b
    if-ge v5, v9, :cond_5b

    aget-boolean v4, v7, v5

    if-eqz v4, :cond_42f

    add-int/lit8 v4, v24, 0x1

    :goto_53
    add-int/lit8 v5, v5, 0x1

    move/from16 v24, v4

    goto :goto_4b

    .line 1365
    :cond_58
    const-wide/16 v4, 0x0

    goto :goto_35

    .line 1370
    :cond_5b
    if-lez v24, :cond_c7

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->kind:I

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->smooth:Z

    move/from16 v0, v24

    invoke-static {v4, v0, v5}, Lcom/isaigu/gymapp/bodytech/DwModel;->cycle(IIZ)D

    move-result-wide v4

    .line 1371
    :goto_6b
    const-wide/high16 v12, 0x4024000000000000L    # 10.0

    const-wide v16, 0x4046800000000000L    # 45.0

    const-wide v18, 0x3ff2666666666666L    # 1.15

    mul-double v4, v4, v18

    const-wide/high16 v18, 0x4008000000000000L    # 3.0

    add-double v4, v4, v18

    move-wide/from16 v0, v16

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    invoke-static {v12, v13, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    double-to-float v12, v4

    .line 1373
    if-eqz v24, :cond_6

    .line 1374
    const/high16 v4, 0x40800000    # 4.0f

    mul-float v28, v4, v27

    const/4 v4, 0x0

    .line 1375
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v9, 0x1

    invoke-static {v7, v9}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1376
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    const/high16 v7, 0x41300000    # 11.0f

    mul-float v7, v7, v27

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1377
    const/4 v5, 0x0

    :goto_a9
    const/4 v7, 0x5

    if-ge v5, v7, :cond_ca

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    aget-boolean v7, v7, v5

    if-eqz v7, :cond_c4

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v9, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v9, v9, v5

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(FF)F

    move-result v4

    :cond_c4
    add-int/lit8 v5, v5, 0x1

    goto :goto_a9

    .line 1370
    :cond_c7
    const-wide/high16 v4, 0x4028000000000000L    # 12.0

    goto :goto_6b

    .line 1378
    :cond_ca
    const/high16 v5, 0x41200000    # 10.0f

    mul-float v5, v5, v27

    add-float/2addr v5, v4

    int-to-float v7, v6

    .line 1379
    const/4 v4, 0x0

    .line 1381
    int-to-float v4, v8

    sub-float v6, v4, v28

    const/4 v4, 0x0

    sub-float v4, v6, v4

    move/from16 v0, v24

    int-to-float v6, v0

    div-float v6, v4, v6

    const/4 v4, 0x1

    move/from16 v0, v24

    if-ne v0, v4, :cond_14b

    const/16 v4, 0xdc

    :goto_e3
    int-to-float v4, v4

    mul-float v4, v4, v27

    invoke-static {v6, v4}, Ljava/lang/Math;->min(FF)F

    move-result v29

    .line 1382
    const/high16 v4, 0x41000000    # 8.0f

    mul-float v30, v4, v27

    .line 1383
    sub-float v4, v7, v5

    const/high16 v6, 0x40400000    # 3.0f

    div-float/2addr v6, v12

    mul-float/2addr v4, v6

    add-float v31, v5, v4

    .line 1384
    move/from16 v0, v31

    float-to-double v8, v0

    sub-float v4, v7, v5

    float-to-double v0, v4

    move-wide/from16 v16, v0

    float-to-double v0, v12

    move-wide/from16 v18, v0

    div-double v14, v14, v18

    mul-double v14, v14, v16

    add-double/2addr v8, v14

    double-to-float v0, v8

    move/from16 v32, v0

    .line 1385
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->female:Z

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v4, v6}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneColor(ZF)I

    .line 1386
    const/16 v25, 0x0

    .line 1387
    const/high16 v4, 0x40c00000    # 6.0f

    mul-float v4, v4, v27

    mul-float/2addr v4, v12

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v8, v7, v5

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    div-float/2addr v4, v6

    float-to-double v8, v4

    move-object/from16 v0, p0

    iput-wide v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->rippleS:D

    .line 1388
    const/16 v4, 0x8c

    sub-float v6, v7, v5

    div-float v6, v6, v27

    float-to-int v6, v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v33

    .line 1389
    const/4 v4, 0x0

    move/from16 v26, v4

    :goto_135
    const/4 v4, 0x5

    move/from16 v0, v26

    if-ge v0, v4, :cond_38f

    .line 1390
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    aget-boolean v4, v4, v26

    if-nez v4, :cond_14e

    move/from16 v4, v25

    .line 1389
    :goto_144
    add-int/lit8 v6, v26, 0x1

    move/from16 v26, v6

    move/from16 v25, v4

    goto :goto_135

    .line 1381
    :cond_14b
    const/16 v4, 0x78

    goto :goto_e3

    .line 1391
    :cond_14e
    move/from16 v0, v25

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

    mul-float v8, v8, v27

    add-float v15, v4, v8

    .line 1393
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    const/high16 v8, 0x3f800000    # 1.0f

    mul-float v8, v8, v27

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1394
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1395
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    move v8, v6

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1396
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1397
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1398
    sget-object v4, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v4, v4, v26

    const/4 v8, 0x0

    const/high16 v9, 0x40400000    # 3.0f

    mul-float v9, v9, v27

    sub-float v9, v6, v9

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->txt:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v8, v9, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1400
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 1401
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1403
    const/4 v4, 0x0

    :goto_1c2
    move/from16 v0, v33

    if-gt v4, v0, :cond_1fa

    .line 1404
    sub-float v8, v7, v5

    int-to-float v9, v4

    mul-float/2addr v8, v9

    move/from16 v0, v33

    int-to-float v9, v0

    div-float/2addr v8, v9

    add-float/2addr v8, v5

    .line 1405
    const-wide/high16 v16, 0x4008000000000000L    # 3.0

    sub-double v16, v10, v16

    int-to-float v9, v4

    mul-float/2addr v9, v12

    float-to-double v0, v9

    move-wide/from16 v18, v0

    move/from16 v0, v33

    int-to-double v0, v0

    move-wide/from16 v20, v0

    div-double v18, v18, v20

    add-double v16, v16, v18

    .line 1406
    sub-float v9, v6, v15

    move-object/from16 v0, p0

    move/from16 v1, v26

    move-wide/from16 v2, v16

    invoke-direct {v0, v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->g(ID)F

    move-result v13

    mul-float/2addr v9, v13

    sub-float v9, v6, v9

    .line 1407
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v13, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1403
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c2

    .line 1409
    :cond_1fa
    move-object/from16 v0, p0

    move/from16 v1, v26

    invoke-direct {v0, v1, v10, v11}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->g(ID)F

    move-result v34

    .line 1410
    sub-float v4, v6, v15

    mul-float v4, v4, v34

    sub-float v35, v6, v4

    .line 1411
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v4, v7, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1412
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 1415
    const/16 v13, 0xff

    move-object/from16 v8, p0

    move/from16 v9, v26

    invoke-direct/range {v8 .. v13}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->laneColours(IDFI)[I

    move-result-object v36

    .line 1416
    const/16 v13, 0x70

    move-object/from16 v8, p0

    move/from16 v9, v26

    invoke-direct/range {v8 .. v13}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->laneColours(IDFI)[I

    move-result-object v21

    .line 1419
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/4 v8, -0x1

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1420
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/ComposeShader;

    new-instance v13, Landroid/graphics/LinearGradient;

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/high16 v18, -0x1000000

    const/high16 v19, 0x14000000

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v17, v6

    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    new-instance v16, Landroid/graphics/LinearGradient;

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v17, v5

    move/from16 v19, v7

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    sget-object v9, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    move-object/from16 v0, v16

    invoke-direct {v8, v13, v0, v9}, Landroid/graphics/ComposeShader;-><init>(Landroid/graphics/Shader;Landroid/graphics/Shader;Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1423
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1424
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1426
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 1427
    const/4 v4, 0x0

    :goto_280
    move/from16 v0, v33

    if-gt v4, v0, :cond_2c2

    .line 1428
    sub-float v8, v7, v5

    int-to-float v9, v4

    mul-float/2addr v8, v9

    move/from16 v0, v33

    int-to-float v9, v0

    div-float/2addr v8, v9

    add-float/2addr v8, v5

    .line 1429
    const-wide/high16 v16, 0x4008000000000000L    # 3.0

    sub-double v16, v10, v16

    int-to-float v9, v4

    mul-float/2addr v9, v12

    float-to-double v0, v9

    move-wide/from16 v18, v0

    move/from16 v0, v33

    int-to-double v0, v0

    move-wide/from16 v20, v0

    div-double v18, v18, v20

    add-double v16, v16, v18

    .line 1430
    sub-float v9, v6, v15

    move-object/from16 v0, p0

    move/from16 v1, v26

    move-wide/from16 v2, v16

    invoke-direct {v0, v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->g(ID)F

    move-result v13

    mul-float/2addr v9, v13

    sub-float v9, v6, v9

    .line 1431
    if-nez v4, :cond_2ba

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v13, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1427
    :goto_2b7
    add-int/lit8 v4, v4, 0x1

    goto :goto_280

    .line 1432
    :cond_2ba
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    invoke-virtual {v13, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_2b7

    .line 1435
    :cond_2c2
    const/16 v13, 0x30

    move-object/from16 v8, p0

    move/from16 v9, v26

    invoke-direct/range {v8 .. v13}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->laneColours(IDFI)[I

    move-result-object v18

    .line 1436
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    const/4 v6, -0x1

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1437
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    const/high16 v6, 0x40e00000    # 7.0f

    mul-float v6, v6, v27

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1438
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/LinearGradient;

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v14, v5

    move/from16 v16, v7

    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1439
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v6}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1440
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    const/high16 v6, 0x40000000    # 2.0f

    mul-float v6, v6, v27

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1441
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/LinearGradient;

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v14, v5

    move/from16 v16, v7

    move-object/from16 v18, v36

    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1442
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->path:Landroid/graphics/Path;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v6}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1443
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1445
    move-object/from16 v0, v36

    array-length v4, v0

    add-int/lit8 v4, v4, -0x1

    int-to-float v4, v4

    const/high16 v6, 0x40400000    # 3.0f

    mul-float/2addr v4, v6

    div-float/2addr v4, v12

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    aget v4, v36, v4

    .line 1446
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/16 v8, 0x55

    invoke-static {v4, v8}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v4

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1447
    const/high16 v4, 0x40e00000    # 7.0f

    mul-float v4, v4, v27

    const v6, 0x3f19999a    # 0.6f

    const v8, 0x3ecccccd    # 0.4f

    mul-float v8, v8, v34

    add-float/2addr v6, v8

    mul-float/2addr v4, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, v31

    move/from16 v2, v35

    invoke-virtual {v0, v1, v2, v4, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1448
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/4 v6, -0x1

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1449
    const/high16 v4, 0x40400000    # 3.0f

    mul-float v4, v4, v27

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, v31

    move/from16 v2, v35

    invoke-virtual {v0, v1, v2, v4, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1450
    add-int/lit8 v4, v25, 0x1

    goto/16 :goto_144

    .line 1453
    :cond_38f
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/high16 v6, -0x1000000

    const/16 v8, 0x40

    invoke-static {v6, v8}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1454
    move/from16 v0, v24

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

    .line 1455
    cmpg-float v4, v32, v7

    if-gez v4, :cond_3dc

    .line 1456
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    const/high16 v5, -0x1000000

    const/16 v6, 0x80

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1457
    invoke-static/range {v31 .. v32}, Ljava/lang/Math;->max(FF)F

    move-result v5

    move/from16 v0, v24

    int-to-float v4, v0

    mul-float v4, v4, v29

    add-float v8, v28, v4

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->fill:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    move/from16 v6, v28

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1459
    :cond_3dc
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float v5, v5, v27

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1460
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/16 v6, 0x99

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1461
    const/high16 v4, 0x40800000    # 4.0f

    mul-float v4, v4, v27

    sub-float v6, v28, v4

    move/from16 v0, v24

    int-to-float v4, v0

    mul-float v4, v4, v29

    add-float v8, v28, v4

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->line:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    move/from16 v5, v31

    move/from16 v7, v31

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1487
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

    :cond_42f
    move/from16 v4, v24

    goto/16 :goto_53
.end method

.method set(I[ZZDDZZZF)V
    .registers 16

    .prologue
    const/4 v2, 0x0

    .line 1231
    iput-boolean p10, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->pause:Z

    .line 1232
    iput p11, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->share:F

    .line 1233
    iput p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->kind:I

    .line 1234
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->on:[Z

    array-length v1, v1

    invoke-static {p2, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1235
    iput-boolean p3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->smooth:Z

    .line 1236
    iput-wide p4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->t:D

    .line 1237
    iput-wide p6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->left:D

    .line 1238
    iput-boolean p8, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->running:Z

    .line 1239
    iput-boolean p9, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->female:Z

    .line 1240
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->setAt:J

    .line 1241
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->invalidate()V

    .line 1242
    return-void
.end method
