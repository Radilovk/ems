.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;
.super Ljava/lang/Object;
.source "BluetensMusic.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$ByStart;
    }
.end annotation


# static fields
.field static final AGC_DOWN_DB:F = 4.0f

.field static final AGC_HALF:I = 0x4b

.field static final AGC_RATIO:F = 3.0f

.field static final AGC_UP_DB:F = 15.0f

.field static final CHARGE_DB:F = 35.0f

.field static final FAINT_PW:I = 0x14

.field public static final FEEL_BEATS:I = 0x0

.field public static final FEEL_FULL:I = 0x1

.field static final FLOOR_DB:F = -30.0f

.field static final FUSED_PER_S:I = 0x12c

.field static final GATE_DB:F = -45.0f

.field public static final KIND_BASS:I = 0x0

.field public static final KIND_HIGH:I = 0x2

.field public static final KIND_LEAD:I = 0x4

.field public static final KIND_MELODY:I = 0x3

.field public static final KIND_MID:I = 0x1

.field public static final LEAD_MS:I = 0xbb8

.field public static final MAX_BYTES:I = 0x2ee0

.field static final MAX_GAP_MS:I = 0x4e20

.field static final MAX_SECTIONS:I = 0x3c

.field static final MAX_UNIT:I = 0x30

.field static final MIN_SAVE:I = 0xc

.field public static final PW_BASS:I = 0x118

.field public static final PW_HIGH:I = 0xa0

.field public static final PW_MAX:I = 0x118

.field public static final PW_MID:I = 0xe6

.field public static final PW_MIN:I = 0x28

.field public static final SECTION_BLOCKS:I = 0x12c

.field public static final WINDOW_MS:I = 0x14


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;Ljava/util/List;[III)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;",
            ">;[III)V"
        }
    .end annotation

    .prologue
    .line 515
    move v6, p3

    :goto_1
    add-int v0, p3, p4

    if-ge v6, v0, :cond_5b

    .line 516
    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 517
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->blocks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3a

    const/4 v1, 0x0

    .line 518
    :goto_14
    if-eqz v1, :cond_4b

    iget v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;->freq10:I

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    mul-int/lit8 v3, v3, 0xa

    if-ne v2, v3, :cond_4b

    iget v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;->cluster:I

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    if-ne v2, v3, :cond_4b

    iget v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;->impulse:I

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pw:I

    if-ne v2, v3, :cond_4b

    iget v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;->interval:I

    aget v3, p2, v6

    if-ne v2, v3, :cond_4b

    .line 520
    iget v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;->repeat:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;->repeat:I

    .line 515
    :goto_36
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_1

    .line 517
    :cond_3a
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->blocks:Ljava/util/List;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->blocks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    goto :goto_14

    .line 522
    :cond_4b
    const/4 v1, 0x1

    aget v2, p2, v6

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pw:I

    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    mul-int/lit8 v4, v4, 0xa

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    goto :goto_36

    .line 525
    :cond_5b
    return-void
.end method

.method public static analyse([F[F[FI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;
    .registers 6

    .prologue
    .line 129
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;-><init>()V

    .line 130
    invoke-static {p0, p3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->felt([FI)[F

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->felt:[F

    .line 131
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->rhythm:[F

    .line 132
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->tone:[F

    .line 133
    iput p3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->n:I

    .line 134
    invoke-static {p1, p3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->track([FI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->beat:Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;

    .line 135
    return-object v0
.end method

.method static avg([FIII)F
    .registers 10

    .prologue
    const/4 v1, 0x0

    const/4 v3, 0x0

    .line 428
    .line 430
    sub-int v0, p1, p2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v2, v3

    :goto_9
    add-int/lit8 v4, p3, -0x1

    add-int v5, p1, p2

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-gt v0, v4, :cond_1b

    .line 431
    aget v4, p0, v0

    add-float/2addr v2, v4

    .line 432
    add-int/lit8 v1, v1, 0x1

    .line 430
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 434
    :cond_1b
    if-lez v1, :cond_20

    int-to-float v0, v1

    div-float v3, v2, v0

    :cond_20
    return v3
.end method

.method static beat(IFFFI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;
    .registers 13

    .prologue
    const/4 v0, 0x5

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v1, 0x0

    const/4 v3, 0x3

    .line 385
    const v2, 0x3f51eb85    # 0.82f

    const v4, 0x3e3851ec    # 0.18f

    mul-float/2addr v4, p1

    add-float v5, v2, v4

    .line 386
    const v2, 0x3f0ccccd    # 0.55f

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_31

    move v4, v7

    .line 387
    :goto_16
    const v2, 0x3ec28f5c    # 0.38f

    cmpg-float v2, p3, v2

    if-gez v2, :cond_35

    .line 388
    const/16 v2, 0x32

    if-eqz v4, :cond_33

    :goto_21
    const/high16 v0, 0x438c0000    # 280.0f

    mul-float/2addr v0, p2

    mul-float/2addr v0, v5

    float-to-int v0, v0

    invoke-static {v0, p4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->quant(II)I

    move-result v4

    mul-float/2addr v5, p2

    move v0, p0

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->hit(IIIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v0

    .line 393
    :goto_30
    return-object v0

    :cond_31
    move v4, v1

    .line 386
    goto :goto_16

    :cond_33
    move v3, v6

    .line 388
    goto :goto_21

    .line 390
    :cond_35
    const v1, 0x3f333333    # 0.7f

    cmpg-float v1, p3, v1

    if-gez v1, :cond_52

    .line 391
    const/16 v2, 0x64

    if-eqz v4, :cond_41

    move v3, v0

    :cond_41
    const/high16 v0, 0x43660000    # 230.0f

    mul-float/2addr v0, p2

    mul-float/2addr v0, v5

    float-to-int v0, v0

    invoke-static {v0, p4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->quant(II)I

    move-result v4

    mul-float/2addr v5, p2

    move v0, p0

    move v1, v7

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->hit(IIIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v0

    goto :goto_30

    .line 393
    :cond_52
    const/16 v2, 0x3e8

    if-eqz v4, :cond_57

    move v3, v0

    :cond_57
    const/high16 v0, 0x43200000    # 160.0f

    mul-float/2addr v0, p2

    mul-float/2addr v0, v5

    float-to-int v0, v0

    invoke-static {v0, p4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->quant(II)I

    move-result v4

    mul-float/2addr v5, p2

    move v0, p0

    move v1, v6

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->hit(IIIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v0

    goto :goto_30
.end method

.method public static build([F[F[FII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;
    .registers 11

    .prologue
    const/4 v1, 0x0

    .line 140
    new-instance v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;

    const/16 v0, 0xbb8

    invoke-direct {v5, v0, v1, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;-><init>(III)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->build([F[F[FIILcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v0

    return-object v0
.end method

.method public static build([F[F[FIILcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;
    .registers 9

    .prologue
    .line 149
    invoke-static {p0, p1, p2, p3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->analyse([F[F[FI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    move-result-object v0

    .line 150
    const/4 v1, 0x0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v2

    invoke-static {v0, v1, v2, p4, p5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->part(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;IIILcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v0

    return-object v0
.end method

.method static cut(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;F)F
    .registers 7

    .prologue
    .line 235
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 236
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_b
    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 237
    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v4, 0x2

    if-gt v3, v4, :cond_b

    .line 238
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->weight(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 241
    :cond_28
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 242
    const/high16 v0, 0x3f800000    # 1.0f

    .line 246
    :goto_30
    return v0

    .line 244
    :cond_31
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 245
    const/4 v0, 0x0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 246
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const v1, 0x38d1b717    # 1.0E-4f

    add-float/2addr v0, v1

    goto :goto_30
.end method

.method public static felt([FI)[F
    .registers 16

    .prologue
    .line 180
    new-array v2, p1, [F

    .line 181
    const v0, 0x3f733333    # 0.95f

    invoke-static {p0, p1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->percentile([FIF)F

    move-result v4

    .line 182
    const/high16 v0, -0x3d4e0000    # -89.0f

    cmpg-float v0, v4, v0

    if-gtz v0, :cond_11

    move-object v0, v2

    .line 207
    :goto_10
    return-object v0

    .line 185
    :cond_11
    add-int/lit8 v0, p1, 0x1

    new-array v5, v0, [D

    .line 186
    add-int/lit8 v0, p1, 0x1

    new-array v6, v0, [I

    .line 187
    const/4 v0, 0x0

    move v3, v0

    :goto_1b
    if-ge v3, p1, :cond_46

    .line 188
    aget v0, p0, v3

    sub-float v1, v0, v4

    .line 189
    const/high16 v0, -0x3dcc0000    # -45.0f

    cmpl-float v0, v1, v0

    if-ltz v0, :cond_40

    const/4 v0, 0x1

    .line 190
    :goto_28
    add-int/lit8 v7, v3, 0x1

    aget-wide v8, v5, v3

    if-eqz v0, :cond_42

    :goto_2e
    float-to-double v10, v1

    add-double/2addr v8, v10

    aput-wide v8, v5, v7

    .line 191
    add-int/lit8 v1, v3, 0x1

    aget v7, v6, v3

    if-eqz v0, :cond_44

    const/4 v0, 0x1

    :goto_39
    add-int/2addr v0, v7

    aput v0, v6, v1

    .line 187
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1b

    .line 189
    :cond_40
    const/4 v0, 0x0

    goto :goto_28

    .line 190
    :cond_42
    const/4 v1, 0x0

    goto :goto_2e

    .line 191
    :cond_44
    const/4 v0, 0x0

    goto :goto_39

    .line 193
    :cond_46
    const/4 v0, 0x0

    move v3, v0

    :goto_48
    if-ge v3, p1, :cond_a4

    .line 194
    aget v0, p0, v3

    sub-float v1, v0, v4

    .line 195
    const/high16 v0, -0x3dcc0000    # -45.0f

    cmpg-float v0, v1, v0

    if-gez v0, :cond_58

    .line 193
    :goto_54
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_48

    .line 198
    :cond_58
    const/4 v0, 0x0

    add-int/lit8 v7, v3, -0x4b

    invoke-static {v0, v7}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 199
    add-int/lit8 v7, v3, 0x4b

    add-int/lit8 v7, v7, 0x1

    invoke-static {p1, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 200
    aget v8, v6, v7

    aget v9, v6, v0

    sub-int/2addr v8, v9

    .line 201
    if-lez v8, :cond_a2

    aget-wide v10, v5, v7

    aget-wide v12, v5, v0

    sub-double/2addr v10, v12

    int-to-double v8, v8

    div-double v8, v10, v8

    double-to-float v0, v8

    .line 202
    :goto_77
    neg-float v0, v0

    const v7, 0x3f2aaaaa

    mul-float/2addr v0, v7

    .line 203
    const/high16 v7, -0x3f800000    # -4.0f

    const/high16 v8, 0x41700000    # 15.0f

    invoke-static {v8, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 204
    const/high16 v7, -0x3e100000    # -30.0f

    const/4 v8, 0x0

    add-float/2addr v0, v1

    invoke-static {v8, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 205
    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    const/high16 v1, 0x420c0000    # 35.0f

    div-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v8, v9, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float v0, v0

    aput v0, v2, v3

    goto :goto_54

    :cond_a2
    move v0, v1

    .line 201
    goto :goto_77

    :cond_a4
    move-object v0, v2

    .line 207
    goto/16 :goto_10
.end method

.method static fit(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;I)V
    .registers 5

    .prologue
    .line 405
    const/16 v0, 0x3e8

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    div-int/2addr v0, v1

    .line 406
    const/4 v1, 0x1

    add-int/lit8 v2, p1, -0xa

    div-int v0, v2, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 407
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    if-le v1, v0, :cond_14

    .line 408
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    .line 410
    :cond_14
    return-void
.end method

.method static hit(IIIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;
    .registers 9

    .prologue
    .line 413
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;-><init>()V

    .line 414
    iput p0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    .line 415
    iput p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    .line 416
    iput p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    .line 417
    iput p3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    .line 418
    const/4 v1, 0x1

    const/16 v2, 0x118

    invoke-static {v2, p4}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pw:I

    .line 419
    iput p5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    .line 420
    return-object v0
.end method

.method public static lead(I)I
    .registers 2

    .prologue
    .line 228
    if-nez p0, :cond_5

    const/16 v0, 0x28

    :goto_4
    return v0

    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    const/16 v0, 0x1e

    goto :goto_4

    :cond_b
    const/4 v0, 0x3

    if-ne p0, v0, :cond_11

    const/16 v0, 0x14

    goto :goto_4

    :cond_11
    const/4 v0, 0x0

    goto :goto_4
.end method

.method static lok(Ljava/util/List;I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;",
            ">;I)",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;"
        }
    .end annotation

    .prologue
    .line 445
    new-instance v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    invoke-direct {v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;-><init>()V

    .line 446
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 448
    const/4 v0, 0x0

    move v6, v0

    :goto_c
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v6, v0, :cond_52

    .line 449
    invoke-interface {p0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 450
    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 451
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->ms()I

    move-result v0

    add-int/2addr v1, v0

    .line 452
    add-int/lit8 v0, v6, 0x1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_4c

    add-int/lit8 v0, v6, 0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    move v7, v0

    .line 453
    :goto_35
    add-int/lit16 v0, v1, 0x4e20

    :goto_37
    add-int/lit8 v1, v0, 0x1

    if-ge v1, v7, :cond_4e

    .line 454
    const/4 v1, 0x4

    const/16 v2, 0x3e8

    const/4 v3, 0x1

    const/16 v4, 0x14

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->hit(IIIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v1

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 453
    add-int/lit16 v0, v0, 0x4e20

    goto :goto_37

    :cond_4c
    move v7, p1

    .line 452
    goto :goto_35

    .line 448
    :cond_4e
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_c

    .line 457
    :cond_52
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    .line 458
    new-array v11, v10, [J

    .line 459
    new-array v12, v10, [I

    .line 460
    const/4 v0, 0x0

    move v2, v0

    :goto_5c
    if-ge v2, v10, :cond_a2

    .line 461
    invoke-interface {v9, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 462
    add-int/lit8 v1, v2, 0x1

    if-ge v1, v10, :cond_a0

    add-int/lit8 v1, v2, 0x1

    invoke-interface {v9, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    .line 463
    :goto_72
    const/4 v3, 0x0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    sub-int/2addr v1, v4

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->ms()I

    move-result v4

    sub-int/2addr v1, v4

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    aput v1, v12, v2

    .line 464
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    int-to-long v4, v1

    const-wide/16 v6, 0x40

    mul-long/2addr v4, v6

    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    int-to-long v6, v1

    add-long/2addr v4, v6

    const-wide/16 v6, 0x200

    mul-long/2addr v4, v6

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pw:I

    int-to-long v0, v0

    add-long/2addr v0, v4

    const-wide/32 v4, 0x10000

    mul-long/2addr v0, v4

    aget v3, v12, v2

    int-to-long v4, v3

    add-long/2addr v0, v4

    aput-wide v0, v11, v2

    .line 460
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_5c

    :cond_a0
    move v1, p1

    .line 462
    goto :goto_72

    .line 466
    :cond_a2
    const/4 v0, 0x0

    .line 467
    const/4 v1, 0x0

    move v7, v1

    .line 468
    :goto_a5
    if-ge v7, v10, :cond_109

    .line 469
    const/4 v5, 0x0

    .line 470
    const/4 v4, 0x0

    .line 471
    const/4 v2, 0x0

    .line 472
    iget-object v1, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->sections:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v3, 0x3a

    if-ge v1, v3, :cond_df

    .line 473
    const/4 v6, 0x2

    :goto_b5
    const/16 v1, 0x30

    if-gt v6, v1, :cond_df

    mul-int/lit8 v1, v6, 0x2

    add-int/2addr v1, v7

    if-gt v1, v10, :cond_df

    .line 474
    const/4 v3, 0x1

    .line 475
    :goto_bf
    add-int/lit8 v1, v3, 0x1

    mul-int/2addr v1, v6

    add-int/2addr v1, v7

    if-gt v1, v10, :cond_d1

    mul-int v1, v3, v6

    add-int/2addr v1, v7

    invoke-static {v11, v7, v1, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->same([JIII)Z

    move-result v1

    if-eqz v1, :cond_d1

    .line 476
    add-int/lit8 v3, v3, 0x1

    goto :goto_bf

    .line 478
    :cond_d1
    add-int/lit8 v1, v3, -0x1

    mul-int/2addr v1, v6

    .line 479
    const/4 v13, 0x2

    if-lt v3, v13, :cond_10a

    if-le v1, v2, :cond_10a

    move v5, v6

    .line 473
    :goto_da
    add-int/lit8 v6, v6, 0x1

    move v2, v1

    move v4, v3

    goto :goto_b5

    .line 486
    :cond_df
    const/16 v1, 0xc

    if-lt v2, v1, :cond_f0

    .line 487
    invoke-virtual {v8, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 488
    invoke-static {v0, v9, v12, v7, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;Ljava/util/List;[III)V

    .line 489
    const/4 v0, 0x0

    .line 490
    mul-int v1, v5, v4

    add-int/2addr v1, v7

    move v7, v1

    .line 491
    goto :goto_a5

    .line 493
    :cond_f0
    if-eqz v0, :cond_fc

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->blocks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x12c

    if-lt v1, v2, :cond_101

    .line 494
    :cond_fc
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 496
    :cond_101
    const/4 v1, 0x1

    invoke-static {v0, v9, v12, v7, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;Ljava/util/List;[III)V

    .line 497
    add-int/lit8 v1, v7, 0x1

    move v7, v1

    .line 498
    goto :goto_a5

    .line 499
    :cond_109
    return-object v8

    :cond_10a
    move v1, v2

    move v3, v4

    goto :goto_da
.end method

.method public static part(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;IIILcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;
    .registers 15

    .prologue
    const/16 v9, 0x2ee0

    const/4 v8, 0x3

    const/4 v7, 0x0

    .line 158
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->n:I

    add-int/lit8 v0, v0, -0x1

    div-int/lit8 v1, p1, 0x14

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 159
    add-int/lit8 v0, v1, 0x1

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->n:I

    add-int/lit8 v3, p2, 0x14

    add-int/lit8 v3, v3, -0x1

    div-int/lit8 v3, v3, 0x14

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 160
    const/4 v0, 0x0

    move v4, v7

    .line 161
    :goto_26
    if-gt v4, v8, :cond_3c

    .line 162
    const/4 v5, 0x0

    move-object v0, p0

    move v3, p3

    move-object v6, p4

    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->render(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;IIIIFLcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v0

    .line 163
    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-gt v3, v9, :cond_39

    .line 173
    :cond_38
    return-object v0

    .line 161
    :cond_39
    add-int/lit8 v4, v4, 0x1

    goto :goto_26

    .line 168
    :cond_3c
    :goto_3c
    const/16 v3, 0xc

    if-ge v7, v3, :cond_38

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v9, :cond_38

    .line 169
    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x4628c000    # 10800.0f

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->text:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->cut(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;F)F

    move-result v5

    move-object v0, p0

    move v3, p3

    move v4, v8

    move-object v6, p4

    .line 170
    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->render(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;IIIIFLcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v0

    .line 171
    const/4 v3, 0x4

    iput v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->coarse:I

    .line 168
    add-int/lit8 v3, v7, 0x1

    move v7, v3

    goto :goto_3c
.end method

.method static percentile([FIF)F
    .registers 10

    .prologue
    const/high16 v2, -0x3d4c0000    # -90.0f

    const/4 v4, 0x0

    .line 212
    new-array v5, p1, [F

    move v3, v4

    move v1, v4

    .line 214
    :goto_7
    if-ge v3, p1, :cond_19

    .line 215
    aget v0, p0, v3

    cmpl-float v0, v0, v2

    if-lez v0, :cond_31

    .line 216
    add-int/lit8 v0, v1, 0x1

    aget v6, p0, v3

    aput v6, v5, v1

    .line 214
    :goto_15
    add-int/lit8 v3, v3, 0x1

    move v1, v0

    goto :goto_7

    .line 219
    :cond_19
    if-nez v1, :cond_1d

    move v0, v2

    .line 223
    :goto_1c
    return v0

    .line 222
    :cond_1d
    invoke-static {v5, v4, v1}, Ljava/util/Arrays;->sort([FII)V

    .line 223
    add-int/lit8 v0, v1, -0x1

    add-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    mul-float/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    aget v0, v5, v0

    goto :goto_1c

    :cond_31
    move v0, v1

    goto :goto_15
.end method

.method static quant(II)I
    .registers 6

    .prologue
    .line 424
    const/16 v0, 0x28

    const/16 v1, 0x118

    int-to-float v2, p0

    int-to-float v3, p1

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    mul-int/2addr v2, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method static render(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;IIIIFLcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;
    .registers 28

    .prologue
    .line 255
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->felt:[F

    .line 256
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->rhythm:[F

    .line 257
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->tone:[F

    .line 258
    move-object/from16 v0, p0

    iget v14, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->n:I

    .line 259
    mul-int/lit8 v9, p1, 0x14

    .line 260
    new-instance v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    invoke-direct {v15}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;-><init>()V

    .line 261
    move/from16 v0, p4

    iput v0, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->coarse:I

    .line 262
    iput-object v12, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->felt:[F

    .line 263
    sub-int v2, p2, p1

    mul-int/lit8 v2, v2, 0x14

    iput v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    .line 264
    move-object/from16 v0, p6

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;->leadMs:I

    move-object/from16 v0, p6

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;->preMs:I

    add-int/2addr v2, v3

    iput v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    .line 265
    iget v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    iget v3, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    add-int/2addr v2, v3

    move-object/from16 v0, p6

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;->tailMs:I

    add-int/2addr v2, v3

    iput v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->totalMs:I

    .line 266
    iget v0, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    move/from16 v16, v0

    .line 267
    iget-object v0, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    move-object/from16 v17, v0

    .line 268
    const/4 v2, 0x0

    :goto_43
    move-object/from16 v0, p6

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;->leadMs:I

    if-ge v2, v3, :cond_5e

    .line 269
    const/4 v3, 0x4

    const/16 v4, 0x3e8

    const/4 v5, 0x1

    const/16 v6, 0x64

    const v7, 0x3e99999a    # 0.3f

    invoke-static/range {v2 .. v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->hit(IIIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v3

    move-object/from16 v0, v17

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 268
    add-int/lit16 v2, v2, 0x1f4

    goto :goto_43

    .line 272
    :cond_5e
    const/4 v2, 0x3

    move/from16 v0, p4

    if-lt v0, v2, :cond_a2

    const v2, 0x3e99999a    # 0.3f

    move v7, v2

    .line 273
    :goto_67
    const/4 v2, 0x3

    move/from16 v0, p4

    if-lt v0, v2, :cond_a7

    const/16 v2, 0x8c

    move v6, v2

    .line 274
    :goto_6f
    if-nez p4, :cond_ab

    const/16 v2, 0xa

    move v3, v2

    .line 275
    :goto_74
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 276
    const/4 v2, 0x1

    move/from16 v0, p1

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    move v5, v2

    :goto_81
    move/from16 v0, p2

    if-ge v5, v0, :cond_139

    .line 277
    aget v2, v8, v5

    .line 278
    cmpg-float v4, v2, v7

    if-ltz v4, :cond_9e

    add-int/lit8 v4, v5, -0x1

    aget v4, v8, v4

    const v11, 0x3da3d70a    # 0.08f

    add-float/2addr v4, v11

    cmpg-float v4, v2, v4

    if-ltz v4, :cond_9e

    aget v4, v12, v5

    const/4 v11, 0x0

    cmpg-float v4, v4, v11

    if-gtz v4, :cond_b8

    .line 276
    :cond_9e
    :goto_9e
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    goto :goto_81

    .line 272
    :cond_a2
    const v2, 0x3e6147ae    # 0.22f

    move v7, v2

    goto :goto_67

    .line 273
    :cond_a7
    const/16 v2, 0x5a

    move v6, v2

    goto :goto_6f

    .line 274
    :cond_ab
    const/4 v2, 0x1

    move/from16 v0, p4

    if-ne v0, v2, :cond_b4

    const/16 v2, 0x14

    move v3, v2

    goto :goto_74

    :cond_b4
    const/16 v2, 0x1e

    move v3, v2

    goto :goto_74

    .line 281
    :cond_b8
    add-int/lit8 v4, v5, 0x1

    if-ge v4, v14, :cond_397

    add-int/lit8 v4, v5, 0x1

    aget v4, v8, v4

    cmpl-float v4, v4, v2

    if-lez v4, :cond_397

    .line 282
    add-int/lit8 v2, v5, 0x1

    aget v2, v8, v2

    move v4, v2

    .line 285
    :goto_c9
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->beat:Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;

    if-eqz v2, :cond_11a

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->beat:Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;

    mul-int/lit8 v11, v5, 0x14

    invoke-virtual {v2, v11}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->snap(I)I

    move-result v2

    .line 286
    :goto_d9
    const/4 v11, 0x0

    iget v0, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    move/from16 v18, v0

    add-int/lit8 v18, v18, -0x1

    sub-int/2addr v2, v9

    move/from16 v0, v18

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v11, v2}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 287
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_11d

    const/4 v2, 0x0

    .line 288
    :goto_f2
    if-eqz v2, :cond_12a

    iget v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    move/from16 v18, v0

    sub-int v18, v11, v18

    move/from16 v0, v18

    if-ge v0, v6, :cond_12a

    .line 289
    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    cmpl-float v2, v4, v2

    if-lez v2, :cond_9e

    .line 290
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    aget v18, v12, v5

    aget v19, v13, v5

    move/from16 v0, v18

    move/from16 v1, v19

    invoke-static {v11, v4, v0, v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->beat(IFFFI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v4

    invoke-interface {v10, v2, v4}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_9e

    .line 285
    :cond_11a
    mul-int/lit8 v2, v5, 0x14

    goto :goto_d9

    .line 287
    :cond_11d
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v10, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    goto :goto_f2

    .line 294
    :cond_12a
    aget v2, v12, v5

    aget v18, v13, v5

    move/from16 v0, v18

    invoke-static {v11, v4, v2, v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->beat(IFFFI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v2

    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_9e

    .line 297
    :cond_139
    new-instance v18, Ljava/util/ArrayList;

    invoke-direct/range {v18 .. v18}, Ljava/util/ArrayList;-><init>()V

    .line 298
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_142
    :goto_142
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1a5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 299
    const/4 v3, 0x0

    cmpl-float v3, p5, v3

    if-lez v3, :cond_15b

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->weight(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;)F

    move-result v3

    cmpg-float v3, v3, p5

    if-ltz v3, :cond_142

    .line 302
    :cond_15b
    iget v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v4, 0x2

    if-eq v3, v4, :cond_19f

    .line 303
    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->ms()I

    move-result v4

    .line 304
    invoke-interface/range {v18 .. v18}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    move v5, v3

    :goto_16b
    if-ltz v5, :cond_19b

    move-object/from16 v0, v18

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    iget v7, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    add-int/lit16 v7, v7, -0x3e8

    if-le v3, v7, :cond_19b

    .line 305
    move-object/from16 v0, v18

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v7, 0x2

    if-eq v3, v7, :cond_394

    .line 306
    move-object/from16 v0, v18

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->ms()I

    move-result v3

    add-int/2addr v3, v4

    .line 304
    :goto_197
    add-int/lit8 v5, v5, -0x1

    move v4, v3

    goto :goto_16b

    .line 309
    :cond_19b
    const/16 v3, 0x12c

    if-gt v4, v3, :cond_142

    .line 313
    :cond_19f
    move-object/from16 v0, v18

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_142

    .line 317
    :cond_1a5
    new-instance v19, Ljava/util/ArrayList;

    invoke-direct/range {v19 .. v19}, Ljava/util/ArrayList;-><init>()V

    .line 318
    const/4 v2, 0x1

    move/from16 v0, p3

    if-ne v0, v2, :cond_26b

    const/4 v2, 0x2

    move/from16 v0, p4

    if-ge v0, v2, :cond_26b

    .line 319
    const/4 v2, 0x1

    move/from16 v0, p4

    if-ne v0, v2, :cond_1d0

    const/16 v2, 0x28

    move v8, v2

    .line 320
    :goto_1bc
    const/4 v4, 0x0

    .line 321
    const/4 v3, 0x0

    move/from16 v11, p1

    .line 322
    :goto_1c0
    move/from16 v0, p2

    if-ge v11, v0, :cond_26b

    .line 323
    sub-int v2, v11, p1

    mul-int/lit8 v2, v2, 0x14

    .line 324
    if-ge v2, v4, :cond_1d4

    move v2, v4

    .line 322
    :goto_1cb
    add-int/lit8 v5, v11, 0x1

    move v11, v5

    move v4, v2

    goto :goto_1c0

    .line 319
    :cond_1d0
    const/16 v2, 0x1e

    move v8, v2

    goto :goto_1bc

    .line 327
    :cond_1d4
    const/16 v4, 0xa

    invoke-static {v12, v11, v4, v14}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->avg([FIII)F

    move-result v7

    .line 328
    const v4, 0x3ee66666    # 0.45f

    cmpg-float v4, v7, v4

    if-gez v4, :cond_391

    .line 329
    add-int/lit8 v2, v2, 0x14

    .line 330
    goto :goto_1cb

    .line 332
    :goto_1e4
    invoke-interface/range {v18 .. v18}, Ljava/util/List;->size()I

    move-result v3

    if-ge v9, v3, :cond_209

    move-object/from16 v0, v18

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    iget v4, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    move-object/from16 v0, v18

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->ms()I

    move-result v3

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x5a

    if-gt v3, v2, :cond_209

    .line 333
    add-int/lit8 v3, v9, 0x1

    move v9, v3

    goto :goto_1e4

    .line 335
    :cond_209
    invoke-interface/range {v18 .. v18}, Ljava/util/List;->size()I

    move-result v3

    if-ge v9, v3, :cond_221

    move-object/from16 v0, v18

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    add-int/lit8 v4, v2, 0x46

    if-ge v3, v4, :cond_221

    .line 336
    add-int/lit8 v2, v2, 0x14

    move v3, v9

    .line 337
    goto :goto_1cb

    .line 339
    :cond_221
    const/16 v3, 0xa

    invoke-static {v13, v11, v3, v14}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->avg([FIII)F

    move-result v4

    .line 340
    const/4 v3, 0x1

    move/from16 v0, p4

    if-lt v0, v3, :cond_251

    const/16 v3, 0xf0

    move v10, v3

    .line 341
    :goto_22f
    const/high16 v3, 0x43340000    # 180.0f

    const/high16 v5, 0x42a00000    # 80.0f

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    mul-float/2addr v3, v7

    float-to-int v3, v3

    invoke-static {v3, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->quant(II)I

    move-result v6

    .line 342
    const/4 v3, 0x3

    const/16 v4, 0x3e8

    const/4 v5, 0x1

    const v20, 0x3f19999a    # 0.6f

    mul-float v7, v7, v20

    invoke-static/range {v2 .. v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->hit(IIIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v3

    move-object/from16 v0, v19

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 343
    add-int/2addr v2, v10

    move v3, v9

    goto/16 :goto_1cb

    .line 340
    :cond_251
    const v3, 0x3f28f5c3    # 0.66f

    cmpl-float v3, v4, v3

    if-lez v3, :cond_25c

    const/16 v3, 0x78

    move v10, v3

    goto :goto_22f

    :cond_25c
    const v3, 0x3ea8f5c3    # 0.33f

    cmpl-float v3, v4, v3

    if-lez v3, :cond_267

    const/16 v3, 0xa0

    move v10, v3

    goto :goto_22f

    :cond_267
    const/16 v3, 0xf0

    move v10, v3

    goto :goto_22f

    .line 347
    :cond_26b
    new-instance v8, Ljava/util/ArrayList;

    move-object/from16 v0, v18

    invoke-direct {v8, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 348
    move-object/from16 v0, v19

    invoke-interface {v8, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 349
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_27b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 350
    move-object/from16 v0, p6

    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;->preMs:I

    sub-int v4, v16, v4

    iget v5, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    add-int v5, v5, v16

    iget v6, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    invoke-static {v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->lead(I)I

    move-result v6

    sub-int/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    goto :goto_27b

    .line 352
    :cond_29f
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$ByStart;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$ByStart;-><init>()V

    invoke-static {v8, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 353
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2cf

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2be

    const/4 v2, 0x0

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    if-lez v2, :cond_2cf

    .line 354
    :cond_2be
    const/4 v2, 0x0

    const/4 v3, 0x4

    const/16 v4, 0x3e8

    const/4 v5, 0x1

    const/16 v6, 0x14

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->hit(IIIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v2

    move-object/from16 v0, v17

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 356
    :cond_2cf
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2f4

    const/4 v2, -0x1

    .line 357
    :goto_2d6
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v3, v2

    :cond_2db
    :goto_2db
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_305

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 358
    iget v5, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    if-le v5, v3, :cond_2db

    .line 361
    move-object/from16 v0, v17

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 362
    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    move v3, v2

    .line 363
    goto :goto_2db

    .line 356
    :cond_2f4
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    move-object/from16 v0, v17

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    goto :goto_2d6

    .line 364
    :cond_305
    const/4 v2, 0x0

    move v4, v2

    :goto_307
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v2

    if-ge v4, v2, :cond_364

    .line 365
    move-object/from16 v0, v17

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 366
    add-int/lit8 v3, v4, 0x1

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_33d

    add-int/lit8 v3, v4, 0x1

    move-object/from16 v0, v17

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    .line 367
    :goto_329
    iget v5, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    sub-int/2addr v3, v5

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->fit(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;I)V

    .line 368
    iget v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    if-nez v3, :cond_340

    .line 369
    iget v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    .line 364
    :cond_339
    :goto_339
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_307

    .line 366
    :cond_33d
    iget v3, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->totalMs:I

    goto :goto_329

    .line 370
    :cond_340
    iget v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v5, 0x1

    if-ne v3, v5, :cond_34c

    .line 371
    iget v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    goto :goto_339

    .line 372
    :cond_34c
    iget v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v5, 0x2

    if-ne v3, v5, :cond_358

    .line 373
    iget v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    goto :goto_339

    .line 374
    :cond_358
    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_339

    .line 375
    iget v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->melody:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->melody:I

    goto :goto_339

    .line 378
    :cond_364
    iget v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    if-lez v2, :cond_38f

    iget v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    iget v3, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    add-int/2addr v2, v3

    iget v3, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    add-int/2addr v2, v3

    int-to-long v2, v2

    const-wide/32 v4, 0xea60

    mul-long/2addr v2, v4

    iget v4, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    int-to-long v4, v4

    div-long/2addr v2, v4

    long-to-int v2, v2

    :goto_37a
    iput v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->perMinute:I

    .line 379
    iget v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->totalMs:I

    move-object/from16 v0, v17

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->lok(Ljava/util/List;I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    move-result-object v2

    iput-object v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->lok:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    .line 380
    iget-object v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->lok:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->build()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->text:Ljava/lang/String;

    .line 381
    return-object v15

    .line 378
    :cond_38f
    const/4 v2, 0x0

    goto :goto_37a

    :cond_391
    move v9, v3

    goto/16 :goto_1e4

    :cond_394
    move v3, v4

    goto/16 :goto_197

    :cond_397
    move v4, v2

    goto/16 :goto_c9
.end method

.method static same([JIII)Z
    .registers 10

    .prologue
    const/4 v0, 0x0

    .line 505
    move v1, v0

    :goto_2
    if-ge v1, p3, :cond_14

    .line 506
    add-int v2, p1, v1

    aget-wide v2, p0, v2

    add-int v4, p2, v1

    aget-wide v4, p0, v4

    cmp-long v2, v2, v4

    if-eqz v2, :cond_11

    .line 510
    :goto_10
    return v0

    .line 505
    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 510
    :cond_14
    const/4 v0, 0x1

    goto :goto_10
.end method

.method static weight(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;)F
    .registers 3

    .prologue
    .line 251
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_b

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    const/high16 v1, 0x3f400000    # 0.75f

    mul-float/2addr v0, v1

    :goto_a
    return v0

    :cond_b
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    goto :goto_a
.end method
