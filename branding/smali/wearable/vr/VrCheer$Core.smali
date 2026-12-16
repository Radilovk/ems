.class final Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;
.super Ljava/lang/Object;
.source "VrCheer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrCheer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Core"
.end annotation


# instance fields
.field private active:Z

.field private lastKcal:D

.field private lastNoteMs:J

.field private lastRiseMs:J

.field private lastWalkKm:D

.field private lastWalkMs:J

.field private next:I

.field private notes:I

.field private summed:Z


# direct methods
.method constructor <init>()V
    .registers 3

    .prologue
    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastKcal:D

    .line 68
    const/4 v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->next:I

    .line 69
    const-wide/32 v0, -0xea60

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastNoteMs:J

    return-void
.end method


# virtual methods
.method end(D)Ljava/lang/String;
    .registers 12

    .prologue
    const/4 v0, 0x0

    .line 117
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->active:Z

    if-eqz v1, :cond_11

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->summed:Z

    if-nez v1, :cond_11

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastKcal:D

    const-wide/high16 v4, 0x403e000000000000L    # 30.0

    cmpg-double v1, v2, v4

    if-gez v1, :cond_15

    .line 118
    :cond_11
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->active:Z

    .line 119
    const/4 v0, 0x0

    .line 131
    :cond_14
    :goto_14
    return-object v0

    .line 121
    :cond_15
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->summed:Z

    .line 122
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->active:Z

    .line 123
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastKcal:D

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v2, v2

    .line 125
    :goto_21
    add-int/lit8 v1, v0, 0x1

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->milestone(I)I

    move-result v1

    int-to-double v4, v1

    iget-wide v6, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastKcal:D

    cmpg-double v1, v4, v6

    if-gtz v1, :cond_31

    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 126
    :cond_31
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0414\u043d\u0435\u0441: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " kcal \ud83d\udd25"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 127
    if-lez v0, :cond_bd

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u2014 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->milestone(I)I

    move-result v1

    if-ge v1, v2, :cond_ba

    const-string v1, "\u043f\u043e\u0432\u0435\u0447\u0435 \u043e\u0442 "

    :goto_63
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->sweet(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, " \ud83c\udf6a"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, " \ud83c\udf6b"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, " \ud83c\udf55"

    const-string v3, ""

    .line 128
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 129
    :goto_8b
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastKcal:D

    invoke-static {v2, v3, p1, p2}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->walkKm(DD)D

    move-result-wide v2

    .line 130
    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    cmpl-double v1, v2, v4

    if-ltz v1, :cond_14

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", \u043a\u043e\u043b\u043a\u043e\u0442\u043e "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->km(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0445\u043e\u0434\u0435\u043d\u0435"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_14

    .line 127
    :cond_ba
    const-string v1, ""

    goto :goto_63

    :cond_bd
    move-object v0, v1

    goto :goto_8b
.end method

.method reset()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 135
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastKcal:D

    .line 136
    const/4 v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->next:I

    .line 137
    const-wide/32 v0, -0xea60

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastNoteMs:J

    .line 138
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastWalkMs:J

    .line 139
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastWalkKm:D

    .line 140
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->active:Z

    .line 141
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->summed:Z

    .line 142
    iput v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->notes:I

    .line 143
    return-void
.end method

.method step(JDDZ)Ljava/lang/String;
    .registers 17

    .prologue
    const/4 v0, 0x0

    const-wide/16 v6, 0x0

    const/4 v1, 0x0

    .line 82
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastKcal:D

    cmpl-double v2, v2, v6

    if-ltz v2, :cond_16

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastKcal:D

    const-wide/high16 v4, 0x4014000000000000L    # 5.0

    sub-double/2addr v2, v4

    cmpg-double v2, p3, v2

    if-gez v2, :cond_16

    .line 83
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->reset()V

    .line 85
    :cond_16
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastKcal:D

    const-wide v4, 0x3fa999999999999aL    # 0.05

    add-double/2addr v2, v4

    cmpl-double v2, p3, v2

    if-lez v2, :cond_2f

    .line 86
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastKcal:D

    cmpl-double v2, v2, v6

    if-ltz v2, :cond_2d

    .line 87
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->active:Z

    .line 88
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->summed:Z

    .line 90
    :cond_2d
    iput-wide p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastRiseMs:J

    .line 92
    :cond_2f
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastKcal:D

    invoke-static {v2, v3, p3, p4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastKcal:D

    .line 93
    if-nez p7, :cond_3b

    move-object v0, v1

    .line 112
    :goto_3a
    return-object v0

    .line 94
    :cond_3b
    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->active:Z

    if-eqz v2, :cond_4f

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastRiseMs:J

    sub-long v2, p1, v2

    const-wide/32 v4, 0x15f90

    cmp-long v2, v2, v4

    if-lez v2, :cond_4f

    invoke-virtual {p0, p5, p6}, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->end(D)Ljava/lang/String;

    move-result-object v0

    goto :goto_3a

    .line 95
    :cond_4f
    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->active:Z

    if-eqz v2, :cond_5e

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastNoteMs:J

    sub-long v2, p1, v2

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-gez v2, :cond_60

    :cond_5e
    move-object v0, v1

    goto :goto_3a

    .line 97
    :cond_60
    :goto_60
    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->next:I

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->milestone(I)I

    move-result v2

    int-to-double v2, v2

    cmpg-double v2, v2, p3

    if-gtz v2, :cond_74

    .line 98
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->next:I

    .line 99
    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->next:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->next:I

    goto :goto_60

    .line 101
    :cond_74
    if-lez v0, :cond_ba

    .line 102
    iput-wide p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastNoteMs:J

    .line 103
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCheer;->OPEN:[Ljava/lang/String;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->access$000()[Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->notes:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->notes:I

    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCheer;->OPEN:[Ljava/lang/String;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->access$000()[Ljava/lang/String;

    move-result-object v4

    array-length v4, v4

    rem-int/2addr v3, v4

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->milestone(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " kcal ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->sweet(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3a

    .line 105
    :cond_ba
    invoke-static {p3, p4, p5, p6}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->walkKm(DD)D

    move-result-wide v2

    .line 106
    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    cmpl-double v0, v2, v4

    if-ltz v0, :cond_105

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastWalkKm:D

    cmpl-double v0, v2, v4

    if-lez v0, :cond_105

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastWalkMs:J

    sub-long v4, p1, v4

    const-wide/32 v6, 0x3a980

    cmp-long v0, v4, v6

    if-ltz v0, :cond_105

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastNoteMs:J

    sub-long v4, p1, v4

    const-wide/32 v6, 0x1d4c0

    cmp-long v0, v4, v6

    if-ltz v0, :cond_105

    .line 107
    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastWalkKm:D

    .line 108
    iput-wide p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastWalkMs:J

    .line 109
    iput-wide p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCheer$Core;->lastNoteMs:J

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0414\u043e \u0442\u0443\u043a \u2014 \u043a\u043e\u043b\u043a\u043e\u0442\u043e "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrCheer;->km(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0445\u043e\u0434\u0435\u043d\u0435 \ud83d\udeb6"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_3a

    :cond_105
    move-object v0, v1

    .line 112
    goto/16 :goto_3a
.end method
