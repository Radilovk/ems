.class final Lcom/isaigu/gymapp/bodytech/DwStore;
.super Ljava/lang/Object;
.source "DwStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/bodytech/DwStore$Entry;
    }
.end annotation


# static fields
.field static final DAY:J = 0x5265c00L

.field static final KEEP:I = 0x50

.field static final PREFS:Ljava/lang/String; = "xems_deepwave"


# instance fields
.field private final p:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 5

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "xems_deepwave"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    .line 24
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->init(Landroid/content/Context;)V

    .line 25
    return-void
.end method

.method private static line(JLjava/lang/String;I[I)Ljava/lang/String;
    .registers 9

    .prologue
    const/4 v1, 0x0

    const/16 v2, 0x7c

    .line 101
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 102
    invoke-virtual {v3, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v2, v1

    .line 103
    :goto_20
    const/4 v0, 0x5

    if-ge v2, v0, :cond_3a

    .line 104
    if-lez v2, :cond_2a

    const/16 v0, 0x2c

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 105
    :cond_2a
    if-eqz p4, :cond_38

    array-length v0, p4

    if-ge v2, v0, :cond_38

    aget v0, p4, v2

    :goto_31
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 103
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_20

    :cond_38
    move v0, v1

    .line 105
    goto :goto_31

    .line 107
    :cond_3a
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method contraAt(J)J
    .registers 8

    .prologue
    .line 154
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "contra:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method contraOk(J)Z
    .registers 10

    .prologue
    const/4 v0, 0x0

    const-wide/16 v4, 0x0

    .line 148
    cmp-long v1, p1, v4

    if-gtz v1, :cond_8

    .line 150
    :cond_7
    :goto_7
    return v0

    .line 149
    :cond_8
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "contra:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    .line 150
    cmp-long v1, v2, v4

    if-lez v1, :cond_7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long v2, v4, v2

    const-wide v4, 0x1cf7c5800L

    cmp-long v1, v2, v4

    if-gez v1, :cond_7

    const/4 v0, 0x1

    goto :goto_7
.end method

.method count(JLjava/lang/String;)I
    .registers 7

    .prologue
    .line 112
    const/4 v0, 0x0

    .line 113
    invoke-virtual {p0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwStore;->sessions(J)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v1, v0

    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->prog:Ljava/lang/String;

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    add-int/lit8 v0, v1, 0x1

    :goto_20
    move v1, v0

    goto :goto_a

    .line 114
    :cond_22
    return v1

    :cond_23
    move v0, v1

    goto :goto_20
.end method

.method last(J)Lcom/isaigu/gymapp/bodytech/DwStore$Entry;
    .registers 6

    .prologue
    .line 118
    invoke-virtual {p0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwStore;->sessions(J)Ljava/util/List;

    move-result-object v0

    .line 119
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 v0, 0x0

    :goto_b
    return-object v0

    :cond_c
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;

    goto :goto_b
.end method

.method lastUse(J)J
    .registers 8

    .prologue
    .line 141
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "last:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method level(JII)I
    .registers 10

    .prologue
    const/4 v0, 0x0

    .line 46
    const-wide/16 v2, 0x0

    cmp-long v1, p1, v2

    if-gtz v1, :cond_8

    .line 47
    :goto_7
    return v0

    :cond_8
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "lv2:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_7
.end method

.method ongoing(J)Lcom/isaigu/gymapp/bodytech/DwModel$Program;
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 124
    invoke-virtual {p0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwStore;->last(J)Lcom/isaigu/gymapp/bodytech/DwStore$Entry;

    move-result-object v0

    .line 125
    if-nez v0, :cond_8

    .line 128
    :cond_7
    :goto_7
    return-object v1

    .line 126
    :cond_8
    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->prog:Ljava/lang/String;

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwModel;->byId(Ljava/lang/String;)Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    move-result-object v0

    .line 127
    if-eqz v0, :cond_7

    .line 128
    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {p0, p1, p2, v2}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v2

    iget v3, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-ge v2, v3, :cond_1c

    :goto_1a
    move-object v1, v0

    goto :goto_7

    :cond_1c
    move-object v0, v1

    goto :goto_1a
.end method

.method pauseMassage()Z
    .registers 4

    .prologue
    .line 201
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    const-string v1, "pause_massage"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method pausePct(J)I
    .registers 6

    .prologue
    .line 210
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pause_pct:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x32

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method ppCsection(J)Z
    .registers 6

    .prologue
    .line 170
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cs:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method ppWeeks(J)I
    .registers 10

    .prologue
    const-wide/16 v4, 0x0

    .line 164
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "birth:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 165
    cmp-long v2, v0, v4

    if-gtz v2, :cond_21

    const/4 v0, -0x1

    .line 166
    :goto_20
    return v0

    :cond_21
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long v0, v2, v0

    const-wide/32 v2, 0x240c8400

    div-long/2addr v0, v2

    long-to-int v0, v0

    goto :goto_20
.end method

.method readyAt(J)J
    .registers 10

    .prologue
    .line 133
    invoke-virtual {p0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwStore;->last(J)Lcom/isaigu/gymapp/bodytech/DwStore$Entry;

    move-result-object v1

    .line 134
    if-nez v1, :cond_9

    const-wide/16 v0, 0x0

    .line 137
    :goto_8
    return-wide v0

    .line 135
    :cond_9
    iget-object v0, v1, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->prog:Ljava/lang/String;

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwModel;->byId(Ljava/lang/String;)Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    move-result-object v0

    .line 136
    if-eqz v0, :cond_1e

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->gapH:I

    .line 137
    :goto_13
    iget-wide v2, v1, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->t:J

    int-to-long v0, v0

    const-wide/16 v4, 0xe10

    mul-long/2addr v0, v4

    const-wide/16 v4, 0x3e8

    mul-long/2addr v0, v4

    add-long/2addr v0, v2

    goto :goto_8

    .line 136
    :cond_1e
    const/16 v0, 0x30

    goto :goto_13
.end method

.method record(JLjava/lang/String;I[I)V
    .registers 15

    .prologue
    .line 88
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_7

    .line 98
    :goto_6
    return-void

    .line 89
    :cond_7
    invoke-virtual {p0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwStore;->sessions(J)Ljava/util/List;

    move-result-object v2

    .line 90
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 91
    const/4 v0, 0x0

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x4f

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v1, v0

    .line 92
    :goto_1c
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_41

    .line 93
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;

    .line 94
    iget-wide v4, v0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->t:J

    iget-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->prog:Ljava/lang/String;

    iget v7, v0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->minutes:I

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->levels:[I

    invoke-static {v4, v5, v6, v7, v0}, Lcom/isaigu/gymapp/bodytech/DwStore;->line(JLjava/lang/String;I[I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 92
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1c

    .line 96
    :cond_41
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1, p3, p4, p5}, Lcom/isaigu/gymapp/bodytech/DwStore;->line(JLjava/lang/String;I[I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "h:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "last:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_6
.end method

.method sessions(J)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/bodytech/DwStore$Entry;",
            ">;"
        }
    .end annotation

    .prologue
    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 59
    const-wide/16 v2, 0x0

    cmp-long v1, p1, v2

    if-gtz v1, :cond_c

    .line 84
    :cond_b
    return-object v0

    .line 60
    :cond_c
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "h:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 61
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v1, 0x0

    move v2, v1

    :goto_30
    if-ge v2, v4, :cond_b

    aget-object v1, v3, v2

    .line 62
    const-string v5, "\\|"

    invoke-virtual {v1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 63
    array-length v5, v1

    const/4 v6, 0x3

    if-ge v5, v6, :cond_42

    .line 61
    :goto_3e
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_30

    .line 65
    :cond_42
    :try_start_42
    new-instance v5, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;

    const/4 v6, 0x0

    aget-object v6, v1, v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    const/4 v8, 0x1

    aget-object v8, v1, v8

    const/4 v9, 0x2

    aget-object v9, v1, v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    invoke-direct {v5, v6, v7, v8, v9}, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;-><init>(JLjava/lang/String;I)V

    .line 66
    array-length v6, v1

    const/4 v7, 0x3

    if-le v6, v7, :cond_a2

    .line 67
    const/4 v6, 0x3

    aget-object v1, v1, v6

    const-string v6, ","

    invoke-virtual {v1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 68
    array-length v1, v6

    const/4 v7, 0x4

    if-ne v1, v7, :cond_a8

    .line 70
    const/4 v1, 0x1

    aget-object v1, v6, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v7, 0x2

    aget-object v7, v6, v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v7, 0x3

    aget-object v7, v6, v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 71
    iget-object v8, v5, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->levels:[I

    const/4 v9, 0x0

    const/4 v10, 0x0

    aget-object v6, v6, v10

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    aput v6, v8, v9

    .line 72
    iget-object v6, v5, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->levels:[I

    const/4 v8, 0x1

    aput v1, v6, v8

    .line 73
    iget-object v6, v5, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->levels:[I

    const/4 v8, 0x2

    aput v1, v6, v8

    .line 74
    iget-object v1, v5, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->levels:[I

    const/4 v6, 0x3

    aput v7, v1, v6

    .line 75
    iget-object v1, v5, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->levels:[I

    const/4 v6, 0x4

    aput v7, v1, v6

    .line 80
    :cond_a2
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    .line 81
    :catch_a6
    move-exception v1

    goto :goto_3e

    .line 77
    :cond_a8
    const/4 v1, 0x0

    :goto_a9
    const/4 v7, 0x5

    if-ge v1, v7, :cond_a2

    array-length v7, v6

    if-ge v1, v7, :cond_a2

    iget-object v7, v5, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->levels:[I

    aget-object v8, v6, v1

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    aput v8, v7, v1
    :try_end_b9
    .catch Ljava/lang/NumberFormatException; {:try_start_42 .. :try_end_b9} :catch_a6

    add-int/lit8 v1, v1, 0x1

    goto :goto_a9
.end method

.method setBirth(JIZ)V
    .registers 14

    .prologue
    .line 175
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_7

    .line 178
    :goto_6
    return-void

    .line 176
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "birth:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    mul-int/lit8 v4, p3, 0x7

    int-to-long v4, v4

    const-wide/32 v6, 0x5265c00

    mul-long/2addr v4, v6

    sub-long/2addr v2, v4

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cs:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 177
    invoke-interface {v0, v1, p4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_6
.end method

.method setContraOk(J)V
    .registers 8

    .prologue
    .line 158
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_7

    .line 160
    :goto_6
    return-void

    .line 159
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "contra:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_6
.end method

.method setCsection(JZ)V
    .registers 7

    .prologue
    .line 181
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_7

    .line 183
    :goto_6
    return-void

    .line 182
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cs:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_6
.end method

.method setLevel(JIII)V
    .registers 9

    .prologue
    .line 51
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_7

    .line 53
    :goto_6
    return-void

    .line 52
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "lv2:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_6
.end method

.method setPauseMassage(Z)V
    .registers 4

    .prologue
    .line 205
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pause_massage"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 206
    return-void
.end method

.method setPausePct(JI)V
    .registers 7

    .prologue
    .line 214
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pause_pct:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 215
    return-void
.end method

.method setSmooth(Z)V
    .registers 4

    .prologue
    .line 222
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "smooth"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 223
    return-void
.end method

.method smooth()Z
    .registers 4

    .prologue
    .line 218
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwStore;->p:Landroid/content/SharedPreferences;

    const-string v1, "smooth"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method wave()I
    .registers 2

    .prologue
    .line 192
    const/4 v0, 0x1

    return v0
.end method
