.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;
.super Ljava/lang/Object;
.source "BluetensMusic.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;
    }
.end annotation


# static fields
.field static final FAINT_PW:I = 0x14

.field public static final FEEL_BEATS:I = 0x0

.field public static final FEEL_FULL:I = 0x1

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

.field public static final PW_MAX:I = 0xfa

.field public static final PW_MIN:I = 0x3c

.field public static final SECTION_BLOCKS:I = 0x12c

.field public static final WINDOW_MS:I = 0x14


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 72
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
    .line 343
    move v6, p3

    :goto_1
    add-int v0, p3, p4

    if-ge v6, v0, :cond_5b

    .line 344
    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 345
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->blocks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3a

    const/4 v1, 0x0

    .line 346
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

    .line 348
    iget v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;->repeat:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;->repeat:I

    .line 343
    :goto_36
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_1

    .line 345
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

    .line 350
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

    .line 353
    :cond_5b
    return-void
.end method

.method static avg([FIII)F
    .registers 10

    .prologue
    const/4 v1, 0x0

    const/4 v3, 0x0

    .line 258
    .line 260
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

    .line 261
    aget v4, p0, v0

    add-float/2addr v2, v4

    .line 262
    add-int/lit8 v1, v1, 0x1

    .line 260
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 264
    :cond_1b
    if-lez v1, :cond_20

    int-to-float v0, v1

    div-float v3, v2, v0

    :cond_20
    return v3
.end method

.method static beat(IFFF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;
    .registers 12

    .prologue
    .line 221
    const/high16 v0, 0x3f800000    # 1.0f

    const v1, 0x3f266666    # 0.65f

    mul-float/2addr v1, p1

    const v2, 0x3eb33333    # 0.35f

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 222
    const/high16 v0, 0x433e0000    # 190.0f

    float-to-double v2, v5

    const-wide v6, 0x3fe999999999999aL    # 0.8

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    double-to-float v1, v2

    mul-float/2addr v0, v1

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x3c

    const/16 v1, 0xa

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->quant(II)I

    move-result v4

    .line 223
    const v0, 0x3f0ccccd    # 0.55f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_41

    const/4 v0, 0x1

    .line 224
    :goto_2e
    const v1, 0x3ec28f5c    # 0.38f

    cmpg-float v1, p3, v1

    if-gez v1, :cond_45

    .line 225
    const/4 v1, 0x0

    const/16 v2, 0x32

    if-eqz v0, :cond_43

    const/4 v3, 0x3

    :goto_3b
    move v0, p0

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->hit(IIIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v0

    .line 230
    :goto_40
    return-object v0

    .line 223
    :cond_41
    const/4 v0, 0x0

    goto :goto_2e

    .line 225
    :cond_43
    const/4 v3, 0x2

    goto :goto_3b

    .line 227
    :cond_45
    const v1, 0x3f333333    # 0.7f

    cmpg-float v1, p3, v1

    if-gez v1, :cond_5a

    .line 228
    const/4 v1, 0x1

    const/16 v2, 0x64

    if-eqz v0, :cond_58

    const/4 v3, 0x5

    :goto_52
    move v0, p0

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->hit(IIIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v0

    goto :goto_40

    :cond_58
    const/4 v3, 0x3

    goto :goto_52

    .line 230
    :cond_5a
    const/4 v1, 0x2

    const/16 v2, 0x3e8

    if-eqz v0, :cond_70

    const/4 v3, 0x5

    :goto_60
    const/16 v0, 0x3c

    mul-int/lit8 v4, v4, 0x4

    div-int/lit8 v4, v4, 0x5

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    move v0, p0

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->hit(IIIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v0

    goto :goto_40

    :cond_70
    const/4 v3, 0x3

    goto :goto_60
.end method

.method public static build([F[F[FII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;
    .registers 15

    .prologue
    const/16 v9, 0x2ee0

    const/4 v8, 0x3

    const/4 v7, 0x0

    .line 80
    const/4 v0, 0x0

    move v5, v7

    .line 81
    :goto_6
    if-gt v5, v8, :cond_1e

    .line 82
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->render([F[F[FIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v0

    .line 83
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-gt v1, v9, :cond_1b

    .line 94
    :cond_1a
    return-object v0

    .line 81
    :cond_1b
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 89
    :cond_1e
    :goto_1e
    const/16 v1, 0xc

    if-ge v7, v1, :cond_1a

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v9, :cond_1a

    .line 90
    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x4628c000    # 10800.0f

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->cut(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;F)F

    move-result v6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, v8

    .line 91
    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->render([F[F[FIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v0

    .line 92
    const/4 v1, 0x4

    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->coarse:I

    .line 89
    add-int/lit8 v1, v7, 0x1

    move v7, v1

    goto :goto_1e
.end method

.method static cut(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;F)F
    .registers 7

    .prologue
    .line 99
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 100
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

    .line 101
    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v4, 0x2

    if-gt v3, v4, :cond_b

    .line 102
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->weight(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 105
    :cond_28
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 106
    const/high16 v0, 0x3f800000    # 1.0f

    .line 110
    :goto_30
    return v0

    .line 108
    :cond_31
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 109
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

    .line 110
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const v1, 0x38d1b717    # 1.0E-4f

    add-float/2addr v0, v1

    goto :goto_30
.end method

.method static fit(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;I)V
    .registers 5

    .prologue
    .line 235
    const/16 v0, 0x3e8

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    div-int/2addr v0, v1

    .line 236
    const/4 v1, 0x1

    add-int/lit8 v2, p1, -0xa

    div-int v0, v2, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 237
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    if-le v1, v0, :cond_14

    .line 238
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    .line 240
    :cond_14
    return-void
.end method

.method static hit(IIIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;
    .registers 9

    .prologue
    .line 243
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;-><init>()V

    .line 244
    iput p0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    .line 245
    iput p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    .line 246
    iput p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    .line 247
    iput p3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    .line 248
    const/4 v1, 0x1

    const/16 v2, 0xfa

    invoke-static {v2, p4}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pw:I

    .line 249
    iput p5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    .line 250
    return-object v0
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
    .line 273
    new-instance v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    invoke-direct {v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;-><init>()V

    .line 274
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 276
    const/4 v0, 0x0

    move v6, v0

    :goto_c
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v6, v0, :cond_52

    .line 277
    invoke-interface {p0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 278
    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 279
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->ms()I

    move-result v0

    add-int/2addr v1, v0

    .line 280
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

    .line 281
    :goto_35
    add-int/lit16 v0, v1, 0x4e20

    :goto_37
    add-int/lit8 v1, v0, 0x1

    if-ge v1, v7, :cond_4e

    .line 282
    const/4 v1, 0x4

    const/16 v2, 0x3e8

    const/4 v3, 0x1

    const/16 v4, 0x14

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->hit(IIIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v1

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 281
    add-int/lit16 v0, v0, 0x4e20

    goto :goto_37

    :cond_4c
    move v7, p1

    .line 280
    goto :goto_35

    .line 276
    :cond_4e
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_c

    .line 285
    :cond_52
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    .line 286
    new-array v11, v10, [J

    .line 287
    new-array v12, v10, [I

    .line 288
    const/4 v0, 0x0

    move v2, v0

    :goto_5c
    if-ge v2, v10, :cond_a2

    .line 289
    invoke-interface {v9, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 290
    add-int/lit8 v1, v2, 0x1

    if-ge v1, v10, :cond_a0

    add-int/lit8 v1, v2, 0x1

    invoke-interface {v9, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    .line 291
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

    .line 292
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

    .line 288
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_5c

    :cond_a0
    move v1, p1

    .line 290
    goto :goto_72

    .line 294
    :cond_a2
    const/4 v0, 0x0

    .line 295
    const/4 v1, 0x0

    move v7, v1

    .line 296
    :goto_a5
    if-ge v7, v10, :cond_109

    .line 297
    const/4 v5, 0x0

    .line 298
    const/4 v4, 0x0

    .line 299
    const/4 v2, 0x0

    .line 300
    iget-object v1, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->sections:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v3, 0x3a

    if-ge v1, v3, :cond_df

    .line 301
    const/4 v6, 0x2

    :goto_b5
    const/16 v1, 0x30

    if-gt v6, v1, :cond_df

    mul-int/lit8 v1, v6, 0x2

    add-int/2addr v1, v7

    if-gt v1, v10, :cond_df

    .line 302
    const/4 v3, 0x1

    .line 303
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

    .line 304
    add-int/lit8 v3, v3, 0x1

    goto :goto_bf

    .line 306
    :cond_d1
    add-int/lit8 v1, v3, -0x1

    mul-int/2addr v1, v6

    .line 307
    const/4 v13, 0x2

    if-lt v3, v13, :cond_10a

    if-le v1, v2, :cond_10a

    move v5, v6

    .line 301
    :goto_da
    add-int/lit8 v6, v6, 0x1

    move v2, v1

    move v4, v3

    goto :goto_b5

    .line 314
    :cond_df
    const/16 v1, 0xc

    if-lt v2, v1, :cond_f0

    .line 315
    invoke-virtual {v8, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 316
    invoke-static {v0, v9, v12, v7, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;Ljava/util/List;[III)V

    .line 317
    const/4 v0, 0x0

    .line 318
    mul-int v1, v5, v4

    add-int/2addr v1, v7

    move v7, v1

    .line 319
    goto :goto_a5

    .line 321
    :cond_f0
    if-eqz v0, :cond_fc

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->blocks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x12c

    if-lt v1, v2, :cond_101

    .line 322
    :cond_fc
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 324
    :cond_101
    const/4 v1, 0x1

    invoke-static {v0, v9, v12, v7, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;Ljava/util/List;[III)V

    .line 325
    add-int/lit8 v1, v7, 0x1

    move v7, v1

    .line 326
    goto :goto_a5

    .line 327
    :cond_109
    return-object v8

    :cond_10a
    move v1, v2

    move v3, v4

    goto :goto_da
.end method

.method static quant(II)I
    .registers 6

    .prologue
    .line 254
    const/16 v0, 0x3c

    const/16 v1, 0xfa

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

.method static render([F[F[FIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;
    .registers 24

    .prologue
    .line 119
    new-instance v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    invoke-direct {v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;-><init>()V

    .line 120
    move/from16 v0, p5

    iput v0, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->coarse:I

    .line 121
    mul-int/lit8 v2, p3, 0x14

    iput v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    .line 122
    iget v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    add-int/lit16 v2, v2, 0xbb8

    iput v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->totalMs:I

    .line 123
    iget-object v13, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    .line 124
    const/4 v2, 0x0

    :goto_16
    const/16 v3, 0xbb8

    if-ge v2, v3, :cond_2d

    .line 125
    const/4 v3, 0x4

    const/16 v4, 0x3e8

    const/4 v5, 0x1

    const/16 v6, 0x64

    const v7, 0x3e99999a    # 0.3f

    invoke-static/range {v2 .. v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->hit(IIIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v3

    invoke-interface {v13, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 124
    add-int/lit16 v2, v2, 0x1f4

    goto :goto_16

    .line 128
    :cond_2d
    const/4 v2, 0x3

    move/from16 v0, p5

    if-lt v0, v2, :cond_68

    const v2, 0x3e99999a    # 0.3f

    move v6, v2

    .line 129
    :goto_36
    const/4 v2, 0x3

    move/from16 v0, p5

    if-lt v0, v2, :cond_6d

    const/16 v2, 0x8c

    move v3, v2

    .line 130
    :goto_3e
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 131
    const/4 v2, 0x1

    move v5, v2

    :goto_45
    move/from16 v0, p3

    if-ge v5, v0, :cond_c6

    .line 132
    aget v2, p1, v5

    .line 133
    cmpg-float v4, v2, v6

    if-ltz v4, :cond_64

    add-int/lit8 v4, v5, -0x1

    aget v4, p1, v4

    const v7, 0x3da3d70a    # 0.08f

    add-float/2addr v4, v7

    cmpg-float v4, v2, v4

    if-ltz v4, :cond_64

    aget v4, p0, v5

    const v7, 0x3cf5c28f    # 0.03f

    cmpg-float v4, v4, v7

    if-gez v4, :cond_71

    .line 131
    :cond_64
    :goto_64
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    goto :goto_45

    .line 128
    :cond_68
    const v2, 0x3e6147ae    # 0.22f

    move v6, v2

    goto :goto_36

    .line 129
    :cond_6d
    const/16 v2, 0x5a

    move v3, v2

    goto :goto_3e

    .line 136
    :cond_71
    add-int/lit8 v4, v5, 0x1

    move/from16 v0, p3

    if-ge v4, v0, :cond_2ac

    add-int/lit8 v4, v5, 0x1

    aget v4, p1, v4

    cmpl-float v4, v4, v2

    if-lez v4, :cond_2ac

    .line 137
    add-int/lit8 v2, v5, 0x1

    aget v2, p1, v2

    move v4, v2

    .line 139
    :goto_84
    mul-int/lit8 v7, v5, 0x14

    .line 140
    invoke-interface {v14}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_ad

    const/4 v2, 0x0

    .line 141
    :goto_8d
    if-eqz v2, :cond_ba

    iget v8, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    sub-int v8, v7, v8

    if-ge v8, v3, :cond_ba

    .line 142
    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    cmpl-float v2, v4, v2

    if-lez v2, :cond_64

    .line 143
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    aget v8, p0, v5

    aget v9, p2, v5

    invoke-static {v7, v4, v8, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->beat(IFFF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v4

    invoke-interface {v14, v2, v4}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_64

    .line 140
    :cond_ad
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v14, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    goto :goto_8d

    .line 147
    :cond_ba
    aget v2, p0, v5

    aget v8, p2, v5

    invoke-static {v7, v4, v2, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->beat(IFFF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v2

    invoke-interface {v14, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_64

    .line 149
    :cond_c6
    if-nez p5, :cond_ee

    const/16 v2, 0x1e

    move v3, v2

    .line 150
    :goto_cb
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    move v4, v2

    :goto_d2
    if-ltz v4, :cond_104

    .line 151
    invoke-interface {v14, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 152
    const/4 v5, 0x0

    cmpl-float v5, p6, v5

    if-lez v5, :cond_fb

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->weight(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;)F

    move-result v5

    cmpg-float v5, v5, p6

    if-gez v5, :cond_fb

    .line 153
    invoke-interface {v14, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 150
    :goto_ea
    add-int/lit8 v2, v4, -0x1

    move v4, v2

    goto :goto_d2

    .line 149
    :cond_ee
    const/4 v2, 0x1

    move/from16 v0, p5

    if-ne v0, v2, :cond_f7

    const/16 v2, 0x2d

    move v3, v2

    goto :goto_cb

    :cond_f7
    const/16 v2, 0x3c

    move v3, v2

    goto :goto_cb

    .line 155
    :cond_fb
    iget v5, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pw:I

    invoke-static {v5, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->quant(II)I

    move-result v5

    iput v5, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pw:I

    goto :goto_ea

    .line 159
    :cond_104
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 160
    const/4 v2, 0x1

    move/from16 v0, p4

    if-ne v0, v2, :cond_1cb

    const/4 v2, 0x2

    move/from16 v0, p5

    if-ge v0, v2, :cond_1cb

    .line 161
    const/4 v2, 0x1

    move/from16 v0, p5

    if-ne v0, v2, :cond_12c

    const/4 v2, 0x3

    move v8, v2

    .line 162
    :goto_11a
    const/4 v4, 0x0

    .line 163
    const/4 v3, 0x0

    .line 164
    const/4 v2, 0x0

    move v11, v2

    :goto_11e
    move/from16 v0, p3

    if-ge v11, v0, :cond_1cb

    .line 165
    mul-int/lit8 v2, v11, 0x14

    .line 166
    if-ge v2, v4, :cond_12f

    move v2, v4

    .line 164
    :goto_127
    add-int/lit8 v5, v11, 0x1

    move v11, v5

    move v4, v2

    goto :goto_11e

    .line 161
    :cond_12c
    const/4 v2, 0x2

    move v8, v2

    goto :goto_11a

    .line 169
    :cond_12f
    const/16 v4, 0xa

    move-object/from16 v0, p0

    move/from16 v1, p3

    invoke-static {v0, v11, v4, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->avg([FIII)F

    move-result v7

    .line 170
    const v4, 0x3e3851ec    # 0.18f

    cmpg-float v4, v7, v4

    if-gez v4, :cond_2a9

    .line 171
    add-int/lit8 v2, v2, 0x14

    .line 172
    goto :goto_127

    .line 174
    :goto_143
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v3

    if-ge v9, v3, :cond_164

    invoke-interface {v14, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    iget v4, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    invoke-interface {v14, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->ms()I

    move-result v3

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x5a

    if-gt v3, v2, :cond_164

    .line 175
    add-int/lit8 v3, v9, 0x1

    move v9, v3

    goto :goto_143

    .line 177
    :cond_164
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v3

    if-ge v9, v3, :cond_17d

    invoke-interface {v14, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    add-int/lit8 v4, v2, 0x46

    if-ge v3, v4, :cond_17d

    const/4 v3, 0x1

    .line 178
    :goto_177
    if-eqz v3, :cond_17f

    .line 179
    add-int/lit8 v2, v2, 0x14

    move v3, v9

    .line 180
    goto :goto_127

    .line 177
    :cond_17d
    const/4 v3, 0x0

    goto :goto_177

    .line 182
    :cond_17f
    const/16 v3, 0xa

    move-object/from16 v0, p2

    move/from16 v1, p3

    invoke-static {v0, v11, v3, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->avg([FIII)F

    move-result v3

    .line 183
    const/4 v4, 0x1

    move/from16 v0, p5

    if-lt v0, v4, :cond_1b1

    const/16 v3, 0xf0

    move v10, v3

    .line 184
    :goto_191
    const/high16 v3, 0x42d10000    # 104.5f

    mul-float/2addr v3, v7

    float-to-int v3, v3

    add-int/lit8 v3, v3, 0x3c

    mul-int/lit8 v4, v8, 0x14

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->quant(II)I

    move-result v6

    .line 185
    const/4 v3, 0x3

    const/16 v4, 0x3e8

    const/4 v5, 0x1

    const v16, 0x3f0ccccd    # 0.55f

    mul-float v7, v7, v16

    invoke-static/range {v2 .. v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->hit(IIIIIF)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move-result-object v3

    invoke-interface {v15, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 186
    add-int/2addr v2, v10

    move v3, v9

    goto/16 :goto_127

    .line 183
    :cond_1b1
    const v4, 0x3f28f5c3    # 0.66f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_1bc

    const/16 v3, 0x78

    move v10, v3

    goto :goto_191

    :cond_1bc
    const v4, 0x3ea8f5c3    # 0.33f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_1c7

    const/16 v3, 0xa0

    move v10, v3

    goto :goto_191

    :cond_1c7
    const/16 v3, 0xf0

    move v10, v3

    goto :goto_191

    .line 190
    :cond_1cb
    const/4 v4, 0x0

    .line 191
    const/4 v2, 0x0

    move v3, v2

    .line 192
    :goto_1ce
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v2

    if-lt v4, v2, :cond_1da

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :cond_215

    .line 193
    :cond_1da
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :cond_1f8

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v2

    if-ge v4, v2, :cond_20b

    invoke-interface {v14, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    iget v5, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    invoke-interface {v15, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    if-gt v5, v2, :cond_20b

    .line 194
    :cond_1f8
    add-int/lit8 v5, v4, 0x1

    invoke-interface {v14, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move v4, v5

    .line 195
    :goto_201
    iget v5, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    add-int/lit16 v5, v5, 0xbb8

    iput v5, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    .line 196
    invoke-interface {v13, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1ce

    .line 194
    :cond_20b
    add-int/lit8 v5, v3, 0x1

    invoke-interface {v15, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    move v3, v5

    goto :goto_201

    .line 198
    :cond_215
    const/4 v2, 0x6

    move v4, v2

    :goto_217
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v2

    if-ge v4, v2, :cond_27e

    .line 199
    invoke-interface {v13, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 200
    add-int/lit8 v3, v4, 0x1

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_257

    add-int/lit8 v3, v4, 0x1

    invoke-interface {v13, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    add-int/lit16 v3, v3, -0xbb8

    .line 201
    :goto_237
    iget v5, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    add-int/lit16 v5, v5, -0xbb8

    iput v5, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    .line 202
    iget v5, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    sub-int/2addr v3, v5

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->fit(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;I)V

    .line 203
    iget v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    add-int/lit16 v3, v3, 0xbb8

    iput v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    .line 204
    iget v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    if-nez v3, :cond_25a

    .line 205
    iget v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    .line 198
    :cond_253
    :goto_253
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_217

    .line 200
    :cond_257
    iget v3, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    goto :goto_237

    .line 206
    :cond_25a
    iget v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v5, 0x1

    if-ne v3, v5, :cond_266

    .line 207
    iget v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    goto :goto_253

    .line 208
    :cond_266
    iget v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v5, 0x2

    if-ne v3, v5, :cond_272

    .line 209
    iget v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    goto :goto_253

    .line 210
    :cond_272
    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_253

    .line 211
    iget v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->melody:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->melody:I

    goto :goto_253

    .line 214
    :cond_27e
    iget v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    if-lez v2, :cond_2a7

    iget v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    iget v3, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    add-int/2addr v2, v3

    iget v3, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    add-int/2addr v2, v3

    int-to-long v2, v2

    const-wide/32 v4, 0xea60

    mul-long/2addr v2, v4

    iget v4, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    int-to-long v4, v4

    div-long/2addr v2, v4

    long-to-int v2, v2

    :goto_294
    iput v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->perMinute:I

    .line 215
    iget v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->totalMs:I

    invoke-static {v13, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->lok(Ljava/util/List;I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    move-result-object v2

    iput-object v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->lok:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    .line 216
    iget-object v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->lok:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->build()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->text:Ljava/lang/String;

    .line 217
    return-object v12

    .line 214
    :cond_2a7
    const/4 v2, 0x0

    goto :goto_294

    :cond_2a9
    move v9, v3

    goto/16 :goto_143

    :cond_2ac
    move v4, v2

    goto/16 :goto_84
.end method

.method static same([JIII)Z
    .registers 10

    .prologue
    const/4 v0, 0x0

    .line 333
    move v1, v0

    :goto_2
    if-ge v1, p3, :cond_14

    .line 334
    add-int v2, p1, v1

    aget-wide v2, p0, v2

    add-int v4, p2, v1

    aget-wide v4, p0, v4

    cmp-long v2, v2, v4

    if-eqz v2, :cond_11

    .line 338
    :goto_10
    return v0

    .line 333
    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 338
    :cond_14
    const/4 v0, 0x1

    goto :goto_10
.end method

.method static weight(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;)F
    .registers 3

    .prologue
    .line 115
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
