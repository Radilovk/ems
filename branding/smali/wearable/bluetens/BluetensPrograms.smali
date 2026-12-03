.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;
.super Ljava/lang/Object;
.source "BluetensPrograms.java"


# static fields
.field public static final ACTIVATE:I = 0x3

.field public static final ALL:[I

.field public static final AUSSIE:I = 0xc

.field public static final AUSSIE_HZ:I = 0x3e8

.field public static final AUSSIE_MS_MAX:I = 0x4

.field public static final AUSSIE_MS_MIN:I = 0x2

.field public static final AUSSIE_PERIOD_MS:I = 0x14

.field public static final AUSSIE_RATE:I = 0x32

.field public static final AUSSIE_US:I = 0xfa

.field static final CHEEK_BG:Ljava/lang/String; = "\u0415\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438 \u043f\u043e \u043b\u0438\u043d\u0438\u044f\u0442\u0430 \u043d\u0430 \u0441\u043a\u0443\u043b\u043e\u0432\u0438\u044f \u043c\u0443\u0441\u043a\u0443\u043b: \u0433\u043e\u0440\u043d\u0438\u044f\u0442 \u043f\u043e\u0434 \u0441\u043a\u0443\u043b\u0430\u0442\u0430, \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0430, \u043d\u0435 \u0432\u044a\u0440\u0445\u0443 \u043a\u043e\u0441\u0442\u0442\u0430, \u0434\u043e\u043b\u043d\u0438\u044f\u0442 2\u20133 cm \u043f\u043e-\u043d\u0430\u0434\u043e\u043b\u0443 \u043a\u044a\u043c \u044a\u0433\u044a\u043b\u0430 \u043d\u0430 \u0443\u0441\u0442\u0430\u0442\u0430 (\u043d\u0435 \u043d\u0430 \u0443\u0441\u0442\u043d\u0430\u0442\u0430). \u041d\u0435 \u043f\u0440\u0435\u0434 \u0443\u0445\u043e\u0442\u043e \u2014 \u0442\u0430\u043c \u043d\u0435\u0440\u0432\u044a\u0442 \u0441\u0442\u0438\u0433\u0430 \u0434\u043e \u043e\u043a\u043e\u0442\u043e (\u043c\u0438\u0433\u0430\u043d\u0435). \u0414\u0432\u043e\u0439\u043a\u0430\u0442\u0430 \u0435 \u043e\u0442 \u0435\u0434\u043d\u0430 \u0441\u0442\u0440\u0430\u043d\u0430; \u043b\u044f\u0432\u0430 \u0438 \u0434\u044f\u0441\u043d\u0430 \u0431\u0443\u0437\u0430 \u2014 \u043e\u0442\u0434\u0435\u043b\u0435\u043d \u0443\u0440\u0435\u0434, \u0432\u0441\u044f\u043a\u0430 \u0441\u044a\u0441 \u0441\u0432\u043e\u044f \u0441\u0438\u043b\u0430."

.field static final CHEEK_EN:Ljava/lang/String; = "Pads along the cheek muscle: the upper under the cheekbone, on the muscle, not on the bone, the lower 2\u20133 cm further towards the mouth corner (not on the lip). Not in front of the ear \u2014 the nerve there reaches the eye (blinking). The pair on one side; left and right cheek \u2014 a pad each, its own strength."

.field public static final CHIN:I = 0x7

.field public static final CHIN_US:I = 0x96

.field public static final FACE:I = 0x5

.field public static final FACE_DRAIN:I = 0x8

.field public static final FACE_DRAIN_B:I = 0x9

.field public static final FACE_HZ_MIN:I = 0x14

.field public static final FACE_PW_MAX:I = 0x96

.field public static final FACE_PW_MIN:I = 0x14

.field public static final FACE_PW_STEP:I = 0x5

.field public static final FACE_RELAX:I = 0xa

.field public static final FACE_TONE:I = 0x6

.field public static final FACE_US:I = 0x64

.field public static final JAW:I = 0xb

.field public static final JAW_US:I = 0x96

.field public static final MASSAGE:I = 0x1

.field public static final MINUTES:[I

.field public static final RECOVER:I = 0x0

.field public static final RELAX_US:I = 0x32

.field public static final RELIEF:I = 0x2

.field public static final SCULPT:[I

.field public static final SCULPT_CHEEK:I = 0xd

.field public static final SCULPT_CHEEK_B:I = 0xe

.field public static final SCULPT_CHIN:I = 0xf

.field public static final SCULPT_DRAIN_MS:I = 0x493e0

.field public static final SCULPT_LIFT_MS:I = 0x927c0

.field public static final SCULPT_LIGHT_MS:I = 0x927c0

.field public static final WARMUP:I = 0x4


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 14
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_1a

    sput-object v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->SCULPT:[I

    .line 15
    const/16 v0, 0xd

    new-array v0, v0, [I

    fill-array-data v0, :array_24

    sput-object v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->ALL:[I

    .line 17
    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_42

    sput-object v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->MINUTES:[I

    return-void

    .line 14
    :array_1a
    .array-data 4
        0xd
        0xe
        0xf
    .end array-data

    .line 15
    :array_24
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
    .end array-data

    .line 17
    :array_42
    .array-data 4
        0xa
        0xf
        0x14
        0x1e
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static activate(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V
    .registers 16

    .prologue
    const/16 v8, 0x1f4

    const/16 v3, 0x12c

    const/4 v9, 0x5

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 244
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 245
    const/16 v4, 0x3c

    const/16 v5, 0x2d0

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 246
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v4

    .line 247
    new-array v11, v9, [I

    fill-array-data v11, :array_5c

    .line 248
    array-length v12, v11

    move v10, v2

    :goto_1d
    if-ge v10, v12, :cond_2a

    aget v7, v11, v10

    move v5, v1

    move v6, v2

    .line 249
    invoke-static/range {v4 .. v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 248
    add-int/lit8 v5, v10, 0x1

    move v10, v5

    goto :goto_1d

    .line 251
    :cond_2a
    const/16 v9, 0xaf

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 252
    const/16 v7, 0xc8

    const/16 v8, 0x28

    const/16 v9, 0x18

    move v5, v1

    move v6, v2

    invoke-static/range {v4 .. v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 253
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v5

    .line 254
    const/16 v8, 0xfa

    const/16 v9, 0x1e

    const/16 v10, 0x168

    move v6, v1

    move v7, v2

    invoke-static/range {v5 .. v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 255
    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v0

    invoke-virtual {v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v2

    add-double v7, v0, v2

    move-object v3, p0

    move-wide v5, p1

    invoke-static/range {v3 .. v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->fill(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;DD)V

    .line 256
    return-void

    .line 247
    :array_5c
    .array-data 4
        0x78
        0xa0
        0xc8
        0xf0
        0x118
    .end array-data
.end method

.method public static aussie(II)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;
    .registers 8

    .prologue
    .line 488
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;-><init>()V

    .line 489
    const/4 v1, 0x1

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-double v2, v1

    const-wide v4, 0x40ed4c0000000000L    # 60000.0

    mul-double/2addr v2, v4

    invoke-static {v0, v2, v3, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->aussie(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;DI)V

    .line 490
    return-object v0
.end method

.method public static aussie(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;DI)V
    .registers 15

    .prologue
    .line 474
    const/4 v0, 0x2

    const/4 v1, 0x4

    invoke-static {v1, p3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 475
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v2

    .line 476
    const/4 v1, 0x2

    const/16 v3, 0x7d0

    const/16 v4, 0x1f40

    invoke-static {v2, v1, v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->aussieHold(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;III)V

    .line 477
    const-wide/16 v4, 0x1

    const-wide v6, 0x40fd4c0000000000L    # 120000.0

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v8

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-int v1, v4

    iput v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->repeat:I

    .line 478
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v1

    .line 479
    const/16 v3, 0xbb8

    const/16 v4, 0x1770

    invoke-static {v1, v0, v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->aussieHold(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;III)V

    .line 480
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 481
    const/4 v3, 0x2

    const/16 v4, 0x7d0

    const/16 v5, 0x1f40

    invoke-static {v0, v3, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->aussieHold(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;III)V

    .line 482
    const-wide/16 v4, 0x1

    const-wide v6, 0x40fd4c0000000000L    # 120000.0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v8

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->repeat:I

    .line 483
    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v2

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v4

    add-double/2addr v4, v2

    move-object v0, p0

    move-wide v2, p1

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->fill(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;DD)V

    .line 484
    return-void
.end method

.method static aussieHold(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;III)V
    .registers 14

    .prologue
    const/16 v9, 0xfa

    const/4 v5, 0x2

    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 453
    new-array v4, p1, [[I

    .line 454
    new-array v0, v5, [I

    fill-array-data v0, :array_5e

    aput-object v0, v4, v1

    move v0, v3

    .line 455
    :goto_f
    if-ge v0, p1, :cond_1c

    .line 456
    new-array v2, v5, [I

    aput v0, v2, v1

    aput v9, v2, v3

    aput-object v2, v4, v0

    .line 455
    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    .line 458
    :cond_1c
    const/4 v5, 0x5

    .line 459
    const/16 v0, 0x14

    array-length v2, v4

    mul-int/lit8 v2, v2, 0x2

    mul-int/lit8 v2, v2, 0x64

    sub-int v2, p2, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 460
    array-length v6, v4

    move v0, v1

    :goto_2c
    if-ge v0, v6, :cond_3a

    aget-object v7, v4, v0

    .line 461
    aget v8, v7, v1

    aget v7, v7, v3

    invoke-static {p0, v8, v7, v5, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->bursts(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIII)V

    .line 460
    add-int/lit8 v0, v0, 0x1

    goto :goto_2c

    .line 463
    :cond_3a
    div-int/lit8 v0, v2, 0x14

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {p0, p1, v9, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->bursts(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIII)V

    .line 464
    array-length v0, v4

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    :goto_47
    if-ltz v2, :cond_5d

    .line 465
    aget-object v0, v4, v2

    aget v6, v0, v1

    aget-object v0, v4, v2

    aget v7, v0, v3

    if-nez v2, :cond_5b

    move v0, p3

    :goto_54
    invoke-static {p0, v6, v7, v5, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->bursts(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIII)V

    .line 464
    add-int/lit8 v0, v2, -0x1

    move v2, v0

    goto :goto_47

    :cond_5b
    move v0, v1

    .line 465
    goto :goto_54

    .line 467
    :cond_5d
    return-void

    .line 454
    :array_5e
    .array-data 4
        0x1
        0x7d
    .end array-data
.end method

.method public static build(II)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;
    .registers 10

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    .line 184
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;-><init>()V

    .line 185
    invoke-static {v6, p1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-double v2, v1

    const-wide v4, 0x40ed4c0000000000L    # 60000.0

    mul-double/2addr v2, v4

    .line 186
    packed-switch p0, :pswitch_data_56

    .line 202
    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->recover(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V

    .line 204
    :goto_18
    return-object v0

    .line 187
    :pswitch_19
    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->massage(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V

    goto :goto_18

    .line 188
    :pswitch_1d
    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->relief(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V

    goto :goto_18

    .line 189
    :pswitch_21
    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->activate(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V

    goto :goto_18

    .line 190
    :pswitch_25
    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->warmup(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V

    goto :goto_18

    .line 191
    :pswitch_29
    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->face(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V

    goto :goto_18

    .line 192
    :pswitch_2d
    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->faceTone(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V

    goto :goto_18

    .line 193
    :pswitch_31
    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->chin(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V

    goto :goto_18

    .line 194
    :pswitch_35
    invoke-static {v0, v2, v3, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->drain(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;DZ)V

    goto :goto_18

    .line 195
    :pswitch_39
    invoke-static {v0, v2, v3, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->drain(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;DZ)V

    goto :goto_18

    .line 196
    :pswitch_3d
    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->relax(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V

    goto :goto_18

    .line 197
    :pswitch_41
    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->jaw(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V

    goto :goto_18

    .line 198
    :pswitch_45
    const/4 v1, 0x4

    invoke-static {v0, v2, v3, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->aussie(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;DI)V

    goto :goto_18

    .line 199
    :pswitch_4a
    invoke-static {v0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->sculptCheek(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Z)V

    goto :goto_18

    .line 200
    :pswitch_4e
    invoke-static {v0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->sculptCheek(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Z)V

    goto :goto_18

    .line 201
    :pswitch_52
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->sculptChin(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;)V

    goto :goto_18

    .line 186
    :pswitch_data_56
    .packed-switch 0x1
        :pswitch_19
        :pswitch_1d
        :pswitch_21
        :pswitch_25
        :pswitch_29
        :pswitch_2d
        :pswitch_31
        :pswitch_35
        :pswitch_39
        :pswitch_3d
        :pswitch_41
        :pswitch_45
        :pswitch_4a
        :pswitch_4e
        :pswitch_52
    .end packed-switch
.end method

.method static bursts(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIII)V
    .registers 12

    .prologue
    const/16 v4, 0x2710

    const/4 v6, 0x1

    .line 441
    rsub-int/lit8 v2, p1, 0x14

    .line 442
    if-le p3, v6, :cond_f

    .line 443
    add-int/lit8 v1, p3, -0x1

    move-object v0, p0

    move v3, p2

    move v5, p1

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 445
    :cond_f
    add-int/2addr v2, p4

    move-object v0, p0

    move v1, v6

    move v3, p2

    move v5, p1

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 446
    return-void
.end method

.method static chin(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V
    .registers 12

    .prologue
    const/16 v8, 0x7d0

    const/16 v7, 0x64

    const/16 v5, 0x1f40

    const/16 v1, 0x1e

    .line 353
    invoke-static {p0, v1, v7, v8, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->wake(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;IIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v6

    .line 354
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 355
    const/4 v2, 0x4

    new-array v2, v2, [I

    fill-array-data v2, :array_34

    const/16 v3, 0x96

    const/16 v4, 0xc80

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->hold(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;I[IIII)V

    .line 356
    invoke-static {p0, v1, v7, v8, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->wake(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;IIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v1

    .line 357
    invoke-virtual {v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v2

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v4

    add-double v6, v2, v4

    move-object v2, p0

    move-object v3, v0

    move-wide v4, p1

    invoke-static/range {v2 .. v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->fill(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;DD)V

    .line 358
    return-void

    .line 355
    nop

    :array_34
    .array-data 4
        0x46
        0x64
        0x7d
        0x8c
    .end array-data
.end method

.method public static defaultMinutes(I)I
    .registers 4

    .prologue
    const/16 v2, 0x14

    const/16 v0, 0xf

    const/16 v1, 0xa

    .line 119
    packed-switch p0, :pswitch_data_1c

    :pswitch_9
    move v0, v2

    .line 134
    :goto_a
    :pswitch_a
    return v0

    :pswitch_b
    move v0, v1

    .line 122
    goto :goto_a

    :pswitch_d
    move v0, v1

    .line 123
    goto :goto_a

    :pswitch_f
    move v0, v1

    .line 124
    goto :goto_a

    :pswitch_11
    move v0, v1

    .line 125
    goto :goto_a

    :pswitch_13
    move v0, v1

    .line 127
    goto :goto_a

    :pswitch_15
    move v0, v2

    .line 128
    goto :goto_a

    :pswitch_17
    move v0, v1

    .line 130
    goto :goto_a

    .line 133
    :pswitch_19
    const/16 v0, 0x19

    goto :goto_a

    .line 119
    :pswitch_data_1c
    .packed-switch 0x1
        :pswitch_a
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_d
        :pswitch_f
        :pswitch_11
        :pswitch_13
        :pswitch_13
        :pswitch_15
        :pswitch_a
        :pswitch_17
        :pswitch_a
        :pswitch_a
        :pswitch_19
    .end packed-switch
.end method

.method public static detail(IZ)Ljava/lang/String;
    .registers 3

    .prologue
    .line 68
    packed-switch p0, :pswitch_data_74

    .line 114
    :pswitch_3
    if-eqz p1, :cond_70

    const-string v0, "4 \u2192 12 \u2192 4 Hz \u00b7 250 \u00b5s"

    :goto_7
    return-object v0

    .line 69
    :pswitch_8
    if-eqz p1, :cond_d

    const-string v0, "3\u20138 Hz \u00b7 250 \u00b5s, \u0431\u0435\u0437 \u043f\u0430\u0443\u0437\u0430"

    goto :goto_7

    :cond_d
    const-string v0, "3\u20138 Hz \u00b7 250 \u00b5s, continuous"

    goto :goto_7

    .line 70
    :pswitch_10
    if-eqz p1, :cond_15

    const-string v0, "\u0421\u0435\u0440\u0438\u0438 \u043e\u0442 80 Hz \u043f\u043e 0,1 s \u0434\u0432\u0430 \u043f\u044a\u0442\u0438 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430 + 4 Hz \u00b7 200 \u00b5s"

    goto :goto_7

    .line 71
    :cond_15
    const-string v0, "80 Hz bursts of 0.1 s twice a second + 4 Hz \u00b7 200 \u00b5s"

    goto :goto_7

    .line 72
    :pswitch_18
    if-eqz p1, :cond_1d

    const-string v0, "\u0421\u0435\u0440\u0438\u0438 \u043e\u0442 100 Hz (7 \u0438 5 \u0438\u043c\u043f\u0443\u043b\u0441\u0430) 2\u20133 \u043f\u044a\u0442\u0438 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430 \u00b7 150 \u00b5s"

    goto :goto_7

    .line 73
    :cond_1d
    const-string v0, "100 Hz bursts (7 and 5 pulses) 2\u20133 times a second \u00b7 150 \u00b5s"

    goto :goto_7

    .line 74
    :pswitch_20
    if-eqz p1, :cond_25

    const-string v0, "50 Hz \u00b7 300 \u00b5s \u0437\u0430 4 s \u0441 \u043f\u043b\u0430\u0432\u043d\u043e \u043a\u0430\u0447\u0432\u0430\u043d\u0435, 6 s \u043f\u043e\u0447\u0438\u0432\u043a\u0430 \u043d\u0430 4 Hz"

    goto :goto_7

    .line 75
    :cond_25
    const-string v0, "50 Hz \u00b7 300 \u00b5s for 4 s with a soft rise, 6 s rest at 4 Hz"

    goto :goto_7

    .line 76
    :pswitch_28
    if-eqz p1, :cond_2d

    .line 78
    const-string v0, "70 Hz \u00b7 100 \u00b5s: 3 s \u0441 \u043f\u043b\u0430\u0432\u043d\u043e \u043a\u0430\u0447\u0432\u0430\u043d\u0435 \u0438 \u0441\u043f\u0443\u0441\u043a\u0430\u043d\u0435, 6 s \u0442\u0438\u0448\u0438\u043d\u0430; \u0432\u043a\u043b\u044e\u0447\u0432\u0430\u043d\u0435 2 min (2 s : 8 s), \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u043d\u0435 2 min \u043d\u0430 30 Hz. \u041d\u0438\u0449\u043e \u043f\u043e\u0434 20 Hz \u2014 \u043d\u0430 \u043b\u0438\u0446\u0435\u0442\u043e \u043f\u043e\u0442\u0440\u0435\u043f\u0432\u0430\u043d\u0438\u044f\u0442\u0430 \u0441\u0430 \u043d\u0435\u043f\u0440\u0438\u044f\u0442\u043d\u0438. \u0415\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438 \u043f\u043e \u043b\u0438\u043d\u0438\u044f\u0442\u0430 \u043d\u0430 \u0441\u043a\u0443\u043b\u043e\u0432\u0438\u044f \u043c\u0443\u0441\u043a\u0443\u043b: \u0433\u043e\u0440\u043d\u0438\u044f\u0442 \u043f\u043e\u0434 \u0441\u043a\u0443\u043b\u0430\u0442\u0430, \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0430, \u043d\u0435 \u0432\u044a\u0440\u0445\u0443 \u043a\u043e\u0441\u0442\u0442\u0430, \u0434\u043e\u043b\u043d\u0438\u044f\u0442 2\u20133 cm \u043f\u043e-\u043d\u0430\u0434\u043e\u043b\u0443 \u043a\u044a\u043c \u044a\u0433\u044a\u043b\u0430 \u043d\u0430 \u0443\u0441\u0442\u0430\u0442\u0430 (\u043d\u0435 \u043d\u0430 \u0443\u0441\u0442\u043d\u0430\u0442\u0430). \u041d\u0435 \u043f\u0440\u0435\u0434 \u0443\u0445\u043e\u0442\u043e \u2014 \u0442\u0430\u043c \u043d\u0435\u0440\u0432\u044a\u0442 \u0441\u0442\u0438\u0433\u0430 \u0434\u043e \u043e\u043a\u043e\u0442\u043e (\u043c\u0438\u0433\u0430\u043d\u0435). \u0414\u0432\u043e\u0439\u043a\u0430\u0442\u0430 \u0435 \u043e\u0442 \u0435\u0434\u043d\u0430 \u0441\u0442\u0440\u0430\u043d\u0430; \u043b\u044f\u0432\u0430 \u0438 \u0434\u044f\u0441\u043d\u0430 \u0431\u0443\u0437\u0430 \u2014 \u043e\u0442\u0434\u0435\u043b\u0435\u043d \u0443\u0440\u0435\u0434, \u0432\u0441\u044f\u043a\u0430 \u0441\u044a\u0441 \u0441\u0432\u043e\u044f \u0441\u0438\u043b\u0430. \u041a\u0443\u0440\u0441: 2 \u0441\u0435\u0434\u043c\u0438\u0446\u0438 \u043f\u043e 10 min 3 \u043f\u044a\u0442\u0438, \u043f\u043e\u0441\u043b\u0435 20 min 5 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e, 12 \u0441\u0435\u0434\u043c\u0438\u0446\u0438."

    goto :goto_7

    .line 81
    :cond_2d
    const-string v0, "70 Hz \u00b7 100 \u00b5s: 3 s with a soft rise and fall, 6 s silence; 2 min wake-up (2 s : 8 s), 2 min let-go at 30 Hz. Nothing under 20 Hz \u2014 twitches are unpleasant on the face. Pads along the cheek muscle: the upper under the cheekbone, on the muscle, not on the bone, the lower 2\u20133 cm further towards the mouth corner (not on the lip). Not in front of the ear \u2014 the nerve there reaches the eye (blinking). The pair on one side; left and right cheek \u2014 a pad each, its own strength. Course: 2 weeks of 10 min 3 times, then 20 min 5 times a week, 12 weeks."

    goto :goto_7

    .line 82
    :pswitch_30
    if-eqz p1, :cond_35

    .line 83
    const-string v0, "35 Hz \u00b7 100 \u00b5s: 5 s \u043c\u0435\u043a\u043e \u0441\u0442\u044f\u0433\u0430\u043d\u0435, 5 s \u0442\u0438\u0448\u0438\u043d\u0430 \u2014 \u0443\u043c\u043e\u0440\u044f\u0432\u0430 \u043c\u043d\u043e\u0433\u043e \u043f\u043e-\u0431\u0430\u0432\u043d\u043e \u043e\u0442 70 Hz. \u0415\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438 \u043f\u043e \u043b\u0438\u043d\u0438\u044f\u0442\u0430 \u043d\u0430 \u0441\u043a\u0443\u043b\u043e\u0432\u0438\u044f \u043c\u0443\u0441\u043a\u0443\u043b: \u0433\u043e\u0440\u043d\u0438\u044f\u0442 \u043f\u043e\u0434 \u0441\u043a\u0443\u043b\u0430\u0442\u0430, \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0430, \u043d\u0435 \u0432\u044a\u0440\u0445\u0443 \u043a\u043e\u0441\u0442\u0442\u0430, \u0434\u043e\u043b\u043d\u0438\u044f\u0442 2\u20133 cm \u043f\u043e-\u043d\u0430\u0434\u043e\u043b\u0443 \u043a\u044a\u043c \u044a\u0433\u044a\u043b\u0430 \u043d\u0430 \u0443\u0441\u0442\u0430\u0442\u0430 (\u043d\u0435 \u043d\u0430 \u0443\u0441\u0442\u043d\u0430\u0442\u0430). \u041d\u0435 \u043f\u0440\u0435\u0434 \u0443\u0445\u043e\u0442\u043e \u2014 \u0442\u0430\u043c \u043d\u0435\u0440\u0432\u044a\u0442 \u0441\u0442\u0438\u0433\u0430 \u0434\u043e \u043e\u043a\u043e\u0442\u043e (\u043c\u0438\u0433\u0430\u043d\u0435). \u0414\u0432\u043e\u0439\u043a\u0430\u0442\u0430 \u0435 \u043e\u0442 \u0435\u0434\u043d\u0430 \u0441\u0442\u0440\u0430\u043d\u0430; \u043b\u044f\u0432\u0430 \u0438 \u0434\u044f\u0441\u043d\u0430 \u0431\u0443\u0437\u0430 \u2014 \u043e\u0442\u0434\u0435\u043b\u0435\u043d \u0443\u0440\u0435\u0434, \u0432\u0441\u044f\u043a\u0430 \u0441\u044a\u0441 \u0441\u0432\u043e\u044f \u0441\u0438\u043b\u0430. \u0421\u043b\u0435\u0434 \u043a\u0443\u0440\u0441\u0430 \u0437\u0430 \u043f\u043e\u0432\u0434\u0438\u0433\u0430\u043d\u0435: 10\u201315 min 2\u20133 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e."

    goto :goto_7

    .line 85
    :cond_35
    const-string v0, "35 Hz \u00b7 100 \u00b5s: 5 s soft hold, 5 s silence \u2014 tires far slower than 70 Hz. Pads along the cheek muscle: the upper under the cheekbone, on the muscle, not on the bone, the lower 2\u20133 cm further towards the mouth corner (not on the lip). Not in front of the ear \u2014 the nerve there reaches the eye (blinking). The pair on one side; left and right cheek \u2014 a pad each, its own strength. After the lift course: 10\u201315 min 2\u20133 times a week."

    goto :goto_7

    .line 86
    :pswitch_38
    if-eqz p1, :cond_3d

    const-string v0, "30 Hz \u00b7 150 \u00b5s: 4 s \u0441\u0442\u044f\u0433\u0430\u043d\u0435, 8 s \u0442\u0438\u0448\u0438\u043d\u0430 (\u043c\u0430\u043b\u043a\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u2014 \u043d\u0438\u0441\u043a\u0430 \u0447\u0435\u0441\u0442\u043e\u0442\u0430). \u0414\u0432\u0430\u0442\u0430 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0430 \u043f\u043e\u0434 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430, \u0432\u043b\u044f\u0432\u043e \u0438 \u0432\u0434\u044f\u0441\u043d\u043e \u043e\u0442 \u0441\u0440\u0435\u0434\u0430\u0442\u0430, \u043c\u0435\u0436\u0434\u0443 \u043a\u043e\u0441\u0442\u0442\u0430 \u043d\u0430 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430 \u0438 \u043f\u043e\u0434\u0435\u0437\u0438\u0447\u043d\u0430\u0442\u0430 \u043a\u043e\u0441\u0442; \u043d\u0438\u043a\u043e\u0433\u0430 \u043e\u0442\u0441\u0442\u0440\u0430\u043d\u0438 \u043d\u0430 \u0448\u0438\u044f\u0442\u0430. \u0421\u0435\u0434\u043d\u0430\u043b, \u0431\u0435\u0437 \u0445\u0440\u0430\u043d\u0430 \u0438 \u0432\u043e\u0434\u0430 \u2014 \u0442\u043e\u043a\u044a\u0442 \u0434\u0432\u0438\u0436\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u043d\u0430 \u043f\u0440\u0435\u0433\u043b\u044a\u0449\u0430\u043d\u0435\u0442\u043e. \u0415\u0444\u0435\u043a\u0442 \u0437\u0430 \u043a\u043e\u043d\u0442\u0443\u0440\u0430 \u043d\u0435 \u0435 \u0434\u043e\u043a\u0430\u0437\u0430\u043d."

    goto :goto_7

    .line 89
    :cond_3d
    const-string v0, "30 Hz \u00b7 150 \u00b5s: 4 s hold, 8 s silence (small muscles \u2014 low rate). Both pads under the chin, left and right of the midline, between the chin bone and the hyoid; never on the side of the neck. Seated, no food or drink \u2014 the current moves the swallowing muscles. A contour effect is not proven."

    goto :goto_7

    .line 93
    :pswitch_40
    if-eqz p1, :cond_45

    const-string v0, "30 Hz \u00b7 100 \u00b5s: 1 s \u0441\u0442\u044f\u0433\u0430\u043d\u0435, 2 s \u043e\u0442\u0434\u0438\u0445; \u0432\u0442\u043e\u0440\u0430\u0442\u0430 \u0431\u0443\u0437\u0430 \u0441\u044a\u0441 \u0437\u0430\u043a\u044a\u0441\u043d\u0435\u043d\u0438\u0435 1,5 s \u2014 \u0432\u044a\u043b\u043d\u0430"

    goto :goto_7

    .line 94
    :cond_45
    const-string v0, "30 Hz \u00b7 100 \u00b5s: 1 s hold, 2 s rest; the second cheek 1.5 s later \u2014 a wave"

    goto :goto_7

    .line 95
    :pswitch_48
    if-eqz p1, :cond_4d

    const-string v0, "100 Hz \u00b7 50 \u00b5s, \u0441\u0430\u043c\u043e \u0441\u0435\u0442\u0438\u0432\u043d\u043e \u2014 \u0431\u0435\u0437 \u0434\u0432\u0438\u0436\u0435\u043d\u0438\u0435; \u0432\u0441\u0435\u043a\u0438 \u0446\u0443\u0433 \u0437\u0430\u043f\u043e\u0447\u0432\u0430 \u043c\u0435\u043a\u043e"

    goto :goto_7

    .line 96
    :cond_4d
    const-string v0, "100 Hz \u00b7 50 \u00b5s, sensory only \u2014 no movement; every train starts soft"

    goto :goto_7

    .line 97
    :pswitch_50
    if-eqz p1, :cond_55

    const-string v0, "\u0421\u0435\u0440\u0438\u0438 \u043e\u0442 7 \u0438\u043c\u043f\u0443\u043b\u0441\u0430 \u043f\u0440\u0438 100 Hz, 2 \u043f\u044a\u0442\u0438 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430 \u00b7 150 \u00b5s; \u0441\u043c\u0435\u043d\u044f \u0441\u0435 \u0441 3 \u0441\u0435\u0440\u0438\u0438 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430"

    goto :goto_7

    .line 98
    :cond_55
    const-string v0, "Bursts of 7 pulses at 100 Hz, twice a second \u00b7 150 \u00b5s; alternates with 3 a second"

    goto :goto_7

    .line 100
    :pswitch_58
    if-eqz p1, :cond_5d

    const-string v0, "\u0414\u0440\u0435\u043d\u0430\u0436 5 min: 30 Hz \u00b7 100 \u00b5s, 1 s : 2 s (\u0432\u0442\u043e\u0440\u0430\u0442\u0430 \u0431\u0443\u0437\u0430 1,5 s \u043f\u043e-\u043a\u044a\u0441\u043d\u043e); \u043b\u0438\u0444\u0442\u0438\u043d\u0433 10 min: 70 Hz \u00b7 100 \u00b5s, 3 s : 6 s; \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0430\u0442\u0430 \u043c\u0438\u043d\u0443\u0442\u0430 \u2014 \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u043d\u0435 30 Hz 2 s : 8 s."

    goto :goto_7

    .line 102
    :cond_5d
    const-string v0, "Drainage 5 min: 30 Hz \u00b7 100 \u00b5s, 1 s : 2 s (the second cheek 1.5 s later); lift 10 min: 70 Hz \u00b7 100 \u00b5s, 3 s : 6 s; the last minute \u2014 let-go 30 Hz 2 s : 8 s."

    goto :goto_7

    .line 104
    :pswitch_60
    if-eqz p1, :cond_65

    const-string v0, "\u0414\u0440\u0435\u043d\u0430\u0436 5 min: 30 Hz \u00b7 100 \u00b5s, 1 s : 2 s; \u0441\u0442\u044f\u0433\u0430\u043d\u0435 19 min: 30 Hz \u00b7 100 \u00b5s, 4 s : 8 s; \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0430\u0442\u0430 \u043c\u0438\u043d\u0443\u0442\u0430 \u2014 \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u043d\u0435. \u0418\u043c\u043f\u0443\u043b\u0441\u044a\u0442 \u0435 \u043a\u0430\u0442\u043e \u043d\u0430 \u0431\u0443\u0437\u0438\u0442\u0435, \u0437\u0430 \u0434\u0430 \u0432\u0430\u0436\u0438 \u0435\u0434\u043d\u0430 \u0441\u0438\u043b\u0430."

    goto :goto_7

    .line 106
    :cond_65
    const-string v0, "Drainage 5 min: 30 Hz \u00b7 100 \u00b5s, 1 s : 2 s; firming 19 min: 30 Hz \u00b7 100 \u00b5s, 4 s : 8 s; the last minute \u2014 let-go. The pulse is the cheeks\' so one strength holds."

    goto :goto_7

    .line 108
    :pswitch_68
    if-eqz p1, :cond_6d

    .line 110
    const-string v0, "\u0410\u0432\u0441\u0442\u0440\u0430\u043b\u0438\u0439\u0441\u043a\u0438 \u0442\u043e\u043a: \u043d\u043e\u0441\u0435\u0449\u0430 1000 Hz (\u0438\u043c\u043f\u0443\u043b\u0441\u0438 250 \u00b5s), \u043f\u0430\u043a\u0435\u0442\u0438 \u043f\u043e 2\u20134 ms 50 \u043f\u044a\u0442\u0438 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430 (\u0437\u0430\u043f\u044a\u043b\u0432\u0430\u043d\u0435 10\u201320 %). 3 s \u0441 \u043f\u043b\u0430\u0432\u043d\u043e \u043a\u0430\u0447\u0432\u0430\u043d\u0435 \u0438 \u0441\u043f\u0443\u0441\u043a\u0430\u043d\u0435, 6 s \u0442\u0438\u0448\u0438\u043d\u0430; \u0432\u043a\u043b\u044e\u0447\u0432\u0430\u043d\u0435 \u0438 \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u043d\u0435 \u043f\u043e 2 min \u0441 \u043f\u0430\u043a\u0435\u0442\u0438 2 ms. 4 ms = \u043d\u0430\u0439-\u0441\u0438\u043b\u043d\u043e \u0441\u0432\u0438\u0432\u0430\u043d\u0435, 2 ms = \u043d\u0430\u0439-\u043c\u0435\u043a\u043e. \u0415\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438 \u043f\u043e \u043b\u0438\u043d\u0438\u044f\u0442\u0430 \u043d\u0430 \u0441\u043a\u0443\u043b\u043e\u0432\u0438\u044f \u043c\u0443\u0441\u043a\u0443\u043b: \u0433\u043e\u0440\u043d\u0438\u044f\u0442 \u043f\u043e\u0434 \u0441\u043a\u0443\u043b\u0430\u0442\u0430, \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0430, \u043d\u0435 \u0432\u044a\u0440\u0445\u0443 \u043a\u043e\u0441\u0442\u0442\u0430, \u0434\u043e\u043b\u043d\u0438\u044f\u0442 2\u20133 cm \u043f\u043e-\u043d\u0430\u0434\u043e\u043b\u0443 \u043a\u044a\u043c \u044a\u0433\u044a\u043b\u0430 \u043d\u0430 \u0443\u0441\u0442\u0430\u0442\u0430 (\u043d\u0435 \u043d\u0430 \u0443\u0441\u0442\u043d\u0430\u0442\u0430). \u041d\u0435 \u043f\u0440\u0435\u0434 \u0443\u0445\u043e\u0442\u043e \u2014 \u0442\u0430\u043c \u043d\u0435\u0440\u0432\u044a\u0442 \u0441\u0442\u0438\u0433\u0430 \u0434\u043e \u043e\u043a\u043e\u0442\u043e (\u043c\u0438\u0433\u0430\u043d\u0435). \u0414\u0432\u043e\u0439\u043a\u0430\u0442\u0430 \u0435 \u043e\u0442 \u0435\u0434\u043d\u0430 \u0441\u0442\u0440\u0430\u043d\u0430; \u043b\u044f\u0432\u0430 \u0438 \u0434\u044f\u0441\u043d\u0430 \u0431\u0443\u0437\u0430 \u2014 \u043e\u0442\u0434\u0435\u043b\u0435\u043d \u0443\u0440\u0435\u0434, \u0432\u0441\u044f\u043a\u0430 \u0441\u044a\u0441 \u0441\u0432\u043e\u044f \u0441\u0438\u043b\u0430."

    goto :goto_7

    .line 113
    :cond_6d
    const-string v0, "Aussie current: a 1000 Hz carrier (250 \u00b5s pulses) in 2\u20134 ms bursts 50 times a second (10\u201320 % duty). 3 s with a soft rise and fall, 6 s silence; 2 min wake-up and let-go in 2 ms bursts. 4 ms = the strongest contraction, 2 ms = the softest. Pads along the cheek muscle: the upper under the cheekbone, on the muscle, not on the bone, the lower 2\u20133 cm further towards the mouth corner (not on the lip). Not in front of the ear \u2014 the nerve there reaches the eye (blinking). The pair on one side; left and right cheek \u2014 a pad each, its own strength."

    goto :goto_7

    .line 114
    :cond_70
    const-string v0, "4 \u2192 12 \u2192 4 Hz \u00b7 250 \u00b5s"

    goto :goto_7

    .line 68
    nop

    :pswitch_data_74
    .packed-switch 0x0
        :pswitch_8
        :pswitch_10
        :pswitch_18
        :pswitch_20
        :pswitch_3
        :pswitch_28
        :pswitch_30
        :pswitch_38
        :pswitch_40
        :pswitch_40
        :pswitch_48
        :pswitch_50
        :pswitch_68
        :pswitch_58
        :pswitch_58
        :pswitch_60
    .end packed-switch
.end method

.method static drain(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;DZ)V
    .registers 15

    .prologue
    const/16 v8, 0x7d0

    const/16 v2, 0x5dc

    const/16 v10, 0x46

    const/16 v9, 0x1e

    const/4 v1, 0x1

    .line 389
    if-eqz p3, :cond_17

    .line 390
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 391
    const/16 v3, 0x32

    const/16 v4, 0x12c

    move v5, v1

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 393
    :cond_17
    const/16 v0, 0x3e8

    const/16 v3, 0xbb8

    invoke-static {p0, v9, v10, v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->wake(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;IIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 394
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v3

    .line 395
    const/4 v1, 0x2

    new-array v5, v1, [I

    fill-array-data v5, :array_4e

    const/16 v6, 0x64

    const/16 v7, 0x258

    move v4, v9

    invoke-static/range {v3 .. v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->hold(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;I[IIII)V

    .line 396
    const/16 v1, 0x1f40

    invoke-static {p0, v9, v10, v8, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->wake(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;IIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v1

    .line 397
    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v4

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v0

    add-double/2addr v0, v4

    if-eqz p3, :cond_4b

    :goto_42
    int-to-double v4, v2

    add-double v6, v0, v4

    move-object v2, p0

    move-wide v4, p1

    invoke-static/range {v2 .. v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->fill(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;DD)V

    .line 398
    return-void

    .line 397
    :cond_4b
    const/4 v2, 0x0

    goto :goto_42

    .line 395
    nop

    :array_4e
    .array-data 4
        0x3c
        0x50
    .end array-data
.end method

.method static face(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V
    .registers 12

    .prologue
    const/16 v8, 0x1f40

    const/16 v7, 0x7d0

    const/16 v1, 0x46

    .line 332
    invoke-static {p0, v1, v1, v7, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->wake(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;IIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v6

    .line 333
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 334
    const/4 v2, 0x4

    new-array v2, v2, [I

    fill-array-data v2, :array_36

    const/16 v3, 0x64

    const/16 v4, 0x898

    const/16 v5, 0x1770

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->hold(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;I[IIII)V

    .line 335
    const/16 v2, 0x1e

    invoke-static {p0, v2, v1, v7, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->wake(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;IIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v1

    .line 336
    invoke-virtual {v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v2

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v4

    add-double v6, v2, v4

    move-object v2, p0

    move-object v3, v0

    move-wide v4, p1

    invoke-static/range {v2 .. v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->fill(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;DD)V

    .line 337
    return-void

    .line 334
    nop

    :array_36
    .array-data 4
        0x32
        0x41
        0x50
        0x5a
    .end array-data
.end method

.method public static faceFile(III)I
    .registers 9

    .prologue
    const/4 v0, 0x7

    const/4 v1, 0x5

    const/4 v5, 0x3

    const/16 v2, 0x8

    const/4 v4, 0x1

    .line 271
    const/16 v3, 0x9

    if-ne p1, v3, :cond_10

    move v3, v4

    .line 272
    :goto_b
    packed-switch p0, :pswitch_data_46

    move v0, v1

    .line 293
    :cond_f
    :goto_f
    :pswitch_f
    return v0

    .line 271
    :cond_10
    const/4 v3, 0x0

    goto :goto_b

    .line 273
    :pswitch_12
    const/4 v0, 0x6

    goto :goto_f

    .line 274
    :pswitch_14
    if-nez v3, :cond_f

    move v0, v1

    goto :goto_f

    .line 277
    :pswitch_18
    if-eqz v3, :cond_1c

    move v0, v2

    .line 278
    goto :goto_f

    .line 280
    :cond_1c
    if-ge p2, v5, :cond_20

    if-ne p1, v4, :cond_23

    :cond_20
    const/16 v0, 0x9

    goto :goto_f

    :cond_23
    move v0, v2

    goto :goto_f

    .line 281
    :pswitch_25
    const/16 v0, 0xa

    goto :goto_f

    .line 283
    :pswitch_28
    if-ne p1, v2, :cond_2d

    const/16 v0, 0xa

    goto :goto_f

    :cond_2d
    const/16 v0, 0xb

    goto :goto_f

    .line 284
    :pswitch_30
    const/16 v0, 0xb

    goto :goto_f

    .line 286
    :pswitch_33
    const/16 v0, 0xc

    goto :goto_f

    .line 289
    :pswitch_36
    if-eqz v3, :cond_3b

    .line 290
    const/16 v0, 0xf

    goto :goto_f

    .line 292
    :cond_3b
    if-ge p2, v5, :cond_3f

    if-ne p1, v4, :cond_42

    :cond_3f
    const/16 v0, 0xe

    goto :goto_f

    :cond_42
    const/16 v0, 0xd

    goto :goto_f

    .line 272
    nop

    :pswitch_data_46
    .packed-switch 0x1
        :pswitch_12
        :pswitch_18
        :pswitch_25
        :pswitch_30
        :pswitch_f
        :pswitch_14
        :pswitch_28
        :pswitch_33
        :pswitch_36
    .end packed-switch
.end method

.method static faceTone(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V
    .registers 12

    .prologue
    const/16 v7, 0x46

    const/16 v1, 0x23

    .line 341
    const/16 v0, 0xbb8

    const/16 v2, 0x1b58

    invoke-static {p0, v1, v7, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->wake(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;IIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v6

    .line 342
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 343
    const/4 v2, 0x3

    new-array v2, v2, [I

    fill-array-data v2, :array_3c

    const/16 v3, 0x64

    const/16 v4, 0x1130

    const/16 v5, 0x1388

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->hold(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;I[IIII)V

    .line 344
    const/16 v1, 0x1e

    const/16 v2, 0x7d0

    const/16 v3, 0x1f40

    invoke-static {p0, v1, v7, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->wake(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;IIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v1

    .line 345
    invoke-virtual {v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v2

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v4

    add-double v6, v2, v4

    move-object v2, p0

    move-object v3, v0

    move-wide v4, p1

    invoke-static/range {v2 .. v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->fill(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;DD)V

    .line 346
    return-void

    .line 343
    nop

    :array_3c
    .array-data 4
        0x32
        0x46
        0x55
    .end array-data
.end method

.method public static feel(IZ)Ljava/lang/String;
    .registers 3

    .prologue
    .line 44
    packed-switch p0, :pswitch_data_74

    .line 62
    :pswitch_3
    if-eqz p1, :cond_70

    const-string v0, "\u0412\u044a\u043b\u043d\u0430 \u043e\u0442 \u0431\u0430\u0432\u043d\u043e \u043a\u044a\u043c \u043f\u043e-\u0431\u044a\u0440\u0437\u043e \u0438 \u043e\u0431\u0440\u0430\u0442\u043d\u043e"

    :goto_7
    return-object v0

    .line 45
    :pswitch_8
    if-eqz p1, :cond_d

    const-string v0, "\u041b\u0435\u043a\u043e \u043f\u043e\u0442\u0440\u0435\u043f\u0432\u0430\u043d\u0435, \u043a\u043e\u0435\u0442\u043e \u0440\u0430\u0437\u0434\u0432\u0438\u0436\u0432\u0430 \u0443\u043c\u043e\u0440\u0435\u043d\u0438\u044f \u043c\u0443\u0441\u043a\u0443\u043b"

    goto :goto_7

    :cond_d
    const-string v0, "Gentle twitches that flush a tired muscle"

    goto :goto_7

    .line 46
    :pswitch_10
    if-eqz p1, :cond_15

    const-string v0, "\u041c\u0435\u043a\u043e \u043c\u0435\u0441\u0435\u043d\u0435 \u0438 \u043f\u043e\u0442\u0443\u043f\u0432\u0430\u043d\u0435"

    goto :goto_7

    :cond_15
    const-string v0, "Soft kneading and tapping"

    goto :goto_7

    .line 47
    :pswitch_18
    if-eqz p1, :cond_1d

    const-string v0, "\u0411\u044a\u0440\u0437\u0438 \u0442\u0440\u044a\u043f\u043a\u0438, \u043a\u043e\u0438\u0442\u043e \u0437\u0430\u0433\u043b\u0443\u0448\u0430\u0432\u0430\u0442 \u0431\u043e\u043b\u043a\u0430\u0442\u0430"

    goto :goto_7

    :cond_1d
    const-string v0, "Quick tingles that quiet the pain"

    goto :goto_7

    .line 48
    :pswitch_20
    if-eqz p1, :cond_25

    const-string v0, "\u041a\u0440\u0430\u0442\u043a\u0438 \u0441\u0438\u043b\u043d\u0438 \u0441\u0432\u0438\u0432\u0430\u043d\u0438\u044f \u0441 \u0434\u044a\u043b\u0433\u0430 \u043f\u043e\u0447\u0438\u0432\u043a\u0430"

    goto :goto_7

    :cond_25
    const-string v0, "Short strong contractions, long rest"

    goto :goto_7

    .line 49
    :pswitch_28
    if-eqz p1, :cond_2d

    const-string v0, "\u0411\u0443\u0437\u0430\u0442\u0430 \u0441\u0435 \u043f\u043e\u0432\u0434\u0438\u0433\u0430 \u0437\u0430 3 s \u0438 \u043f\u043e\u0447\u0438\u0432\u0430 6 s \u00b7 \u0443\u0440\u0435\u0434 \u0437\u0430 \u0432\u0441\u044f\u043a\u0430 \u0431\u0443\u0437\u0430, \u0441\u0432\u043e\u044f \u0441\u0438\u043b\u0430"

    goto :goto_7

    .line 50
    :cond_2d
    const-string v0, "The cheek lifts for 3 s and rests 6 s \u00b7 a pad per cheek, its own strength"

    goto :goto_7

    .line 51
    :pswitch_30
    if-eqz p1, :cond_35

    const-string v0, "\u041f\u043e-\u0434\u044a\u043b\u0433\u043e \u043c\u0435\u043a\u043e \u0441\u0442\u044f\u0433\u0430\u043d\u0435 \u00b7 \u043f\u043e\u0434\u0434\u0440\u044a\u0436\u043a\u0430 \u0441\u043b\u0435\u0434 \u043a\u0443\u0440\u0441\u0430"

    goto :goto_7

    :cond_35
    const-string v0, "Longer soft holds \u00b7 upkeep after the course"

    goto :goto_7

    .line 52
    :pswitch_38
    if-eqz p1, :cond_3d

    const-string v0, "\u0421\u0442\u044f\u0433\u0430\u043d\u0435 \u043f\u043e\u0434 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430 \u00b7 \u0441\u0435\u0434\u043d\u0430\u043b, \u0431\u0435\u0437 \u0445\u0440\u0430\u043d\u0430 \u0438 \u0432\u043e\u0434\u0430"

    goto :goto_7

    :cond_3d
    const-string v0, "Firming under the chin \u00b7 seated, no food or drink"

    goto :goto_7

    .line 54
    :pswitch_40
    if-eqz p1, :cond_45

    const-string v0, "\u041c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043f\u043e\u043c\u043f\u0430, \u0431\u0443\u0437\u0438\u0442\u0435 \u0441\u0435 \u0440\u0435\u0434\u0443\u0432\u0430\u0442"

    goto :goto_7

    :cond_45
    const-string v0, "A muscle pump, the cheeks take turns"

    goto :goto_7

    .line 55
    :pswitch_48
    if-eqz p1, :cond_4d

    const-string v0, "\u041d\u0435\u0436\u043d\u043e \u0438\u0437\u0442\u0440\u044a\u043f\u0432\u0430\u043d\u0435 \u043d\u0430 \u0447\u0435\u043b\u043e\u0442\u043e"

    goto :goto_7

    :cond_4d
    const-string v0, "A gentle tingle on the forehead"

    goto :goto_7

    .line 56
    :pswitch_50
    if-eqz p1, :cond_55

    const-string v0, "\u0414\u044a\u043b\u0431\u043e\u043a\u043e \u0440\u0438\u0442\u043c\u0438\u0447\u043d\u043e \u043f\u043e\u0442\u0443\u043f\u0432\u0430\u043d\u0435"

    goto :goto_7

    :cond_55
    const-string v0, "A deep rhythmic tapping"

    goto :goto_7

    .line 58
    :pswitch_58
    if-eqz p1, :cond_5d

    const-string v0, "5 \u043c\u0438\u043d \u043f\u043e\u043c\u043f\u0430, \u043f\u043e\u0441\u043b\u0435 10 \u043c\u0438\u043d \u043b\u0438\u0444\u0442\u0438\u043d\u0433 3 s : 6 s"

    goto :goto_7

    :cond_5d
    const-string v0, "5 min pump, then 10 min lift 3 s : 6 s"

    goto :goto_7

    .line 59
    :pswitch_60
    if-eqz p1, :cond_65

    const-string v0, "5 \u043c\u0438\u043d \u043f\u043e\u043c\u043f\u0430, \u043f\u043e\u0441\u043b\u0435 20 \u043c\u0438\u043d \u0441\u0442\u044f\u0433\u0430\u043d\u0435 4 s : 8 s"

    goto :goto_7

    :cond_65
    const-string v0, "5 min pump, then 20 min firming 4 s : 8 s"

    goto :goto_7

    .line 60
    :pswitch_68
    if-eqz p1, :cond_6d

    const-string v0, "\u041f\u043b\u044a\u0442\u043d\u043e, \u043c\u0435\u043a\u043e \u0441\u0432\u0438\u0432\u0430\u043d\u0435 \u043d\u0430 \u0431\u0443\u0437\u0430\u0442\u0430 3 s, 6 s \u043e\u0442\u0434\u0438\u0445 \u00b7 \u0441\u0440\u0435\u0434\u043d\u043e\u0447\u0435\u0441\u0442\u043e\u0442\u0435\u043d \u0442\u043e\u043a"

    goto :goto_7

    .line 61
    :cond_6d
    const-string v0, "A full, smooth cheek contraction for 3 s, 6 s rest \u00b7 medium-frequency current"

    goto :goto_7

    .line 62
    :cond_70
    const-string v0, "A wave from slow to quicker and back"

    goto :goto_7

    .line 44
    nop

    :pswitch_data_74
    .packed-switch 0x0
        :pswitch_8
        :pswitch_10
        :pswitch_18
        :pswitch_20
        :pswitch_3
        :pswitch_28
        :pswitch_30
        :pswitch_38
        :pswitch_40
        :pswitch_40
        :pswitch_48
        :pswitch_50
        :pswitch_68
        :pswitch_58
        :pswitch_58
        :pswitch_60
    .end packed-switch
.end method

.method public static fileName(II)Ljava/lang/String;
    .registers 5

    .prologue
    .line 162
    packed-switch p0, :pswitch_data_4a

    .line 178
    :pswitch_3
    const-string v0, "WRM"

    .line 180
    :goto_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "X"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 163
    :pswitch_1d
    const-string v0, "REC"

    goto :goto_5

    .line 164
    :pswitch_20
    const-string v0, "MAS"

    goto :goto_5

    .line 165
    :pswitch_23
    const-string v0, "REL"

    goto :goto_5

    .line 166
    :pswitch_26
    const-string v0, "ACT"

    goto :goto_5

    .line 167
    :pswitch_29
    const-string v0, "FLF"

    goto :goto_5

    .line 168
    :pswitch_2c
    const-string v0, "FTN"

    goto :goto_5

    .line 169
    :pswitch_2f
    const-string v0, "CHN"

    goto :goto_5

    .line 170
    :pswitch_32
    const-string v0, "FDR"

    goto :goto_5

    .line 171
    :pswitch_35
    const-string v0, "FDB"

    goto :goto_5

    .line 172
    :pswitch_38
    const-string v0, "FRX"

    goto :goto_5

    .line 173
    :pswitch_3b
    const-string v0, "JAW"

    goto :goto_5

    .line 174
    :pswitch_3e
    const-string v0, "AUS"

    goto :goto_5

    .line 175
    :pswitch_41
    const-string v0, "SCA"

    goto :goto_5

    .line 176
    :pswitch_44
    const-string v0, "SCB"

    goto :goto_5

    .line 177
    :pswitch_47
    const-string v0, "SCC"

    goto :goto_5

    .line 162
    :pswitch_data_4a
    .packed-switch 0x0
        :pswitch_1d
        :pswitch_20
        :pswitch_23
        :pswitch_26
        :pswitch_3
        :pswitch_29
        :pswitch_2c
        :pswitch_2f
        :pswitch_32
        :pswitch_35
        :pswitch_38
        :pswitch_3b
        :pswitch_3e
        :pswitch_41
        :pswitch_44
        :pswitch_47
    .end packed-switch
.end method

.method static fill(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;DD)V
    .registers 12

    .prologue
    .line 209
    invoke-virtual {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v0

    .line 210
    const-wide/16 v2, 0x1

    sub-double v4, p2, p4

    div-double v0, v4, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    iput v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->repeat:I

    .line 211
    return-void
.end method

.method static hold(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;I[IIII)V
    .registers 18

    .prologue
    .line 309
    const/4 v0, 0x1

    int-to-float v1, p1

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 310
    array-length v7, p2

    const/4 v0, 0x0

    move v6, v0

    :goto_10
    if-ge v6, v7, :cond_20

    aget v3, p2, v6

    .line 311
    const/4 v1, 0x1

    const/4 v2, 0x0

    mul-int/lit8 v4, p1, 0xa

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 310
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_10

    .line 313
    :cond_20
    const/4 v7, 0x1

    const/4 v8, 0x0

    mul-int/lit8 v10, p1, 0xa

    const/4 v0, 0x1

    mul-int v1, p4, p1

    int-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v11

    move-object v6, p0

    move v9, p3

    invoke-static/range {v6 .. v11}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 314
    array-length v0, p2

    add-int/lit8 v0, v0, -0x1

    move v6, v0

    :goto_3c
    if-ltz v6, :cond_51

    .line 315
    const/4 v1, 0x1

    if-nez v6, :cond_4f

    move/from16 v2, p5

    :goto_43
    aget v3, p2, v6

    mul-int/lit8 v4, p1, 0xa

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 314
    add-int/lit8 v0, v6, -0x1

    move v6, v0

    goto :goto_3c

    .line 315
    :cond_4f
    const/4 v2, 0x0

    goto :goto_43

    .line 317
    :cond_51
    return-void
.end method

.method static holds(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;I[IIIID)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;
    .registers 14

    .prologue
    .line 495
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    .line 496
    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->hold(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;I[IIII)V

    .line 497
    const-wide/16 v2, 0x1

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v4

    div-double v4, p6, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-int v1, v2

    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->repeat:I

    .line 498
    return-object v0
.end method

.method static jaw(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V
    .registers 12

    .prologue
    const/16 v4, 0x3e8

    const/16 v3, 0x96

    .line 420
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 421
    const/16 v1, 0x28

    const/16 v2, 0x1ae

    const/4 v5, 0x7

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 422
    const/16 v1, 0x3c

    const/16 v2, 0x11b

    const/4 v5, 0x5

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 423
    const-wide/16 v6, 0x0

    move-object v2, p0

    move-object v3, v0

    move-wide v4, p1

    invoke-static/range {v2 .. v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->fill(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;DD)V

    .line 424
    return-void
.end method

.method static massage(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V
    .registers 16

    .prologue
    const/4 v2, 0x0

    const/16 v3, 0xc8

    const/16 v4, 0x28

    const/4 v1, 0x1

    .line 226
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 227
    const/16 v5, 0x78

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 228
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v5

    .line 229
    const/16 v7, 0x190

    const/16 v9, 0x320

    const/16 v10, 0x8

    move v6, v4

    move v8, v3

    invoke-static/range {v5 .. v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    move v6, v1

    move v7, v2

    move v8, v3

    move v9, v4

    move v10, v4

    .line 230
    invoke-static/range {v5 .. v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 231
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v6

    .line 232
    const/16 v10, 0x14

    const/16 v11, 0x3c

    move v7, v1

    move v8, v2

    move v9, v3

    invoke-static/range {v6 .. v11}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 233
    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v0

    invoke-virtual {v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v2

    add-double v8, v0, v2

    move-object v4, p0

    move-wide v6, p1

    invoke-static/range {v4 .. v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->fill(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;DD)V

    .line 234
    return-void
.end method

.method public static name(IZ)Ljava/lang/String;
    .registers 3

    .prologue
    .line 22
    packed-switch p0, :pswitch_data_74

    .line 38
    :pswitch_3
    if-eqz p1, :cond_70

    const-string v0, "\u0417\u0430\u0433\u0440\u044f\u0432\u0430\u043d\u0435"

    :goto_7
    return-object v0

    .line 23
    :pswitch_8
    if-eqz p1, :cond_d

    const-string v0, "\u0412\u044a\u0437\u0441\u0442\u0430\u043d\u043e\u0432\u044f\u0432\u0430\u043d\u0435"

    goto :goto_7

    :cond_d
    const-string v0, "Recovery"

    goto :goto_7

    .line 24
    :pswitch_10
    if-eqz p1, :cond_15

    const-string v0, "\u041c\u0430\u0441\u0430\u0436"

    goto :goto_7

    :cond_15
    const-string v0, "Massage"

    goto :goto_7

    .line 25
    :pswitch_18
    if-eqz p1, :cond_1d

    const-string v0, "\u041e\u0431\u043b\u0435\u043a\u0447\u0430\u0432\u0430\u043d\u0435"

    goto :goto_7

    :cond_1d
    const-string v0, "Relief"

    goto :goto_7

    .line 26
    :pswitch_20
    if-eqz p1, :cond_25

    const-string v0, "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u0430\u043d\u0435"

    goto :goto_7

    :cond_25
    const-string v0, "Activation"

    goto :goto_7

    .line 27
    :pswitch_28
    if-eqz p1, :cond_2d

    const-string v0, "\u041b\u0438\u0446\u0435 \u00b7 \u041b\u0438\u0444\u0442\u0438\u043d\u0433 \u043d\u0430 \u0441\u043a\u0443\u043b\u0438\u0442\u0435"

    goto :goto_7

    :cond_2d
    const-string v0, "Face \u00b7 Lift"

    goto :goto_7

    .line 28
    :pswitch_30
    if-eqz p1, :cond_35

    const-string v0, "\u041b\u0438\u0446\u0435 \u00b7 \u0422\u043e\u043d\u0443\u0441 \u0438 \u0441\u0442\u0435\u0433\u043d\u0430\u0442\u043e\u0441\u0442"

    goto :goto_7

    :cond_35
    const-string v0, "Face \u00b7 Tone & firmness"

    goto :goto_7

    .line 29
    :pswitch_38
    if-eqz p1, :cond_3d

    const-string v0, "\u041f\u043e\u0434 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430"

    goto :goto_7

    :cond_3d
    const-string v0, "Under the chin"

    goto :goto_7

    .line 31
    :pswitch_40
    if-eqz p1, :cond_45

    const-string v0, "\u041b\u0438\u043c\u0444\u043e\u0434\u0440\u0435\u043d\u0430\u0436 \u043d\u0430 \u043b\u0438\u0446\u0435\u0442\u043e"

    goto :goto_7

    :cond_45
    const-string v0, "Depuff"

    goto :goto_7

    .line 32
    :pswitch_48
    if-eqz p1, :cond_4d

    const-string v0, "\u0411\u043e\u0442\u043e\u043a\u0441 \u0435\u0444\u0435\u043a\u0442"

    goto :goto_7

    :cond_4d
    const-string v0, "Botox effect"

    goto :goto_7

    .line 33
    :pswitch_50
    if-eqz p1, :cond_55

    const-string v0, "\u0420\u0435\u043b\u0430\u043a\u0441\u0430\u0446\u0438\u044f \u043d\u0430 \u0447\u0435\u043b\u044e\u0441\u0442\u0442\u0430"

    goto :goto_7

    :cond_55
    const-string v0, "Jaw relaxation"

    goto :goto_7

    .line 34
    :pswitch_58
    if-eqz p1, :cond_5d

    const-string v0, "\u041b\u0438\u0446\u0435 \u00b7 Aussie \u043b\u0438\u0444\u0442\u0438\u043d\u0433"

    goto :goto_7

    :cond_5d
    const-string v0, "Face \u00b7 Aussie lift"

    goto :goto_7

    .line 36
    :pswitch_60
    if-eqz p1, :cond_65

    const-string v0, "Face Sculpt \u00b7 \u0431\u0443\u0437\u0430"

    goto :goto_7

    :cond_65
    const-string v0, "Face Sculpt \u00b7 cheek"

    goto :goto_7

    .line 37
    :pswitch_68
    if-eqz p1, :cond_6d

    const-string v0, "Face Sculpt \u00b7 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430"

    goto :goto_7

    :cond_6d
    const-string v0, "Face Sculpt \u00b7 chin"

    goto :goto_7

    .line 38
    :cond_70
    const-string v0, "Warm-up"

    goto :goto_7

    .line 22
    nop

    :pswitch_data_74
    .packed-switch 0x0
        :pswitch_8
        :pswitch_10
        :pswitch_18
        :pswitch_20
        :pswitch_3
        :pswitch_28
        :pswitch_30
        :pswitch_38
        :pswitch_40
        :pswitch_40
        :pswitch_48
        :pswitch_50
        :pswitch_58
        :pswitch_60
        :pswitch_60
        :pswitch_68
    .end packed-switch
.end method

.method static recover(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V
    .registers 14

    .prologue
    const/16 v3, 0xfa

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 214
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 215
    const/16 v4, 0x50

    const/16 v5, 0x1e0

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 216
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v4

    .line 217
    const/16 v8, 0x1e

    const/16 v9, 0x5a

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 218
    const/16 v8, 0x32

    const/16 v9, 0x4b

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 219
    const/16 v8, 0x46

    const/16 v9, 0x69

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 220
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v5

    .line 221
    const/16 v8, 0xc8

    const/16 v9, 0x14

    const/16 v10, 0x78

    move v6, v1

    move v7, v2

    invoke-static/range {v5 .. v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 222
    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v0

    invoke-virtual {v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v2

    add-double v7, v0, v2

    move-object v3, p0

    move-wide v5, p1

    invoke-static/range {v3 .. v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->fill(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;DD)V

    .line 223
    return-void
.end method

.method static relax(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V
    .registers 12

    .prologue
    const/16 v6, 0x3e8

    const/4 v2, 0x0

    const/16 v3, 0x32

    const/4 v1, 0x1

    .line 407
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 408
    const/16 v4, 0x190

    const/4 v5, 0x4

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 409
    const/16 v4, 0x2bc

    const/4 v5, 0x7

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 410
    const/16 v5, 0xa

    move v4, v6

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 411
    const/16 v2, 0x1f4

    const/16 v5, 0x208

    move v4, v6

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 412
    const-wide/16 v6, 0x0

    move-object v2, p0

    move-object v3, v0

    move-wide v4, p1

    invoke-static/range {v2 .. v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->fill(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;DD)V

    .line 413
    return-void
.end method

.method static relief(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V
    .registers 12

    .prologue
    const/16 v4, 0x3e8

    const/16 v3, 0x96

    .line 237
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 238
    const/16 v1, 0x14

    const/16 v2, 0x1ae

    const/4 v5, 0x7

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 239
    const/16 v1, 0x1e

    const/16 v2, 0x11b

    const/4 v5, 0x5

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 240
    const-wide/16 v6, 0x0

    move-object v2, p0

    move-object v3, v0

    move-wide v4, p1

    invoke-static/range {v2 .. v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->fill(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;DD)V

    .line 241
    return-void
.end method

.method static sculptCheek(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Z)V
    .registers 14

    .prologue
    const/4 v2, 0x1

    const/16 v3, 0x46

    .line 525
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->sculptDrain(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Z)V

    .line 526
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 527
    const/16 v1, 0x1e

    new-array v2, v2, [I

    const/4 v4, 0x0

    aput v3, v2, v4

    const/16 v4, 0x708

    const/16 v5, 0x1f40

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->hold(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;I[IIII)V

    .line 528
    const-wide/16 v4, 0x1

    const-wide v6, 0x40ed4c0000000000L    # 60000.0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v8

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-int v1, v4

    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->repeat:I

    .line 530
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->sections:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 531
    const/4 v1, 0x4

    new-array v4, v1, [I

    fill-array-data v4, :array_54

    const/16 v5, 0x64

    const/16 v6, 0x898

    const/16 v7, 0x1770

    const-wide v8, 0x41224f8000000000L    # 600000.0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v10

    sub-double/2addr v8, v10

    move-object v2, p0

    invoke-static/range {v2 .. v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->holds(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;I[IIIID)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    .line 532
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->sections:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 533
    return-void

    .line 531
    :array_54
    .array-data 4
        0x32
        0x41
        0x50
        0x5a
    .end array-data
.end method

.method static sculptChin(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;)V
    .registers 15

    .prologue
    const/16 v5, 0x1f40

    const/16 v3, 0x46

    const/16 v1, 0x1e

    const/4 v2, 0x1

    const/4 v4, 0x0

    .line 540
    invoke-static {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->sculptDrain(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Z)V

    .line 541
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 542
    new-array v2, v2, [I

    aput v3, v2, v4

    const/16 v4, 0x708

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->hold(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;I[IIII)V

    .line 543
    const-wide/16 v2, 0x1

    const-wide v6, 0x40ed4c0000000000L    # 60000.0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v8

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    iput v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->repeat:I

    .line 544
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->sections:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 545
    const/4 v2, 0x3

    new-array v8, v2, [I

    fill-array-data v8, :array_56

    const/16 v9, 0x64

    const/16 v10, 0xd48

    const-wide v2, 0x41324f8000000000L    # 1200000.0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v6

    sub-double v12, v2, v6

    move-object v6, p0

    move v7, v1

    move v11, v5

    invoke-static/range {v6 .. v13}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->holds(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;I[IIIID)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    .line 546
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->sections:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 547
    return-void

    .line 545
    nop

    :array_56
    .array-data 4
        0x3c
        0x4b
        0x5a
    .end array-data
.end method

.method static sculptDrain(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Z)V
    .registers 13

    .prologue
    const/16 v10, 0x1e

    const/4 v1, 0x1

    .line 506
    const-wide v6, 0x41124f8000000000L    # 300000.0

    .line 507
    if-eqz p1, :cond_4f

    .line 508
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 509
    const/16 v2, 0x5dc

    const/16 v3, 0x32

    const/16 v4, 0x12c

    move v5, v1

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 510
    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v2

    sub-double v2, v6, v2

    move-wide v8, v2

    .line 512
    :goto_1f
    new-array v2, v1, [I

    const/4 v0, 0x0

    const/16 v1, 0x3c

    aput v1, v2, v0

    const/16 v3, 0x46

    const/16 v4, 0x320

    const/16 v5, 0xbb8

    const-wide v6, 0x40dd4c0000000000L    # 30000.0

    move-object v0, p0

    move v1, v10

    invoke-static/range {v0 .. v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->holds(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;I[IIIID)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 513
    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v0

    sub-double v6, v8, v0

    .line 514
    const/4 v0, 0x2

    new-array v2, v0, [I

    fill-array-data v2, :array_52

    const/16 v3, 0x64

    const/16 v4, 0x258

    const/16 v5, 0x7d0

    move-object v0, p0

    move v1, v10

    invoke-static/range {v0 .. v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->holds(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;I[IIIID)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    .line 515
    return-void

    :cond_4f
    move-wide v8, v6

    goto :goto_1f

    .line 514
    nop

    :array_52
    .array-data 4
        0x3c
        0x50
    .end array-data
.end method

.method public static tint(I)I
    .registers 2

    .prologue
    const v0, -0xcb2c67

    .line 139
    packed-switch p0, :pswitch_data_32

    .line 155
    :pswitch_6
    const v0, -0x48e7b

    :goto_9
    :pswitch_9
    return v0

    .line 140
    :pswitch_a
    const v0, -0xc82f15

    goto :goto_9

    .line 141
    :pswitch_e
    const v0, -0x587406

    goto :goto_9

    .line 143
    :pswitch_12
    const v0, -0xa61f5

    goto :goto_9

    .line 144
    :pswitch_16
    const v0, -0xb8d4a

    goto :goto_9

    .line 145
    :pswitch_1a
    const v0, -0x178607

    goto :goto_9

    .line 146
    :pswitch_1e
    const v0, -0x7e7308

    goto :goto_9

    .line 148
    :pswitch_22
    const v0, -0xc74208

    goto :goto_9

    .line 149
    :pswitch_26
    const v0, -0xa4fdf

    goto :goto_9

    .line 151
    :pswitch_2a
    const/16 v0, -0x75b4

    goto :goto_9

    .line 154
    :pswitch_2d
    const v0, -0xa28d

    goto :goto_9

    .line 139
    nop

    :pswitch_data_32
    .packed-switch 0x0
        :pswitch_a
        :pswitch_e
        :pswitch_9
        :pswitch_12
        :pswitch_6
        :pswitch_16
        :pswitch_1a
        :pswitch_1e
        :pswitch_22
        :pswitch_22
        :pswitch_26
        :pswitch_9
        :pswitch_2a
        :pswitch_2d
        :pswitch_2d
        :pswitch_2d
    .end packed-switch
.end method

.method static wake(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;IIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;
    .registers 13

    .prologue
    const/4 v1, 0x1

    .line 321
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 322
    new-array v2, v1, [I

    const/4 v1, 0x0

    const/16 v3, 0x32

    mul-int/lit8 v4, p2, 0x2

    div-int/lit8 v4, v4, 0x3

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    aput v3, v2, v1

    add-int/lit16 v4, p3, -0xc8

    move v1, p1

    move v3, p2

    move v5, p4

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->hold(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;I[IIII)V

    .line 323
    const-wide/16 v2, 0x1

    const-wide v4, 0x40fd4c0000000000L    # 120000.0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->ms()D

    move-result-wide v6

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-int v1, v2

    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->repeat:I

    .line 324
    return-object v0
.end method

.method static warmup(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;D)V
    .registers 12

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 550
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 551
    const/16 v3, 0x8

    new-array v7, v3, [I

    fill-array-data v7, :array_2a

    .line 552
    array-length v8, v7

    move v6, v2

    :goto_f
    if-ge v6, v8, :cond_20

    aget v5, v7, v6

    .line 553
    const/16 v3, 0xfa

    mul-int/lit8 v4, v5, 0xa

    mul-int/lit8 v5, v5, 0xf

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 552
    add-int/lit8 v3, v6, 0x1

    move v6, v3

    goto :goto_f

    .line 555
    :cond_20
    const-wide/16 v6, 0x0

    move-object v2, p0

    move-object v3, v0

    move-wide v4, p1

    invoke-static/range {v2 .. v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPrograms;->fill(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;DD)V

    .line 556
    return-void

    .line 551
    nop

    :array_2a
    .array-data 4
        0x4
        0x6
        0x8
        0xa
        0xc
        0xa
        0x8
        0x6
    .end array-data
.end method

.method public static withWidth(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;II)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;
    .registers 12

    .prologue
    const/16 v8, 0x14

    .line 374
    const/16 v0, 0x96

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 375
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->sections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    .line 376
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;->blocks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_24
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 377
    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;->impulse:I

    int-to-double v4, v4

    int-to-double v6, v1

    mul-double/2addr v4, v6

    const/4 v6, 0x1

    invoke-static {v6, p1}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-double v6, v6

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v4, v4

    .line 378
    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v8, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;->impulse:I

    goto :goto_24

    .line 381
    :cond_4c
    return-object p0
.end method
