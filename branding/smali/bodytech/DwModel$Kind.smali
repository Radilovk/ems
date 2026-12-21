.class public final Lcom/isaigu/gymapp/bodytech/DwModel$Kind;
.super Ljava/lang/Object;
.source "DwModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Kind"
.end annotation


# instance fields
.field public final burstHz:I

.field public final burstMs:I

.field public final carrier:I

.field public final color:I

.field public final cue:Z

.field public final feel:Ljava/lang/String;

.field public final id:I

.field public final level:I

.field public final mode:I

.field public final name:Ljava/lang/String;

.field public final offS:F

.field public final onS:F

.field public final rampS:F

.field public final us:I

.field public final why:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFFFIIIZ)V
    .registers 16

    .prologue
    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iput p1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    .line 100
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->name:Ljava/lang/String;

    .line 101
    iput-object p3, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->feel:Ljava/lang/String;

    .line 102
    iput-object p4, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->why:Ljava/lang/String;

    .line 103
    iput p5, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->carrier:I

    .line 104
    iput p6, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->us:I

    .line 105
    iput p7, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->burstHz:I

    .line 106
    iput p8, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->burstMs:I

    .line 107
    iput p9, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->onS:F

    .line 108
    iput p10, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->offS:F

    .line 109
    iput p11, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->rampS:F

    .line 110
    iput p12, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->mode:I

    .line 111
    iput p13, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->level:I

    .line 112
    iput p14, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    .line 113
    iput-boolean p15, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->cue:Z

    .line 114
    return-void
.end method


# virtual methods
.method public burst()[I
    .registers 5

    .prologue
    .line 118
    const/16 v0, 0x3e8

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->burstHz:I

    div-int/2addr v0, v1

    .line 119
    const/4 v1, 0x2

    new-array v1, v1, [I

    const/4 v2, 0x0

    iget v3, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->burstMs:I

    aput v3, v1, v2

    const/4 v2, 0x1

    iget v3, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->burstMs:I

    sub-int/2addr v0, v3

    aput v0, v1, v2

    return-object v1
.end method

.method public motor()Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 129
    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    if-eq v1, v0, :cond_14

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_14

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    const/4 v2, 0x6

    if-eq v1, v2, :cond_14

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    const/4 v2, 0x7

    if-ne v1, v2, :cond_15

    :cond_14
    :goto_14
    return v0

    :cond_15
    const/4 v0, 0x0

    goto :goto_14
.end method

.method public pulses()I
    .registers 4

    .prologue
    .line 124
    const/4 v0, 0x1

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->burstMs:I

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->carrier:I

    mul-int/2addr v1, v2

    div-int/lit16 v1, v1, 0x3e8

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public rhythm()Ljava/lang/String;
    .registers 3

    .prologue
    .line 142
    const/4 v0, 0x3

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->rhythm(IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public rhythm(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 146
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->rhythm(IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public rhythm(IZ)Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    .line 151
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    invoke-static {v0, p2}, Lcom/isaigu/gymapp/bodytech/DwModel;->env(IZ)[F

    move-result-object v1

    .line 152
    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/DwModel;->on([F)F

    move-result v2

    .line 153
    if-eqz p2, :cond_67

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u2191"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v3, 0x0

    aget v3, v1, v3

    invoke-static {v3}, Lcom/isaigu/gymapp/bodytech/DwModel;->fmt(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v3, v1, v4

    invoke-static {v3}, Lcom/isaigu/gymapp/bodytech/DwModel;->fmt(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u0441 \u00b7 \u2193"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v3, v1, v5

    invoke-static {v3}, Lcom/isaigu/gymapp/bodytech/DwModel;->fmt(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 154
    :goto_49
    iget v3, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->mode:I

    if-ne v3, v4, :cond_7f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0432\u044a\u043b\u043d\u0430 \u043e\u0442 \u043f\u0440\u0430\u0441\u0446\u0438\u0442\u0435 \u043d\u0430\u0433\u043e\u0440\u0435, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u043d\u0430 \u0437\u043e\u043d\u0430"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 157
    :goto_66
    return-object v0

    .line 153
    :cond_67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/DwModel;->fmt(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u0441"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_49

    .line 155
    :cond_7f
    iget v3, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->mode:I

    if-ne v3, v5, :cond_9c

    if-gt p1, v4, :cond_88

    const-string v0, "\u043d\u0435\u043f\u0440\u0435\u043a\u044a\u0441\u043d\u0430\u0442 \u0440\u0438\u0442\u044a\u043c"

    goto :goto_66

    :cond_88
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u043d\u0430 \u0437\u043e\u043d\u0430, \u0440\u0435\u0434\u0443\u0432\u0430\u0442 \u0441\u0435"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_66

    .line 156
    :cond_9c
    iget-boolean v3, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->cue:Z

    if-eqz v3, :cond_cf

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u0441\u0442\u044f\u0433\u0430\u043d\u0435 \u00b7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v1, v1, v6

    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/DwModel;->fmt(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0441 \u043f\u043e\u0447\u0438\u0432\u043a\u0430"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-le p1, v4, :cond_cc

    const-string v0, " \u00b7 \u043f\u043e 3 \u043d\u0430 \u0437\u043e\u043d\u0430"

    :goto_c3
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_66

    :cond_cc
    const-string v0, ""

    goto :goto_c3

    .line 157
    :cond_cf
    if-gt p1, v4, :cond_f6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 \u043f\u043e\u0447\u0438\u0432\u043a\u0430 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v1, v1, v6

    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/DwModel;->fmt(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0441"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_66

    .line 158
    :cond_f6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u043d\u0430 \u0437\u043e\u043d\u0430 \u00b7 \u043f\u043e\u0447\u0438\u0432\u043a\u0430 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    invoke-static {v1, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwModel;->cycle(IIZ)D

    move-result-wide v4

    float-to-double v2, v2

    sub-double v2, v4, v2

    double-to-float v1, v2

    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/DwModel;->fmt(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0441"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_66
.end method

.method public spec()Ljava/lang/String;
    .registers 7

    .prologue
    .line 135
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->carrier:I

    const/16 v1, 0x3e8

    if-lt v0, v1, :cond_6b

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->carrier:I

    rem-int/lit16 v0, v0, 0x3e8

    if-nez v0, :cond_4f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->carrier:I

    div-int/lit16 v1, v1, 0x3e8

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00a0kHz"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 137
    :goto_23
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->burstHz:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00a0Hz\u00a0\u00d7\u00a0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->burstMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00a0ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 135
    :cond_4f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->carrier:I

    div-int/lit8 v1, v1, 0x64

    int-to-double v2, v1

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    div-double/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00a0kHz"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_23

    .line 136
    :cond_6b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->carrier:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00a0Hz"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_23
.end method
