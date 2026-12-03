.class public final Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;
.super Ljava/lang/Object;
.source "ScaleExplain.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;
    }
.end annotation


# static fields
.field static final IN_BG:[Ljava/lang/String;

.field static final SEG_BG:[Ljava/lang/String;

.field static final SEG_EN:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .prologue
    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 154
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u0442\u0440\u0443\u043f\u0430"

    aput-object v1, v0, v2

    const-string v1, "\u043b\u044f\u0432\u0430\u0442\u0430 \u0440\u044a\u043a\u0430"

    aput-object v1, v0, v3

    const-string v1, "\u0434\u044f\u0441\u043d\u0430\u0442\u0430 \u0440\u044a\u043a\u0430"

    aput-object v1, v0, v4

    const-string v1, "\u043b\u0435\u0432\u0438\u044f \u043a\u0440\u0430\u043a"

    aput-object v1, v0, v5

    const-string v1, "\u0434\u0435\u0441\u043d\u0438\u044f \u043a\u0440\u0430\u043a"

    aput-object v1, v0, v6

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->SEG_BG:[Ljava/lang/String;

    .line 155
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u0432 \u0442\u0440\u0443\u043f\u0430"

    aput-object v1, v0, v2

    const-string v1, "\u0432 \u043b\u044f\u0432\u0430\u0442\u0430 \u0440\u044a\u043a\u0430"

    aput-object v1, v0, v3

    const-string v1, "\u0432 \u0434\u044f\u0441\u043d\u0430\u0442\u0430 \u0440\u044a\u043a\u0430"

    aput-object v1, v0, v4

    const-string v1, "\u0432 \u043b\u0435\u0432\u0438\u044f \u043a\u0440\u0430\u043a"

    aput-object v1, v0, v5

    const-string v1, "\u0432 \u0434\u0435\u0441\u043d\u0438\u044f \u043a\u0440\u0430\u043a"

    aput-object v1, v0, v6

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->IN_BG:[Ljava/lang/String;

    .line 156
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "the trunk"

    aput-object v1, v0, v2

    const-string v1, "the left arm"

    aput-object v1, v0, v3

    const-string v1, "the right arm"

    aput-object v1, v0, v4

    const-string v1, "the left leg"

    aput-object v1, v0, v5

    const-string v1, "the right leg"

    aput-object v1, v0, v6

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->SEG_EN:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/StringBuilder;",
            ")V"
        }
    .end annotation

    .prologue
    .line 146
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 147
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_16

    .line 148
    new-instance v1, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;

    invoke-direct {v1, p1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    :cond_16
    return-void
.end method

.method static balance(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/util/List;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 467
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 468
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    iget v5, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->h:I

    invoke-static {v0, v1, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->balance(Lorg/json/JSONObject;ZI)[D

    move-result-object v5

    .line 469
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    const-string v1, "segMus"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 470
    const/4 v0, 0x0

    aget-wide v0, v5, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_80

    .line 471
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0420\u044a\u0446\u0435: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v0, 0x0

    aget-wide v6, v5, v0

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    cmpg-double v0, v6, v8

    if-gez v0, :cond_158

    const-string v0, "\u043f\u043e\u0447\u0442\u0438 \u0440\u0430\u0432\u043d\u0438"

    .line 472
    :goto_43
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ". "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Arms: "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 473
    const/4 v0, 0x0

    aget-wide v8, v5, v0

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    cmpg-double v0, v8, v10

    if-gez v0, :cond_190

    const-string v0, "nearly equal"

    .line 474
    :goto_6b
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ". "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 471
    invoke-virtual {p0, v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 476
    :cond_80
    const/4 v0, 0x1

    aget-wide v0, v5, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_e0

    .line 477
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041a\u0440\u0430\u043a\u0430: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v0, 0x1

    aget-wide v6, v5, v0

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    cmpg-double v0, v6, v8

    if-gez v0, :cond_1c8

    const-string v0, "\u043f\u043e\u0447\u0442\u0438 \u0440\u0430\u0432\u043d\u0438"

    .line 478
    :goto_a3
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ". "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Legs: "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 479
    const/4 v0, 0x1

    aget-wide v8, v5, v0

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    cmpg-double v0, v8, v10

    if-gez v0, :cond_200

    const-string v0, "nearly equal"

    .line 480
    :goto_cb
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ". "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 477
    invoke-virtual {p0, v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 482
    :cond_e0
    const/4 v0, 0x2

    aget-wide v0, v5, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_10e

    .line 483
    const/4 v0, 0x2

    aget-wide v0, v5, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide/high16 v6, 0x4014000000000000L    # 5.0

    cmpg-double v0, v0, v6

    if-gez v0, :cond_238

    const-string v0, "\u0413\u043e\u0440\u043d\u0430\u0442\u0430 \u0438 \u0434\u043e\u043b\u043d\u0430\u0442\u0430 \u0447\u0430\u0441\u0442 \u0441\u0430 \u0432 \u0431\u0430\u043b\u0430\u043d\u0441. "

    .line 486
    :goto_f8
    const/4 v1, 0x2

    aget-wide v6, v5, v1

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    const-wide/high16 v8, 0x4014000000000000L    # 5.0

    cmpg-double v1, v6, v8

    if-gez v1, :cond_270

    const-string v1, "Upper and lower body are balanced. "

    .line 483
    :goto_107
    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 489
    :cond_10e
    const-string v0, "bal"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v0

    .line 490
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_136

    const-wide/high16 v6, 0x4014000000000000L    # 5.0

    cmpl-double v0, v0, v6

    if-ltz v0, :cond_136

    .line 491
    const-string v0, "\u0420\u0430\u0437\u043b\u0438\u043a\u0430 \u0434\u043e 5 % \u0435 \u043d\u043e\u0440\u043c\u0430\u043b\u043d\u0430 \u2014 \u0432\u043e\u0434\u0435\u0449\u0430\u0442\u0430 \u0440\u044a\u043a\u0430/\u043a\u0440\u0430\u043a \u0432\u0438\u043d\u0430\u0433\u0438 \u0435 \u043c\u0430\u043b\u043a\u043e \u043f\u043e-\u0441\u0438\u043b\u043d\u0430. \u041d\u0430\u0434 \u0442\u043e\u0432\u0430: \u0440\u0430\u0431\u043e\u0442\u0430 \u0438\u043b\u0438 \u0441\u043f\u043e\u0440\u0442 \u0441 \u0435\u0434\u043d\u0430\u0442\u0430 \u0441\u0442\u0440\u0430\u043d\u0430, \u0441\u0442\u0430\u0440\u0430 \u0442\u0440\u0430\u0432\u043c\u0430 \u0438\u043b\u0438 \u043e\u043f\u0435\u0440\u0430\u0446\u0438\u044f, \u0449\u0430\u0434\u0435\u043d\u0435 \u043d\u0430 \u0431\u043e\u043b\u0435\u0437\u043d\u0435\u043d\u0430 \u0441\u0442\u0430\u0432\u0430. "

    const-string v1, "Up to 5 % is normal \u2014 the leading side is always a bit stronger. Above that: one-sided work or sport, an old injury or surgery, sparing a painful joint. "

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 495
    const-string v0, "\u0415\u0434\u043d\u043e\u0441\u0442\u0440\u0430\u043d\u043d\u0438 \u0443\u043f\u0440\u0430\u0436\u043d\u0435\u043d\u0438\u044f, \u0437\u0430\u043f\u043e\u0447\u0432\u0430\u0439\u043a\u0438 \u043e\u0442 \u043f\u043e-\u0441\u043b\u0430\u0431\u0430\u0442\u0430 \u0441\u0442\u0440\u0430\u043d\u0430, \u0441 \u0435\u0434\u043d\u0430\u043a\u044a\u0432 \u0431\u0440\u043e\u0439 \u043f\u043e\u0432\u0442\u043e\u0440\u0435\u043d\u0438\u044f. \u0412 EMS \u043a\u0430\u043d\u0430\u043b\u044a\u0442 \u043d\u0430 \u043f\u043e-\u0441\u043b\u0430\u0431\u0430\u0442\u0430 \u0441\u0442\u0440\u0430\u043d\u0430 \u043d\u0435 \u0441\u0435 \u0432\u0434\u0438\u0433\u0430 \u043d\u0430\u0441\u0438\u043b\u0430 \u2014 \u0443\u0441\u0435\u0449\u0430\u043d\u0435\u0442\u043e \u0440\u0435\u0448\u0430\u0432\u0430."

    const-string v1, "Single-side exercises, starting with the weaker side, same reps. In EMS the weaker side\'s channel is not forced up \u2014 the feel decides."

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 500
    :cond_136
    const-string v0, "\u0412\u0430\u0448\u0430\u0442\u0430 \u0441\u0442\u043e\u0439\u043d\u043e\u0441\u0442"

    const-string v1, "Your value"

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 501
    const-string v0, "\u0417\u0430\u0449\u043e \u043c\u043e\u0436\u0435 \u0434\u0430 \u0435 \u0442\u0430\u043a\u0430"

    const-string v1, "Why it may be so"

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 502
    const-string v0, "\u041a\u0430\u043a\u0432\u043e \u043f\u043e\u043c\u0430\u0433\u0430"

    const-string v1, "What helps"

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 503
    return-void

    .line 472
    :cond_158
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 471
    const/4 v0, 0x0

    aget-wide v8, v5, v0

    const-wide/16 v10, 0x0

    cmpl-double v0, v8, v10

    if-lez v0, :cond_18d

    const-string v0, "\u043b\u044f\u0432\u0430\u0442\u0430"

    :goto_168
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " \u0435 \u0441 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v6, 0x0

    aget-wide v6, v5, v6

    .line 472
    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " % \u043f\u043e-\u0441\u0438\u043b\u043d\u0430"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_43

    .line 471
    :cond_18d
    const-string v0, "\u0434\u044f\u0441\u043d\u0430\u0442\u0430"

    goto :goto_168

    .line 474
    :cond_190
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 473
    const/4 v0, 0x0

    aget-wide v8, v5, v0

    const-wide/16 v10, 0x0

    cmpl-double v0, v8, v10

    if-lez v0, :cond_1c5

    const-string v0, "the left"

    :goto_1a0
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " is "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v7, 0x0

    aget-wide v8, v5, v7

    .line 474
    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " % stronger"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_6b

    .line 473
    :cond_1c5
    const-string v0, "the right"

    goto :goto_1a0

    .line 478
    :cond_1c8
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 477
    const/4 v0, 0x1

    aget-wide v8, v5, v0

    const-wide/16 v10, 0x0

    cmpl-double v0, v8, v10

    if-lez v0, :cond_1fd

    const-string v0, "\u043b\u0435\u0432\u0438\u044f\u0442"

    :goto_1d8
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " \u0435 \u0441 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v6, 0x1

    aget-wide v6, v5, v6

    .line 478
    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " % \u043f\u043e-\u0441\u0438\u043b\u0435\u043d"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_a3

    .line 477
    :cond_1fd
    const-string v0, "\u0434\u0435\u0441\u043d\u0438\u044f\u0442"

    goto :goto_1d8

    .line 480
    :cond_200
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 479
    const/4 v0, 0x1

    aget-wide v8, v5, v0

    const-wide/16 v10, 0x0

    cmpl-double v0, v8, v10

    if-lez v0, :cond_235

    const-string v0, "the left"

    :goto_210
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " is "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v7, 0x1

    aget-wide v8, v5, v7

    .line 480
    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " % stronger"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_cb

    .line 479
    :cond_235
    const-string v0, "the right"

    goto :goto_210

    .line 485
    :cond_238
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 484
    const/4 v0, 0x2

    aget-wide v6, v5, v0

    const-wide/16 v8, 0x0

    cmpl-double v0, v6, v8

    if-lez v0, :cond_26d

    const-string v0, "\u0420\u044a\u0446\u0435\u0442\u0435"

    :goto_248
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0441\u0430 \u043f\u043e-\u0440\u0430\u0437\u0432\u0438\u0442\u0438 \u0441\u043f\u0440\u044f\u043c\u043e \u043d\u043e\u0440\u043c\u0430\u0442\u0430 \u0441\u0438 \u0441 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x2

    aget-wide v6, v5, v1

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u043f\u0443\u043d\u043a\u0442\u0430. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_f8

    :cond_26d
    const-string v0, "\u041a\u0440\u0430\u043a\u0430\u0442\u0430"

    goto :goto_248

    .line 487
    :cond_270
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 486
    const/4 v1, 0x2

    aget-wide v8, v5, v1

    const-wide/16 v10, 0x0

    cmpl-double v1, v8, v10

    if-lez v1, :cond_2a5

    const-string v1, "The arms"

    :goto_280
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " are more developed against their norm by "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v6, 0x2

    aget-wide v6, v5, v6

    .line 487
    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " points. "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_107

    .line 486
    :cond_2a5
    const-string v1, "The legs"

    goto :goto_280
.end method

.method static build(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/lang/String;Ljava/util/List;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;",
            ">;)V"
        }
    .end annotation

    .prologue
    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    .line 508
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 509
    const-string v3, "prot"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d7

    .line 510
    const-string v3, "prot"

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v4

    .line 511
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0411\u0435\u043b\u0442\u044a\u043a\u044a\u0442 \u0432 \u0442\u044f\u043b\u043e\u0442\u043e \u0435 "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v6, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->w:D

    mul-double/2addr v6, v4

    div-double/2addr v6, v10

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " \u043a\u0433 ("

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " %). \u0422\u043e\u0439 \u0435 \u0433\u043b\u0430\u0432\u043d\u043e \u0432 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u2014 \u0437\u0430\u0442\u043e\u0432\u0430 \u0432\u044a\u0440\u0432\u0438 \u0437\u0430\u0435\u0434\u043d\u043e \u0441 \u0442\u044f\u0445. "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Body protein is "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v8, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->w:D

    mul-double/2addr v8, v4

    div-double/2addr v8, v10

    .line 513
    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " kg ("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " %). It sits mostly in muscle \u2014 so it moves with it. "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 511
    invoke-virtual {p0, v3, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 515
    const-string v3, "prot"

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->low(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a2

    .line 516
    const-string v3, "\u041f\u043e\u0434 \u043d\u043e\u0440\u043c\u0430\u0442\u0430: \u043c\u0430\u043b\u043a\u043e \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u0438\u043b\u0438 \u043d\u0435\u0434\u043e\u0441\u0442\u0430\u0442\u044a\u0447\u043d\u043e \u0431\u0435\u043b\u0442\u044a\u043a \u0432 \u0445\u0440\u0430\u043d\u0430\u0442\u0430. "

    const-string v4, "Below the norm: little muscle or too little protein in food. "

    invoke-virtual {p0, v3, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 518
    const-string v3, "\u0411\u0435\u043b\u0442\u044a\u043a \u043d\u0430 \u0432\u0441\u044f\u043a\u043e \u0445\u0440\u0430\u043d\u0435\u043d\u0435 \u2014 \u043c\u0435\u0441\u043e, \u0440\u0438\u0431\u0430, \u044f\u0439\u0446\u0430, \u0438\u0437\u0432\u0430\u0440\u0430, \u0431\u043e\u0431\u043e\u0432\u0438; 1,2\u20131,6 \u0433 \u043d\u0430 \u043a\u0433 \u0434\u043d\u0435\u0432\u043d\u043e \u043f\u0440\u0438 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0438."

    const-string v4, "Protein at each meal \u2014 meat, fish, eggs, cottage cheese, legumes; 1.2\u20131.6 g per kg a day when training."

    invoke-virtual {p0, v3, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 523
    :cond_a2
    const-string v3, "fat"

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->high(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b5

    .line 524
    const-string v3, "\u041f\u0440\u0438 \u043f\u043e\u0432\u0435\u0447\u0435 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u043f\u0440\u043e\u0446\u0435\u043d\u0442\u044a\u0442 \u0431\u0435\u043b\u0442\u044a\u043a \u0438\u0437\u0433\u043b\u0435\u0436\u0434\u0430 \u043f\u043e-\u043d\u0438\u0441\u044a\u043a, \u0434\u043e\u0440\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u0434\u0430 \u0441\u0430 \u043d\u0430\u0440\u0435\u0434. "

    const-string v4, "With more fat the protein % looks lower even when the muscle is fine. "

    invoke-virtual {p0, v3, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 538
    :cond_b5
    :goto_b5
    const-string v3, "\u0412\u0430\u0448\u0430\u0442\u0430 \u0441\u0442\u043e\u0439\u043d\u043e\u0441\u0442"

    const-string v4, "Your value"

    invoke-virtual {p0, v3, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p2, v3, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 539
    const-string v0, "\u0421\u0432\u044a\u0440\u0437\u0430\u043d\u043e \u0441"

    const-string v3, "Moves with"

    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 540
    const-string v0, "\u041a\u0430\u043a\u0432\u043e \u043f\u043e\u043c\u0430\u0433\u0430"

    const-string v1, "What helps"

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 541
    return-void

    .line 528
    :cond_d7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041a\u043e\u0441\u0442\u043d\u0430\u0442\u0430 \u043c\u0430\u0441\u0430 \u0435 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "bone"

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u043a\u0433. \u041a\u0430\u043d\u0442\u0430\u0440\u044a\u0442 \u044f \u0438\u0437\u0447\u0438\u0441\u043b\u044f\u0432\u0430 \u043e\u0442 \u0431\u0435\u0437\u043c\u0430\u0437\u043d\u0435\u043d\u0430\u0442\u0430 \u043c\u0430\u0441\u0430 \u2014 \u043d\u0435 \u043c\u0435\u0440\u0438 \u043f\u043b\u044a\u0442\u043d\u043e\u0441\u0442. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Bone mass is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "bone"

    .line 530
    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " kg. The scale estimates it from fat-free mass \u2014 it does not measure density. "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 528
    invoke-virtual {p0, v3, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 532
    const-string v3, "\u041f\u043e\u0432\u0435\u0447\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u2192 \u043f\u043e-\u0432\u0438\u0441\u043e\u043a\u0430 \u0441\u0442\u043e\u0439\u043d\u043e\u0441\u0442. \u041e\u0441\u0442\u0435\u043e\u043f\u043e\u0440\u043e\u0437\u0430 \u043a\u0430\u043d\u0442\u0430\u0440 \u043d\u0435 \u043c\u043e\u0436\u0435 \u0434\u0430 \u043f\u043e\u043a\u0430\u0436\u0435 \u2014 \u0437\u0430 \u0442\u043e\u0432\u0430 \u0435 DXA \u0438\u0437\u0441\u043b\u0435\u0434\u0432\u0430\u043d\u0435. "

    const-string v4, "More muscle \u2192 a higher value. A scale cannot show osteoporosis \u2014 that takes a DXA scan. "

    invoke-virtual {p0, v3, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 535
    const-string v3, "\u0421\u0438\u043b\u043e\u0432\u043e\u0442\u043e \u043d\u0430\u0442\u043e\u0432\u0430\u0440\u0432\u0430\u043d\u0435, \u043a\u0430\u043b\u0446\u0438\u0439 \u0438 \u0432\u0438\u0442\u0430\u043c\u0438\u043d D \u043f\u0430\u0437\u044f\u0442 \u043a\u043e\u0441\u0442\u0438\u0442\u0435."

    const-string v4, "Strength work, calcium and vitamin D keep the bones."

    invoke-virtual {p0, v3, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_b5
.end method

.method static change(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/lang/String;Ljava/util/List;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;",
            ">;)V"
        }
    .end annotation

    .prologue
    const-wide/16 v10, 0x0

    .line 660
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->prev:Lorg/json/JSONObject;

    if-nez v0, :cond_7

    .line 683
    :cond_6
    :goto_6
    return-void

    .line 663
    :cond_7
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v0

    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->before(Ljava/lang/String;)D

    move-result-wide v2

    .line 664
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_6

    .line 667
    sub-double v2, v0, v2

    .line 668
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->by:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    .line 669
    if-eqz v0, :cond_f5

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 670
    :goto_29
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    const-string v4, "t"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->prev:Lorg/json/JSONObject;

    const-string v6, "t"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    sub-long/2addr v4, v6

    const-wide/32 v6, 0x5265c00

    div-long/2addr v4, v6

    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    .line 671
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 672
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0421\u043f\u0440\u044f\u043c\u043e \u043f\u0440\u0435\u0434\u0438\u0448\u043d\u043e\u0442\u043e \u0438\u0437\u043c\u0435\u0440\u0432\u0430\u043d\u0435 ("

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    cmp-long v1, v4, v10

    if-nez v1, :cond_f9

    const-string v1, "\u0441\u044a\u0449\u0438\u044f \u0434\u0435\u043d"

    :goto_58
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, "): "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 673
    invoke-static {v2, v3, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->signed(DLjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, ". "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Against the previous weigh-in ("

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 674
    cmp-long v1, v4, v10

    if-nez v1, :cond_114

    const-string v1, "the same day"

    :goto_85
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, "): "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 675
    invoke-static {v2, v3, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->signed(DLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ". "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 672
    invoke-virtual {p0, v7, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 676
    const-string v0, "fat"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c0

    const-string v0, "muscle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c0

    const-string v0, "lean"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_db

    :cond_c0
    const-wide/16 v0, 0x7

    cmp-long v0, v4, v0

    if-gez v0, :cond_db

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_db

    .line 677
    const-string v0, "\u0417\u0430 \u0434\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u043d\u0435 \u0441\u0435 \u043c\u0435\u043d\u044f\u0442 \u0442\u043e\u043b\u043a\u043e\u0432\u0430 \u2014 \u0442\u043e\u0432\u0430 \u0435 \u0432\u043e\u0434\u0430 (\u0445\u0440\u0430\u043d\u0430, \u0441\u043e\u043b, \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430, \u0447\u0430\u0441 \u043d\u0430 \u0434\u0435\u043d\u044f). \u0418\u0441\u0442\u0438\u043d\u0441\u043a\u0430\u0442\u0430 \u043f\u0440\u043e\u043c\u044f\u043d\u0430 \u043b\u0438\u0447\u0438 \u0441\u043b\u0435\u0434 3\u20134 \u0441\u0435\u0434\u043c\u0438\u0446\u0438."

    const-string v1, "Fat and muscle do not change that much in days \u2014 it is water (food, salt, training, time of day). A real change shows after 3\u20134 weeks."

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 682
    :cond_db
    new-instance v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;

    const-string v1, "\u041f\u0440\u043e\u043c\u044f\u043d\u0430"

    const-string v2, "Change"

    invoke-virtual {p0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_6

    .line 669
    :cond_f5
    const-string v0, ""

    goto/16 :goto_29

    .line 672
    :cond_f9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u043f\u0440\u0435\u0434\u0438 "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, " \u0434\u043d\u0438"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_58

    .line 674
    :cond_114
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v9, " days ago"

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_85
.end method

.method static energy(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/lang/String;Ljava/util/List;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 593
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 594
    const-string v2, "bmr"

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v2

    .line 595
    const-string v4, "bmr"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_bd

    .line 596
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0412 \u043f\u044a\u043b\u0435\u043d \u043f\u043e\u043a\u043e\u0439 \u0442\u044f\u043b\u043e\u0442\u043e \u0445\u0430\u0440\u0447\u0438 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " kcal \u043d\u0430 \u0434\u0435\u043d \u2014 \u0437\u0430 \u0441\u044a\u0440\u0446\u0435, \u043c\u043e\u0437\u044a\u043a, \u0434\u0438\u0448\u0430\u043d\u0435, \u0442\u043e\u043f\u043b\u0438\u043d\u0430. "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "At full rest the body burns "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 597
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " kcal a day \u2014 heart, brain, breathing, warmth. "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 596
    invoke-virtual {p0, v4, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 606
    :goto_59
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0418\u0437\u0447\u0438\u0441\u043b\u044f\u0432\u0430 \u0441\u0435 \u043e\u0442 \u0431\u0435\u0437\u043c\u0430\u0437\u043d\u0435\u043d\u0430\u0442\u0430 \u043c\u0430\u0441\u0430 ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "lean"

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u043a\u0433): \u043f\u043e\u0432\u0435\u0447\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u2192 \u043f\u043e\u0432\u0435\u0447\u0435 \u0438\u0437\u0433\u0430\u0440\u044f\u043d\u0435 \u0434\u043e\u0440\u0438 \u0432 \u0441\u044a\u043d\u044f."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Computed from fat-free mass ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "lean"

    .line 608
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " kg): more muscle \u2192 more burn even in sleep."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 606
    invoke-virtual {p0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 609
    const-string v2, "\u0412\u0430\u0448\u0430\u0442\u0430 \u0441\u0442\u043e\u0439\u043d\u043e\u0441\u0442"

    const-string v3, "Your value"

    invoke-virtual {p0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, v2, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 610
    const-string v0, "\u0421\u0432\u044a\u0440\u0437\u0430\u043d\u043e \u0441"

    const-string v2, "Moves with"

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 611
    return-void

    .line 599
    :cond_bd
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0421 \u043e\u0431\u0438\u0447\u0430\u0439\u043d\u043e\u0442\u043e \u0434\u0432\u0438\u0436\u0435\u043d\u0438\u0435 \u0437\u0430 \u0434\u0435\u043d \u043e\u0442\u0438\u0432\u0430\u0442 \u043e\u043a\u043e\u043b\u043e "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-wide v6, 0x3ff8cccccccccccdL    # 1.55

    mul-double/2addr v6, v2

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " kcal. \u0417\u0430 \u0441\u0432\u0430\u043b\u044f\u043d\u0435 \u2014 \u043e\u043a\u043e\u043b\u043e "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-wide v6, 0x3ff8cccccccccccdL    # 1.55

    mul-double/2addr v6, v2

    const-wide/high16 v8, 0x4079000000000000L    # 400.0

    sub-double/2addr v6, v8

    .line 600
    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", \u0437\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u2014 \u043e\u043a\u043e\u043b\u043e "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-wide v6, 0x3ff8cccccccccccdL    # 1.55

    mul-double/2addr v6, v2

    const-wide v8, 0x406f400000000000L    # 250.0

    add-double/2addr v6, v8

    .line 601
    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ". "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "With usual movement a day takes about "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-wide v6, 0x3ff8cccccccccccdL    # 1.55

    mul-double/2addr v6, v2

    .line 602
    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " kcal. To lose \u2014 about "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-wide v6, 0x3ff8cccccccccccdL    # 1.55

    mul-double/2addr v6, v2

    const-wide/high16 v8, 0x4079000000000000L    # 400.0

    sub-double/2addr v6, v8

    .line 603
    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", to build muscle \u2014 about "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-wide v6, 0x3ff8cccccccccccdL    # 1.55

    mul-double/2addr v2, v6

    const-wide v6, 0x406f400000000000L    # 250.0

    add-double/2addr v2, v6

    .line 604
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ". "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 599
    invoke-virtual {p0, v4, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_59
.end method

.method static fat(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/lang/String;Ljava/util/List;)V
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 323
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 324
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 325
    const-string v2, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v8

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    const-string v3, "fatKg"

    const-wide/high16 v10, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v2, v3, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v10

    .line 326
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->age:I

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->fatTarget(ZI)D

    move-result-wide v12

    .line 327
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    move-object/from16 v0, p0

    iget v14, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->age:I

    move-object/from16 v0, p0

    iget v15, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->h:I

    invoke-static {v2, v3, v14, v15}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->zones(Lorg/json/JSONObject;ZII)[Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;

    move-result-object v14

    .line 328
    const/4 v2, -0x1

    .line 329
    const/4 v3, 0x0

    :goto_4a
    const/4 v15, 0x5

    if-ge v3, v15, :cond_6f

    .line 330
    aget-object v15, v14, v3

    iget-wide v0, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatPct:D

    move-wide/from16 v16, v0

    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->isNaN(D)Z

    move-result v15

    if-nez v15, :cond_6c

    if-ltz v2, :cond_6b

    aget-object v15, v14, v3

    iget-wide v0, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatPct:D

    move-wide/from16 v16, v0

    aget-object v15, v14, v2

    iget-wide v0, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatPct:D

    move-wide/from16 v18, v0

    cmpl-double v15, v16, v18

    if-lez v15, :cond_6c

    :cond_6b
    move v2, v3

    .line 329
    :cond_6c
    add-int/lit8 v3, v3, 0x1

    goto :goto_4a

    .line 334
    :cond_6f
    const-string v3, "fat"

    move-object/from16 v0, p1

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3bb

    .line 335
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "\u041c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u0441\u0430 "

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v15, " \u043a\u0433 ("

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v15, " %). \u0417\u0430 "

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    if-eqz v3, :cond_2e3

    const-string v3, "\u043c\u044a\u0436"

    :goto_a8
    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v15, " \u043d\u0430 "

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p0

    iget v15, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->age:I

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v15, " \u0433. \u0441\u0440\u0435\u0434\u0430\u0442\u0430 \u043d\u0430 \u0437\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u043d\u043e\u0442\u043e \u0435 \u043e\u043a\u043e\u043b\u043e "

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 336
    invoke-static {v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v15, " %. "

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v16, "Fat is "

    move-object/from16 v0, v16

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 337
    invoke-static {v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v10, " kg ("

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, " %). For a "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    if-eqz v3, :cond_2e7

    const-string v3, "man"

    :goto_103
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, " of "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p0

    iget v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->age:I

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, " the middle of healthy is about "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 338
    invoke-static {v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, " %. "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 335
    move-object/from16 v0, p0

    invoke-virtual {v0, v15, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 339
    const-string v3, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->st(Ljava/lang/String;)I

    move-result v3

    const/4 v8, 0x4

    if-eq v3, v8, :cond_14b

    const-string v3, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->low(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2eb

    .line 340
    :cond_14b
    const-string v3, "\u041f\u043e\u0434 \u0441\u0440\u0435\u0434\u0430\u0442\u0430 \u0441\u0442\u0435 \u2014 \u0441\u0442\u0435\u0433\u043d\u0430\u0442\u043e \u0442\u044f\u043b\u043e. "

    const-string v8, "Below the middle \u2014 a lean body. "

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 364
    :goto_158
    if-ltz v2, :cond_228

    .line 365
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0421\u043f\u0440\u044f\u043c\u043e \u043d\u043e\u0440\u043c\u0430\u0442\u0430 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430 \u043d\u0430\u0439-\u043c\u043d\u043e\u0433\u043e \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u0438\u043c\u0430 "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->IN_BG:[Ljava/lang/String;

    aget-object v8, v8, v2

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, " ("

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v8, v14, v2

    iget-wide v8, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatPct:D

    .line 366
    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, " %). "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Relative to each zone\'s norm the most fat sits in "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget-object v9, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->SEG_EN:[Ljava/lang/String;

    aget-object v9, v9, v2

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    aget-object v9, v14, v2

    iget-wide v10, v9, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatPct:D

    .line 367
    invoke-static {v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " %). "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 365
    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 369
    if-nez v2, :cond_219

    aget-object v3, v14, v2

    iget-wide v8, v3, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatShare:D

    const-wide v10, 0x3ff2666666666666L    # 1.15

    cmpl-double v3, v8, v10

    if-lez v3, :cond_219

    const-string v3, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->high(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_219

    .line 370
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u041e\u0431\u0449\u043e \u043c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u0441\u0430 \u0432 \u043d\u043e\u0440\u043c\u0430, \u043d\u043e \u0442\u0440\u0443\u043f\u044a\u0442 \u043d\u043e\u0441\u0438 \u043f\u043e\u0432\u0435\u0447\u0435 \u043e\u0442 \u0441\u0432\u043e\u044f \u0434\u044f\u043b \u2014 "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    if-eqz v3, :cond_48a

    .line 371
    const-string v3, "\u043f\u0440\u0438 \u043c\u044a\u0436\u0435\u0442\u0435 \u043a\u043e\u0440\u0435\u043c\u044a\u0442 \u0435 \u043f\u044a\u0440\u0432\u043e\u0442\u043e \u043c\u044f\u0441\u0442\u043e, \u043a\u044a\u0434\u0435\u0442\u043e \u043c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u0441\u0435 \u0442\u0440\u0443\u043f\u0430\u0442, \u0438 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u043e\u0442\u043e, \u043e\u0442\u043a\u044a\u0434\u0435\u0442\u043e \u0441\u043b\u0438\u0437\u0430\u0442. "

    .line 372
    :goto_1ed
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Overall fat is normal, but the trunk carries more than its share \u2014 "

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 373
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    if-eqz v3, :cond_48e

    .line 374
    const-string v3, "in men the belly is the first place fat goes and the last it leaves. "

    .line 375
    :goto_208
    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 370
    move-object/from16 v0, p0

    invoke-virtual {v0, v8, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 377
    :cond_219
    if-nez v2, :cond_228

    .line 378
    const-string v2, "\u041c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u0432 \u0442\u0440\u0443\u043f\u0430 \u0432\u044a\u0440\u0432\u044f\u0442 \u0441 \u0432\u0438\u0441\u0446\u0435\u0440\u0430\u043b\u043d\u0438\u0442\u0435 \u0438 \u0441 \u043e\u0431\u0438\u043a\u043e\u043b\u043a\u0430\u0442\u0430 \u043d\u0430 \u0442\u0430\u043b\u0438\u044f\u0442\u0430 \u2014 \u0442\u0435 \u0441\u0430 \u0438 \u043d\u0430\u0439-\u0432\u0430\u0436\u043d\u0438\u0442\u0435 \u0437\u0430 \u0437\u0434\u0440\u0430\u0432\u0435\u0442\u043e. "

    const-string v3, "Trunk fat moves with visceral fat and waist size \u2014 the ones that matter most for health. "

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 383
    :cond_228
    const-string v2, "muscle"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->st(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x4

    if-ne v2, v3, :cond_24a

    const-string v2, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->high(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_24a

    .line 384
    const-string v2, "\u041c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u0432\u0438 \u0441\u0430 \u043d\u0430\u0434 \u0441\u0440\u0435\u0434\u043d\u043e\u0442\u043e \u2014 \u0442\u044f\u043b\u043e\u0442\u043e \u0435 \u0441\u0438\u043b\u043d\u043e, \u043d\u043e \u043d\u043e\u0441\u0438 \u0438 \u0438\u0437\u043b\u0438\u0448\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438. "

    const-string v3, "Your muscle is above average \u2014 a strong body that also carries extra fat. "

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 387
    :cond_24a
    const-string v2, "visc"

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_263

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    const-string v3, "visc"

    const/4 v8, 0x0

    invoke-virtual {v2, v3, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    const/16 v3, 0xa

    if-ge v2, v3, :cond_26d

    :cond_263
    const-string v2, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->high(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_496

    .line 388
    :cond_26d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u0441\u0435 \u0442\u0440\u0443\u043f\u0430\u0442, \u043a\u043e\u0433\u0430\u0442\u043e \u0434\u044a\u043b\u0433\u043e \u0441\u0435 \u043f\u0440\u0438\u0435\u043c\u0430 \u043f\u043e\u0432\u0435\u0447\u0435 \u0435\u043d\u0435\u0440\u0433\u0438\u044f, \u043e\u0442\u043a\u043e\u043b\u043a\u043e\u0442\u043e \u0441\u0435 \u0445\u0430\u0440\u0447\u0438; \u043e\u043a\u043e\u043b\u043e \u043e\u0440\u0433\u0430\u043d\u0438\u0442\u0435 \u2014 \u043f\u043e\u0432\u0435\u0447\u0435 \u043f\u0440\u0438 \u0441\u0442\u0440\u0435\u0441, \u043c\u0430\u043b\u043a\u043e \u0441\u044a\u043d, \u0430\u043b\u043a\u043e\u0445\u043e\u043b, \u0437\u0430\u0445\u0430\u0440 \u0438 \u0441\u0435\u0434\u0435\u043d\u0435, \u0438 \u0441 \u0432\u044a\u0437\u0440\u0430\u0441\u0442\u0442\u0430"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 390
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    if-eqz v2, :cond_492

    const-string v2, " (\u043f\u0440\u0438 \u043c\u044a\u0436\u0435\u0442\u0435 \u2014 \u043f\u043e-\u043b\u0435\u0441\u043d\u043e \u0432 \u043a\u043e\u0440\u0435\u043c\u0430)"

    :goto_280
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ". "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Fat builds up when more energy comes in than goes out for long; around the organs \u2014 more with stress, little sleep, alcohol, sugar, sitting and age. "

    .line 388
    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 393
    const-string v2, "\u041e\u043a\u043e\u043b\u043e 300\u2013500 kcal \u043f\u043e\u0434 \u0434\u043d\u0435\u0432\u043d\u0438\u0442\u0435 \u043a\u0430\u043b\u043e\u0440\u0438\u0438, \u0431\u0435\u043b\u0442\u044a\u043a \u043d\u0430 \u0432\u0441\u044f\u043a\u043e \u0445\u0440\u0430\u043d\u0435\u043d\u0435, \u0441\u0438\u043b\u0430 2\u20133 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e (EMS \u043f\u0430\u0437\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u043f\u0440\u0438 \u0441\u0432\u0430\u043b\u044f\u043d\u0435) \u0438 \u0445\u043e\u0434\u0435\u043d\u0435. \u0412\u0438\u0441\u0446\u0435\u0440\u0430\u043b\u043d\u0438\u0442\u0435 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u0441\u043b\u0438\u0437\u0430\u0442 \u043f\u044a\u0440\u0432\u0438."

    const-string v3, "About 300\u2013500 kcal under the daily calories, protein at each meal, strength 2\u20133 times a week (EMS keeps the muscle while losing) and walking. Visceral fat goes first."

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 401
    :cond_2a6
    :goto_2a6
    const-string v2, "\u0412\u0430\u0448\u0430\u0442\u0430 \u0441\u0442\u043e\u0439\u043d\u043e\u0441\u0442"

    const-string v3, "Your value"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p2

    invoke-static {v0, v2, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 402
    const-string v2, "\u0417\u0430\u0449\u043e \u043c\u043e\u0436\u0435 \u0434\u0430 \u0435 \u0442\u0430\u043a\u0430"

    const-string v3, "Why it may be so"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p2

    invoke-static {v0, v2, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 403
    const-string v2, "\u0421\u0432\u044a\u0440\u0437\u0430\u043d\u043e \u0441"

    const-string v3, "Moves with"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p2

    invoke-static {v0, v2, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 404
    const-string v2, "\u041a\u0430\u043a\u0432\u043e \u043f\u043e\u043c\u0430\u0433\u0430"

    const-string v3, "What helps"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p2

    invoke-static {v0, v2, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 405
    return-void

    .line 335
    :cond_2e3
    const-string v3, "\u0436\u0435\u043d\u0430"

    goto/16 :goto_a8

    .line 337
    :cond_2e7
    const-string v3, "woman"

    goto/16 :goto_103

    .line 341
    :cond_2eb
    const-string v3, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->high(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3ac

    .line 342
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    move-object/from16 v0, p0

    iget v9, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->age:I

    move-object/from16 v0, p0

    iget v10, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->h:I

    invoke-static {v3, v8, v9, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->control(Lorg/json/JSONObject;ZII)Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;

    move-result-object v8

    .line 343
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u041d\u0430\u0434 \u0437\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u043d\u043e\u0442\u043e \u0441\u0442\u0435"

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-wide v10, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->fat:D

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-nez v3, :cond_3a6

    iget-wide v10, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->fat:D

    const-wide/16 v12, 0x0

    cmpg-double v3, v10, v12

    if-gez v3, :cond_3a6

    .line 344
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " \u0441 \u043e\u043a\u043e\u043b\u043e "

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v10, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->fat:D

    neg-double v10, v10

    invoke-static {v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v10, " \u043a\u0433"

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_344
    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v9, ". "

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Above healthy"

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 345
    iget-wide v12, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->fat:D

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-nez v3, :cond_3a9

    iget-wide v12, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->fat:D

    const-wide/16 v16, 0x0

    cmpg-double v3, v12, v16

    if-gez v3, :cond_3a9

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, " by about "

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v12, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->fat:D

    neg-double v12, v12

    invoke-static {v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, " kg"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 346
    :goto_38d
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, ". "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 343
    move-object/from16 v0, p0

    invoke-virtual {v0, v9, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_158

    .line 344
    :cond_3a6
    const-string v3, ""

    goto :goto_344

    .line 346
    :cond_3a9
    const-string v3, ""

    goto :goto_38d

    .line 348
    :cond_3ac
    const-string v3, "\u0412 \u0437\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u043d\u0438\u0442\u0435 \u0433\u0440\u0430\u043d\u0438\u0446\u0438 \u0441\u0442\u0435. "

    const-string v8, "Within the healthy range. "

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_158

    .line 350
    :cond_3bb
    const-string v3, "subc"

    move-object/from16 v0, p1

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_41a

    .line 351
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u041f\u043e\u0434\u043a\u043e\u0436\u043d\u0438\u0442\u0435 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u0441\u0430 "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, "subc"

    move-object/from16 v0, p0

    invoke-virtual {v0, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, " % \u043e\u0442 \u0442\u0435\u0433\u043b\u043e\u0442\u043e \u2014 \u0442\u043e\u0432\u0430 \u0435 \u0441\u043b\u043e\u044f\u0442 \u043f\u043e\u0434 \u043a\u043e\u0436\u0430\u0442\u0430, \u043a\u043e\u0439\u0442\u043e \u0441\u0435 \u0445\u0432\u0430\u0449\u0430 \u0441 \u043f\u0440\u044a\u0441\u0442\u0438. "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Subcutaneous fat is "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "subc"

    .line 353
    move-object/from16 v0, p0

    invoke-virtual {v0, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v10

    invoke-static {v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " % of the weight \u2014 the layer under the skin you can pinch. "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 351
    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_158

    .line 356
    :cond_41a
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    const-string v8, "visc"

    const/4 v9, 0x0

    invoke-virtual {v3, v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 357
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0412\u0438\u0441\u0446\u0435\u0440\u0430\u043b\u043d\u0438\u0442\u0435 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 (\u043e\u043a\u043e\u043b\u043e \u043e\u0440\u0433\u0430\u043d\u0438\u0442\u0435 \u0432 \u043a\u043e\u0440\u0435\u043c\u0430) \u0441\u0430 \u043d\u0438\u0432\u043e "

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v9, ". "

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 358
    const/16 v3, 0x9

    if-gt v8, v3, :cond_476

    const-string v3, "\u0422\u043e\u0432\u0430 \u0435 \u0432 \u043d\u043e\u0440\u043c\u0430\u0442\u0430 (\u0434\u043e 9). "

    .line 359
    :goto_440
    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Visceral fat (around the organs) is level "

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v10, ". "

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 360
    const/16 v3, 0x9

    if-gt v8, v3, :cond_480

    const-string v3, "Normal (up to 9). "

    .line 362
    :goto_463
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 357
    move-object/from16 v0, p0

    invoke-virtual {v0, v9, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_158

    .line 358
    :cond_476
    const/16 v3, 0xf

    if-ge v8, v3, :cond_47d

    const-string v3, "\u041d\u0430\u0434 \u043d\u043e\u0440\u043c\u0430\u0442\u0430 (10\u201314): \u0442\u043e\u0432\u0430 \u0435 \u043c\u0430\u0437\u043d\u0438\u043d\u0430\u0442\u0430, \u0441\u0432\u044a\u0440\u0437\u0430\u043d\u0430 \u0441 \u043a\u0440\u044a\u0432\u043d\u043e, \u0437\u0430\u0445\u0430\u0440 \u0438 \u0441\u044a\u0440\u0446\u0435. "

    goto :goto_440

    .line 359
    :cond_47d
    const-string v3, "\u0412\u0438\u0441\u043e\u043a\u043e (15+): \u044f\u0441\u0435\u043d \u0437\u0434\u0440\u0430\u0432\u0435\u043d \u0440\u0438\u0441\u043a. "

    goto :goto_440

    .line 361
    :cond_480
    const/16 v3, 0xf

    if-ge v8, v3, :cond_487

    const-string v3, "Above normal (10\u201314): the fat linked to blood pressure, sugar and heart. "

    goto :goto_463

    .line 362
    :cond_487
    const-string v3, "High (15+): a clear health risk. "

    goto :goto_463

    .line 372
    :cond_48a
    const-string v3, "\u043f\u0440\u0438 \u0436\u0435\u043d\u0438\u0442\u0435 \u0441\u043b\u0435\u0434 40 \u043c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u0441\u0435 \u043c\u0435\u0441\u0442\u044f\u0442 \u043a\u044a\u043c \u043a\u043e\u0440\u0435\u043c\u0430. "

    goto/16 :goto_1ed

    .line 375
    :cond_48e
    const-string v3, "in women after 40 fat moves to the belly. "

    goto/16 :goto_208

    .line 390
    :cond_492
    const-string v2, " (\u043f\u0440\u0438 \u0436\u0435\u043d\u0438\u0442\u0435 \u0441\u043b\u0435\u0434 \u043c\u0435\u043d\u043e\u043f\u0430\u0443\u0437\u0430)"

    goto/16 :goto_280

    .line 397
    :cond_496
    const-string v2, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->st(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x4

    if-eq v2, v3, :cond_4ab

    const-string v2, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->low(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2a6

    .line 398
    :cond_4ab
    const-string v2, "\u041f\u0430\u0437\u0435\u0442\u0435 \u0431\u0435\u043b\u0442\u044a\u043a\u0430 \u0438 \u0441\u044a\u043d\u044f; \u043f\u0440\u0438 \u0446\u0435\u043b \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u2014 200\u2013300 kcal \u043d\u0430\u0434 \u0434\u043d\u0435\u0432\u043d\u0438\u0442\u0435 \u043a\u0430\u043b\u043e\u0440\u0438\u0438."

    const-string v3, "Keep protein and sleep; for muscle gain \u2014 200\u2013300 kcal over the daily calories."

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2a6
.end method

.method static heart(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 645
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 646
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    const-string v2, "hr"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 647
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041f\u0443\u043b\u0441\u044a\u0442 \u043d\u0430 \u043a\u0430\u043d\u0442\u0430\u0440\u0430 \u0435 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u0443\u0434\u0430\u0440\u0430 \u0432 \u043c\u0438\u043d\u0443\u0442\u0430, \u043f\u0440\u0430\u0432. "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "The heart rate on the scale is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " bpm, standing. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 649
    const/16 v2, 0x64

    if-le v0, v2, :cond_62

    const-string v0, "\u0412\u0438\u0441\u043e\u043a \u0435: \u0441\u043b\u0435\u0434 \u043a\u0430\u0447\u0432\u0430\u043d\u0435 \u043f\u043e \u0441\u0442\u044a\u043b\u0431\u0438, \u043a\u0430\u0444\u0435, \u0441\u0442\u0440\u0435\u0441 \u0438\u043b\u0438 \u0430\u043a\u043e \u0442\u044f\u043b\u043e\u0442\u043e \u0441\u0435 \u0431\u043e\u0440\u0438 \u0441 \u043d\u0435\u0449\u043e. \u0418\u0437\u043c\u0435\u0440\u0435\u0442\u0435 \u043e\u0442\u043d\u043e\u0432\u043e \u0441\u043b\u0435\u0434 5 \u043c\u0438\u043d\u0443\u0442\u0438 \u0441\u0435\u0434\u043d\u0430\u043b\u0438. "

    const-string v2, "It is high: after stairs, coffee, stress or when the body fights something. Measure again after 5 minutes sitting. "

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_53
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 655
    const-string v0, "\u0412\u0430\u0448\u0430\u0442\u0430 \u0441\u0442\u043e\u0439\u043d\u043e\u0441\u0442"

    const-string v2, "Your value"

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 656
    return-void

    .line 653
    :cond_62
    const-string v0, "\u041f\u0440\u0430\u0432 \u043f\u0443\u043b\u0441\u044a\u0442 \u0435 \u0441 5\u201310 \u0443\u0434\u0430\u0440\u0430 \u043f\u043e-\u0432\u0438\u0441\u043e\u043a \u043e\u0442 \u043b\u0435\u0433\u043d\u0430\u043b; \u0437\u0430 \u043f\u0443\u043b\u0441 \u0432 \u043f\u043e\u043a\u043e\u0439 \u2014 \u0441\u0443\u0442\u0440\u0438\u043d \u0432 \u043b\u0435\u0433\u043b\u043e\u0442\u043e. "

    const-string v2, "Standing reads 5\u201310 beats above lying; for resting heart rate \u2014 in bed in the morning. "

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_53
.end method

.method static muscle(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/lang/String;Ljava/util/List;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 410
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 411
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 412
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->b:Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;

    .line 413
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->st(Ljava/lang/String;)I

    move-result v5

    .line 414
    const-string v6, "almi"

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_157

    .line 415
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u043d\u0430 \u0440\u044a\u0446\u0435\u0442\u0435 \u0438 \u043a\u0440\u0430\u043a\u0430\u0442\u0430 \u0441\u0430 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "almi"

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " \u043a\u0433 \u043d\u0430 \u043c\u00b2 \u0440\u044a\u0441\u0442. "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Arm and leg muscle is "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "almi"

    .line 416
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " kg per m\u00b2 of height. "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 415
    invoke-virtual {p0, v0, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 424
    :goto_6c
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 425
    const/4 v0, 0x4

    if-ne v5, v0, :cond_26b

    .line 426
    const-string v0, "\u041d\u0430\u0434 \u0441\u0440\u0435\u0434\u043d\u043e\u0442\u043e \u0437\u0430 \u043f\u043e\u043b\u0430 \u0438 \u0440\u044a\u0441\u0442\u0430 \u2014 \u0441\u0438\u043b\u043d\u0430 \u043e\u0441\u043d\u043e\u0432\u0430. "

    const-string v6, "Above average for sex and height \u2014 a strong base. "

    invoke-virtual {p0, v0, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 444
    :cond_7d
    :goto_7d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u0434\u0432\u0438\u0436\u0430\u0442 \u0431\u0430\u0437\u043e\u0432\u0438\u044f \u043c\u0435\u0442\u0430\u0431\u043e\u043b\u0438\u0437\u044a\u043c ("

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "bmr"

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " kcal) \u2014 \u0432\u0441\u0435\u043a\u0438 \u043a\u0433 \u043c\u0443\u0441\u043a\u0443\u043b \u0445\u0430\u0440\u0447\u0438 \u0435\u043d\u0435\u0440\u0433\u0438\u044f \u0438 \u0432 \u043f\u043e\u043a\u043e\u0439; \u0434\u044a\u0440\u0436\u0430\u0442 \u0438 \u0432\u043e\u0434\u0430\u0442\u0430 \u0432 \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435. "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Muscle drives the resting burn ("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "bmr"

    .line 446
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " kcal) \u2014 every kg burns energy at rest; it also holds the water in the cells. "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 444
    invoke-virtual {p0, v0, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 448
    const-string v0, "bal"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v6

    .line 449
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_11d

    const-wide/high16 v8, 0x4018000000000000L    # 6.0

    cmpl-double v0, v6, v8

    if-ltz v0, :cond_11d

    .line 450
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u041c\u0435\u0436\u0434\u0443 \u043b\u044f\u0432\u043e \u0438 \u0434\u044f\u0441\u043d\u043e \u0438\u043c\u0430 \u0440\u0430\u0437\u043b\u0438\u043a\u0430 "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " % \u2014 \u0432\u0438\u0436 \u201e\u041c\u0443\u0441\u043a\u0443\u043b\u0435\u043d \u0431\u0430\u043b\u0430\u043d\u0441\u201c. "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Left and right differ by "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 451
    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " % \u2014 see \"Muscle balance\". "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 450
    invoke-virtual {p0, v0, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 453
    :cond_11d
    if-nez v5, :cond_2e5

    .line 454
    const-string v0, "\u0421\u0438\u043b\u0430 2\u20133 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e (EMS 20 \u043c\u0438\u043d\u0443\u0442\u0438 \u0435 \u0434\u043e\u0441\u0442\u0430\u0442\u044a\u0447\u043d\u0430), 1,2\u20131,6 \u0433 \u0431\u0435\u043b\u0442\u044a\u043a \u043d\u0430 \u043a\u0433 \u0442\u0435\u0433\u043b\u043e \u0434\u043d\u0435\u0432\u043d\u043e, \u0441\u044a\u043d 7\u20138 \u0447. \u041f\u044a\u0440\u0432\u0438\u0442\u0435 \u043f\u0440\u043e\u043c\u0435\u043d\u0438 \u0441\u0435 \u0432\u0438\u0436\u0434\u0430\u0442 \u0441\u043b\u0435\u0434 6\u20138 \u0441\u0435\u0434\u043c\u0438\u0446\u0438."

    const-string v5, "Strength 2\u20133 times a week (20 min EMS is enough), 1.2\u20131.6 g protein per kg a day, 7\u20138 h sleep. First changes after 6\u20138 weeks."

    invoke-virtual {p0, v0, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 453
    :goto_127
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 460
    const-string v0, "\u0412\u0430\u0448\u0430\u0442\u0430 \u0441\u0442\u043e\u0439\u043d\u043e\u0441\u0442"

    const-string v5, "Your value"

    invoke-virtual {p0, v0, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 461
    const-string v0, "\u0417\u0430\u0449\u043e \u043c\u043e\u0436\u0435 \u0434\u0430 \u0435 \u0442\u0430\u043a\u0430"

    const-string v1, "Why it may be so"

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 462
    const-string v0, "\u0421\u0432\u044a\u0440\u0437\u0430\u043d\u043e \u0441"

    const-string v1, "Moves with"

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 463
    const-string v0, "\u041a\u0430\u043a\u0432\u043e \u043f\u043e\u043c\u0430\u0433\u0430"

    const-string v1, "What helps"

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 464
    return-void

    .line 417
    :cond_157
    const-string v6, "skel"

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1ab

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0421\u043a\u0435\u043b\u0435\u0442\u043d\u0438\u0442\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 (\u0442\u0435\u0437\u0438, \u043a\u043e\u0438\u0442\u043e \u0434\u0432\u0438\u0436\u0438\u0442\u0435 \u0438 EMS \u0442\u0440\u0435\u043d\u0438\u0440\u0430) \u0441\u0430 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "skel"

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " % \u043e\u0442 \u0442\u0435\u0433\u043b\u043e\u0442\u043e. "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Skeletal muscle (the muscle you move and EMS trains) is "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "skel"

    .line 418
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " % of the weight. "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 417
    invoke-virtual {p0, v0, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_6c

    .line 420
    :cond_1ab
    const-string v6, "lean"

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_21f

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0411\u0435\u0437\u043c\u0430\u0437\u043d\u0435\u043d\u0430\u0442\u0430 \u043c\u0430\u0441\u0430 \u0435 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "lean"

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u043a\u0433; \u0441\u043f\u0440\u044f\u043c\u043e \u0440\u044a\u0441\u0442\u0430 \u2014 \u0438\u043d\u0434\u0435\u043a\u0441 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->ffmi:D

    .line 421
    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ". "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Fat-free mass is "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "lean"

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " kg; for the height \u2014 index "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->ffmi:D

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ". "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 420
    invoke-virtual {p0, v6, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_6c

    .line 423
    :cond_21f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041c\u0443\u0441\u043a\u0443\u043b\u043d\u0430\u0442\u0430 \u043c\u0430\u0441\u0430 \u0435 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "muscle"

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " \u043a\u0433. "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Muscle mass is "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "muscle"

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " kg. "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v0, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_6c

    .line 428
    :cond_26b
    if-nez v5, :cond_2d8

    .line 429
    const-string v0, "\u041f\u043e\u0434 \u043d\u043e\u0440\u043c\u0430\u0442\u0430 \u2014 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u0441\u0430 \u043f\u043e-\u043c\u0430\u043b\u043a\u043e, \u043e\u0442\u043a\u043e\u043b\u043a\u043e\u0442\u043e \u0442\u044f\u043b\u043e\u0442\u043e \u0438\u043c\u0430 \u043d\u0443\u0436\u0434\u0430. "

    const-string v6, "Below the norm \u2014 less muscle than the body needs. "

    invoke-virtual {p0, v0, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 431
    const-string v0, "\u041c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u043d\u0430\u043c\u0430\u043b\u044f\u0432\u0430\u0442 \u0441\u043b\u0435\u0434 30\u201335 \u0433. (\u043e\u043a\u043e\u043b\u043e 1 % \u043d\u0430 \u0433\u043e\u0434\u0438\u043d\u0430 \u0431\u0435\u0437 \u0441\u0438\u043b\u043e\u0432\u043e \u043d\u0430\u0442\u043e\u0432\u0430\u0440\u0432\u0430\u043d\u0435), \u043f\u0440\u0438 \u043c\u0430\u043b\u043a\u043e \u0434\u0432\u0438\u0436\u0435\u043d\u0438\u0435, \u043c\u0430\u043b\u043a\u043e \u0431\u0435\u043b\u0442\u044a\u043a, \u0441\u043b\u0435\u0434 \u0431\u043e\u043b\u0435\u0441\u0442 \u0438\u043b\u0438 \u0434\u0438\u0435\u0442\u0438 \u0431\u0435\u0437 \u0441\u0438\u043b\u0430. "

    const-string v6, "Muscle declines after 30\u201335 (about 1 % a year without strength work), with little movement, little protein, after illness or diets without strength. "

    invoke-virtual {p0, v0, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 435
    const-string v0, "almi"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7d

    .line 436
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041f\u043e\u0434 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    if-eqz v0, :cond_2d2

    const-string v0, "7,0"

    :goto_29c
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " \u0435 \u043f\u0440\u0438\u0437\u043d\u0430\u043a \u0437\u0430 \u0441\u0430\u0440\u043a\u043e\u043f\u0435\u043d\u0438\u044f \u2014 \u0437\u0430\u0433\u0443\u0431\u0430 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u0441\u0438\u043b\u0430 \u0438 \u043c\u0430\u0441\u0430, \u043a\u043e\u044f\u0442\u043e \u043f\u043e\u0432\u0438\u0448\u0430\u0432\u0430 \u0440\u0438\u0441\u043a\u0430 \u043e\u0442 \u043f\u0430\u0434\u0430\u043d\u0435. "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Below "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 438
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    if-eqz v0, :cond_2d5

    const-string v0, "7.0"

    :goto_2bb
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " signals sarcopenia \u2014 muscle loss that raises the risk of falls. "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 436
    invoke-virtual {p0, v6, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_7d

    :cond_2d2
    const-string v0, "5,5"

    goto :goto_29c

    .line 438
    :cond_2d5
    const-string v0, "5.5"

    goto :goto_2bb

    .line 442
    :cond_2d8
    const-string v0, "\u0412 \u043d\u043e\u0440\u043c\u0430\u0442\u0430. "

    const-string v6, "Normal. "

    invoke-virtual {p0, v0, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_7d

    .line 458
    :cond_2e5
    const-string v0, "\u041f\u043e\u0434\u0434\u044a\u0440\u0436\u0430\u0439\u0442\u0435 \u0441\u044a\u0441 \u0441\u0438\u043b\u0430 1\u20132 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e \u0438 \u0434\u043e\u0441\u0442\u0430\u0442\u044a\u0447\u043d\u043e \u0431\u0435\u043b\u0442\u044a\u043a."

    const-string v5, "Keep it with strength 1\u20132 times a week and enough protein."

    invoke-virtual {p0, v0, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_127
.end method

.method static n0(D)Ljava/lang/String;
    .registers 4

    .prologue
    .line 89
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static n1(D)Ljava/lang/String;
    .registers 6

    .prologue
    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    .line 85
    mul-double v0, p0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-double v0, v0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static of(Ljava/lang/String;Lorg/json/JSONArray;IZIIZ)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/json/JSONArray;",
            "IZIIZ)",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;",
            ">;"
        }
    .end annotation

    .prologue
    .line 98
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 99
    if-eqz p1, :cond_14

    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    move-object v2, v0

    .line 100
    :goto_c
    if-eqz v2, :cond_12

    const/16 v0, 0x64

    if-ge p5, v0, :cond_17

    :cond_12
    move-object v0, v1

    .line 142
    :goto_13
    return-object v0

    .line 99
    :cond_14
    const/4 v0, 0x0

    move-object v2, v0

    goto :goto_c

    .line 103
    :cond_17
    new-instance v3, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;

    invoke-direct {v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;-><init>()V

    .line 104
    iput-object v2, v3, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    .line 105
    iput-boolean p3, v3, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    .line 106
    iput-boolean p6, v3, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->bg:Z

    .line 107
    iput p4, v3, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->age:I

    .line 108
    iput p5, v3, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->h:I

    .line 109
    const-string v0, "w"

    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v2, v0, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    iput-wide v4, v3, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->w:D

    .line 110
    add-int/lit8 v0, p2, -0x1

    :goto_32
    if-ltz v0, :cond_44

    .line 111
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 112
    if-eqz v4, :cond_60

    const-string v5, "fat"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_60

    .line 113
    iput-object v4, v3, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->prev:Lorg/json/JSONObject;

    .line 117
    :cond_44
    invoke-static {v2, p3, p4, p5, p6}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->metrics(Lorg/json/JSONObject;ZIIZ)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_63

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    .line 118
    iget-object v5, v3, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->by:Ljava/util/Map;

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->key:Ljava/lang/String;

    invoke-interface {v5, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4c

    .line 110
    :cond_60
    add-int/lit8 v0, v0, -0x1

    goto :goto_32

    .line 120
    :cond_63
    invoke-static {p1, p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->readiness(Lorg/json/JSONArray;I)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;

    move-result-object v0

    iput-object v0, v3, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->r:Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;

    .line 121
    invoke-static {v2, p3, p5}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->body(Lorg/json/JSONObject;ZI)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;

    move-result-object v0

    iput-object v0, v3, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->b:Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;

    .line 122
    const-string v0, "ecw"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_87

    const-string v0, "icw"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_87

    const-string v0, "water"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8f

    .line 123
    :cond_87
    invoke-static {v3, p0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->water(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/lang/String;Ljava/util/List;)V

    .line 141
    :cond_8a
    :goto_8a
    invoke-static {v3, p0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->change(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/lang/String;Ljava/util/List;)V

    move-object v0, v1

    .line 142
    goto :goto_13

    .line 124
    :cond_8f
    const-string v0, "fat"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a7

    const-string v0, "subc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a7

    const-string v0, "visc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ab

    .line 125
    :cond_a7
    invoke-static {v3, p0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->fat(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/lang/String;Ljava/util/List;)V

    goto :goto_8a

    .line 126
    :cond_ab
    const-string v0, "muscle"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_cb

    const-string v0, "skel"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_cb

    const-string v0, "lean"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_cb

    const-string v0, "almi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cf

    .line 127
    :cond_cb
    invoke-static {v3, p0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->muscle(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/lang/String;Ljava/util/List;)V

    goto :goto_8a

    .line 128
    :cond_cf
    const-string v0, "bal"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_db

    .line 129
    invoke-static {v3, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->balance(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/util/List;)V

    goto :goto_8a

    .line 130
    :cond_db
    const-string v0, "prot"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_eb

    const-string v0, "bone"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ef

    .line 131
    :cond_eb
    invoke-static {v3, p0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->build(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/lang/String;Ljava/util/List;)V

    goto :goto_8a

    .line 132
    :cond_ef
    const-string v0, "w"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_107

    const-string v0, "bmi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_107

    const-string v0, "obes"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10b

    .line 133
    :cond_107
    invoke-static {v3, p0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->weight(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/lang/String;Ljava/util/List;)V

    goto :goto_8a

    .line 134
    :cond_10b
    const-string v0, "bmr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11b

    const-string v0, "dci"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_120

    .line 135
    :cond_11b
    invoke-static {v3, p0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->energy(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_8a

    .line 136
    :cond_120
    const-string v0, "page"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_130

    const-string v0, "score"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_135

    .line 137
    :cond_130
    invoke-static {v3, p0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->summary(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_8a

    .line 138
    :cond_135
    const-string v0, "hr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8a

    .line 139
    invoke-static {v3, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->heart(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/util/List;)V

    goto/16 :goto_8a
.end method

.method public static plain(Ljava/util/List;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    .line 687
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 688
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;

    .line 689
    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;->head:Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;->body:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9

    .line 691
    :cond_33
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static signed(DLjava/lang/String;)Ljava/lang/String;
    .registers 7

    .prologue
    const-wide/16 v2, 0x0

    .line 93
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    cmpl-double v0, p0, v2

    if-lez v0, :cond_26

    const-string v0, "+"

    :goto_d
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_26
    cmpg-double v0, p0, v2

    if-gez v0, :cond_2d

    const-string v0, "\u2212"

    goto :goto_d

    :cond_2d
    const-string v0, ""

    goto :goto_d
.end method

.method static summary(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/lang/String;Ljava/util/List;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/4 v8, 0x4

    const-wide/16 v6, 0x0

    .line 614
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 615
    const-string v0, "page"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_146

    .line 616
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->b:Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->physicalAge:D

    .line 617
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0422\u044f\u043b\u043e\u0442\u043e \u0432\u0438 \u043e\u0442\u0433\u043e\u0432\u0430\u0440\u044f \u043d\u0430 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " \u0433. \u043f\u0440\u0438 \u0440\u0435\u0430\u043b\u043d\u0438 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->age:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ". "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Your body matches "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 618
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " at an actual "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->age:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ". "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 617
    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 619
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0421\u043c\u044f\u0442\u0430 \u0441\u0435 \u043e\u0442 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v0, "muscle"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->st(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v8, :cond_11a

    const-string v0, "\u043d\u0430\u0434 \u0441\u0440\u0435\u0434\u043d\u043e\u0442\u043e \u2014 \u043f\u043e\u0434\u043c\u043b\u0430\u0434\u044f\u0432\u0430"

    .line 620
    :goto_82
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "), \u043c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 621
    const-string v0, "fat"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->high(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12a

    const-string v0, "\u043d\u0430\u0434 \u043d\u043e\u0440\u043c\u0430\u0442\u0430 \u2014 \u0441\u044a\u0441\u0442\u0430\u0440\u044f\u0432\u0430\u0442"

    :goto_96
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 622
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->b:Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->restHr:D

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_12e

    const-string v0, ""

    :goto_ac
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ". "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "It comes from muscle ("

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 623
    const-string v0, "muscle"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->st(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v8, :cond_132

    const-string v0, "above average \u2014 younger"

    .line 624
    :goto_cf
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "), fat ("

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 625
    const-string v0, "fat"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->high(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_140

    const-string v0, "above the norm \u2014 older"

    :goto_e3
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 626
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->b:Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->restHr:D

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_143

    const-string v0, ""

    :goto_f9
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ". "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 619
    invoke-virtual {p0, v2, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 641
    :goto_10e
    const-string v0, "\u0412\u0430\u0448\u0430\u0442\u0430 \u0441\u0442\u043e\u0439\u043d\u043e\u0441\u0442"

    const-string v2, "Your value"

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 642
    return-void

    .line 620
    :cond_11a
    const-string v0, "muscle"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->low(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_126

    const-string v0, "\u043f\u043e\u0434 \u043d\u043e\u0440\u043c\u0430\u0442\u0430 \u2014 \u0441\u044a\u0441\u0442\u0430\u0440\u044f\u0432\u0430"

    goto/16 :goto_82

    :cond_126
    const-string v0, "\u0432 \u043d\u043e\u0440\u043c\u0430\u0442\u0430"

    goto/16 :goto_82

    .line 621
    :cond_12a
    const-string v0, "\u0432 \u043d\u043e\u0440\u043c\u0430\u0442\u0430 \u0438\u043b\u0438 \u043f\u043e\u0434 \u043d\u0435\u044f"

    goto/16 :goto_96

    .line 622
    :cond_12e
    const-string v0, " \u0438 \u043f\u0443\u043b\u0441\u0430 \u0432 \u043f\u043e\u043a\u043e\u0439"

    goto/16 :goto_ac

    .line 624
    :cond_132
    const-string v0, "muscle"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->low(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13d

    const-string v0, "below the norm \u2014 older"

    goto :goto_cf

    :cond_13d
    const-string v0, "normal"

    goto :goto_cf

    .line 625
    :cond_140
    const-string v0, "normal or under"

    goto :goto_e3

    .line 626
    :cond_143
    const-string v0, " and resting heart rate"

    goto :goto_f9

    .line 628
    :cond_146
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    iget v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->age:I

    iget v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->h:I

    invoke-static {v0, v2, v3, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->control(Lorg/json/JSONObject;ZII)Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;

    move-result-object v0

    .line 629
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041e\u0446\u0435\u043d\u043a\u0430\u0442\u0430 \u0435 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "score"

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u043e\u0442 100. \u0417\u0430\u043f\u043e\u0447\u0432\u0430 \u043e\u0442 80; "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "The score is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "score"

    .line 630
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " of 100. It starts at 80; "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 629
    invoke-virtual {p0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 631
    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->fat:D

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_1f4

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->fat:D

    cmpg-double v2, v2, v6

    if-gez v2, :cond_1f4

    .line 632
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0438\u0437\u043b\u0438\u0448\u043d\u0438\u0442\u0435 ~"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->fat:D

    neg-double v4, v4

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u043a\u0433 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u043e\u0442\u043d\u0435\u043c\u0430\u0442 \u0442\u043e\u043b\u043a\u043e\u0432\u0430 \u0442\u043e\u0447\u043a\u0438; "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "the extra ~"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->fat:D

    neg-double v4, v4

    .line 633
    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " kg of fat take as many points; "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 632
    invoke-virtual {p0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 635
    :cond_1f4
    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->muscle:D

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_247

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->muscle:D

    cmpl-double v2, v2, v6

    if-lez v2, :cond_247

    .line 636
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u043b\u0438\u043f\u0441\u0432\u0430\u0449\u0438\u0442\u0435 ~"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->muscle:D

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u043a\u0433 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u2014 \u0441\u044a\u0449\u043e; "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "the missing ~"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->muscle:D

    .line 637
    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " kg of muscle too; "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 636
    invoke-virtual {p0, v2, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 639
    :cond_247
    const-string v0, "\u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u043d\u0430\u0434 \u043d\u043e\u0440\u043c\u0430\u0442\u0430 \u0434\u043e\u0431\u0430\u0432\u044f\u0442. "

    const-string v2, "muscle over the norm adds. "

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_10e
.end method

.method static water(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/lang/String;Ljava/util/List;)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 159
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->ecwPct(Lorg/json/JSONObject;)D

    move-result-wide v6

    .line 160
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    const-string v3, "water"

    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    .line 161
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->w:D

    mul-double/2addr v2, v4

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double v8, v2, v8

    .line 162
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 163
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    .line 164
    const-string v2, "water"

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_cf

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_cf

    .line 165
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0412\u043e\u0434\u0430\u0442\u0430 \u0435 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u043a\u0433 \u2014 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " % \u043e\u0442 \u0442\u0435\u0433\u043b\u043e\u0442\u043e. "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Water is "

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 166
    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v14, " kg \u2014 "

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v14, " % of the weight. "

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 165
    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    const-string v2, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->high(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_c2

    const-string v2, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->st(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_10e

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    if-eqz v2, :cond_10b

    const/16 v2, 0x37

    :goto_bd
    int-to-double v2, v2

    cmpg-double v2, v4, v2

    if-gez v2, :cond_10e

    .line 168
    :cond_c2
    const-string v2, "\u041c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u043f\u043e\u0447\u0442\u0438 \u043d\u0435 \u0434\u044a\u0440\u0436\u0430\u0442 \u0432\u043e\u0434\u0430 (\u043e\u043a\u043e\u043b\u043e 10 %), \u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u2014 \u043e\u043a\u043e\u043b\u043e 75 %. \u0417\u0430\u0442\u043e\u0432\u0430 \u043f\u0440\u0438 \u043f\u043e\u0432\u0435\u0447\u0435 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u043f\u0440\u043e\u0446\u0435\u043d\u0442\u044a\u0442 \u0432\u043e\u0434\u0430 \u043f\u0430\u0434\u0430, \u0431\u0435\u0437 \u0442\u044f\u043b\u043e\u0442\u043e \u0434\u0430 \u0435 \u0436\u0430\u0434\u043d\u043e. "

    const-string v3, "Fat holds little water (about 10 %), muscle about 75 %. With more fat the water % drops without the body being thirsty. "

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    :cond_cf
    :goto_cf
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-eqz v2, :cond_127

    .line 178
    const-string v2, "water"

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ec

    .line 179
    const-string v2, "\u0422\u043e\u0437\u0438 \u043a\u0430\u043d\u0442\u0430\u0440 \u043c\u0435\u0440\u0438 \u0441 \u0435\u0434\u043d\u0430 \u0447\u0435\u0441\u0442\u043e\u0442\u0430 \u2014 \u0440\u0430\u0437\u0434\u0435\u043b\u044f\u043d\u0435 \u043d\u0430 \u0432\u043e\u0434\u0430 \u0432 \u0438 \u0438\u0437\u0432\u044a\u043d \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435 \u043d\u044f\u043c\u0430."

    const-string v3, "This scale uses one frequency \u2014 no split into water inside and outside the cells."

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    :cond_ec
    const-string v2, "\u0412\u0430\u0448\u0430\u0442\u0430 \u0441\u0442\u043e\u0439\u043d\u043e\u0441\u0442"

    const-string v3, "Your value"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p2

    invoke-static {v0, v2, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 183
    const-string v2, "\u041a\u0430\u043a\u0432\u043e \u043f\u043e\u043c\u0430\u0433\u0430"

    const-string v3, "What helps"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p2

    invoke-static {v0, v2, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 318
    :goto_10a
    return-void

    .line 167
    :cond_10b
    const/16 v2, 0x32

    goto :goto_bd

    .line 172
    :cond_10e
    const-string v2, "muscle"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->st(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x4

    if-ne v2, v3, :cond_cf

    .line 173
    const-string v2, "\u0412\u0438\u0441\u043e\u043a\u0438\u044f\u0442 \u0434\u044f\u043b \u0432\u043e\u0434\u0430 \u0438\u0434\u0432\u0430 \u0433\u043b\u0430\u0432\u043d\u043e \u043e\u0442 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u2014 \u0442\u0435 \u0441\u0430 \u043e\u043a\u043e\u043b\u043e \u0442\u0440\u0438 \u0447\u0435\u0442\u0432\u044a\u0440\u0442\u0438 \u0432\u043e\u0434\u0430. "

    const-string v3, "The high water share comes mainly from muscle \u2014 about three quarters water. "

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_cf

    .line 186
    :cond_127
    mul-double v2, v8, v6

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v4

    sub-double v4, v8, v2

    .line 187
    const-string v8, "icw"

    move-object/from16 v0, p1

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_17b

    .line 188
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0412\u044a\u0442\u0440\u0435\u043a\u043b\u0435\u0442\u044a\u0447\u043d\u0430\u0442\u0430 \u0432\u043e\u0434\u0430 \u0435 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u043a\u0433 \u2014 \u0432\u043e\u0434\u0430\u0442\u0430 \u0432\u044a\u0442\u0440\u0435 \u0432 \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435, \u0433\u043b\u0430\u0432\u043d\u043e \u0432 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435. \u0422\u044f \u0435 \u201e\u0440\u0430\u0431\u043e\u0442\u0435\u0449\u0430\u0442\u0430\u201c \u0432\u043e\u0434\u0430: \u0440\u0430\u0441\u0442\u0435 \u0441 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u0438 \u0441 \u0434\u043e\u0431\u0440\u043e\u0442\u043e \u0432\u044a\u0437\u0441\u0442\u0430\u043d\u043e\u0432\u044f\u0432\u0430\u043d\u0435. "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Intracellular water is "

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 190
    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v14, " kg \u2014 the water inside the cells, mostly in muscle. It is the working water: it grows with muscle and good recovery. "

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 188
    move-object/from16 v0, p0

    invoke-virtual {v0, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    :cond_17b
    const-string v8, "water"

    move-object/from16 v0, p1

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_222

    .line 194
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0418\u0437\u0432\u044a\u043d \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435 (\u043a\u0440\u044a\u0432, \u043b\u0438\u043c\u0444\u0430, \u043c\u0435\u0436\u0434\u0443\u043a\u043b\u0435\u0442\u044a\u0447\u043d\u0430 \u0442\u0435\u0447\u043d\u043e\u0441\u0442): "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u043a\u0433, "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 195
    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " %. \u0412 \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435 (\u0433\u043b\u0430\u0432\u043d\u043e \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435): "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u043a\u0433, "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    sub-double/2addr v14, v6

    invoke-static {v14, v15}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " %. "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Outside the cells (blood, lymph, fluid between cells): "

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 197
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " kg, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " %. Inside the cells (mostly muscle): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 198
    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " kg, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    sub-double/2addr v4, v6

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " %. "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 194
    move-object/from16 v0, p0

    invoke-virtual {v0, v8, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    :cond_222
    const-wide/high16 v2, 0x4042000000000000L    # 36.0

    cmpg-double v2, v6, v2

    if-gez v2, :cond_269

    .line 201
    const-string v2, "\u041a\u043b\u0435\u0442\u043a\u0438\u0442\u0435 \u0434\u044a\u0440\u0436\u0430\u0442 \u043f\u043e\u0432\u0435\u0447\u0435 \u0432\u043e\u0434\u0430 \u043e\u0442 \u043e\u0431\u0438\u0447\u0430\u0439\u043d\u043e\u0442\u043e \u2014 \u0442\u0430\u043a\u0430 \u0438\u0437\u0433\u043b\u0435\u0436\u0434\u0430 \u0442\u044f\u043b\u043e \u0441 \u043c\u043d\u043e\u0433\u043e \u043c\u0443\u0441\u043a\u0443\u043b\u0438, \u0434\u043e\u0431\u0440\u0435 \u0432\u044a\u0437\u0441\u0442\u0430\u043d\u043e\u0432\u0435\u043d\u043e \u0438 \u0445\u0438\u0434\u0440\u0430\u0442\u0438\u0440\u0430\u043d\u043e. \u041f\u0440\u0438\u0437\u043d\u0430\u043a \u0437\u0430 \u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0435 \u043d\u0430 \u0432\u043e\u0434\u0430 \u043d\u044f\u043c\u0430."

    const-string v3, "The cells hold more water than usual \u2014 the picture of a muscular, recovered, hydrated body. No sign of water retention."

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    :goto_235
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->r:Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;

    .line 217
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 218
    invoke-virtual {v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->known()Z

    move-result v2

    if-eqz v2, :cond_2a2

    .line 219
    const/4 v2, 0x0

    :goto_245
    const/4 v3, 0x5

    if-ge v2, v3, :cond_2a2

    .line 220
    iget-object v3, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->swell:[D

    aget-wide v14, v3, v2

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-nez v3, :cond_266

    iget-object v3, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->swell:[D

    aget-wide v14, v3, v2

    const-wide v16, 0x3ff3333333333333L    # 1.2

    cmpl-double v3, v14, v16

    if-ltz v3, :cond_266

    .line 221
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 219
    :cond_266
    add-int/lit8 v2, v2, 0x1

    goto :goto_245

    .line 205
    :cond_269
    const-wide v2, 0x4043800000000000L    # 39.0

    cmpg-double v2, v6, v2

    if-gtz v2, :cond_280

    .line 206
    const-string v2, "\u0420\u0430\u0437\u043f\u0440\u0435\u0434\u0435\u043b\u0435\u043d\u0438\u0435\u0442\u043e \u0435 \u043d\u043e\u0440\u043c\u0430\u043b\u043d\u043e (36\u201339 % \u0438\u0437\u0432\u044a\u043d \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435). \u0422\u044f\u043b\u043e\u0442\u043e \u043d\u0435 \u0437\u0430\u0434\u044a\u0440\u0436\u0430 \u0432\u043e\u0434\u0430."

    const-string v3, "The split is normal (36\u201339 % outside the cells). The body is not retaining water."

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_235

    .line 208
    :cond_280
    const-wide/high16 v2, 0x4044000000000000L    # 40.0

    cmpg-double v2, v6, v2

    if-gtz v2, :cond_294

    .line 209
    const-string v2, "\u041c\u0430\u043b\u043a\u043e \u043f\u043e\u0432\u0435\u0447\u0435 \u0432\u043e\u0434\u0430 \u0435 \u0438\u0437\u0432\u044a\u043d \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435 \u043e\u0442 \u043e\u0431\u0438\u0447\u0430\u0439\u043d\u043e\u0442\u043e \u2014 \u043b\u0435\u043a \u043f\u0440\u0438\u0437\u043d\u0430\u043a \u0437\u0430 \u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0435 \u043d\u0430 \u0442\u0435\u0447\u043d\u043e\u0441\u0442\u0438."

    const-string v3, "Slightly more water outside the cells than usual \u2014 a mild sign of fluid retention."

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_235

    .line 212
    :cond_294
    const-string v2, "\u041f\u043e\u0432\u0435\u0447\u0435 \u0432\u043e\u0434\u0430 \u0435 \u0438\u0437\u0432\u044a\u043d \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435, \u043e\u0442\u043a\u043e\u043b\u043a\u043e\u0442\u043e \u0442\u0440\u044f\u0431\u0432\u0430 \u2014 \u0442\u044f\u043b\u043e\u0442\u043e \u0437\u0430\u0434\u044a\u0440\u0436\u0430 \u0442\u0435\u0447\u043d\u043e\u0441\u0442\u0438 \u0432 \u0442\u044a\u043a\u0430\u043d\u0438\u0442\u0435."

    const-string v3, "More water is outside the cells than it should be \u2014 the body is holding fluid in the tissues."

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_235

    .line 225
    :cond_2a2
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2c8

    const/4 v2, 0x1

    .line 226
    :goto_2a9
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v3, v2

    :goto_2ae
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2cc

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 227
    const/4 v9, 0x3

    if-eq v2, v9, :cond_2c4

    const/4 v9, 0x4

    if-ne v2, v9, :cond_2ca

    :cond_2c4
    const/4 v2, 0x1

    :goto_2c5
    and-int/2addr v2, v3

    move v3, v2

    .line 228
    goto :goto_2ae

    .line 225
    :cond_2c8
    const/4 v2, 0x0

    goto :goto_2a9

    .line 227
    :cond_2ca
    const/4 v2, 0x0

    goto :goto_2c5

    .line 229
    :cond_2cc
    invoke-virtual {v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->known()Z

    move-result v2

    if-eqz v2, :cond_3f2

    iget-wide v14, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->dry:D

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_2e2

    iget-wide v14, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->dry:D

    const-wide/high16 v16, 0x4014000000000000L    # 5.0

    cmpl-double v2, v14, v16

    if-gez v2, :cond_2f2

    :cond_2e2
    iget-wide v14, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->weight:D

    .line 230
    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_3f2

    iget-wide v14, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->weight:D

    const-wide/high16 v16, -0x4000000000000000L    # -2.0

    cmpg-double v2, v14, v16

    if-gtz v2, :cond_3f2

    :cond_2f2
    const/4 v2, 0x1

    move v4, v2

    .line 231
    :goto_2f4
    invoke-virtual {v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->known()Z

    move-result v2

    if-nez v2, :cond_3f6

    .line 232
    const-string v2, "\u0417\u0430 \u0434\u0430 \u0441\u0435 \u0432\u0438\u0434\u0438 \u0434\u0430\u043b\u0438 \u0442\u044f\u043b\u043e\u0442\u043e \u0437\u0430\u0434\u044a\u0440\u0436\u0430 \u0432\u043e\u0434\u0430 \u0421\u0415\u0413\u0410, \u043a\u0430\u043d\u0442\u0430\u0440\u044a\u0442 \u0441\u0440\u0430\u0432\u043d\u044f\u0432\u0430 \u0441 \u0432\u0430\u0448\u0438\u0442\u0435 \u043e\u0431\u0438\u0447\u0430\u0439\u043d\u0438 \u0441\u0442\u043e\u0439\u043d\u043e\u0441\u0442\u0438 \u2014 \u0442\u0440\u044f\u0431\u0432\u0430\u0442 \u043f\u043e\u043d\u0435 2\u20133 \u0438\u0437\u043c\u0435\u0440\u0432\u0430\u043d\u0438\u044f \u043f\u043e \u0435\u0434\u043d\u043e \u0438 \u0441\u044a\u0449\u043e \u0432\u0440\u0435\u043c\u0435 \u043d\u0430 \u0434\u0435\u043d\u044f. "

    const-string v3, "To see whether the body holds water NOW, the scale compares with your usual values \u2014 it needs 2\u20133 weigh-ins at the same time of day. "

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 273
    :goto_307
    const-wide v2, 0x4043800000000000L    # 39.0

    cmpl-double v2, v6, v2

    if-gtz v2, :cond_317

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x3

    if-lt v2, v3, :cond_324

    .line 274
    :cond_317
    const-string v2, "\u0412\u044a\u0437\u043f\u0430\u043b\u0435\u043d\u0438\u0435 \u0441\u044a\u0449\u043e \u0438\u0437\u043a\u0430\u0440\u0432\u0430 \u0442\u0435\u0447\u043d\u043e\u0441\u0442 \u043e\u0442 \u0441\u044a\u0434\u043e\u0432\u0435\u0442\u0435 \u0432 \u0442\u044a\u043a\u0430\u043d\u0438\u0442\u0435 \u0438 \u0432\u0434\u0438\u0433\u0430 \u0442\u043e\u0437\u0438 \u0434\u044f\u043b \u2014 \u043d\u043e \u043a\u0430\u043d\u0442\u0430\u0440\u044a\u0442 \u043d\u0435 \u043c\u043e\u0436\u0435 \u0434\u0430 \u043a\u0430\u0436\u0435 \u0434\u0430\u043b\u0438 \u0435 \u0432\u044a\u0437\u043f\u0430\u043b\u0435\u043d\u0438\u0435; \u0442\u043e\u0439 \u0432\u0438\u0436\u0434\u0430 \u0441\u0430\u043c\u043e, \u0447\u0435 \u0432\u043e\u0434\u0430\u0442\u0430 \u0435 \u043f\u0440\u0435\u0440\u0430\u0437\u043f\u0440\u0435\u0434\u0435\u043b\u0435\u043d\u0430. "

    const-string v3, "Inflammation also pushes fluid from the vessels into the tissues and raises this share \u2014 the scale cannot tell whether it is inflammation; it only sees the water moved. "

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 280
    :cond_324
    const-string v2, "muscle"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->st(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x4

    if-eq v2, v3, :cond_33a

    const-string v2, "skel"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->st(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x4

    if-ne v2, v3, :cond_5ec

    .line 281
    :cond_33a
    const-string v2, "\u041f\u043e\u0432\u0435\u0447\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u2192 \u043f\u043e\u0432\u0435\u0447\u0435 \u0432\u043e\u0434\u0430 \u0432 \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435 \u0438 \u043f\u043e-\u043d\u0438\u0441\u044a\u043a \u0434\u044f\u043b \u0438\u0437\u0432\u044a\u043d \u0442\u044f\u0445. "

    const-string v3, "More muscle \u2192 more water in the cells and a lower share outside. "

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 288
    :cond_347
    :goto_347
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    invoke-static {v2, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->cellMass(Lorg/json/JSONObject;D)D

    move-result-wide v2

    .line 289
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_398

    .line 290
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u041a\u043b\u0435\u0442\u044a\u0447\u043d\u0430\u0442\u0430 \u043c\u0430\u0441\u0430 (\u0432\u043e\u0434\u0430 \u0432 \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435 + \u0431\u0435\u043b\u0442\u044a\u043a) \u0435 "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, " \u043a\u0433 \u2014 \u0442\u043e\u0432\u0430 \u0435 \u201e\u0436\u0438\u0432\u0430\u0442\u0430\u201c, \u0440\u0430\u0431\u043e\u0442\u0435\u0449\u0430\u0442\u0430 \u0447\u0430\u0441\u0442 \u043e\u0442 \u0442\u044f\u043b\u043e\u0442\u043e. "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Cell mass (water in the cells + protein) is "

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 292
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " kg \u2014 the living, working part of the body. "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 290
    move-object/from16 v0, p0

    invoke-virtual {v0, v5, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 295
    :cond_398
    const-string v2, "\u0422\u043e\u043a\u044a\u0442 \u043d\u0430 EMS \u043c\u0438\u043d\u0430\u0432\u0430 \u043f\u043e-\u043b\u0435\u0441\u043d\u043e \u043f\u0440\u0435\u0437 \u0434\u043e\u0431\u0440\u0435 \u0445\u0438\u0434\u0440\u0430\u0442\u0438\u0440\u0430\u043d\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0438; \u043f\u0440\u0438 \u043f\u043e\u0434\u0443\u0432\u0430\u043d\u0435 \u0442\u044a\u043a\u0430\u043d\u0442\u0430 \u0435 \u043f\u043e-\u0447\u0443\u0432\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u043d\u0430."

    const-string v3, "EMS current passes more easily through well-hydrated muscle; swollen tissue is more sensitive."

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 299
    if-eqz v4, :cond_60f

    .line 300
    const-string v2, "\u041f\u0438\u0439\u0442\u0435 \u0432\u043e\u0434\u0430 \u043f\u0440\u0435\u0437 \u0434\u0435\u043d\u044f (\u043e\u043a\u043e\u043b\u043e 30\u201335 \u043c\u043b \u043d\u0430 \u043a\u0433 \u0442\u0435\u0433\u043b\u043e), \u043f\u043e\u0432\u0435\u0447\u0435 \u043f\u0440\u0438 \u0436\u0435\u0433\u0430 \u0438 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430. "

    const-string v3, "Drink through the day (about 30\u201335 ml per kg), more in heat and training. "

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    :goto_3b4
    const-string v2, "\u0412\u0430\u0448\u0430\u0442\u0430 \u0441\u0442\u043e\u0439\u043d\u043e\u0441\u0442"

    const-string v3, "Your value"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p2

    invoke-static {v0, v2, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 315
    const-string v2, "\u0417\u0430\u0434\u044a\u0440\u0436\u0430 \u043b\u0438 \u0442\u044f\u043b\u043e\u0442\u043e \u0432\u043e\u0434\u0430 \u0438 \u0437\u0430\u0449\u043e"

    const-string v3, "Is the body holding water, and why"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p2

    invoke-static {v0, v2, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 316
    const-string v2, "\u0421\u0432\u044a\u0440\u0437\u0430\u043d\u043e \u0441"

    const-string v3, "Moves with"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p2

    invoke-static {v0, v2, v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 317
    const-string v2, "\u041a\u0430\u043a\u0432\u043e \u043f\u043e\u043c\u0430\u0433\u0430"

    const-string v3, "What helps"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p2

    invoke-static {v0, v2, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    goto/16 :goto_10a

    .line 230
    :cond_3f2
    const/4 v2, 0x0

    move v4, v2

    goto/16 :goto_2f4

    .line 236
    :cond_3f6
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_40d

    if-nez v4, :cond_40d

    .line 237
    const-string v2, "\u0421\u043f\u0440\u044f\u043c\u043e \u0432\u0430\u0448\u0438\u0442\u0435 \u043e\u0431\u0438\u0447\u0430\u0439\u043d\u0438 \u0441\u0442\u043e\u0439\u043d\u043e\u0441\u0442\u0438 \u043d\u044f\u043c\u0430 \u043f\u043e\u0434\u0443\u0432\u0430\u043d\u0435 \u0432 \u043d\u0438\u043a\u043e\u044f \u0437\u043e\u043d\u0430. "

    const-string v3, "Against your usual values no zone is swollen. "

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_307

    .line 239
    :cond_40d
    if-eqz v4, :cond_4b2

    .line 240
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0421\u043f\u0440\u044f\u043c\u043e \u043e\u0431\u0438\u0447\u0430\u0439\u043d\u043e\u0442\u043e \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435 \u0441\u0430 \u043f\u043e-\u0441\u0443\u0445\u0438"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v14, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->weight:D

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_4ac

    iget-wide v14, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->weight:D

    const-wide/16 v16, 0x0

    cmpg-double v2, v14, v16

    if-gez v2, :cond_4ac

    .line 241
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, " \u0438 \u0442\u0435\u0433\u043b\u043e\u0442\u043e \u0435 \u0441 "

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v14, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->weight:D

    neg-double v14, v14

    invoke-static {v14, v15}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, " % \u043f\u043e-\u043d\u0438\u0441\u043a\u043e"

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_44a
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u2014 \u043d\u0430\u0439-\u0447\u0435\u0441\u0442\u043e \u043e\u0442 \u043d\u0435\u0434\u043e\u0441\u0442\u0430\u0442\u044a\u0447\u043d\u043e \u043f\u0438\u0435\u043d\u0435, \u0438\u0437\u043f\u043e\u0442\u044f\u0432\u0430\u043d\u0435 (\u0436\u0435\u0433\u0430, \u0441\u0430\u0443\u043d\u0430, \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430 \u0431\u0435\u0437 \u0432\u043e\u0434\u0430), \u0430\u043b\u043a\u043e\u0445\u043e\u043b \u043f\u0440\u0435\u0434\u043d\u0430\u0442\u0430 \u0432\u0435\u0447\u0435\u0440 \u0438\u043b\u0438 \u043a\u0430\u0444\u0435. "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Against your usual the cells are drier"

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 243
    iget-wide v14, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->weight:D

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_4af

    iget-wide v14, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->weight:D

    const-wide/16 v16, 0x0

    cmpg-double v2, v14, v16

    if-gez v2, :cond_4af

    .line 244
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, " and the weight "

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v14, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->weight:D

    neg-double v14, v14

    invoke-static {v14, v15}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " % lower"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_493
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " \u2014 most often too little drink, sweating (heat, sauna, training without water), alcohol the night before or coffee. "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 240
    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_307

    .line 241
    :cond_4ac
    const-string v2, ""

    goto :goto_44a

    .line 244
    :cond_4af
    const-string v2, ""

    goto :goto_493

    .line 246
    :cond_4b2
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    const/4 v5, 0x3

    if-lt v2, v5, :cond_50c

    .line 247
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0412\u043e\u0434\u0430\u0442\u0430 \u0441\u0435 \u0435 \u0443\u0432\u0435\u043b\u0438\u0447\u0438\u043b\u0430 \u0432 \u0446\u044f\u043b\u043e\u0442\u043e \u0442\u044f\u043b\u043e \u0441\u043f\u0440\u044f\u043c\u043e \u043e\u0431\u0438\u0447\u0430\u0439\u043d\u043e\u0442\u043e. \u0427\u0435\u0441\u0442\u0438 \u043f\u0440\u0438\u0447\u0438\u043d\u0438: \u0441\u043e\u043b\u0435\u043d\u0430 \u0445\u0440\u0430\u043d\u0430 \u0438\u043b\u0438 \u043c\u043d\u043e\u0433\u043e \u0432\u044a\u0433\u043b\u0435\u0445\u0438\u0434\u0440\u0430\u0442\u0438 \u043f\u0440\u0435\u0434\u043d\u0438\u044f \u0434\u0435\u043d, \u0430\u043b\u043a\u043e\u0445\u043e\u043b, \u043c\u0430\u043b\u043a\u043e \u0441\u044a\u043d, \u0436\u0435\u0433\u0430, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 249
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    if-eqz v2, :cond_506

    const-string v2, ""

    :goto_4cc
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u0442\u0435\u0436\u043a\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430 \u0432 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0442\u0435 1\u20133 \u0434\u043d\u0438, \u0437\u0430\u043f\u043e\u0447\u0432\u0430\u0449\u0430 \u043d\u0430\u0441\u0442\u0438\u043d\u043a\u0430 \u0438\u043b\u0438 \u0434\u0440\u0443\u0433\u0430 \u0438\u043d\u0444\u0435\u043a\u0446\u0438\u044f. "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Water rose in the whole body against your usual. Common causes: salty food or many carbs the day before, alcohol, little sleep, heat, "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 252
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    if-eqz v2, :cond_509

    const-string v2, ""

    :goto_4ed
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "a hard session in the last 1\u20133 days, a starting cold or other infection. "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 247
    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_307

    .line 249
    :cond_506
    const-string v2, "\u0434\u043d\u0438\u0442\u0435 \u043f\u0440\u0435\u0434\u0438 \u043c\u0435\u043d\u0441\u0442\u0440\u0443\u0430\u0446\u0438\u044f, "

    goto :goto_4cc

    .line 252
    :cond_509
    const-string v2, "the days before a period, "

    goto :goto_4ed

    .line 254
    :cond_50c
    if-eqz v3, :cond_565

    .line 255
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041f\u043e\u0432\u0435\u0447\u0435 \u0432\u043e\u0434\u0430 \u0438\u043c\u0430 \u0441\u0430\u043c\u043e \u0432 \u043a\u0440\u0430\u043a\u0430\u0442\u0430. \u041d\u0430\u0439-\u0447\u0435\u0441\u0442\u043e \u0435 \u043e\u0442 \u0433\u0440\u0430\u0432\u0438\u0442\u0430\u0446\u0438\u044f\u0442\u0430 \u2014 \u0434\u044a\u043b\u0433\u043e \u0441\u0442\u043e\u0435\u043d\u0435 \u0438\u043b\u0438 \u0441\u0435\u0434\u0435\u043d\u0435, \u0436\u0435\u0433\u0430, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 256
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->hour()I

    move-result v2

    const/16 v5, 0xf

    if-lt v2, v5, :cond_55f

    const-string v2, "\u0430 \u0438 \u0438\u0437\u043c\u0435\u0440\u0432\u0430\u043d\u0435\u0442\u043e \u0435 \u0441\u043b\u0435\u0434\u043e\u0431\u0435\u0434/\u0432\u0435\u0447\u0435\u0440, \u043a\u043e\u0433\u0430\u0442\u043e \u0442\u043e\u0432\u0430 \u0435 \u043d\u043e\u0440\u043c\u0430\u043b\u043d\u043e. "

    .line 257
    :goto_523
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u0410\u043a\u043e \u0435 \u0432\u0441\u0435\u043a\u0438 \u0434\u0435\u043d \u0438 \u0441 \u0432\u0438\u0434\u0438\u043c \u043e\u0442\u043e\u043a \u043d\u0430 \u0433\u043b\u0435\u0437\u0435\u043d\u0438\u0442\u0435 \u2014 \u0437\u0430 \u043b\u0435\u043a\u0430\u0440 (\u0432\u0435\u043d\u0438, \u0441\u044a\u0440\u0446\u0435, \u0431\u044a\u0431\u0440\u0435\u0446\u0438). "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Only the legs hold more water. Most often gravity \u2014 long standing or sitting, heat, "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 260
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->hour()I

    move-result v2

    const/16 v9, 0xf

    if-lt v2, v9, :cond_562

    const-string v2, "and the weigh-in is in the afternoon/evening, when it is normal. "

    .line 261
    :goto_546
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "If it is every day and the ankles swell visibly \u2014 see a doctor. "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 255
    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_307

    .line 257
    :cond_55f
    const-string v2, "\u0434\u044a\u043b\u044a\u0433 \u043f\u044a\u0442. "

    goto :goto_523

    .line 261
    :cond_562
    const-string v2, "a long journey. "

    goto :goto_546

    .line 263
    :cond_565
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 264
    const/4 v2, 0x0

    move v3, v2

    :goto_56c
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :cond_5af

    .line 265
    if-nez v3, :cond_595

    const-string v2, ""

    :goto_576
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->bg:Z

    if-eqz v2, :cond_5a0

    sget-object v14, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->SEG_BG:[Ljava/lang/String;

    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aget-object v2, v14, v2

    :goto_58e
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 264
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_56c

    .line 265
    :cond_595
    const-string v2, " \u0438 "

    const-string v9, " and "

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_576

    :cond_5a0
    sget-object v14, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->SEG_EN:[Ljava/lang/String;

    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aget-object v2, v14, v2

    goto :goto_58e

    .line 267
    :cond_5af
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041f\u043e\u0432\u0435\u0447\u0435 \u0432\u043e\u0434\u0430 \u0441\u0435 \u0435 \u0441\u044a\u0431\u0440\u0430\u043b\u0430 \u043b\u043e\u043a\u0430\u043b\u043d\u043e \u2014 \u0432 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ". \u041c\u0435\u0441\u0442\u043d\u043e \u043f\u043e\u0434\u0443\u0432\u0430\u043d\u0435 \u0438\u0434\u0432\u0430 \u043e\u0442 \u043d\u0430\u0442\u043e\u0432\u0430\u0440\u0432\u0430\u043d\u0435 \u043d\u0430 \u0442\u0430\u0437\u0438 \u0437\u043e\u043d\u0430 (\u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u0442\u0440\u0435\u0441\u043a\u0430 1\u20133 \u0434\u043d\u0438 \u0441\u043b\u0435\u0434 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430), \u0443\u0434\u0430\u0440, \u043d\u0430\u0432\u044f\u0445\u0432\u0430\u043d\u0435 \u0438\u043b\u0438 \u043c\u0435\u0441\u0442\u043d\u043e \u0432\u044a\u0437\u043f\u0430\u043b\u0435\u043d\u0438\u0435 (\u0441\u0442\u0430\u0432\u0438, \u0441\u0443\u0445\u043e\u0436\u0438\u043b\u0438\u044f). "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Water gathered locally \u2014 in "

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ". Local swelling comes from load on that zone (soreness 1\u20133 days after training), a knock, a sprain or local inflammation (joints, tendons). "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_307

    .line 283
    :cond_5ec
    const-string v2, "muscle"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->low(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_600

    const-string v2, "almi"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->low(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_347

    .line 284
    :cond_600
    const-string v2, "\u041f\u043e-\u043c\u0430\u043b\u043a\u043e \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u2192 \u043f\u043e-\u043c\u0430\u043b\u043a\u043e \u0432\u043e\u0434\u0430 \u0432 \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435; \u0437\u0430\u0442\u043e\u0432\u0430 \u0434\u0435\u043b\u044a\u0442 \u0438\u0437\u0432\u044a\u043d \u0442\u044f\u0445 \u0440\u0430\u0441\u0442\u0435 \u0441 \u0433\u043e\u0434\u0438\u043d\u0438\u0442\u0435 \u0438 \u043f\u0440\u0438 \u0437\u0430\u0433\u0443\u0431\u0430 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438. "

    const-string v3, "Less muscle \u2192 less water in the cells; so the outside share grows with age and muscle loss. "

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_347

    .line 302
    :cond_60f
    const-wide v2, 0x4043800000000000L    # 39.0

    cmpl-double v2, v6, v2

    if-gtz v2, :cond_61e

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_62d

    .line 303
    :cond_61e
    const-string v2, "\u041f\u043e-\u043c\u0430\u043b\u043a\u043e \u0441\u043e\u043b \u0438 \u0430\u043b\u043a\u043e\u0445\u043e\u043b, \u0441\u044a\u043d, \u0434\u0432\u0438\u0436\u0435\u043d\u0438\u0435 (\u0445\u043e\u0434\u0435\u043d\u0435, EMS \u043b\u0438\u043c\u0444\u043e\u0434\u0440\u0435\u043d\u0430\u0436); \u0442\u0435\u0436\u043a\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430 \u043d\u0430 \u043f\u043e\u0434\u0443\u0442\u0430\u0442\u0430 \u0437\u043e\u043d\u0430 \u2014 \u0441\u043b\u0435\u0434 1\u20132 \u0434\u043d\u0438. \u0410\u043a\u043e \u043e\u0441\u0442\u0430\u0432\u0430 \u043d\u0430\u0434 40 % \u0432 \u043d\u044f\u043a\u043e\u043b\u043a\u043e \u043f\u043e\u0440\u0435\u0434\u043d\u0438 \u0441\u0443\u0442\u0440\u0435\u0448\u043d\u0438 \u0438\u0437\u043c\u0435\u0440\u0432\u0430\u043d\u0438\u044f \u0431\u0435\u0437 \u043f\u0440\u0438\u0447\u0438\u043d\u0430, \u0438\u043b\u0438 \u0438\u043c\u0430 \u0432\u0438\u0434\u0438\u043c \u043e\u0442\u043e\u043a \u0438\u043b\u0438 \u0437\u0430\u0434\u0443\u0445 \u2014 \u043a\u044a\u043c \u043b\u0435\u043a\u0430\u0440. "

    const-string v3, "Less salt and alcohol, sleep, movement (walking, EMS lymph drainage); hard work on the swollen zone after 1\u20132 days. If it stays over 40 % on several morning weigh-ins without a reason, or with visible swelling or breathlessness \u2014 see a doctor. "

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_3b4

    .line 310
    :cond_62d
    const-string v2, "\u0421\u0440\u0430\u0432\u043d\u044f\u0432\u0430\u0439\u0442\u0435 \u0438\u0437\u043c\u0435\u0440\u0432\u0430\u043d\u0438\u044f\u0442\u0430 \u043f\u043e \u0435\u0434\u043d\u043e \u0438 \u0441\u044a\u0449\u043e \u0432\u0440\u0435\u043c\u0435 (\u0441\u0443\u0442\u0440\u0438\u043d, \u043f\u0440\u0435\u0434\u0438 \u0445\u0440\u0430\u043d\u0430) \u2014 \u0442\u043e\u0433\u0430\u0432\u0430 \u043f\u0440\u043e\u043c\u044f\u043d\u0430\u0442\u0430 \u0441 1\u20132 % \u0432\u0435\u0447\u0435 \u0435 \u0437\u043d\u0430\u043a."

    const-string v3, "Compare weigh-ins at the same time (morning, before food) \u2014 then a 1\u20132 % change is a sign."

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_3b4
.end method

.method static weight(Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;Ljava/lang/String;Ljava/util/List;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;",
            ">;)V"
        }
    .end annotation

    .prologue
    const-wide/high16 v8, 0x4039000000000000L    # 25.0

    .line 546
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 547
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    iget-boolean v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    iget v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->age:I

    iget v5, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->h:I

    invoke-static {v0, v3, v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->control(Lorg/json/JSONObject;ZII)Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;

    move-result-object v0

    .line 548
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    iget-boolean v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    iget v5, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->age:I

    invoke-static {v3, v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->fatOk(Lorg/json/JSONObject;ZI)Z

    move-result v3

    .line 549
    const-string v4, "bmi"

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v4

    .line 550
    const-string v6, "w"

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_116

    .line 551
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0422\u0435\u0433\u043b\u043e\u0442\u043e \u0435 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->w:D

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u043a\u0433. \u0417\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u043d\u043e\u0442\u043e \u0437\u0430 \u0432\u0430\u0448\u0438\u0442\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u0435 \u043e\u043a\u043e\u043b\u043e "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u043a\u0433 \u2014 \u0438\u0437\u0447\u0438\u0441\u043b\u0435\u043d\u043e \u043e\u0442 \u0441\u043e\u0431\u0441\u0442\u0432\u0435\u043d\u0430\u0442\u0430 \u0432\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043c\u0430\u0441\u0430 \u043f\u0440\u0438 \u0437\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u0435\u043d \u043f\u0440\u043e\u0446\u0435\u043d\u0442 \u043c\u0430\u0437\u043d\u0438\u043d\u0438, \u0430 \u043d\u0435 \u043e\u0442 \u0442\u0430\u0431\u043b\u0438\u0446\u0430. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Weight is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v6, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->w:D

    .line 554
    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " kg. Healthy for your muscle is about "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " kg \u2014 from your own muscle at a healthy fat %, not a table. "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 551
    invoke-virtual {p0, v3, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 556
    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->total:D

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-nez v3, :cond_f4

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->total:D

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    cmpl-double v3, v4, v6

    if-ltz v3, :cond_f4

    .line 557
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0420\u0430\u0437\u043b\u0438\u043a\u0430: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->total:D

    neg-double v4, v4

    const-string v6, " \u043a\u0433"

    invoke-static {v4, v5, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->signed(DLjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u0441\u043f\u0440\u044f\u043c\u043e \u043d\u0435\u0433\u043e. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Difference: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->total:D

    neg-double v6, v6

    const-string v0, " kg"

    .line 558
    invoke-static {v6, v7, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->signed(DLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " from it. "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 557
    invoke-virtual {p0, v3, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 584
    :cond_f4
    :goto_f4
    const-string v0, "\u0418\u0422\u041c \u0438 \u0441\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u043e\u0442\u043e \u0442\u0435\u0433\u043b\u043e \u0433\u043b\u0435\u0434\u0430\u0442 \u0441\u0430\u043c\u043e \u0442\u0435\u0433\u043b\u043e \u0438 \u0440\u044a\u0441\u0442; \u043a\u0430\u043a\u0432\u043e \u0435 \u0442\u0435\u0433\u043b\u043e\u0442\u043e \u2014 \u043c\u0443\u0441\u043a\u0443\u043b \u0438\u043b\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0430 \u2014 \u043f\u043e\u043a\u0430\u0437\u0432\u0430\u0442 \u043c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435."

    const-string v3, "BMI and the standard weight see only weight and height; whether it is muscle or fat \u2014 the fat and muscle values show."

    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 588
    const-string v0, "\u0412\u0430\u0448\u0430\u0442\u0430 \u0441\u0442\u043e\u0439\u043d\u043e\u0441\u0442"

    const-string v3, "Your value"

    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 589
    const-string v0, "\u0421\u0432\u044a\u0440\u0437\u0430\u043d\u043e \u0441"

    const-string v1, "Moves with"

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->add(Ljava/util/List;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 590
    return-void

    .line 560
    :cond_116
    const-string v0, "obes"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_208

    .line 561
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    iget-boolean v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    iget v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->age:I

    iget v5, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->h:I

    invoke-static {v0, v3, v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->stdWeightOf(Lorg/json/JSONObject;ZII)D

    move-result-wide v4

    const-string v0, "obes"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->v(Ljava/lang/String;)D

    move-result-wide v6

    .line 562
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0422\u0435\u0433\u043b\u043e\u0442\u043e \u0435 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " % \u043e\u0442 \u0441\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u043e\u0442\u043e \u0437\u0430 \u0432\u0430\u0441 \u2014 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u043a\u0433: \u0432\u0430\u0448\u0430\u0442\u0430 \u0431\u0435\u0437\u043c\u0430\u0441\u0442\u043d\u0430 \u043c\u0430\u0441\u0430 \u043f\u043b\u044e\u0441 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u0432 \u0441\u0440\u0435\u0434\u0430\u0442\u0430 \u043d\u0430 \u0437\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u043d\u043e\u0442\u043e \u0437\u0430 \u043f\u043e\u043b \u0438 \u0432\u044a\u0437\u0440\u0430\u0441\u0442. "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Weight is "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 564
    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n0(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " % of your standard \u2014 "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " kg: your lean mass plus fat at the middle of the healthy range for sex and age. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 562
    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 566
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0422\u0430\u0431\u043b\u0438\u0446\u0430\u0442\u0430 \u043d\u0430 \u043a\u0430\u043d\u0442\u0430\u0440\u0438\u0442\u0435 (\u0418\u0422\u041c "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    if-eqz v0, :cond_202

    const-string v0, "22"

    :goto_19e
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ") \u0434\u0430\u0432\u0430 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->h:I

    iget-boolean v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    .line 567
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleBody;->stdWeight(IZ)F

    move-result v3

    float-to-double v4, v3

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u043a\u0433 \u0437\u0430 \u0432\u0441\u0435\u043a\u0438 \u0441 \u0442\u043e\u0437\u0438 \u0440\u044a\u0441\u0442 \u2014 \u0442\u044f \u043d\u0435 \u0437\u043d\u0430\u0435 \u043a\u043e\u043b\u043a\u043e \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u043d\u043e\u0441\u0438\u0442\u0435, \u0437\u0430\u0442\u043e\u0432\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0435\u0441\u0442 \u0447\u043e\u0432\u0435\u043a \u043f\u0440\u0438 \u043d\u0435\u044f \u0432\u0438\u043d\u0430\u0433\u0438 \u0435 \u201e\u043d\u0430\u0434 \u043d\u043e\u0440\u043c\u0430\u0442\u0430\u201c. "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "The scales\' table (BMI "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 569
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    if-eqz v0, :cond_205

    const-string v0, "22"

    :goto_1d4
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ") gives "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->h:I

    iget-boolean v5, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleBody;->stdWeight(IZ)F

    move-result v4

    float-to-double v4, v4

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " kg to anyone this tall \u2014 it does not know your muscle, so a muscular person is always \"over the norm\" by it. "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 566
    invoke-virtual {p0, v3, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_f4

    :cond_202
    const-string v0, "21"

    goto :goto_19e

    .line 569
    :cond_205
    const-string v0, "21"

    goto :goto_1d4

    .line 573
    :cond_208
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0418\u0422\u041c "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ". "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "BMI "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;->n1(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ". "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v0, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 574
    cmpl-double v0, v4, v8

    if-ltz v0, :cond_25c

    if-eqz v3, :cond_25c

    .line 575
    const-string v0, "\u041f\u043e \u0442\u0430\u0431\u043b\u0438\u0446\u0430\u0442\u0430 \u0442\u043e\u0432\u0430 \u0435 \u201e\u043d\u0430\u0434 \u043d\u043e\u0440\u043c\u0430\u0442\u0430\u201c, \u043d\u043e \u043c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u0432\u0438 \u0441\u0430 \u043d\u043e\u0440\u043c\u0430\u043b\u043d\u0438 \u2014 \u0438\u0437\u043b\u0438\u0448\u044a\u043a\u044a\u0442 \u0435 \u043c\u0443\u0441\u043a\u0443\u043b. \u0417\u0430\u0442\u043e\u0432\u0430 \u0442\u0443\u043a \u043d\u0435 \u0435 \u043e\u0446\u0432\u0435\u0442\u0435\u043d\u043e \u043a\u0430\u0442\u043e \u043f\u0440\u043e\u0431\u043b\u0435\u043c. "

    const-string v3, "By the table this is \"above normal\", but your fat is normal \u2014 the excess is muscle. So it is not coloured as a problem. "

    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_f4

    .line 579
    :cond_25c
    cmpl-double v0, v4, v8

    if-ltz v0, :cond_f4

    .line 580
    const-string v0, "\u041d\u0430\u0434 \u043d\u043e\u0440\u043c\u0430\u0442\u0430, \u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u0441\u044a\u0449\u043e \u0441\u0430 \u043d\u0430\u0434 \u043d\u043e\u0440\u043c\u0430\u0442\u0430 \u2014 \u0438\u0437\u043b\u0438\u0448\u044a\u043a\u044a\u0442 \u0435 \u043c\u0430\u0437\u043d\u0438\u043d\u0430. "

    const-string v3, "Above normal, and fat is above normal too \u2014 the excess is fat. "

    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_f4
.end method
