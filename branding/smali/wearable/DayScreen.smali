.class public final Lcom/isaigu/gymapp/wearable/DayScreen;
.super Ljava/lang/Object;
.source "DayScreen.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;,
        Lcom/isaigu/gymapp/wearable/DayScreen$Tap;,
        Lcom/isaigu/gymapp/wearable/DayScreen$Pick;
    }
.end annotation


# static fields
.field private static final COLORS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Long;",
            "[J>;"
        }
    .end annotation
.end field

.field private static final COLOR_MS:J = 0x3a98L


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 38
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/wearable/DayScreen;->COLORS:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static advice(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 228
    const/4 v0, 0x4

    if-lt p0, v0, :cond_c

    const-string v0, "\u0422\u0440\u0435\u043d\u0438\u0440\u0430\u0439 \u043f\u043e \u043f\u043b\u0430\u043d"

    const-string v1, "Train as planned"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_b
    return-object v0

    .line 229
    :cond_c
    const/4 v0, 0x3

    if-ne p0, v0, :cond_18

    const-string v0, "\u041c\u0430\u043b\u043a\u043e \u043f\u043e-\u0434\u044a\u043b\u0433\u0430 \u043f\u043e\u0447\u0438\u0432\u043a\u0430 \u043c\u0435\u0436\u0434\u0443 \u0438\u043c\u043f\u0443\u043b\u0441\u0438\u0442\u0435"

    const-string v1, "A little more rest between the impulses"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 230
    :cond_18
    if-lez p0, :cond_23

    const-string v0, "\u0414\u043d\u0435\u0441 \u043f\u043e-\u043b\u0435\u043a\u0438 \u0438\u043c\u043f\u0443\u043b\u0441\u0438 \u0438 \u043f\u043e\u0432\u0435\u0447\u0435 \u043f\u043e\u0447\u0438\u0432\u043a\u0430"

    const-string v1, "Easier impulses and more rest today"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 231
    :cond_23
    const-string v0, "\u0413\u043b\u0435\u0434\u0430\u0439 \u0440\u0435\u0434\u043e\u0432\u0435\u0442\u0435 \u043f\u043e\u043e\u0442\u0434\u0435\u043b\u043d\u043e"

    const-string v1, "Read each line on its own"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b
.end method

.method private static ago(D)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v3, 0x1

    .line 170
    double-to-int v1, p0

    .line 171
    if-ge v1, v3, :cond_d

    const-string v0, "\u043f\u0440\u0435\u0434\u0438 \u043f\u043e-\u043c\u0430\u043b\u043a\u043e \u043e\u0442 \u0447\u0430\u0441"

    const-string v1, "less than an hour ago"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_c
    return-object v0

    .line 172
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u043f\u0440\u0435\u0434\u0438 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    if-ne v1, v3, :cond_40

    const-string v0, " \u0447\u0430\u0441"

    :goto_20
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " h ago"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    :cond_40
    const-string v0, " \u0447\u0430\u0441\u0430"

    goto :goto_20
.end method

.method public static color(Landroid/content/Context;Lcom/isaigu/gymapp/train/model/TrainItem;)I
    .registers 12

    .prologue
    const/4 v1, 0x0

    .line 100
    if-eqz p1, :cond_f

    :try_start_3
    iget-object v0, p1, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    if-eqz v0, :cond_f

    iget-object v0, p1, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v0, v0, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    move-object v2, v0

    .line 101
    :goto_c
    if-nez v2, :cond_12

    .line 118
    :goto_e
    return v1

    .line 100
    :cond_f
    const/4 v0, 0x0

    move-object v2, v0

    goto :goto_c

    .line 104
    :cond_12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 105
    sget-object v0, Lcom/isaigu/gymapp/wearable/DayScreen;->COLORS:Ljava/util/Map;

    iget-wide v6, v2, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 106
    if-eqz v0, :cond_3d

    const/4 v3, 0x0

    aget-wide v6, v0, v3

    sub-long v6, v4, v6

    const-wide/16 v8, 0x3a98

    cmp-long v3, v6, v8

    if-gez v3, :cond_3d

    const/4 v3, 0x0

    aget-wide v6, v0, v3

    cmp-long v3, v4, v6

    if-ltz v3, :cond_3d

    .line 107
    const/4 v2, 0x1

    aget-wide v0, v0, v2

    long-to-int v1, v0

    goto :goto_e

    .line 109
    :cond_3d
    iget-object v0, v2, Lcom/isaigu/gymapp/bean/TrainUser;->email:Ljava/lang/String;

    iget-object v3, v2, Lcom/isaigu/gymapp/bean/TrainUser;->phone:Ljava/lang/String;

    invoke-static {p0, v0, v3}, Lcom/isaigu/gymapp/widget/XemsPhoneActivity;->last(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 111
    if-eqz v0, :cond_7f

    .line 112
    invoke-static {p0, v2, v0}, Lcom/isaigu/gymapp/wearable/DayScreen;->input(Landroid/content/Context;Lcom/isaigu/gymapp/bean/TrainUser;Lorg/json/JSONObject;)Lcom/isaigu/gymapp/wearable/DayCore$In;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/DayCore;->read(Lcom/isaigu/gymapp/wearable/DayCore$In;)Lcom/isaigu/gymapp/wearable/DayCore$Out;

    move-result-object v0

    .line 113
    iget v3, v0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->overall:I

    if-lez v3, :cond_70

    iget v0, v0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->overall:I

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/DayScreen;->tint(I)I

    move-result v0

    .line 115
    :goto_59
    sget-object v3, Lcom/isaigu/gymapp/wearable/DayScreen;->COLORS:Ljava/util/Map;

    iget-wide v6, v2, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v6, 0x2

    new-array v6, v6, [J

    const/4 v7, 0x0

    aput-wide v4, v6, v7

    const/4 v4, 0x1

    int-to-long v8, v0

    aput-wide v8, v6, v4

    invoke-interface {v3, v2, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v1, v0

    .line 116
    goto :goto_e

    .line 113
    :cond_70
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7a

    move v0, v1

    goto :goto_59

    :cond_7a
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I
    :try_end_7c
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_7c} :catch_7d

    goto :goto_59

    .line 117
    :catch_7d
    move-exception v0

    goto :goto_e

    :cond_7f
    move v0, v1

    goto :goto_59
.end method

.method static dots(Landroid/content/Context;III)Landroid/widget/LinearLayout;
    .registers 11

    .prologue
    const/4 v1, 0x0

    .line 492
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    move v2, v1

    .line 493
    :goto_6
    const/4 v0, 0x5

    if-ge v2, v0, :cond_50

    .line 494
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 495
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 496
    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 497
    if-ge v2, p1, :cond_42

    .line 498
    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tint(I)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 502
    :goto_20
    invoke-virtual {v4, v0}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 503
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v0, p2

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v6, p2

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v5, v0, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 504
    if-lez v2, :cond_4e

    int-to-float v0, p3

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    :goto_39
    iput v0, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 505
    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 493
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_6

    .line 500
    :cond_42
    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v6, 0x22

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_20

    :cond_4e
    move v0, v1

    .line 504
    goto :goto_39

    .line 507
    :cond_50
    return-object v3
.end method

.method static has(Landroid/content/Context;Lcom/isaigu/gymapp/bean/TrainUser;)Z
    .registers 4

    .prologue
    .line 50
    if-eqz p1, :cond_e

    iget-object v0, p1, Lcom/isaigu/gymapp/bean/TrainUser;->email:Ljava/lang/String;

    iget-object v1, p1, Lcom/isaigu/gymapp/bean/TrainUser;->phone:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/isaigu/gymapp/widget/XemsPhoneActivity;->last(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method private static hours(D)Ljava/lang/String;
    .registers 6

    .prologue
    .line 176
    const-wide/high16 v0, 0x404e000000000000L    # 60.0

    mul-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    .line 177
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit8 v2, v0, 0x3c

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0447"

    const-string v3, " h"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    rem-int/lit8 v2, v0, 0x3c

    if-lez v2, :cond_4d

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    rem-int/lit8 v0, v0, 0x3c

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u043c\u0438\u043d"

    const-string v3, " min"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_44
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_4d
    const-string v0, ""

    goto :goto_44
.end method

.method static icon(I)I
    .registers 2

    .prologue
    .line 130
    packed-switch p0, :pswitch_data_16

    .line 136
    :pswitch_3
    const/16 v0, 0x10

    :goto_5
    return v0

    .line 131
    :pswitch_6
    const/16 v0, 0x1b

    goto :goto_5

    .line 132
    :pswitch_9
    const/16 v0, 0x1a

    goto :goto_5

    .line 133
    :pswitch_c
    const/16 v0, 0x19

    goto :goto_5

    .line 134
    :pswitch_f
    const/16 v0, 0x1c

    goto :goto_5

    .line 135
    :pswitch_12
    const/16 v0, 0xe

    goto :goto_5

    .line 130
    nop

    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_6
        :pswitch_9
        :pswitch_c
        :pswitch_12
        :pswitch_3
        :pswitch_f
    .end packed-switch
.end method

.method static input(Landroid/content/Context;Lcom/isaigu/gymapp/bean/TrainUser;Lorg/json/JSONObject;)Lcom/isaigu/gymapp/wearable/DayCore$In;
    .registers 14

    .prologue
    const/4 v10, -0x1

    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    const/4 v0, 0x0

    .line 54
    new-instance v2, Lcom/isaigu/gymapp/wearable/DayCore$In;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/DayCore$In;-><init>()V

    .line 55
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, v2, Lcom/isaigu/gymapp/wearable/DayCore$In;->now:J

    .line 56
    if-eqz p2, :cond_b4

    .line 57
    const-string v1, "a"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 58
    if-eqz v1, :cond_b4

    .line 59
    const-string v3, "t"

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    iput-wide v4, v2, Lcom/isaigu/gymapp/wearable/DayCore$In;->at:J

    .line 60
    const-string v3, "today"

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, v2, Lcom/isaigu/gymapp/wearable/DayCore$In;->today:Z

    .line 61
    const-string v3, "sleep"

    invoke-virtual {v1, v3, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    iput-wide v4, v2, Lcom/isaigu/gymapp/wearable/DayCore$In;->sleep:D

    .line 62
    const-string v3, "sleep1"

    invoke-virtual {v1, v3, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    iput-wide v4, v2, Lcom/isaigu/gymapp/wearable/DayCore$In;->sleep1:D

    .line 63
    const-string v3, "steps1"

    invoke-virtual {v1, v3, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v2, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps1:I

    .line 64
    const-string v3, "rhr"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v2, Lcom/isaigu/gymapp/wearable/DayCore$In;->rhr:I

    .line 65
    const-string v3, "rhr14"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v2, Lcom/isaigu/gymapp/wearable/DayCore$In;->rhr14:I

    .line 66
    const-string v3, "hrv"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v2, Lcom/isaigu/gymapp/wearable/DayCore$In;->hrv:I

    .line 67
    const-string v3, "hrv14"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v2, Lcom/isaigu/gymapp/wearable/DayCore$In;->hrv14:I

    .line 68
    const-string v3, "steps"

    invoke-virtual {v1, v3, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v2, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps:I

    .line 69
    const-string v3, "steps7"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v2, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps7:I

    .line 70
    const-string v3, "workouts"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    move v1, v0

    .line 71
    :goto_7b
    if-eqz v3, :cond_b4

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_b4

    .line 72
    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 73
    if-eqz v4, :cond_b1

    .line 74
    iget-object v5, v2, Lcom/isaigu/gymapp/wearable/DayCore$In;->workouts:Ljava/util/List;

    const/4 v6, 0x3

    new-array v6, v6, [J

    const-string v7, "end"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    aput-wide v8, v6, v0

    const/4 v7, 0x1

    const-string v8, "min"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    int-to-long v8, v8

    aput-wide v8, v6, v7

    const/4 v7, 0x2

    const-string v8, "type"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/DayScreen;->kind(Ljava/lang/String;)I

    move-result v4

    int-to-long v8, v4

    aput-wide v8, v6, v7

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 71
    :cond_b1
    add-int/lit8 v1, v1, 0x1

    goto :goto_7b

    .line 79
    :cond_b4
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/ClientRow;->sessions(Landroid/content/Context;Lcom/isaigu/gymapp/bean/TrainUser;)Lorg/json/JSONArray;

    move-result-object v1

    .line 80
    :goto_b8
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v0, v3, :cond_df

    .line 81
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 82
    if-eqz v3, :cond_dc

    const-string v4, "activeS"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const/16 v5, 0x12c

    if-lt v4, v5, :cond_dc

    .line 83
    iget-wide v4, v2, Lcom/isaigu/gymapp/wearable/DayCore$In;->emsEnd:J

    const-string v6, "end"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, v2, Lcom/isaigu/gymapp/wearable/DayCore$In;->emsEnd:J

    .line 80
    :cond_dc
    add-int/lit8 v0, v0, 0x1

    goto :goto_b8

    .line 86
    :cond_df
    return-object v2
.end method

.method private static kind(Ljava/lang/String;)I
    .registers 3

    .prologue
    .line 90
    if-eqz p0, :cond_2a

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 91
    :goto_8
    const-string v1, "walk"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_28

    const-string v1, "yoga"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_28

    const-string v1, "pilates"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_28

    const-string v1, "stretch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 92
    :cond_28
    const/4 v0, 0x0

    .line 94
    :goto_29
    return v0

    .line 90
    :cond_2a
    const-string v0, ""

    goto :goto_8

    .line 94
    :cond_2d
    const-string v1, "run"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4d

    const-string v1, "hiit"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4d

    const-string v1, "interval"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4d

    const-string v1, "strength"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4f

    :cond_4d
    const/4 v0, 0x2

    goto :goto_29

    :cond_4f
    const/4 v0, 0x1

    goto :goto_29
.end method

.method static name(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 141
    packed-switch p0, :pswitch_data_3a

    .line 147
    :pswitch_3
    const-string v0, "\u0414\u0440\u0443\u0433\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430"

    const-string v1, "Other training"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_b
    return-object v0

    .line 142
    :pswitch_c
    const-string v0, "\u0412\u044a\u0437\u0441\u0442\u0430\u043d\u043e\u0432\u044f\u0432\u0430\u043d\u0435"

    const-string v1, "Recovery"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 143
    :pswitch_15
    const-string v0, "\u041f\u0443\u043b\u0441 \u0432 \u043f\u043e\u043a\u043e\u0439"

    const-string v1, "Resting pulse"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 144
    :pswitch_1e
    const-string v0, "\u0421\u044a\u043d"

    const-string v1, "Sleep"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 145
    :pswitch_27
    const-string v0, "\u041a\u0440\u0430\u0447\u043a\u0438"

    const-string v1, "Steps"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 146
    :pswitch_30
    const-string v0, "\u0415\u041c\u0421 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430"

    const-string v1, "EMS training"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 141
    nop

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_c
        :pswitch_15
        :pswitch_1e
        :pswitch_30
        :pswitch_3
        :pswitch_27
    .end packed-switch
.end method

.method public static open(Landroid/app/Activity;Lcom/isaigu/gymapp/bean/TrainUser;)V
    .registers 8

    .prologue
    .line 245
    :try_start_0
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->init(Landroid/content/Context;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_74

    .line 247
    :try_start_3
    const-string v0, "com.isaigu.gymapp.widget.XemsClientSync"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "soon"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_19} :catch_7b

    .line 250
    :goto_19
    :try_start_19
    sget-object v0, Lcom/isaigu/gymapp/wearable/DayScreen;->COLORS:Ljava/util/Map;

    iget-wide v2, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    const-string v0, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0442\u0435 48 \u0447\u0430\u0441\u0430"

    const-string v1, "The last 48 hours"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/ClientRow;->twoNames(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x3ac

    invoke-static {p0, v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v0

    .line 252
    iget-object v1, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 253
    iget-object v1, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-static {p0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {p0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {p0, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-static {p0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 254
    new-instance v1, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;

    invoke-direct {v1, p0, p1, v0}, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;-><init>(Landroid/app/Activity;Lcom/isaigu/gymapp/bean/TrainUser;Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->build()Landroid/view/View;

    move-result-object v1

    .line 255
    iget-object v2, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 256
    const v1, 0x3f70a3d7    # 0.94f

    invoke-static {p0, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->fitHeight(Landroid/app/Activity;Lcom/isaigu/gymapp/widget/XemsUi$Shell;F)V

    .line 257
    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    :try_end_73
    .catch Ljava/lang/Throwable; {:try_start_19 .. :try_end_73} :catch_74

    .line 261
    :goto_73
    return-void

    .line 258
    :catch_74
    move-exception v0

    .line 259
    const-string v1, "DayScreen.open"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_73

    .line 248
    :catch_7b
    move-exception v0

    goto :goto_19
.end method

.method public static open(Landroid/content/Context;Lcom/isaigu/gymapp/train/model/TrainItem;)V
    .registers 4

    .prologue
    .line 237
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/QuickStart;->activity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 238
    if-eqz v0, :cond_19

    if-eqz p1, :cond_19

    iget-object v1, p1, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    if-eqz v1, :cond_19

    iget-object v1, p1, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v1, v1, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    if-eqz v1, :cond_19

    .line 239
    iget-object v1, p1, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v1, v1, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->open(Landroid/app/Activity;Lcom/isaigu/gymapp/bean/TrainUser;)V

    .line 241
    :cond_19
    return-void
.end method

.method static overall(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 217
    packed-switch p0, :pswitch_data_3a

    .line 223
    const-string v0, "\u0421\u0430\u043c\u043e \u0447\u0430\u0441\u0442 \u043e\u0442 \u043a\u0430\u0440\u0442\u0438\u043d\u0430\u0442\u0430"

    const-string v1, "Only a part of the picture"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_b
    return-object v0

    .line 218
    :pswitch_c
    const-string v0, "\u041f\u044a\u043b\u043d\u043e \u0432\u044a\u0437\u0441\u0442\u0430\u043d\u043e\u0432\u044f\u0432\u0430\u043d\u0435"

    const-string v1, "Fully recovered"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 219
    :pswitch_15
    const-string v0, "\u0414\u043e\u0431\u0440\u043e \u0432\u044a\u0437\u0441\u0442\u0430\u043d\u043e\u0432\u044f\u0432\u0430\u043d\u0435"

    const-string v1, "Well recovered"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 220
    :pswitch_1e
    const-string v0, "\u041b\u0435\u043a\u0430 \u0443\u043c\u043e\u0440\u0430"

    const-string v1, "A little tired"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 221
    :pswitch_27
    const-string v0, "\u0423\u043c\u043e\u0440\u0430"

    const-string v1, "Tired"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 222
    :pswitch_30
    const-string v0, "\u0421\u0438\u043b\u043d\u0430 \u0443\u043c\u043e\u0440\u0430"

    const-string v1, "Very tired"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 217
    nop

    :pswitch_data_3a
    .packed-switch 0x1
        :pswitch_30
        :pswitch_27
        :pswitch_1e
        :pswitch_15
        :pswitch_c
    .end packed-switch
.end method

.method static row(Lcom/isaigu/gymapp/bean/TrainUser;)Lcom/isaigu/gymapp/train/model/TrainItem;
    .registers 9

    .prologue
    .line 265
    invoke-static {}, Lcom/isaigu/gymapp/wearable/QuickStart;->items()Ljava/util/List;

    move-result-object v2

    .line 266
    const/4 v0, 0x0

    move v1, v0

    :goto_6
    if-eqz v2, :cond_47

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_47

    .line 267
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/train/model/TrainItem;

    .line 268
    if-eqz v0, :cond_43

    invoke-virtual {v0}, Lcom/isaigu/gymapp/train/model/TrainItem;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_43

    iget-object v3, v0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    if-eqz v3, :cond_43

    iget-object v3, v0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v3, v3, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    if-eqz v3, :cond_43

    iget-object v3, v0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v3, v3, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v4, v3, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iget-wide v6, p0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    cmp-long v3, v4, v6

    if-nez v3, :cond_43

    .line 269
    invoke-virtual {v0}, Lcom/isaigu/gymapp/train/model/TrainItem;->getTrainProgram()Lcom/isaigu/gymapp/bean/TrainProgram;

    move-result-object v3

    if-eqz v3, :cond_43

    invoke-virtual {v0}, Lcom/isaigu/gymapp/train/model/TrainItem;->getTrainProgram()Lcom/isaigu/gymapp/bean/TrainProgram;

    move-result-object v3

    invoke-virtual {v3}, Lcom/isaigu/gymapp/bean/TrainProgram;->matchProgram()Lcom/isaigu/gymapp/bean/ProgramDataBean;

    move-result-object v3

    if-eqz v3, :cond_43

    .line 273
    :goto_42
    return-object v0

    .line 266
    :cond_43
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_6

    .line 273
    :cond_47
    const/4 v0, 0x0

    goto :goto_42
.end method

.method private static sec(I)Ljava/lang/String;
    .registers 9

    .prologue
    .line 477
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.1f"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    int-to-double v4, p0

    const-wide v6, 0x408f400000000000L    # 1000.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 478
    const/16 v1, 0x2e

    const/16 v2, 0x2c

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsLang;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static thousands(I)Ljava/lang/String;
    .registers 7

    .prologue
    .line 181
    const/16 v0, 0x3e8

    if-ge p0, v0, :cond_9

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_8
    return-object v0

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit16 v1, p0, 0x3e8

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "%03d"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    rem-int/lit16 v5, p0, 0x3e8

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8
.end method

.method static tint(I)I
    .registers 4

    .prologue
    .line 123
    const/4 v0, 0x4

    if-lt p0, v0, :cond_6

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x3

    if-ne p0, v0, :cond_c

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_5

    .line 124
    :cond_c
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1b

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->DANGER:I

    const v2, 0x3f0ccccd    # 0.55f

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->mix(IIF)I

    move-result v0

    goto :goto_5

    :cond_1b
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->DANGER:I

    goto :goto_5
.end method

.method static title(III)Ljava/lang/String;
    .registers 6

    .prologue
    .line 468
    packed-switch p0, :pswitch_data_b4

    .line 472
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0418\u043c\u043f\u0443\u043b\u0441  "

    const-string v2, "Impulse  "

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u2192 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2c
    return-object v0

    .line 469
    :pswitch_2d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041f\u0430\u0443\u0437\u0430  "

    const-string v2, "Pause  "

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u2192 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2c

    .line 470
    :pswitch_57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0427\u0435\u0441\u0442\u043e\u0442\u0430  "

    const-string v2, "Frequency  "

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u2192 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Hz"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2c

    .line 471
    :pswitch_81
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041f\u043b\u0430\u0432\u043d\u043e \u043d\u0430\u0447\u0430\u043b\u043e  "

    const-string v2, "Soft rise  "

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/DayScreen;->sec(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u2192 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2}, Lcom/isaigu/gymapp/wearable/DayScreen;->sec(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2c

    .line 468
    :pswitch_data_b4
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_57
        :pswitch_81
    .end packed-switch
.end method

.method static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 43
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/widget/XemsLang;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static value(Lcom/isaigu/gymapp/wearable/DayCore$Line;)Ljava/lang/String;
    .registers 9

    .prologue
    const-wide/16 v6, 0x0

    .line 152
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->value:D

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v1, v0

    .line 153
    const-string v0, " \u00b7 \u043e\u0431\u0438\u0447\u0430\u0439\u043d\u043e "

    const-string v2, " \u00b7 usually "

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 154
    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->kind:I

    packed-switch v0, :pswitch_data_140

    .line 165
    :pswitch_16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u043c\u0438\u043d \u00b7 "

    const-string v2, " min \u00b7 "

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->before:D

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/DayScreen;->ago(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_39
    return-object v0

    .line 155
    :pswitch_3a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HRV "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->usual:D

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_39

    .line 156
    :pswitch_5c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->usual:D

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_39

    .line 158
    :pswitch_78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->value:D

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/DayScreen;->hours(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->before:D

    cmpl-double v0, v2, v6

    if-lez v0, :cond_b5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " \u00b7 \u043f\u0440\u0435\u0434\u043d\u0430\u0442\u0430 \u043d\u043e\u0449 "

    const-string v3, " \u00b7 the night before "

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->before:D

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/DayScreen;->hours(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_ac
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_39

    :cond_b5
    const-string v0, ""

    goto :goto_ac

    .line 160
    :pswitch_b8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-lez v1, :cond_12f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0434\u043d\u0435\u0441 "

    const-string v5, "today "

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->thousands(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_dc
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 161
    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->before:D

    cmpl-double v0, v4, v6

    if-lez v0, :cond_135

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    if-lez v1, :cond_132

    const-string v0, " \u00b7 "

    :goto_ef
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u0432\u0447\u0435\u0440\u0430 "

    const-string v4, "yesterday "

    invoke-static {v1, v4}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->before:D

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v1, v4

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->thousands(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_112
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->usual:D

    .line 162
    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v1, v2

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->thousands(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_39

    .line 160
    :cond_12f
    const-string v0, ""

    goto :goto_dc

    .line 161
    :cond_132
    const-string v0, ""

    goto :goto_ef

    :cond_135
    const-string v0, ""

    goto :goto_112

    .line 164
    :pswitch_138
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->value:D

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->ago(D)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_39

    .line 154
    :pswitch_data_140
    .packed-switch 0x0
        :pswitch_3a
        :pswitch_5c
        :pswitch_78
        :pswitch_138
        :pswitch_16
        :pswitch_b8
    .end packed-switch
.end method

.method static why(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 482
    packed-switch p0, :pswitch_data_28

    .line 486
    const-string v0, "\u043f\u043e-\u043a\u0440\u0430\u0442\u043a\u043e \u0441\u0442\u044f\u0433\u0430\u043d\u0435"

    const-string v1, "a shorter contraction"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_b
    return-object v0

    .line 483
    :pswitch_c
    const-string v0, "\u043f\u043e\u0432\u0435\u0447\u0435 \u043f\u043e\u0447\u0438\u0432\u043a\u0430 \u0437\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0430"

    const-string v1, "more rest for the muscle"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 484
    :pswitch_15
    const-string v0, "\u043c\u0443\u0441\u043a\u0443\u043b\u044a\u0442 \u0441\u0435 \u0443\u043c\u043e\u0440\u044f\u0432\u0430 \u043f\u043e-\u0431\u0430\u0432\u043d\u043e"

    const-string v1, "the muscle tires more slowly"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 485
    :pswitch_1e
    const-string v0, "\u0438\u043c\u043f\u0443\u043b\u0441\u044a\u0442 \u0438\u0434\u0432\u0430 \u043f\u043e-\u043c\u0435\u043a\u043e"

    const-string v1, "the impulse comes softer"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 482
    nop

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_c
        :pswitch_15
        :pswitch_1e
    .end packed-switch
.end method

.method static word(Lcom/isaigu/gymapp/wearable/DayCore$Line;)Ljava/lang/String;
    .registers 9

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 188
    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->kind:I

    packed-switch v0, :pswitch_data_138

    .line 210
    :pswitch_a
    const/4 v0, 0x5

    new-array v1, v0, [Ljava/lang/String;

    const-string v0, "\u043c\u043d\u043e\u0433\u043e \u043d\u0430\u0442\u043e\u0432\u0430\u0440\u0432\u0430"

    aput-object v0, v1, v3

    const-string v0, "\u043d\u0430\u0442\u043e\u0432\u0430\u0440\u0432\u0430"

    aput-object v0, v1, v4

    const-string v0, "\u0443\u043c\u0435\u0440\u0435\u043d\u043e"

    aput-object v0, v1, v5

    const-string v0, "\u0441\u043b\u0430\u0431\u043e"

    aput-object v0, v1, v6

    const-string v0, "\u0441\u043b\u0430\u0431\u043e"

    aput-object v0, v1, v7

    .line 211
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "very heavy"

    aput-object v2, v0, v3

    const-string v2, "heavy"

    aput-object v2, v0, v4

    const-string v2, "moderate"

    aput-object v2, v0, v5

    const-string v2, "light"

    aput-object v2, v0, v6

    const-string v2, "light"

    aput-object v2, v0, v7

    .line 213
    :goto_38
    iget v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->level:I

    add-int/lit8 v2, v2, -0x1

    aget-object v1, v1, v2

    iget v2, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->level:I

    add-int/lit8 v2, v2, -0x1

    aget-object v0, v0, v2

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/DayScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 190
    :pswitch_49
    const/4 v0, 0x5

    new-array v1, v0, [Ljava/lang/String;

    const-string v0, "\u043c\u043d\u043e\u0433\u043e \u0441\u043b\u0430\u0431\u043e"

    aput-object v0, v1, v3

    const-string v0, "\u0441\u043b\u0430\u0431\u043e"

    aput-object v0, v1, v4

    const-string v0, "\u0441\u0440\u0435\u0434\u043d\u043e"

    aput-object v0, v1, v5

    const-string v0, "\u0434\u043e\u0431\u0440\u043e"

    aput-object v0, v1, v6

    const-string v0, "\u043f\u044a\u043b\u043d\u043e"

    aput-object v0, v1, v7

    .line 191
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "very low"

    aput-object v2, v0, v3

    const-string v2, "low"

    aput-object v2, v0, v4

    const-string v2, "fair"

    aput-object v2, v0, v5

    const-string v2, "good"

    aput-object v2, v0, v6

    const-string v2, "full"

    aput-object v2, v0, v7

    goto :goto_38

    .line 194
    :pswitch_78
    const/4 v0, 0x5

    new-array v1, v0, [Ljava/lang/String;

    const-string v0, "\u043c\u043d\u043e\u0433\u043e \u043d\u0430\u0434 \u043e\u0431\u0438\u0447\u0430\u0439\u043d\u0438\u044f"

    aput-object v0, v1, v3

    const-string v0, "\u0432\u0438\u0441\u043e\u043a"

    aput-object v0, v1, v4

    const-string v0, "\u043b\u0435\u043a\u043e \u0432\u0438\u0441\u043e\u043a"

    aput-object v0, v1, v5

    const-string v0, "\u0441\u043f\u043e\u043a\u043e\u0435\u043d"

    aput-object v0, v1, v6

    const-string v0, "\u0441\u043f\u043e\u043a\u043e\u0435\u043d"

    aput-object v0, v1, v7

    .line 195
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "far above usual"

    aput-object v2, v0, v3

    const-string v2, "high"

    aput-object v2, v0, v4

    const-string v2, "slightly high"

    aput-object v2, v0, v5

    const-string v2, "calm"

    aput-object v2, v0, v6

    const-string v2, "calm"

    aput-object v2, v0, v7

    goto :goto_38

    .line 198
    :pswitch_a7
    const/4 v0, 0x5

    new-array v1, v0, [Ljava/lang/String;

    const-string v0, "\u0442\u0432\u044a\u0440\u0434\u0435 \u043c\u0430\u043b\u043a\u043e"

    aput-object v0, v1, v3

    const-string v0, "\u043c\u0430\u043b\u043a\u043e"

    aput-object v0, v1, v4

    const-string v0, "\u043d\u0435\u0434\u043e\u0441\u0442\u0430\u0442\u044a\u0447\u043d\u043e"

    aput-object v0, v1, v5

    const-string v0, "\u0434\u043e\u0431\u044a\u0440"

    aput-object v0, v1, v6

    const-string v0, "\u0434\u043e\u0441\u0442\u0430\u0442\u044a\u0447\u043d\u043e"

    aput-object v0, v1, v7

    .line 199
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "far too little"

    aput-object v2, v0, v3

    const-string v2, "little"

    aput-object v2, v0, v4

    const-string v2, "not enough"

    aput-object v2, v0, v5

    const-string v2, "good"

    aput-object v2, v0, v6

    const-string v2, "enough"

    aput-object v2, v0, v7

    goto/16 :goto_38

    .line 202
    :pswitch_d7
    const/4 v0, 0x5

    new-array v1, v0, [Ljava/lang/String;

    const-string v0, "\u043c\u043d\u043e\u0433\u043e \u043d\u0430\u0434 \u043e\u0431\u0438\u0447\u0430\u0439\u043d\u043e\u0442\u043e"

    aput-object v0, v1, v3

    const-string v0, "\u043c\u043d\u043e\u0433\u043e"

    aput-object v0, v1, v4

    const-string v0, "\u043f\u043e\u0432\u0435\u0447\u0435"

    aput-object v0, v1, v5

    const-string v0, "\u043e\u0431\u0438\u0447\u0430\u0439\u043d\u043e"

    aput-object v0, v1, v6

    const-string v0, "\u043e\u0431\u0438\u0447\u0430\u0439\u043d\u043e"

    aput-object v0, v1, v7

    .line 203
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "far above usual"

    aput-object v2, v0, v3

    const-string v2, "a lot"

    aput-object v2, v0, v4

    const-string v2, "more"

    aput-object v2, v0, v5

    const-string v2, "as usual"

    aput-object v2, v0, v6

    const-string v2, "as usual"

    aput-object v2, v0, v7

    goto/16 :goto_38

    .line 206
    :pswitch_107
    const/4 v0, 0x5

    new-array v1, v0, [Ljava/lang/String;

    const-string v0, "\u0441\u044a\u0432\u0441\u0435\u043c \u0441\u043a\u043e\u0440\u043e"

    aput-object v0, v1, v3

    const-string v0, "\u0441\u043a\u043e\u0440\u043e"

    aput-object v0, v1, v4

    const-string v0, "\u043e\u0449\u0435 \u0441\u0435 \u0443\u0441\u0435\u0449\u0430"

    aput-object v0, v1, v5

    const-string v0, ""

    aput-object v0, v1, v6

    const-string v0, ""

    aput-object v0, v1, v7

    .line 207
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "very recent"

    aput-object v2, v0, v3

    const-string v2, "recent"

    aput-object v2, v0, v4

    const-string v2, "still felt"

    aput-object v2, v0, v5

    const-string v2, ""

    aput-object v2, v0, v6

    const-string v2, ""

    aput-object v2, v0, v7

    goto/16 :goto_38

    .line 188
    nop

    :pswitch_data_138
    .packed-switch 0x0
        :pswitch_49
        :pswitch_78
        :pswitch_a7
        :pswitch_107
        :pswitch_a
        :pswitch_d7
    .end packed-switch
.end method
