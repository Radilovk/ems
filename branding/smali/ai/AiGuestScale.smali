.class final Lcom/isaigu/gymapp/ai/AiGuestScale;
.super Ljava/lang/Object;
.source "AiGuestScale.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/ai/AiGuestScale$Taken;,
        Lcom/isaigu/gymapp/ai/AiGuestScale$Open;
    }
.end annotation


# static fields
.field static final ID:J = -0x7L


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static open(Landroid/app/Activity;)V
    .registers 4

    .prologue
    .line 46
    invoke-static {}, Lcom/isaigu/gymapp/ai/AutoSession;->getInput()Lcom/isaigu/gymapp/ai/AutoModel$Input;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/ai/AiGuestScale;->user(Lcom/isaigu/gymapp/ai/AutoModel$Input;)Lcom/isaigu/gymapp/bean/TrainUser;

    move-result-object v0

    new-instance v1, Lcom/isaigu/gymapp/ai/AiGuestScale$Taken;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/isaigu/gymapp/ai/AiGuestScale$Taken;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleScreen;->open(Landroid/app/Activity;Lcom/isaigu/gymapp/bean/TrainUser;Ljava/lang/Runnable;)V

    .line 47
    return-void
.end method

.method static take(Landroid/content/Context;)V
    .registers 7

    .prologue
    .line 51
    invoke-static {}, Lcom/isaigu/gymapp/ai/AutoSession;->getInput()Lcom/isaigu/gymapp/ai/AutoModel$Input;

    move-result-object v0

    .line 52
    const-wide/16 v2, -0x7

    invoke-static {p0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleStore;->fresh(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_d

    .line 75
    :cond_c
    :goto_c
    return-void

    .line 55
    :cond_d
    invoke-static {v0}, Lcom/isaigu/gymapp/ai/AiGuestScale;->user(Lcom/isaigu/gymapp/ai/AutoModel$Input;)Lcom/isaigu/gymapp/bean/TrainUser;

    move-result-object v1

    invoke-static {v1}, Lcom/isaigu/gymapp/ai/AiProfile;->of(Lcom/isaigu/gymapp/bean/TrainUser;)Lcom/isaigu/gymapp/ai/AiProfile;

    move-result-object v1

    .line 56
    if-eqz v1, :cond_c

    .line 59
    iget-object v2, v1, Lcom/isaigu/gymapp/ai/AiProfile;->weightKg:Ljava/lang/Double;

    if-eqz v2, :cond_3e

    iget-object v2, v1, Lcom/isaigu/gymapp/ai/AiProfile;->weightKg:Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    const-wide v4, 0x4041800000000000L    # 35.0

    cmpl-double v2, v2, v4

    if-ltz v2, :cond_3e

    iget-object v2, v1, Lcom/isaigu/gymapp/ai/AiProfile;->weightKg:Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    const-wide/high16 v4, 0x4069000000000000L    # 200.0

    cmpg-double v2, v2, v4

    if-gtz v2, :cond_3e

    .line 60
    iget-object v2, v1, Lcom/isaigu/gymapp/ai/AiProfile;->weightKg:Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    iput-wide v2, v0, Lcom/isaigu/gymapp/ai/AutoModel$Input;->weightKg:D

    .line 62
    :cond_3e
    iget-object v2, v1, Lcom/isaigu/gymapp/ai/AiProfile;->fatPct:Ljava/lang/Double;

    if-eqz v2, :cond_4a

    .line 63
    iget-object v2, v1, Lcom/isaigu/gymapp/ai/AiProfile;->fatPct:Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    iput-wide v2, v0, Lcom/isaigu/gymapp/ai/AutoModel$Input;->fatPct:D

    .line 65
    :cond_4a
    iget-object v2, v1, Lcom/isaigu/gymapp/ai/AiProfile;->channelFat:[D

    iput-object v2, v0, Lcom/isaigu/gymapp/ai/AutoModel$Input;->channelFat:[D

    .line 66
    iget-wide v2, v1, Lcom/isaigu/gymapp/ai/AiProfile;->readiness:D

    iput-wide v2, v0, Lcom/isaigu/gymapp/ai/AutoModel$Input;->readiness:D

    .line 67
    iget-wide v2, v1, Lcom/isaigu/gymapp/ai/AiProfile;->leanKg:D

    iput-wide v2, v0, Lcom/isaigu/gymapp/ai/AutoModel$Input;->leanKg:D

    .line 68
    iget-wide v2, v1, Lcom/isaigu/gymapp/ai/AiProfile;->skeletalKg:D

    iput-wide v2, v0, Lcom/isaigu/gymapp/ai/AutoModel$Input;->skeletalKg:D

    .line 69
    iget-object v2, v1, Lcom/isaigu/gymapp/ai/AiProfile;->chMuscle:[D

    iput-object v2, v0, Lcom/isaigu/gymapp/ai/AutoModel$Input;->chMuscle:[D

    .line 70
    iget-boolean v2, v1, Lcom/isaigu/gymapp/ai/AiProfile;->muscleLow:Z

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoModel$Input;->muscleLow:Z

    .line 71
    iget-boolean v2, v1, Lcom/isaigu/gymapp/ai/AiProfile;->fatObese:Z

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoModel$Input;->fatObese:Z

    .line 72
    iget-boolean v2, v1, Lcom/isaigu/gymapp/ai/AiProfile;->measured:Z

    iput-boolean v2, v0, Lcom/isaigu/gymapp/ai/AutoModel$Input;->measured:Z

    .line 73
    iget-object v1, v1, Lcom/isaigu/gymapp/ai/AiProfile;->scaleFocus:Ljava/lang/String;

    iput-object v1, v0, Lcom/isaigu/gymapp/ai/AutoModel$Input;->scaleFocus:Ljava/lang/String;

    .line 74
    invoke-static {}, Lcom/isaigu/gymapp/ai/AiTrain;->changed()V

    goto :goto_c
.end method

.method static user(Lcom/isaigu/gymapp/ai/AutoModel$Input;)Lcom/isaigu/gymapp/bean/TrainUser;
    .registers 11

    .prologue
    .line 28
    new-instance v1, Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-direct {v1}, Lcom/isaigu/gymapp/bean/TrainUser;-><init>()V

    .line 29
    const-wide/16 v2, -0x7

    iput-wide v2, v1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    .line 30
    const-string v0, ""

    iput-object v0, v1, Lcom/isaigu/gymapp/bean/TrainUser;->name:Ljava/lang/String;

    .line 31
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoModel$Input;->sex:Lcom/isaigu/gymapp/ai/AiModel$Sex;

    sget-object v2, Lcom/isaigu/gymapp/ai/AiModel$Sex;->FEMALE:Lcom/isaigu/gymapp/ai/AiModel$Sex;

    if-ne v0, v2, :cond_59

    sget-object v0, Lcom/isaigu/gymapp/bean/Gender;->Female:Lcom/isaigu/gymapp/bean/Gender;

    :goto_15
    iput-object v0, v1, Lcom/isaigu/gymapp/bean/TrainUser;->gender:Lcom/isaigu/gymapp/bean/Gender;

    .line 32
    const/16 v2, 0xe

    const/16 v3, 0x5a

    iget v0, p0, Lcom/isaigu/gymapp/ai/AutoModel$Input;->age:I

    if-lez v0, :cond_5c

    iget v0, p0, Lcom/isaigu/gymapp/ai/AutoModel$Input;->age:I

    :goto_21
    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 34
    new-instance v2, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    int-to-double v6, v0

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    add-double/2addr v6, v8

    const-wide v8, 0x4076d40000000000L    # 365.25

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4038000000000000L    # 24.0

    mul-double/2addr v6, v8

    const-wide v8, 0x40ac200000000000L    # 3600.0

    mul-double/2addr v6, v8

    const-wide v8, 0x408f400000000000L    # 1000.0

    mul-double/2addr v6, v8

    double-to-long v6, v6

    sub-long/2addr v4, v6

    invoke-direct {v2, v4, v5}, Ljava/util/Date;-><init>(J)V

    iput-object v2, v1, Lcom/isaigu/gymapp/bean/TrainUser;->birtyday:Ljava/util/Date;

    .line 35
    iget v0, p0, Lcom/isaigu/gymapp/ai/AutoModel$Input;->heightCm:I

    iput v0, v1, Lcom/isaigu/gymapp/bean/TrainUser;->height:I

    .line 36
    iget-wide v2, p0, Lcom/isaigu/gymapp/ai/AutoModel$Input;->weightKg:D

    double-to-float v0, v2

    iput v0, v1, Lcom/isaigu/gymapp/bean/TrainUser;->weight:F

    .line 37
    return-object v1

    .line 31
    :cond_59
    sget-object v0, Lcom/isaigu/gymapp/bean/Gender;->Male:Lcom/isaigu/gymapp/bean/Gender;

    goto :goto_15

    .line 32
    :cond_5c
    const/16 v0, 0x1e

    goto :goto_21
.end method

.method static wipe(Landroid/content/Context;)V
    .registers 3

    .prologue
    .line 41
    const-wide/16 v0, -0x7

    invoke-static {p0, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleStore;->forget(Landroid/content/Context;J)V

    .line 42
    return-void
.end method
