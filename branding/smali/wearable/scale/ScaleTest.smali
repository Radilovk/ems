.class public final Lcom/isaigu/gymapp/wearable/scale/ScaleTest;
.super Ljava/lang/Object;
.source "ScaleTest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Post;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Act;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Note;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Ems;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Water;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Kg;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Flag;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Set;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Host;
    }
.end annotation


# static fields
.field static final K_ON:Ljava/lang/String; = "on"

.field static final K_REC:Ljava/lang/String; = "rec"

.field static final K_TAGS:Ljava/lang/String; = "tags"

.field static final MAX_RECORDS:I = 0x190

.field static final POSE:[Ljava/lang/String;

.field static final PREFS:Ljava/lang/String; = "xems_scale_test"

.field static final TOILET:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 239
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0440\u044a\u0446\u0435 \u0434\u043e\u043b\u0443"

    const-string v2, "arms down"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    const-string v1, "\u0440\u044a\u0446\u0435 \u0432\u0434\u0438\u0433\u043d\u0430\u0442\u0438"

    const-string v2, "arms raised"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->POSE:[Ljava/lang/String;

    .line 240
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u043f\u0440\u0435\u0434\u0438 \u0442\u043e\u0430\u043b\u0435\u0442\u043d\u0430"

    const-string v2, "before toilet"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    const-string v1, "\u0441\u043b\u0435\u0434 \u00b7 \u0443\u0440\u0438\u043d\u0430"

    const-string v2, "after \u00b7 urine"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    const-string v1, "\u0441\u043b\u0435\u0434 \u00b7 \u0438\u0437\u0445\u043e\u0436\u0434\u0430\u043d\u0435"

    const-string v2, "after \u00b7 stool"

    .line 241
    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v5

    const/4 v1, 0x3

    const-string v2, "\u0441\u043b\u0435\u0434 \u00b7 \u0434\u0432\u0435\u0442\u0435"

    const-string v3, "after \u00b7 both"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->TOILET:[Ljava/lang/String;

    .line 240
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    return-void
.end method

.method static add(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 233
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_b

    .line 234
    const-string v0, " \u00b7 "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    :cond_b
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 237
    return-void
.end method

.method static arr([D)Lorg/json/JSONArray;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .prologue
    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    .line 93
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 94
    array-length v3, p0

    const/4 v0, 0x0

    move v1, v0

    :goto_a
    if-ge v1, v3, :cond_29

    aget-wide v4, p0, v1

    .line 95
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_1d

    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :goto_16
    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 94
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_a

    .line 95
    :cond_1d
    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-double v4, v4

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_16

    .line 97
    :cond_29
    return-object v2
.end method

.method public static clear(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 89
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "rec"

    const-string v2, "[]"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 90
    return-void
.end method

.method public static count(Landroid/content/Context;)I
    .registers 2

    .prologue
    .line 85
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->records(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    return v0
.end method

.method public static label(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 7

    .prologue
    const/4 v3, -0x1

    .line 190
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 191
    const-string v0, "pose"

    invoke-virtual {p0, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 192
    if-ltz v0, :cond_19

    .line 193
    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->POSE:[Ljava/lang/String;

    aget-object v0, v2, v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->pick(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 195
    :cond_19
    const-string v0, "toilet"

    invoke-virtual {p0, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 196
    if-ltz v0, :cond_2c

    .line 197
    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->TOILET:[Ljava/lang/String;

    aget-object v0, v2, v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->pick(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 199
    :cond_2c
    const-string v0, "clothes"

    invoke-virtual {p0, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 200
    if-nez v0, :cond_151

    .line 201
    const-string v0, "\u0431\u0435\u0437 \u0434\u0440\u0435\u0445\u0438"

    const-string v2, "no clothes"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 206
    :cond_3f
    :goto_3f
    const-string v0, "preWater"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_52

    .line 207
    const-string v0, "\u043f\u0440\u0435\u0434\u0438 \u0432\u043e\u0434\u0430"

    const-string v2, "before water"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 209
    :cond_52
    const-string v0, "drinkMl"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_be

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0432\u043e\u0434\u0430 "

    const-string v3, "water "

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "drinkMl"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u043c\u043b"

    const-string v3, " ml"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v0, "drinkMin"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a2

    .line 211
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "drinkMin"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u043c\u0438\u043d"

    const-string v4, " min"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_b3
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 210
    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 213
    :cond_be
    const-string v0, "thirsty"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d1

    .line 214
    const-string v0, "\u0436\u0430\u0434\u0435\u043d"

    const-string v2, "thirsty"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 216
    :cond_d1
    const-string v0, "emsMin"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10b

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0441\u043b\u0435\u0434 EMS "

    const-string v3, "after EMS "

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "emsMin"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u043c\u0438\u043d"

    const-string v3, " min"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 219
    :cond_10b
    const-string v0, "coldHands"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11e

    .line 220
    const-string v0, "\u0441\u0442\u0443\u0434\u0435\u043d\u0438 \u0440\u044a\u0446\u0435"

    const-string v2, "cold hands"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 222
    :cond_11e
    const-string v0, "coldFeet"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_131

    .line 223
    const-string v0, "\u0441\u0442\u0443\u0434\u0435\u043d\u0438 \u043a\u0440\u0430\u043a\u0430"

    const-string v2, "cold feet"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 225
    :cond_131
    const-string v0, "note"

    const-string v2, ""

    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 226
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_142

    .line 227
    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 229
    :cond_142
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_1a6

    const-string v0, "\u0431\u0435\u0437 \u043e\u0442\u043c\u0435\u0442\u043a\u0438"

    const-string v1, "nothing marked"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_150
    return-object v0

    .line 202
    :cond_151
    const/4 v2, 0x1

    if-ne v0, v2, :cond_3f

    .line 203
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0441 \u0434\u0440\u0435\u0445\u0438"

    const-string v3, "clothes"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v0, "clothesKg"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "clothesKg"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u043a\u0433"

    const-string v4, " kg"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 204
    :goto_192
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 203
    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    goto/16 :goto_3f

    .line 204
    :cond_19f
    const-string v0, ""

    goto :goto_192

    .line 211
    :cond_1a2
    const-string v0, ""

    goto/16 :goto_b3

    .line 229
    :cond_1a6
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_150
.end method

.method public static on(Landroid/content/Context;)Z
    .registers 4

    .prologue
    .line 56
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "on"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 4

    .prologue
    .line 52
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "xems_scale_test"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static record(Landroid/content/Context;JJZIILcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;I)I
    .registers 26

    .prologue
    .line 122
    :try_start_0
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->records(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v6

    .line 123
    const/4 v5, 0x0

    .line 124
    const/4 v7, -0x1

    .line 125
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    :goto_c
    if-ltz v4, :cond_210

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x3

    if-lt v4, v8, :cond_210

    .line 126
    invoke-virtual {v6, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "s"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    cmp-long v8, v8, p1

    if-nez v8, :cond_17c

    .line 127
    invoke-virtual {v6, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 132
    :goto_28
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 133
    if-nez v5, :cond_20d

    .line 134
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 135
    const-string v7, "s"

    move-wide/from16 v0, p1

    invoke-virtual {v5, v7, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 136
    const-string v7, "u"

    move-wide/from16 v0, p3

    invoke-virtual {v5, v7, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 137
    const-string v10, "sex"

    if-eqz p5, :cond_180

    const-string v7, "m"

    :goto_47
    invoke-virtual {v5, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 138
    const-string v7, "age"

    move/from16 v0, p6

    invoke-virtual {v5, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 139
    const-string v7, "h"

    move/from16 v0, p7

    invoke-virtual {v5, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 140
    const-string v7, "tags"

    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tags(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v10

    invoke-static {v10, v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->snapshot(Lorg/json/JSONObject;J)Lorg/json/JSONObject;

    move-result-object v10

    invoke-virtual {v5, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 141
    const-string v7, "sw"

    new-instance v10, Lorg/json/JSONArray;

    invoke-direct {v10}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v5, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object v7, v5

    .line 143
    :goto_70
    if-eqz p9, :cond_184

    .line 144
    :goto_72
    const-string v5, "t"

    invoke-virtual {v7, v5, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 145
    const-string v8, "dev"

    move-object/from16 v0, p9

    iget v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->lefu:I

    if-lez v5, :cond_188

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "lefu"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v0, p9

    iget v9, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->lefu:I

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_96
    invoke-virtual {v7, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 146
    const-string v5, "kg"

    move-object/from16 v0, p9

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->weightKg:D

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    mul-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    long-to-double v8, v8

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    div-double/2addr v8, v10

    invoke-virtual {v7, v5, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 147
    const-string v5, "n"

    move/from16 v0, p10

    invoke-virtual {v7, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 148
    move-object/from16 v0, p9

    iget v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->bpm:I

    if-lez v5, :cond_c3

    .line 149
    const-string v5, "bpm"

    move-object/from16 v0, p9

    iget v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->bpm:I

    invoke-virtual {v7, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 151
    :cond_c3
    move-object/from16 v0, p9

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->scaleFatPct:D

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_d6

    .line 152
    const-string v5, "scaleFat"

    move-object/from16 v0, p9

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->scaleFatPct:D

    invoke-virtual {v7, v5, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 154
    :cond_d6
    const-string v5, "z20"

    move-object/from16 v0, p9

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->z20:[D

    invoke-static {v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->arr([D)Lorg/json/JSONArray;

    move-result-object v8

    invoke-virtual {v7, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 155
    const-string v5, "z100"

    move-object/from16 v0, p9

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->z100:[D

    invoke-static {v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->arr([D)Lorg/json/JSONArray;

    move-result-object v8

    invoke-virtual {v7, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 156
    move-object/from16 v0, p9

    move/from16 v1, p5

    move/from16 v2, p6

    move/from16 v3, p7

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleModel;->fatPct(Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;ZII)D

    move-result-wide v8

    .line 157
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_112

    .line 158
    const-string v5, "fatRaw"

    const-wide/high16 v10, 0x4024000000000000L    # 10.0

    mul-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    long-to-double v8, v8

    const-wide/high16 v10, 0x4024000000000000L    # 10.0

    div-double/2addr v8, v10

    invoke-virtual {v7, v5, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 160
    :cond_112
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 161
    const-string v8, "kg"

    move-object/from16 v0, p8

    iget-wide v10, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->weightKg:D

    const-wide/high16 v12, 0x4059000000000000L    # 100.0

    mul-double/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Math;->round(D)J

    move-result-wide v10

    long-to-double v10, v10

    const-wide/high16 v12, 0x4059000000000000L    # 100.0

    div-double/2addr v10, v12

    invoke-virtual {v5, v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 162
    const-string v8, "z20"

    move-object/from16 v0, p8

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->z20:[D

    invoke-static {v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->arr([D)Lorg/json/JSONArray;

    move-result-object v9

    invoke-virtual {v5, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 163
    const-string v8, "z100"

    move-object/from16 v0, p8

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->z100:[D

    invoke-static {v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->arr([D)Lorg/json/JSONArray;

    move-result-object v9

    invoke-virtual {v5, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 164
    const-string v8, "sw"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    invoke-virtual {v8, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 165
    if-gez v4, :cond_196

    .line 166
    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 167
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    .line 171
    :goto_159
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/16 v8, 0x190

    if-le v5, v8, :cond_20b

    .line 172
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 173
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v4

    add-int/lit16 v4, v4, -0x190

    :goto_16c
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v4, v8, :cond_1b5

    .line 174
    invoke-virtual {v6, v4}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 173
    add-int/lit8 v4, v4, 0x1

    goto :goto_16c

    .line 125
    :cond_17c
    add-int/lit8 v4, v4, -0x1

    goto/16 :goto_c

    .line 137
    :cond_180
    const-string v7, "f"

    goto/16 :goto_47

    :cond_184
    move-object/from16 p9, p8

    .line 143
    goto/16 :goto_72

    .line 145
    :cond_188
    move-object/from16 v0, p9

    iget-boolean v5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->single:Z

    if-eqz v5, :cond_192

    const-string v5, "single"

    goto/16 :goto_96

    :cond_192
    const-string v5, "icomon"

    goto/16 :goto_96

    .line 169
    :cond_196
    invoke-virtual {v6, v4, v7}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;
    :try_end_199
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_199} :catch_19a

    goto :goto_159

    .line 182
    :catch_19a
    move-exception v4

    .line 183
    const-string v5, "scale"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "TEST not recorded: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/isaigu/gymapp/wearable/WearableBleDiagLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    const/4 v4, -0x1

    :goto_1b4
    return v4

    .line 177
    :cond_1b5
    :try_start_1b5
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    .line 179
    :goto_1bb
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    const-string v8, "rec"

    invoke-virtual {v5}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v6, v8, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 180
    const-string v5, "scale"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "TEST #"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    add-int/lit8 v8, v4, 0x1

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "tags"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-object/from16 v0, p9

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleProtocol$Reading;->weightKg:D

    invoke-virtual {v6, v8, v9}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/wearable/WearableBleDiagLog;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_208
    .catch Ljava/lang/Throwable; {:try_start_1b5 .. :try_end_208} :catch_19a

    .line 181
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b4

    :cond_20b
    move-object v5, v6

    goto :goto_1bb

    :cond_20d
    move-object v7, v5

    goto/16 :goto_70

    :cond_210
    move v4, v7

    goto/16 :goto_28
.end method

.method public static records(Landroid/content/Context;)Lorg/json/JSONArray;
    .registers 5

    .prologue
    .line 78
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "rec"

    const-string v3, "[]"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_11} :catch_12

    .line 80
    :goto_11
    return-object v0

    .line 79
    :catch_12
    move-exception v0

    .line 80
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    goto :goto_11
.end method

.method static saveTags(Landroid/content/Context;Lorg/json/JSONObject;)V
    .registers 5

    .prologue
    .line 73
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "tags"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 74
    return-void
.end method

.method public static send(Landroid/app/Activity;)V
    .registers 6

    .prologue
    .line 259
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->text(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 261
    :try_start_4
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Post;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Post;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string v3, "xems-scale-test"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 262
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 263
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_1b} :catch_58

    .line 266
    :goto_1b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "xems-scale-test-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyyMMdd-HHmm"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    .line 267
    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".txt"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "text/plain"

    const-string v3, "UTF-8"

    .line 268
    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    .line 267
    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v3, "XEMS scale test"

    .line 266
    invoke-static {p0, v1, v2, v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleShare;->send(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;[BLjava/lang/String;)V

    .line 269
    return-void

    .line 264
    :catch_58
    move-exception v1

    goto :goto_1b
.end method

.method public static setOn(Landroid/content/Context;Z)V
    .registers 4

    .prologue
    .line 60
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "on"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 61
    return-void
.end method

.method static snapshot(Lorg/json/JSONObject;J)Lorg/json/JSONObject;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .prologue
    const-wide v10, 0x40b7700000000000L    # 6000.0

    const-wide/high16 v8, 0x4024000000000000L    # 10.0

    const-wide/16 v6, 0x0

    .line 102
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 103
    const-string v1, "drinkT"

    invoke-virtual {p0, v1, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    const-string v1, "emsT"

    invoke-virtual {p0, v1, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 104
    cmp-long v1, v2, v6

    if-lez v1, :cond_31

    .line 105
    const-string v1, "drinkMin"

    sub-long v2, p1, v2

    long-to-double v2, v2

    div-double/2addr v2, v10

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-double v2, v2

    div-double/2addr v2, v8

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 107
    :cond_31
    cmp-long v1, v4, v6

    if-lez v1, :cond_44

    .line 108
    const-string v1, "emsMin"

    sub-long v2, p1, v4

    long-to-double v2, v2

    div-double/2addr v2, v10

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-double v2, v2

    div-double/2addr v2, v8

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 110
    :cond_44
    const-string v1, "drinkT"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 111
    const-string v1, "emsT"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 112
    return-object v0
.end method

.method public static tags(Landroid/content/Context;)Lorg/json/JSONObject;
    .registers 5

    .prologue
    .line 66
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "tags"

    const-string v3, "{}"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_11} :catch_12

    .line 68
    :goto_11
    return-object v0

    .line 67
    :catch_12
    move-exception v0

    .line 68
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    goto :goto_11
.end method

.method public static text(Landroid/content/Context;)Ljava/lang/String;
    .registers 6

    .prologue
    .line 249
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->records(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v1

    .line 250
    new-instance v2, Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "XEMS-SCALE-TEST 1 \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 251
    const/4 v0, 0x0

    :goto_27
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v0, v3, :cond_3d

    .line 252
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 251
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    .line 254
    :cond_3d
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 48
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/widget/XemsLang;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static tr0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 244
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u0000"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
