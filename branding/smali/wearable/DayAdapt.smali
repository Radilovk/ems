.class final Lcom/isaigu/gymapp/wearable/DayAdapt;
.super Ljava/lang/Object;
.source "DayAdapt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;
    }
.end annotation


# static fields
.field static final KEEP_MS:J = 0x2932e00L

.field private static final RECS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lcom/isaigu/gymapp/train/model/TrainItem;",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 47
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/wearable/DayAdapt;->RECS:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static any(Lcom/isaigu/gymapp/train/model/TrainItem;)Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 99
    move v1, v0

    :goto_2
    const/4 v2, 0x4

    if-ge v1, v2, :cond_c

    .line 100
    invoke-static {p0, v1}, Lcom/isaigu/gymapp/wearable/DayAdapt;->eased(Lcom/isaigu/gymapp/train/model/TrainItem;I)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 101
    const/4 v0, 0x1

    .line 104
    :cond_c
    return v0

    .line 99
    :cond_d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method static apply(Lcom/isaigu/gymapp/train/model/TrainItem;[I[Z)V
    .registers 12

    .prologue
    .line 109
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/DayAdapt;->base(Lcom/isaigu/gymapp/train/model/TrainItem;)[I

    move-result-object v6

    .line 110
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/ProgramFit;->own(Lcom/isaigu/gymapp/train/model/TrainItem;)Lcom/isaigu/gymapp/bean/TrainProgram;

    move-result-object v7

    .line 111
    invoke-virtual {v7}, Lcom/isaigu/gymapp/bean/TrainProgram;->matchProgram()Lcom/isaigu/gymapp/bean/ProgramDataBean;

    move-result-object v8

    .line 112
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/DayAdapt;->rec(Lcom/isaigu/gymapp/train/model/TrainItem;)Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;

    move-result-object v1

    .line 113
    if-nez v1, :cond_38

    .line 114
    new-instance v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;

    iget-object v0, p0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v0, v0, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v2, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iget-object v4, v7, Lcom/isaigu/gymapp/bean/TrainProgram;->name:Ljava/lang/String;

    iget v5, v7, Lcom/isaigu/gymapp/bean/TrainProgram;->useType:I

    invoke-direct/range {v1 .. v6}, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;-><init>(JLjava/lang/String;I[I)V

    .line 115
    sget-object v0, Lcom/isaigu/gymapp/wearable/DayAdapt;->RECS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 116
    if-nez v0, :cond_35

    .line 117
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 118
    sget-object v2, Lcom/isaigu/gymapp/wearable/DayAdapt;->RECS:Ljava/util/Map;

    invoke-interface {v2, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    :cond_35
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 122
    :cond_38
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v7}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->where:Ljava/lang/ref/WeakReference;

    .line 123
    const/4 v0, 0x0

    :goto_40
    const/4 v2, 0x4

    if-ge v0, v2, :cond_66

    .line 124
    aget-boolean v2, p2, v0

    if-eqz v2, :cond_63

    aget v2, p1, v0

    aget v3, v6, v0

    if-eq v2, v3, :cond_63

    .line 125
    iget-object v2, v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->base:[I

    aget v3, v6, v0

    aput v3, v2, v0

    .line 126
    iget-object v2, v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->written:[I

    aget v3, p1, v0

    aput v3, v2, v0

    .line 127
    iget-object v2, v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->on:[Z

    const/4 v3, 0x1

    aput-boolean v3, v2, v0

    .line 128
    aget v2, p1, v0

    invoke-static {v8, v0, v2}, Lcom/isaigu/gymapp/wearable/DayAdapt;->put(Lcom/isaigu/gymapp/bean/ProgramDataBean;II)V

    .line 123
    :cond_63
    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    .line 131
    :cond_66
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/DoubleImpulse;->changed(Lcom/isaigu/gymapp/train/model/TrainItem;)V

    .line 132
    const-string v0, "day"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "eased user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->user:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v6}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 133
    invoke-static {v8}, Lcom/isaigu/gymapp/wearable/DayAdapt;->values(Lcom/isaigu/gymapp/bean/ProgramDataBean;)[I

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 132
    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/WearableBleDiagLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    return-void
.end method

.method static base(Lcom/isaigu/gymapp/train/model/TrainItem;)[I
    .registers 6

    .prologue
    .line 82
    iget-object v0, p0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v0, v0, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainProgram:Lcom/isaigu/gymapp/bean/TrainProgram;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bean/TrainProgram;->matchProgram()Lcom/isaigu/gymapp/bean/ProgramDataBean;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/DayAdapt;->values(Lcom/isaigu/gymapp/bean/ProgramDataBean;)[I

    move-result-object v1

    .line 83
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/DayAdapt;->rec(Lcom/isaigu/gymapp/train/model/TrainItem;)Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;

    move-result-object v2

    .line 84
    const/4 v0, 0x0

    :goto_11
    if-eqz v2, :cond_2d

    const/4 v3, 0x4

    if-ge v0, v3, :cond_2d

    .line 85
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->on:[Z

    aget-boolean v3, v3, v0

    if-eqz v3, :cond_2a

    aget v3, v1, v0

    iget-object v4, v2, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->written:[I

    aget v4, v4, v0

    if-ne v3, v4, :cond_2a

    .line 86
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->base:[I

    aget v3, v3, v0

    aput v3, v1, v0

    .line 84
    :cond_2a
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 89
    :cond_2d
    return-object v1
.end method

.method static clean(Lcom/isaigu/gymapp/train/model/TrainItem;Lcom/isaigu/gymapp/bean/TrainProgram;)Lcom/isaigu/gymapp/bean/TrainProgram;
    .registers 8

    .prologue
    .line 198
    sget-object v0, Lcom/isaigu/gymapp/wearable/DayAdapt;->RECS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 199
    if-eqz v0, :cond_16

    if-eqz p1, :cond_16

    iget-object v1, p0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    if-eqz v1, :cond_16

    iget-object v1, p0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v1, v1, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    if-nez v1, :cond_17

    .line 215
    :cond_16
    :goto_16
    return-object p1

    .line 203
    :cond_17
    const/4 v1, 0x0

    move v3, v1

    move-object v2, p1

    :goto_1a
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v3, v1, :cond_43

    .line 204
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;

    .line 205
    iget-object v4, p0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v4, v4, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v4, v4, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-virtual {v1, v4, v5, p1}, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->of(JLcom/isaigu/gymapp/bean/TrainProgram;)Z

    move-result v4

    if-eqz v4, :cond_3f

    .line 206
    if-ne v2, p1, :cond_3c

    .line 207
    invoke-static {p1}, Lcom/isaigu/gymapp/utils/BeanUtils;->cloneObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/bean/TrainProgram;

    .line 208
    if-eqz v2, :cond_16

    .line 212
    :cond_3c
    invoke-static {v2, v1}, Lcom/isaigu/gymapp/wearable/DayAdapt;->restore(Lcom/isaigu/gymapp/bean/TrainProgram;Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;)Z

    .line 203
    :cond_3f
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_1a

    :cond_43
    move-object p1, v2

    .line 215
    goto :goto_16
.end method

.method static clean(JLcom/isaigu/gymapp/wearable/NextPlan$Snap;)V
    .registers 13

    .prologue
    const/4 v9, 0x3

    const/4 v8, 0x1

    const/4 v3, 0x0

    .line 220
    sget-object v0, Lcom/isaigu/gymapp/wearable/DayAdapt;->RECS:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    move v2, v3

    .line 221
    :goto_1a
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_d

    .line 222
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;

    .line 223
    iget-wide v6, v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->user:J

    cmp-long v5, v6, p0

    if-nez v5, :cond_3c

    iget v5, v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->mode:I

    iget v6, p2, Lcom/isaigu/gymapp/wearable/NextPlan$Snap;->type:I

    if-ne v5, v6, :cond_3c

    iget-object v5, v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->program:Ljava/lang/String;

    iget-object v6, p2, Lcom/isaigu/gymapp/wearable/NextPlan$Snap;->program:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_40

    .line 221
    :cond_3c
    :goto_3c
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_1a

    .line 226
    :cond_40
    iget-object v5, v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->on:[Z

    aget-boolean v5, v5, v3

    if-eqz v5, :cond_54

    iget v5, p2, Lcom/isaigu/gymapp/wearable/NextPlan$Snap;->off:I

    iget-object v6, v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->written:[I

    aget v6, v6, v3

    if-ne v5, v6, :cond_54

    .line 227
    iget-object v5, v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->base:[I

    aget v5, v5, v3

    iput v5, p2, Lcom/isaigu/gymapp/wearable/NextPlan$Snap;->off:I

    .line 229
    :cond_54
    iget-object v5, v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->on:[Z

    aget-boolean v5, v5, v8

    if-eqz v5, :cond_68

    iget v5, p2, Lcom/isaigu/gymapp/wearable/NextPlan$Snap;->hz:I

    iget-object v6, v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->written:[I

    aget v6, v6, v8

    if-ne v5, v6, :cond_68

    .line 230
    iget-object v5, v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->base:[I

    aget v5, v5, v8

    iput v5, p2, Lcom/isaigu/gymapp/wearable/NextPlan$Snap;->hz:I

    .line 232
    :cond_68
    iget-object v5, v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->on:[Z

    aget-boolean v5, v5, v9

    if-eqz v5, :cond_3c

    iget v5, p2, Lcom/isaigu/gymapp/wearable/NextPlan$Snap;->on:I

    iget-object v6, v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->written:[I

    aget v6, v6, v9

    if-ne v5, v6, :cond_3c

    .line 233
    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->base:[I

    aget v1, v1, v9

    iput v1, p2, Lcom/isaigu/gymapp/wearable/NextPlan$Snap;->on:I

    goto :goto_3c

    .line 237
    :cond_7d
    return-void
.end method

.method static eased(Lcom/isaigu/gymapp/train/model/TrainItem;I)Z
    .registers 4

    .prologue
    .line 94
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/DayAdapt;->rec(Lcom/isaigu/gymapp/train/model/TrainItem;)Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;

    move-result-object v0

    .line 95
    if-eqz v0, :cond_22

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->on:[Z

    aget-boolean v1, v1, p1

    if-eqz v1, :cond_22

    iget-object v1, p0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v1, v1, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainProgram:Lcom/isaigu/gymapp/bean/TrainProgram;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bean/TrainProgram;->matchProgram()Lcom/isaigu/gymapp/bean/ProgramDataBean;

    move-result-object v1

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/DayAdapt;->values(Lcom/isaigu/gymapp/bean/ProgramDataBean;)[I

    move-result-object v1

    aget v1, v1, p1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->written:[I

    aget v0, v0, p1

    if-ne v1, v0, :cond_22

    const/4 v0, 0x1

    :goto_21
    return v0

    :cond_22
    const/4 v0, 0x0

    goto :goto_21
.end method

.method private static put(Lcom/isaigu/gymapp/bean/ProgramDataBean;II)V
    .registers 4

    .prologue
    .line 56
    if-nez p1, :cond_5

    .line 57
    iput p2, p0, Lcom/isaigu/gymapp/bean/ProgramDataBean;->pulsePause:I

    .line 65
    :cond_4
    :goto_4
    return-void

    .line 58
    :cond_5
    const/4 v0, 0x1

    if-ne p1, v0, :cond_b

    .line 59
    iput p2, p0, Lcom/isaigu/gymapp/bean/ProgramDataBean;->hz:I

    goto :goto_4

    .line 60
    :cond_b
    const/4 v0, 0x2

    if-ne p1, v0, :cond_11

    .line 61
    iput p2, p0, Lcom/isaigu/gymapp/bean/ProgramDataBean;->inputRamp:I

    goto :goto_4

    .line 62
    :cond_11
    const/4 v0, 0x3

    if-ne p1, v0, :cond_4

    .line 63
    iput p2, p0, Lcom/isaigu/gymapp/bean/ProgramDataBean;->pulseContinue:I

    goto :goto_4
.end method

.method static rec(Lcom/isaigu/gymapp/train/model/TrainItem;)Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;
    .registers 9

    .prologue
    const/4 v2, 0x0

    .line 69
    if-eqz p0, :cond_40

    iget-object v0, p0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    if-eqz v0, :cond_40

    iget-object v0, p0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v0, v0, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainProgram:Lcom/isaigu/gymapp/bean/TrainProgram;

    move-object v4, v0

    .line 70
    :goto_c
    if-eqz v4, :cond_42

    iget-object v0, p0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v0, v0, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    if-eqz v0, :cond_42

    sget-object v0, Lcom/isaigu/gymapp/wearable/DayAdapt;->RECS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    move-object v1, v0

    .line 71
    :goto_1d
    const/4 v0, 0x0

    move v3, v0

    :goto_1f
    if-eqz v1, :cond_48

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_48

    .line 72
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;

    .line 73
    iget v5, v0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->mode:I

    iget v6, v4, Lcom/isaigu/gymapp/bean/TrainProgram;->useType:I

    if-ne v5, v6, :cond_44

    iget-object v5, p0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v5, v5, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v6, v5, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-virtual {v0, v6, v7, v4}, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->of(JLcom/isaigu/gymapp/bean/TrainProgram;)Z

    move-result v5

    if-eqz v5, :cond_44

    .line 77
    :goto_3f
    return-object v0

    :cond_40
    move-object v4, v2

    .line 69
    goto :goto_c

    :cond_42
    move-object v1, v2

    .line 70
    goto :goto_1d

    .line 71
    :cond_44
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1f

    :cond_48
    move-object v0, v2

    .line 77
    goto :goto_3f
.end method

.method private static restore(Lcom/isaigu/gymapp/bean/TrainProgram;Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;)Z
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 147
    iget v0, p1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->mode:I

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/wearable/ProgramFit;->bean(Lcom/isaigu/gymapp/bean/TrainProgram;I)Lcom/isaigu/gymapp/bean/ProgramDataBean;

    move-result-object v3

    .line 148
    if-nez v3, :cond_b

    move v0, v1

    .line 159
    :cond_a
    return v0

    .line 151
    :cond_b
    invoke-static {v3}, Lcom/isaigu/gymapp/wearable/DayAdapt;->values(Lcom/isaigu/gymapp/bean/ProgramDataBean;)[I

    move-result-object v4

    move v2, v1

    move v0, v1

    .line 153
    :goto_11
    const/4 v1, 0x4

    if-ge v2, v1, :cond_a

    .line 154
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->on:[Z

    aget-boolean v1, v1, v2

    if-eqz v1, :cond_2a

    aget v1, v4, v2

    iget-object v5, p1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->written:[I

    aget v5, v5, v2

    if-ne v1, v5, :cond_2a

    .line 155
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->base:[I

    aget v0, v0, v2

    invoke-static {v3, v2, v0}, Lcom/isaigu/gymapp/wearable/DayAdapt;->put(Lcom/isaigu/gymapp/bean/ProgramDataBean;II)V

    .line 156
    const/4 v0, 0x1

    .line 153
    :cond_2a
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_11
.end method

.method static tick(Lcom/isaigu/gymapp/train/model/TrainItem;)V
    .registers 13

    .prologue
    const/4 v3, 0x0

    .line 164
    sget-object v0, Lcom/isaigu/gymapp/wearable/DayAdapt;->RECS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 165
    if-eqz v0, :cond_11

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 194
    :cond_11
    :goto_11
    return-void

    .line 169
    :cond_12
    :try_start_12
    iget-object v1, p0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    if-eqz v1, :cond_62

    iget-object v1, p0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v1, v1, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainProgram:Lcom/isaigu/gymapp/bean/TrainProgram;

    move-object v6, v1

    .line 170
    :goto_1b
    iget-object v1, p0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    if-eqz v1, :cond_65

    iget-object v1, p0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v1, v1, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    if-eqz v1, :cond_65

    iget-object v1, p0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v1, v1, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v4, v1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    .line 172
    :goto_2b
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move v1, v3

    :cond_30
    :goto_30
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8a

    .line 173
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;

    .line 174
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    iget-wide v10, v0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->at:J

    sub-long/2addr v8, v10

    const-wide/32 v10, 0x2932e00

    cmp-long v2, v8, v10

    if-lez v2, :cond_68

    const/4 v2, 0x1

    .line 175
    :goto_4b
    invoke-virtual {v0, v4, v5, v6}, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->of(JLcom/isaigu/gymapp/bean/TrainProgram;)Z

    move-result v8

    if-eqz v8, :cond_6a

    if-nez v2, :cond_6a

    .line 176
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v2, v0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->where:Ljava/lang/ref/WeakReference;
    :try_end_5a
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_5a} :catch_5b

    goto :goto_30

    .line 191
    :catch_5b
    move-exception v0

    .line 192
    const-string v1, "DayAdapt.tick"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_11

    .line 169
    :cond_62
    const/4 v1, 0x0

    move-object v6, v1

    goto :goto_1b

    .line 170
    :cond_65
    const-wide/high16 v4, -0x8000000000000000L

    goto :goto_2b

    :cond_68
    move v2, v3

    .line 174
    goto :goto_4b

    .line 179
    :cond_6a
    :try_start_6a
    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->user:J

    cmp-long v8, v8, v4

    if-nez v8, :cond_72

    if-eqz v2, :cond_30

    .line 183
    :cond_72
    if-eqz v6, :cond_90

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->where:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_90

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->where:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v6, :cond_90

    .line 184
    invoke-static {v6, v0}, Lcom/isaigu/gymapp/wearable/DayAdapt;->restore(Lcom/isaigu/gymapp/bean/TrainProgram;Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;)Z

    move-result v0

    or-int/2addr v0, v1

    .line 186
    :goto_85
    invoke-interface {v7}, Ljava/util/Iterator;->remove()V

    move v1, v0

    .line 187
    goto :goto_30

    .line 188
    :cond_8a
    if-eqz v1, :cond_11

    .line 189
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/DoubleImpulse;->changed(Lcom/isaigu/gymapp/train/model/TrainItem;)V
    :try_end_8f
    .catch Ljava/lang/Throwable; {:try_start_6a .. :try_end_8f} :catch_5b

    goto :goto_11

    :cond_90
    move v0, v1

    goto :goto_85
.end method

.method static undo(Lcom/isaigu/gymapp/train/model/TrainItem;)V
    .registers 3

    .prologue
    .line 137
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/DayAdapt;->rec(Lcom/isaigu/gymapp/train/model/TrainItem;)Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;

    move-result-object v1

    .line 138
    if-eqz v1, :cond_1b

    .line 139
    iget-object v0, p0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v0, v0, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainProgram:Lcom/isaigu/gymapp/bean/TrainProgram;

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayAdapt;->restore(Lcom/isaigu/gymapp/bean/TrainProgram;Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;)Z

    .line 140
    sget-object v0, Lcom/isaigu/gymapp/wearable/DayAdapt;->RECS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 141
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/DoubleImpulse;->changed(Lcom/isaigu/gymapp/train/model/TrainItem;)V

    .line 143
    :cond_1b
    return-void
.end method

.method static values(Lcom/isaigu/gymapp/bean/ProgramDataBean;)[I
    .registers 4

    .prologue
    .line 52
    const/4 v0, 0x4

    new-array v0, v0, [I

    const/4 v1, 0x0

    iget v2, p0, Lcom/isaigu/gymapp/bean/ProgramDataBean;->pulsePause:I

    aput v2, v0, v1

    const/4 v1, 0x1

    iget v2, p0, Lcom/isaigu/gymapp/bean/ProgramDataBean;->hz:I

    aput v2, v0, v1

    const/4 v1, 0x2

    iget v2, p0, Lcom/isaigu/gymapp/bean/ProgramDataBean;->inputRamp:I

    aput v2, v0, v1

    const/4 v1, 0x3

    iget v2, p0, Lcom/isaigu/gymapp/bean/ProgramDataBean;->pulseContinue:I

    aput v2, v0, v1

    return-object v0
.end method
