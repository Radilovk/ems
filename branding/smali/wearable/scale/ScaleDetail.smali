.class public final Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;
.super Ljava/lang/Object;
.source "ScaleDetail.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;
    }
.end annotation


# static fields
.field static final ECW_AT_TYPICAL:D = 38.0

.field static final FAT_COEF:[D

.field public static final G_BODY:I = 0x3

.field public static final G_BUILD:I = 0x2

.field public static final G_FAT:I = 0x0

.field public static final G_MUSCLE:I = 0x1

.field static final M_AGE:[I

.field static final M_BOTH:[I

.field static final M_FATS:[I

.field static final M_MORE:[I

.field static final M_VISC:[I

.field static final N_AGE_BG:[Ljava/lang/String;

.field static final N_AGE_EN:[Ljava/lang/String;

.field static final N_BOTH_BG:[Ljava/lang/String;

.field static final N_BOTH_EN:[Ljava/lang/String;

.field static final N_FAT_BG:[Ljava/lang/String;

.field static final N_FAT_EN:[Ljava/lang/String;

.field static final N_MORE_BG:[Ljava/lang/String;

.field static final N_MORE_EN:[Ljava/lang/String;

.field public static final ORDER:[I

.field public static final PAL:D = 1.55

.field static final SHARE_FAT:[D

.field public static final S_GOOD:I = 0x4

.field public static final S_HIGH:I = 0x2

.field public static final S_LOW:I = 0x0

.field public static final S_NONE:I = -0x1

.field public static final S_STD:I = 0x1

.field public static final S_VERY_HIGH:I = 0x3


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v3, 0x5

    .line 455
    new-array v0, v3, [I

    fill-array-data v0, :array_106

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->ORDER:[I

    .line 465
    new-array v0, v3, [D

    fill-array-data v0, :array_114

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->SHARE_FAT:[D

    .line 467
    new-array v0, v3, [D

    fill-array-data v0, :array_12c

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->FAT_COEF:[D

    .line 595
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "\u043c\u043d\u043e\u0433\u043e \u043d\u0438\u0441\u043a\u043e"

    aput-object v1, v0, v4

    const-string v1, "\u043d\u0438\u0441\u043a\u043e"

    aput-object v1, v0, v5

    const-string v1, "\u043d\u043e\u0440\u043c\u0430"

    aput-object v1, v0, v6

    const-string v1, "\u0432\u0438\u0441\u043e\u043a\u043e"

    aput-object v1, v0, v7

    const/4 v1, 0x4

    const-string v2, "\u043c\u043d\u043e\u0433\u043e \u0432\u0438\u0441\u043e\u043a\u043e"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_BOTH_BG:[Ljava/lang/String;

    .line 596
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "very low"

    aput-object v1, v0, v4

    const-string v1, "low"

    aput-object v1, v0, v5

    const-string v1, "normal"

    aput-object v1, v0, v6

    const-string v1, "high"

    aput-object v1, v0, v7

    const/4 v1, 0x4

    const-string v2, "very high"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_BOTH_EN:[Ljava/lang/String;

    .line 597
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "\u043c\u043d\u043e\u0433\u043e \u043d\u0438\u0441\u043a\u043e"

    aput-object v1, v0, v4

    const-string v1, "\u043d\u0438\u0441\u043a\u043e"

    aput-object v1, v0, v5

    const-string v1, "\u043d\u043e\u0440\u043c\u0430"

    aput-object v1, v0, v6

    const-string v1, "\u0434\u043e\u0431\u0440\u043e"

    aput-object v1, v0, v7

    const/4 v1, 0x4

    const-string v2, "\u043e\u0442\u043b\u0438\u0447\u043d\u043e"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_MORE_BG:[Ljava/lang/String;

    .line 598
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "very low"

    aput-object v1, v0, v4

    const-string v1, "low"

    aput-object v1, v0, v5

    const-string v1, "normal"

    aput-object v1, v0, v6

    const-string v1, "good"

    aput-object v1, v0, v7

    const/4 v1, 0x4

    const-string v2, "excellent"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_MORE_EN:[Ljava/lang/String;

    .line 599
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "\u043c\u043d\u043e\u0433\u043e \u043d\u0438\u0441\u043a\u0438"

    aput-object v1, v0, v4

    const-string v1, "\u043d\u0438\u0441\u043a\u0438"

    aput-object v1, v0, v5

    const-string v1, "\u043d\u043e\u0440\u043c\u0430"

    aput-object v1, v0, v6

    const-string v1, "\u043f\u043e\u0432\u0438\u0448\u0435\u043d\u0438"

    aput-object v1, v0, v7

    const/4 v1, 0x4

    const-string v2, "\u0432\u0438\u0441\u043e\u043a\u0438"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_FAT_BG:[Ljava/lang/String;

    .line 600
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "very low"

    aput-object v1, v0, v4

    const-string v1, "low"

    aput-object v1, v0, v5

    const-string v1, "normal"

    aput-object v1, v0, v6

    const-string v1, "elevated"

    aput-object v1, v0, v7

    const/4 v1, 0x4

    const-string v2, "high"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_FAT_EN:[Ljava/lang/String;

    .line 601
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "\u043c\u043d\u043e\u0433\u043e \u043f\u043e-\u043d\u0438\u0441\u043a\u0430"

    aput-object v1, v0, v4

    const-string v1, "\u043f\u043e-\u043d\u0438\u0441\u043a\u0430"

    aput-object v1, v0, v5

    const-string v1, "\u043e\u0442\u0433\u043e\u0432\u0430\u0440\u044f"

    aput-object v1, v0, v6

    const-string v1, "\u043f\u043e-\u0432\u0438\u0441\u043e\u043a\u0430"

    aput-object v1, v0, v7

    const/4 v1, 0x4

    const-string v2, "\u043c\u043d\u043e\u0433\u043e \u043f\u043e-\u0432\u0438\u0441\u043e\u043a\u0430"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_AGE_BG:[Ljava/lang/String;

    .line 602
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "much younger"

    aput-object v1, v0, v4

    const-string v1, "younger"

    aput-object v1, v0, v5

    const-string v1, "matches"

    aput-object v1, v0, v6

    const-string v1, "older"

    aput-object v1, v0, v7

    const/4 v1, 0x4

    const-string v2, "much older"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_AGE_EN:[Ljava/lang/String;

    .line 604
    new-array v0, v3, [I

    fill-array-data v0, :array_144

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_BOTH:[I

    .line 605
    new-array v0, v3, [I

    fill-array-data v0, :array_152

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    .line 606
    new-array v0, v3, [I

    fill-array-data v0, :array_160

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_FATS:[I

    .line 607
    new-array v0, v3, [I

    fill-array-data v0, :array_16e

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_VISC:[I

    .line 608
    new-array v0, v3, [I

    fill-array-data v0, :array_17c

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_AGE:[I

    return-void

    .line 455
    :array_106
    .array-data 4
        0x1
        0x2
        0x0
        0x3
        0x4
    .end array-data

    .line 465
    :array_114
    .array-data 8
        0x3fe1ef9db22d0e56L    # 0.5605
        0x3fb5182a9930be0eL    # 0.0824
        0x3fb5182a9930be0eL    # 0.0824
        0x3fc19652bd3c3611L    # 0.1374
        0x3fc19652bd3c3611L    # 0.1374
    .end array-data

    .line 467
    :array_12c
    .array-data 8
        0x3fe1ae72da122fadL    # 0.552545
        0x3fb4c996b76709faL    # 0.081201
        0x3fb4c996b76709faL    # 0.081201
        0x3fc156084a515ceaL    # 0.135438
        0x3fc156084a515ceaL    # 0.135438
    .end array-data

    .line 604
    :array_144
    .array-data 4
        0x0
        0x0
        0x1
        0x2
        0x3
    .end array-data

    .line 605
    :array_152
    .array-data 4
        0x0
        0x0
        0x1
        0x4
        0x4
    .end array-data

    .line 606
    :array_160
    .array-data 4
        0x0
        0x4
        0x1
        0x2
        0x3
    .end array-data

    .line 607
    :array_16e
    .array-data 4
        0x1
        0x1
        0x1
        0x2
        0x3
    .end array-data

    .line 608
    :array_17c
    .array-data 4
        0x4
        0x4
        0x1
        0x2
        0x3
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static balance(Lorg/json/JSONObject;ZI)[D
    .registers 13

    .prologue
    .line 316
    const-string v0, "segMus"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 317
    const/4 v1, 0x1

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->asymmetry(Lorg/json/JSONArray;II)D

    move-result-wide v2

    .line 318
    const/4 v1, 0x3

    const/4 v4, 0x4

    invoke-static {v0, v1, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->asymmetry(Lorg/json/JSONArray;II)D

    move-result-wide v0

    .line 319
    invoke-static {p0, p1, p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->muscleOfNormal(Lorg/json/JSONObject;ZI)[D

    move-result-object v4

    .line 320
    const/4 v5, 0x1

    aget-wide v6, v4, v5

    const/4 v5, 0x2

    aget-wide v8, v4, v5

    add-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    div-double/2addr v6, v8

    .line 321
    const/4 v5, 0x3

    aget-wide v8, v4, v5

    const/4 v5, 0x4

    aget-wide v4, v4, v5

    add-double/2addr v4, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    div-double/2addr v4, v8

    .line 322
    const/4 v8, 0x3

    new-array v8, v8, [D

    const/4 v9, 0x0

    aput-wide v2, v8, v9

    const/4 v2, 0x1

    aput-wide v0, v8, v2

    const/4 v0, 0x2

    sub-double v2, v6, v4

    aput-wide v2, v8, v0

    return-object v8
.end method

.method static bmiStd(Z)D
    .registers 3

    .prologue
    .line 83
    if-eqz p0, :cond_5

    const-wide/high16 v0, 0x4036000000000000L    # 22.0

    :goto_4
    return-wide v0

    :cond_5
    const-wide/high16 v0, 0x4035000000000000L    # 21.0

    goto :goto_4
.end method

.method static bySector(I[I)I
    .registers 3

    .prologue
    .line 135
    if-gez p0, :cond_4

    const/4 v0, -0x1

    :goto_3
    return v0

    :cond_4
    aget v0, p1, p0

    goto :goto_3
.end method

.method public static cellMass(Lorg/json/JSONObject;D)D
    .registers 16

    .prologue
    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 237
    const-string v2, "w"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    const-string v4, "water"

    invoke-virtual {p0, v4, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    .line 238
    const-string v6, "prot"

    invoke-virtual {p0, v6, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    .line 239
    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v8

    if-nez v8, :cond_28

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v8

    if-nez v8, :cond_28

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v8

    if-eqz v8, :cond_29

    .line 243
    :cond_28
    :goto_28
    return-wide v0

    .line 242
    :cond_29
    mul-double v0, v2, v4

    div-double/2addr v0, v10

    .line 243
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    div-double v8, p1, v10

    sub-double/2addr v4, v8

    mul-double/2addr v0, v4

    mul-double/2addr v2, v6

    div-double/2addr v2, v10

    add-double/2addr v0, v2

    goto :goto_28
.end method

.method public static control(Lorg/json/JSONObject;ZII)Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;
    .registers 20

    .prologue
    .line 120
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;

    invoke-direct {v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;-><init>()V

    .line 121
    if-eqz p0, :cond_1d

    const-string v2, "lean"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1d

    const/16 v2, 0x64

    move/from16 v0, p3

    if-lt v0, v2, :cond_1d

    invoke-static/range {p2 .. p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->adult(I)Z

    move-result v2

    if-nez v2, :cond_1f

    :cond_1d
    move-object v2, v4

    .line 131
    :goto_1e
    return-object v2

    .line 124
    :cond_1f
    const-string v2, "w"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v6

    const-string v2, "lean"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v8

    const-string v2, "fatKg"

    sub-double v10, v6, v8

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v10

    .line 125
    move/from16 v0, p1

    move/from16 v1, p3

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->leanFloor(ZI)D

    move-result-wide v2

    invoke-static {v8, v9, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v12

    .line 126
    const-wide/16 v2, 0x0

    cmpl-double v2, v6, v2

    if-lez v2, :cond_72

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double/2addr v2, v10

    div-double/2addr v2, v6

    :goto_4f
    move/from16 v0, p1

    move/from16 v1, p2

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->fatAim(ZID)D

    move-result-wide v2

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v14

    .line 127
    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v14, v2

    div-double v14, v12, v14

    iput-wide v14, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    .line 128
    sub-double v8, v12, v8

    iput-wide v8, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->muscle:D

    .line 129
    iget-wide v8, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    mul-double/2addr v2, v8

    sub-double/2addr v2, v10

    iput-wide v2, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->fat:D

    .line 130
    iget-wide v2, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    sub-double/2addr v2, v6

    iput-wide v2, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->total:D

    move-object v2, v4

    .line 131
    goto :goto_1e

    .line 126
    :cond_72
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    goto :goto_4f
.end method

.method public static ecwPct(Lorg/json/JSONObject;)D
    .registers 19

    .prologue
    .line 206
    if-eqz p0, :cond_e

    const-string v2, "f1"

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_11

    .line 207
    :cond_e
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    .line 230
    :goto_10
    return-wide v2

    .line 209
    :cond_11
    const-string v2, "z20"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    const-string v2, "z100"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 210
    if-eqz v3, :cond_33

    if-eqz v8, :cond_33

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v4, 0x5

    if-lt v2, v4, :cond_33

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v4, 0x5

    if-ge v2, v4, :cond_36

    .line 211
    :cond_33
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    goto :goto_10

    .line 213
    :cond_36
    const-wide/16 v6, 0x0

    const-wide/16 v4, 0x0

    .line 214
    const/4 v2, 0x4

    new-array v9, v2, [I

    fill-array-data v9, :array_ac

    .line 215
    array-length v10, v9

    const/4 v2, 0x0

    :goto_42
    if-ge v2, v10, :cond_72

    aget v11, v9, v2

    .line 216
    const-wide/high16 v12, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v3, v11, v12, v13}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v12

    const-wide/high16 v14, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v8, v11, v14, v15}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v14

    .line 217
    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    move-result v11

    if-nez v11, :cond_6a

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v11

    if-nez v11, :cond_6a

    const-wide/16 v16, 0x0

    cmpg-double v11, v12, v16

    if-lez v11, :cond_6a

    const-wide/16 v16, 0x0

    cmpg-double v11, v14, v16

    if-gtz v11, :cond_6d

    .line 218
    :cond_6a
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    goto :goto_10

    .line 220
    :cond_6d
    add-double/2addr v6, v12

    .line 221
    add-double/2addr v4, v14

    .line 215
    add-int/lit8 v2, v2, 0x1

    goto :goto_42

    .line 223
    :cond_72
    div-double v2, v4, v6

    .line 224
    const-string v4, "lf"

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-lez v4, :cond_85

    .line 225
    const-wide v4, 0x3fef2dd54cc08ebdL    # 0.9743448733392693

    mul-double/2addr v2, v4

    .line 227
    :cond_85
    const-wide v4, 0x3fe3333333333333L    # 0.6

    cmpg-double v4, v2, v4

    if-ltz v4, :cond_94

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpl-double v4, v2, v4

    if-ltz v4, :cond_98

    .line 228
    :cond_94
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    goto/16 :goto_10

    .line 230
    :cond_98
    const-wide/high16 v4, 0x4043000000000000L    # 38.0

    const-wide v6, 0x3fec28f5c28f5c29L    # 0.88

    div-double/2addr v2, v6

    const-wide v6, 0x3fe5555555555555L    # 0.6666666666666666

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    mul-double/2addr v2, v4

    goto/16 :goto_10

    .line 214
    :array_ac
    .array-data 4
        0x1
        0x2
        0x3
        0x4
    .end array-data
.end method

.method public static fatAim(ZID)D
    .registers 12

    .prologue
    const/4 v6, 0x3

    const/4 v5, 0x2

    .line 98
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    const/4 v2, 0x5

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, ""

    aput-object v4, v2, v3

    const-string v3, ""

    aput-object v3, v2, v5

    const-string v3, ""

    aput-object v3, v2, v6

    const/4 v3, 0x4

    const-string v4, ""

    aput-object v4, v2, v3

    invoke-static {v0, v1, p0, p1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->fatNorm(DZI[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    .line 99
    invoke-static {p2, p3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 100
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->fatTarget(ZI)D

    move-result-wide p2

    .line 105
    :cond_2c
    :goto_2c
    return-wide p2

    .line 102
    :cond_2d
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->edges:[D

    aget-wide v2, v1, v5

    cmpg-double v1, p2, v2

    if-gez v1, :cond_3a

    .line 103
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->edges:[D

    aget-wide p2, v0, v5

    goto :goto_2c

    .line 105
    :cond_3a
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->edges:[D

    aget-wide v0, v0, v6

    cmpg-double v0, p2, v0

    if-lez v0, :cond_2c

    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->fatTarget(ZI)D

    move-result-wide p2

    goto :goto_2c
.end method

.method static fatOk(Lorg/json/JSONObject;ZI)Z
    .registers 11

    .prologue
    const/4 v7, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 291
    const-string v2, "fat"

    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {p0, v2, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    .line 292
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-eqz v4, :cond_17

    const/4 v2, -0x1

    .line 293
    :goto_12
    if-ltz v2, :cond_39

    if-gt v2, v7, :cond_39

    :goto_16
    return v0

    .line 292
    :cond_17
    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, ""

    aput-object v5, v4, v1

    const-string v5, ""

    aput-object v5, v4, v0

    const-string v5, ""

    aput-object v5, v4, v7

    const/4 v5, 0x3

    const-string v6, ""

    aput-object v6, v4, v5

    const/4 v5, 0x4

    const-string v6, ""

    aput-object v6, v4, v5

    invoke-static {v2, v3, p1, p2, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->fatNorm(DZI[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v2

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->sector()I

    move-result v2

    goto :goto_12

    :cond_39
    move v0, v1

    .line 293
    goto :goto_16
.end method

.method public static fatTarget(ZI)D
    .registers 9

    .prologue
    const/4 v6, 0x3

    const/4 v5, 0x2

    .line 88
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    const/4 v2, 0x5

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, ""

    aput-object v4, v2, v3

    const-string v3, ""

    aput-object v3, v2, v5

    const-string v3, ""

    aput-object v3, v2, v6

    const/4 v3, 0x4

    const-string v4, ""

    aput-object v4, v2, v3

    invoke-static {v0, v1, p0, p1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->fatNorm(DZI[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    .line 89
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->edges:[D

    aget-wide v2, v1, v5

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->edges:[D

    aget-wide v0, v0, v6

    add-double/2addr v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public static focusOf(Ljava/util/List;)I
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;",
            ">;)I"
        }
    .end annotation

    .prologue
    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v2, 0x0

    .line 1040
    const/4 v0, -0x1

    move v1, v2

    move v3, v0

    move v4, v2

    .line 1041
    :goto_7
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_3c

    .line 1042
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->status:I

    .line 1043
    if-ne v0, v6, :cond_31

    move v5, v6

    .line 1044
    :goto_18
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->key:Ljava/lang/String;

    const-string v8, "bmi"

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    move v0, v2

    .line 1047
    :goto_29
    if-le v0, v3, :cond_2d

    move v3, v0

    move v4, v1

    .line 1041
    :cond_2d
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_7

    .line 1043
    :cond_31
    if-ne v0, v7, :cond_35

    move v5, v7

    goto :goto_18

    :cond_35
    if-nez v0, :cond_3a

    const/4 v0, 0x1

    move v5, v0

    goto :goto_18

    :cond_3a
    move v5, v2

    goto :goto_18

    .line 1052
    :cond_3c
    return v4

    :cond_3d
    move v0, v5

    goto :goto_29
.end method

.method public static groupBg(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 560
    if-nez p0, :cond_5

    const-string v0, "\u041c\u0430\u0437\u043d\u0438\u043d\u0438"

    :goto_4
    return-object v0

    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    const-string v0, "\u041c\u0443\u0441\u043a\u0443\u043b\u0430\u0442\u0443\u0440\u0430"

    goto :goto_4

    :cond_b
    const/4 v0, 0x2

    if-ne p0, v0, :cond_11

    const-string v0, "\u0412\u043e\u0434\u0430, \u0431\u0435\u043b\u0442\u044a\u043a, \u043a\u043e\u0441\u0442\u0438"

    goto :goto_4

    :cond_11
    const-string v0, "\u041e\u0431\u0449\u0438 \u043f\u043e\u043a\u0430\u0437\u0430\u0442\u0435\u043b\u0438"

    goto :goto_4
.end method

.method public static groupEn(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 564
    if-nez p0, :cond_5

    const-string v0, "Fat"

    :goto_4
    return-object v0

    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    const-string v0, "Muscle"

    goto :goto_4

    :cond_b
    const/4 v0, 0x2

    if-ne p0, v0, :cond_11

    const-string v0, "Water, protein, bone"

    goto :goto_4

    :cond_11
    const-string v0, "General"

    goto :goto_4
.end method

.method static kg(ZD)Ljava/lang/String;
    .registers 10

    .prologue
    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    .line 648
    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, ""

    :goto_a
    return-object v0

    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    mul-double v2, p1, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-double v2, v2

    div-double/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz p0, :cond_29

    const-string v0, " \u043a\u0433"

    :goto_20
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_29
    const-string v0, " kg"

    goto :goto_20
.end method

.method static leanFloor(ZI)D
    .registers 6

    .prologue
    .line 110
    int-to-double v0, p1

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    .line 111
    if-eqz p0, :cond_11

    const/16 v0, 0x11

    :goto_e
    int-to-double v0, v0

    mul-double/2addr v0, v2

    return-wide v0

    :cond_11
    const/16 v0, 0xe

    goto :goto_e
.end method

.method public static metrics(Lorg/json/JSONObject;ZIIZ)Ljava/util/List;
    .registers 34
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "ZIIZ)",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;",
            ">;"
        }
    .end annotation

    .prologue
    .line 656
    new-instance v17, Ljava/util/ArrayList;

    invoke-direct/range {v17 .. v17}, Ljava/util/ArrayList;-><init>()V

    .line 657
    if-eqz p0, :cond_17

    const-string v6, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_17

    const/16 v6, 0x64

    move/from16 v0, p3

    if-ge v0, v6, :cond_1a

    :cond_17
    move-object/from16 v6, v17

    .line 1010
    :goto_19
    return-object v6

    .line 660
    :cond_1a
    const-string v6, "w"

    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v18

    move/from16 v0, p3

    int-to-double v6, v0

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v20

    .line 661
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->body(Lorg/json/JSONObject;ZI)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;

    move-result-object v22

    .line 662
    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_BOTH_BG:[Ljava/lang/String;

    sget-object v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_BOTH_EN:[Ljava/lang/String;

    move/from16 v0, p4

    invoke-static {v0, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v23

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_MORE_BG:[Ljava/lang/String;

    sget-object v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_MORE_EN:[Ljava/lang/String;

    move/from16 v0, p4

    invoke-static {v0, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v24

    .line 663
    if-eqz p4, :cond_fb

    const-string v6, " \u043a\u0433"

    .line 666
    :goto_50
    new-instance v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v8, "fat"

    const/4 v9, 0x0

    const-string v10, "\u0422\u0435\u043b\u0435\u0441\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    const-string v11, "Body fat"

    invoke-direct {v7, v8, v9, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 667
    const-string v8, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v8

    iput-wide v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 668
    const-string v8, " %"

    iput-object v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 669
    const/4 v8, 0x1

    const-string v9, "fatKg"

    move-object/from16 v0, p0

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v10

    invoke-static {v8, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 670
    const/4 v8, 0x0

    const-string v9, "fatKg"

    move-object/from16 v0, p0

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v10

    invoke-static {v8, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 671
    const/4 v8, -0x1

    iput v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 672
    iget-wide v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    sget-object v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_FAT_BG:[Ljava/lang/String;

    sget-object v11, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_FAT_EN:[Ljava/lang/String;

    move/from16 v0, p4

    invoke-static {v0, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    move/from16 v0, p1

    move/from16 v1, p2

    invoke-static {v8, v9, v0, v1, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->fatNorm(DZI[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v8

    sget-object v9, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_FATS:[I

    invoke-static {v7, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 673
    const-string v8, "\u0414\u0435\u043b\u044a\u0442 \u043d\u0430 \u043c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u0432 \u0442\u0435\u0433\u043b\u043e\u0442\u043e. \u041d\u043e\u0440\u043c\u0430\u0442\u0430 \u0437\u0430\u0432\u0438\u0441\u0438 \u043e\u0442 \u043f\u043e\u043b\u0430 \u0438 \u0432\u044a\u0437\u0440\u0430\u0441\u0442\u0442\u0430."

    iput-object v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 674
    const-string v8, "The share of fat in the weight. The norm depends on sex and age."

    iput-object v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 675
    move-object/from16 v0, v17

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 676
    new-instance v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v7, "subc"

    const/4 v8, 0x0

    const-string v9, "\u041f\u043e\u0434\u043a\u043e\u0436\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    const-string v10, "Subcutaneous fat"

    invoke-direct {v15, v7, v8, v9, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 677
    const-string v7, "subc"

    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    iput-wide v8, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 678
    const-string v7, " %"

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 679
    const/4 v7, -0x1

    iput v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 682
    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    sget-object v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_FAT_BG:[Ljava/lang/String;

    move/from16 v0, p1

    move/from16 v1, p2

    invoke-static {v8, v9, v0, v1, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->fatNorm(DZI[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    iget-object v9, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->edges:[D

    const/4 v7, 0x6

    new-array v7, v7, [D

    .line 683
    const/4 v8, 0x0

    :goto_e2
    const/4 v10, 0x6

    if-ge v8, v10, :cond_ff

    .line 684
    aget-wide v10, v9, v8

    const-wide v12, -0x40d5c91d14e3bcd3L    # -2.0E-4

    mul-double/2addr v10, v12

    const-wide v12, 0x3fe70a3d70a3d70aL    # 0.72

    add-double/2addr v10, v12

    aget-wide v12, v9, v8

    mul-double/2addr v10, v12

    aput-wide v10, v7, v8

    .line 683
    add-int/lit8 v8, v8, 0x1

    goto :goto_e2

    .line 663
    :cond_fb
    const-string v6, " kg"

    goto/16 :goto_50

    .line 686
    :cond_ff
    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->LESS:[I

    sget-object v9, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_FAT_BG:[Ljava/lang/String;

    sget-object v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_FAT_EN:[Ljava/lang/String;

    move/from16 v0, p4

    invoke-static {v0, v9, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    iget-wide v10, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const-string v12, " %"

    const/4 v13, 0x1

    const-string v14, "WLA25 \u00b7 Gallagher 2000"

    invoke-static/range {v7 .. v14}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_FATS:[I

    invoke-static {v15, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 688
    const-string v7, "\u041c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u043f\u043e\u0434 \u043a\u043e\u0436\u0430\u0442\u0430. \u041f\u043e\u0432\u0435\u0447\u0435 \u043f\u043e\u0434\u043a\u043e\u0436\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u0438\u0437\u0438\u0441\u043a\u0432\u0430\u0442 \u043f\u043e-\u0432\u0438\u0441\u043e\u043a\u0430 \u0441\u0438\u043b\u0430 \u043d\u0430 \u0442\u043e\u043a\u0430."

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 689
    const-string v7, "Fat under the skin. More of it needs a higher current strength."

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 690
    move-object/from16 v0, v17

    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 691
    new-instance v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v8, "visc"

    const/4 v9, 0x0

    const-string v10, "\u0412\u0438\u0441\u0446\u0435\u0440\u0430\u043b\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    const-string v11, "Visceral fat"

    invoke-direct {v7, v8, v9, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 692
    const-string v8, "visc"

    move-object/from16 v0, p0

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_d12

    const-string v8, "visc"

    move-object/from16 v0, p0

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    int-to-double v8, v8

    :goto_147
    iput-wide v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 693
    const/4 v8, 0x0

    iput v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->decimals:I

    .line 694
    const/4 v8, -0x1

    iput v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 695
    iget-wide v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    move-object/from16 v0, v23

    invoke-static {v8, v9, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->visceralNorm(D[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v8

    sget-object v9, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_VISC:[I

    invoke-static {v7, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 696
    const-string v8, "\u041c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u043e\u043a\u043e\u043b\u043e \u0432\u044a\u0442\u0440\u0435\u0448\u043d\u0438\u0442\u0435 \u043e\u0440\u0433\u0430\u043d\u0438. \u0421\u0442\u043e\u0439\u043d\u043e\u0441\u0442 \u0434\u043e 9 \u0435 \u0432 \u043d\u043e\u0440\u043c\u0430\u0442\u0430; \u043e\u0442 10 \u043d\u0430\u0433\u043e\u0440\u0435 \u043f\u043e\u0432\u0438\u0448\u0430\u0432\u0430 \u0437\u0434\u0440\u0430\u0432\u043d\u0438\u044f \u0440\u0438\u0441\u043a."

    iput-object v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 697
    const-string v8, "Fat around the internal organs. Up to 9 is normal; 10 and above raises the health risk."

    iput-object v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 698
    move-object/from16 v0, v17

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 701
    new-instance v25, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v7, "muscle"

    const/4 v8, 0x1

    const-string v9, "\u041c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043c\u0430\u0441\u0430"

    const-string v10, "Muscle mass"

    move-object/from16 v0, v25

    invoke-direct {v0, v7, v8, v9, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 702
    const-string v7, "muscle"

    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    move-object/from16 v0, v25

    iput-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 703
    move-object/from16 v0, v25

    iput-object v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 704
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v25

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    div-double v8, v8, v18

    const-wide v10, 0x408f400000000000L    # 1000.0

    mul-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    long-to-double v8, v8

    const-wide/high16 v10, 0x4024000000000000L    # 10.0

    div-double/2addr v8, v10

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " % \u043e\u0442 \u0442\u0435\u0433\u043b\u043e\u0442\u043e"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v25

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 705
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v25

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    div-double v8, v8, v18

    const-wide v10, 0x408f400000000000L    # 1000.0

    mul-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    long-to-double v8, v8

    const-wide/high16 v10, 0x4024000000000000L    # 10.0

    div-double/2addr v8, v10

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " % of the weight"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v25

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 706
    const/4 v7, 0x1

    move-object/from16 v0, v25

    iput v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 707
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->leanRatio(Lorg/json/JSONObject;ZI)D

    move-result-wide v8

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    mul-double v26, v8, v10

    .line 708
    invoke-static/range {p1 .. p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->musPct(Z)[D

    move-result-object v28

    .line 709
    const-string v16, "Schutz 2002 (FFMI) \u00b7 Webster 1984 \u00b7 XEMS"

    .line 710
    invoke-static/range {v26 .. v27}, Ljava/lang/Double;->isNaN(D)Z

    move-result v7

    if-eqz v7, :cond_d16

    .line 711
    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    move/from16 v0, p1

    move-object/from16 v1, v24

    invoke-static {v8, v9, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->muscleNorm(DZ[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    const-wide v8, 0x3feddb22d0e56042L    # 0.933

    mul-double v8, v8, v20

    move-object/from16 v0, v25

    iget-wide v10, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const/4 v13, 0x1

    move-object v12, v6

    invoke-static/range {v7 .. v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->scaled(Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;DDLjava/lang/String;I)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    move-object/from16 v0, v25

    invoke-static {v0, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 717
    :goto_220
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u041c\u0435\u043a\u043e\u0442\u044a\u043a\u0430\u043d\u043d\u0430 \u043c\u0430\u0441\u0430 \u0431\u0435\u0437 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u2014 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u0437\u0430\u0435\u0434\u043d\u043e \u0441 \u0432\u043e\u0434\u0430\u0442\u0430 \u0432 \u0442\u044f\u0445. \u041d\u043e\u0440\u043c\u0430\u0442\u0430 \u0435 \u0437\u0430 \u0412\u0410\u0428\u0418\u042f \u0440\u044a\u0441\u0442 \u0438 \u0442\u0435\u0433\u043b\u043e: \u0441\u0440\u0435\u0434\u043d\u0430\u0442\u0430 \u0431\u0435\u0437\u043c\u0430\u0441\u0442\u043d\u0430 \u043c\u0430\u0441\u0430 \u043d\u0430 \u043c\u043b\u0430\u0434\u0438 \u0445\u043e\u0440\u0430 \u0441 \u0442\u043e\u0437\u0438 \u0440\u044a\u0441\u0442 (FFMI "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 718
    if-eqz p1, :cond_d83

    const-string v7, "18,9"

    :goto_22f
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u043a\u0433/\u043c\u00b2, Schutz 2002) \u043f\u043b\u044e\u0441 \u00bc \u043e\u0442 \u0442\u0435\u0433\u043b\u043e\u0442\u043e \u043d\u0430\u0434 \u043d\u0435\u044f \u2014 \u043f\u043e-\u0442\u0435\u0436\u043a\u043e\u0442\u043e \u0442\u044f\u043b\u043e \u043d\u043e\u0441\u0438 \u043f\u043e\u0432\u0435\u0447\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 (Webster 1984). \u041f\u043e\u0434 ~"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v8, 0x2

    aget-wide v8, v28, v8

    .line 720
    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " % \u0435 \u043d\u0438\u0441\u043a\u043e, \u043d\u0430\u0434 ~"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v8, 0x3

    aget-wide v8, v28, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " % \u2014 \u043e\u0442\u043b\u0438\u0447\u043d\u043e. \u0421\u0440\u0430\u0432\u043d\u044f\u0432\u0430 \u0441\u0435 \u0441 \u043c\u043b\u0430\u0434\u0438 \u0445\u043e\u0440\u0430 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0432\u044a\u0437\u0440\u0430\u0441\u0442, \u043a\u0430\u043a\u0442\u043e \u0441\u0430\u0440\u043a\u043e\u043f\u0435\u043d\u0438\u044f\u0442\u0430 (EWGSOP2)."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v25

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 722
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Soft lean mass \u2014 muscle with its water. The norm is for YOUR height and weight: young adults\' median fat-free mass for the height (FFMI "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 723
    if-eqz p1, :cond_d87

    const-string v7, "18.9"

    :goto_272
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", Schutz 2002) plus \u00bc of the weight above it \u2014 a heavier body carries more muscle (Webster 1984). Under ~"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v8, 0x2

    aget-wide v8, v28, v8

    .line 724
    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " % is low, over ~"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v8, 0x3

    aget-wide v8, v28, v8

    .line 725
    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " % excellent; judged against young adults at any age, as sarcopenia is (EWGSOP2)."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v25

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 727
    move-object/from16 v0, v17

    move-object/from16 v1, v25

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 728
    new-instance v25, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v7, "skel"

    const/4 v8, 0x1

    const-string v9, "\u0421\u043a\u0435\u043b\u0435\u0442\u043d\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0438"

    const-string v10, "Skeletal muscle"

    move-object/from16 v0, v25

    invoke-direct {v0, v7, v8, v9, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 729
    const-string v7, "skel"

    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    move-object/from16 v0, v25

    iput-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 730
    const-string v7, " %"

    move-object/from16 v0, v25

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 731
    const/4 v7, 0x1

    move-object/from16 v0, v25

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    mul-double v8, v8, v18

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    div-double/2addr v8, v10

    invoke-static {v7, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v25

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 732
    const/4 v7, 0x0

    move-object/from16 v0, v25

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    mul-double v8, v8, v18

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    div-double/2addr v8, v10

    invoke-static {v7, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v25

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 733
    const/4 v7, 0x1

    move-object/from16 v0, v25

    iput v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 734
    if-eqz p1, :cond_d8b

    const/4 v7, 0x6

    new-array v7, v7, [D

    fill-array-data v7, :array_e78

    .line 735
    :goto_300
    invoke-static/range {v26 .. v27}, Ljava/lang/Double;->isNaN(D)Z

    move-result v8

    if-eqz v8, :cond_d93

    .line 736
    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    move-object/from16 v0, v25

    iget-wide v10, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const-string v12, " %"

    const/4 v13, 0x1

    const-string v14, "Janssen 2000 (MRI)"

    move-object/from16 v9, v24

    invoke-static/range {v7 .. v14}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    move-object/from16 v0, v25

    invoke-static {v0, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 741
    :goto_31e
    const-string v7, "\u041c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435, \u043a\u043e\u0438\u0442\u043e \u0434\u0432\u0438\u0436\u0430\u0442 \u0442\u044f\u043b\u043e\u0442\u043e \u0438 \u043a\u043e\u0438\u0442\u043e EMS \u0442\u0440\u0435\u043d\u0438\u0440\u0430. \u0420\u0430\u0441\u0442\u0430\u0442 \u043f\u0440\u0438 \u0441\u0438\u043b\u043e\u0432\u043e \u043d\u0430\u0442\u043e\u0432\u0430\u0440\u0432\u0430\u043d\u0435 \u0438 \u0434\u043e\u0441\u0442\u0430\u0442\u044a\u0447\u043d\u043e \u0431\u0435\u043b\u0442\u044a\u043a."

    move-object/from16 v0, v25

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 742
    const-string v7, "The muscles that move the body and that EMS trains. They grow with strength work and enough protein."

    move-object/from16 v0, v25

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 743
    move-object/from16 v0, v17

    move-object/from16 v1, v25

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 744
    new-instance v25, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v7, "lean"

    const/4 v8, 0x1

    const-string v9, "\u0411\u0435\u0437\u043c\u0430\u0437\u043d\u0435\u043d\u0430 \u043c\u0430\u0441\u0430"

    const-string v10, "Fat-free mass"

    move-object/from16 v0, v25

    invoke-direct {v0, v7, v8, v9, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 745
    const-string v7, "lean"

    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    move-object/from16 v0, v25

    iput-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 746
    move-object/from16 v0, v25

    iput-object v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 747
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "FFMI "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-object/from16 v0, v22

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->ffmi:D

    const-wide/high16 v10, 0x4024000000000000L    # 10.0

    mul-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    long-to-double v8, v8

    const-wide/high16 v10, 0x4024000000000000L    # 10.0

    div-double/2addr v8, v10

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v25

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 748
    move-object/from16 v0, v25

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    move-object/from16 v0, v25

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 749
    const/4 v7, 0x1

    move-object/from16 v0, v25

    iput v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 750
    invoke-static/range {v26 .. v27}, Ljava/lang/Double;->isNaN(D)Z

    move-result v7

    if-eqz v7, :cond_daf

    .line 751
    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    move/from16 v0, p1

    move-object/from16 v1, v24

    invoke-static {v8, v9, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->muscleNorm(DZ[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    move-object/from16 v0, v25

    iget-wide v10, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const/4 v13, 0x1

    move-wide/from16 v8, v20

    move-object v12, v6

    invoke-static/range {v7 .. v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->scaled(Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;DDLjava/lang/String;I)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    move-object/from16 v0, v25

    invoke-static {v0, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 755
    :goto_3a7
    const-string v7, "\u0426\u044f\u043b\u043e\u0442\u043e \u0442\u0435\u0433\u043b\u043e \u0431\u0435\u0437 \u043c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435: \u043c\u0443\u0441\u043a\u0443\u043b\u0438, \u043a\u043e\u0441\u0442\u0438, \u0432\u043e\u0434\u0430 \u0438 \u043e\u0440\u0433\u0430\u043d\u0438. \u0418\u043d\u0434\u0435\u043a\u0441\u044a\u0442 \u0441\u043f\u0440\u044f\u043c\u043e \u0440\u044a\u0441\u0442\u0430 (FFMI) \u0435 \u043f\u043e-\u0442\u043e\u0447\u0435\u043d \u043e\u0442 \u0418\u0422\u041c."

    move-object/from16 v0, v25

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 756
    const-string v7, "All of the weight except fat: muscle, bone, water and organs. The index for the height (FFMI) is more accurate than BMI."

    move-object/from16 v0, v25

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 757
    move-object/from16 v0, v17

    move-object/from16 v1, v25

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 758
    move-object/from16 v0, v22

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v7

    if-nez v7, :cond_47e

    .line 759
    new-instance v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v7, "almi"

    const/4 v8, 0x1

    const-string v9, "\u0418\u043d\u0434\u0435\u043a\u0441 \u043d\u0430 \u043a\u0440\u0430\u0439\u043d\u0438\u0446\u0438\u0442\u0435"

    const-string v10, "Limb muscle index"

    invoke-direct {v15, v7, v8, v9, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 760
    move-object/from16 v0, v22

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    iput-wide v8, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 761
    if-eqz p4, :cond_dca

    const-string v7, " \u043a\u0433/\u043c\u00b2"

    :goto_3da
    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 762
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v8, 0x1

    move-object/from16 v0, v22

    iget-wide v10, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    mul-double v10, v10, v20

    invoke-static {v8, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u0432 \u0440\u044a\u0446\u0435\u0442\u0435 \u0438 \u043a\u0440\u0430\u043a\u0430\u0442\u0430"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 763
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v8, 0x0

    move-object/from16 v0, v22

    iget-wide v10, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    mul-double v10, v10, v20

    invoke-static {v8, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " in the arms and legs"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 764
    const/4 v7, 0x1

    iput v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 765
    if-eqz p1, :cond_dce

    const/4 v7, 0x6

    new-array v7, v7, [D

    fill-array-data v7, :array_e94

    .line 766
    :goto_427
    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    iget-wide v10, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    iget-object v12, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    const/4 v13, 0x1

    const-string v14, "EWGSOP2 2019 \u00b7 Imboden 2017"

    move-object/from16 v9, v24

    invoke-static/range {v7 .. v14}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    invoke-static {v15, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 768
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u041c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u043d\u0430 \u0440\u044a\u0446\u0435\u0442\u0435 \u0438 \u043a\u0440\u0430\u043a\u0430\u0442\u0430 \u0441\u043f\u0440\u044f\u043c\u043e \u0440\u044a\u0441\u0442\u0430. \u041f\u043e\u0434 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    if-eqz p1, :cond_dd6

    const-string v7, "7,0"

    :goto_44a
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u0435 \u043f\u0440\u0438\u0437\u043d\u0430\u043a \u0437\u0430 \u0437\u0430\u0433\u0443\u0431\u0430 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043c\u0430\u0441\u0430 (\u0441\u0430\u0440\u043a\u043e\u043f\u0435\u043d\u0438\u044f) \u2014 \u0442\u043e\u0447\u043d\u043e \u0442\u043e\u0432\u0430 EMS \u0432\u044a\u0437\u0441\u0442\u0430\u043d\u043e\u0432\u044f\u0432\u0430."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 770
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Arm and leg muscle for the height. Below "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    if-eqz p1, :cond_dda

    const-string v7, "7.0"

    :goto_469
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " signals muscle loss (sarcopenia) \u2014 exactly what EMS rebuilds."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 772
    move-object/from16 v0, v17

    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 775
    :cond_47e
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->balance(Lorg/json/JSONObject;ZI)[D

    move-result-object v7

    .line 776
    invoke-static {v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->worst([D)D

    move-result-wide v10

    .line 777
    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    move-result v8

    if-nez v8, :cond_58b

    .line 778
    new-instance v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v8, "bal"

    const/4 v9, 0x1

    const-string v12, "\u041c\u0443\u0441\u043a\u0443\u043b\u0435\u043d \u0431\u0430\u043b\u0430\u043d\u0441"

    const-string v13, "Muscle balance"

    invoke-direct {v15, v8, v9, v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 779
    iput-wide v10, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 780
    const-string v8, " %"

    iput-object v8, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 781
    const/4 v8, 0x0

    iput v8, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->decimals:I

    .line 782
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0440\u044a\u0446\u0435 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/4 v9, 0x0

    aget-wide v12, v7, v9

    invoke-static {v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pct0(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u00b7 \u043a\u0440\u0430\u043a\u0430 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/4 v9, 0x1

    aget-wide v12, v7, v9

    invoke-static {v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pct0(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u00b7 \u0433\u043e\u0440\u0435/\u0434\u043e\u043b\u0443 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/4 v9, 0x2

    aget-wide v12, v7, v9

    invoke-static {v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pct0(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 783
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "arms "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/4 v9, 0x0

    aget-wide v12, v7, v9

    invoke-static {v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pct0(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u00b7 legs "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/4 v9, 0x1

    aget-wide v12, v7, v9

    invoke-static {v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pct0(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u00b7 upper/lower "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/4 v9, 0x2

    aget-wide v12, v7, v9

    invoke-static {v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pct0(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 784
    const/4 v7, -0x1

    iput v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 785
    const/4 v7, 0x6

    new-array v7, v7, [D

    fill-array-data v7, :array_eb0

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->LESS:[I

    const/4 v9, 0x5

    new-array v9, v9, [Ljava/lang/String;

    const/4 v12, 0x0

    const-string v13, "\u0431\u0430\u043b\u0430\u043d\u0441\u0438\u0440\u0430\u043d\u043e"

    aput-object v13, v9, v12

    const/4 v12, 0x1

    const-string v13, "\u0431\u0430\u043b\u0430\u043d\u0441\u0438\u0440\u0430\u043d\u043e"

    aput-object v13, v9, v12

    const/4 v12, 0x2

    const-string v13, "\u043b\u0435\u043a\u043e"

    aput-object v13, v9, v12

    const/4 v12, 0x3

    const-string v13, "\u043d\u0435\u0440\u0430\u0432\u043d\u043e"

    aput-object v13, v9, v12

    const/4 v12, 0x4

    const-string v13, "\u0441\u0438\u043b\u043d\u043e \u043d\u0435\u0440\u0430\u0432\u043d\u043e"

    aput-object v13, v9, v12

    const/4 v12, 0x5

    new-array v12, v12, [Ljava/lang/String;

    const/4 v13, 0x0

    const-string v14, "balanced"

    aput-object v14, v12, v13

    const/4 v13, 0x1

    const-string v14, "balanced"

    aput-object v14, v12, v13

    const/4 v13, 0x2

    const-string v14, "slight"

    aput-object v14, v12, v13

    const/4 v13, 0x3

    const-string v14, "uneven"

    aput-object v14, v12, v13

    const/4 v13, 0x4

    const-string v14, "strongly uneven"

    aput-object v14, v12, v13

    .line 786
    move/from16 v0, p4

    invoke-static {v0, v9, v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    const-string v12, " %"

    const/4 v13, 0x0

    const-string v14, "InBody 270 (\u0431\u0430\u043b\u0430\u043d\u0441)"

    .line 785
    invoke-static/range {v7 .. v14}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    const/4 v8, 0x5

    new-array v8, v8, [I

    fill-array-data v8, :array_ecc

    invoke-static {v15, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 789
    const-string v7, "\u041d\u0430\u0439-\u0433\u043e\u043b\u044f\u043c\u0430\u0442\u0430 \u0440\u0430\u0437\u043b\u0438\u043a\u0430 \u0432 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435: \u043b\u044f\u0432\u0430/\u0434\u044f\u0441\u043d\u0430 \u0440\u044a\u043a\u0430, \u043b\u044f\u0432/\u0434\u0435\u0441\u0435\u043d \u043a\u0440\u0430\u043a \u0438\u043b\u0438 \u0440\u044a\u0446\u0435 \u0441\u043f\u0440\u044f\u043c\u043e \u043a\u0440\u0430\u043a\u0430 (\u0432\u0441\u044f\u043a\u043e \u0441\u043f\u0440\u044f\u043c\u043e \u043d\u043e\u0440\u043c\u0430\u0442\u0430 \u0441\u0438). \u0414\u043e 5 % \u0435 \u0431\u0430\u043b\u0430\u043d\u0441\u0438\u0440\u0430\u043d\u043e, \u043d\u0430\u0434 10 % \u2014 EMS \u0441 \u043f\u043e\u0432\u0435\u0447\u0435 \u0442\u043e\u043a \u043d\u0430 \u043f\u043e-\u0441\u043b\u0430\u0431\u0430\u0442\u0430 \u0441\u0442\u0440\u0430\u043d\u0430 \u043d\u0435 \u043f\u043e\u043c\u0430\u0433\u0430; \u043f\u043e\u043c\u0430\u0433\u0430\u0442 \u0435\u0434\u043d\u043e\u0441\u0442\u0440\u0430\u043d\u043d\u0438 \u0443\u043f\u0440\u0430\u0436\u043d\u0435\u043d\u0438\u044f."

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 792
    const-string v7, "The largest muscle difference: left/right arm, left/right leg or arms against legs (each against its norm). Under 5 % is balanced, over 10 % calls for single-side exercises."

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 794
    move-object/from16 v0, v17

    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 798
    :cond_58b
    new-instance v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v8, "water"

    const/4 v9, 0x2

    const-string v10, "\u0412\u043e\u0434\u0430"

    const-string v11, "Body water"

    invoke-direct {v7, v8, v9, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 799
    const-string v8, "water"

    const-wide/high16 v10, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v8, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    iput-wide v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 800
    const-string v8, " %"

    iput-object v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 801
    const/4 v8, 0x1

    iget-wide v10, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    mul-double v10, v10, v18

    const-wide/high16 v12, 0x4059000000000000L    # 100.0

    div-double/2addr v10, v12

    invoke-static {v8, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 802
    const/4 v8, 0x0

    iget-wide v10, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    mul-double v10, v10, v18

    const-wide/high16 v12, 0x4059000000000000L    # 100.0

    div-double/2addr v10, v12

    invoke-static {v8, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 803
    const/4 v8, 0x1

    iput v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 804
    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->WATER_BG:[Ljava/lang/String;

    sget-object v9, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->WATER_EN:[Ljava/lang/String;

    move/from16 v0, p4

    invoke-static {v0, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-static {v0, v1, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->waterNorm(Lorg/json/JSONObject;Z[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v8

    .line 805
    iget-wide v10, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->value:D

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    move-result v9

    if-eqz v9, :cond_dde

    .line 806
    iput-object v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->norm:Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    .line 807
    const/4 v8, -0x1

    iput v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->status:I

    .line 811
    :goto_5e5
    const-string v8, "\u041e\u0431\u0449\u043e\u0442\u043e \u043a\u043e\u043b\u0438\u0447\u0435\u0441\u0442\u0432\u043e \u0432\u043e\u0434\u0430 \u0432 \u0442\u044f\u043b\u043e\u0442\u043e \u2014 \u043e\u043a\u043e\u043b\u043e 73 % \u043e\u0442 \u0431\u0435\u0437\u043c\u0430\u0437\u043d\u0435\u043d\u0430\u0442\u0430 \u043c\u0430\u0441\u0430. \u041a\u0430\u0442\u043e \u043f\u0440\u043e\u0446\u0435\u043d\u0442 \u043e\u0442 \u0442\u0435\u0433\u043b\u043e\u0442\u043e \u043f\u0430\u0434\u0430 \u0441\u0430\u043c\u043e \u0437\u0430\u0449\u043e\u0442\u043e \u0438\u043c\u0430 \u043f\u043e\u0432\u0435\u0447\u0435 \u043c\u0430\u0437\u043d\u0438\u043d\u0438, \u0431\u0435\u0437 \u0434\u0430 \u0441\u0442\u0435 \u043e\u0431\u0435\u0437\u0432\u043e\u0434\u043d\u0435\u043d\u0438. \u041e\u0446\u0435\u043d\u043a\u0430\u0442\u0430 \u0435 \u043f\u043e \u0438\u0437\u043c\u0435\u0440\u0435\u043d\u043e\u0442\u043e \u0440\u0430\u0437\u043f\u0440\u0435\u0434\u0435\u043b\u0435\u043d\u0438\u0435: \u043a\u043e\u043b\u043a\u043e \u043e\u0442 \u0432\u043e\u0434\u0430\u0442\u0430 \u0435 \u0438\u0437\u0432\u044a\u043d \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435 (\u043d\u043e\u0440\u043c\u0430 \u0434\u043e 39 %)."

    iput-object v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 814
    const-string v8, "Total body water \u2014 about 73 % of the fat-free mass. As % of the weight it falls merely with more fat, without dehydration. It is judged by the measured split: how much of it is outside the cells (normal up to 39 %)."

    iput-object v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 817
    move-object/from16 v0, v17

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 818
    new-instance v20, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v7, "prot"

    const/4 v8, 0x2

    const-string v9, "\u0411\u0435\u043b\u0442\u044a\u043a"

    const-string v10, "Protein"

    move-object/from16 v0, v20

    invoke-direct {v0, v7, v8, v9, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 819
    const-string v7, "prot"

    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    move-object/from16 v0, v20

    iput-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 820
    const-string v7, " %"

    move-object/from16 v0, v20

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 821
    const/4 v7, 0x1

    move-object/from16 v0, v20

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    mul-double v8, v8, v18

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    div-double/2addr v8, v10

    invoke-static {v7, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v20

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 822
    const/4 v7, 0x0

    move-object/from16 v0, v20

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    mul-double v8, v8, v18

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    div-double/2addr v8, v10

    invoke-static {v7, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v20

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 823
    const/4 v7, 0x1

    move-object/from16 v0, v20

    iput v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 824
    invoke-static/range {v26 .. v27}, Ljava/lang/Double;->isNaN(D)Z

    move-result v7

    if-eqz v7, :cond_de9

    .line 825
    const/4 v7, 0x6

    new-array v7, v7, [D

    fill-array-data v7, :array_eda

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    move-object/from16 v0, v20

    iget-wide v10, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const-string v12, " %"

    const/4 v13, 0x1

    const-string v14, "WLA25 / Fitdays"

    move-object/from16 v9, v24

    invoke-static/range {v7 .. v14}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    move-object/from16 v0, v20

    invoke-static {v0, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 830
    :goto_661
    const-string v7, "\u0411\u0435\u043b\u0442\u044a\u043a\u044a\u0442 \u0432 \u0442\u044f\u043b\u043e\u0442\u043e \u2014 \u043e\u0441\u043d\u043e\u0432\u0435\u043d \u0433\u0440\u0430\u0434\u0438\u0432\u0435\u043d \u043c\u0430\u0442\u0435\u0440\u0438\u0430\u043b \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435."

    move-object/from16 v0, v20

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 831
    const-string v7, "Body protein \u2014 the main building material of muscle."

    move-object/from16 v0, v20

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 832
    move-object/from16 v0, v17

    move-object/from16 v1, v20

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 833
    invoke-static/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->ecwPct(Lorg/json/JSONObject;)D

    move-result-wide v10

    .line 834
    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    move-result v7

    if-nez v7, :cond_7cf

    .line 835
    new-instance v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v7, "ecw"

    const/4 v8, 0x2

    const-string v9, "\u0418\u0437\u0432\u044a\u043d\u043a\u043b\u0435\u0442\u044a\u0447\u043d\u0430 \u0432\u043e\u0434\u0430"

    const-string v12, "Extracellular water"

    invoke-direct {v15, v7, v8, v9, v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 836
    iput-wide v10, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 837
    const-string v7, " %"

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 838
    const-string v7, "water"

    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    mul-double v8, v8, v18

    const-wide/high16 v12, 0x4059000000000000L    # 100.0

    div-double v20, v8, v12

    .line 839
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v8, 0x1

    mul-double v12, v20, v10

    const-wide/high16 v26, 0x4059000000000000L    # 100.0

    div-double v12, v12, v26

    invoke-static {v8, v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u00b7 \u043a\u043b\u0435\u0442\u044a\u0447\u043d\u0430 \u043c\u0430\u0441\u0430 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v8, 0x1

    move-object/from16 v0, p0

    invoke-static {v0, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->cellMass(Lorg/json/JSONObject;D)D

    move-result-wide v12

    invoke-static {v8, v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 840
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v8, 0x0

    mul-double v12, v20, v10

    const-wide/high16 v26, 0x4059000000000000L    # 100.0

    div-double v12, v12, v26

    invoke-static {v8, v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u00b7 cell mass "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v8, 0x0

    move-object/from16 v0, p0

    invoke-static {v0, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->cellMass(Lorg/json/JSONObject;D)D

    move-result-wide v12

    invoke-static {v8, v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 841
    const/4 v7, 0x0

    iput v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 842
    const/4 v7, 0x6

    new-array v7, v7, [D

    fill-array-data v7, :array_ef6

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->BOTH:[I

    const-string v12, " %"

    const/4 v13, 0x1

    const-string v14, "Hanai \u00b7 InBody 36\u201339 %"

    move-object/from16 v9, v23

    invoke-static/range {v7 .. v14}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_BOTH:[I

    invoke-static {v15, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 844
    const-string v7, "\u041a\u0430\u043a\u0432\u0430 \u0447\u0430\u0441\u0442 \u043e\u0442 \u0432\u043e\u0434\u0430\u0442\u0430 \u0435 \u0438\u0437\u0432\u044a\u043d \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435. \u0420\u0430\u0441\u0442\u0435 \u043f\u0440\u0438 \u043f\u043e\u0434\u0443\u0432\u0430\u043d\u0435 (\u0441\u043b\u0435\u0434 \u0442\u0435\u0436\u043a\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430, \u043f\u0440\u0438 \u0437\u0430\u0434\u0440\u044a\u0436\u043a\u0430 \u043d\u0430 \u0442\u0435\u0447\u043d\u043e\u0441\u0442\u0438) \u0438 \u043a\u043e\u0433\u0430\u0442\u043e \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435 \u0433\u0443\u0431\u044f\u0442 \u0432\u043e\u0434\u0430; \u043f\u0430\u0434\u0430 \u043f\u0440\u0438 \u0434\u043e\u0431\u0440\u0435 \u0445\u0438\u0434\u0440\u0430\u0442\u0438\u0440\u0430\u043d\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0438. \u0418\u0437\u0447\u0438\u0441\u043b\u044f\u0432\u0430 \u0441\u0435 \u043e\u0442 \u0434\u0432\u0435\u0442\u0435 \u0447\u0435\u0441\u0442\u043e\u0442\u0438 \u043d\u0430 \u0442\u043e\u043a\u0430 \u2014 \u043d\u0430\u0439-\u0441\u0438\u0433\u0443\u0440\u043d\u0430 \u0435 \u043f\u0440\u043e\u043c\u044f\u043d\u0430\u0442\u0430 \u043e\u0442 \u0438\u0437\u043c\u0435\u0440\u0432\u0430\u043d\u0435 \u0434\u043e \u0438\u0437\u043c\u0435\u0440\u0432\u0430\u043d\u0435."

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 847
    const-string v7, "How much of the water is outside the cells. It rises with swelling (after a hard session, fluid retention) and when the cells lose water. From the two frequencies \u2014 the change between weigh-ins is the surest part."

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 850
    move-object/from16 v0, v17

    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 851
    new-instance v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v7, "icw"

    const/4 v8, 0x2

    const-string v9, "\u0412\u044a\u0442\u0440\u0435\u043a\u043b\u0435\u0442\u044a\u0447\u043d\u0430 \u0432\u043e\u0434\u0430"

    const-string v12, "Intracellular water"

    invoke-direct {v15, v7, v8, v9, v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 852
    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    sub-double/2addr v8, v10

    iput-wide v8, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 853
    const-string v7, " %"

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 854
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v8, 0x1

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v26, 0x4059000000000000L    # 100.0

    div-double v26, v10, v26

    sub-double v12, v12, v26

    mul-double v12, v12, v20

    invoke-static {v8, v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u00b7 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    sub-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " % \u043e\u0442 \u0432\u043e\u0434\u0430\u0442\u0430"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 855
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v8, 0x0

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v26, 0x4059000000000000L    # 100.0

    div-double v26, v10, v26

    sub-double v12, v12, v26

    mul-double v12, v12, v20

    invoke-static {v8, v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u00b7 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    sub-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " % of the water"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 856
    const/4 v7, 0x1

    iput v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 857
    const/4 v7, 0x6

    new-array v7, v7, [D

    fill-array-data v7, :array_f12

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    iget-wide v10, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const-string v12, " %"

    const/4 v13, 0x1

    const-string v14, "Hanai \u00b7 InBody 61\u201364 %"

    move-object/from16 v9, v24

    invoke-static/range {v7 .. v14}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    invoke-static {v15, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 859
    const-string v7, "\u0412\u043e\u0434\u0430\u0442\u0430 \u0432 \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435 \u2014 \u0433\u043b\u0430\u0432\u043d\u043e \u0432 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435. \u0420\u0430\u0441\u0442\u0435 \u0441 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430\u0442\u0430 \u043c\u0430\u0441\u0430 \u0438 \u0441 \u0434\u043e\u0431\u0440\u043e\u0442\u043e \u0432\u044a\u0437\u0441\u0442\u0430\u043d\u043e\u0432\u044f\u0432\u0430\u043d\u0435; \u043f\u0430\u0434\u0430 \u043f\u0440\u0438 \u043e\u0431\u0435\u0437\u0432\u043e\u0434\u043d\u044f\u0432\u0430\u043d\u0435 \u043d\u0430 \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435 \u0438 \u043f\u0440\u0438 \u0437\u0430\u0433\u0443\u0431\u0430 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438. \u041f\u043e\u0432\u0435\u0447\u0435 \u0435 \u043f\u043e-\u0434\u043e\u0431\u0440\u0435."

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 861
    const-string v7, "The water inside the cells \u2014 mostly in muscle. It grows with muscle and good recovery and falls when the cells dry out or muscle is lost. More is better."

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 863
    move-object/from16 v0, v17

    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 865
    :cond_7cf
    new-instance v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v8, "bone"

    const/4 v9, 0x2

    const-string v10, "\u041a\u043e\u0441\u0442\u043d\u0430 \u043c\u0430\u0441\u0430"

    const-string v11, "Bone mass"

    invoke-direct {v7, v8, v9, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 866
    const-string v8, "bone"

    const-wide/high16 v10, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v8, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    iput-wide v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 867
    iput-object v6, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 868
    const/4 v8, 0x1

    iput v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 870
    const-string v8, "\u041c\u0438\u043d\u0435\u0440\u0430\u043b\u043d\u043e\u0442\u043e \u0441\u044a\u0434\u044a\u0440\u0436\u0430\u043d\u0438\u0435 \u043d\u0430 \u043a\u043e\u0441\u0442\u0438\u0442\u0435 \u2014 \u043e\u0446\u0435\u043d\u043a\u0430 (\u043e\u043a\u043e\u043b\u043e 6,7 % \u043e\u0442 \u0431\u0435\u0437\u043c\u0430\u0437\u043d\u0435\u043d\u0430\u0442\u0430 \u043c\u0430\u0441\u0430). \u041a\u0430\u043d\u0442\u0430\u0440\u044a\u0442 \u043d\u0435 \u043c\u0435\u0440\u0438 \u043a\u043e\u0441\u0442\u0438\u0442\u0435, \u0437\u0430\u0442\u043e\u0432\u0430 \u043d\u044f\u043c\u0430 \u043e\u0446\u0435\u043d\u043a\u0430 \u201e\u043d\u0438\u0441\u043a\u043e / \u043d\u043e\u0440\u043c\u0430\u201c; \u0437\u0430 \u043f\u043b\u044a\u0442\u043d\u043e\u0441\u0442 \u043d\u0430 \u043a\u043e\u0441\u0442\u0438\u0442\u0435 \u2014 DXA."

    iput-object v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 872
    const-string v8, "The bone mineral content \u2014 an estimate (about 6.7 % of the fat-free mass). The scale does not measure bone, so there is no low / normal verdict; for bone density \u2014 DXA."

    iput-object v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 874
    move-object/from16 v0, v17

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 877
    invoke-static/range {p0 .. p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->control(Lorg/json/JSONObject;ZII)Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;

    move-result-object v8

    .line 878
    new-instance v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v7, "w"

    const/4 v9, 0x3

    const-string v10, "\u0422\u0435\u0433\u043b\u043e"

    const-string v11, "Weight"

    invoke-direct {v15, v7, v9, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 879
    move-wide/from16 v0, v18

    iput-wide v0, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 880
    iput-object v6, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 881
    iget-wide v10, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    move-result v7

    if-eqz v7, :cond_e05

    const-string v7, ""

    :goto_819
    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 882
    iget-wide v10, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    move-result v7

    if-eqz v7, :cond_e21

    const-string v7, ""

    :goto_825
    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 883
    const/4 v7, 0x0

    iput v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 884
    iget-wide v10, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    move-result v7

    if-nez v7, :cond_880

    .line 885
    iget-wide v8, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    .line 886
    const/4 v7, 0x6

    new-array v7, v7, [D

    const/4 v10, 0x0

    const-wide v12, 0x3fe6666666666666L    # 0.7

    mul-double/2addr v12, v8

    aput-wide v12, v7, v10

    const/4 v10, 0x1

    const-wide v12, 0x3fea3d70a3d70a3dL    # 0.82

    mul-double/2addr v12, v8

    aput-wide v12, v7, v10

    const/4 v10, 0x2

    const-wide v12, 0x3fed70a3d70a3d71L    # 0.92

    mul-double/2addr v12, v8

    aput-wide v12, v7, v10

    const/4 v10, 0x3

    const-wide v12, 0x3ff147ae147ae148L    # 1.08

    mul-double/2addr v12, v8

    aput-wide v12, v7, v10

    const/4 v10, 0x4

    const-wide v12, 0x3ff3333333333333L    # 1.2

    mul-double/2addr v12, v8

    aput-wide v12, v7, v10

    const/4 v10, 0x5

    const-wide v12, 0x3ff7333333333333L    # 1.45

    mul-double/2addr v8, v12

    aput-wide v8, v7, v10

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->BOTH:[I

    const/4 v13, 0x1

    const-string v14, "XEMS"

    move-object/from16 v9, v23

    move-wide/from16 v10, v18

    move-object v12, v6

    invoke-static/range {v7 .. v14}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v6

    sget-object v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_BOTH:[I

    invoke-static {v15, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 889
    :cond_880
    const-string v6, "\u0417\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u043d\u043e\u0442\u043e \u0442\u0435\u0433\u043b\u043e \u0441\u0435 \u043e\u043f\u0440\u0435\u0434\u0435\u043b\u044f \u043e\u0442 \u0441\u043e\u0431\u0441\u0442\u0432\u0435\u043d\u0430\u0442\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043c\u0430\u0441\u0430 \u043f\u0440\u0438 \u0437\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u0435\u043d \u043f\u0440\u043e\u0446\u0435\u043d\u0442 \u043c\u0430\u0437\u043d\u0438\u043d\u0438."

    iput-object v6, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 890
    const-string v6, "The healthy weight is derived from the client\'s own muscle mass at a healthy fat percentage."

    iput-object v6, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 891
    move-object/from16 v0, v17

    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 892
    new-instance v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v7, "bmi"

    const/4 v8, 0x3

    const-string v9, "\u0418\u0422\u041c"

    const-string v10, "BMI"

    invoke-direct {v6, v7, v8, v9, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 893
    const-string v7, "bmi"

    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    iput-wide v8, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 894
    const/4 v7, 0x0

    iput v7, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 895
    iget-wide v8, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    move-object/from16 v0, v23

    invoke-static {v8, v9, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->bmiNorm(D[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_BOTH:[I

    invoke-static {v6, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 896
    iget-wide v8, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const-wide/high16 v10, 0x4039000000000000L    # 25.0

    cmpl-double v7, v8, v10

    if-ltz v7, :cond_8ce

    invoke-static/range {p0 .. p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->fatOk(Lorg/json/JSONObject;ZI)Z

    move-result v7

    if-eqz v7, :cond_8ce

    .line 897
    const/4 v7, 0x1

    iput v7, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->status:I

    .line 898
    const-string v7, "\u043d\u0430\u0434 25 \u043e\u0442 \u043c\u0443\u0441\u043a\u0443\u043b\u0438, \u043d\u0435 \u043e\u0442 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    iput-object v7, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 899
    const-string v7, "over 25 by muscle, not fat"

    iput-object v7, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 901
    :cond_8ce
    const-string v7, "\u0421\u044a\u043e\u0442\u043d\u043e\u0448\u0435\u043d\u0438\u0435 \u0442\u0435\u0433\u043b\u043e/\u0440\u044a\u0441\u0442. \u041d\u0435 \u0440\u0430\u0437\u043b\u0438\u0447\u0430\u0432\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u043e\u0442 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u0438 \u043f\u0440\u0438 \u0430\u0442\u043b\u0435\u0442\u0438\u0447\u043d\u043e \u0442\u0435\u043b\u043e\u0441\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u043d\u0430\u0434\u0446\u0435\u043d\u044f\u0432\u0430."

    iput-object v7, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 902
    const-string v7, "Weight relative to height. It does not tell muscle from fat and overrates athletic builds."

    iput-object v7, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 903
    move-object/from16 v0, v17

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 904
    new-instance v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v7, "bmr"

    const/4 v8, 0x3

    const-string v9, "\u0411\u0430\u0437\u043e\u0432 \u043c\u0435\u0442\u0430\u0431\u043e\u043b\u0438\u0437\u044a\u043c"

    const-string v10, "Basal metabolic rate"

    invoke-direct {v6, v7, v8, v9, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 905
    const-string v7, "bmr"

    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    iput-wide v8, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 906
    const-string v7, " kcal"

    iput-object v7, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 907
    const/4 v7, 0x0

    iput v7, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->decimals:I

    .line 908
    const/4 v7, 0x1

    iput v7, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 909
    move/from16 v0, p1

    move-wide/from16 v1, v18

    move/from16 v3, p3

    move/from16 v4, p2

    invoke-static {v0, v1, v2, v3, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->mifflin(ZDII)D

    move-result-wide v8

    .line 910
    const/4 v7, 0x6

    new-array v7, v7, [D

    const/4 v10, 0x0

    const-wide v12, 0x3fe70a3d70a3d70aL    # 0.72

    mul-double/2addr v12, v8

    aput-wide v12, v7, v10

    const/4 v10, 0x1

    const-wide v12, 0x3feb333333333333L    # 0.85

    mul-double/2addr v12, v8

    aput-wide v12, v7, v10

    const/4 v10, 0x2

    const-wide v12, 0x3fee666666666666L    # 0.95

    mul-double/2addr v12, v8

    aput-wide v12, v7, v10

    const/4 v10, 0x3

    const-wide v12, 0x3ff0cccccccccccdL    # 1.05

    mul-double/2addr v12, v8

    aput-wide v12, v7, v10

    const/4 v10, 0x4

    const-wide v12, 0x3ff2666666666666L    # 1.15

    mul-double/2addr v12, v8

    aput-wide v12, v7, v10

    const/4 v10, 0x5

    const-wide v12, 0x3ff599999999999aL    # 1.35

    mul-double/2addr v8, v12

    aput-wide v8, v7, v10

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    iget-wide v10, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const-string v12, " kcal"

    const/4 v13, 0x0

    const-string v14, "Katch\u2013McArdle \u00b7 Mifflin"

    move-object/from16 v9, v24

    invoke-static/range {v7 .. v14}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    invoke-static {v6, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 912
    const-string v7, "\u0415\u043d\u0435\u0440\u0433\u0438\u044f\u0442\u0430, \u043a\u043e\u044f\u0442\u043e \u0442\u044f\u043b\u043e\u0442\u043e \u0438\u0437\u0440\u0430\u0437\u0445\u043e\u0434\u0432\u0430 \u0432 \u043f\u043e\u043a\u043e\u0439 \u0437\u0430 \u0435\u0434\u043d\u043e \u0434\u0435\u043d\u043e\u043d\u043e\u0449\u0438\u0435."

    iput-object v7, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 913
    const-string v7, "The energy the body uses at rest in a day."

    iput-object v7, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 914
    move-object/from16 v0, v17

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 915
    iget-wide v8, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v7

    if-nez v7, :cond_99d

    .line 916
    new-instance v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v8, "dci"

    const/4 v9, 0x3

    const-string v10, "\u0414\u043d\u0435\u0432\u043d\u0438 \u043a\u0430\u043b\u043e\u0440\u0438\u0438"

    const-string v11, "Daily calories"

    invoke-direct {v7, v8, v9, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 917
    iget-wide v8, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const-wide v10, 0x3ff8cccccccccccdL    # 1.55

    mul-double/2addr v8, v10

    iput-wide v8, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 918
    const-string v6, " kcal"

    iput-object v6, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 919
    const/4 v6, 0x0

    iput v6, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->decimals:I

    .line 920
    const-string v6, "\u043f\u0440\u0438 \u0443\u043c\u0435\u0440\u0435\u043d\u0430 \u0430\u043a\u0442\u0438\u0432\u043d\u043e\u0441\u0442 (\u00d71,55)"

    iput-object v6, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 921
    const-string v6, "at a moderately active life (\u00d71.55)"

    iput-object v6, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 922
    const-string v6, "\u041a\u043e\u043b\u043a\u043e \u0435\u043d\u0435\u0440\u0433\u0438\u044f \u0445\u0430\u0440\u0447\u0438 \u0442\u044f\u043b\u043e\u0442\u043e \u0437\u0430 \u0434\u0435\u043d \u043f\u0440\u0438 \u0443\u043c\u0435\u0440\u0435\u043d\u0430 \u0430\u043a\u0442\u0438\u0432\u043d\u043e\u0441\u0442 \u2014 \u0431\u0430\u0437\u043e\u0432\u0438\u044f\u0442 \u043c\u0435\u0442\u0430\u0431\u043e\u043b\u0438\u0437\u044a\u043c \u00d7 1,55. \u0417\u0430 \u043e\u0442\u0441\u043b\u0430\u0431\u0432\u0430\u043d\u0435 \u0441\u0435 \u044f\u0434\u0435 \u0441 300\u2013500 kcal \u043f\u043e-\u043c\u0430\u043b\u043a\u043e, \u0437\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u2014 \u0441 200\u2013300 \u043f\u043e\u0432\u0435\u0447\u0435."

    iput-object v6, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 924
    const-string v6, "The energy the body spends in a day at a moderately active life \u2014 BMR \u00d7 1.55. To lose fat eat 300\u2013500 kcal less, to build muscle 200\u2013300 more."

    iput-object v6, v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 926
    move-object/from16 v0, v17

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 928
    :cond_99d
    invoke-static/range {p0 .. p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->obesity(Lorg/json/JSONObject;ZII)D

    move-result-wide v10

    .line 929
    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_b02

    .line 930
    new-instance v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v6, "obes"

    const/4 v7, 0x3

    const-string v8, "\u0422\u0435\u0433\u043b\u043e \u0441\u043f\u0440\u044f\u043c\u043e \u0441\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u0430"

    const-string v9, "Weight vs standard"

    invoke-direct {v15, v6, v7, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 931
    iput-wide v10, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 932
    const-string v6, " %"

    iput-object v6, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 933
    const/4 v6, 0x0

    iput v6, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->decimals:I

    .line 934
    invoke-static/range {p0 .. p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->stdWeightOf(Lorg/json/JSONObject;ZII)D

    move-result-wide v8

    move/from16 v0, p3

    move/from16 v1, p1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleBody;->stdWeight(IZ)F

    move-result v6

    float-to-double v0, v6

    move-wide/from16 v18, v0

    .line 935
    const-string v6, "lean"

    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_9df

    const-string v6, "fatKg"

    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_e3d

    :cond_9df
    const/4 v6, 0x1

    .line 936
    :goto_9e0
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u043e\u0442 \u0441\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u043e\u0442\u043e \u0437\u0430 \u0432\u0430\u0441 "

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v12, 0x1

    invoke-static {v12, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    if-eqz v6, :cond_e44

    .line 937
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, " (\u043f\u043e \u0418\u0422\u041c "

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    .line 936
    if-eqz p1, :cond_e40

    const-string v7, "22"

    :goto_a05
    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v13, ": "

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v13, 0x1

    .line 937
    move-wide/from16 v0, v18

    invoke-static {v13, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v13, ")"

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_a24
    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 938
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "of your standard "

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v12, 0x0

    invoke-static {v12, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    if-eqz v6, :cond_e4c

    .line 939
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, " (by BMI "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 938
    if-eqz p1, :cond_e48

    const-string v7, "22"

    :goto_a53
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ": "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v9, 0x0

    .line 939
    move-wide/from16 v0, v18

    invoke-static {v9, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ")"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_a72
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 940
    const/4 v7, 0x0

    iput v7, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 941
    invoke-static/range {p0 .. p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->obesityEdges(Lorg/json/JSONObject;ZI)[D

    move-result-object v7

    .line 942
    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->BOTH:[I

    const-string v12, " %"

    const/4 v13, 0x0

    if-eqz v6, :cond_e50

    const-string v14, "Gallagher 2000 \u00b7 XEMS"

    :goto_a8c
    move-object/from16 v9, v23

    invoke-static/range {v7 .. v14}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v6

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_BOTH:[I

    invoke-static {v15, v6, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 944
    invoke-static {v10, v11, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->obesityStatus(D[D)I

    move-result v6

    iput v6, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->status:I

    .line 945
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "(\u0412 Unique Health / InBody: \u201e\u0441\u0442\u0435\u043f\u0435\u043d \u043d\u0430 \u0437\u0430\u0442\u043b\u044a\u0441\u0442\u044f\u0432\u0430\u043d\u0435\u201c.) \u0422\u0435\u0433\u043b\u043e\u0442\u043e \u0441\u043f\u0440\u044f\u043c\u043e \u0441\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u043e\u0442\u043e \u0437\u0430 \u0412\u0410\u0428\u0415\u0422\u041e \u0442\u044f\u043b\u043e: \u0441\u043e\u0431\u0441\u0442\u0432\u0435\u043d\u0430\u0442\u0430 \u0432\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 (\u0431\u0435\u0437\u043c\u0430\u0441\u0442\u043d\u0430) \u043c\u0430\u0441\u0430 \u043f\u043b\u044e\u0441 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u0432 \u0441\u0440\u0435\u0434\u0430\u0442\u0430 \u043d\u0430 \u0437\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u043d\u0438\u044f \u0434\u0438\u0430\u043f\u0430\u0437\u043e\u043d \u0437\u0430 \u043f\u043e\u043b \u0438 \u0432\u044a\u0437\u0440\u0430\u0441\u0442. 100 % = \u0442\u043e\u0447\u043d\u043e \u0442\u0430\u043c; \u0437\u0435\u043b\u0435\u043d\u0430\u0442\u0430 \u0437\u043e\u043d\u0430 = \u0437\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u043d\u0438\u0442\u0435 \u043c\u0430\u0437\u043d\u0438\u043d\u0438. \u041a\u0430\u043d\u0442\u0430\u0440\u0438\u0442\u0435 \u0438 InBody \u043c\u0435\u0440\u044f\u0442 \u0441\u043f\u0440\u044f\u043c\u043e \u0418\u0422\u041c "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 948
    if-eqz p1, :cond_e54

    const-string v6, "22"

    :goto_aac
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " ("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/4 v7, 0x1

    move-wide/from16 v0, v18

    invoke-static {v7, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ") \u2014 \u0442\u0430\u0431\u043b\u0438\u0446\u0430, \u043a\u043e\u044f\u0442\u043e \u043d\u0435 \u0440\u0430\u0437\u043b\u0438\u0447\u0430\u0432\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u043e\u0442 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u0438 \u043f\u043e\u0441\u0442\u0430\u0432\u044f \u0432\u0441\u0435\u043a\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0435\u0441\u0442 \u0447\u043e\u0432\u0435\u043a \u201e\u043d\u0430\u0434 \u043d\u043e\u0440\u043c\u0430\u0442\u0430\u201c."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 950
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "The weight against the standard for YOUR body: your own lean mass plus fat at the middle of the healthy range for sex and age. 100 % = right there; the green band = healthy fat. Scales and InBody use BMI "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 952
    if-eqz p1, :cond_e58

    const-string v6, "22"

    :goto_adc
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " ("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/4 v7, 0x0

    move-wide/from16 v0, v18

    invoke-static {v7, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ") \u2014 a table that does not tell muscle from fat and puts every muscular person \"over the norm\"."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 954
    move-object/from16 v0, v17

    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 956
    :cond_b02
    new-instance v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v6, "page"

    const/4 v7, 0x3

    const-string v9, "\u0412\u044a\u0437\u0440\u0430\u0441\u0442 \u043d\u0430 \u0442\u044f\u043b\u043e\u0442\u043e"

    const-string v10, "Body age"

    invoke-direct {v8, v6, v7, v9, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 957
    move-object/from16 v0, v22

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->physicalAge:D

    iput-wide v6, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 958
    const/4 v6, 0x0

    iput v6, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->decimals:I

    .line 959
    move-object/from16 v0, v22

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->restHr:D

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_e5c

    const/4 v6, 0x1

    .line 960
    :goto_b22
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0440\u0435\u0430\u043b\u043d\u0430 "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move/from16 v0, p2

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    if-eqz v6, :cond_e5f

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " \u00b7 \u043f\u0443\u043b\u0441 "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-object/from16 v0, v22

    iget-wide v10, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->restHr:D

    invoke-static {v10, v11}, Ljava/lang/Math;->round(D)J

    move-result-wide v10

    invoke-virtual {v7, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_b50
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 961
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "actual "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move/from16 v0, p2

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    if-eqz v6, :cond_e63

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " \u00b7 HR "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-object/from16 v0, v22

    iget-wide v10, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->restHr:D

    invoke-static {v10, v11}, Ljava/lang/Math;->round(D)J

    move-result-wide v10

    invoke-virtual {v7, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_b88
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 962
    const/4 v7, -0x1

    iput v7, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 963
    iget-wide v10, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    sget-object v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_AGE_BG:[Ljava/lang/String;

    sget-object v9, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_AGE_EN:[Ljava/lang/String;

    move/from16 v0, p4

    invoke-static {v0, v7, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    move/from16 v0, p2

    invoke-static {v10, v11, v0, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ageNorm(DI[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    .line 964
    sget-object v9, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_AGE:[I

    invoke-static {v8, v7, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 965
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u041a\u044a\u0434\u0435 \u0435 \u0442\u044f\u043b\u043e\u0442\u043e \u0441\u043f\u0440\u044f\u043c\u043e \u0445\u043e\u0440\u0430\u0442\u0430 \u043e\u0442 \u0441\u044a\u0449\u0438\u044f \u043f\u043e\u043b \u0438 \u0432\u044a\u0437\u0440\u0430\u0441\u0442: \u043c\u0443\u0441\u043a\u0443\u043b\u0430\u0442\u0443\u0440\u0430, \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 966
    if-eqz v6, :cond_e67

    const-string v7, " \u0438 \u043f\u0443\u043b\u0441 \u0432 \u043f\u043e\u043a\u043e\u0439"

    :goto_bbb
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "."

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 967
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Where the body stands among people of the same sex and age: muscle, fat"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 968
    if-eqz v6, :cond_e6b

    const-string v6, " and resting heart rate"

    :goto_bda
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 969
    move-object/from16 v0, v17

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 970
    const-string v6, "hr"

    const/4 v7, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 971
    if-lez v6, :cond_c7c

    .line 972
    new-instance v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v7, "hr"

    const/4 v8, 0x3

    const-string v9, "\u041f\u0443\u043b\u0441 \u043d\u0430 \u043a\u0430\u043d\u0442\u0430\u0440\u0430"

    const-string v10, "Heart rate on the scale"

    invoke-direct {v15, v7, v8, v9, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 973
    int-to-double v6, v6

    iput-wide v6, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 974
    if-eqz p4, :cond_e6f

    const-string v6, " \u0443\u0434/\u043c\u0438\u043d"

    :goto_c0d
    iput-object v6, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 975
    const/4 v6, 0x0

    iput v6, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->decimals:I

    .line 976
    const/4 v6, -0x1

    iput v6, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 977
    const/4 v6, 0x6

    new-array v7, v6, [D

    fill-array-data v7, :array_f2e

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->LESS:[I

    const/4 v6, 0x5

    new-array v6, v6, [Ljava/lang/String;

    const/4 v9, 0x0

    const-string v10, "\u043c\u043d\u043e\u0433\u043e \u043d\u0438\u0441\u044a\u043a"

    aput-object v10, v6, v9

    const/4 v9, 0x1

    const-string v10, "\u043d\u0438\u0441\u044a\u043a"

    aput-object v10, v6, v9

    const/4 v9, 0x2

    const-string v10, "\u043d\u043e\u0440\u043c\u0430"

    aput-object v10, v6, v9

    const/4 v9, 0x3

    const-string v10, "\u0432\u0438\u0441\u043e\u043a"

    aput-object v10, v6, v9

    const/4 v9, 0x4

    const-string v10, "\u043c\u043d\u043e\u0433\u043e \u0432\u0438\u0441\u043e\u043a"

    aput-object v10, v6, v9

    const/4 v9, 0x5

    new-array v9, v9, [Ljava/lang/String;

    const/4 v10, 0x0

    const-string v11, "very low"

    aput-object v11, v9, v10

    const/4 v10, 0x1

    const-string v11, "low"

    aput-object v11, v9, v10

    const/4 v10, 0x2

    const-string v11, "normal"

    aput-object v11, v9, v10

    const/4 v10, 0x3

    const-string v11, "high"

    aput-object v11, v9, v10

    const/4 v10, 0x4

    const-string v11, "very high"

    aput-object v11, v9, v10

    .line 978
    move/from16 v0, p4

    invoke-static {v0, v6, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    iget-wide v10, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    iget-object v12, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    const/4 v13, 0x0

    const-string v14, "AHA"

    .line 977
    invoke-static/range {v7 .. v14}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v6

    const/4 v7, 0x5

    new-array v7, v7, [I

    fill-array-data v7, :array_f4a

    invoke-static {v15, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 981
    const-string v6, "\u041f\u0443\u043b\u0441\u044a\u0442, \u0438\u0437\u043c\u0435\u0440\u0435\u043d \u043f\u0440\u0435\u0437 \u0434\u0440\u044a\u0436\u043a\u0438\u0442\u0435 \u043d\u0430 \u043a\u0430\u043d\u0442\u0430\u0440\u0430, \u043f\u0440\u0430\u0432. \u041f\u0440\u0430\u0432 \u0435 \u0441 5\u201310 \u0443\u0434\u0430\u0440\u0430 \u043f\u043e-\u0432\u0438\u0441\u043e\u043a \u043e\u0442 \u043f\u0443\u043b\u0441\u0430 \u0432 \u043f\u043e\u043a\u043e\u0439 \u043b\u0435\u0433\u043d\u0430\u043b."

    iput-object v6, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 982
    const-string v6, "The heart rate measured through the scale\'s handles, standing. Standing reads 5\u201310 beats above lying at rest."

    iput-object v6, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 983
    move-object/from16 v0, v17

    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 985
    :cond_c7c
    invoke-static/range {p0 .. p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->score(Lorg/json/JSONObject;ZII)D

    move-result-wide v10

    .line 986
    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_cc7

    .line 987
    new-instance v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v7, "score"

    const/4 v8, 0x3

    const-string v9, "\u041e\u0446\u0435\u043d\u043a\u0430 \u043d\u0430 \u0442\u044f\u043b\u043e\u0442\u043e"

    const-string v12, "Body score"

    invoke-direct {v6, v7, v8, v9, v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 988
    iput-wide v10, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 989
    const/4 v7, 0x0

    iput v7, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->decimals:I

    .line 990
    const-string v7, "\u043e\u0442 100"

    iput-object v7, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 991
    const-string v7, "of 100"

    iput-object v7, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 992
    const/4 v7, 0x1

    iput v7, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 993
    const/4 v7, 0x6

    new-array v7, v7, [D

    fill-array-data v7, :array_f58

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    const-string v12, ""

    const/4 v13, 0x0

    const-string v14, "InBody (\u043f\u0440\u0430\u0432\u0438\u043b\u043e)"

    move-object/from16 v9, v24

    invoke-static/range {v7 .. v14}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    invoke-static {v6, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 995
    const-string v7, "\u041e\u0431\u043e\u0431\u0449\u0435\u043d\u0438\u0435 \u0432 \u0435\u0434\u043d\u0430 \u0446\u0438\u0444\u0440\u0430: 80 \u0442\u043e\u0447\u043a\u0438, \u043c\u0438\u043d\u0443\u0441 \u043f\u043e \u0442\u043e\u0447\u043a\u0430 \u0437\u0430 \u0432\u0441\u0435\u043a\u0438 \u043a\u0438\u043b\u043e\u0433\u0440\u0430\u043c \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u043d\u0430\u0434 \u0437\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u043d\u0438\u0442\u0435 \u0438 \u0437\u0430 \u0432\u0441\u0435\u043a\u0438 \u043a\u0438\u043b\u043e\u0433\u0440\u0430\u043c \u043b\u0438\u043f\u0441\u0432\u0430\u0449\u0430 \u0431\u0435\u0437\u043c\u0430\u0437\u043d\u0435\u043d\u0430 \u043c\u0430\u0441\u0430, \u043f\u043b\u044e\u0441 \u043f\u043e \u0442\u043e\u0447\u043a\u0430 \u0437\u0430 \u0432\u0441\u0435\u043a\u0438 \u043a\u0438\u043b\u043e\u0433\u0440\u0430\u043c \u043d\u0430\u0434 \u043d\u043e\u0440\u043c\u0430\u0442\u0430 (\u0434\u043e 20)."

    iput-object v7, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 997
    const-string v7, "One number: 80 points, minus one per kg of fat over the healthy amount and per kg of missing lean mass, plus one per kg of lean mass over the norm (up to 20)."

    iput-object v7, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 999
    move-object/from16 v0, v17

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1001
    :cond_cc7
    invoke-static/range {p2 .. p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->adult(I)Z

    move-result v6

    if-nez v6, :cond_e73

    .line 1003
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_cd1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_e73

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    .line 1004
    const/4 v8, 0x0

    iput-object v8, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->norm:Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    .line 1005
    const/4 v8, -0x1

    iput v8, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->status:I

    .line 1006
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u041f\u043e\u0434 18 \u0433\u043e\u0434\u0438\u043d\u0438 \u043d\u043e\u0440\u043c\u0438\u0442\u0435 \u0437\u0430 \u0432\u044a\u0437\u0440\u0430\u0441\u0442\u043d\u0438 \u043d\u0435 \u0432\u0430\u0436\u0430\u0442 \u2014 \u0441\u0442\u043e\u0439\u043d\u043e\u0441\u0442\u0442\u0430 \u0435 \u0431\u0435\u0437 \u043e\u0446\u0435\u043d\u043a\u0430. "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 1007
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Under 18 the adult norms do not apply \u2014 the value has no verdict. "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    goto :goto_cd1

    .line 692
    :cond_d12
    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    goto/16 :goto_147

    .line 713
    :cond_d16
    move-object/from16 v0, v25

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    sget-object v12, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    const/4 v15, 0x1

    move-object/from16 v7, v28

    move-wide/from16 v10, v26

    move-object/from16 v13, v24

    move-object v14, v6

    invoke-static/range {v7 .. v16}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->rel([DDD[I[Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    move-object/from16 v0, v25

    invoke-static {v0, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 714
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v25

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u00b7 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static/range {v26 .. v27}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " % \u043e\u0442 \u043d\u043e\u0440\u043c\u0430\u0442\u0430 \u0437\u0430 \u0432\u0430\u0441"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v25

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 715
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v25

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u00b7 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static/range {v26 .. v27}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " % of your norm"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v25

    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    goto/16 :goto_220

    .line 718
    :cond_d83
    const-string v7, "15,4"

    goto/16 :goto_22f

    .line 723
    :cond_d87
    const-string v7, "15.4"

    goto/16 :goto_272

    .line 734
    :cond_d8b
    const/4 v7, 0x6

    new-array v7, v7, [D

    fill-array-data v7, :array_f74

    goto/16 :goto_300

    .line 739
    :cond_d93
    move-object/from16 v0, v25

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    sget-object v12, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    const-string v14, " %"

    const/4 v15, 0x1

    move-object/from16 v7, v28

    move-wide/from16 v10, v26

    move-object/from16 v13, v24

    invoke-static/range {v7 .. v16}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->rel([DDD[I[Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    move-object/from16 v0, v25

    invoke-static {v0, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    goto/16 :goto_31e

    .line 753
    :cond_daf
    move-object/from16 v0, v25

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    sget-object v12, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    const/4 v15, 0x1

    move-object/from16 v7, v28

    move-wide/from16 v10, v26

    move-object/from16 v13, v24

    move-object v14, v6

    invoke-static/range {v7 .. v16}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->rel([DDD[I[Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    move-object/from16 v0, v25

    invoke-static {v0, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    goto/16 :goto_3a7

    .line 761
    :cond_dca
    const-string v7, " kg/m\u00b2"

    goto/16 :goto_3da

    .line 765
    :cond_dce
    const/4 v7, 0x6

    new-array v7, v7, [D

    fill-array-data v7, :array_f90

    goto/16 :goto_427

    .line 768
    :cond_dd6
    const-string v7, "5,5"

    goto/16 :goto_44a

    .line 770
    :cond_dda
    const-string v7, "5.5"

    goto/16 :goto_469

    .line 809
    :cond_dde
    const/4 v9, 0x5

    new-array v9, v9, [I

    fill-array-data v9, :array_fac

    invoke-static {v7, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    goto/16 :goto_5e5

    .line 828
    :cond_de9
    move-object/from16 v0, v20

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    sget-object v12, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    const-string v14, " %"

    const/4 v15, 0x1

    move-object/from16 v7, v28

    move-wide/from16 v10, v26

    move-object/from16 v13, v24

    invoke-static/range {v7 .. v16}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->rel([DDD[I[Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v7

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    move-object/from16 v0, v20

    invoke-static {v0, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    goto/16 :goto_661

    .line 881
    :cond_e05
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0437\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u043d\u043e: "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v9, 0x1

    iget-wide v10, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    invoke-static {v9, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto/16 :goto_819

    .line 882
    :cond_e21
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "healthy "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v9, 0x0

    iget-wide v10, v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    invoke-static {v9, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto/16 :goto_825

    .line 935
    :cond_e3d
    const/4 v6, 0x0

    goto/16 :goto_9e0

    .line 936
    :cond_e40
    const-string v7, "21"

    goto/16 :goto_a05

    .line 937
    :cond_e44
    const-string v7, ""

    goto/16 :goto_a24

    .line 938
    :cond_e48
    const-string v7, "21"

    goto/16 :goto_a53

    .line 939
    :cond_e4c
    const-string v7, ""

    goto/16 :goto_a72

    .line 943
    :cond_e50
    const-string v14, "InBody 270"

    goto/16 :goto_a8c

    .line 948
    :cond_e54
    const-string v6, "21"

    goto/16 :goto_aac

    .line 952
    :cond_e58
    const-string v6, "21"

    goto/16 :goto_adc

    .line 959
    :cond_e5c
    const/4 v6, 0x0

    goto/16 :goto_b22

    .line 960
    :cond_e5f
    const-string v7, ""

    goto/16 :goto_b50

    .line 961
    :cond_e63
    const-string v7, ""

    goto/16 :goto_b88

    .line 966
    :cond_e67
    const-string v7, "; \u043f\u0440\u0438 \u0438\u0437\u043c\u0435\u0440\u0435\u043d \u043f\u0443\u043b\u0441 \u0432 \u043f\u043e\u043a\u043e\u0439 \u0441\u0435 \u0432\u043a\u043b\u044e\u0447\u0432\u0430 \u0438 \u0442\u043e\u0439"

    goto/16 :goto_bbb

    .line 968
    :cond_e6b
    const-string v6, "; a measured resting heart rate is included too"

    goto/16 :goto_bda

    .line 974
    :cond_e6f
    const-string v6, " bpm"

    goto/16 :goto_c0d

    :cond_e73
    move-object/from16 v6, v17

    .line 1010
    goto/16 :goto_19

    .line 734
    nop

    :array_e78
    .array-data 8
        0x4034000000000000L    # 20.0
        0x403c000000000000L    # 28.0
        0x4040a66666666666L    # 33.3
        0x4045c00000000000L    # 43.5
        0x4048000000000000L    # 48.0
        0x404e000000000000L    # 60.0
    .end array-data

    .line 765
    :array_e94
    .array-data 8
        0x4014000000000000L    # 5.0
        0x4018000000000000L    # 6.0
        0x401c000000000000L    # 7.0
        0x402299999999999aL    # 9.3
        0x4024666666666666L    # 10.2
        0x4028000000000000L    # 12.0
    .end array-data

    .line 785
    :array_eb0
    .array-data 8
        0x0
        0x3f847ae147ae147bL    # 0.01
        0x4014000000000000L    # 5.0
        0x4024000000000000L    # 10.0
        0x402e000000000000L    # 15.0
        0x4044000000000000L    # 40.0
    .end array-data

    :array_ecc
    .array-data 4
        0x4
        0x4
        0x1
        0x2
        0x3
    .end array-data

    .line 825
    :array_eda
    .array-data 8
        0x4020000000000000L    # 8.0
        0x4028000000000000L    # 12.0
        0x4030000000000000L    # 16.0
        0x4034000000000000L    # 20.0
        0x4036000000000000L    # 22.0
        0x403a000000000000L    # 26.0
    .end array-data

    .line 842
    :array_ef6
    .array-data 8
        0x4040800000000000L    # 33.0
        0x4041800000000000L    # 35.0
        0x4042000000000000L    # 36.0
        0x4043800000000000L    # 39.0
        0x4044000000000000L    # 40.0
        0x4045800000000000L    # 43.0
    .end array-data

    .line 857
    :array_f12
    .array-data 8
        0x404c800000000000L    # 57.0
        0x404e000000000000L    # 60.0
        0x404e800000000000L    # 61.0
        0x4050000000000000L    # 64.0
        0x4050400000000000L    # 65.0
        0x4050c00000000000L    # 67.0
    .end array-data

    .line 977
    :array_f2e
    .array-data 8
        0x4041800000000000L    # 35.0
        0x4049000000000000L    # 50.0
        0x404e000000000000L    # 60.0
        0x4056800000000000L    # 90.0
        0x405a400000000000L    # 105.0
        0x4061800000000000L    # 140.0
    .end array-data

    :array_f4a
    .array-data 4
        0x1
        0x4
        0x1
        0x2
        0x3
    .end array-data

    .line 993
    :array_f58
    .array-data 8
        0x0
        0x4049000000000000L    # 50.0
        0x4051800000000000L    # 70.0
        0x4054000000000000L    # 80.0
        0x4056800000000000L    # 90.0
        0x4059400000000000L    # 101.0
    .end array-data

    .line 734
    :array_f74
    .array-data 8
        0x402e000000000000L    # 15.0
        0x4035000000000000L    # 21.0
        0x403919999999999aL    # 25.1
        0x40420ccccccccccdL    # 36.1
        0x4044000000000000L    # 40.0
        0x4049000000000000L    # 50.0
    .end array-data

    .line 765
    :array_f90
    .array-data 8
        0x400e666666666666L    # 3.8
        0x4012cccccccccccdL    # 4.7
        0x4016000000000000L    # 5.5
        0x401b99999999999aL    # 6.9
        0x401d99999999999aL    # 7.4
        0x4022000000000000L    # 9.0
    .end array-data

    .line 809
    :array_fac
    .array-data 4
        0x4
        0x4
        0x1
        0x2
        0x3
    .end array-data
.end method

.method static mifflin(ZDII)D
    .registers 12

    .prologue
    .line 165
    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    mul-double/2addr v0, p1

    const-wide/high16 v2, 0x4019000000000000L    # 6.25

    int-to-double v4, p3

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    mul-int/lit8 v2, p4, 0x5

    int-to-double v2, v2

    sub-double v2, v0, v2

    if-eqz p0, :cond_13

    const/4 v0, 0x5

    :goto_10
    int-to-double v0, v0

    add-double/2addr v0, v2

    return-wide v0

    :cond_13
    const/16 v0, -0xa1

    goto :goto_10
.end method

.method static musPct(Z)[D
    .registers 7

    .prologue
    .line 624
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->musLowEdge(Z)D

    move-result-wide v0

    .line 625
    const/4 v2, 0x6

    new-array v2, v2, [D

    const/4 v3, 0x0

    const-wide/high16 v4, 0x403e000000000000L    # 30.0

    sub-double v4, v0, v4

    aput-wide v4, v2, v3

    const/4 v3, 0x1

    const-wide/high16 v4, 0x402e000000000000L    # 15.0

    sub-double v4, v0, v4

    aput-wide v4, v2, v3

    const/4 v3, 0x2

    aput-wide v0, v2, v3

    const/4 v3, 0x3

    const-wide/high16 v4, 0x4069000000000000L    # 200.0

    sub-double/2addr v4, v0

    aput-wide v4, v2, v3

    const/4 v3, 0x4

    const-wide v4, 0x406ae00000000000L    # 215.0

    sub-double/2addr v4, v0

    aput-wide v4, v2, v3

    const/4 v3, 0x5

    const-wide/high16 v4, 0x406e000000000000L    # 240.0

    sub-double v0, v4, v0

    aput-wide v0, v2, v3

    return-object v2
.end method

.method static muscleStatus(Lorg/json/JSONObject;ZI)I
    .registers 13

    .prologue
    const/4 v8, 0x5

    const/4 v2, 0x4

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 144
    invoke-static {p0, p1, p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->leanRatio(Lorg/json/JSONObject;ZI)D

    move-result-wide v4

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    mul-double/2addr v4, v6

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->musLowEdge(Z)D

    move-result-wide v6

    .line 145
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-eqz v3, :cond_45

    .line 146
    invoke-static {p0, p1, p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->body(Lorg/json/JSONObject;ZI)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;

    move-result-object v3

    .line 147
    iget-wide v4, v3, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->ffmi:D

    new-array v3, v8, [Ljava/lang/String;

    const-string v6, ""

    aput-object v6, v3, v0

    const-string v0, ""

    aput-object v0, v3, v1

    const/4 v0, 0x2

    const-string v1, ""

    aput-object v1, v3, v0

    const/4 v0, 0x3

    const-string v1, ""

    aput-object v1, v3, v0

    const-string v0, ""

    aput-object v0, v3, v2

    invoke-static {v4, v5, p1, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->muscleNorm(DZ[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->sector()I

    move-result v0

    new-array v1, v8, [I

    fill-array-data v1, :array_56

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->bySector(I[I)I

    move-result v0

    .line 150
    :cond_44
    :goto_44
    return v0

    :cond_45
    cmpg-double v3, v4, v6

    if-ltz v3, :cond_44

    const-wide/high16 v8, 0x4069000000000000L    # 200.0

    sub-double v6, v8, v6

    cmpg-double v0, v4, v6

    if-gtz v0, :cond_53

    move v0, v1

    goto :goto_44

    :cond_53
    move v0, v2

    goto :goto_44

    .line 147
    nop

    :array_56
    .array-data 4
        0x0
        0x0
        0x1
        0x4
        0x4
    .end array-data
.end method

.method public static obesity(Lorg/json/JSONObject;ZII)D
    .registers 11

    .prologue
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 267
    const-string v2, "w"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    invoke-static {p0, p1, p2, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->stdWeightOf(Lorg/json/JSONObject;ZII)D

    move-result-wide v4

    .line 268
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-eqz v6, :cond_13

    :goto_12
    return-wide v0

    :cond_13
    div-double v0, v2, v4

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, v2

    goto :goto_12
.end method

.method public static obesityEdges(Lorg/json/JSONObject;ZI)[D
    .registers 19

    .prologue
    .line 276
    if-eqz p0, :cond_16

    const-string v2, "lean"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1d

    const-string v2, "fatKg"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1d

    .line 277
    :cond_16
    const/4 v2, 0x6

    new-array v2, v2, [D

    fill-array-data v2, :array_ac

    .line 281
    :goto_1c
    return-object v2

    .line 279
    :cond_1d
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, ""

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-string v6, ""

    aput-object v6, v4, v5

    const/4 v5, 0x2

    const-string v6, ""

    aput-object v6, v4, v5

    const/4 v5, 0x3

    const-string v6, ""

    aput-object v6, v4, v5

    const/4 v5, 0x4

    const-string v6, ""

    aput-object v6, v4, v5

    move/from16 v0, p1

    move/from16 v1, p2

    invoke-static {v2, v3, v0, v1, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->fatNorm(DZI[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v2

    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->edges:[D

    .line 280
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    invoke-static/range {p1 .. p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->fatTarget(ZI)D

    move-result-wide v6

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double/2addr v6, v8

    sub-double/2addr v4, v6

    .line 281
    const/4 v2, 0x6

    new-array v2, v2, [D

    const/4 v6, 0x0

    const-wide v8, 0x4051800000000000L    # 70.0

    aput-wide v8, v2, v6

    const/4 v6, 0x1

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    mul-double/2addr v8, v4

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    const/4 v7, 0x1

    aget-wide v12, v3, v7

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    div-double/2addr v12, v14

    sub-double/2addr v10, v12

    div-double/2addr v8, v10

    aput-wide v8, v2, v6

    const/4 v6, 0x2

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    mul-double/2addr v8, v4

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    const/4 v7, 0x2

    aget-wide v12, v3, v7

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    div-double/2addr v12, v14

    sub-double/2addr v10, v12

    div-double/2addr v8, v10

    aput-wide v8, v2, v6

    const/4 v6, 0x3

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    mul-double/2addr v8, v4

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    const/4 v7, 0x3

    aget-wide v12, v3, v7

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    div-double/2addr v12, v14

    sub-double/2addr v10, v12

    div-double/2addr v8, v10

    aput-wide v8, v2, v6

    const/4 v6, 0x4

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    mul-double/2addr v8, v4

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    const/4 v7, 0x4

    aget-wide v12, v3, v7

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    div-double/2addr v12, v14

    sub-double/2addr v10, v12

    div-double/2addr v8, v10

    aput-wide v8, v2, v6

    const/4 v6, 0x5

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    mul-double/2addr v4, v8

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    const/4 v7, 0x5

    aget-wide v10, v3, v7

    const-wide/high16 v12, 0x4059000000000000L    # 100.0

    div-double/2addr v10, v12

    sub-double/2addr v8, v10

    div-double/2addr v4, v8

    aput-wide v4, v2, v6

    goto/16 :goto_1c

    .line 277
    :array_ac
    .array-data 8
        0x404e000000000000L    # 60.0
        0x4054000000000000L    # 80.0
        0x4056800000000000L    # 90.0
        0x405b800000000000L    # 110.0
        0x405e000000000000L    # 120.0
        0x4064000000000000L    # 160.0
    .end array-data
.end method

.method static obesityStatus(D[D)I
    .registers 7

    .prologue
    const/4 v1, 0x3

    const/4 v0, 0x2

    .line 286
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-eqz v2, :cond_a

    const/4 v0, -0x1

    :cond_9
    :goto_9
    return v0

    :cond_a
    aget-wide v2, p2, v0

    cmpg-double v2, p0, v2

    if-gez v2, :cond_12

    const/4 v0, 0x0

    goto :goto_9

    :cond_12
    aget-wide v2, p2, v1

    cmpg-double v2, p0, v2

    if-gtz v2, :cond_1a

    const/4 v0, 0x1

    goto :goto_9

    :cond_1a
    const/4 v2, 0x4

    aget-wide v2, p2, v2

    cmpg-double v2, p0, v2

    if-lez v2, :cond_9

    move v0, v1

    goto :goto_9
.end method

.method static pct0(D)Ljava/lang/String;
    .registers 6

    .prologue
    .line 337
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "\u2014"

    :goto_8
    return-object v0

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " %"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8
.end method

.method static pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;
    .registers 3

    .prologue
    .line 611
    if-eqz p0, :cond_3

    :goto_2
    return-object p1

    :cond_3
    move-object p1, p2

    goto :goto_2
.end method

.method static put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V
    .registers 4

    .prologue
    .line 642
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->norm:Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    .line 643
    invoke-virtual {p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->sector()I

    move-result v0

    .line 644
    if-gez v0, :cond_c

    const/4 v0, -0x1

    :goto_9
    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->status:I

    .line 645
    return-void

    .line 644
    :cond_c
    aget v0, p2, v0

    goto :goto_9
.end method

.method static rel([DDD[I[Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;
    .registers 19

    .prologue
    .line 634
    const/4 v0, 0x6

    new-array v1, v0, [D

    .line 635
    const/4 v0, 0x0

    :goto_4
    const/4 v2, 0x6

    if-ge v0, v2, :cond_1f

    .line 636
    invoke-static {p3, p4}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_13

    const-wide/16 v2, 0x0

    cmpg-double v2, p3, v2

    if-gtz v2, :cond_1a

    :cond_13
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    :goto_15
    aput-wide v2, v1, v0

    .line 635
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 636
    :cond_1a
    aget-wide v2, p0, v0

    mul-double/2addr v2, p1

    div-double/2addr v2, p3

    goto :goto_15

    :cond_1f
    move-object v2, p5

    move-object v3, p6

    move-wide v4, p1

    move-object/from16 v6, p7

    move/from16 v7, p8

    move-object/from16 v8, p9

    .line 638
    invoke-static/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    return-object v0
.end method

.method public static rows(Lorg/json/JSONObject;ZII)Ljava/util/List;
    .registers 45
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "ZII)",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;",
            ">;"
        }
    .end annotation

    .prologue
    .line 341
    new-instance v19, Ljava/util/ArrayList;

    invoke-direct/range {v19 .. v19}, Ljava/util/ArrayList;-><init>()V

    .line 342
    if-nez p0, :cond_a

    move-object/from16 v4, v19

    .line 439
    :goto_9
    return-object v4

    .line 345
    :cond_a
    const/4 v4, 0x5

    new-array v0, v4, [Ljava/lang/String;

    move-object/from16 v20, v0

    const/4 v4, 0x0

    const-string v5, ""

    aput-object v5, v20, v4

    const/4 v4, 0x1

    const-string v5, ""

    aput-object v5, v20, v4

    const/4 v4, 0x2

    const-string v5, ""

    aput-object v5, v20, v4

    const/4 v4, 0x3

    const-string v5, ""

    aput-object v5, v20, v4

    const/4 v4, 0x4

    const-string v5, ""

    aput-object v5, v20, v4

    .line 346
    const-string v4, "w"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    .line 347
    invoke-static/range {p0 .. p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->control(Lorg/json/JSONObject;ZII)Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;

    move-result-object v39

    .line 348
    move-object/from16 v0, v39

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-eqz v4, :cond_87

    const/4 v12, -0x1

    .line 349
    :goto_41
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "w"

    const-string v6, "\u0422\u0435\u0433\u043b\u043e"

    const-string v7, "Weight"

    const-string v10, " \u043a\u0433"

    const/4 v11, 0x1

    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 350
    const-string v4, "bmi"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    .line 351
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "bmi"

    const-string v12, "\u0418\u0422\u041c"

    const-string v13, "BMI"

    const-string v16, ""

    const/16 v17, 0x1

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-eqz v4, :cond_a9

    const/16 v18, -0x1

    .line 352
    :goto_72
    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 351
    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 353
    const-string v4, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_d0

    move-object/from16 v4, v19

    .line 354
    goto :goto_9

    .line 348
    :cond_87
    move-object/from16 v0, v39

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    const-wide v6, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v4, v6

    cmpg-double v4, v8, v4

    if-gez v4, :cond_97

    const/4 v12, 0x0

    goto :goto_41

    :cond_97
    move-object/from16 v0, v39

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    const-wide v6, 0x3ff199999999999aL    # 1.1

    mul-double/2addr v4, v6

    cmpl-double v4, v8, v4

    if-lez v4, :cond_a7

    const/4 v12, 0x2

    goto :goto_41

    :cond_a7
    const/4 v12, 0x1

    goto :goto_41

    .line 352
    :cond_a9
    const-wide v4, 0x4032800000000000L    # 18.5

    cmpg-double v4, v14, v4

    if-gez v4, :cond_b5

    const/16 v18, 0x0

    goto :goto_72

    :cond_b5
    const-wide/high16 v4, 0x4039000000000000L    # 25.0

    cmpg-double v4, v14, v4

    if-ltz v4, :cond_c1

    invoke-static/range {p0 .. p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->fatOk(Lorg/json/JSONObject;ZI)Z

    move-result v4

    if-eqz v4, :cond_c4

    :cond_c1
    const/16 v18, 0x1

    goto :goto_72

    :cond_c4
    const-wide/high16 v4, 0x403e000000000000L    # 30.0

    cmpg-double v4, v14, v4

    if-gez v4, :cond_cd

    const/16 v18, 0x2

    goto :goto_72

    :cond_cd
    const/16 v18, 0x3

    goto :goto_72

    .line 356
    :cond_d0
    const-string v4, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v14

    const-string v4, "lean"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v24

    .line 357
    move/from16 v0, p1

    move/from16 v1, p2

    move-object/from16 v2, v20

    invoke-static {v14, v15, v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->fatNorm(DZI[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v4

    invoke-virtual {v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->sector()I

    move-result v4

    const/4 v5, 0x5

    new-array v5, v5, [I

    fill-array-data v5, :array_516

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->bySector(I[I)I

    move-result v18

    .line 359
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "fat"

    const-string v12, "\u0422\u0435\u043b\u0435\u0441\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    const-string v13, "Body fat"

    const-string v16, " %"

    const/16 v17, 0x1

    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 360
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "fatKg"

    const-string v12, "\u041c\u0430\u0437\u043d\u0438\u043d\u0438"

    const-string v13, "Fat mass"

    const-string v4, "fatKg"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    const-string v16, " \u043a\u0433"

    const/16 v17, 0x1

    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 361
    new-instance v20, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v21, "lean"

    const-string v22, "\u0411\u0435\u0437\u043c\u0430\u0437\u043d\u0435\u043d\u0430 \u043c\u0430\u0441\u0430"

    const-string v23, "Fat-free mass"

    const-string v26, " \u043a\u0433"

    const/16 v27, 0x1

    const/16 v28, -0x1

    invoke-direct/range {v20 .. v28}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    invoke-interface/range {v19 .. v20}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 362
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->body(Lorg/json/JSONObject;ZI)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;

    move-result-object v40

    .line 363
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->muscleStatus(Lorg/json/JSONObject;ZI)I

    move-result v28

    .line 364
    const-string v4, "muscle"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v24

    .line 365
    new-instance v20, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v21, "muscle"

    const-string v22, "\u041c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043c\u0430\u0441\u0430"

    const-string v23, "Muscle mass"

    const-string v26, " \u043a\u0433"

    const/16 v27, 0x1

    invoke-direct/range {v20 .. v28}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    invoke-interface/range {v19 .. v20}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 366
    new-instance v20, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v21, "musclePct"

    const-string v22, "\u041c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043c\u0430\u0441\u0430, %"

    const-string v23, "Muscle rate"

    div-double v4, v24, v8

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    mul-double v24, v4, v6

    const-string v26, " %"

    const/16 v27, 0x1

    invoke-direct/range {v20 .. v28}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    invoke-interface/range {v19 .. v20}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 367
    const-string v4, "skel"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v34

    .line 371
    new-instance v30, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v31, "skel"

    const-string v32, "\u0421\u043a\u0435\u043b\u0435\u0442\u043d\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0438"

    const-string v33, "Skeletal muscle"

    const-string v36, " %"

    const/16 v37, 0x1

    invoke-static/range {v34 .. v35}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-eqz v4, :cond_47f

    const/16 v38, -0x1

    .line 372
    :goto_1a6
    invoke-direct/range {v30 .. v38}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 371
    move-object/from16 v0, v19

    move-object/from16 v1, v30

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 373
    const-string v4, "bone"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v34

    .line 375
    new-instance v30, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v31, "bone"

    const-string v32, "\u041a\u043e\u0441\u0442\u043d\u0430 \u043c\u0430\u0441\u0430 (\u043e\u0446\u0435\u043d\u043a\u0430)"

    const-string v33, "Bone mass (estimate)"

    const-string v36, " \u043a\u0433"

    const/16 v37, 0x1

    const/16 v38, -0x1

    invoke-direct/range {v30 .. v38}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    move-object/from16 v0, v19

    move-object/from16 v1, v30

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 376
    const-string v4, "prot"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    .line 377
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-eqz v6, :cond_1e4

    const/16 v28, -0x1

    .line 378
    :cond_1e4
    new-instance v20, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v21, "protKg"

    const-string v22, "\u0411\u0435\u043b\u0442\u044a\u043a"

    const-string v23, "Protein"

    mul-double v6, v8, v4

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    div-double v24, v6, v10

    const-string v26, " \u043a\u0433"

    const/16 v27, 0x1

    invoke-direct/range {v20 .. v28}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    invoke-interface/range {v19 .. v20}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 379
    new-instance v20, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v21, "prot"

    const-string v22, "\u0411\u0435\u043b\u0442\u044a\u043a, %"

    const-string v23, "Protein rate"

    const-string v26, " %"

    const/16 v27, 0x1

    move-wide/from16 v24, v4

    invoke-direct/range {v20 .. v28}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    invoke-interface/range {v19 .. v20}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 380
    const-string v4, "water"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    .line 381
    invoke-static/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->waterStatus(Lorg/json/JSONObject;)I

    move-result v28

    .line 382
    new-instance v20, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v21, "waterKg"

    const-string v22, "\u0412\u043e\u0434\u0430"

    const-string v23, "Body water"

    mul-double v6, v8, v4

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    div-double v24, v6, v10

    const-string v26, " \u043a\u0433"

    const/16 v27, 0x1

    invoke-direct/range {v20 .. v28}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    invoke-interface/range {v19 .. v20}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 383
    new-instance v20, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v21, "water"

    const-string v22, "\u0412\u043e\u0434\u0430, %"

    const-string v23, "Water rate"

    const-string v26, " %"

    const/16 v27, 0x1

    move-wide/from16 v24, v4

    invoke-direct/range {v20 .. v28}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    invoke-interface/range {v19 .. v20}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 384
    invoke-static/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->ecwPct(Lorg/json/JSONObject;)D

    move-result-wide v24

    .line 385
    invoke-static/range {v24 .. v25}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_2b8

    .line 386
    new-instance v20, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v21, "ecw"

    const-string v22, "\u0418\u0437\u0432\u044a\u043d\u043a\u043b\u0435\u0442\u044a\u0447\u043d\u0430 \u0432\u043e\u0434\u0430"

    const-string v23, "Extracellular water"

    const-string v26, " %"

    const/16 v27, 0x1

    .line 387
    const-wide/high16 v6, 0x4042000000000000L    # 36.0

    cmpg-double v6, v24, v6

    if-gez v6, :cond_483

    const/16 v28, 0x0

    :goto_268
    invoke-direct/range {v20 .. v28}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 386
    invoke-interface/range {v19 .. v20}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 388
    new-instance v26, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v27, "icw"

    const-string v28, "\u0412\u044a\u0442\u0440\u0435\u043a\u043b\u0435\u0442\u044a\u0447\u043d\u0430 \u0432\u043e\u0434\u0430"

    const-string v29, "Intracellular water"

    mul-double/2addr v4, v8

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    div-double/2addr v4, v6

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    div-double v10, v24, v10

    sub-double/2addr v6, v10

    mul-double v30, v4, v6

    const-string v32, " \u043a\u0433"

    const/16 v33, 0x1

    .line 389
    const-wide v4, 0x4043800000000000L    # 39.0

    cmpl-double v4, v24, v4

    if-lez v4, :cond_494

    const/16 v34, 0x0

    :goto_292
    invoke-direct/range {v26 .. v34}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 388
    move-object/from16 v0, v19

    move-object/from16 v1, v26

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 390
    new-instance v20, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v21, "bcm"

    const-string v22, "\u041a\u043b\u0435\u0442\u044a\u0447\u043d\u0430 \u043c\u0430\u0441\u0430"

    const-string v23, "Body cell mass"

    move-object/from16 v0, p0

    move-wide/from16 v1, v24

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->cellMass(Lorg/json/JSONObject;D)D

    move-result-wide v24

    const-string v26, " \u043a\u0433"

    const/16 v27, 0x1

    const/16 v28, -0x1

    invoke-direct/range {v20 .. v28}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    invoke-interface/range {v19 .. v20}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 392
    :cond_2b8
    const-string v4, "subc"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    .line 394
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "subc"

    const-string v12, "\u041f\u043e\u0434\u043a\u043e\u0436\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    const-string v13, "Subcutaneous fat"

    const-string v16, " %"

    const/16 v17, 0x1

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-eqz v4, :cond_2d6

    const/16 v18, -0x1

    .line 395
    :cond_2d6
    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 394
    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 396
    const-string v4, "visc"

    const/4 v5, -0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    .line 397
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "visc"

    const-string v12, "\u0412\u0438\u0441\u0446\u0435\u0440\u0430\u043b\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    const-string v13, "Visceral fat"

    if-gez v4, :cond_4a2

    const-wide/high16 v14, 0x7ff8000000000000L    # Double.NaN

    :goto_2f3
    const-string v16, ""

    const/16 v17, 0x0

    .line 398
    if-gez v4, :cond_4a5

    const/16 v18, -0x1

    :goto_2fb
    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 397
    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 399
    const-string v4, "bmr"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    .line 400
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "bmr"

    const-string v6, "\u0411\u0430\u0437\u043e\u0432 \u043c\u0435\u0442\u0430\u0431\u043e\u043b\u0438\u0437\u044a\u043c"

    const-string v7, "BMR"

    const-string v10, " kcal"

    const/4 v11, 0x0

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v12

    if-eqz v12, :cond_4b9

    const/4 v12, -0x1

    :goto_31f
    move-wide v8, v14

    .line 401
    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 400
    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 402
    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_348

    .line 403
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "dci"

    const-string v6, "\u0414\u043d\u0435\u0432\u043d\u0438 \u043a\u0430\u043b\u043e\u0440\u0438\u0438"

    const-string v7, "Daily calories"

    const-wide v8, 0x3ff8cccccccccccdL    # 1.55

    mul-double/2addr v8, v14

    const-string v10, " kcal"

    const/4 v11, 0x0

    const/4 v12, -0x1

    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 405
    :cond_348
    invoke-static/range {p0 .. p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->obesity(Lorg/json/JSONObject;ZII)D

    move-result-wide v8

    .line 406
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "obes"

    const-string v6, "\u0422\u0435\u0433\u043b\u043e \u0441\u043f\u0440\u044f\u043c\u043e \u0441\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u0430"

    const-string v7, "Weight vs standard"

    const-string v10, " %"

    const/4 v11, 0x0

    .line 407
    invoke-static/range {p0 .. p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->obesityEdges(Lorg/json/JSONObject;ZI)[D

    move-result-object v12

    invoke-static {v8, v9, v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->obesityStatus(D[D)I

    move-result v12

    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 406
    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 408
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->balance(Lorg/json/JSONObject;ZI)[D

    move-result-object v4

    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->worst([D)D

    move-result-wide v8

    .line 409
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_395

    .line 410
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "bal"

    const-string v6, "\u041c\u0443\u0441\u043a\u0443\u043b\u0435\u043d \u0431\u0430\u043b\u0430\u043d\u0441"

    const-string v7, "Muscle balance"

    const-string v10, " %"

    const/4 v11, 0x0

    .line 411
    const-wide/high16 v12, 0x4014000000000000L    # 5.0

    cmpg-double v12, v8, v12

    if-gez v12, :cond_4cd

    const/4 v12, 0x4

    :goto_38d
    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 410
    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 413
    :cond_395
    invoke-static/range {p0 .. p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->score(Lorg/json/JSONObject;ZII)D

    move-result-wide v8

    .line 414
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "score"

    const-string v6, "\u041e\u0446\u0435\u043d\u043a\u0430 \u043d\u0430 \u0442\u044f\u043b\u043e\u0442\u043e"

    const-string v7, "Body score"

    const-string v10, ""

    const/4 v11, 0x0

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v12

    if-eqz v12, :cond_4d9

    const/4 v12, -0x1

    .line 415
    :goto_3ab
    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 414
    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 416
    move-object/from16 v0, v40

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->physicalAge:D

    .line 417
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "page"

    const-string v6, "\u0412\u044a\u0437\u0440\u0430\u0441\u0442 \u043d\u0430 \u0442\u044f\u043b\u043e\u0442\u043e"

    const-string v7, "Body age"

    const-string v10, ""

    const/4 v11, 0x0

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v12

    if-eqz v12, :cond_4f1

    const/4 v12, -0x1

    .line 418
    :goto_3c9
    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 417
    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 419
    move-object/from16 v0, v40

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_3ff

    .line 420
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "almi"

    const-string v6, "\u0418\u043d\u0434\u0435\u043a\u0441 \u043d\u0430 \u043a\u0440\u0430\u0439\u043d\u0438\u0446\u0438\u0442\u0435"

    const-string v7, "Limb muscle index"

    move-object/from16 v0, v40

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    const-string v10, " \u043a\u0433/\u043c\u00b2"

    const/4 v11, 0x1

    .line 421
    move-object/from16 v0, v40

    iget-wide v14, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    if-eqz p1, :cond_508

    const-wide/high16 v12, 0x401c000000000000L    # 7.0

    :goto_3f2
    cmpg-double v12, v14, v12

    if-gez v12, :cond_50c

    const/4 v12, 0x0

    :goto_3f7
    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 420
    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 423
    :cond_3ff
    const-string v4, "hr"

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-lez v4, :cond_42b

    .line 424
    const-string v4, "hr"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v12

    .line 425
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "hr"

    const-string v6, "\u041f\u0443\u043b\u0441 \u043d\u0430 \u043a\u0430\u043d\u0442\u0430\u0440\u0430"

    const-string v7, "Heart rate"

    int-to-double v8, v12

    const-string v10, " \u0443\u0434/\u043c\u0438\u043d"

    const/4 v11, 0x0

    .line 426
    const/16 v13, 0x64

    if-le v12, v13, :cond_50f

    const/4 v12, 0x2

    :goto_423
    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 425
    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 428
    :cond_42b
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "target"

    const-string v6, "\u0417\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u043d\u043e \u0442\u0435\u0433\u043b\u043e"

    const-string v7, "Healthy weight"

    move-object/from16 v0, v39

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    const-string v10, " \u043a\u0433"

    const/4 v11, 0x1

    const/4 v12, -0x1

    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 429
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "type"

    const-string v6, "\u0422\u0438\u043f \u0442\u044f\u043b\u043e"

    const-string v7, "Body type"

    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    const-string v10, ""

    const/4 v11, 0x0

    const/4 v12, -0x1

    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 430
    invoke-static/range {v40 .. v40}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->typeBg(Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;->textBg:Ljava/lang/String;

    .line 431
    invoke-static/range {v40 .. v40}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->typeEn(Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;->textEn:Ljava/lang/String;

    .line 432
    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 433
    invoke-static/range {p2 .. p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->adult(I)Z

    move-result v4

    if-nez v4, :cond_512

    .line 435
    invoke-interface/range {v19 .. v19}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_46f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_512

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    .line 436
    const/4 v6, -0x1

    iput v6, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;->status:I

    goto :goto_46f

    :cond_47f
    move/from16 v38, v28

    .line 372
    goto/16 :goto_1a6

    .line 387
    :cond_483
    const-wide v6, 0x4043800000000000L    # 39.0

    cmpg-double v6, v24, v6

    if-gtz v6, :cond_490

    const/16 v28, 0x1

    goto/16 :goto_268

    :cond_490
    const/16 v28, 0x2

    goto/16 :goto_268

    .line 389
    :cond_494
    const-wide/high16 v4, 0x4042000000000000L    # 36.0

    cmpg-double v4, v24, v4

    if-gez v4, :cond_49e

    const/16 v34, 0x4

    goto/16 :goto_292

    :cond_49e
    const/16 v34, 0x1

    goto/16 :goto_292

    .line 397
    :cond_4a2
    int-to-double v14, v4

    goto/16 :goto_2f3

    .line 398
    :cond_4a5
    const/16 v5, 0xa

    if-ge v4, v5, :cond_4ad

    const/16 v18, 0x1

    goto/16 :goto_2fb

    :cond_4ad
    const/16 v5, 0xf

    if-ge v4, v5, :cond_4b5

    const/16 v18, 0x2

    goto/16 :goto_2fb

    :cond_4b5
    const/16 v18, 0x3

    goto/16 :goto_2fb

    .line 401
    :cond_4b9
    move/from16 v0, p1

    move/from16 v1, p3

    move/from16 v2, p2

    invoke-static {v0, v8, v9, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->mifflin(ZDII)D

    move-result-wide v8

    cmpl-double v8, v14, v8

    if-ltz v8, :cond_4ca

    const/4 v12, 0x4

    goto/16 :goto_31f

    :cond_4ca
    const/4 v12, 0x1

    goto/16 :goto_31f

    .line 411
    :cond_4cd
    const-wide/high16 v12, 0x4024000000000000L    # 10.0

    cmpg-double v12, v8, v12

    if-gez v12, :cond_4d6

    const/4 v12, 0x1

    goto/16 :goto_38d

    :cond_4d6
    const/4 v12, 0x2

    goto/16 :goto_38d

    .line 415
    :cond_4d9
    const-wide v12, 0x4051800000000000L    # 70.0

    cmpg-double v12, v8, v12

    if-gez v12, :cond_4e5

    const/4 v12, 0x0

    goto/16 :goto_3ab

    :cond_4e5
    const-wide/high16 v12, 0x4054000000000000L    # 80.0

    cmpg-double v12, v8, v12

    if-gez v12, :cond_4ee

    const/4 v12, 0x1

    goto/16 :goto_3ab

    :cond_4ee
    const/4 v12, 0x4

    goto/16 :goto_3ab

    .line 418
    :cond_4f1
    add-int/lit8 v12, p2, -0x2

    int-to-double v12, v12

    cmpg-double v12, v8, v12

    if-gtz v12, :cond_4fb

    const/4 v12, 0x4

    goto/16 :goto_3c9

    :cond_4fb
    add-int/lit8 v12, p2, 0x2

    int-to-double v12, v12

    cmpg-double v12, v8, v12

    if-gtz v12, :cond_505

    const/4 v12, 0x1

    goto/16 :goto_3c9

    :cond_505
    const/4 v12, 0x2

    goto/16 :goto_3c9

    .line 421
    :cond_508
    const-wide/high16 v12, 0x4016000000000000L    # 5.5

    goto/16 :goto_3f2

    :cond_50c
    const/4 v12, 0x1

    goto/16 :goto_3f7

    .line 426
    :cond_50f
    const/4 v12, 0x1

    goto/16 :goto_423

    :cond_512
    move-object/from16 v4, v19

    .line 439
    goto/16 :goto_9

    .line 357
    :array_516
    .array-data 4
        0x0
        0x4
        0x1
        0x2
        0x3
    .end array-data
.end method

.method static scaled(Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;DDLjava/lang/String;I)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;
    .registers 16

    .prologue
    const/4 v4, 0x6

    .line 615
    new-array v1, v4, [D

    .line 616
    const/4 v0, 0x0

    :goto_4
    if-ge v0, v4, :cond_10

    .line 617
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->edges:[D

    aget-wide v2, v2, v0

    mul-double/2addr v2, p1

    aput-wide v2, v1, v0

    .line 616
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 619
    :cond_10
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->colors:[I

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->names:[Ljava/lang/String;

    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->source:Ljava/lang/String;

    move-wide v4, p3

    move-object v6, p5

    move v7, p6

    invoke-static/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    return-object v0
.end method

.method public static score(Lorg/json/JSONObject;ZII)D
    .registers 16

    .prologue
    const-wide/16 v10, 0x0

    .line 305
    invoke-static {p0, p1, p2, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->control(Lorg/json/JSONObject;ZII)Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;

    move-result-object v0

    .line 306
    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 307
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 311
    :goto_10
    return-wide v0

    .line 309
    :cond_11
    const-string v1, "lean"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 310
    const-wide/high16 v4, 0x4034000000000000L    # 20.0

    invoke-static {p1, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->leanFloor(ZI)D

    move-result-wide v6

    sub-double/2addr v2, v6

    invoke-static {v10, v11, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    .line 311
    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    const-wide/high16 v6, 0x4054000000000000L    # 80.0

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->fat:D

    neg-double v8, v8

    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v8

    sub-double/2addr v6, v8

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->muscle:D

    invoke-static {v10, v11, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    sub-double v0, v6, v0

    add-double/2addr v0, v2

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    invoke-static {v10, v11, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    goto :goto_10
.end method

.method public static statusBg(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 21
    packed-switch p0, :pswitch_data_16

    .line 27
    const-string v0, ""

    :goto_5
    return-object v0

    .line 22
    :pswitch_6
    const-string v0, "\u041d\u0438\u0441\u043a\u043e"

    goto :goto_5

    .line 23
    :pswitch_9
    const-string v0, "\u041d\u043e\u0440\u043c\u0430"

    goto :goto_5

    .line 24
    :pswitch_c
    const-string v0, "\u0412\u0438\u0441\u043e\u043a\u043e"

    goto :goto_5

    .line 25
    :pswitch_f
    const-string v0, "\u041c\u043d\u043e\u0433\u043e \u0432\u0438\u0441\u043e\u043a\u043e"

    goto :goto_5

    .line 26
    :pswitch_12
    const-string v0, "\u041e\u0442\u043b\u0438\u0447\u043d\u043e"

    goto :goto_5

    .line 21
    nop

    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_6
        :pswitch_9
        :pswitch_c
        :pswitch_f
        :pswitch_12
    .end packed-switch
.end method

.method public static statusColor(I)I
    .registers 2

    .prologue
    .line 44
    packed-switch p0, :pswitch_data_1c

    .line 50
    const v0, -0x6b5c48

    :goto_6
    return v0

    .line 45
    :pswitch_7
    const v0, -0xa61f5

    goto :goto_6

    .line 46
    :pswitch_b
    const v0, -0xef467f

    goto :goto_6

    .line 47
    :pswitch_f
    const v0, -0x68cea

    goto :goto_6

    .line 48
    :pswitch_13
    const v0, -0x10bbbc

    goto :goto_6

    .line 49
    :pswitch_17
    const v0, -0xdd3aa2

    goto :goto_6

    .line 44
    nop

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_7
        :pswitch_b
        :pswitch_f
        :pswitch_13
        :pswitch_17
    .end packed-switch
.end method

.method public static statusEn(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 32
    packed-switch p0, :pswitch_data_16

    .line 38
    const-string v0, ""

    :goto_5
    return-object v0

    .line 33
    :pswitch_6
    const-string v0, "Low"

    goto :goto_5

    .line 34
    :pswitch_9
    const-string v0, "Normal"

    goto :goto_5

    .line 35
    :pswitch_c
    const-string v0, "High"

    goto :goto_5

    .line 36
    :pswitch_f
    const-string v0, "Very high"

    goto :goto_5

    .line 37
    :pswitch_12
    const-string v0, "Excellent"

    goto :goto_5

    .line 32
    nop

    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_6
        :pswitch_9
        :pswitch_c
        :pswitch_f
        :pswitch_12
    .end packed-switch
.end method

.method public static stdWeightOf(Lorg/json/JSONObject;ZII)D
    .registers 12

    .prologue
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 252
    if-eqz p0, :cond_8

    const/16 v2, 0x64

    if-ge p3, v2, :cond_9

    .line 262
    :cond_8
    :goto_8
    return-wide v0

    .line 255
    :cond_9
    const-string v2, "w"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    const-string v4, "lean"

    invoke-virtual {p0, v4, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    .line 256
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-eqz v4, :cond_2b

    const-string v4, "fatKg"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2b

    .line 257
    const-string v0, "fatKg"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v0

    sub-double v0, v2, v0

    .line 259
    :cond_2b
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_37

    const-wide/16 v2, 0x0

    cmpg-double v2, v0, v2

    if-gtz v2, :cond_3d

    .line 260
    :cond_37
    invoke-static {p3, p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleBody;->stdWeight(IZ)F

    move-result v0

    float-to-double v0, v0

    goto :goto_8

    .line 262
    :cond_3d
    invoke-static {p1, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->leanFloor(ZI)D

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-static {p1, p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->fatTarget(ZI)D

    move-result-wide v4

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    div-double/2addr v4, v6

    sub-double/2addr v2, v4

    div-double/2addr v0, v2

    goto :goto_8
.end method

.method public static typeBg(Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 169
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->type:I

    packed-switch v0, :pswitch_data_26

    .line 177
    const-string v0, "\u2014"

    :goto_7
    return-object v0

    .line 170
    :pswitch_8
    const-string v0, "\u0410\u0442\u043b\u0435\u0442\u0438\u0447\u043d\u043e"

    goto :goto_7

    .line 171
    :pswitch_b
    const-string v0, "\u0411\u0430\u043b\u0430\u043d\u0441\u0438\u0440\u0430\u043d\u043e"

    goto :goto_7

    .line 172
    :pswitch_e
    const-string v0, "\u0421\u0438\u043b\u043d\u043e, \u0441 \u0438\u0437\u043b\u0438\u0448\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    goto :goto_7

    .line 173
    :pswitch_11
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->fatCls:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_19

    const-string v0, "\u0417\u0430\u0442\u043b\u044a\u0441\u0442\u044f\u0432\u0430\u043d\u0435"

    goto :goto_7

    :cond_19
    const-string v0, "\u0418\u0437\u043b\u0438\u0448\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    goto :goto_7

    .line 174
    :pswitch_1c
    const-string v0, "\u041c\u0430\u0437\u043d\u0438\u043d\u0438, \u043c\u0430\u043b\u043a\u043e \u043c\u0443\u0441\u043a\u0443\u043b\u0438"

    goto :goto_7

    .line 175
    :pswitch_1f
    const-string v0, "\u0421\u043b\u0430\u0431\u043e, \u043c\u0430\u043b\u043a\u043e \u043c\u0443\u0441\u043a\u0443\u043b\u0438"

    goto :goto_7

    .line 176
    :pswitch_22
    const-string v0, "\u041c\u043d\u043e\u0433\u043e \u043d\u0438\u0441\u043a\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    goto :goto_7

    .line 169
    nop

    :pswitch_data_26
    .packed-switch 0x0
        :pswitch_8
        :pswitch_b
        :pswitch_e
        :pswitch_11
        :pswitch_1c
        :pswitch_1f
        :pswitch_22
    .end packed-switch
.end method

.method public static typeEn(Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 182
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->type:I

    packed-switch v0, :pswitch_data_26

    .line 190
    const-string v0, "\u2014"

    :goto_7
    return-object v0

    .line 183
    :pswitch_8
    const-string v0, "Athletic"

    goto :goto_7

    .line 184
    :pswitch_b
    const-string v0, "Balanced"

    goto :goto_7

    .line 185
    :pswitch_e
    const-string v0, "Strong, excess fat"

    goto :goto_7

    .line 186
    :pswitch_11
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->fatCls:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_19

    const-string v0, "Obese"

    goto :goto_7

    :cond_19
    const-string v0, "Excess fat"

    goto :goto_7

    .line 187
    :pswitch_1c
    const-string v0, "Fat, little muscle"

    goto :goto_7

    .line 188
    :pswitch_1f
    const-string v0, "Slim, little muscle"

    goto :goto_7

    .line 189
    :pswitch_22
    const-string v0, "Very low fat"

    goto :goto_7

    .line 182
    nop

    :pswitch_data_26
    .packed-switch 0x0
        :pswitch_8
        :pswitch_b
        :pswitch_e
        :pswitch_11
        :pswitch_1c
        :pswitch_1f
        :pswitch_22
    .end packed-switch
.end method

.method public static value(Lorg/json/JSONObject;Ljava/lang/String;ZII)D
    .registers 8

    .prologue
    .line 1015
    const/4 v0, 0x1

    invoke-static {p0, p2, p3, p4, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->metrics(Lorg/json/JSONObject;ZIIZ)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    .line 1016
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->key:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 1017
    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 1020
    :goto_1f
    return-wide v0

    :cond_20
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    goto :goto_1f
.end method

.method static waterStatus(Lorg/json/JSONObject;)I
    .registers 5

    .prologue
    .line 159
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->ecwPct(Lorg/json/JSONObject;)D

    move-result-wide v0

    .line 160
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_12

    const-string v2, "water"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_14

    :cond_12
    const/4 v0, -0x1

    :goto_13
    return v0

    :cond_14
    const-wide v2, 0x4043800000000000L    # 39.0

    cmpg-double v2, v0, v2

    if-gtz v2, :cond_1f

    const/4 v0, 0x1

    goto :goto_13

    :cond_1f
    const-wide/high16 v2, 0x4044000000000000L    # 40.0

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_27

    const/4 v0, 0x2

    goto :goto_13

    :cond_27
    const/4 v0, 0x3

    goto :goto_13
.end method

.method static worst([D)D
    .registers 9

    .prologue
    .line 327
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 328
    array-length v3, p0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v3, :cond_23

    aget-wide v4, p0, v2

    .line 329
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_20

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_1c

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    cmpl-double v6, v6, v0

    if-lez v6, :cond_20

    .line 330
    :cond_1c
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    .line 328
    :cond_20
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 333
    :cond_23
    return-wide v0
.end method

.method public static zoneBg(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 536
    packed-switch p0, :pswitch_data_12

    .line 541
    const-string v0, "\u0414\u0435\u0441\u0435\u043d \u043a\u0440\u0430\u043a"

    :goto_5
    return-object v0

    .line 537
    :pswitch_6
    const-string v0, "\u0422\u043e\u0440\u0441"

    goto :goto_5

    .line 538
    :pswitch_9
    const-string v0, "\u041b\u044f\u0432\u0430 \u0440\u044a\u043a\u0430"

    goto :goto_5

    .line 539
    :pswitch_c
    const-string v0, "\u0414\u044f\u0441\u043d\u0430 \u0440\u044a\u043a\u0430"

    goto :goto_5

    .line 540
    :pswitch_f
    const-string v0, "\u041b\u044f\u0432 \u043a\u0440\u0430\u043a"

    goto :goto_5

    .line 536
    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_6
        :pswitch_9
        :pswitch_c
        :pswitch_f
    .end packed-switch
.end method

.method public static zoneEn(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 546
    packed-switch p0, :pswitch_data_12

    .line 551
    const-string v0, "Right leg"

    :goto_5
    return-object v0

    .line 547
    :pswitch_6
    const-string v0, "Trunk"

    goto :goto_5

    .line 548
    :pswitch_9
    const-string v0, "Left arm"

    goto :goto_5

    .line 549
    :pswitch_c
    const-string v0, "Right arm"

    goto :goto_5

    .line 550
    :pswitch_f
    const-string v0, "Left leg"

    goto :goto_5

    .line 546
    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_6
        :pswitch_9
        :pswitch_c
        :pswitch_f
    .end packed-switch
.end method

.method public static zoneFatNorm(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;Z)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;
    .registers 13

    .prologue
    const/4 v10, 0x4

    const/4 v9, 0x3

    const/4 v8, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 1025
    const/4 v0, 0x6

    new-array v1, v0, [D

    const-wide/16 v2, 0x0

    aput-wide v2, v1, v7

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatLo:D

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    div-double/2addr v2, v4

    aput-wide v2, v1, v6

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatLo:D

    aput-wide v2, v1, v8

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatHi:D

    aput-wide v2, v1, v9

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatVh:D

    aput-wide v2, v1, v10

    const/4 v0, 0x5

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatVh:D

    const-wide v4, 0x3ff999999999999aL    # 1.6

    mul-double/2addr v2, v4

    aput-wide v2, v1, v0

    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->LESS:[I

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v3, "\u043c\u043d\u043e\u0433\u043e \u043d\u0438\u0441\u043a\u043e"

    aput-object v3, v0, v7

    const-string v3, "\u043d\u0438\u0441\u043a\u043e"

    aput-object v3, v0, v6

    const-string v3, "\u043d\u043e\u0440\u043c\u0430"

    aput-object v3, v0, v8

    const-string v3, "\u043f\u043e\u0432\u0438\u0448\u0435\u043d\u043e"

    aput-object v3, v0, v9

    const-string v3, "\u0432\u0438\u0441\u043e\u043a\u043e"

    aput-object v3, v0, v10

    const/4 v3, 0x5

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "very low"

    aput-object v4, v3, v7

    const-string v4, "low"

    aput-object v4, v3, v6

    const-string v4, "standard"

    aput-object v4, v3, v8

    const-string v4, "elevated"

    aput-object v4, v3, v9

    const-string v4, "high"

    aput-object v4, v3, v10

    .line 1026
    invoke-static {p1, v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatPct:D

    const-string v6, " %"

    const-string v8, "Gallagher 2000 \u00b7 XEMS"

    .line 1025
    invoke-static/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    return-object v0
.end method

.method public static zoneMuscleNorm(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;Z)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;
    .registers 11

    .prologue
    const/4 v7, 0x0

    .line 1033
    const/4 v0, 0x6

    new-array v1, v0, [D

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musLo:D

    const-wide/high16 v4, 0x403e000000000000L    # 30.0

    sub-double/2addr v2, v4

    aput-wide v2, v1, v7

    const/4 v0, 0x1

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musLo:D

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    sub-double/2addr v2, v4

    aput-wide v2, v1, v0

    const/4 v0, 0x2

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musLo:D

    aput-wide v2, v1, v0

    const/4 v0, 0x3

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musHi:D

    aput-wide v2, v1, v0

    const/4 v0, 0x4

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musHi:D

    const-wide/high16 v4, 0x402e000000000000L    # 15.0

    add-double/2addr v2, v4

    aput-wide v2, v1, v0

    const/4 v0, 0x5

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musHi:D

    const-wide v4, 0x4046800000000000L    # 45.0

    add-double/2addr v2, v4

    aput-wide v2, v1, v0

    .line 1034
    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_MORE_BG:[Ljava/lang/String;

    sget-object v3, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_MORE_EN:[Ljava/lang/String;

    invoke-static {p1, v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musPct:D

    const-string v6, " %"

    const-string v8, "Schutz 2002 (FFMI) \u00b7 Webster 1984 \u00b7 XEMS"

    invoke-static/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    return-object v0
.end method

.method public static zones(Lorg/json/JSONObject;ZII)[Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;
    .registers 36

    .prologue
    .line 480
    const/4 v4, 0x5

    new-array v10, v4, [Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;

    .line 481
    const/4 v4, 0x0

    move v11, v4

    :goto_5
    const/4 v4, 0x5

    if-ge v11, v4, :cond_3b

    .line 482
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;

    invoke-direct {v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;-><init>()V

    aput-object v4, v10, v11

    .line 483
    const/4 v4, 0x1

    if-eq v11, v4, :cond_15

    const/4 v4, 0x2

    if-ne v11, v4, :cond_33

    :cond_15
    const/4 v4, 0x1

    .line 486
    :goto_16
    invoke-static/range {p1 .. p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->musLowEdge(Z)D

    move-result-wide v8

    .line 487
    aget-object v5, v10, v11

    if-eqz v4, :cond_35

    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    sub-double v6, v8, v6

    :goto_22
    iput-wide v6, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musLo:D

    .line 488
    aget-object v6, v10, v11

    if-eqz v4, :cond_37

    const-wide v4, 0x405cc00000000000L    # 115.0

    :goto_2d
    iput-wide v4, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musHi:D

    .line 481
    add-int/lit8 v4, v11, 0x1

    move v11, v4

    goto :goto_5

    .line 483
    :cond_33
    const/4 v4, 0x0

    goto :goto_16

    :cond_35
    move-wide v6, v8

    .line 487
    goto :goto_22

    .line 488
    :cond_37
    const-wide/high16 v4, 0x4069000000000000L    # 200.0

    sub-double/2addr v4, v8

    goto :goto_2d

    .line 490
    :cond_3b
    if-eqz p0, :cond_5d

    const-string v4, "segFat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    move-object v11, v4

    .line 491
    :goto_46
    if-eqz p0, :cond_60

    const-string v4, "segMus"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    move-object v7, v4

    .line 492
    :goto_51
    if-eqz v11, :cond_5b

    if-eqz v7, :cond_5b

    const/16 v4, 0x64

    move/from16 v0, p3

    if-ge v0, v4, :cond_63

    :cond_5b
    move-object v4, v10

    .line 532
    :goto_5c
    return-object v4

    .line 490
    :cond_5d
    const/4 v4, 0x0

    move-object v11, v4

    goto :goto_46

    .line 491
    :cond_60
    const/4 v4, 0x0

    move-object v7, v4

    goto :goto_51

    .line 495
    :cond_63
    const-string v4, "w"

    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    .line 496
    const-string v6, "fatKg"

    const-string v8, "fat"

    const-wide/high16 v12, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v8, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    mul-double/2addr v4, v8

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double/2addr v4, v8

    move-object/from16 v0, p0

    invoke-virtual {v0, v6, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    .line 497
    invoke-static/range {p0 .. p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->stdWeightOf(Lorg/json/JSONObject;ZII)D

    move-result-wide v14

    invoke-static/range {p1 .. p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->fatTarget(ZI)D

    move-result-wide v4

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double v16, v4, v8

    .line 498
    mul-double v18, v14, v16

    const-wide/16 v8, 0x0

    .line 499
    const/4 v4, 0x0

    move v6, v4

    :goto_95
    const/4 v4, 0x5

    if-ge v6, v4, :cond_b2

    .line 500
    invoke-virtual {v11, v6}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_a5

    const-wide/16 v4, 0x0

    :goto_a0
    add-double/2addr v8, v4

    .line 499
    add-int/lit8 v4, v6, 0x1

    move v6, v4

    goto :goto_95

    .line 500
    :cond_a5
    const-wide/16 v4, 0x0

    invoke-virtual {v11, v6}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v20

    move-wide/from16 v0, v20

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    goto :goto_a0

    .line 502
    :cond_b2
    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    const/4 v6, 0x5

    new-array v6, v6, [Ljava/lang/String;

    const/16 v20, 0x0

    const-string v21, ""

    aput-object v21, v6, v20

    const/16 v20, 0x1

    const-string v21, ""

    aput-object v21, v6, v20

    const/16 v20, 0x2

    const-string v21, ""

    aput-object v21, v6, v20

    const/16 v20, 0x3

    const-string v21, ""

    aput-object v21, v6, v20

    const/16 v20, 0x4

    const-string v21, ""

    aput-object v21, v6, v20

    move/from16 v0, p1

    move/from16 v1, p2

    invoke-static {v4, v5, v0, v1, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->fatNorm(DZI[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v4

    iget-object v6, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->edges:[D

    .line 503
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    sub-double v4, v4, v16

    mul-double/2addr v14, v4

    .line 504
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->muscleOfNormal(Lorg/json/JSONObject;ZI)[D

    move-result-object v16

    .line 505
    const/4 v4, 0x0

    move v5, v4

    :goto_f0
    const/4 v4, 0x5

    if-ge v5, v4, :cond_24b

    .line 506
    invoke-virtual {v11, v5}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v4

    if-nez v4, :cond_1d1

    .line 507
    aget-object v4, v10, v5

    invoke-virtual {v11, v5}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v20

    move-wide/from16 v0, v20

    iput-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatKg:D

    .line 508
    const-wide/16 v20, 0x0

    cmpl-double v4, v8, v20

    if-lez v4, :cond_1d1

    const-wide/16 v20, 0x0

    cmpl-double v4, v12, v20

    if-lez v4, :cond_1d1

    const-wide/16 v20, 0x0

    cmpl-double v4, v18, v20

    if-lez v4, :cond_1d1

    .line 509
    aget-object v4, v10, v5

    aget-object v17, v10, v5

    move-object/from16 v0, v17

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatKg:D

    move-wide/from16 v20, v0

    div-double v20, v20, v8

    sget-object v17, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->SHARE_FAT:[D

    aget-wide v22, v17, v5

    div-double v20, v20, v22

    move-wide/from16 v0, v20

    iput-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatShare:D

    .line 512
    sget-object v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->FAT_COEF:[D

    aget-wide v20, v4, v5

    aget-object v4, v10, v5

    iget-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatKg:D

    move-wide/from16 v22, v0

    mul-double v24, v20, v12

    sub-double v22, v22, v24

    mul-double v24, v20, v18

    add-double v24, v24, v22

    .line 513
    const-wide v26, 0x3fa999999999999aL    # 0.05

    cmpl-double v4, v24, v26

    if-lez v4, :cond_1d1

    .line 514
    aget-object v4, v10, v5

    aget-object v17, v10, v5

    move-object/from16 v0, v17

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatKg:D

    move-wide/from16 v26, v0

    div-double v26, v26, v24

    const-wide/high16 v28, 0x4059000000000000L    # 100.0

    mul-double v26, v26, v28

    move-wide/from16 v0, v26

    iput-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatPct:D

    .line 515
    aget-object v4, v10, v5

    mul-double v26, v20, v14

    const/16 v17, 0x2

    aget-wide v28, v6, v17

    mul-double v26, v26, v28

    const-wide/high16 v28, 0x4059000000000000L    # 100.0

    const/16 v17, 0x2

    aget-wide v30, v6, v17

    sub-double v28, v28, v30

    div-double v26, v26, v28

    add-double v26, v26, v22

    div-double v26, v26, v24

    const-wide/high16 v28, 0x4059000000000000L    # 100.0

    mul-double v26, v26, v28

    move-wide/from16 v0, v26

    iput-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatLo:D

    .line 516
    aget-object v4, v10, v5

    mul-double v26, v20, v14

    const/16 v17, 0x3

    aget-wide v28, v6, v17

    mul-double v26, v26, v28

    const-wide/high16 v28, 0x4059000000000000L    # 100.0

    const/16 v17, 0x3

    aget-wide v30, v6, v17

    sub-double v28, v28, v30

    div-double v26, v26, v28

    add-double v26, v26, v22

    div-double v26, v26, v24

    const-wide/high16 v28, 0x4059000000000000L    # 100.0

    mul-double v26, v26, v28

    move-wide/from16 v0, v26

    iput-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatHi:D

    .line 517
    aget-object v4, v10, v5

    mul-double v20, v20, v14

    const/16 v17, 0x4

    aget-wide v26, v6, v17

    mul-double v20, v20, v26

    const-wide/high16 v26, 0x4059000000000000L    # 100.0

    const/16 v17, 0x4

    aget-wide v28, v6, v17

    sub-double v26, v26, v28

    div-double v20, v20, v26

    add-double v20, v20, v22

    div-double v20, v20, v24

    const-wide/high16 v22, 0x4059000000000000L    # 100.0

    mul-double v20, v20, v22

    move-wide/from16 v0, v20

    iput-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatVh:D

    .line 519
    aget-object v17, v10, v5

    aget-object v4, v10, v5

    iget-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatPct:D

    move-wide/from16 v20, v0

    aget-object v4, v10, v5

    iget-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatLo:D

    move-wide/from16 v22, v0

    cmpg-double v4, v20, v22

    if-gez v4, :cond_211

    const/4 v4, 0x4

    .line 520
    :goto_1cd
    move-object/from16 v0, v17

    iput v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatStatus:I

    .line 524
    :cond_1d1
    invoke-virtual {v7, v5}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v4

    if-nez v4, :cond_20c

    .line 525
    aget-object v4, v10, v5

    invoke-virtual {v7, v5}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v20

    move-wide/from16 v0, v20

    iput-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musKg:D

    .line 526
    aget-object v4, v10, v5

    aget-wide v20, v16, v5

    move-wide/from16 v0, v20

    iput-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musPct:D

    .line 527
    aget-object v4, v10, v5

    iget-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musPct:D

    move-wide/from16 v20, v0

    invoke-static/range {v20 .. v21}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_20c

    .line 528
    aget-object v17, v10, v5

    aget-object v4, v10, v5

    iget-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musPct:D

    move-wide/from16 v20, v0

    aget-object v4, v10, v5

    iget-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musLo:D

    move-wide/from16 v22, v0

    cmpg-double v4, v20, v22

    if-gez v4, :cond_237

    const/4 v4, 0x0

    :goto_208
    move-object/from16 v0, v17

    iput v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musStatus:I

    .line 505
    :cond_20c
    add-int/lit8 v4, v5, 0x1

    move v5, v4

    goto/16 :goto_f0

    .line 519
    :cond_211
    aget-object v4, v10, v5

    iget-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatPct:D

    move-wide/from16 v20, v0

    aget-object v4, v10, v5

    iget-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatHi:D

    move-wide/from16 v22, v0

    cmpg-double v4, v20, v22

    if-gtz v4, :cond_223

    const/4 v4, 0x1

    goto :goto_1cd

    .line 520
    :cond_223
    aget-object v4, v10, v5

    iget-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatPct:D

    move-wide/from16 v20, v0

    aget-object v4, v10, v5

    iget-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatVh:D

    move-wide/from16 v22, v0

    cmpg-double v4, v20, v22

    if-gtz v4, :cond_235

    const/4 v4, 0x2

    goto :goto_1cd

    :cond_235
    const/4 v4, 0x3

    goto :goto_1cd

    .line 528
    :cond_237
    aget-object v4, v10, v5

    iget-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musPct:D

    move-wide/from16 v20, v0

    aget-object v4, v10, v5

    iget-wide v0, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musHi:D

    move-wide/from16 v22, v0

    cmpg-double v4, v20, v22

    if-gtz v4, :cond_249

    const/4 v4, 0x1

    goto :goto_208

    :cond_249
    const/4 v4, 0x4

    goto :goto_208

    :cond_24b
    move-object v4, v10

    .line 532
    goto/16 :goto_5c
.end method
