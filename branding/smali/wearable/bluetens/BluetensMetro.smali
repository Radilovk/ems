.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro;
.super Ljava/lang/Object;
.source "BluetensMetro.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Clock;
    }
.end annotation


# static fields
.field public static final BODY_LEAD_MS:I = 0x28

.field static final CLOSE_MS:F = 1500.0f

.field static final CORR_MAX:F = 0.05f

.field public static final FILE:Ljava/lang/String; = "XKT"

.field static final HIT_HZ10:I = 0x1f4

.field static final HIT_PULSES:I = 0x4

.field static final HIT_US:I = 0x118

.field static final REPEAT:I = 0x2328

.field static final SPEED_MAX:F = 1.12f

.field static final SPEED_MIN:F = 0.88f

.field static final TAP_US:I = 0x6e

.field public static final TEMPI:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 25
    const/4 v0, 0x5

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro;->TEMPI:[I

    return-void

    nop

    :array_a
    .array-data 4
        0x0
        0x82
        0x8c
        0x96
        0xa0
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static beatMs(F)I
    .registers 5

    .prologue
    .line 42
    const/16 v0, 0xfa

    const/16 v1, 0x3e8

    const v2, 0x476a6000    # 60000.0f

    const/high16 v3, 0x42700000    # 60.0f

    invoke-static {v3, p0}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method static before([FF)I
    .registers 6

    .prologue
    .line 232
    const/4 v2, -0x1

    array-length v0, p0

    .line 233
    :goto_2
    sub-int v1, v0, v2

    const/4 v3, 0x1

    if-le v1, v3, :cond_15

    .line 234
    add-int v1, v2, v0

    ushr-int/lit8 v1, v1, 0x1

    .line 235
    aget v3, p0, v1

    cmpg-float v3, v3, p1

    if-gtz v3, :cond_13

    move v2, v1

    .line 236
    goto :goto_2

    :cond_13
    move v0, v1

    .line 238
    goto :goto_2

    .line 241
    :cond_15
    return v2
.end method

.method static clampf(FFF)F
    .registers 4

    .prologue
    .line 321
    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method public static grid(Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;I)[F
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 206
    if-eqz p0, :cond_e

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->steady()Z

    move-result v1

    if-eqz v1, :cond_e

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    const/4 v2, 0x2

    if-ge v1, v2, :cond_10

    .line 207
    :cond_e
    const/4 v0, 0x0

    .line 227
    :goto_f
    return-object v0

    .line 209
    :cond_10
    const v1, 0x476a6000    # 60000.0f

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->bpm:F

    div-float/2addr v1, v2

    .line 210
    int-to-float v2, p1

    div-float/2addr v1, v2

    .line 211
    const v2, 0x3fb9999a    # 1.45f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_5b

    .line 212
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, -0x1

    new-array v1, v1, [F

    .line 213
    :goto_27
    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    add-int/lit8 v2, v2, -0x1

    if-ge v0, v2, :cond_4c

    .line 214
    mul-int/lit8 v2, v0, 0x2

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    aget v3, v3, v0

    aput v3, v1, v2

    .line 215
    mul-int/lit8 v2, v0, 0x2

    add-int/lit8 v2, v2, 0x1

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    aget v3, v3, v0

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    add-int/lit8 v5, v0, 0x1

    aget v4, v4, v5

    add-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    aput v3, v1, v2

    .line 213
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    .line 217
    :cond_4c
    array-length v0, v1

    add-int/lit8 v0, v0, -0x1

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    add-int/lit8 v3, v3, -0x1

    aget v2, v2, v3

    aput v2, v1, v0

    move-object v0, v1

    .line 218
    goto :goto_f

    .line 220
    :cond_5b
    const v2, 0x3f333333    # 0.7f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_7a

    .line 221
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    add-int/lit8 v1, v1, 0x1

    div-int/lit8 v1, v1, 0x2

    new-array v1, v1, [F

    .line 222
    :goto_6a
    array-length v2, v1

    if-ge v0, v2, :cond_78

    .line 223
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    mul-int/lit8 v3, v0, 0x2

    aget v2, v2, v3

    aput v2, v1, v0

    .line 222
    add-int/lit8 v0, v0, 0x1

    goto :goto_6a

    :cond_78
    move-object v0, v1

    .line 225
    goto :goto_f

    .line 227
    :cond_7a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v0

    goto :goto_f
.end method

.method public static loopMs(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;)D
    .registers 5

    .prologue
    .line 82
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->sections:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    .line 83
    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v2

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->repeat:I

    int-to-double v0, v0

    div-double v0, v2, v0

    return-wide v0
.end method

.method public static padBeatMs(ILcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;)I
    .registers 5

    .prologue
    const/high16 v2, 0x40000000    # 2.0f

    .line 47
    if-lez p0, :cond_a

    .line 48
    int-to-float v0, p0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro;->beatMs(F)I

    move-result v0

    .line 60
    :goto_9
    return v0

    .line 50
    :cond_a
    if-eqz p1, :cond_29

    invoke-virtual {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->steady()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 51
    iget v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->bpm:F

    .line 52
    :goto_14
    const/high16 v1, 0x42c80000    # 100.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_1c

    .line 53
    mul-float/2addr v0, v2

    goto :goto_14

    .line 55
    :cond_1c
    :goto_1c
    const/high16 v1, 0x43340000    # 180.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_24

    .line 56
    div-float/2addr v0, v2

    goto :goto_1c

    .line 58
    :cond_24
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro;->beatMs(F)I

    move-result v0

    goto :goto_9

    .line 60
    :cond_29
    const/high16 v0, 0x430c0000    # 140.0f

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro;->beatMs(F)I

    move-result v0

    goto :goto_9
.end method

.method public static program(IZ)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;
    .registers 14

    .prologue
    const/16 v4, 0x1f4

    const/16 v3, 0x118

    const/16 v11, 0x6e

    const/4 v5, 0x4

    const/4 v1, 0x1

    .line 65
    new-instance v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    invoke-direct {v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;-><init>()V

    .line 66
    const/16 v0, 0x2328

    invoke-virtual {v8, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 67
    div-int/lit8 v9, p0, 0x4

    .line 68
    mul-int/lit8 v2, v9, 0x4

    sub-int v10, p0, v2

    .line 69
    const/16 v2, 0x50

    .line 70
    if-nez p1, :cond_24

    .line 71
    sub-int v2, p0, v2

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    move-object v0, v8

    .line 77
    :goto_23
    return-object v0

    .line 74
    :cond_24
    sub-int v2, v9, v2

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 75
    const/4 v3, 0x2

    add-int/lit8 v4, v9, -0x1

    const/16 v6, 0x2710

    move-object v2, v0

    move v5, v11

    move v7, v1

    invoke-static/range {v2 .. v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 76
    add-int/lit8 v2, v9, -0x1

    add-int/2addr v2, v10

    const/16 v4, 0x2710

    move v3, v11

    move v5, v1

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    move-object v0, v8

    .line 77
    goto :goto_23
.end method

.method public static strength(II)I
    .registers 8

    .prologue
    const/4 v0, 0x1

    .line 329
    if-gt p1, v0, :cond_4

    .line 333
    :goto_3
    return v0

    .line 332
    :cond_4
    const v1, 0x3f0ccccd    # 0.55f

    const v2, 0x3ee66666    # 0.45f

    const/high16 v3, 0x3f800000    # 1.0f

    int-to-float v4, p0

    const/high16 v5, 0x428c0000    # 70.0f

    div-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    .line 333
    int-to-float v2, p1

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_3
.end method

.method static wrap(FF)F
    .registers 5

    .prologue
    const/high16 v2, 0x40000000    # 2.0f

    .line 246
    rem-float v0, p0, p1

    .line 247
    div-float v1, p1, v2

    cmpl-float v1, v0, v1

    if-lez v1, :cond_c

    .line 248
    sub-float/2addr v0, p1

    .line 252
    :cond_b
    :goto_b
    return v0

    .line 249
    :cond_c
    neg-float v1, p1

    div-float/2addr v1, v2

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_b

    .line 250
    add-float/2addr v0, p1

    goto :goto_b
.end method
