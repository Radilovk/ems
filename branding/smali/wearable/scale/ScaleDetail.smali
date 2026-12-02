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

    .line 367
    new-array v0, v3, [I

    fill-array-data v0, :array_f8

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->ORDER:[I

    .line 474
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

    .line 475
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

    .line 476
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

    .line 477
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

    .line 478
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

    .line 479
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

    .line 480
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

    .line 481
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

    .line 483
    new-array v0, v3, [I

    fill-array-data v0, :array_106

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_BOTH:[I

    .line 484
    new-array v0, v3, [I

    fill-array-data v0, :array_114

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    .line 485
    new-array v0, v3, [I

    fill-array-data v0, :array_122

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_FATS:[I

    .line 486
    new-array v0, v3, [I

    fill-array-data v0, :array_130

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_VISC:[I

    .line 487
    new-array v0, v3, [I

    fill-array-data v0, :array_13e

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_AGE:[I

    return-void

    .line 367
    :array_f8
    .array-data 4
        0x1
        0x2
        0x0
        0x3
        0x4
    .end array-data

    .line 483
    :array_106
    .array-data 4
        0x0
        0x0
        0x1
        0x2
        0x3
    .end array-data

    .line 484
    :array_114
    .array-data 4
        0x0
        0x0
        0x1
        0x4
        0x4
    .end array-data

    .line 485
    :array_122
    .array-data 4
        0x0
        0x4
        0x1
        0x2
        0x3
    .end array-data

    .line 486
    :array_130
    .array-data 4
        0x1
        0x1
        0x1
        0x2
        0x3
    .end array-data

    .line 487
    :array_13e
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
    .line 240
    const-string v0, "segMus"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 241
    const/4 v1, 0x1

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->asymmetry(Lorg/json/JSONArray;II)D

    move-result-wide v2

    .line 242
    const/4 v1, 0x3

    const/4 v4, 0x4

    invoke-static {v0, v1, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->asymmetry(Lorg/json/JSONArray;II)D

    move-result-wide v0

    .line 243
    invoke-static {p0, p1, p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ofNormal(Lorg/json/JSONObject;ZI)[[D

    move-result-object v4

    .line 244
    const/4 v5, 0x0

    aget-object v5, v4, v5

    const/4 v6, 0x1

    aget-wide v6, v5, v6

    const/4 v5, 0x0

    aget-object v5, v4, v5

    const/4 v8, 0x2

    aget-wide v8, v5, v8

    add-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    div-double/2addr v6, v8

    .line 245
    const/4 v5, 0x0

    aget-object v5, v4, v5

    const/4 v8, 0x3

    aget-wide v8, v5, v8

    const/4 v5, 0x0

    aget-object v4, v4, v5

    const/4 v5, 0x4

    aget-wide v4, v4, v5

    add-double/2addr v4, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    div-double/2addr v4, v8

    .line 246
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

.method static boneStd(ZD)D
    .registers 10

    .prologue
    const-wide/high16 v4, 0x404e000000000000L    # 60.0

    const-wide/high16 v0, 0x4004000000000000L    # 2.5

    .line 124
    if-eqz p0, :cond_20

    cmpg-double v2, p1, v4

    if-gez v2, :cond_b

    :cond_a
    :goto_a
    return-wide v0

    :cond_b
    const-wide v0, 0x4052c00000000000L    # 75.0

    cmpg-double v0, p1, v0

    if-gez v0, :cond_1a

    const-wide v0, 0x4007333333333333L    # 2.9

    goto :goto_a

    :cond_1a
    const-wide v0, 0x400999999999999aL    # 3.2

    goto :goto_a

    :cond_20
    const-wide v2, 0x4046800000000000L    # 45.0

    cmpg-double v2, p1, v2

    if-gez v2, :cond_2f

    const-wide v0, 0x3ffccccccccccccdL    # 1.8

    goto :goto_a

    :cond_2f
    cmpg-double v2, p1, v4

    if-gez v2, :cond_a

    const-wide v0, 0x400199999999999aL    # 2.2

    goto :goto_a
.end method

.method static bySector(I[I)I
    .registers 3

    .prologue
    .line 119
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

    .line 198
    const-string v2, "w"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    const-string v4, "water"

    invoke-virtual {p0, v4, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    .line 199
    const-string v6, "prot"

    invoke-virtual {p0, v6, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    .line 200
    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v8

    if-nez v8, :cond_28

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v8

    if-nez v8, :cond_28

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v8

    if-eqz v8, :cond_29

    .line 204
    :cond_28
    :goto_28
    return-wide v0

    .line 203
    :cond_29
    mul-double v0, v2, v4

    div-double/2addr v0, v10

    .line 204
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
    .line 104
    new-instance v2, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;-><init>()V

    .line 105
    if-eqz p0, :cond_17

    const-string v3, "lean"

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_17

    const/16 v3, 0x64

    move/from16 v0, p3

    if-ge v0, v3, :cond_18

    .line 115
    :cond_17
    :goto_17
    return-object v2

    .line 108
    :cond_18
    const-string v3, "w"

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v4

    const-string v3, "lean"

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v6

    const-string v3, "fatKg"

    sub-double v8, v4, v6

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    .line 109
    move/from16 v0, p1

    move/from16 v1, p3

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->leanFloor(ZI)D

    move-result-wide v10

    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->max(DD)D

    move-result-wide v10

    .line 110
    invoke-static/range {p1 .. p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->fatTarget(ZI)D

    move-result-wide v12

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    div-double/2addr v12, v14

    .line 111
    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v14, v12

    div-double v14, v10, v14

    iput-wide v14, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    .line 112
    sub-double v6, v10, v6

    iput-wide v6, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->muscle:D

    .line 113
    iget-wide v6, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    mul-double/2addr v6, v12

    sub-double/2addr v6, v8

    iput-wide v6, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->fat:D

    .line 114
    iget-wide v6, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    sub-double v4, v6, v4

    iput-wide v4, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->total:D

    goto :goto_17
.end method

.method public static ecwPct(Lorg/json/JSONObject;)D
    .registers 19

    .prologue
    .line 170
    if-eqz p0, :cond_e

    const-string v2, "f1"

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_11

    .line 171
    :cond_e
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    .line 191
    :goto_10
    return-wide v2

    .line 173
    :cond_11
    const-string v2, "z20"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    const-string v2, "z100"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 174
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

    .line 175
    :cond_33
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    goto :goto_10

    .line 177
    :cond_36
    const-wide/16 v6, 0x0

    const-wide/16 v4, 0x0

    .line 178
    const/4 v2, 0x4

    new-array v9, v2, [I

    fill-array-data v9, :array_9a

    .line 179
    array-length v10, v9

    const/4 v2, 0x0

    :goto_42
    if-ge v2, v10, :cond_72

    aget v11, v9, v2

    .line 180
    const-wide/high16 v12, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v3, v11, v12, v13}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v12

    const-wide/high16 v14, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v8, v11, v14, v15}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v14

    .line 181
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

    .line 182
    :cond_6a
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    goto :goto_10

    .line 184
    :cond_6d
    add-double/2addr v6, v12

    .line 185
    add-double/2addr v4, v14

    .line 179
    add-int/lit8 v2, v2, 0x1

    goto :goto_42

    .line 187
    :cond_72
    div-double v2, v4, v6

    .line 188
    const-wide v4, 0x3fe3333333333333L    # 0.6

    cmpg-double v4, v2, v4

    if-ltz v4, :cond_83

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpl-double v4, v2, v4

    if-ltz v4, :cond_86

    .line 189
    :cond_83
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    goto :goto_10

    .line 191
    :cond_86
    const-wide/high16 v4, 0x4043000000000000L    # 38.0

    const-wide v6, 0x3fec28f5c28f5c29L    # 0.88

    div-double/2addr v2, v6

    const-wide v6, 0x3fe5555555555555L    # 0.6666666666666666

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    mul-double/2addr v2, v4

    goto/16 :goto_10

    .line 178
    :array_9a
    .array-data 4
        0x1
        0x2
        0x3
        0x4
    .end array-data
.end method

.method static fatOk(Lorg/json/JSONObject;ZI)Z
    .registers 11

    .prologue
    const/4 v7, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 215
    const-string v2, "fat"

    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {p0, v2, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    .line 216
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-eqz v4, :cond_17

    const/4 v2, -0x1

    .line 217
    :goto_12
    if-ltz v2, :cond_39

    if-gt v2, v7, :cond_39

    :goto_16
    return v0

    .line 216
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

    .line 217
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

    .line 826
    const/4 v0, -0x1

    move v1, v2

    move v3, v0

    move v4, v2

    .line 827
    :goto_7
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_3c

    .line 828
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->status:I

    .line 829
    if-ne v0, v6, :cond_31

    move v5, v6

    .line 830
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

    .line 833
    :goto_29
    if-le v0, v3, :cond_2d

    move v3, v0

    move v4, v1

    .line 827
    :cond_2d
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_7

    .line 829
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

    .line 838
    :cond_3c
    return v4

    :cond_3d
    move v0, v5

    goto :goto_29
.end method

.method public static groupBg(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 439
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
    .line 443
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

    .line 508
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
    .line 94
    int-to-double v0, p1

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    .line 95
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
    .registers 31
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
    .line 516
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 517
    if-eqz p0, :cond_17

    const-string v4, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_17

    const/16 v4, 0x64

    move/from16 v0, p3

    if-ge v0, v4, :cond_19

    :cond_17
    move-object v4, v13

    .line 797
    :goto_18
    return-object v4

    .line 520
    :cond_19
    const-string v4, "w"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v14

    move/from16 v0, p3

    int-to-double v4, v0

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    div-double/2addr v4, v6

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v16

    .line 521
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->body(Lorg/json/JSONObject;ZI)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;

    move-result-object v18

    .line 522
    sget-object v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_BOTH_BG:[Ljava/lang/String;

    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_BOTH_EN:[Ljava/lang/String;

    move/from16 v0, p4

    invoke-static {v0, v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v19

    sget-object v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_MORE_BG:[Ljava/lang/String;

    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_MORE_EN:[Ljava/lang/String;

    move/from16 v0, p4

    invoke-static {v0, v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v20

    .line 523
    if-eqz p4, :cond_bd7

    const-string v4, " \u043a\u0433"

    .line 526
    :goto_4f
    new-instance v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v6, "fat"

    const/4 v7, 0x0

    const-string v8, "\u0422\u0435\u043b\u0435\u0441\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    const-string v9, "Body fat"

    invoke-direct {v5, v6, v7, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 527
    const-string v6, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v6

    iput-wide v6, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 528
    const-string v6, " %"

    iput-object v6, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 529
    const/4 v6, 0x1

    const-string v7, "fatKg"

    move-object/from16 v0, p0

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v8

    invoke-static {v6, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 530
    const/4 v6, 0x0

    const-string v7, "fatKg"

    move-object/from16 v0, p0

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v8

    invoke-static {v6, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 531
    const/4 v6, -0x1

    iput v6, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 532
    iget-wide v6, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_FAT_BG:[Ljava/lang/String;

    sget-object v9, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_FAT_EN:[Ljava/lang/String;

    move/from16 v0, p4

    invoke-static {v0, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    move/from16 v0, p1

    move/from16 v1, p2

    invoke-static {v6, v7, v0, v1, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->fatNorm(DZI[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v6

    sget-object v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_FATS:[I

    invoke-static {v5, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 533
    const-string v6, "\u0414\u0435\u043b\u044a\u0442 \u043d\u0430 \u043c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u0432 \u0442\u0435\u0433\u043b\u043e\u0442\u043e. \u041d\u043e\u0440\u043c\u0430\u0442\u0430 \u0437\u0430\u0432\u0438\u0441\u0438 \u043e\u0442 \u043f\u043e\u043b\u0430 \u0438 \u0432\u044a\u0437\u0440\u0430\u0441\u0442\u0442\u0430."

    iput-object v6, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 534
    const-string v6, "The share of fat in the weight. The norm depends on sex and age."

    iput-object v6, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 535
    invoke-interface {v13, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 536
    new-instance v21, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v5, "subc"

    const/4 v6, 0x0

    const-string v7, "\u041f\u043e\u0434\u043a\u043e\u0436\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    const-string v8, "Subcutaneous fat"

    move-object/from16 v0, v21

    invoke-direct {v0, v5, v6, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 537
    const-string v5, "subc"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    move-object/from16 v0, v21

    iput-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 538
    const-string v5, " %"

    move-object/from16 v0, v21

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 539
    const/4 v5, -0x1

    move-object/from16 v0, v21

    iput v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 540
    if-eqz p1, :cond_bdb

    const/4 v5, 0x6

    new-array v5, v5, [D

    fill-array-data v5, :array_c5a

    .line 541
    :goto_dd
    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->LESS:[I

    sget-object v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_FAT_BG:[Ljava/lang/String;

    sget-object v8, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_FAT_EN:[Ljava/lang/String;

    move/from16 v0, p4

    invoke-static {v0, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v21

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const-string v10, " %"

    const/4 v11, 0x1

    const-string v12, "WLA25 / Fitdays"

    invoke-static/range {v5 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v5

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_FATS:[I

    move-object/from16 v0, v21

    invoke-static {v0, v5, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 543
    const-string v5, "\u041c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u043f\u043e\u0434 \u043a\u043e\u0436\u0430\u0442\u0430. \u041f\u043e\u0432\u0435\u0447\u0435 \u043f\u043e\u0434\u043a\u043e\u0436\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u0438\u0437\u0438\u0441\u043a\u0432\u0430\u0442 \u043f\u043e-\u0432\u0438\u0441\u043e\u043a\u0430 \u0441\u0438\u043b\u0430 \u043d\u0430 \u0442\u043e\u043a\u0430."

    move-object/from16 v0, v21

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 544
    const-string v5, "Fat under the skin. More of it needs a higher current strength."

    move-object/from16 v0, v21

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 545
    move-object/from16 v0, v21

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 546
    new-instance v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v6, "visc"

    const/4 v7, 0x0

    const-string v8, "\u0412\u0438\u0441\u0446\u0435\u0440\u0430\u043b\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    const-string v9, "Visceral fat"

    invoke-direct {v5, v6, v7, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 547
    const-string v6, "visc"

    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_be3

    const-string v6, "visc"

    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    int-to-double v6, v6

    :goto_12d
    iput-wide v6, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 548
    const/4 v6, 0x0

    iput v6, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->decimals:I

    .line 549
    const/4 v6, -0x1

    iput v6, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 550
    iget-wide v6, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    move-object/from16 v0, v19

    invoke-static {v6, v7, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->visceralNorm(D[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v6

    sget-object v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_VISC:[I

    invoke-static {v5, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 551
    const-string v6, "\u041c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u043e\u043a\u043e\u043b\u043e \u0432\u044a\u0442\u0440\u0435\u0448\u043d\u0438\u0442\u0435 \u043e\u0440\u0433\u0430\u043d\u0438. \u0421\u0442\u043e\u0439\u043d\u043e\u0441\u0442 \u0434\u043e 9 \u0435 \u0432 \u043d\u043e\u0440\u043c\u0430\u0442\u0430; \u043e\u0442 10 \u043d\u0430\u0433\u043e\u0440\u0435 \u043f\u043e\u0432\u0438\u0448\u0430\u0432\u0430 \u0437\u0434\u0440\u0430\u0432\u043d\u0438\u044f \u0440\u0438\u0441\u043a."

    iput-object v6, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 552
    const-string v6, "Fat around the internal organs. Up to 9 is normal; 10 and above raises the health risk."

    iput-object v6, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 553
    invoke-interface {v13, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 556
    new-instance v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v5, "muscle"

    const/4 v6, 0x1

    const-string v7, "\u041c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043c\u0430\u0441\u0430"

    const-string v8, "Muscle mass"

    invoke-direct {v12, v5, v6, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 557
    const-string v5, "muscle"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    iput-wide v6, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 558
    iput-object v4, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 559
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v6, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    div-double/2addr v6, v14

    const-wide v8, 0x408f400000000000L    # 1000.0

    mul-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    long-to-double v6, v6

    const-wide/high16 v8, 0x4024000000000000L    # 10.0

    div-double/2addr v6, v8

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " % \u043e\u0442 \u0442\u0435\u0433\u043b\u043e\u0442\u043e"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 560
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v6, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    div-double/2addr v6, v14

    const-wide v8, 0x408f400000000000L    # 1000.0

    mul-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    long-to-double v6, v6

    const-wide/high16 v8, 0x4024000000000000L    # 10.0

    div-double/2addr v6, v8

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " % of the weight"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 561
    const/4 v5, 0x1

    iput v5, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 562
    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move/from16 v0, p1

    move-object/from16 v1, v20

    invoke-static {v6, v7, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->muscleNorm(DZ[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v5

    const-wide v6, 0x3feddb22d0e56042L    # 0.933

    mul-double v6, v6, v16

    iget-wide v8, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const/4 v11, 0x1

    move-object v10, v4

    invoke-static/range {v5 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->scaled(Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;DDLjava/lang/String;I)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v5

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    invoke-static {v12, v5, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 563
    const-string v5, "\u041c\u0435\u043a\u043e\u0442\u044a\u043a\u0430\u043d\u043d\u0430 \u043c\u0430\u0441\u0430 \u0431\u0435\u0437 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u2014 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u0437\u0430\u0435\u0434\u043d\u043e \u0441 \u0432\u043e\u0434\u0430\u0442\u0430 \u0432 \u0442\u044f\u0445. \u041e\u0446\u0435\u043d\u044f\u0432\u0430 \u0441\u0435 \u0441\u043f\u0440\u044f\u043c\u043e \u0440\u044a\u0441\u0442\u0430."

    iput-object v5, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 564
    const-string v5, "Soft lean mass \u2014 muscle together with its water, rated for the height."

    iput-object v5, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 565
    invoke-interface {v13, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 566
    new-instance v21, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v5, "skel"

    const/4 v6, 0x1

    const-string v7, "\u0421\u043a\u0435\u043b\u0435\u0442\u043d\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0438"

    const-string v8, "Skeletal muscle"

    move-object/from16 v0, v21

    invoke-direct {v0, v5, v6, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 567
    const-string v5, "skel"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    move-object/from16 v0, v21

    iput-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 568
    const-string v5, " %"

    move-object/from16 v0, v21

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 569
    const/4 v5, 0x1

    move-object/from16 v0, v21

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    mul-double/2addr v6, v14

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double/2addr v6, v8

    invoke-static {v5, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v21

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 570
    const/4 v5, 0x0

    move-object/from16 v0, v21

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    mul-double/2addr v6, v14

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double/2addr v6, v8

    invoke-static {v5, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v21

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 571
    const/4 v5, 0x1

    move-object/from16 v0, v21

    iput v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 572
    if-eqz p1, :cond_be7

    const/4 v5, 0x6

    new-array v5, v5, [D

    fill-array-data v5, :array_c76

    .line 573
    :goto_230
    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    move-object/from16 v0, v21

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const-string v10, " %"

    const/4 v11, 0x1

    const-string v12, "Janssen 2000 (MRI)"

    move-object/from16 v7, v20

    invoke-static/range {v5 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v5

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    move-object/from16 v0, v21

    invoke-static {v0, v5, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 574
    const-string v5, "\u041c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435, \u043a\u043e\u0438\u0442\u043e \u0434\u0432\u0438\u0436\u0430\u0442 \u0442\u044f\u043b\u043e\u0442\u043e \u0438 \u043a\u043e\u0438\u0442\u043e EMS \u0442\u0440\u0435\u043d\u0438\u0440\u0430. \u0420\u0430\u0441\u0442\u0430\u0442 \u043f\u0440\u0438 \u0441\u0438\u043b\u043e\u0432\u043e \u043d\u0430\u0442\u043e\u0432\u0430\u0440\u0432\u0430\u043d\u0435 \u0438 \u0434\u043e\u0441\u0442\u0430\u0442\u044a\u0447\u043d\u043e \u0431\u0435\u043b\u0442\u044a\u043a."

    move-object/from16 v0, v21

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 575
    const-string v5, "The muscles that move the body and that EMS trains. They grow with strength work and enough protein."

    move-object/from16 v0, v21

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 576
    move-object/from16 v0, v21

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 577
    new-instance v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v5, "lean"

    const/4 v6, 0x1

    const-string v7, "\u0411\u0435\u0437\u043c\u0430\u0437\u043d\u0435\u043d\u0430 \u043c\u0430\u0441\u0430"

    const-string v8, "Fat-free mass"

    invoke-direct {v12, v5, v6, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 578
    const-string v5, "lean"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    iput-wide v6, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 579
    iput-object v4, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 580
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "FFMI "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v0, v18

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->ffmi:D

    const-wide/high16 v8, 0x4024000000000000L    # 10.0

    mul-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    long-to-double v6, v6

    const-wide/high16 v8, 0x4024000000000000L    # 10.0

    div-double/2addr v6, v8

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 581
    iget-object v5, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    iput-object v5, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 582
    const/4 v5, 0x1

    iput v5, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 583
    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move/from16 v0, p1

    move-object/from16 v1, v20

    invoke-static {v6, v7, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->muscleNorm(DZ[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v5

    iget-wide v8, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const/4 v11, 0x1

    move-wide/from16 v6, v16

    move-object v10, v4

    invoke-static/range {v5 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->scaled(Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;DDLjava/lang/String;I)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v5

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    invoke-static {v12, v5, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 584
    const-string v5, "\u0426\u044f\u043b\u043e\u0442\u043e \u0442\u0435\u0433\u043b\u043e \u0431\u0435\u0437 \u043c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435: \u043c\u0443\u0441\u043a\u0443\u043b\u0438, \u043a\u043e\u0441\u0442\u0438, \u0432\u043e\u0434\u0430 \u0438 \u043e\u0440\u0433\u0430\u043d\u0438. \u0418\u043d\u0434\u0435\u043a\u0441\u044a\u0442 \u0441\u043f\u0440\u044f\u043c\u043e \u0440\u044a\u0441\u0442\u0430 (FFMI) \u0435 \u043f\u043e-\u0442\u043e\u0447\u0435\u043d \u043e\u0442 \u0418\u0422\u041c."

    iput-object v5, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 585
    const-string v5, "All of the weight except fat: muscle, bone, water and organs. The index for the height (FFMI) is more accurate than BMI."

    iput-object v5, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 586
    invoke-interface {v13, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 587
    move-object/from16 v0, v18

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_39c

    .line 588
    new-instance v21, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v5, "almi"

    const/4 v6, 0x1

    const-string v7, "\u0418\u043d\u0434\u0435\u043a\u0441 \u043d\u0430 \u043a\u0440\u0430\u0439\u043d\u0438\u0446\u0438\u0442\u0435"

    const-string v8, "Limb muscle index"

    move-object/from16 v0, v21

    invoke-direct {v0, v5, v6, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 589
    move-object/from16 v0, v18

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    move-object/from16 v0, v21

    iput-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 590
    if-eqz p4, :cond_bef

    const-string v5, " \u043a\u0433/\u043c\u00b2"

    :goto_2e6
    move-object/from16 v0, v21

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 591
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x1

    move-object/from16 v0, v18

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    mul-double v8, v8, v16

    invoke-static {v6, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u0432 \u0440\u044a\u0446\u0435\u0442\u0435 \u0438 \u043a\u0440\u0430\u043a\u0430\u0442\u0430"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v21

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 592
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x0

    move-object/from16 v0, v18

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    mul-double v8, v8, v16

    invoke-static {v6, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " in the arms and legs"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v21

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 593
    const/4 v5, 0x1

    move-object/from16 v0, v21

    iput v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 594
    if-eqz p1, :cond_bf3

    const/4 v5, 0x6

    new-array v5, v5, [D

    fill-array-data v5, :array_c92

    .line 595
    :goto_33b
    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    move-object/from16 v0, v21

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    move-object/from16 v0, v21

    iget-object v10, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    const/4 v11, 0x1

    const-string v12, "EWGSOP2 2019 \u00b7 Imboden 2017"

    move-object/from16 v7, v20

    invoke-static/range {v5 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v5

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    move-object/from16 v0, v21

    invoke-static {v0, v5, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 597
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u043d\u0430 \u0440\u044a\u0446\u0435\u0442\u0435 \u0438 \u043a\u0440\u0430\u043a\u0430\u0442\u0430 \u0441\u043f\u0440\u044f\u043c\u043e \u0440\u044a\u0441\u0442\u0430. \u041f\u043e\u0434 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz p1, :cond_bfb

    const-string v5, "7,0"

    :goto_364
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u0435 \u043f\u0440\u0438\u0437\u043d\u0430\u043a \u0437\u0430 \u0437\u0430\u0433\u0443\u0431\u0430 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043c\u0430\u0441\u0430 (\u0441\u0430\u0440\u043a\u043e\u043f\u0435\u043d\u0438\u044f) \u2014 \u0442\u043e\u0447\u043d\u043e \u0442\u043e\u0432\u0430 EMS \u0432\u044a\u0437\u0441\u0442\u0430\u043d\u043e\u0432\u044f\u0432\u0430."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v21

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 599
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Arm and leg muscle for the height. Below "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz p1, :cond_bff

    const-string v5, "7.0"

    :goto_385
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " signals muscle loss (sarcopenia) \u2014 exactly what EMS rebuilds."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v21

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 601
    move-object/from16 v0, v21

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 604
    :cond_39c
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->balance(Lorg/json/JSONObject;ZI)[D

    move-result-object v5

    .line 605
    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->worst([D)D

    move-result-wide v8

    .line 606
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_4bd

    .line 607
    new-instance v16, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v6, "bal"

    const/4 v7, 0x1

    const-string v10, "\u041c\u0443\u0441\u043a\u0443\u043b\u0435\u043d \u0431\u0430\u043b\u0430\u043d\u0441"

    const-string v11, "Muscle balance"

    move-object/from16 v0, v16

    invoke-direct {v0, v6, v7, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 608
    move-object/from16 v0, v16

    iput-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 609
    const-string v6, " %"

    move-object/from16 v0, v16

    iput-object v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 610
    const/4 v6, 0x0

    move-object/from16 v0, v16

    iput v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->decimals:I

    .line 611
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0440\u044a\u0446\u0435 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/4 v7, 0x0

    aget-wide v10, v5, v7

    invoke-static {v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pct0(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u00b7 \u043a\u0440\u0430\u043a\u0430 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/4 v7, 0x1

    aget-wide v10, v5, v7

    invoke-static {v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pct0(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u00b7 \u0433\u043e\u0440\u0435/\u0434\u043e\u043b\u0443 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/4 v7, 0x2

    aget-wide v10, v5, v7

    invoke-static {v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pct0(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v0, v16

    iput-object v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 612
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "arms "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/4 v7, 0x0

    aget-wide v10, v5, v7

    invoke-static {v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pct0(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u00b7 legs "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/4 v7, 0x1

    aget-wide v10, v5, v7

    invoke-static {v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pct0(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u00b7 upper/lower "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/4 v7, 0x2

    aget-wide v10, v5, v7

    invoke-static {v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pct0(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 613
    const/4 v5, -0x1

    move-object/from16 v0, v16

    iput v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 614
    const/4 v5, 0x6

    new-array v5, v5, [D

    fill-array-data v5, :array_cae

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->LESS:[I

    const/4 v7, 0x5

    new-array v7, v7, [Ljava/lang/String;

    const/4 v10, 0x0

    const-string v11, "\u0431\u0430\u043b\u0430\u043d\u0441\u0438\u0440\u0430\u043d\u043e"

    aput-object v11, v7, v10

    const/4 v10, 0x1

    const-string v11, "\u0431\u0430\u043b\u0430\u043d\u0441\u0438\u0440\u0430\u043d\u043e"

    aput-object v11, v7, v10

    const/4 v10, 0x2

    const-string v11, "\u043b\u0435\u043a\u043e"

    aput-object v11, v7, v10

    const/4 v10, 0x3

    const-string v11, "\u043d\u0435\u0440\u0430\u0432\u043d\u043e"

    aput-object v11, v7, v10

    const/4 v10, 0x4

    const-string v11, "\u0441\u0438\u043b\u043d\u043e \u043d\u0435\u0440\u0430\u0432\u043d\u043e"

    aput-object v11, v7, v10

    const/4 v10, 0x5

    new-array v10, v10, [Ljava/lang/String;

    const/4 v11, 0x0

    const-string v12, "balanced"

    aput-object v12, v10, v11

    const/4 v11, 0x1

    const-string v12, "balanced"

    aput-object v12, v10, v11

    const/4 v11, 0x2

    const-string v12, "slight"

    aput-object v12, v10, v11

    const/4 v11, 0x3

    const-string v12, "uneven"

    aput-object v12, v10, v11

    const/4 v11, 0x4

    const-string v12, "strongly uneven"

    aput-object v12, v10, v11

    .line 615
    move/from16 v0, p4

    invoke-static {v0, v7, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    const-string v10, " %"

    const/4 v11, 0x0

    const-string v12, "InBody 270 (\u0431\u0430\u043b\u0430\u043d\u0441)"

    .line 614
    invoke-static/range {v5 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v5

    const/4 v6, 0x5

    new-array v6, v6, [I

    fill-array-data v6, :array_cca

    move-object/from16 v0, v16

    invoke-static {v0, v5, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 618
    const-string v5, "\u041d\u0430\u0439-\u0433\u043e\u043b\u044f\u043c\u0430\u0442\u0430 \u0440\u0430\u0437\u043b\u0438\u043a\u0430 \u0432 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435: \u043b\u044f\u0432\u0430/\u0434\u044f\u0441\u043d\u0430 \u0440\u044a\u043a\u0430, \u043b\u044f\u0432/\u0434\u0435\u0441\u0435\u043d \u043a\u0440\u0430\u043a \u0438\u043b\u0438 \u0440\u044a\u0446\u0435 \u0441\u043f\u0440\u044f\u043c\u043e \u043a\u0440\u0430\u043a\u0430 (\u0432\u0441\u044f\u043a\u043e \u0441\u043f\u0440\u044f\u043c\u043e \u043d\u043e\u0440\u043c\u0430\u0442\u0430 \u0441\u0438). \u0414\u043e 5 % \u0435 \u0431\u0430\u043b\u0430\u043d\u0441\u0438\u0440\u0430\u043d\u043e, \u043d\u0430\u0434 10 % \u2014 EMS \u0441 \u043f\u043e\u0432\u0435\u0447\u0435 \u0442\u043e\u043a \u043d\u0430 \u043f\u043e-\u0441\u043b\u0430\u0431\u0430\u0442\u0430 \u0441\u0442\u0440\u0430\u043d\u0430 \u043d\u0435 \u043f\u043e\u043c\u0430\u0433\u0430; \u043f\u043e\u043c\u0430\u0433\u0430\u0442 \u0435\u0434\u043d\u043e\u0441\u0442\u0440\u0430\u043d\u043d\u0438 \u0443\u043f\u0440\u0430\u0436\u043d\u0435\u043d\u0438\u044f."

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 621
    const-string v5, "The largest muscle difference: left/right arm, left/right leg or arms against legs (each against its norm). Under 5 % is balanced, over 10 % calls for single-side exercises."

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 623
    move-object/from16 v0, v16

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 627
    :cond_4bd
    new-instance v16, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v5, "water"

    const/4 v6, 0x2

    const-string v7, "\u0412\u043e\u0434\u0430"

    const-string v8, "Body water"

    move-object/from16 v0, v16

    invoke-direct {v0, v5, v6, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 628
    const-string v5, "water"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    move-object/from16 v0, v16

    iput-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 629
    const-string v5, " %"

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 630
    const/4 v5, 0x1

    move-object/from16 v0, v16

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    mul-double/2addr v6, v14

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double/2addr v6, v8

    invoke-static {v5, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 631
    const/4 v5, 0x0

    move-object/from16 v0, v16

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    mul-double/2addr v6, v14

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double/2addr v6, v8

    invoke-static {v5, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 632
    const/4 v5, 0x1

    move-object/from16 v0, v16

    iput v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 633
    move-object/from16 v0, v16

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    move/from16 v0, p1

    move-object/from16 v1, v19

    invoke-static {v6, v7, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->waterNorm(DZ[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v12

    .line 634
    iget-object v5, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->edges:[D

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    const/4 v7, 0x5

    new-array v7, v7, [Ljava/lang/String;

    const/4 v8, 0x0

    const-string v9, "\u043c\u043d\u043e\u0433\u043e \u043d\u0438\u0441\u043a\u043e"

    aput-object v9, v7, v8

    const/4 v8, 0x1

    const-string v9, "\u043d\u0438\u0441\u043a\u043e"

    aput-object v9, v7, v8

    const/4 v8, 0x2

    const-string v9, "\u043d\u043e\u0440\u043c\u0430"

    aput-object v9, v7, v8

    const/4 v8, 0x3

    const-string v9, "\u0434\u043e\u0431\u0440\u043e"

    aput-object v9, v7, v8

    const/4 v8, 0x4

    const-string v9, "\u043c\u043d\u043e\u0433\u043e \u0432\u0438\u0441\u043e\u043a\u043e"

    aput-object v9, v7, v8

    const/4 v8, 0x5

    new-array v8, v8, [Ljava/lang/String;

    const/4 v9, 0x0

    const-string v10, "very low"

    aput-object v10, v8, v9

    const/4 v9, 0x1

    const-string v10, "low"

    aput-object v10, v8, v9

    const/4 v9, 0x2

    const-string v10, "normal"

    aput-object v10, v8, v9

    const/4 v9, 0x3

    const-string v10, "good"

    aput-object v10, v8, v9

    const/4 v9, 0x4

    const-string v10, "very high"

    aput-object v10, v8, v9

    move/from16 v0, p4

    invoke-static {v0, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v16

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const-string v10, " %"

    const/4 v11, 0x1

    iget-object v12, v12, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->source:Ljava/lang/String;

    invoke-static/range {v5 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v5

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    move-object/from16 v0, v16

    invoke-static {v0, v5, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 637
    const-string v5, "\u041e\u0431\u0449\u043e\u0442\u043e \u043a\u043e\u043b\u0438\u0447\u0435\u0441\u0442\u0432\u043e \u0432\u043e\u0434\u0430 \u0432 \u0442\u044f\u043b\u043e\u0442\u043e. \u0414\u043e\u0431\u0440\u0430\u0442\u0430 \u0445\u0438\u0434\u0440\u0430\u0442\u0430\u0446\u0438\u044f \u043f\u043e\u0434\u043e\u0431\u0440\u044f\u0432\u0430 \u043f\u0440\u043e\u0432\u0435\u0436\u0434\u0430\u043d\u0435\u0442\u043e \u043d\u0430 \u0442\u043e\u043a\u0430."

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 638
    const-string v5, "Total body water. Good hydration improves current conduction."

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 639
    move-object/from16 v0, v16

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 640
    new-instance v16, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v5, "prot"

    const/4 v6, 0x2

    const-string v7, "\u0411\u0435\u043b\u0442\u044a\u043a"

    const-string v8, "Protein"

    move-object/from16 v0, v16

    invoke-direct {v0, v5, v6, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 641
    const-string v5, "prot"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    move-object/from16 v0, v16

    iput-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 642
    const-string v5, " %"

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 643
    const/4 v5, 0x1

    move-object/from16 v0, v16

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    mul-double/2addr v6, v14

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double/2addr v6, v8

    invoke-static {v5, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 644
    const/4 v5, 0x0

    move-object/from16 v0, v16

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    mul-double/2addr v6, v14

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double/2addr v6, v8

    invoke-static {v5, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 645
    const/4 v5, 0x1

    move-object/from16 v0, v16

    iput v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 646
    const/4 v5, 0x6

    new-array v5, v5, [D

    fill-array-data v5, :array_cd8

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    move-object/from16 v0, v16

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const-string v10, " %"

    const/4 v11, 0x1

    const-string v12, "WLA25 / Fitdays"

    move-object/from16 v7, v20

    invoke-static/range {v5 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v5

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    move-object/from16 v0, v16

    invoke-static {v0, v5, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 648
    const-string v5, "\u0411\u0435\u043b\u0442\u044a\u043a\u044a\u0442 \u0432 \u0442\u044f\u043b\u043e\u0442\u043e \u2014 \u043e\u0441\u043d\u043e\u0432\u0435\u043d \u0433\u0440\u0430\u0434\u0438\u0432\u0435\u043d \u043c\u0430\u0442\u0435\u0440\u0438\u0430\u043b \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435."

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 649
    const-string v5, "Body protein \u2014 the main building material of muscle."

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 650
    move-object/from16 v0, v16

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 651
    invoke-static/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->ecwPct(Lorg/json/JSONObject;)D

    move-result-wide v8

    .line 652
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_6ed

    .line 653
    new-instance v16, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v5, "ecw"

    const/4 v6, 0x2

    const-string v7, "\u0418\u0437\u0432\u044a\u043d\u043a\u043b\u0435\u0442\u044a\u0447\u043d\u0430 \u0432\u043e\u0434\u0430"

    const-string v10, "Extracellular water"

    move-object/from16 v0, v16

    invoke-direct {v0, v5, v6, v7, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 654
    move-object/from16 v0, v16

    iput-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 655
    const-string v5, " %"

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 656
    const-string v5, "water"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    mul-double/2addr v6, v14

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    div-double/2addr v6, v10

    .line 657
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v10, 0x1

    mul-double v22, v6, v8

    const-wide/high16 v24, 0x4059000000000000L    # 100.0

    div-double v22, v22, v24

    move-wide/from16 v0, v22

    invoke-static {v10, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, " \u0438\u0437\u0432\u044a\u043d \u00b7 "

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v10, 0x1

    const-wide/high16 v22, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v24, 0x4059000000000000L    # 100.0

    div-double v24, v8, v24

    sub-double v22, v22, v24

    mul-double v22, v22, v6

    move-wide/from16 v0, v22

    invoke-static {v10, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, " \u0432 \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435 \u00b7 \u043a\u043b\u0435\u0442\u044a\u0447\u043d\u0430 \u043c\u0430\u0441\u0430 "

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v10, 0x1

    .line 658
    move-object/from16 v0, p0

    invoke-static {v0, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->cellMass(Lorg/json/JSONObject;D)D

    move-result-wide v22

    move-wide/from16 v0, v22

    invoke-static {v10, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 659
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v10, 0x0

    mul-double v22, v6, v8

    const-wide/high16 v24, 0x4059000000000000L    # 100.0

    div-double v22, v22, v24

    move-wide/from16 v0, v22

    invoke-static {v10, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, " outside \u00b7 "

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v10, 0x0

    const-wide/high16 v22, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v24, 0x4059000000000000L    # 100.0

    div-double v24, v8, v24

    sub-double v22, v22, v24

    mul-double v6, v6, v22

    invoke-static {v10, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " in the cells \u00b7 cell mass "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v6, 0x0

    .line 660
    move-object/from16 v0, p0

    invoke-static {v0, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->cellMass(Lorg/json/JSONObject;D)D

    move-result-wide v10

    invoke-static {v6, v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 661
    const/4 v5, 0x0

    move-object/from16 v0, v16

    iput v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 662
    const/4 v5, 0x6

    new-array v5, v5, [D

    fill-array-data v5, :array_cf4

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->BOTH:[I

    const-string v10, " %"

    const/4 v11, 0x1

    const-string v12, "Hanai \u00b7 InBody 36\u201339 %"

    move-object/from16 v7, v19

    invoke-static/range {v5 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v5

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_BOTH:[I

    move-object/from16 v0, v16

    invoke-static {v0, v5, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 664
    const-string v5, "\u041a\u0430\u043a\u0432\u0430 \u0447\u0430\u0441\u0442 \u043e\u0442 \u0432\u043e\u0434\u0430\u0442\u0430 \u0435 \u0438\u0437\u0432\u044a\u043d \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435. \u0420\u0430\u0441\u0442\u0435 \u043f\u0440\u0438 \u043f\u043e\u0434\u0443\u0432\u0430\u043d\u0435 (\u0441\u043b\u0435\u0434 \u0442\u0435\u0436\u043a\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430, \u043f\u0440\u0438 \u0437\u0430\u0434\u0440\u044a\u0436\u043a\u0430 \u043d\u0430 \u0442\u0435\u0447\u043d\u043e\u0441\u0442\u0438) \u0438 \u043a\u043e\u0433\u0430\u0442\u043e \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435 \u0433\u0443\u0431\u044f\u0442 \u0432\u043e\u0434\u0430; \u043f\u0430\u0434\u0430 \u043f\u0440\u0438 \u0434\u043e\u0431\u0440\u0435 \u0445\u0438\u0434\u0440\u0430\u0442\u0438\u0440\u0430\u043d\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0438. \u0418\u0437\u0447\u0438\u0441\u043b\u044f\u0432\u0430 \u0441\u0435 \u043e\u0442 \u0434\u0432\u0435\u0442\u0435 \u0447\u0435\u0441\u0442\u043e\u0442\u0438 \u043d\u0430 \u0442\u043e\u043a\u0430 \u2014 \u043d\u0430\u0439-\u0441\u0438\u0433\u0443\u0440\u043d\u0430 \u0435 \u043f\u0440\u043e\u043c\u044f\u043d\u0430\u0442\u0430 \u043e\u0442 \u0438\u0437\u043c\u0435\u0440\u0432\u0430\u043d\u0435 \u0434\u043e \u0438\u0437\u043c\u0435\u0440\u0432\u0430\u043d\u0435."

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 667
    const-string v5, "How much of the water is outside the cells. It rises with swelling (after a hard session, fluid retention) and when the cells lose water. From the two frequencies \u2014 the change between weigh-ins is the surest part."

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 670
    move-object/from16 v0, v16

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 672
    :cond_6ed
    new-instance v16, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v5, "bone"

    const/4 v6, 0x2

    const-string v7, "\u041a\u043e\u0441\u0442\u043d\u0430 \u043c\u0430\u0441\u0430"

    const-string v8, "Bone mass"

    move-object/from16 v0, v16

    invoke-direct {v0, v5, v6, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 673
    const-string v5, "bone"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    move-object/from16 v0, v16

    iput-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 674
    move-object/from16 v0, v16

    iput-object v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 675
    const/4 v5, 0x1

    move-object/from16 v0, v16

    iput v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 676
    move/from16 v0, p1

    invoke-static {v0, v14, v15}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->boneStd(ZD)D

    move-result-wide v6

    .line 677
    const/4 v5, 0x6

    new-array v5, v5, [D

    const/4 v8, 0x0

    const-wide v10, 0x3ff6666666666666L    # 1.4

    sub-double v10, v6, v10

    aput-wide v10, v5, v8

    const/4 v8, 0x1

    const-wide v10, 0x3fe6666666666666L    # 0.7

    sub-double v10, v6, v10

    aput-wide v10, v5, v8

    const/4 v8, 0x2

    const-wide v10, 0x3fc999999999999aL    # 0.2

    sub-double v10, v6, v10

    aput-wide v10, v5, v8

    const/4 v8, 0x3

    const-wide v10, 0x3fc999999999999aL    # 0.2

    add-double/2addr v10, v6

    aput-wide v10, v5, v8

    const/4 v8, 0x4

    const-wide v10, 0x3feccccccccccccdL    # 0.9

    add-double/2addr v10, v6

    aput-wide v10, v5, v8

    const/4 v8, 0x5

    const-wide v10, 0x400199999999999aL    # 2.2

    add-double/2addr v6, v10

    aput-wide v6, v5, v8

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    move-object/from16 v0, v16

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const/4 v11, 0x1

    const-string v12, "Tanita / Fitdays"

    move-object/from16 v7, v20

    move-object v10, v4

    invoke-static/range {v5 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v5

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    move-object/from16 v0, v16

    invoke-static {v0, v5, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 679
    const-string v5, "\u041c\u0438\u043d\u0435\u0440\u0430\u043b\u043d\u043e\u0442\u043e \u0441\u044a\u0434\u044a\u0440\u0436\u0430\u043d\u0438\u0435 \u043d\u0430 \u043a\u043e\u0441\u0442\u0438\u0442\u0435, \u043e\u0446\u0435\u043d\u0435\u043d\u043e \u043e\u0442 \u0431\u0435\u0437\u043c\u0430\u0437\u043d\u0435\u043d\u0430\u0442\u0430 \u043c\u0430\u0441\u0430."

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 680
    const-string v5, "The bone mineral content, estimated from the fat-free mass."

    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 681
    move-object/from16 v0, v16

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 684
    invoke-static/range {p0 .. p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->control(Lorg/json/JSONObject;ZII)Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;

    move-result-object v6

    .line 685
    new-instance v16, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v5, "w"

    const/4 v7, 0x3

    const-string v8, "\u0422\u0435\u0433\u043b\u043e"

    const-string v9, "Weight"

    move-object/from16 v0, v16

    invoke-direct {v0, v5, v7, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 686
    move-object/from16 v0, v16

    iput-wide v14, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 687
    move-object/from16 v0, v16

    iput-object v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 688
    iget-wide v8, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-eqz v5, :cond_c03

    const-string v5, ""

    :goto_7a0
    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 689
    iget-wide v8, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-eqz v5, :cond_c1f

    const-string v5, ""

    :goto_7ae
    move-object/from16 v0, v16

    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 690
    const/4 v5, 0x0

    move-object/from16 v0, v16

    iput v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 691
    iget-wide v8, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_80e

    .line 692
    iget-wide v6, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    .line 693
    const/4 v5, 0x6

    new-array v5, v5, [D

    const/4 v8, 0x0

    const-wide v10, 0x3fe6666666666666L    # 0.7

    mul-double/2addr v10, v6

    aput-wide v10, v5, v8

    const/4 v8, 0x1

    const-wide v10, 0x3fea3d70a3d70a3dL    # 0.82

    mul-double/2addr v10, v6

    aput-wide v10, v5, v8

    const/4 v8, 0x2

    const-wide v10, 0x3fed70a3d70a3d71L    # 0.92

    mul-double/2addr v10, v6

    aput-wide v10, v5, v8

    const/4 v8, 0x3

    const-wide v10, 0x3ff147ae147ae148L    # 1.08

    mul-double/2addr v10, v6

    aput-wide v10, v5, v8

    const/4 v8, 0x4

    const-wide v10, 0x3ff3333333333333L    # 1.2

    mul-double/2addr v10, v6

    aput-wide v10, v5, v8

    const/4 v8, 0x5

    const-wide v10, 0x3ff7333333333333L    # 1.45

    mul-double/2addr v6, v10

    aput-wide v6, v5, v8

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->BOTH:[I

    const/4 v11, 0x1

    const-string v12, "XEMS"

    move-object/from16 v7, v19

    move-wide v8, v14

    move-object v10, v4

    invoke-static/range {v5 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v4

    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_BOTH:[I

    move-object/from16 v0, v16

    invoke-static {v0, v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 696
    :cond_80e
    const-string v4, "\u0417\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u043d\u043e\u0442\u043e \u0442\u0435\u0433\u043b\u043e \u0441\u0435 \u043e\u043f\u0440\u0435\u0434\u0435\u043b\u044f \u043e\u0442 \u0441\u043e\u0431\u0441\u0442\u0432\u0435\u043d\u0430\u0442\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043c\u0430\u0441\u0430 \u043f\u0440\u0438 \u0437\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u0435\u043d \u043f\u0440\u043e\u0446\u0435\u043d\u0442 \u043c\u0430\u0437\u043d\u0438\u043d\u0438."

    move-object/from16 v0, v16

    iput-object v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 697
    const-string v4, "The healthy weight is derived from the client\'s own muscle mass at a healthy fat percentage."

    move-object/from16 v0, v16

    iput-object v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 698
    move-object/from16 v0, v16

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 699
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v5, "bmi"

    const/4 v6, 0x3

    const-string v7, "\u0418\u0422\u041c"

    const-string v8, "BMI"

    invoke-direct {v4, v5, v6, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 700
    const-string v5, "bmi"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    iput-wide v6, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 701
    const/4 v5, 0x0

    iput v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 702
    iget-wide v6, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    move-object/from16 v0, v19

    invoke-static {v6, v7, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->bmiNorm(D[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v5

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_BOTH:[I

    invoke-static {v4, v5, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 703
    const-string v5, "\u0421\u044a\u043e\u0442\u043d\u043e\u0448\u0435\u043d\u0438\u0435 \u0442\u0435\u0433\u043b\u043e/\u0440\u044a\u0441\u0442. \u041d\u0435 \u0440\u0430\u0437\u043b\u0438\u0447\u0430\u0432\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u043e\u0442 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u0438 \u043f\u0440\u0438 \u0430\u0442\u043b\u0435\u0442\u0438\u0447\u043d\u043e \u0442\u0435\u043b\u043e\u0441\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u043d\u0430\u0434\u0446\u0435\u043d\u044f\u0432\u0430."

    iput-object v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 704
    const-string v5, "Weight relative to height. It does not tell muscle from fat and overrates athletic builds."

    iput-object v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 705
    invoke-interface {v13, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 706
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v5, "bmr"

    const/4 v6, 0x3

    const-string v7, "\u0411\u0430\u0437\u043e\u0432 \u043c\u0435\u0442\u0430\u0431\u043e\u043b\u0438\u0437\u044a\u043c"

    const-string v8, "Basal metabolic rate"

    invoke-direct {v4, v5, v6, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 707
    const-string v5, "bmr"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    iput-wide v6, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 708
    const-string v5, " kcal"

    iput-object v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 709
    const/4 v5, 0x0

    iput v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->decimals:I

    .line 710
    const/4 v5, 0x1

    iput v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 711
    move/from16 v0, p1

    move/from16 v1, p3

    move/from16 v2, p2

    invoke-static {v0, v14, v15, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->mifflin(ZDII)D

    move-result-wide v6

    .line 712
    const/4 v5, 0x6

    new-array v5, v5, [D

    const/4 v8, 0x0

    const-wide v10, 0x3fe70a3d70a3d70aL    # 0.72

    mul-double/2addr v10, v6

    aput-wide v10, v5, v8

    const/4 v8, 0x1

    const-wide v10, 0x3feb333333333333L    # 0.85

    mul-double/2addr v10, v6

    aput-wide v10, v5, v8

    const/4 v8, 0x2

    const-wide v10, 0x3fee666666666666L    # 0.95

    mul-double/2addr v10, v6

    aput-wide v10, v5, v8

    const/4 v8, 0x3

    const-wide v10, 0x3ff0cccccccccccdL    # 1.05

    mul-double/2addr v10, v6

    aput-wide v10, v5, v8

    const/4 v8, 0x4

    const-wide v10, 0x3ff2666666666666L    # 1.15

    mul-double/2addr v10, v6

    aput-wide v10, v5, v8

    const/4 v8, 0x5

    const-wide v10, 0x3ff599999999999aL    # 1.35

    mul-double/2addr v6, v10

    aput-wide v6, v5, v8

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    iget-wide v8, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const-string v10, " kcal"

    const/4 v11, 0x0

    const-string v12, "Katch\u2013McArdle \u00b7 Mifflin"

    move-object/from16 v7, v20

    invoke-static/range {v5 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v5

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    invoke-static {v4, v5, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 714
    const-string v5, "\u0415\u043d\u0435\u0440\u0433\u0438\u044f\u0442\u0430, \u043a\u043e\u044f\u0442\u043e \u0442\u044f\u043b\u043e\u0442\u043e \u0438\u0437\u0440\u0430\u0437\u0445\u043e\u0434\u0432\u0430 \u0432 \u043f\u043e\u043a\u043e\u0439 \u0437\u0430 \u0435\u0434\u043d\u043e \u0434\u0435\u043d\u043e\u043d\u043e\u0449\u0438\u0435."

    iput-object v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 715
    const-string v5, "The energy the body uses at rest in a day."

    iput-object v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 716
    invoke-interface {v13, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 717
    iget-wide v6, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_90e

    .line 718
    new-instance v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v6, "dci"

    const/4 v7, 0x3

    const-string v8, "\u0414\u043d\u0435\u0432\u043d\u0438 \u043a\u0430\u043b\u043e\u0440\u0438\u0438"

    const-string v9, "Daily calories"

    invoke-direct {v5, v6, v7, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 719
    iget-wide v6, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    const-wide v8, 0x3ff8cccccccccccdL    # 1.55

    mul-double/2addr v6, v8

    iput-wide v6, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 720
    const-string v4, " kcal"

    iput-object v4, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 721
    const/4 v4, 0x0

    iput v4, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->decimals:I

    .line 722
    const-string v4, "\u043f\u0440\u0438 \u0443\u043c\u0435\u0440\u0435\u043d\u0430 \u0430\u043a\u0442\u0438\u0432\u043d\u043e\u0441\u0442 (\u00d71,55)"

    iput-object v4, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 723
    const-string v4, "at a moderately active life (\u00d71.55)"

    iput-object v4, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 724
    const-string v4, "\u041a\u043e\u043b\u043a\u043e \u0435\u043d\u0435\u0440\u0433\u0438\u044f \u0445\u0430\u0440\u0447\u0438 \u0442\u044f\u043b\u043e\u0442\u043e \u0437\u0430 \u0434\u0435\u043d \u043f\u0440\u0438 \u0443\u043c\u0435\u0440\u0435\u043d\u0430 \u0430\u043a\u0442\u0438\u0432\u043d\u043e\u0441\u0442 \u2014 \u0431\u0430\u0437\u043e\u0432\u0438\u044f\u0442 \u043c\u0435\u0442\u0430\u0431\u043e\u043b\u0438\u0437\u044a\u043c \u00d7 1,55. \u0417\u0430 \u043e\u0442\u0441\u043b\u0430\u0431\u0432\u0430\u043d\u0435 \u0441\u0435 \u044f\u0434\u0435 \u0441 300\u2013500 kcal \u043f\u043e-\u043c\u0430\u043b\u043a\u043e, \u0437\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u2014 \u0441 200\u2013300 \u043f\u043e\u0432\u0435\u0447\u0435."

    iput-object v4, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 726
    const-string v4, "The energy the body spends in a day at a moderately active life \u2014 BMR \u00d7 1.55. To lose fat eat 300\u2013500 kcal less, to build muscle 200\u2013300 more."

    iput-object v4, v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 728
    invoke-interface {v13, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 730
    :cond_90e
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->obesity(Lorg/json/JSONObject;ZI)D

    move-result-wide v8

    .line 731
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_a15

    .line 732
    new-instance v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v4, "obes"

    const/4 v5, 0x3

    const-string v6, "\u0421\u0442\u0435\u043f\u0435\u043d \u043d\u0430 \u0437\u0430\u0442\u043b\u044a\u0441\u0442\u044f\u0432\u0430\u043d\u0435"

    const-string v7, "Obesity degree"

    invoke-direct {v14, v4, v5, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 733
    iput-wide v8, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 734
    const-string v4, " %"

    iput-object v4, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 735
    const/4 v4, 0x0

    iput v4, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->decimals:I

    .line 736
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u043e\u0442 \u0441\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u043e\u0442\u043e \u0442\u0435\u0433\u043b\u043e "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x1

    move/from16 v0, p3

    move/from16 v1, p1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleBody;->stdWeight(IZ)F

    move-result v6

    float-to-double v6, v6

    invoke-static {v5, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 737
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "of the standard weight "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x0

    move/from16 v0, p3

    move/from16 v1, p1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleBody;->stdWeight(IZ)F

    move-result v6

    float-to-double v6, v6

    invoke-static {v5, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 738
    const/4 v4, 0x0

    iput v4, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 739
    const/4 v4, 0x6

    new-array v5, v4, [D

    fill-array-data v5, :array_d10

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->BOTH:[I

    const-string v10, " %"

    const/4 v11, 0x0

    const-string v12, "InBody 270"

    move-object/from16 v7, v19

    invoke-static/range {v5 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v4

    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_BOTH:[I

    invoke-static {v14, v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 741
    const-wide v4, 0x405b800000000000L    # 110.0

    cmpl-double v4, v8, v4

    if-lez v4, :cond_9d4

    invoke-static/range {p0 .. p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->fatOk(Lorg/json/JSONObject;ZI)Z

    move-result v4

    if-eqz v4, :cond_9d4

    .line 742
    const/4 v4, 0x1

    iput v4, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->status:I

    .line 743
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u2014 \u043d\u0430\u0434 \u043d\u0435\u0433\u043e \u043e\u0442 \u043c\u0443\u0441\u043a\u0443\u043b\u0438"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 744
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u2014 above it by muscle"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 746
    :cond_9d4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0422\u0435\u0433\u043b\u043e\u0442\u043e \u0441\u043f\u0440\u044f\u043c\u043e \u0441\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u043e\u0442\u043e \u0437\u0430 \u0440\u044a\u0441\u0442\u0430 (\u0418\u0422\u041c "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-eqz p1, :cond_c3b

    const-string v4, "22"

    :goto_9e3
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "). \u041a\u0430\u0442\u043e \u0418\u0422\u041c \u043d\u0435 \u0440\u0430\u0437\u043b\u0438\u0447\u0430\u0432\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u043e\u0442 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u2014 \u0437\u0430 \u043c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u0433\u043b\u0435\u0434\u0430\u0439\u0442\u0435 \u043f\u0440\u043e\u0446\u0435\u043d\u0442\u0430 \u043c\u0430\u0437\u043d\u0438\u043d\u0438."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 748
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "The weight against the standard for the height (BMI "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-eqz p1, :cond_c3f

    const-string v4, "22"

    :goto_a02
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "). Like BMI it does not tell muscle from fat."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 750
    invoke-interface {v13, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 752
    :cond_a15
    new-instance v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v4, "page"

    const/4 v5, 0x3

    const-string v7, "\u0412\u044a\u0437\u0440\u0430\u0441\u0442 \u043d\u0430 \u0442\u044f\u043b\u043e\u0442\u043e"

    const-string v8, "Body age"

    invoke-direct {v6, v4, v5, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 753
    move-object/from16 v0, v18

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->physicalAge:D

    iput-wide v4, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 754
    const/4 v4, 0x0

    iput v4, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->decimals:I

    .line 755
    move-object/from16 v0, v18

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->restHr:D

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_c43

    const/4 v4, 0x1

    .line 756
    :goto_a35
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0440\u0435\u0430\u043b\u043d\u0430 "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move/from16 v0, p2

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    if-eqz v4, :cond_c46

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " \u00b7 \u043f\u0443\u043b\u0441 "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v0, v18

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->restHr:D

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_a63
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 757
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "actual "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move/from16 v0, p2

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    if-eqz v4, :cond_c4a

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " \u00b7 HR "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v0, v18

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->restHr:D

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_a9b
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 758
    const/4 v5, -0x1

    iput v5, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 759
    iget-wide v8, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_AGE_BG:[Ljava/lang/String;

    sget-object v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_AGE_EN:[Ljava/lang/String;

    move/from16 v0, p4

    invoke-static {v0, v5, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    move/from16 v0, p2

    invoke-static {v8, v9, v0, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ageNorm(DI[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v5

    .line 760
    sget-object v7, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_AGE:[I

    invoke-static {v6, v5, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 761
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u041a\u044a\u0434\u0435 \u0435 \u0442\u044f\u043b\u043e\u0442\u043e \u0441\u043f\u0440\u044f\u043c\u043e \u0445\u043e\u0440\u0430\u0442\u0430 \u043e\u0442 \u0441\u044a\u0449\u0438\u044f \u043f\u043e\u043b \u0438 \u0432\u044a\u0437\u0440\u0430\u0441\u0442: \u043c\u0443\u0441\u043a\u0443\u043b\u0430\u0442\u0443\u0440\u0430, \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 762
    if-eqz v4, :cond_c4e

    const-string v5, " \u0438 \u043f\u0443\u043b\u0441 \u0432 \u043f\u043e\u043a\u043e\u0439"

    :goto_ace
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "."

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 763
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Where the body stands among people of the same sex and age: muscle, fat"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 764
    if-eqz v4, :cond_c52

    const-string v4, " and resting heart rate"

    :goto_aed
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 765
    invoke-interface {v13, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 766
    const-string v4, "hr"

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    .line 767
    if-lez v4, :cond_b8b

    .line 768
    new-instance v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v5, "hr"

    const/4 v6, 0x3

    const-string v7, "\u041f\u0443\u043b\u0441 \u043d\u0430 \u043a\u0430\u043d\u0442\u0430\u0440\u0430"

    const-string v8, "Heart rate on the scale"

    invoke-direct {v14, v5, v6, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 769
    int-to-double v4, v4

    iput-wide v4, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 770
    if-eqz p4, :cond_c56

    const-string v4, " \u0443\u0434/\u043c\u0438\u043d"

    :goto_b1e
    iput-object v4, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    .line 771
    const/4 v4, 0x0

    iput v4, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->decimals:I

    .line 772
    const/4 v4, -0x1

    iput v4, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 773
    const/4 v4, 0x6

    new-array v5, v4, [D

    fill-array-data v5, :array_d2c

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->LESS:[I

    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/String;

    const/4 v7, 0x0

    const-string v8, "\u043c\u043d\u043e\u0433\u043e \u043d\u0438\u0441\u044a\u043a"

    aput-object v8, v4, v7

    const/4 v7, 0x1

    const-string v8, "\u043d\u0438\u0441\u044a\u043a"

    aput-object v8, v4, v7

    const/4 v7, 0x2

    const-string v8, "\u043d\u043e\u0440\u043c\u0430"

    aput-object v8, v4, v7

    const/4 v7, 0x3

    const-string v8, "\u0432\u0438\u0441\u043e\u043a"

    aput-object v8, v4, v7

    const/4 v7, 0x4

    const-string v8, "\u043c\u043d\u043e\u0433\u043e \u0432\u0438\u0441\u043e\u043a"

    aput-object v8, v4, v7

    const/4 v7, 0x5

    new-array v7, v7, [Ljava/lang/String;

    const/4 v8, 0x0

    const-string v9, "very low"

    aput-object v9, v7, v8

    const/4 v8, 0x1

    const-string v9, "low"

    aput-object v9, v7, v8

    const/4 v8, 0x2

    const-string v9, "normal"

    aput-object v9, v7, v8

    const/4 v8, 0x3

    const-string v9, "high"

    aput-object v9, v7, v8

    const/4 v8, 0x4

    const-string v9, "very high"

    aput-object v9, v7, v8

    .line 774
    move/from16 v0, p4

    invoke-static {v0, v4, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    iget-wide v8, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    iget-object v10, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->unit:Ljava/lang/String;

    const/4 v11, 0x0

    const-string v12, "AHA"

    .line 773
    invoke-static/range {v5 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v4

    const/4 v5, 0x5

    new-array v5, v5, [I

    fill-array-data v5, :array_d48

    invoke-static {v14, v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 777
    const-string v4, "\u041f\u0443\u043b\u0441\u044a\u0442, \u0438\u0437\u043c\u0435\u0440\u0435\u043d \u043f\u0440\u0435\u0437 \u0434\u0440\u044a\u0436\u043a\u0438\u0442\u0435 \u043d\u0430 \u043a\u0430\u043d\u0442\u0430\u0440\u0430, \u043f\u0440\u0430\u0432. \u041f\u0440\u0430\u0432 \u0435 \u0441 5\u201310 \u0443\u0434\u0430\u0440\u0430 \u043f\u043e-\u0432\u0438\u0441\u043e\u043a \u043e\u0442 \u043f\u0443\u043b\u0441\u0430 \u0432 \u043f\u043e\u043a\u043e\u0439 \u043b\u0435\u0433\u043d\u0430\u043b."

    iput-object v4, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 778
    const-string v4, "The heart rate measured through the scale\'s handles, standing. Standing reads 5\u201310 beats above lying at rest."

    iput-object v4, v14, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 779
    invoke-interface {v13, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 781
    :cond_b8b
    invoke-static/range {p0 .. p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->score(Lorg/json/JSONObject;ZII)D

    move-result-wide v8

    .line 782
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_bd4

    .line 783
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    const-string v5, "score"

    const/4 v6, 0x3

    const-string v7, "\u041e\u0446\u0435\u043d\u043a\u0430 \u043d\u0430 \u0442\u044f\u043b\u043e\u0442\u043e"

    const-string v10, "Body score"

    invoke-direct {v4, v5, v6, v7, v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 784
    iput-wide v8, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 785
    const/4 v5, 0x0

    iput v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->decimals:I

    .line 786
    const-string v5, "\u043e\u0442 100"

    iput-object v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subBg:Ljava/lang/String;

    .line 787
    const-string v5, "of 100"

    iput-object v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->subEn:Ljava/lang/String;

    .line 788
    const/4 v5, 0x1

    iput v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->dir:I

    .line 789
    const/4 v5, 0x6

    new-array v5, v5, [D

    fill-array-data v5, :array_d56

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    const-string v10, ""

    const/4 v11, 0x0

    const-string v12, "InBody (\u043f\u0440\u0430\u0432\u0438\u043b\u043e)"

    move-object/from16 v7, v20

    invoke-static/range {v5 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v5

    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->M_MORE:[I

    invoke-static {v4, v5, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->put(Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;[I)V

    .line 791
    const-string v5, "\u041e\u0431\u043e\u0431\u0449\u0435\u043d\u0438\u0435 \u0432 \u0435\u0434\u043d\u0430 \u0446\u0438\u0444\u0440\u0430: 80 \u0442\u043e\u0447\u043a\u0438, \u043c\u0438\u043d\u0443\u0441 \u043f\u043e \u0442\u043e\u0447\u043a\u0430 \u0437\u0430 \u0432\u0441\u0435\u043a\u0438 \u043a\u0438\u043b\u043e\u0433\u0440\u0430\u043c \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u043d\u0430\u0434 \u0437\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u043d\u0438\u0442\u0435 \u0438 \u0437\u0430 \u0432\u0441\u0435\u043a\u0438 \u043a\u0438\u043b\u043e\u0433\u0440\u0430\u043c \u043b\u0438\u043f\u0441\u0432\u0430\u0449\u0430 \u0431\u0435\u0437\u043c\u0430\u0437\u043d\u0435\u043d\u0430 \u043c\u0430\u0441\u0430, \u043f\u043b\u044e\u0441 \u043f\u043e \u0442\u043e\u0447\u043a\u0430 \u0437\u0430 \u0432\u0441\u0435\u043a\u0438 \u043a\u0438\u043b\u043e\u0433\u0440\u0430\u043c \u043d\u0430\u0434 \u043d\u043e\u0440\u043c\u0430\u0442\u0430 (\u0434\u043e 20)."

    iput-object v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatBg:Ljava/lang/String;

    .line 793
    const-string v5, "One number: 80 points, minus one per kg of fat over the healthy amount and per kg of missing lean mass, plus one per kg of lean mass over the norm (up to 20)."

    iput-object v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->whatEn:Ljava/lang/String;

    .line 795
    invoke-interface {v13, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_bd4
    move-object v4, v13

    .line 797
    goto/16 :goto_18

    .line 523
    :cond_bd7
    const-string v4, " kg"

    goto/16 :goto_4f

    .line 540
    :cond_bdb
    const/4 v5, 0x6

    new-array v5, v5, [D

    fill-array-data v5, :array_d72

    goto/16 :goto_dd

    .line 547
    :cond_be3
    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    goto/16 :goto_12d

    .line 572
    :cond_be7
    const/4 v5, 0x6

    new-array v5, v5, [D

    fill-array-data v5, :array_d8e

    goto/16 :goto_230

    .line 590
    :cond_bef
    const-string v5, " kg/m\u00b2"

    goto/16 :goto_2e6

    .line 594
    :cond_bf3
    const/4 v5, 0x6

    new-array v5, v5, [D

    fill-array-data v5, :array_daa

    goto/16 :goto_33b

    .line 597
    :cond_bfb
    const-string v5, "5,5"

    goto/16 :goto_364

    .line 599
    :cond_bff
    const-string v5, "5.5"

    goto/16 :goto_385

    .line 688
    :cond_c03
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0437\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u043d\u043e: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v7, 0x1

    iget-wide v8, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    invoke-static {v7, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_7a0

    .line 689
    :cond_c1f
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "healthy "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v7, 0x0

    iget-wide v8, v6, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    invoke-static {v7, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->kg(ZD)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_7ae

    .line 746
    :cond_c3b
    const-string v4, "21"

    goto/16 :goto_9e3

    .line 748
    :cond_c3f
    const-string v4, "21"

    goto/16 :goto_a02

    .line 755
    :cond_c43
    const/4 v4, 0x0

    goto/16 :goto_a35

    .line 756
    :cond_c46
    const-string v5, ""

    goto/16 :goto_a63

    .line 757
    :cond_c4a
    const-string v5, ""

    goto/16 :goto_a9b

    .line 762
    :cond_c4e
    const-string v5, "; \u043f\u0440\u0438 \u0438\u0437\u043c\u0435\u0440\u0435\u043d \u043f\u0443\u043b\u0441 \u0432 \u043f\u043e\u043a\u043e\u0439 \u0441\u0435 \u0432\u043a\u043b\u044e\u0447\u0432\u0430 \u0438 \u0442\u043e\u0439"

    goto/16 :goto_ace

    .line 764
    :cond_c52
    const-string v4, "; a measured resting heart rate is included too"

    goto/16 :goto_aed

    .line 770
    :cond_c56
    const-string v4, " bpm"

    goto/16 :goto_b1e

    .line 540
    :array_c5a
    .array-data 8
        0x0
        0x4014000000000000L    # 5.0
        0x4021333333333333L    # 8.6
        0x4030b33333333333L    # 16.7
        0x4036000000000000L    # 22.0
        0x4041800000000000L    # 35.0
    .end array-data

    .line 572
    :array_c76
    .array-data 8
        0x4034000000000000L    # 20.0
        0x403c000000000000L    # 28.0
        0x4040a66666666666L    # 33.3
        0x4045c00000000000L    # 43.5
        0x4048000000000000L    # 48.0
        0x404e000000000000L    # 60.0
    .end array-data

    .line 594
    :array_c92
    .array-data 8
        0x4014000000000000L    # 5.0
        0x4018000000000000L    # 6.0
        0x401c000000000000L    # 7.0
        0x402299999999999aL    # 9.3
        0x4024666666666666L    # 10.2
        0x4028000000000000L    # 12.0
    .end array-data

    .line 614
    :array_cae
    .array-data 8
        0x0
        0x3f847ae147ae147bL    # 0.01
        0x4014000000000000L    # 5.0
        0x4024000000000000L    # 10.0
        0x402e000000000000L    # 15.0
        0x4044000000000000L    # 40.0
    .end array-data

    :array_cca
    .array-data 4
        0x4
        0x4
        0x1
        0x2
        0x3
    .end array-data

    .line 646
    :array_cd8
    .array-data 8
        0x4020000000000000L    # 8.0
        0x4028000000000000L    # 12.0
        0x4030000000000000L    # 16.0
        0x4034000000000000L    # 20.0
        0x4036000000000000L    # 22.0
        0x403a000000000000L    # 26.0
    .end array-data

    .line 662
    :array_cf4
    .array-data 8
        0x4040800000000000L    # 33.0
        0x4041800000000000L    # 35.0
        0x4042000000000000L    # 36.0
        0x4043800000000000L    # 39.0
        0x4044000000000000L    # 40.0
        0x4045800000000000L    # 43.0
    .end array-data

    .line 739
    :array_d10
    .array-data 8
        0x404e000000000000L    # 60.0
        0x4054000000000000L    # 80.0
        0x4056800000000000L    # 90.0
        0x405b800000000000L    # 110.0
        0x405e000000000000L    # 120.0
        0x4064000000000000L    # 160.0
    .end array-data

    .line 773
    :array_d2c
    .array-data 8
        0x4041800000000000L    # 35.0
        0x4049000000000000L    # 50.0
        0x404e000000000000L    # 60.0
        0x4056800000000000L    # 90.0
        0x405a400000000000L    # 105.0
        0x4061800000000000L    # 140.0
    .end array-data

    :array_d48
    .array-data 4
        0x1
        0x4
        0x1
        0x2
        0x3
    .end array-data

    .line 789
    :array_d56
    .array-data 8
        0x0
        0x4049000000000000L    # 50.0
        0x4051800000000000L    # 70.0
        0x4054000000000000L    # 80.0
        0x4056800000000000L    # 90.0
        0x4059400000000000L    # 101.0
    .end array-data

    .line 540
    :array_d72
    .array-data 8
        0x0
        0x4028000000000000L    # 12.0
        0x4032800000000000L    # 18.5
        0x403ab33333333333L    # 26.7
        0x4040000000000000L    # 32.0
        0x4046800000000000L    # 45.0
    .end array-data

    .line 572
    :array_d8e
    .array-data 8
        0x402e000000000000L    # 15.0
        0x4035000000000000L    # 21.0
        0x403919999999999aL    # 25.1
        0x40420ccccccccccdL    # 36.1
        0x4044000000000000L    # 40.0
        0x4049000000000000L    # 50.0
    .end array-data

    .line 594
    :array_daa
    .array-data 8
        0x400e666666666666L    # 3.8
        0x4012cccccccccccdL    # 4.7
        0x4016000000000000L    # 5.5
        0x401b99999999999aL    # 6.9
        0x401d99999999999aL    # 7.4
        0x4022000000000000L    # 9.0
    .end array-data
.end method

.method static mifflin(ZDII)D
    .registers 12

    .prologue
    .line 129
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

.method public static obesity(Lorg/json/JSONObject;ZI)D
    .registers 8

    .prologue
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 209
    const-string v2, "w"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    .line 210
    const/16 v4, 0x64

    if-ge p2, v4, :cond_d

    :goto_c
    return-wide v0

    :cond_d
    invoke-static {p2, p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleBody;->stdWeight(IZ)F

    move-result v0

    float-to-double v0, v0

    div-double v0, v2, v0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, v2

    goto :goto_c
.end method

.method static pct0(D)Ljava/lang/String;
    .registers 6

    .prologue
    .line 261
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
    .line 490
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
    .line 502
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->norm:Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    .line 503
    invoke-virtual {p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->sector()I

    move-result v0

    .line 504
    if-gez v0, :cond_c

    const/4 v0, -0x1

    :goto_9
    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->status:I

    .line 505
    return-void

    .line 504
    :cond_c
    aget v0, p2, v0

    goto :goto_9
.end method

.method public static rows(Lorg/json/JSONObject;ZII)Ljava/util/List;
    .registers 27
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
    .line 265
    new-instance v19, Ljava/util/ArrayList;

    invoke-direct/range {v19 .. v19}, Ljava/util/ArrayList;-><init>()V

    .line 266
    if-nez p0, :cond_a

    move-object/from16 v4, v19

    .line 355
    :goto_9
    return-object v4

    .line 269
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

    .line 270
    const-string v4, "w"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    .line 271
    invoke-static/range {p0 .. p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->control(Lorg/json/JSONObject;ZII)Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;

    move-result-object v21

    .line 272
    move-object/from16 v0, v21

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-eqz v4, :cond_87

    const/4 v12, -0x1

    .line 273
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

    .line 274
    const-string v4, "bmi"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    .line 275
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

    .line 276
    :goto_72
    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 275
    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 277
    const-string v4, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_ca

    move-object/from16 v4, v19

    .line 278
    goto :goto_9

    .line 272
    :cond_87
    move-object/from16 v0, v21

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    const-wide v6, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v4, v6

    cmpg-double v4, v8, v4

    if-gez v4, :cond_97

    const/4 v12, 0x0

    goto :goto_41

    :cond_97
    move-object/from16 v0, v21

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

    .line 276
    :cond_a9
    const-wide v4, 0x4032800000000000L    # 18.5

    cmpg-double v4, v14, v4

    if-gez v4, :cond_b5

    const/16 v18, 0x0

    goto :goto_72

    :cond_b5
    const-wide/high16 v4, 0x4039000000000000L    # 25.0

    cmpg-double v4, v14, v4

    if-gez v4, :cond_be

    const/16 v18, 0x1

    goto :goto_72

    :cond_be
    const-wide/high16 v4, 0x403e000000000000L    # 30.0

    cmpg-double v4, v14, v4

    if-gez v4, :cond_c7

    const/16 v18, 0x2

    goto :goto_72

    :cond_c7
    const/16 v18, 0x3

    goto :goto_72

    .line 280
    :cond_ca
    const-string v4, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v14

    const-string v4, "lean"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    .line 281
    move/from16 v0, p1

    move/from16 v1, p2

    move-object/from16 v2, v20

    invoke-static {v14, v15, v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->fatNorm(DZI[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v6

    invoke-virtual {v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->sector()I

    move-result v6

    const/4 v7, 0x5

    new-array v7, v7, [I

    fill-array-data v7, :array_5bc

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->bySector(I[I)I

    move-result v18

    .line 283
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "fat"

    const-string v12, "\u0422\u0435\u043b\u0435\u0441\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    const-string v13, "Body fat"

    const-string v16, " %"

    const/16 v17, 0x1

    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 284
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "fatKg"

    const-string v12, "\u041c\u0430\u0437\u043d\u0438\u043d\u0438"

    const-string v13, "Fat mass"

    const-string v6, "fatKg"

    const-wide/high16 v14, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v6, v14, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    const-string v16, " \u043a\u0433"

    const/16 v17, 0x1

    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 285
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "lean"

    const-string v12, "\u0411\u0435\u0437\u043c\u0430\u0437\u043d\u0435\u043d\u0430 \u043c\u0430\u0441\u0430"

    const-string v13, "Fat-free mass"

    const-string v16, " \u043a\u0433"

    const/16 v17, 0x1

    const/16 v18, -0x1

    move-wide v14, v4

    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 286
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->body(Lorg/json/JSONObject;ZI)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;

    move-result-object v22

    .line 287
    move-object/from16 v0, v22

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->ffmi:D

    move/from16 v0, p1

    move-object/from16 v1, v20

    invoke-static {v4, v5, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->muscleNorm(DZ[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v4

    invoke-virtual {v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->sector()I

    move-result v4

    const/4 v5, 0x5

    new-array v5, v5, [I

    fill-array-data v5, :array_5ca

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->bySector(I[I)I

    move-result v18

    .line 289
    const-string v4, "muscle"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    .line 290
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "muscle"

    const-string v12, "\u041c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043c\u0430\u0441\u0430"

    const-string v13, "Muscle mass"

    const-string v16, " \u043a\u0433"

    const/16 v17, 0x1

    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 291
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "musclePct"

    const-string v12, "\u041c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043c\u0430\u0441\u0430, %"

    const-string v13, "Muscle rate"

    div-double v4, v14, v8

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    mul-double v14, v4, v6

    const-string v16, " %"

    const/16 v17, 0x1

    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 292
    const-string v4, "skel"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    .line 293
    if-eqz p1, :cond_491

    const-wide v4, 0x4040a66666666666L    # 33.3

    move-wide v6, v4

    :goto_1ab
    if-eqz p1, :cond_499

    const-wide v4, 0x4045c00000000000L    # 43.5

    .line 294
    :goto_1b2
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "skel"

    const-string v12, "\u0421\u043a\u0435\u043b\u0435\u0442\u043d\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0438"

    const-string v13, "Skeletal muscle"

    const-string v16, " %"

    const/16 v17, 0x1

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v18

    if-eqz v18, :cond_4a0

    const/16 v18, -0x1

    .line 295
    :goto_1c6
    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 294
    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 296
    const-string v4, "bone"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    move/from16 v0, p1

    invoke-static {v0, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->boneStd(ZD)D

    move-result-wide v4

    .line 297
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "bone"

    const-string v12, "\u041a\u043e\u0441\u0442\u043d\u0430 \u043c\u0430\u0441\u0430"

    const-string v13, "Bone mass"

    const-string v16, " \u043a\u0433"

    const/16 v17, 0x1

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-eqz v6, :cond_4b4

    const/16 v18, -0x1

    .line 298
    :goto_1f2
    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 297
    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 299
    const-string v4, "prot"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    .line 300
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-eqz v6, :cond_4d5

    const/16 v18, -0x1

    .line 301
    :goto_20c
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "protKg"

    const-string v12, "\u0411\u0435\u043b\u0442\u044a\u043a"

    const-string v13, "Protein"

    mul-double v6, v8, v4

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    div-double v14, v6, v14

    const-string v16, " \u043a\u0433"

    const/16 v17, 0x1

    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 302
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "prot"

    const-string v12, "\u0411\u0435\u043b\u0442\u044a\u043a, %"

    const-string v13, "Protein rate"

    const-string v16, " %"

    const/16 v17, 0x1

    move-wide v14, v4

    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 303
    const-string v4, "water"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    .line 304
    move/from16 v0, p1

    move-object/from16 v1, v20

    invoke-static {v4, v5, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->waterNorm(DZ[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v6

    invoke-virtual {v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->sector()I

    move-result v6

    const/4 v7, 0x5

    new-array v7, v7, [I

    fill-array-data v7, :array_5d8

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->bySector(I[I)I

    move-result v18

    .line 306
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "waterKg"

    const-string v12, "\u0412\u043e\u0434\u0430"

    const-string v13, "Body water"

    mul-double v6, v8, v4

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    div-double v14, v6, v14

    const-string v16, " \u043a\u0433"

    const/16 v17, 0x1

    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 307
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "water"

    const-string v12, "\u0412\u043e\u0434\u0430, %"

    const-string v13, "Water rate"

    const-string v16, " %"

    const/16 v17, 0x1

    move-wide v14, v4

    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 308
    invoke-static/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->ecwPct(Lorg/json/JSONObject;)D

    move-result-wide v14

    .line 309
    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_2cc

    .line 310
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "ecw"

    const-string v12, "\u0418\u0437\u0432\u044a\u043d\u043a\u043b\u0435\u0442\u044a\u0447\u043d\u0430 \u0432\u043e\u0434\u0430"

    const-string v13, "Extracellular water"

    const-string v16, " %"

    const/16 v17, 0x1

    .line 311
    const-wide/high16 v4, 0x4042000000000000L    # 36.0

    cmpg-double v4, v14, v4

    if-gez v4, :cond_4ed

    const/16 v18, 0x0

    :goto_2a8
    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 310
    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 312
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "bcm"

    const-string v12, "\u041a\u043b\u0435\u0442\u044a\u0447\u043d\u0430 \u043c\u0430\u0441\u0430"

    const-string v13, "Body cell mass"

    move-object/from16 v0, p0

    invoke-static {v0, v14, v15}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->cellMass(Lorg/json/JSONObject;D)D

    move-result-wide v14

    const-string v16, " \u043a\u0433"

    const/16 v17, 0x1

    const/16 v18, -0x1

    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 314
    :cond_2cc
    const-string v4, "subc"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    .line 315
    if-eqz p1, :cond_4fe

    const-wide v4, 0x4021333333333333L    # 8.6

    move-wide v6, v4

    :goto_2de
    if-eqz p1, :cond_506

    const-wide v4, 0x4030b33333333333L    # 16.7

    .line 316
    :goto_2e5
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "subc"

    const-string v12, "\u041f\u043e\u0434\u043a\u043e\u0436\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    const-string v13, "Subcutaneous fat"

    const-string v16, " %"

    const/16 v17, 0x1

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v18

    if-eqz v18, :cond_50d

    const/16 v18, -0x1

    .line 317
    :goto_2f9
    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 316
    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 318
    const-string v4, "visc"

    const/4 v5, -0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    .line 319
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v11, "visc"

    const-string v12, "\u0412\u0438\u0441\u0446\u0435\u0440\u0430\u043b\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    const-string v13, "Visceral fat"

    if-gez v4, :cond_521

    const-wide/high16 v14, 0x7ff8000000000000L    # Double.NaN

    :goto_316
    const-string v16, ""

    const/16 v17, 0x0

    .line 320
    if-gez v4, :cond_524

    const/16 v18, -0x1

    :goto_31e
    invoke-direct/range {v10 .. v18}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 319
    move-object/from16 v0, v19

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 321
    const-string v4, "bmr"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    .line 322
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "bmr"

    const-string v6, "\u0411\u0430\u0437\u043e\u0432 \u043c\u0435\u0442\u0430\u0431\u043e\u043b\u0438\u0437\u044a\u043c"

    const-string v7, "BMR"

    const-string v10, " kcal"

    const/4 v11, 0x0

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v12

    if-eqz v12, :cond_538

    const/4 v12, -0x1

    :goto_342
    move-wide v8, v14

    .line 323
    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 322
    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 324
    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_36b

    .line 325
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

    .line 327
    :cond_36b
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->obesity(Lorg/json/JSONObject;ZI)D

    move-result-wide v8

    .line 328
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "obes"

    const-string v6, "\u0421\u0442\u0435\u043f\u0435\u043d \u043d\u0430 \u0437\u0430\u0442\u043b\u044a\u0441\u0442\u044f\u0432\u0430\u043d\u0435"

    const-string v7, "Obesity degree"

    const-string v10, " %"

    const/4 v11, 0x0

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v12

    if-eqz v12, :cond_54c

    const/4 v12, -0x1

    .line 329
    :goto_387
    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 328
    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 330
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->balance(Lorg/json/JSONObject;ZI)[D

    move-result-object v4

    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->worst([D)D

    move-result-wide v8

    .line 331
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_3bd

    .line 332
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "bal"

    const-string v6, "\u041c\u0443\u0441\u043a\u0443\u043b\u0435\u043d \u0431\u0430\u043b\u0430\u043d\u0441"

    const-string v7, "Muscle balance"

    const-string v10, " %"

    const/4 v11, 0x0

    .line 333
    const-wide/high16 v12, 0x4014000000000000L    # 5.0

    cmpg-double v12, v8, v12

    if-gez v12, :cond_576

    const/4 v12, 0x4

    :goto_3b5
    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 332
    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 335
    :cond_3bd
    invoke-static/range {p0 .. p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->score(Lorg/json/JSONObject;ZII)D

    move-result-wide v8

    .line 336
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "score"

    const-string v6, "\u041e\u0446\u0435\u043d\u043a\u0430 \u043d\u0430 \u0442\u044f\u043b\u043e\u0442\u043e"

    const-string v7, "Body score"

    const-string v10, ""

    const/4 v11, 0x0

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v12

    if-eqz v12, :cond_582

    const/4 v12, -0x1

    .line 337
    :goto_3d3
    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 336
    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 338
    move-object/from16 v0, v22

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->physicalAge:D

    .line 339
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "page"

    const-string v6, "\u0412\u044a\u0437\u0440\u0430\u0441\u0442 \u043d\u0430 \u0442\u044f\u043b\u043e\u0442\u043e"

    const-string v7, "Body age"

    const-string v10, ""

    const/4 v11, 0x0

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v12

    if-eqz v12, :cond_59a

    const/4 v12, -0x1

    .line 340
    :goto_3f1
    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 339
    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 341
    move-object/from16 v0, v22

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_427

    .line 342
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "almi"

    const-string v6, "\u0418\u043d\u0434\u0435\u043a\u0441 \u043d\u0430 \u043a\u0440\u0430\u0439\u043d\u0438\u0446\u0438\u0442\u0435"

    const-string v7, "Limb muscle index"

    move-object/from16 v0, v22

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    const-string v10, " \u043a\u0433/\u043c\u00b2"

    const/4 v11, 0x1

    .line 343
    move-object/from16 v0, v22

    iget-wide v14, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    if-eqz p1, :cond_5b1

    const-wide/high16 v12, 0x401c000000000000L    # 7.0

    :goto_41a
    cmpg-double v12, v14, v12

    if-gez v12, :cond_5b5

    const/4 v12, 0x0

    :goto_41f
    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 342
    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 345
    :cond_427
    const-string v4, "hr"

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-lez v4, :cond_453

    .line 346
    const-string v4, "hr"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v12

    .line 347
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "hr"

    const-string v6, "\u041f\u0443\u043b\u0441 \u043d\u0430 \u043a\u0430\u043d\u0442\u0430\u0440\u0430"

    const-string v7, "Heart rate"

    int-to-double v8, v12

    const-string v10, " \u0443\u0434/\u043c\u0438\u043d"

    const/4 v11, 0x0

    .line 348
    const/16 v13, 0x64

    if-le v12, v13, :cond_5b8

    const/4 v12, 0x2

    :goto_44b
    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 347
    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 350
    :cond_453
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "target"

    const-string v6, "\u0417\u0434\u0440\u0430\u0432\u043e\u0441\u043b\u043e\u0432\u043d\u043e \u0442\u0435\u0433\u043b\u043e"

    const-string v7, "Healthy weight"

    move-object/from16 v0, v21

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    const-string v10, " \u043a\u0433"

    const/4 v11, 0x1

    const/4 v12, -0x1

    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 351
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;

    const-string v5, "type"

    const-string v6, "\u0422\u0438\u043f \u0442\u044f\u043b\u043e"

    const-string v7, "Body type"

    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    const-string v10, ""

    const/4 v11, 0x0

    const/4 v12, -0x1

    invoke-direct/range {v4 .. v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;II)V

    .line 352
    invoke-static/range {v22 .. v22}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->typeBg(Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;->textBg:Ljava/lang/String;

    .line 353
    invoke-static/range {v22 .. v22}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->typeEn(Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Row;->textEn:Ljava/lang/String;

    .line 354
    move-object/from16 v0, v19

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v4, v19

    .line 355
    goto/16 :goto_9

    .line 293
    :cond_491
    const-wide v4, 0x403919999999999aL    # 25.1

    move-wide v6, v4

    goto/16 :goto_1ab

    :cond_499
    const-wide v4, 0x40420ccccccccccdL    # 36.1

    goto/16 :goto_1b2

    .line 295
    :cond_4a0
    cmpg-double v6, v14, v6

    if-gez v6, :cond_4a8

    const/16 v18, 0x0

    goto/16 :goto_1c6

    :cond_4a8
    cmpg-double v4, v14, v4

    if-gtz v4, :cond_4b0

    const/16 v18, 0x1

    goto/16 :goto_1c6

    :cond_4b0
    const/16 v18, 0x4

    goto/16 :goto_1c6

    .line 298
    :cond_4b4
    const-wide v6, 0x3fc999999999999aL    # 0.2

    sub-double v6, v4, v6

    cmpg-double v6, v14, v6

    if-gez v6, :cond_4c3

    const/16 v18, 0x0

    goto/16 :goto_1f2

    :cond_4c3
    const-wide v6, 0x3fc999999999999aL    # 0.2

    add-double/2addr v4, v6

    cmpl-double v4, v14, v4

    if-lez v4, :cond_4d1

    const/16 v18, 0x4

    goto/16 :goto_1f2

    :cond_4d1
    const/16 v18, 0x1

    goto/16 :goto_1f2

    .line 300
    :cond_4d5
    const-wide/high16 v6, 0x4030000000000000L    # 16.0

    cmpg-double v6, v4, v6

    if-gez v6, :cond_4df

    const/16 v18, 0x0

    goto/16 :goto_20c

    :cond_4df
    const-wide/high16 v6, 0x4034000000000000L    # 20.0

    cmpg-double v6, v4, v6

    if-gtz v6, :cond_4e9

    const/16 v18, 0x1

    goto/16 :goto_20c

    :cond_4e9
    const/16 v18, 0x4

    goto/16 :goto_20c

    .line 311
    :cond_4ed
    const-wide v4, 0x4043800000000000L    # 39.0

    cmpg-double v4, v14, v4

    if-gtz v4, :cond_4fa

    const/16 v18, 0x1

    goto/16 :goto_2a8

    :cond_4fa
    const/16 v18, 0x2

    goto/16 :goto_2a8

    .line 315
    :cond_4fe
    const-wide v4, 0x4032800000000000L    # 18.5

    move-wide v6, v4

    goto/16 :goto_2de

    :cond_506
    const-wide v4, 0x403ab33333333333L    # 26.7

    goto/16 :goto_2e5

    .line 317
    :cond_50d
    cmpg-double v6, v14, v6

    if-gez v6, :cond_515

    const/16 v18, 0x0

    goto/16 :goto_2f9

    :cond_515
    cmpg-double v4, v14, v4

    if-gtz v4, :cond_51d

    const/16 v18, 0x1

    goto/16 :goto_2f9

    :cond_51d
    const/16 v18, 0x2

    goto/16 :goto_2f9

    .line 319
    :cond_521
    int-to-double v14, v4

    goto/16 :goto_316

    .line 320
    :cond_524
    const/16 v5, 0xa

    if-ge v4, v5, :cond_52c

    const/16 v18, 0x1

    goto/16 :goto_31e

    :cond_52c
    const/16 v5, 0xf

    if-ge v4, v5, :cond_534

    const/16 v18, 0x2

    goto/16 :goto_31e

    :cond_534
    const/16 v18, 0x3

    goto/16 :goto_31e

    .line 323
    :cond_538
    move/from16 v0, p1

    move/from16 v1, p3

    move/from16 v2, p2

    invoke-static {v0, v8, v9, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->mifflin(ZDII)D

    move-result-wide v8

    cmpl-double v8, v14, v8

    if-ltz v8, :cond_549

    const/4 v12, 0x4

    goto/16 :goto_342

    :cond_549
    const/4 v12, 0x1

    goto/16 :goto_342

    .line 329
    :cond_54c
    const-wide v12, 0x4056800000000000L    # 90.0

    cmpg-double v12, v8, v12

    if-gez v12, :cond_558

    const/4 v12, 0x0

    goto/16 :goto_387

    :cond_558
    const-wide v12, 0x405b800000000000L    # 110.0

    cmpg-double v12, v8, v12

    if-lez v12, :cond_567

    invoke-static/range {p0 .. p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->fatOk(Lorg/json/JSONObject;ZI)Z

    move-result v12

    if-eqz v12, :cond_56a

    :cond_567
    const/4 v12, 0x1

    goto/16 :goto_387

    :cond_56a
    const-wide/high16 v12, 0x405e000000000000L    # 120.0

    cmpg-double v12, v8, v12

    if-gtz v12, :cond_573

    const/4 v12, 0x2

    goto/16 :goto_387

    :cond_573
    const/4 v12, 0x3

    goto/16 :goto_387

    .line 333
    :cond_576
    const-wide/high16 v12, 0x4024000000000000L    # 10.0

    cmpg-double v12, v8, v12

    if-gez v12, :cond_57f

    const/4 v12, 0x1

    goto/16 :goto_3b5

    :cond_57f
    const/4 v12, 0x2

    goto/16 :goto_3b5

    .line 337
    :cond_582
    const-wide v12, 0x4051800000000000L    # 70.0

    cmpg-double v12, v8, v12

    if-gez v12, :cond_58e

    const/4 v12, 0x0

    goto/16 :goto_3d3

    :cond_58e
    const-wide/high16 v12, 0x4054000000000000L    # 80.0

    cmpg-double v12, v8, v12

    if-gez v12, :cond_597

    const/4 v12, 0x1

    goto/16 :goto_3d3

    :cond_597
    const/4 v12, 0x4

    goto/16 :goto_3d3

    .line 340
    :cond_59a
    add-int/lit8 v12, p2, -0x2

    int-to-double v12, v12

    cmpg-double v12, v8, v12

    if-gtz v12, :cond_5a4

    const/4 v12, 0x4

    goto/16 :goto_3f1

    :cond_5a4
    add-int/lit8 v12, p2, 0x2

    int-to-double v12, v12

    cmpg-double v12, v8, v12

    if-gtz v12, :cond_5ae

    const/4 v12, 0x1

    goto/16 :goto_3f1

    :cond_5ae
    const/4 v12, 0x2

    goto/16 :goto_3f1

    .line 343
    :cond_5b1
    const-wide/high16 v12, 0x4016000000000000L    # 5.5

    goto/16 :goto_41a

    :cond_5b5
    const/4 v12, 0x1

    goto/16 :goto_41f

    .line 348
    :cond_5b8
    const/4 v12, 0x1

    goto/16 :goto_44b

    .line 281
    nop

    :array_5bc
    .array-data 4
        0x0
        0x4
        0x1
        0x2
        0x3
    .end array-data

    .line 287
    :array_5ca
    .array-data 4
        0x0
        0x0
        0x1
        0x4
        0x4
    .end array-data

    .line 304
    :array_5d8
    .array-data 4
        0x0
        0x0
        0x1
        0x4
        0x4
    .end array-data
.end method

.method static scaled(Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;DDLjava/lang/String;I)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;
    .registers 16

    .prologue
    const/4 v4, 0x6

    .line 494
    new-array v1, v4, [D

    .line 495
    const/4 v0, 0x0

    :goto_4
    if-ge v0, v4, :cond_10

    .line 496
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->edges:[D

    aget-wide v2, v2, v0

    mul-double/2addr v2, p1

    aput-wide v2, v1, v0

    .line 495
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 498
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

    .line 229
    invoke-static {p0, p1, p2, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->control(Lorg/json/JSONObject;ZII)Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;

    move-result-object v0

    .line 230
    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Control;->target:D

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 231
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 235
    :goto_10
    return-wide v0

    .line 233
    :cond_11
    const-string v1, "lean"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 234
    const-wide/high16 v4, 0x4034000000000000L    # 20.0

    invoke-static {p1, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->leanFloor(ZI)D

    move-result-wide v6

    sub-double/2addr v2, v6

    invoke-static {v10, v11, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    .line 235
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

.method public static typeBg(Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 133
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->type:I

    packed-switch v0, :pswitch_data_26

    .line 141
    const-string v0, "\u2014"

    :goto_7
    return-object v0

    .line 134
    :pswitch_8
    const-string v0, "\u0410\u0442\u043b\u0435\u0442\u0438\u0447\u043d\u043e"

    goto :goto_7

    .line 135
    :pswitch_b
    const-string v0, "\u0411\u0430\u043b\u0430\u043d\u0441\u0438\u0440\u0430\u043d\u043e"

    goto :goto_7

    .line 136
    :pswitch_e
    const-string v0, "\u0421\u0438\u043b\u043d\u043e, \u0441 \u0438\u0437\u043b\u0438\u0448\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    goto :goto_7

    .line 137
    :pswitch_11
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->fatCls:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_19

    const-string v0, "\u0417\u0430\u0442\u043b\u044a\u0441\u0442\u044f\u0432\u0430\u043d\u0435"

    goto :goto_7

    :cond_19
    const-string v0, "\u0418\u0437\u043b\u0438\u0448\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    goto :goto_7

    .line 138
    :pswitch_1c
    const-string v0, "\u041c\u0430\u0437\u043d\u0438\u043d\u0438, \u043c\u0430\u043b\u043a\u043e \u043c\u0443\u0441\u043a\u0443\u043b\u0438"

    goto :goto_7

    .line 139
    :pswitch_1f
    const-string v0, "\u0421\u043b\u0430\u0431\u043e, \u043c\u0430\u043b\u043a\u043e \u043c\u0443\u0441\u043a\u0443\u043b\u0438"

    goto :goto_7

    .line 140
    :pswitch_22
    const-string v0, "\u041c\u043d\u043e\u0433\u043e \u043d\u0438\u0441\u043a\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    goto :goto_7

    .line 133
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
    .line 146
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->type:I

    packed-switch v0, :pswitch_data_26

    .line 154
    const-string v0, "\u2014"

    :goto_7
    return-object v0

    .line 147
    :pswitch_8
    const-string v0, "Athletic"

    goto :goto_7

    .line 148
    :pswitch_b
    const-string v0, "Balanced"

    goto :goto_7

    .line 149
    :pswitch_e
    const-string v0, "Strong, excess fat"

    goto :goto_7

    .line 150
    :pswitch_11
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->fatCls:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_19

    const-string v0, "Obese"

    goto :goto_7

    :cond_19
    const-string v0, "Excess fat"

    goto :goto_7

    .line 151
    :pswitch_1c
    const-string v0, "Fat, little muscle"

    goto :goto_7

    .line 152
    :pswitch_1f
    const-string v0, "Slim, little muscle"

    goto :goto_7

    .line 153
    :pswitch_22
    const-string v0, "Very low fat"

    goto :goto_7

    .line 146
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
    .line 802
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

    .line 803
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->key:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 804
    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    .line 807
    :goto_1f
    return-wide v0

    :cond_20
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    goto :goto_1f
.end method

.method static worst([D)D
    .registers 9

    .prologue
    .line 251
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 252
    array-length v3, p0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v3, :cond_23

    aget-wide v4, p0, v2

    .line 253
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

    .line 254
    :cond_1c
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    .line 252
    :cond_20
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 257
    :cond_23
    return-wide v0
.end method

.method public static zoneBg(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 415
    packed-switch p0, :pswitch_data_12

    .line 420
    const-string v0, "\u0414\u0435\u0441\u0435\u043d \u043a\u0440\u0430\u043a"

    :goto_5
    return-object v0

    .line 416
    :pswitch_6
    const-string v0, "\u0422\u043e\u0440\u0441"

    goto :goto_5

    .line 417
    :pswitch_9
    const-string v0, "\u041b\u044f\u0432\u0430 \u0440\u044a\u043a\u0430"

    goto :goto_5

    .line 418
    :pswitch_c
    const-string v0, "\u0414\u044f\u0441\u043d\u0430 \u0440\u044a\u043a\u0430"

    goto :goto_5

    .line 419
    :pswitch_f
    const-string v0, "\u041b\u044f\u0432 \u043a\u0440\u0430\u043a"

    goto :goto_5

    .line 415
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
    .line 425
    packed-switch p0, :pswitch_data_12

    .line 430
    const-string v0, "Right leg"

    :goto_5
    return-object v0

    .line 426
    :pswitch_6
    const-string v0, "Trunk"

    goto :goto_5

    .line 427
    :pswitch_9
    const-string v0, "Left arm"

    goto :goto_5

    .line 428
    :pswitch_c
    const-string v0, "Right arm"

    goto :goto_5

    .line 429
    :pswitch_f
    const-string v0, "Left leg"

    goto :goto_5

    .line 425
    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_6
        :pswitch_9
        :pswitch_c
        :pswitch_f
    .end packed-switch
.end method

.method public static zoneFatNorm(DZ)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;
    .registers 13

    .prologue
    const/4 v9, 0x4

    const/4 v8, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v7, 0x0

    .line 812
    const/4 v0, 0x6

    new-array v1, v0, [D

    fill-array-data v1, :array_4a

    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->LESS:[I

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v3, "\u043c\u043d\u043e\u0433\u043e \u043d\u0438\u0441\u043a\u043e"

    aput-object v3, v0, v7

    const-string v3, "\u043d\u0438\u0441\u043a\u043e"

    aput-object v3, v0, v5

    const-string v3, "\u043d\u043e\u0440\u043c\u0430"

    aput-object v3, v0, v6

    const-string v3, "\u0432\u0438\u0441\u043e\u043a\u043e"

    aput-object v3, v0, v8

    const-string v3, "\u043c\u043d\u043e\u0433\u043e \u0432\u0438\u0441\u043e\u043a\u043e"

    aput-object v3, v0, v9

    const/4 v3, 0x5

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "very low"

    aput-object v4, v3, v7

    const-string v4, "low"

    aput-object v4, v3, v5

    const-string v4, "standard"

    aput-object v4, v3, v6

    const-string v4, "high"

    aput-object v4, v3, v8

    const-string v4, "very high"

    aput-object v4, v3, v9

    .line 813
    invoke-static {p2, v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    const-string v6, " %"

    const-string v8, "WLA25 / Fitdays"

    move-wide v4, p0

    .line 812
    invoke-static/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    return-object v0

    nop

    :array_4a
    .array-data 8
        0x4034000000000000L    # 20.0
        0x4049000000000000L    # 50.0
        0x4054000000000000L    # 80.0
        0x4064000000000000L    # 160.0
        0x406b800000000000L    # 220.0
        0x4072c00000000000L    # 300.0
    .end array-data
.end method

.method public static zoneMuscleNorm(DZZ)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;
    .registers 14

    .prologue
    const/4 v0, 0x6

    .line 819
    if-eqz p2, :cond_1d

    new-array v1, v0, [D

    fill-array-data v1, :array_24

    .line 820
    :goto_8
    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_MORE_BG:[Ljava/lang/String;

    sget-object v3, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->N_MORE_EN:[Ljava/lang/String;

    invoke-static {p3, v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->pick(Z[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    const-string v6, " %"

    const/4 v7, 0x0

    const-string v8, "WLA25 / Fitdays"

    move-wide v4, p0

    invoke-static/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    return-object v0

    .line 819
    :cond_1d
    new-array v1, v0, [D

    fill-array-data v1, :array_40

    goto :goto_8

    nop

    :array_24
    .array-data 8
        0x4049000000000000L    # 50.0
        0x4051800000000000L    # 70.0
        0x4054000000000000L    # 80.0
        0x405cc00000000000L    # 115.0
        0x4060400000000000L    # 130.0
        0x4064000000000000L    # 160.0
    .end array-data

    :array_40
    .array-data 8
        0x404e000000000000L    # 60.0
        0x4054000000000000L    # 80.0
        0x4056800000000000L    # 90.0
        0x405b800000000000L    # 110.0
        0x405e000000000000L    # 120.0
        0x4062c00000000000L    # 150.0
    .end array-data
.end method

.method public static zones(Lorg/json/JSONObject;ZI)[Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;
    .registers 23

    .prologue
    .line 375
    const/4 v2, 0x5

    new-array v10, v2, [Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;

    .line 376
    const/4 v2, 0x0

    move v6, v2

    :goto_5
    const/4 v2, 0x5

    if-ge v6, v2, :cond_3b

    .line 377
    new-instance v2, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;-><init>()V

    aput-object v2, v10, v6

    .line 378
    const/4 v2, 0x1

    if-eq v6, v2, :cond_15

    const/4 v2, 0x2

    if-ne v6, v2, :cond_2d

    :cond_15
    const/4 v2, 0x1

    .line 379
    :goto_16
    aget-object v3, v10, v6

    if-eqz v2, :cond_2f

    const-wide/high16 v4, 0x4054000000000000L    # 80.0

    :goto_1c
    iput-wide v4, v3, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musLo:D

    .line 380
    aget-object v4, v10, v6

    if-eqz v2, :cond_35

    const-wide v2, 0x405cc00000000000L    # 115.0

    :goto_27
    iput-wide v2, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musHi:D

    .line 376
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    goto :goto_5

    .line 378
    :cond_2d
    const/4 v2, 0x0

    goto :goto_16

    .line 379
    :cond_2f
    const-wide v4, 0x4056800000000000L    # 90.0

    goto :goto_1c

    .line 380
    :cond_35
    const-wide v2, 0x405b800000000000L    # 110.0

    goto :goto_27

    .line 382
    :cond_3b
    if-eqz p0, :cond_5d

    const-string v2, "segFat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    move-object v13, v2

    .line 383
    :goto_46
    if-eqz p0, :cond_60

    const-string v2, "segMus"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    move-object v12, v2

    .line 384
    :goto_51
    if-eqz v13, :cond_5b

    if-eqz v12, :cond_5b

    const/16 v2, 0x64

    move/from16 v0, p2

    if-ge v0, v2, :cond_63

    :cond_5b
    move-object v2, v10

    .line 411
    :goto_5c
    return-object v2

    .line 382
    :cond_5d
    const/4 v2, 0x0

    move-object v13, v2

    goto :goto_46

    .line 383
    :cond_60
    const/4 v2, 0x0

    move-object v12, v2

    goto :goto_51

    .line 387
    :cond_63
    move/from16 v0, p2

    int-to-double v4, v0

    .line 388
    if-eqz p1, :cond_13e

    const v2, 0x3e19999a    # 0.15f

    :goto_6b
    move/from16 v0, p2

    move/from16 v1, p1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleBody;->stdWeight(IZ)F

    move-result v3

    mul-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleBody;->ceil1(D)D

    move-result-wide v2

    .line 389
    const-wide v6, 0x3fb9db22d0e56042L    # 0.101

    mul-double/2addr v6, v2

    const-wide v8, -0x408f9db22d0e5604L    # -0.004

    mul-double/2addr v8, v4

    add-double/2addr v6, v8

    const-wide v8, 0x3fd52f1a9fbe76c9L    # 0.331

    add-double/2addr v6, v8

    .line 390
    const-wide v8, 0x3fcb851eb851eb85L    # 0.215

    mul-double/2addr v8, v2

    const-wide v14, -0x408b851eb851eb85L    # -0.005

    mul-double/2addr v14, v4

    add-double/2addr v8, v14

    const-wide v14, 0x3fd90624dd2f1aa0L    # 0.391

    add-double/2addr v8, v14

    .line 391
    const-wide v14, 0x3f789374bc6a7efaL    # 0.006

    mul-double/2addr v4, v14

    const-wide v14, 0x3fd8e5604189374cL    # 0.389

    mul-double/2addr v2, v14

    add-double/2addr v2, v4

    const-wide v4, 0x3fe5db22d0e56042L    # 0.683

    sub-double v4, v2, v4

    .line 392
    invoke-static/range {p0 .. p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ofNormal(Lorg/json/JSONObject;ZI)[[D

    move-result-object v14

    .line 393
    const/4 v2, 0x0

    move v11, v2

    :goto_b9
    const/4 v2, 0x5

    if-ge v11, v2, :cond_172

    .line 394
    const/4 v2, 0x1

    if-eq v11, v2, :cond_c2

    const/4 v2, 0x2

    if-ne v11, v2, :cond_143

    :cond_c2
    const/4 v2, 0x1

    .line 395
    :goto_c3
    if-nez v11, :cond_146

    move-wide v2, v4

    .line 396
    :goto_c6
    invoke-virtual {v13, v11}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v15

    if-nez v15, :cond_ff

    .line 397
    aget-object v15, v10, v11

    invoke-virtual {v13, v11}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v16

    move-wide/from16 v0, v16

    iput-wide v0, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatKg:D

    .line 398
    const-wide/16 v16, 0x0

    cmpl-double v15, v2, v16

    if-lez v15, :cond_ff

    .line 399
    aget-object v15, v10, v11

    aget-object v16, v10, v11

    move-object/from16 v0, v16

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatKg:D

    move-wide/from16 v16, v0

    div-double v2, v16, v2

    const-wide/high16 v16, 0x4059000000000000L    # 100.0

    mul-double v2, v2, v16

    iput-wide v2, v15, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatPct:D

    .line 400
    aget-object v3, v10, v11

    aget-object v2, v10, v11

    iget-wide v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatPct:D

    move-wide/from16 v16, v0

    const-wide/high16 v18, 0x4054000000000000L    # 80.0

    cmpg-double v2, v16, v18

    if-gez v2, :cond_14e

    const/4 v2, 0x0

    :goto_fd
    iput v2, v3, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatStatus:I

    .line 403
    :cond_ff
    invoke-virtual {v12, v11}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v2

    if-nez v2, :cond_139

    .line 404
    aget-object v2, v10, v11

    invoke-virtual {v12, v11}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v16

    move-wide/from16 v0, v16

    iput-wide v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musKg:D

    .line 405
    aget-object v2, v10, v11

    const/4 v3, 0x0

    aget-object v3, v14, v3

    aget-wide v16, v3, v11

    move-wide/from16 v0, v16

    iput-wide v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musPct:D

    .line 406
    aget-object v2, v10, v11

    iget-wide v2, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musPct:D

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_139

    .line 407
    aget-object v3, v10, v11

    aget-object v2, v10, v11

    iget-wide v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musPct:D

    move-wide/from16 v16, v0

    aget-object v2, v10, v11

    iget-wide v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musLo:D

    move-wide/from16 v18, v0

    cmpg-double v2, v16, v18

    if-gez v2, :cond_15e

    const/4 v2, 0x0

    :goto_137
    iput v2, v3, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musStatus:I

    .line 393
    :cond_139
    add-int/lit8 v2, v11, 0x1

    move v11, v2

    goto/16 :goto_b9

    .line 388
    :cond_13e
    const v2, 0x3e6b851f    # 0.23f

    goto/16 :goto_6b

    .line 394
    :cond_143
    const/4 v2, 0x0

    goto/16 :goto_c3

    .line 395
    :cond_146
    if-eqz v2, :cond_14b

    move-wide v2, v6

    goto/16 :goto_c6

    :cond_14b
    move-wide v2, v8

    goto/16 :goto_c6

    .line 400
    :cond_14e
    aget-object v2, v10, v11

    iget-wide v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatPct:D

    move-wide/from16 v16, v0

    const-wide/high16 v18, 0x4064000000000000L    # 160.0

    cmpg-double v2, v16, v18

    if-gtz v2, :cond_15c

    const/4 v2, 0x1

    goto :goto_fd

    :cond_15c
    const/4 v2, 0x2

    goto :goto_fd

    .line 407
    :cond_15e
    aget-object v2, v10, v11

    iget-wide v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musPct:D

    move-wide/from16 v16, v0

    aget-object v2, v10, v11

    iget-wide v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->musHi:D

    move-wide/from16 v18, v0

    cmpg-double v2, v16, v18

    if-gtz v2, :cond_170

    const/4 v2, 0x1

    goto :goto_137

    :cond_170
    const/4 v2, 0x4

    goto :goto_137

    :cond_172
    move-object v2, v10

    .line 411
    goto/16 :goto_5c
.end method
