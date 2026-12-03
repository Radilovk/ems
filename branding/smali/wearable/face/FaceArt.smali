.class public final Lcom/isaigu/gymapp/wearable/face/FaceArt;
.super Ljava/lang/Object;
.source "FaceArt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;,
        Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;
    }
.end annotation


# static fields
.field public static final ARROW:I = 0xd

.field public static final AXIS:F = 600.0f

.field public static final C:F = 2.0f

.field public static final CANTHUS:[F

.field public static final CHIN:I = 0x9

.field public static final CM:F = 46.0f

.field public static final CORNER:I = 0x11

.field public static final EYE:[F

.field public static final EYE_RX:F = 172.0f

.field public static final EYE_RY:F = 116.0f

.field public static final FIBRE:I = 0x7

.field public static final FLOW:I = 0x12

.field public static final FORAMINA:[[F

.field public static final FOREHEAD:I = 0x8

.field public static final GLOW:I = 0x8

.field public static final H:I = 0x520

.field public static final INFRAORBITAL:[F

.field public static final JAW_L:I = 0x6

.field public static final JAW_R:I = 0x7

.field public static final L:F = 1.0f

.field public static final LABEL:I = 0xc

.field public static final LC_I:[F

.field public static final LC_L:I = 0x4

.field public static final LC_O:[F

.field public static final LC_R:I = 0x5

.field public static final LIGHT:I = 0x13

.field public static final M:F = 0.0f

.field public static final MASK_C:[F

.field public static final MASK_EMS:I = 0x14

.field public static final MASK_EMS_PTS:[[F

.field public static final MASK_EMS_ZONE:[I

.field public static final MASK_RX:F = 310.0f

.field public static final MASK_RY:F = 345.0f

.field public static final MASK_ZONES:I = 0x4

.field public static final MASK_ZONE_OFF_MS:I = 0x1f4

.field public static final MASK_ZONE_ON_MS:I = 0xbb8

.field public static final MASS_LOW:[F

.field public static final MASS_TOP:[F

.field public static final MENTAL:[F

.field public static final MOUTH:[F

.field public static final MUSCLE:I = 0x6

.field public static final NECK:[F

.field public static final NL_I:[F

.field public static final NL_L:I = 0x2

.field public static final NL_O:[F

.field public static final NL_R:I = 0x3

.field public static final NODE_EAR:[F

.field public static final NODE_JAW:[F

.field public static final NOGO:I = 0x9

.field public static final PAD:I = 0xa

.field public static final PAD_LINE:I = 0xb

.field public static final RIPPLE:I = 0xf

.field public static final SHORTEN:F = 0.11f

.field public static final SITES:I = 0xa

.field public static final SPARK:I = 0xe

.field public static final SUPRAORBITAL:[F

.field public static final TRUNK:[F

.field public static final W:I = 0x4af

.field public static final Z:F = 3.0f

.field public static final ZM_I:[F

.field public static final ZM_L:I = 0x0

.field public static final ZM_O:[F

.field public static final ZM_R:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .prologue
    const/16 v6, 0x8

    const/4 v5, 0x3

    const/4 v4, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    .line 126
    new-array v0, v3, [F

    fill-array-data v0, :array_e4

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->ZM_O:[F

    .line 127
    new-array v0, v3, [F

    fill-array-data v0, :array_ec

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->ZM_I:[F

    .line 129
    new-array v0, v3, [F

    fill-array-data v0, :array_f4

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->NL_O:[F

    .line 130
    new-array v0, v3, [F

    fill-array-data v0, :array_fc

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->NL_I:[F

    .line 132
    new-array v0, v3, [F

    fill-array-data v0, :array_104

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->LC_O:[F

    .line 133
    new-array v0, v3, [F

    fill-array-data v0, :array_10c

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->LC_I:[F

    .line 135
    new-array v0, v3, [F

    fill-array-data v0, :array_114

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MOUTH:[F

    .line 137
    new-array v0, v3, [F

    fill-array-data v0, :array_11c

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->CANTHUS:[F

    .line 139
    new-array v0, v3, [F

    fill-array-data v0, :array_124

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->EYE:[F

    .line 142
    new-array v0, v3, [F

    fill-array-data v0, :array_12c

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->TRUNK:[F

    .line 143
    new-array v0, v3, [F

    fill-array-data v0, :array_134

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->NECK:[F

    .line 148
    new-array v0, v3, [F

    fill-array-data v0, :array_13c

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->SUPRAORBITAL:[F

    new-array v0, v3, [F

    fill-array-data v0, :array_144

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->INFRAORBITAL:[F

    new-array v0, v3, [F

    fill-array-data v0, :array_14c

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MENTAL:[F

    .line 149
    new-array v0, v5, [[F

    sget-object v1, Lcom/isaigu/gymapp/wearable/face/FaceArt;->SUPRAORBITAL:[F

    aput-object v1, v0, v2

    sget-object v1, Lcom/isaigu/gymapp/wearable/face/FaceArt;->INFRAORBITAL:[F

    aput-object v1, v0, v4

    sget-object v1, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MENTAL:[F

    aput-object v1, v0, v3

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->FORAMINA:[[F

    .line 152
    new-array v0, v3, [F

    fill-array-data v0, :array_154

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASS_TOP:[F

    new-array v0, v3, [F

    fill-array-data v0, :array_15c

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASS_LOW:[F

    .line 154
    new-array v0, v3, [F

    fill-array-data v0, :array_164

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->NODE_EAR:[F

    new-array v0, v3, [F

    fill-array-data v0, :array_16c

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->NODE_JAW:[F

    .line 267
    new-array v0, v3, [F

    fill-array-data v0, :array_174

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_C:[F

    .line 307
    new-array v0, v6, [[F

    new-array v1, v3, [F

    fill-array-data v1, :array_17c

    aput-object v1, v0, v2

    new-array v1, v3, [F

    fill-array-data v1, :array_184

    aput-object v1, v0, v4

    new-array v1, v3, [F

    fill-array-data v1, :array_18c

    aput-object v1, v0, v3

    new-array v1, v3, [F

    fill-array-data v1, :array_194

    aput-object v1, v0, v5

    const/4 v1, 0x4

    new-array v2, v3, [F

    fill-array-data v2, :array_19c

    aput-object v2, v0, v1

    const/4 v1, 0x5

    new-array v2, v3, [F

    fill-array-data v2, :array_1a4

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v3, [F

    fill-array-data v2, :array_1ac

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v3, [F

    fill-array-data v2, :array_1b4

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_EMS_PTS:[[F

    .line 313
    new-array v0, v6, [I

    fill-array-data v0, :array_1bc

    sput-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_EMS_ZONE:[I

    return-void

    .line 126
    nop

    :array_e4
    .array-data 4
        0x444bc000    # 815.0f
        0x442c8000    # 690.0f
    .end array-data

    .line 127
    :array_ec
    .array-data 4
        0x44348000    # 722.0f
        0x44568000    # 858.0f
    .end array-data

    .line 129
    :array_f4
    .array-data 4
        0x442f0000    # 700.0f
        0x442c8000    # 690.0f
    .end array-data

    .line 130
    :array_fc
    .array-data 4
        0x44298000    # 678.0f
        0x44528000    # 842.0f
    .end array-data

    .line 132
    :array_104
    .array-data 4
        0x44510000    # 836.0f
        0x445e0000    # 888.0f
    .end array-data

    .line 133
    :array_10c
    .array-data 4
        0x44330000    # 716.0f
        0x44610000    # 900.0f
    .end array-data

    .line 135
    :array_114
    .array-data 4
        0x44318000    # 710.0f
        0x445a0000    # 872.0f
    .end array-data

    .line 137
    :array_11c
    .array-data 4
        0x44520000    # 840.0f
        0x44098000    # 550.0f
    .end array-data

    .line 139
    :array_124
    .array-data 4
        0x443e0000    # 760.0f
        0x440d8000    # 566.0f
    .end array-data

    .line 142
    :array_12c
    .array-data 4
        0x445d0000    # 884.0f
        0x44320000    # 712.0f
    .end array-data

    .line 143
    :array_134
    .array-data 4
        0x443b0000    # 748.0f
        0x44920000    # 1168.0f
    .end array-data

    .line 148
    :array_13c
    .array-data 4
        0x443d4000    # 757.0f
        0x43ef0000    # 478.0f
    .end array-data

    :array_144
    .array-data 4
        0x443b0000    # 748.0f
        0x44228000    # 650.0f
    .end array-data

    :array_14c
    .array-data 4
        0x442c8000    # 690.0f
        0x44764000    # 985.0f
    .end array-data

    .line 152
    :array_154
    .array-data 4
        0x44548000    # 850.0f
        0x4437c000    # 735.0f
    .end array-data

    :array_15c
    .array-data 4
        0x44498000    # 806.0f
        0x4464c000    # 915.0f
    .end array-data

    .line 154
    :array_164
    .array-data 4
        0x445a0000    # 872.0f
        0x442c8000    # 690.0f
    .end array-data

    :array_16c
    .array-data 4
        0x44458000    # 790.0f
        0x44714000    # 965.0f
    .end array-data

    .line 267
    :array_174
    .array-data 4
        0x44160000    # 600.0f
        0x442f0000    # 700.0f
    .end array-data

    .line 307
    :array_17c
    .array-data 4
        0x44598000    # 870.0f
        0x43f90000    # 498.0f
    .end array-data

    :array_184
    .array-data 4
        0x445a0000    # 872.0f
        0x44140000    # 592.0f
    .end array-data

    :array_18c
    .array-data 4
        0x4451c000    # 839.0f
        0x4427c000    # 671.0f
    .end array-data

    :array_194
    .array-data 4
        0x443f0000    # 764.0f
        0x442f0000    # 700.0f
    .end array-data

    :array_19c
    .array-data 4
        0x44560000    # 856.0f
        0x443e0000    # 760.0f
    .end array-data

    :array_1a4
    .array-data 4
        0x444b0000    # 812.0f
        0x445b0000    # 876.0f
    .end array-data

    :array_1ac
    .array-data 4
        0x4439c000    # 743.0f
        0x444e8000    # 826.0f
    .end array-data

    :array_1b4
    .array-data 4
        0x44338000    # 718.0f
        0x446c0000    # 944.0f
    .end array-data

    .line 313
    :array_1bc
    .array-data 4
        0x0
        0x0
        0x1
        0x1
        0x2
        0x2
        0x3
        0x3
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static at([FI)[F
    .registers 6

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 184
    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->sideOf(I)I

    move-result v0

    if-nez v0, :cond_18

    const/4 v0, 0x2

    new-array v0, v0, [F

    aget v1, p0, v2

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->mx(F)F

    move-result v1

    aput v1, v0, v2

    aget v1, p0, v3

    aput v1, v0, v3

    :goto_17
    return-object v0

    :cond_18
    invoke-virtual {p0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    goto :goto_17
.end method

.method private static chin(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;",
            ">;",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;",
            ")V"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    const/4 v10, 0x6

    const/high16 v9, 0x40000000    # 2.0f

    const/16 v8, 0x9

    const/4 v7, 0x1

    .line 538
    iget-boolean v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->sensory:Z

    if-eqz v0, :cond_13e

    move v0, v1

    .line 539
    :goto_c
    const/high16 v2, 0x41380000    # 11.5f

    mul-float v4, v2, v0

    .line 540
    const/16 v2, 0x15

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v1, v2, v3

    const/high16 v3, 0x440f0000    # 572.0f

    aput v3, v2, v7

    const/4 v3, 0x2

    const v5, 0x44834000    # 1050.0f

    aput v5, v2, v3

    const/4 v3, 0x3

    aput v9, v2, v3

    const/4 v3, 0x4

    const v5, 0x44138000    # 590.0f

    aput v5, v2, v3

    const/4 v3, 0x5

    const/high16 v5, 0x44840000    # 1056.0f

    aput v5, v2, v3

    const v3, 0x44188000    # 610.0f

    aput v3, v2, v10

    const/4 v3, 0x7

    const/high16 v5, 0x44840000    # 1056.0f

    aput v5, v2, v3

    const/16 v3, 0x8

    const/high16 v5, 0x441d0000    # 628.0f

    aput v5, v2, v3

    const v3, 0x44834000    # 1050.0f

    aput v3, v2, v8

    const/16 v3, 0xa

    const/high16 v5, 0x3f800000    # 1.0f

    aput v5, v2, v3

    const/16 v3, 0xb

    const/high16 v5, 0x44270000    # 668.0f

    aput v5, v2, v3

    const/16 v3, 0xc

    const v5, 0x448b8000    # 1116.0f

    sub-float/2addr v5, v4

    aput v5, v2, v3

    const/16 v3, 0xd

    aput v9, v2, v3

    const/16 v3, 0xe

    const/high16 v5, 0x44200000    # 640.0f

    aput v5, v2, v3

    const/16 v3, 0xf

    const/high16 v5, 0x448d0000    # 1128.0f

    sub-float/2addr v5, v4

    aput v5, v2, v3

    const/16 v3, 0x10

    const/high16 v5, 0x440c0000    # 560.0f

    aput v5, v2, v3

    const/16 v3, 0x11

    const/high16 v5, 0x448d0000    # 1128.0f

    sub-float/2addr v5, v4

    aput v5, v2, v3

    const/16 v3, 0x12

    const/high16 v5, 0x44050000    # 532.0f

    aput v5, v2, v3

    const/16 v3, 0x13

    const v5, 0x448b8000    # 1116.0f

    sub-float/2addr v5, v4

    aput v5, v2, v3

    const/16 v3, 0x14

    const/high16 v5, 0x40400000    # 3.0f

    aput v5, v2, v3

    .line 542
    new-instance v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    invoke-direct {v3, v10, v2, v7}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 543
    const v2, 0x3e6147ae    # 0.22f

    const v5, 0x3eb33333    # 0.35f

    mul-float/2addr v5, v0

    add-float/2addr v2, v5

    iput v2, v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 544
    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 545
    const/4 v2, 0x0

    move v3, v2

    :goto_9e
    const/4 v2, 0x2

    if-ge v3, v2, :cond_144

    .line 546
    const/16 v2, 0x12

    new-array v2, v2, [F

    const/4 v5, 0x0

    aput v1, v2, v5

    const/high16 v5, 0x44130000    # 588.0f

    aput v5, v2, v7

    const/4 v5, 0x2

    const v6, 0x44834000    # 1050.0f

    aput v6, v2, v5

    const/4 v5, 0x3

    aput v9, v2, v5

    const/4 v5, 0x4

    const/high16 v6, 0x440f0000    # 572.0f

    aput v6, v2, v5

    const/4 v5, 0x5

    const/high16 v6, 0x44850000    # 1064.0f

    aput v6, v2, v5

    const/high16 v5, 0x440b0000    # 556.0f

    aput v5, v2, v10

    const/4 v5, 0x7

    const/high16 v6, 0x44880000    # 1088.0f

    aput v6, v2, v5

    const/16 v5, 0x8

    const/high16 v6, 0x44090000    # 548.0f

    aput v6, v2, v5

    const v5, 0x448b8000    # 1116.0f

    sub-float/2addr v5, v4

    aput v5, v2, v8

    const/16 v5, 0xa

    aput v9, v2, v5

    const/16 v5, 0xb

    const/high16 v6, 0x440c0000    # 560.0f

    aput v6, v2, v5

    const/16 v5, 0xc

    const v6, 0x448c4000    # 1122.0f

    sub-float/2addr v6, v4

    aput v6, v2, v5

    const/16 v5, 0xd

    const v6, 0x440f8000    # 574.0f

    aput v6, v2, v5

    const/16 v5, 0xe

    const v6, 0x448ac000    # 1110.0f

    sub-float/2addr v6, v4

    aput v6, v2, v5

    const/16 v5, 0xf

    const/high16 v6, 0x44150000    # 596.0f

    aput v6, v2, v5

    const/16 v5, 0x10

    const/high16 v6, 0x44840000    # 1056.0f

    aput v6, v2, v5

    const/16 v5, 0x11

    const/high16 v6, 0x40400000    # 3.0f

    aput v6, v2, v5

    .line 547
    if-ne v3, v7, :cond_10d

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->mirror([F)[F

    move-result-object v2

    .line 548
    :cond_10d
    iget-object v5, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->level:[F

    aget v5, v5, v8

    const v6, 0x3ca3d70a    # 0.02f

    cmpl-float v5, v5, v6

    if-lez v5, :cond_128

    .line 549
    new-instance v5, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v6, 0x8

    invoke-direct {v5, v6, v2, v7}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 550
    iget-object v6, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->level:[F

    aget v6, v6, v8

    iput v6, v5, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 551
    invoke-interface {p0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 553
    :cond_128
    new-instance v5, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    invoke-direct {v5, v10, v2, v7}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 554
    const v2, 0x3ee66666    # 0.45f

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v6, v0

    add-float/2addr v2, v6

    iput v2, v5, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 555
    invoke-interface {p0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 545
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto/16 :goto_9e

    .line 538
    :cond_13e
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->level:[F

    aget v0, v0, v8

    goto/16 :goto_c

    .line 557
    :cond_144
    return-void
.end method

.method static circle(FFF)[F
    .registers 4

    .prologue
    .line 639
    invoke-static {p0, p1, p2, p2}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->ellipse(FFFF)[F

    move-result-object v0

    return-object v0
.end method

.method public static compose(Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;",
            ">;"
        }
    .end annotation

    .prologue
    .line 223
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 224
    iget v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->light:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_f

    .line 225
    invoke-static {v0, p0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->mask(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;)V

    .line 227
    :cond_f
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->nogo:Z

    if-eqz v1, :cond_16

    .line 228
    invoke-static {v0, p0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->nogo(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;)V

    .line 230
    :cond_16
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->muscle:Z

    if-eqz v1, :cond_a3

    .line 231
    const/4 v2, 0x0

    :goto_1b
    const/16 v1, 0xa

    if-ge v2, v1, :cond_6d

    .line 232
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    aget-boolean v1, v1, v2

    if-nez v1, :cond_28

    .line 231
    :goto_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    .line 235
    :cond_28
    packed-switch v2, :pswitch_data_ba

    .line 244
    sget-object v3, Lcom/isaigu/gymapp/wearable/face/FaceArt;->ZM_O:[F

    sget-object v4, Lcom/isaigu/gymapp/wearable/face/FaceArt;->ZM_I:[F

    const v5, 0x419a8f5c    # 19.32f

    const v6, 0x3de147ae    # 0.11f

    move-object v1, p0

    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->spindle(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;I[F[FFF)V

    goto :goto_25

    .line 236
    :pswitch_3a
    invoke-static {v0, p0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->forehead(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;)V

    goto :goto_25

    .line 237
    :pswitch_3e
    invoke-static {v0, p0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->chin(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;)V

    goto :goto_25

    .line 239
    :pswitch_42
    sget-object v3, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASS_TOP:[F

    sget-object v4, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASS_LOW:[F

    const v5, 0x41dccccd    # 27.6f

    const/4 v6, 0x0

    move-object v1, p0

    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->spindle(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;I[F[FFF)V

    goto :goto_25

    .line 241
    :pswitch_4f
    sget-object v3, Lcom/isaigu/gymapp/wearable/face/FaceArt;->NL_O:[F

    sget-object v4, Lcom/isaigu/gymapp/wearable/face/FaceArt;->NL_I:[F

    const v5, 0x416b851e    # 14.719999f

    const v6, 0x3de147ae    # 0.11f

    move-object v1, p0

    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->spindle(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;I[F[FFF)V

    goto :goto_25

    .line 243
    :pswitch_5e
    sget-object v3, Lcom/isaigu/gymapp/wearable/face/FaceArt;->LC_O:[F

    sget-object v4, Lcom/isaigu/gymapp/wearable/face/FaceArt;->LC_I:[F

    const v5, 0x415ccccd    # 13.8f

    const v6, 0x3d872b02    # 0.066f

    move-object v1, p0

    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->spindle(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;I[F[FFF)V

    goto :goto_25

    .line 247
    :cond_6d
    const/4 v1, 0x0

    move v3, v1

    :goto_6f
    const/4 v1, 0x2

    if-ge v3, v1, :cond_a3

    .line 248
    const/4 v1, 0x1

    if-ne v3, v1, :cond_91

    const/4 v1, 0x0

    .line 249
    :goto_76
    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->drain:Z

    if-eqz v2, :cond_95

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    aget-boolean v2, v2, v1

    if-nez v2, :cond_8a

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    const/4 v2, 0x1

    if-ne v3, v2, :cond_93

    const/4 v2, 0x2

    :goto_86
    aget-boolean v2, v4, v2

    if-eqz v2, :cond_95

    .line 250
    :cond_8a
    invoke-static {v0, p0, v3}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->flow(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;I)V

    .line 247
    :cond_8d
    :goto_8d
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_6f

    .line 248
    :cond_91
    const/4 v1, 0x1

    goto :goto_76

    .line 249
    :cond_93
    const/4 v2, 0x3

    goto :goto_86

    .line 251
    :cond_95
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_8d

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->sensory:Z

    if-nez v2, :cond_8d

    .line 252
    invoke-static {v0, p0, v3, v1}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->lift(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;II)V

    goto :goto_8d

    .line 256
    :cond_a3
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->pads:Z

    if-eqz v1, :cond_b8

    .line 257
    const/4 v1, 0x0

    :goto_a8
    const/16 v2, 0xa

    if-ge v1, v2, :cond_b8

    .line 258
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_b5

    .line 259
    invoke-static {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->pad2(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;I)V

    .line 257
    :cond_b5
    add-int/lit8 v1, v1, 0x1

    goto :goto_a8

    .line 263
    :cond_b8
    return-object v0

    .line 235
    nop

    :pswitch_data_ba
    .packed-switch 0x2
        :pswitch_4f
        :pswitch_4f
        :pswitch_5e
        :pswitch_5e
        :pswitch_42
        :pswitch_42
        :pswitch_3a
        :pswitch_3e
    .end packed-switch
.end method

.method static ellipse(FFFF)[F
    .registers 9

    .prologue
    const/high16 v4, 0x40000000    # 2.0f

    .line 643
    const v0, 0x3f0d6388    # 0.5523f

    .line 644
    const/16 v1, 0x20

    new-array v1, v1, [F

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput v3, v1, v2

    const/4 v2, 0x1

    add-float v3, p0, p2

    aput v3, v1, v2

    const/4 v2, 0x2

    aput p1, v1, v2

    const/4 v2, 0x3

    aput v4, v1, v2

    const/4 v2, 0x4

    add-float v3, p0, p2

    aput v3, v1, v2

    const/4 v2, 0x5

    mul-float v3, p3, v0

    add-float/2addr v3, p1

    aput v3, v1, v2

    const/4 v2, 0x6

    mul-float v3, p2, v0

    add-float/2addr v3, p0

    aput v3, v1, v2

    const/4 v2, 0x7

    add-float v3, p1, p3

    aput v3, v1, v2

    const/16 v2, 0x8

    aput p0, v1, v2

    const/16 v2, 0x9

    add-float v3, p1, p3

    aput v3, v1, v2

    const/16 v2, 0xa

    aput v4, v1, v2

    const/16 v2, 0xb

    mul-float v3, p2, v0

    sub-float v3, p0, v3

    aput v3, v1, v2

    const/16 v2, 0xc

    add-float v3, p1, p3

    aput v3, v1, v2

    const/16 v2, 0xd

    sub-float v3, p0, p2

    aput v3, v1, v2

    const/16 v2, 0xe

    mul-float v3, p3, v0

    add-float/2addr v3, p1

    aput v3, v1, v2

    const/16 v2, 0xf

    sub-float v3, p0, p2

    aput v3, v1, v2

    const/16 v2, 0x10

    aput p1, v1, v2

    const/16 v2, 0x11

    aput v4, v1, v2

    const/16 v2, 0x12

    sub-float v3, p0, p2

    aput v3, v1, v2

    const/16 v2, 0x13

    mul-float v3, p3, v0

    sub-float v3, p1, v3

    aput v3, v1, v2

    const/16 v2, 0x14

    mul-float v3, p2, v0

    sub-float v3, p0, v3

    aput v3, v1, v2

    const/16 v2, 0x15

    sub-float v3, p1, p3

    aput v3, v1, v2

    const/16 v2, 0x16

    aput p0, v1, v2

    const/16 v2, 0x17

    sub-float v3, p1, p3

    aput v3, v1, v2

    const/16 v2, 0x18

    aput v4, v1, v2

    const/16 v2, 0x19

    mul-float v3, p2, v0

    add-float/2addr v3, p0

    aput v3, v1, v2

    const/16 v2, 0x1a

    sub-float v3, p1, p3

    aput v3, v1, v2

    const/16 v2, 0x1b

    add-float v3, p0, p2

    aput v3, v1, v2

    const/16 v2, 0x1c

    mul-float/2addr v0, p3

    sub-float v0, p1, v0

    aput v0, v1, v2

    const/16 v0, 0x1d

    add-float v2, p0, p2

    aput v2, v1, v0

    const/16 v0, 0x1e

    aput p1, v1, v0

    const/16 v0, 0x1f

    const/high16 v2, 0x40400000    # 3.0f

    aput v2, v1, v0

    return-object v1
.end method

.method private static flow(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;I)V
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;",
            ">;",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 472
    const/4 v2, 0x1

    move/from16 v0, p2

    if-ne v0, v2, :cond_123

    const/4 v2, 0x0

    move v4, v2

    .line 473
    :goto_7
    const/4 v2, 0x1

    move/from16 v0, p2

    if-ne v0, v2, :cond_127

    const/4 v2, 0x2

    move v3, v2

    .line 474
    :goto_e
    const/4 v2, 0x1

    move/from16 v0, p2

    if-ne v0, v2, :cond_12b

    const/4 v2, 0x4

    .line 475
    :goto_14
    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->level:[F

    aget v4, v5, v4

    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->level:[F

    aget v3, v5, v3

    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->level:[F

    aget v2, v5, v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 476
    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceArt;->ZM_O:[F

    sget-object v3, Lcom/isaigu/gymapp/wearable/face/FaceArt;->ZM_I:[F

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->lerp([F[FF)[F

    move-result-object v7

    .line 477
    const/4 v2, 0x2

    new-array v8, v2, [[F

    const/4 v2, 0x0

    sget-object v3, Lcom/isaigu/gymapp/wearable/face/FaceArt;->NODE_EAR:[F

    aput-object v3, v8, v2

    const/4 v2, 0x1

    sget-object v3, Lcom/isaigu/gymapp/wearable/face/FaceArt;->NODE_JAW:[F

    aput-object v3, v8, v2

    .line 478
    const/4 v2, 0x0

    move v5, v2

    :goto_47
    const/4 v2, 0x2

    if-ge v5, v2, :cond_133

    .line 479
    invoke-virtual {v7}, [F->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 480
    aget-object v3, v8, v5

    invoke-virtual {v3}, [F->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    .line 481
    if-nez p2, :cond_6e

    .line 482
    const/4 v4, 0x0

    const/4 v9, 0x0

    aget v9, v2, v9

    invoke-static {v9}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->mx(F)F

    move-result v9

    aput v9, v2, v4

    .line 483
    const/4 v4, 0x0

    const/4 v9, 0x0

    aget v9, v3, v9

    invoke-static {v9}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->mx(F)F

    move-result v9

    aput v9, v3, v4

    .line 485
    :cond_6e
    new-instance v4, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v9, 0xd

    const/4 v10, 0x6

    new-array v10, v10, [F

    const/4 v11, 0x0

    const/4 v12, 0x0

    aput v12, v10, v11

    const/4 v11, 0x1

    const/4 v12, 0x0

    aget v12, v2, v12

    aput v12, v10, v11

    const/4 v11, 0x2

    const/4 v12, 0x1

    aget v12, v2, v12

    aput v12, v10, v11

    const/4 v11, 0x3

    const/high16 v12, 0x3f800000    # 1.0f

    aput v12, v10, v11

    const/4 v11, 0x4

    const/4 v12, 0x0

    aget v12, v3, v12

    aput v12, v10, v11

    const/4 v11, 0x5

    const/4 v12, 0x1

    aget v12, v3, v12

    aput v12, v10, v11

    const/4 v11, 0x0

    invoke-direct {v4, v9, v10, v11}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 486
    const/4 v9, 0x1

    iput-boolean v9, v4, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->dashed:Z

    .line 487
    const v9, 0x3eb33333    # 0.35f

    const v10, 0x3ecccccd    # 0.4f

    mul-float/2addr v10, v6

    add-float/2addr v9, v10

    iput v9, v4, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 488
    const v9, 0x3f19999a    # 0.6f

    iput v9, v4, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->width:F

    .line 489
    move-object/from16 v0, p0

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 490
    new-instance v4, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v9, 0x12

    const/4 v10, 0x0

    aget v10, v3, v10

    const/4 v11, 0x1

    aget v11, v3, v11

    const v12, 0x4121eb85    # 10.12f

    invoke-static {v10, v11, v12}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->circle(FFF)[F

    move-result-object v10

    const/4 v11, 0x0

    invoke-direct {v4, v9, v10, v11}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 491
    const/high16 v9, 0x3f000000    # 0.5f

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float/2addr v10, v6

    add-float/2addr v9, v10

    iput v9, v4, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 492
    move-object/from16 v0, p0

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 493
    const/4 v4, 0x0

    :goto_d4
    const/4 v9, 0x3

    if-ge v4, v9, :cond_12e

    .line 494
    move-object/from16 v0, p1

    iget v9, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->t:F

    const v10, 0x3ee66666    # 0.45f

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float/2addr v11, v6

    add-float/2addr v10, v11

    mul-float/2addr v9, v10

    int-to-float v10, v4

    const/high16 v11, 0x40400000    # 3.0f

    div-float/2addr v10, v11

    add-float/2addr v9, v10

    invoke-static {v9}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->frac(F)F

    move-result v9

    .line 495
    invoke-static {v2, v3, v9}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->lerp([F[FF)[F

    move-result-object v10

    .line 496
    new-instance v11, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v12, 0xe

    const/4 v13, 0x0

    aget v13, v10, v13

    const/4 v14, 0x1

    aget v10, v10, v14

    const/high16 v14, 0x40900000    # 4.5f

    invoke-static {v13, v10, v14}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->circle(FFF)[F

    move-result-object v10

    const/4 v13, 0x1

    invoke-direct {v11, v12, v10, v13}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 497
    const v10, 0x3eb33333    # 0.35f

    const v12, 0x3f266666    # 0.65f

    mul-float/2addr v12, v6

    add-float/2addr v10, v12

    float-to-double v12, v9

    const-wide v14, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v9, v12

    mul-float/2addr v9, v10

    iput v9, v11, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 498
    move-object/from16 v0, p0

    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 493
    add-int/lit8 v4, v4, 0x1

    goto :goto_d4

    .line 472
    :cond_123
    const/4 v2, 0x1

    move v4, v2

    goto/16 :goto_7

    .line 473
    :cond_127
    const/4 v2, 0x3

    move v3, v2

    goto/16 :goto_e

    .line 474
    :cond_12b
    const/4 v2, 0x5

    goto/16 :goto_14

    .line 478
    :cond_12e
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    goto/16 :goto_47

    .line 501
    :cond_133
    return-void
.end method

.method private static forehead(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;",
            ">;",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;",
            ")V"
        }
    .end annotation

    .prologue
    const/4 v8, 0x3

    const v11, 0x3d4ccccd    # 0.05f

    const/16 v7, 0x8

    const/4 v0, 0x0

    const/4 v10, 0x1

    .line 505
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->level:[F

    aget v2, v1, v7

    .line 506
    const/16 v1, 0x23

    new-array v1, v1, [F

    fill-array-data v1, :array_104

    .line 508
    const v3, 0x3ca3d70a    # 0.02f

    cmpl-float v3, v2, v3

    if-lez v3, :cond_28

    .line 509
    new-instance v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    invoke-direct {v3, v7, v1, v10}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 510
    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v4, v2

    iput v4, v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 511
    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 513
    :cond_28
    new-instance v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/4 v4, 0x6

    invoke-direct {v3, v4, v1, v10}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 514
    const v1, 0x3e3851ec    # 0.18f

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, v2

    add-float/2addr v1, v4

    iput v1, v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 515
    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 516
    const/4 v1, -0x3

    :goto_3c
    if-gt v1, v8, :cond_a2

    .line 517
    mul-int/lit8 v3, v1, 0x34

    add-int/lit16 v3, v3, 0x258

    int-to-float v3, v3

    .line 518
    const/16 v4, 0xa

    new-array v4, v4, [F

    const/4 v5, 0x0

    aput v5, v4, v0

    aput v3, v4, v10

    const/4 v5, 0x2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v6

    mul-int/lit8 v6, v6, 0xa

    add-int/lit16 v6, v6, 0x118

    int-to-float v6, v6

    aput v6, v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    aput v5, v4, v8

    const/4 v5, 0x4

    mul-int/lit8 v6, v1, 0x4

    int-to-float v6, v6

    add-float/2addr v6, v3

    aput v6, v4, v5

    const/4 v5, 0x5

    const/high16 v6, 0x43a50000    # 330.0f

    aput v6, v4, v5

    const/4 v5, 0x6

    mul-int/lit8 v6, v1, 0x6

    int-to-float v6, v6

    add-float/2addr v6, v3

    aput v6, v4, v5

    const/4 v5, 0x7

    const/high16 v6, 0x43be0000    # 380.0f

    aput v6, v4, v5

    mul-int/lit8 v5, v1, 0x8

    int-to-float v5, v5

    add-float/2addr v3, v5

    aput v3, v4, v7

    const/16 v3, 0x9

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v5

    mul-int/lit8 v5, v5, 0x4

    rsub-int v5, v5, 0x1a2

    int-to-float v5, v5

    aput v5, v4, v3

    .line 519
    new-instance v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/4 v5, 0x7

    invoke-direct {v3, v5, v4, v0}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 520
    const v4, 0x3e99999a    # 0.3f

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v5, v2

    add-float/2addr v4, v5

    iput v4, v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 521
    const v4, 0x3f333333    # 0.7f

    iput v4, v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->width:F

    .line 522
    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 516
    add-int/lit8 v1, v1, 0x1

    goto :goto_3c

    .line 524
    :cond_a2
    cmpl-float v1, v2, v11

    if-lez v1, :cond_102

    .line 525
    :goto_a6
    const/16 v1, 0xa

    if-ge v0, v1, :cond_102

    .line 526
    iget v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->t:F

    const v3, 0x3fd9999a    # 1.7f

    mul-float/2addr v1, v3

    int-to-float v3, v0

    const v4, 0x3e0c49ba    # 0.137f

    mul-float/2addr v3, v4

    add-float/2addr v1, v3

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->frac(F)F

    move-result v1

    .line 527
    const/high16 v3, 0x43d70000    # 430.0f

    int-to-float v4, v0

    const v5, 0x3f1e353f    # 0.618f

    mul-float/2addr v4, v5

    const v5, 0x3de147ae    # 0.11f

    add-float/2addr v4, v5

    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->frac(F)F

    move-result v4

    const/high16 v5, 0x43aa0000    # 340.0f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 528
    const/high16 v4, 0x43960000    # 300.0f

    int-to-float v5, v0

    const v6, 0x3ec39581    # 0.382f

    mul-float/2addr v5, v6

    iget v6, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->t:F

    mul-float/2addr v6, v11

    add-float/2addr v5, v6

    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->frac(F)F

    move-result v5

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 529
    new-instance v5, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v6, 0xe

    const/high16 v7, 0x40600000    # 3.5f

    invoke-static {v3, v4, v7}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->circle(FFF)[F

    move-result-object v3

    invoke-direct {v5, v6, v3, v10}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 530
    float-to-double v6, v1

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v1, v6

    mul-float/2addr v1, v2

    iput v1, v5, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 531
    invoke-interface {p0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 525
    add-int/lit8 v0, v0, 0x1

    goto :goto_a6

    .line 534
    :cond_102
    return-void

    .line 506
    nop

    :array_104
    .array-data 4
        0x0
        0x44160000    # 600.0f
        0x43830000    # 262.0f
        0x40000000    # 2.0f
        0x442f0000    # 700.0f
        0x43830000    # 262.0f
        0x44480000    # 800.0f
        0x43960000    # 300.0f
        0x444d0000    # 820.0f
        0x43be0000    # 380.0f
        0x40000000    # 2.0f
        0x443e0000    # 760.0f
        0x43cd0000    # 410.0f
        0x442a0000    # 680.0f
        0x43d20000    # 420.0f
        0x441b0000    # 620.0f
        0x43d48000    # 425.0f
        0x3f800000    # 1.0f
        0x44110000    # 580.0f
        0x43d48000    # 425.0f
        0x40000000    # 2.0f
        0x44020000    # 520.0f
        0x43d20000    # 420.0f
        0x43dc0000    # 440.0f
        0x43cd0000    # 410.0f
        0x43be0000    # 380.0f
        0x43be0000    # 380.0f
        0x40000000    # 2.0f
        0x43c80000    # 400.0f
        0x43960000    # 300.0f
        0x43fa0000    # 500.0f
        0x43830000    # 262.0f
        0x44160000    # 600.0f
        0x43830000    # 262.0f
        0x40400000    # 3.0f
    .end array-data
.end method

.method static frac(F)F
    .registers 3

    .prologue
    .line 692
    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-float v0, v0

    sub-float v0, p0, v0

    return v0
.end method

.method public static inMask(FFF)Z
    .registers 11

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 375
    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_C:[F

    aget v2, v2, v1

    sub-float v2, p0, v2

    const/high16 v3, 0x439b0000    # 310.0f

    mul-float/2addr v3, p2

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    float-to-double v2, v2

    sget-object v4, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_C:[F

    aget v4, v4, v0

    sub-float v4, p1, v4

    const v5, 0x43ac8000    # 345.0f

    mul-float/2addr v5, p2

    div-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    float-to-double v4, v4

    .line 376
    mul-double v6, v2, v2

    mul-double/2addr v2, v6

    mul-double v6, v4, v4

    mul-double/2addr v4, v6

    add-double/2addr v2, v4

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpg-double v2, v2, v4

    if-gez v2, :cond_2f

    :goto_2e
    return v0

    :cond_2f
    move v0, v1

    goto :goto_2e
.end method

.method static lerp([F[FF)[F
    .registers 9

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 180
    const/4 v0, 0x2

    new-array v0, v0, [F

    aget v1, p0, v4

    aget v2, p1, v4

    aget v3, p0, v4

    sub-float/2addr v2, v3

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    aput v1, v0, v4

    aget v1, p0, v5

    aget v2, p1, v5

    aget v3, p0, v5

    sub-float/2addr v2, v3

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    aput v1, v0, v5

    return-object v0
.end method

.method private static lift(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;II)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;",
            ">;",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;",
            "II)V"
        }
    .end annotation

    .prologue
    const/16 v8, 0xd

    const v5, 0x3de147ae    # 0.11f

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 450
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->level:[F

    aget v2, v0, p3

    .line 451
    const v0, 0x3dcccccd    # 0.1f

    cmpg-float v0, v2, v0

    if-ltz v0, :cond_18

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->dim:[Z

    aget-boolean v0, v0, p3

    if-eqz v0, :cond_19

    .line 468
    :cond_18
    :goto_18
    return-void

    .line 454
    :cond_19
    sget-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MOUTH:[F

    aget v0, v0, v6

    sget-object v1, Lcom/isaigu/gymapp/wearable/face/FaceArt;->ZM_O:[F

    aget v1, v1, v6

    sget-object v3, Lcom/isaigu/gymapp/wearable/face/FaceArt;->ZM_I:[F

    aget v3, v3, v6

    sub-float/2addr v1, v3

    mul-float/2addr v1, v5

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 455
    sget-object v1, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MOUTH:[F

    aget v1, v1, v7

    sget-object v3, Lcom/isaigu/gymapp/wearable/face/FaceArt;->ZM_O:[F

    aget v3, v3, v7

    sget-object v4, Lcom/isaigu/gymapp/wearable/face/FaceArt;->ZM_I:[F

    aget v4, v4, v7

    sub-float/2addr v3, v4

    mul-float/2addr v3, v5

    mul-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 456
    new-instance v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v4, 0x11

    if-nez p2, :cond_43

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->mx(F)F

    move-result v0

    :cond_43
    const/high16 v5, 0x40e00000    # 7.0f

    invoke-static {v0, v1, v5}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->circle(FFF)[F

    move-result-object v0

    invoke-direct {v3, v4, v0, v7}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 457
    iput v2, v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 458
    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 459
    const/16 v0, 0xa

    new-array v0, v0, [F

    fill-array-data v0, :array_84

    .line 460
    const/16 v1, 0x9

    new-array v1, v1, [F

    fill-array-data v1, :array_9c

    .line 461
    new-instance v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    if-nez p2, :cond_67

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->mirror([F)[F

    move-result-object v0

    :cond_67
    invoke-direct {v3, v8, v0, v6}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 462
    iput v2, v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 463
    iput-boolean v7, v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->dashed:Z

    .line 464
    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 465
    new-instance v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    if-nez p2, :cond_82

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->mirror([F)[F

    move-result-object v0

    :goto_79
    invoke-direct {v3, v8, v0, v6}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 466
    iput v2, v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 467
    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_82
    move-object v0, v1

    .line 465
    goto :goto_79

    .line 459
    :array_84
    .array-data 4
        0x0
        0x44598000    # 870.0f
        0x44570000    # 860.0f
        0x40000000    # 2.0f
        0x445e8000    # 890.0f
        0x444f8000    # 830.0f
        0x44600000    # 896.0f
        0x44458000    # 790.0f
        0x445d0000    # 884.0f
        0x44398000    # 742.0f
    .end array-data

    .line 460
    :array_9c
    .array-data 4
        0x0
        0x445a0000    # 872.0f
        0x443e0000    # 760.0f
        0x3f800000    # 1.0f
        0x445d0000    # 884.0f
        0x44390000    # 740.0f
        0x3f800000    # 1.0f
        0x44604000    # 897.0f
        0x443e0000    # 760.0f
    .end array-data
.end method

.method private static mask(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;",
            ">;",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;",
            ")V"
        }
    .end annotation

    .prologue
    const/high16 v12, 0x40000000    # 2.0f

    const v11, 0x3f0ccccd    # 0.55f

    const/16 v10, 0x13

    const/4 v9, 0x0

    const/4 v8, 0x1

    .line 275
    const/high16 v0, 0x3f400000    # 0.75f

    const/high16 v1, 0x3e800000    # 0.25f

    iget v2, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->t:F

    const v3, 0x3fa66666    # 1.3f

    mul-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 276
    new-instance v1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    invoke-static {}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->maskOutline()[F

    move-result-object v2

    invoke-direct {v1, v10, v2, v8}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 277
    const v2, 0x3e23d70a    # 0.16f

    iget v3, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->light:F

    mul-float/2addr v2, v3

    mul-float/2addr v0, v2

    iput v0, v1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 278
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 279
    new-instance v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    invoke-static {}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->maskOutline()[F

    move-result-object v1

    invoke-direct {v0, v10, v1, v9}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 280
    iget v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->light:F

    mul-float/2addr v1, v11

    iput v1, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 281
    const v1, 0x3f99999a    # 1.2f

    iput v1, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->width:F

    .line 282
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 283
    const/high16 v2, 0x42100000    # 36.0f

    .line 284
    sget-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_C:[F

    aget v0, v0, v8

    const v1, 0x43ac8000    # 345.0f

    sub-float/2addr v0, v1

    add-float/2addr v0, v2

    :goto_51
    sget-object v1, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_C:[F

    aget v1, v1, v8

    const v3, 0x43ac8000    # 345.0f

    add-float/2addr v1, v3

    div-float v3, v2, v12

    sub-float/2addr v1, v3

    cmpg-float v1, v0, v1

    if-gez v1, :cond_ba

    .line 285
    sget-object v1, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_C:[F

    aget v1, v1, v9

    const/high16 v3, 0x439b0000    # 310.0f

    sub-float/2addr v1, v3

    add-float/2addr v1, v2

    :goto_68
    sget-object v3, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_C:[F

    aget v3, v3, v9

    const/high16 v4, 0x439b0000    # 310.0f

    add-float/2addr v3, v4

    cmpg-float v3, v1, v3

    if-gez v3, :cond_b8

    .line 286
    const v3, 0x3f666666    # 0.9f

    invoke-static {v1, v0, v3}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->inMask(FFF)Z

    move-result v3

    if-eqz v3, :cond_82

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->openingAt(FF)Z

    move-result v3

    if-eqz v3, :cond_84

    .line 285
    :cond_82
    :goto_82
    add-float/2addr v1, v2

    goto :goto_68

    .line 289
    :cond_84
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {v1, v0, v3}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->nearMaskEms(FFF)Z

    move-result v3

    if-nez v3, :cond_82

    .line 292
    new-instance v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/high16 v4, 0x40900000    # 4.5f

    invoke-static {v1, v0, v4}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->circle(FFF)[F

    move-result-object v4

    invoke-direct {v3, v10, v4, v8}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 293
    iget v4, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->light:F

    const v5, 0x3eb33333    # 0.35f

    iget v6, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->t:F

    mul-float/2addr v6, v12

    const v7, 0x3cf5c28f    # 0.03f

    mul-float/2addr v7, v1

    add-float/2addr v6, v7

    const v7, 0x3ca3d70a    # 0.02f

    mul-float/2addr v7, v0

    add-float/2addr v6, v7

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v5, v6

    add-float/2addr v5, v11

    mul-float/2addr v4, v5

    iput v4, v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 294
    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_82

    .line 284
    :cond_b8
    add-float/2addr v0, v2

    goto :goto_51

    .line 297
    :cond_ba
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->maskEms(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;)V

    .line 298
    return-void
.end method

.method private static maskEms(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;",
            ">;",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;",
            ")V"
        }
    .end annotation

    .prologue
    const/4 v5, 0x1

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 327
    move v6, v1

    :goto_5
    const/4 v0, 0x2

    if-ge v6, v0, :cond_73

    move v0, v1

    .line 328
    :goto_9
    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_EMS_PTS:[[F

    array-length v2, v2

    if-ge v0, v2, :cond_6f

    .line 329
    if-nez v6, :cond_5d

    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_EMS_PTS:[[F

    aget-object v2, v2, v0

    aget v2, v2, v1

    .line 330
    :goto_16
    sget-object v4, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_EMS_PTS:[[F

    aget-object v4, v4, v0

    aget v7, v4, v5

    .line 331
    iget v4, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->maskZone:I

    sget-object v8, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_EMS_ZONE:[I

    aget v8, v8, v0

    if-ne v4, v8, :cond_67

    move v4, v5

    .line 332
    :goto_25
    if-eqz v4, :cond_3b

    .line 333
    new-instance v8, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v9, 0x8

    const/high16 v10, 0x41a00000    # 20.0f

    invoke-static {v2, v7, v10}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->circle(FFF)[F

    move-result-object v10

    invoke-direct {v8, v9, v10, v1}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 334
    iget v9, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->light:F

    iput v9, v8, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 335
    invoke-interface {p0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 337
    :cond_3b
    new-instance v8, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v9, 0x14

    const/high16 v10, 0x41500000    # 13.0f

    invoke-static {v2, v7, v10}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->circle(FFF)[F

    move-result-object v2

    invoke-direct {v8, v9, v2, v1}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 338
    iget v7, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->light:F

    if-eqz v4, :cond_69

    move v2, v3

    :goto_4d
    mul-float/2addr v2, v7

    iput v2, v8, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 339
    if-eqz v4, :cond_6d

    const v2, 0x3fcccccd    # 1.6f

    :goto_55
    iput v2, v8, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->width:F

    .line 340
    invoke-interface {p0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 328
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 329
    :cond_5d
    const/high16 v2, 0x44960000    # 1200.0f

    sget-object v4, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_EMS_PTS:[[F

    aget-object v4, v4, v0

    aget v4, v4, v1

    sub-float/2addr v2, v4

    goto :goto_16

    :cond_67
    move v4, v1

    .line 331
    goto :goto_25

    .line 338
    :cond_69
    const v2, 0x3f333333    # 0.7f

    goto :goto_4d

    :cond_6d
    move v2, v3

    .line 339
    goto :goto_55

    .line 327
    :cond_6f
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_5

    .line 343
    :cond_73
    return-void
.end method

.method static maskOutline()[F
    .registers 16

    .prologue
    const/4 v2, 0x0

    const-wide v14, 0x3fe5555555555555L    # 0.6666666666666666

    .line 360
    const/16 v3, 0x48

    .line 361
    const/16 v0, 0xd9

    new-array v4, v0, [F

    move v1, v2

    .line 362
    :goto_d
    if-ge v1, v3, :cond_6d

    .line 363
    const-wide v6, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v8, v1

    mul-double/2addr v6, v8

    int-to-double v8, v3

    div-double/2addr v6, v8

    .line 364
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    .line 365
    mul-int/lit8 v5, v1, 0x3

    if-nez v1, :cond_6a

    const/4 v0, 0x0

    :goto_25
    aput v0, v4, v5

    .line 366
    mul-int/lit8 v0, v1, 0x3

    add-int/lit8 v0, v0, 0x1

    sget-object v5, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_C:[F

    aget v5, v5, v2

    const-wide v10, 0x4073600000000000L    # 310.0

    invoke-static {v8, v9}, Ljava/lang/Math;->signum(D)D

    move-result-wide v12

    mul-double/2addr v10, v12

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    invoke-static {v8, v9, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v8

    mul-double/2addr v8, v10

    double-to-float v8, v8

    add-float/2addr v5, v8

    aput v5, v4, v0

    .line 367
    mul-int/lit8 v0, v1, 0x3

    add-int/lit8 v0, v0, 0x2

    sget-object v5, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_C:[F

    const/4 v8, 0x1

    aget v5, v5, v8

    const-wide v8, 0x4075900000000000L    # 345.0

    invoke-static {v6, v7}, Ljava/lang/Math;->signum(D)D

    move-result-wide v10

    mul-double/2addr v8, v10

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    invoke-static {v6, v7, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    mul-double/2addr v6, v8

    double-to-float v6, v6

    add-float/2addr v5, v6

    aput v5, v4, v0

    .line 362
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_d

    .line 365
    :cond_6a
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_25

    .line 369
    :cond_6d
    const/16 v0, 0xd8

    const/high16 v1, 0x40400000    # 3.0f

    aput v1, v4, v0

    .line 370
    return-object v4
.end method

.method public static maskZoneAt(J)I
    .registers 10

    .prologue
    const-wide/16 v6, 0x4

    .line 320
    const-wide/16 v0, 0xdac

    .line 321
    mul-long v2, v0, v6

    rem-long v2, p0, v2

    mul-long v4, v0, v6

    add-long/2addr v2, v4

    mul-long v4, v0, v6

    rem-long/2addr v2, v4

    .line 322
    rem-long v4, v2, v0

    const-wide/16 v6, 0xbb8

    cmp-long v4, v4, v6

    if-gez v4, :cond_1a

    div-long v0, v2, v0

    long-to-int v0, v0

    :goto_19
    return v0

    :cond_1a
    const/4 v0, -0x1

    goto :goto_19
.end method

.method static mirror([F)[F
    .registers 9

    .prologue
    const/4 v2, 0x0

    .line 678
    invoke-virtual {p0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    move v1, v2

    .line 680
    :goto_8
    array-length v3, v0

    if-ge v1, v3, :cond_41

    .line 681
    aget v3, v0, v1

    .line 682
    const/4 v4, 0x0

    cmpl-float v4, v3, v4

    if-eqz v4, :cond_18

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v4, v3, v4

    if-nez v4, :cond_31

    :cond_18
    const/4 v3, 0x1

    :goto_19
    move v4, v2

    .line 683
    :goto_1a
    if-ge v4, v3, :cond_3b

    .line 684
    add-int/lit8 v5, v1, 0x1

    mul-int/lit8 v6, v4, 0x2

    add-int/2addr v5, v6

    add-int/lit8 v6, v1, 0x1

    mul-int/lit8 v7, v4, 0x2

    add-int/2addr v6, v7

    aget v6, v0, v6

    invoke-static {v6}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->mx(F)F

    move-result v6

    aput v6, v0, v5

    .line 683
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    .line 682
    :cond_31
    const/high16 v4, 0x40000000    # 2.0f

    cmpl-float v3, v3, v4

    if-nez v3, :cond_39

    const/4 v3, 0x3

    goto :goto_19

    :cond_39
    move v3, v2

    goto :goto_19

    .line 686
    :cond_3b
    mul-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, 0x1

    add-int/2addr v1, v3

    .line 687
    goto :goto_8

    .line 688
    :cond_41
    return-object v0
.end method

.method static mx(F)F
    .registers 2

    .prologue
    .line 168
    const/high16 v0, 0x44960000    # 1200.0f

    sub-float/2addr v0, p0

    return v0
.end method

.method public static nearMaskEms(FFF)Z
    .registers 13

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 347
    sget-object v5, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_EMS_PTS:[[F

    array-length v6, v5

    move v4, v2

    :goto_6
    if-ge v4, v6, :cond_37

    aget-object v7, v5, v4

    move v3, v2

    .line 348
    :goto_b
    const/4 v0, 0x2

    if-ge v3, v0, :cond_33

    .line 349
    if-nez v3, :cond_29

    aget v0, v7, v2

    .line 350
    :goto_12
    sub-float v8, p0, v0

    sub-float v0, p0, v0

    mul-float/2addr v0, v8

    aget v8, v7, v1

    sub-float v8, p1, v8

    aget v9, v7, v1

    sub-float v9, p1, v9

    mul-float/2addr v8, v9

    add-float/2addr v0, v8

    mul-float v8, p2, p2

    cmpg-float v0, v0, v8

    if-gez v0, :cond_2f

    move v0, v1

    .line 355
    :goto_28
    return v0

    .line 349
    :cond_29
    const/high16 v0, 0x44960000    # 1200.0f

    aget v8, v7, v2

    sub-float/2addr v0, v8

    goto :goto_12

    .line 348
    :cond_2f
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_b

    .line 347
    :cond_33
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_6

    :cond_37
    move v0, v2

    .line 355
    goto :goto_28
.end method

.method private static nogo(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;",
            ">;",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;",
            ")V"
        }
    .end annotation

    .prologue
    .line 593
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-nez v0, :cond_24

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    if-nez v0, :cond_24

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    const/4 v1, 0x2

    aget-boolean v0, v0, v1

    if-nez v0, :cond_24

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    const/4 v1, 0x3

    aget-boolean v0, v0, v1

    if-nez v0, :cond_24

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    const/16 v1, 0x8

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_ea

    :cond_24
    const/4 v0, 0x1

    .line 594
    :goto_25
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    const/4 v2, 0x0

    aget-boolean v1, v1, v2

    if-nez v1, :cond_4f

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    const/4 v2, 0x1

    aget-boolean v1, v1, v2

    if-nez v1, :cond_4f

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    const/4 v2, 0x6

    aget-boolean v1, v1, v2

    if-nez v1, :cond_4f

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    const/4 v2, 0x7

    aget-boolean v1, v1, v2

    if-nez v1, :cond_4f

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    const/4 v2, 0x4

    aget-boolean v1, v1, v2

    if-nez v1, :cond_4f

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    const/4 v2, 0x5

    aget-boolean v1, v1, v2

    if-eqz v1, :cond_ed

    :cond_4f
    const/4 v1, 0x1

    .line 595
    :goto_50
    const/4 v2, 0x0

    move v4, v2

    :goto_52
    const/4 v2, 0x2

    if-ge v4, v2, :cond_10c

    .line 596
    if-eqz v0, :cond_82

    .line 597
    new-instance v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v5, 0x9

    if-nez v4, :cond_f0

    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceArt;->EYE:[F

    const/4 v6, 0x0

    aget v2, v2, v6

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->mx(F)F

    move-result v2

    :goto_66
    sget-object v6, Lcom/isaigu/gymapp/wearable/face/FaceArt;->EYE:[F

    const/4 v7, 0x1

    aget v6, v6, v7

    const/high16 v7, 0x432c0000    # 172.0f

    const/high16 v8, 0x42e80000    # 116.0f

    invoke-static {v2, v6, v7, v8}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->ellipse(FFFF)[F

    move-result-object v2

    const/4 v6, 0x0

    invoke-direct {v3, v5, v2, v6}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 598
    const/4 v2, 0x1

    iput-boolean v2, v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->dashed:Z

    .line 599
    const v2, 0x3f4ccccd    # 0.8f

    iput v2, v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 600
    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 602
    :cond_82
    if-eqz v1, :cond_9b

    .line 603
    if-nez v4, :cond_f7

    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceArt;->TRUNK:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->mx(F)F

    move-result v2

    :goto_8f
    sget-object v3, Lcom/isaigu/gymapp/wearable/face/FaceArt;->TRUNK:[F

    const/4 v5, 0x1

    aget v3, v3, v5

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->nogoMark(FF)Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 605
    :cond_9b
    if-nez v4, :cond_fd

    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceArt;->NECK:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->mx(F)F

    move-result v2

    :goto_a6
    sget-object v3, Lcom/isaigu/gymapp/wearable/face/FaceArt;->NECK:[F

    const/4 v5, 0x1

    aget v3, v3, v5

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->nogoMark(FF)Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 606
    sget-object v5, Lcom/isaigu/gymapp/wearable/face/FaceArt;->FORAMINA:[[F

    array-length v6, v5

    const/4 v2, 0x0

    move v3, v2

    :goto_b7
    if-ge v3, v6, :cond_107

    aget-object v7, v5, v3

    .line 608
    new-instance v8, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v9, 0x9

    if-nez v4, :cond_103

    const/4 v2, 0x0

    aget v2, v7, v2

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->mx(F)F

    move-result v2

    :goto_c8
    const/4 v10, 0x1

    aget v7, v7, v10

    const v10, 0x415ccccd    # 13.8f

    invoke-static {v2, v7, v10}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->circle(FFF)[F

    move-result-object v2

    const/4 v7, 0x0

    invoke-direct {v8, v9, v2, v7}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 609
    const/4 v2, 0x1

    iput-boolean v2, v8, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->dashed:Z

    .line 610
    const v2, 0x3f19999a    # 0.6f

    iput v2, v8, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 611
    const v2, 0x3f4ccccd    # 0.8f

    iput v2, v8, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->width:F

    .line 612
    invoke-interface {p0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 606
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_b7

    .line 593
    :cond_ea
    const/4 v0, 0x0

    goto/16 :goto_25

    .line 594
    :cond_ed
    const/4 v1, 0x0

    goto/16 :goto_50

    .line 597
    :cond_f0
    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceArt;->EYE:[F

    const/4 v6, 0x0

    aget v2, v2, v6

    goto/16 :goto_66

    .line 603
    :cond_f7
    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceArt;->TRUNK:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    goto :goto_8f

    .line 605
    :cond_fd
    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceArt;->NECK:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    goto :goto_a6

    .line 608
    :cond_103
    const/4 v2, 0x0

    aget v2, v7, v2

    goto :goto_c8

    .line 595
    :cond_107
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto/16 :goto_52

    .line 615
    :cond_10c
    return-void
.end method

.method private static nogoMark(FF)Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;
    .registers 8

    .prologue
    const/4 v5, 0x0

    .line 619
    const v0, 0x419a8f5c    # 19.32f

    .line 620
    const v1, 0x3f350481    # 0.7071f

    mul-float/2addr v1, v0

    .line 621
    invoke-static {p0, p1, v0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->circle(FFF)[F

    move-result-object v0

    .line 622
    array-length v2, v0

    add-int/lit8 v2, v2, 0x6

    new-array v2, v2, [F

    .line 623
    array-length v3, v0

    invoke-static {v0, v5, v2, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 624
    array-length v0, v0

    .line 625
    const/4 v3, 0x0

    aput v3, v2, v0

    .line 626
    add-int/lit8 v3, v0, 0x1

    sub-float v4, p0, v1

    aput v4, v2, v3

    .line 627
    add-int/lit8 v3, v0, 0x2

    add-float v4, p1, v1

    aput v4, v2, v3

    .line 628
    add-int/lit8 v3, v0, 0x3

    const/high16 v4, 0x3f800000    # 1.0f

    aput v4, v2, v3

    .line 629
    add-int/lit8 v3, v0, 0x4

    add-float v4, p0, v1

    aput v4, v2, v3

    .line 630
    add-int/lit8 v0, v0, 0x5

    sub-float v1, p1, v1

    aput v1, v2, v0

    .line 631
    new-instance v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v1, 0x9

    invoke-direct {v0, v1, v2, v5}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 632
    const v1, 0x3fb33333    # 1.4f

    iput v1, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->width:F

    .line 633
    return-object v0
.end method

.method public static openingAt(FF)Z
    .registers 9

    .prologue
    const/high16 v6, 0x44160000    # 600.0f

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 381
    sub-float v0, p0, v6

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 382
    sget-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->EYE:[F

    aget v0, v0, v2

    sub-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    sub-float v0, v3, v0

    const/high16 v4, 0x42b80000    # 92.0f

    div-float/2addr v0, v4

    .line 383
    sget-object v4, Lcom/isaigu/gymapp/wearable/face/FaceArt;->EYE:[F

    aget v4, v4, v1

    sub-float v4, p1, v4

    const/high16 v5, 0x42680000    # 58.0f

    div-float/2addr v4, v5

    .line 384
    mul-float/2addr v0, v0

    mul-float/2addr v4, v4

    add-float/2addr v0, v4

    const/high16 v4, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v4

    if-gtz v0, :cond_65

    move v4, v1

    .line 385
    :goto_2b
    const/high16 v0, 0x42400000    # 48.0f

    cmpg-float v0, v3, v0

    if-gez v0, :cond_67

    cmpl-float v0, p1, v6

    if-lez v0, :cond_67

    const/high16 v0, 0x444d0000    # 820.0f

    cmpg-float v0, p1, v0

    if-gez v0, :cond_67

    move v0, v1

    .line 386
    :goto_3c
    sget-object v5, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MOUTH:[F

    aget v5, v5, v2

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/high16 v6, 0x41a00000    # 20.0f

    add-float/2addr v5, v6

    cmpg-float v3, v3, v5

    if-gez v3, :cond_69

    sget-object v3, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MOUTH:[F

    aget v3, v3, v1

    sub-float v3, p1, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v5, 0x42200000    # 40.0f

    cmpg-float v3, v3, v5

    if-gez v3, :cond_69

    move v3, v1

    .line 387
    :goto_5d
    if-nez v4, :cond_63

    if-nez v0, :cond_63

    if-eqz v3, :cond_64

    :cond_63
    move v2, v1

    :cond_64
    return v2

    :cond_65
    move v4, v2

    .line 384
    goto :goto_2b

    :cond_67
    move v0, v2

    .line 385
    goto :goto_3c

    :cond_69
    move v3, v2

    .line 386
    goto :goto_5d
.end method

.method private static pad2(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;I)V
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;",
            ">;",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 563
    move-object/from16 v0, p1

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->placing:Z

    if-eqz v2, :cond_f8

    const v2, 0x3f0ccccd    # 0.55f

    const v3, 0x3ee66666    # 0.45f

    move-object/from16 v0, p1

    iget v4, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->t:F

    const/high16 v5, 0x40800000    # 4.0f

    mul-float/2addr v4, v5

    move/from16 v0, p2

    int-to-float v5, v0

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    move v8, v2

    .line 564
    :goto_20
    invoke-static/range {p2 .. p2}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->pads(I)[[F

    move-result-object v10

    .line 565
    invoke-static/range {p2 .. p2}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->padAngle(I)F

    move-result v7

    .line 566
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->level:[F

    aget v11, v2, p2

    .line 567
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->dim:[Z

    aget-boolean v12, v2, p2

    .line 568
    const/4 v2, 0x0

    move v9, v2

    :goto_36
    const/4 v2, 0x2

    if-ge v9, v2, :cond_11b

    .line 569
    aget-object v13, v10, v9

    .line 570
    const v2, 0x3d4ccccd    # 0.05f

    cmpl-float v2, v11, v2

    if-lez v2, :cond_80

    if-nez v12, :cond_80

    .line 571
    move-object/from16 v0, p1

    iget v2, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->t:F

    const v3, 0x3fcccccd    # 1.6f

    mul-float/2addr v2, v3

    int-to-float v3, v9

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->frac(F)F

    move-result v2

    .line 572
    new-instance v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v4, 0xf

    const/4 v5, 0x0

    aget v5, v13, v5

    const/4 v6, 0x1

    aget v6, v13, v6

    move-object/from16 v0, p1

    iget-boolean v14, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->small:Z

    invoke-static {v14}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->padHh(Z)F

    move-result v14

    const v15, 0x41dccccd    # 27.6f

    mul-float/2addr v15, v2

    add-float/2addr v14, v15

    invoke-static {v5, v6, v14}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->circle(FFF)[F

    move-result-object v5

    const/4 v6, 0x0

    invoke-direct {v3, v4, v5, v6}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 573
    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v2, v4, v2

    mul-float/2addr v2, v11

    iput v2, v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 574
    move-object/from16 v0, p0

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 576
    :cond_80
    const/4 v2, 0x0

    aget v2, v13, v2

    const/4 v3, 0x1

    aget v3, v13, v3

    move-object/from16 v0, p1

    iget-boolean v4, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->small:Z

    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->padHw(Z)F

    move-result v4

    move-object/from16 v0, p1

    iget-boolean v5, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->small:Z

    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->padHh(Z)F

    move-result v5

    const/high16 v6, 0x41380000    # 11.5f

    invoke-static/range {v2 .. v7}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->roundRect(FFFFFF)[F

    move-result-object v3

    .line 577
    new-instance v4, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v2, 0xa

    const/4 v5, 0x1

    invoke-direct {v4, v2, v3, v5}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 578
    if-eqz v12, :cond_fd

    const v2, 0x3e4ccccd    # 0.2f

    :goto_a9
    mul-float/2addr v2, v8

    iput v2, v4, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 579
    move-object/from16 v0, p0

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 580
    new-instance v4, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v2, 0xb

    const/4 v5, 0x0

    invoke-direct {v4, v2, v3, v5}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 581
    if-eqz v12, :cond_10b

    const v2, 0x3e99999a    # 0.3f

    :goto_be
    mul-float/2addr v2, v8

    iput v2, v4, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 582
    move-object/from16 v0, p1

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->outline:Z

    iput-boolean v2, v4, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->dashed:Z

    .line 583
    move-object/from16 v0, p0

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 584
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->label:[Ljava/lang/String;

    aget-object v2, v2, p2

    if-eqz v2, :cond_f3

    .line 585
    new-instance v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v2, 0xc

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->label:[Ljava/lang/String;

    aget-object v4, v4, p2

    const/4 v5, 0x0

    aget v5, v13, v5

    const/4 v6, 0x1

    aget v6, v13, v6

    invoke-direct {v3, v2, v4, v5, v6}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(ILjava/lang/String;FF)V

    .line 586
    if-eqz v12, :cond_118

    const v2, 0x3ecccccd    # 0.4f

    :goto_ec
    iput v2, v3, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 587
    move-object/from16 v0, p0

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 568
    :cond_f3
    add-int/lit8 v2, v9, 0x1

    move v9, v2

    goto/16 :goto_36

    .line 563
    :cond_f8
    const/high16 v2, 0x3f800000    # 1.0f

    move v8, v2

    goto/16 :goto_20

    .line 578
    :cond_fd
    move-object/from16 v0, p1

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->outline:Z

    if-eqz v2, :cond_107

    const v2, 0x3df5c28f    # 0.12f

    goto :goto_a9

    :cond_107
    const v2, 0x3f0ccccd    # 0.55f

    goto :goto_a9

    .line 581
    :cond_10b
    move-object/from16 v0, p1

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->outline:Z

    if-eqz v2, :cond_115

    const v2, 0x3f333333    # 0.7f

    goto :goto_be

    :cond_115
    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_be

    .line 586
    :cond_118
    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_ec

    .line 590
    :cond_11b
    return-void
.end method

.method public static padAngle(I)F
    .registers 7

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 213
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->pads(I)[[F

    move-result-object v0

    .line 214
    const/16 v1, 0x8

    if-eq p0, v1, :cond_e

    const/16 v1, 0x9

    if-ne p0, v1, :cond_10

    .line 215
    :cond_e
    const/4 v0, 0x0

    .line 217
    :goto_f
    return v0

    :cond_10
    aget-object v1, v0, v5

    aget v1, v1, v5

    aget-object v2, v0, v4

    aget v2, v2, v5

    sub-float/2addr v1, v2

    float-to-double v2, v1

    aget-object v1, v0, v5

    aget v1, v1, v4

    aget-object v0, v0, v4

    aget v0, v0, v4

    sub-float v0, v1, v0

    float-to-double v0, v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float v0, v0

    goto :goto_f
.end method

.method public static padHh(Z)F
    .registers 3

    .prologue
    const v1, 0x3f4ccccd    # 0.8f

    .line 164
    if-eqz p0, :cond_5

    :cond_5
    const/high16 v0, 0x42380000    # 46.0f

    mul-float/2addr v0, v1

    return v0
.end method

.method public static padHw(Z)F
    .registers 3

    .prologue
    .line 160
    if-eqz p0, :cond_9

    const v0, 0x3f19999a    # 0.6f

    :goto_5
    const/high16 v1, 0x42380000    # 46.0f

    mul-float/2addr v0, v1

    return v0

    :cond_9
    const v0, 0x3f733333    # 0.95f

    goto :goto_5
.end method

.method public static pads(I)[[F
    .registers 7

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v2, 0x2

    .line 189
    packed-switch p0, :pswitch_data_a4

    .line 207
    new-array v0, v2, [[F

    sget-object v1, Lcom/isaigu/gymapp/wearable/face/FaceArt;->ZM_O:[F

    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceArt;->ZM_I:[F

    const v3, 0x3e4ccccd    # 0.2f

    invoke-static {v1, v2, v3}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->lerp([F[FF)[F

    move-result-object v1

    invoke-static {v1, p0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->at([FI)[F

    move-result-object v1

    aput-object v1, v0, v4

    sget-object v1, Lcom/isaigu/gymapp/wearable/face/FaceArt;->ZM_O:[F

    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceArt;->ZM_I:[F

    const v3, 0x3f19999a    # 0.6f

    invoke-static {v1, v2, v3}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->lerp([F[FF)[F

    move-result-object v1

    invoke-static {v1, p0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->at([FI)[F

    move-result-object v1

    aput-object v1, v0, v5

    :goto_2a
    return-object v0

    .line 192
    :pswitch_2b
    new-array v0, v2, [[F

    new-array v1, v2, [F

    fill-array-data v1, :array_b8

    aput-object v1, v0, v4

    new-array v1, v2, [F

    fill-array-data v1, :array_c0

    aput-object v1, v0, v5

    goto :goto_2a

    .line 194
    :pswitch_3c
    new-array v0, v2, [[F

    new-array v1, v2, [F

    fill-array-data v1, :array_c8

    aput-object v1, v0, v4

    new-array v1, v2, [F

    fill-array-data v1, :array_d0

    aput-object v1, v0, v5

    goto :goto_2a

    .line 197
    :pswitch_4d
    new-array v0, v2, [[F

    new-array v1, v2, [F

    fill-array-data v1, :array_d8

    invoke-static {v1, p0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->at([FI)[F

    move-result-object v1

    aput-object v1, v0, v4

    new-array v1, v2, [F

    fill-array-data v1, :array_e0

    invoke-static {v1, p0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->at([FI)[F

    move-result-object v1

    aput-object v1, v0, v5

    goto :goto_2a

    .line 201
    :pswitch_66
    new-array v0, v2, [[F

    sget-object v1, Lcom/isaigu/gymapp/wearable/face/FaceArt;->NL_O:[F

    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceArt;->NL_I:[F

    const/high16 v3, 0x3e800000    # 0.25f

    invoke-static {v1, v2, v3}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->lerp([F[FF)[F

    move-result-object v1

    invoke-static {v1, p0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->at([FI)[F

    move-result-object v1

    aput-object v1, v0, v4

    sget-object v1, Lcom/isaigu/gymapp/wearable/face/FaceArt;->NL_O:[F

    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceArt;->NL_I:[F

    const v3, 0x3f59999a    # 0.85f

    invoke-static {v1, v2, v3}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->lerp([F[FF)[F

    move-result-object v1

    invoke-static {v1, p0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->at([FI)[F

    move-result-object v1

    aput-object v1, v0, v5

    goto :goto_2a

    .line 204
    :pswitch_8a
    new-array v0, v2, [[F

    new-array v1, v2, [F

    fill-array-data v1, :array_e8

    invoke-static {v1, p0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->at([FI)[F

    move-result-object v1

    aput-object v1, v0, v4

    new-array v1, v2, [F

    fill-array-data v1, :array_f0

    invoke-static {v1, p0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->at([FI)[F

    move-result-object v1

    aput-object v1, v0, v5

    goto :goto_2a

    .line 189
    nop

    :pswitch_data_a4
    .packed-switch 0x2
        :pswitch_66
        :pswitch_66
        :pswitch_8a
        :pswitch_8a
        :pswitch_4d
        :pswitch_4d
        :pswitch_2b
        :pswitch_3c
    .end packed-switch

    .line 192
    :array_b8
    .array-data 4
        0x44094000    # 549.0f
        0x43ab0000    # 342.0f
    .end array-data

    :array_c0
    .array-data 4
        0x4422c000    # 651.0f
        0x43ab0000    # 342.0f
    .end array-data

    .line 194
    :array_c8
    .array-data 4
        0x440a0000    # 552.0f
        0x44874000    # 1082.0f
    .end array-data

    :array_d0
    .array-data 4
        0x44220000    # 648.0f
        0x44874000    # 1082.0f
    .end array-data

    .line 197
    :array_d8
    .array-data 4
        0x44510000    # 836.0f
        0x44410000    # 772.0f
    .end array-data

    :array_e0
    .array-data 4
        0x444b4000    # 813.0f
        0x445a0000    # 872.0f
    .end array-data

    .line 204
    :array_e8
    .array-data 4
        0x444b8000    # 814.0f
        0x445f8000    # 894.0f
    .end array-data

    :array_f0
    .array-data 4
        0x44378000    # 734.0f
        0x44640000    # 912.0f
    .end array-data
.end method

.method static roundRect(FFFFFF)[F
    .registers 17

    .prologue
    .line 653
    const v0, 0x3f0d6388    # 0.5523f

    mul-float/2addr v0, p4

    .line 654
    const/16 v1, 0x2c

    new-array v3, v1, [F

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput v2, v3, v1

    const/4 v1, 0x1

    neg-float v2, p2

    add-float/2addr v2, p4

    aput v2, v3, v1

    const/4 v1, 0x2

    neg-float v2, p3

    aput v2, v3, v1

    const/4 v1, 0x3

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v3, v1

    const/4 v1, 0x4

    sub-float v2, p2, p4

    aput v2, v3, v1

    const/4 v1, 0x5

    neg-float v2, p3

    aput v2, v3, v1

    const/4 v1, 0x6

    const/high16 v2, 0x40000000    # 2.0f

    aput v2, v3, v1

    const/4 v1, 0x7

    sub-float v2, p2, p4

    add-float/2addr v2, v0

    aput v2, v3, v1

    const/16 v1, 0x8

    neg-float v2, p3

    aput v2, v3, v1

    const/16 v1, 0x9

    aput p2, v3, v1

    const/16 v1, 0xa

    neg-float v2, p3

    add-float/2addr v2, p4

    sub-float/2addr v2, v0

    aput v2, v3, v1

    const/16 v1, 0xb

    aput p2, v3, v1

    const/16 v1, 0xc

    neg-float v2, p3

    add-float/2addr v2, p4

    aput v2, v3, v1

    const/16 v1, 0xd

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v3, v1

    const/16 v1, 0xe

    aput p2, v3, v1

    const/16 v1, 0xf

    sub-float v2, p3, p4

    aput v2, v3, v1

    const/16 v1, 0x10

    const/high16 v2, 0x40000000    # 2.0f

    aput v2, v3, v1

    const/16 v1, 0x11

    aput p2, v3, v1

    const/16 v1, 0x12

    sub-float v2, p3, p4

    add-float/2addr v2, v0

    aput v2, v3, v1

    const/16 v1, 0x13

    sub-float v2, p2, p4

    add-float/2addr v2, v0

    aput v2, v3, v1

    const/16 v1, 0x14

    aput p3, v3, v1

    const/16 v1, 0x15

    sub-float v2, p2, p4

    aput v2, v3, v1

    const/16 v1, 0x16

    aput p3, v3, v1

    const/16 v1, 0x17

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v3, v1

    const/16 v1, 0x18

    neg-float v2, p2

    add-float/2addr v2, p4

    aput v2, v3, v1

    const/16 v1, 0x19

    aput p3, v3, v1

    const/16 v1, 0x1a

    const/high16 v2, 0x40000000    # 2.0f

    aput v2, v3, v1

    const/16 v1, 0x1b

    neg-float v2, p2

    add-float/2addr v2, p4

    sub-float/2addr v2, v0

    aput v2, v3, v1

    const/16 v1, 0x1c

    aput p3, v3, v1

    const/16 v1, 0x1d

    neg-float v2, p2

    aput v2, v3, v1

    const/16 v1, 0x1e

    sub-float v2, p3, p4

    add-float/2addr v2, v0

    aput v2, v3, v1

    const/16 v1, 0x1f

    neg-float v2, p2

    aput v2, v3, v1

    const/16 v1, 0x20

    sub-float v2, p3, p4

    aput v2, v3, v1

    const/16 v1, 0x21

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v3, v1

    const/16 v1, 0x22

    neg-float v2, p2

    aput v2, v3, v1

    const/16 v1, 0x23

    neg-float v2, p3

    add-float/2addr v2, p4

    aput v2, v3, v1

    const/16 v1, 0x24

    const/high16 v2, 0x40000000    # 2.0f

    aput v2, v3, v1

    const/16 v1, 0x25

    neg-float v2, p2

    aput v2, v3, v1

    const/16 v1, 0x26

    neg-float v2, p3

    add-float/2addr v2, p4

    sub-float/2addr v2, v0

    aput v2, v3, v1

    const/16 v1, 0x27

    neg-float v2, p2

    add-float/2addr v2, p4

    sub-float v0, v2, v0

    aput v0, v3, v1

    const/16 v0, 0x28

    neg-float v1, p3

    aput v1, v3, v0

    const/16 v0, 0x29

    neg-float v1, p2

    add-float/2addr v1, p4

    aput v1, v3, v0

    const/16 v0, 0x2a

    neg-float v1, p3

    aput v1, v3, v0

    const/16 v0, 0x2b

    const/high16 v1, 0x40400000    # 3.0f

    aput v1, v3, v0

    .line 658
    const/high16 v0, 0x42b40000    # 90.0f

    sub-float v0, p5, v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 659
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 660
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v5, v0

    .line 661
    const/4 v0, 0x0

    .line 662
    :goto_10b
    array-length v1, v3

    if-ge v0, v1, :cond_158

    .line 663
    aget v1, v3, v0

    .line 664
    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-eqz v2, :cond_11b

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, v1, v2

    if-nez v2, :cond_148

    :cond_11b
    const/4 v1, 0x1

    .line 665
    :goto_11c
    const/4 v2, 0x0

    :goto_11d
    if-ge v2, v1, :cond_152

    .line 666
    add-int/lit8 v6, v0, 0x1

    mul-int/lit8 v7, v2, 0x2

    add-int/2addr v6, v7

    aget v6, v3, v6

    .line 667
    add-int/lit8 v7, v0, 0x2

    mul-int/lit8 v8, v2, 0x2

    add-int/2addr v7, v8

    aget v7, v3, v7

    .line 668
    add-int/lit8 v8, v0, 0x1

    mul-int/lit8 v9, v2, 0x2

    add-int/2addr v8, v9

    mul-float v9, v6, v4

    add-float/2addr v9, p0

    mul-float v10, v7, v5

    sub-float/2addr v9, v10

    aput v9, v3, v8

    .line 669
    add-int/lit8 v8, v0, 0x2

    mul-int/lit8 v9, v2, 0x2

    add-int/2addr v8, v9

    mul-float/2addr v6, v5

    add-float/2addr v6, p1

    mul-float/2addr v7, v4

    add-float/2addr v6, v7

    aput v6, v3, v8

    .line 665
    add-int/lit8 v2, v2, 0x1

    goto :goto_11d

    .line 664
    :cond_148
    const/high16 v2, 0x40000000    # 2.0f

    cmpl-float v1, v1, v2

    if-nez v1, :cond_150

    const/4 v1, 0x3

    goto :goto_11c

    :cond_150
    const/4 v1, 0x0

    goto :goto_11c

    .line 671
    :cond_152
    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    .line 672
    goto :goto_10b

    .line 673
    :cond_158
    return-object v3
.end method

.method static sideOf(I)I
    .registers 2

    .prologue
    .line 173
    const/16 v0, 0x8

    if-eq p0, v0, :cond_8

    const/16 v0, 0x9

    if-ne p0, v0, :cond_a

    .line 174
    :cond_8
    const/4 v0, -0x1

    .line 176
    :goto_9
    return v0

    :cond_a
    rem-int/lit8 v0, p0, 0x2

    if-nez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_9

    :cond_10
    const/4 v0, 0x0

    goto :goto_9
.end method

.method private static spindle(Ljava/util/List;Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;I[F[FFF)V
    .registers 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;",
            ">;",
            "Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;",
            "I[F[FFF)V"
        }
    .end annotation

    .prologue
    .line 394
    move-object/from16 v0, p1

    iget-boolean v4, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->sensory:Z

    if-eqz v4, :cond_37e

    const/4 v4, 0x0

    .line 395
    :goto_7
    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->level:[F

    aget v6, v5, p2

    .line 396
    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->dim:[Z

    aget-boolean v8, v5, p2

    .line 397
    move-object/from16 v0, p3

    move/from16 v1, p2

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->at([FI)[F

    move-result-object v9

    .line 398
    mul-float v5, p6, v4

    move-object/from16 v0, p4

    move-object/from16 v1, p3

    invoke-static {v0, v1, v5}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->lerp([F[FF)[F

    move-result-object v5

    move/from16 v0, p2

    invoke-static {v5, v0}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->at([FI)[F

    move-result-object v10

    .line 399
    const/4 v5, 0x0

    aget v5, v10, v5

    const/4 v7, 0x0

    aget v7, v9, v7

    sub-float v11, v5, v7

    .line 400
    const/4 v5, 0x1

    aget v5, v10, v5

    const/4 v7, 0x1

    aget v7, v9, v7

    sub-float v12, v5, v7

    .line 401
    mul-float v5, v11, v11

    mul-float v7, v12, v12

    add-float/2addr v5, v7

    float-to-double v14, v5

    invoke-static {v14, v15}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v14

    double-to-float v5, v14

    .line 402
    neg-float v7, v12

    div-float v13, v7, v5

    .line 403
    div-float v14, v11, v5

    .line 404
    const/high16 v5, 0x3f800000    # 1.0f

    const v7, 0x3e99999a    # 0.3f

    mul-float/2addr v7, v4

    add-float/2addr v5, v7

    mul-float v15, p5, v5

    .line 405
    const v5, 0x3ee66666    # 0.45f

    invoke-static {v9, v10, v5}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->lerp([F[FF)[F

    move-result-object v16

    .line 406
    const/16 v5, 0x20

    new-array v0, v5, [F

    move-object/from16 v17, v0

    const/4 v5, 0x0

    const/4 v7, 0x0

    aput v7, v17, v5

    const/4 v5, 0x1

    const/4 v7, 0x0

    aget v7, v9, v7

    mul-float v18, v13, v15

    const v19, 0x3f333333    # 0.7f

    mul-float v18, v18, v19

    add-float v7, v7, v18

    aput v7, v17, v5

    const/4 v5, 0x2

    const/4 v7, 0x1

    aget v7, v9, v7

    mul-float v18, v14, v15

    const v19, 0x3f333333    # 0.7f

    mul-float v18, v18, v19

    add-float v7, v7, v18

    aput v7, v17, v5

    const/4 v5, 0x3

    const/high16 v7, 0x40000000    # 2.0f

    aput v7, v17, v5

    const/4 v5, 0x4

    const/4 v7, 0x0

    aget v7, v16, v7

    mul-float v18, v13, v15

    const v19, 0x3f99999a    # 1.2f

    mul-float v18, v18, v19

    add-float v7, v7, v18

    const v18, 0x3e4ccccd    # 0.2f

    mul-float v18, v18, v11

    sub-float v7, v7, v18

    aput v7, v17, v5

    const/4 v5, 0x5

    const/4 v7, 0x1

    aget v7, v16, v7

    mul-float v18, v14, v15

    const v19, 0x3f99999a    # 1.2f

    mul-float v18, v18, v19

    add-float v7, v7, v18

    const v18, 0x3e4ccccd    # 0.2f

    mul-float v18, v18, v12

    sub-float v7, v7, v18

    aput v7, v17, v5

    const/4 v5, 0x6

    const/4 v7, 0x0

    aget v7, v16, v7

    mul-float v18, v13, v15

    add-float v7, v7, v18

    const/high16 v18, 0x3e800000    # 0.25f

    mul-float v18, v18, v11

    add-float v7, v7, v18

    aput v7, v17, v5

    const/4 v5, 0x7

    const/4 v7, 0x1

    aget v7, v16, v7

    mul-float v18, v14, v15

    add-float v7, v7, v18

    const/high16 v18, 0x3e800000    # 0.25f

    mul-float v18, v18, v12

    add-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0x8

    const/4 v7, 0x0

    aget v7, v10, v7

    mul-float v18, v13, v15

    const v19, 0x3ecccccd    # 0.4f

    mul-float v18, v18, v19

    add-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0x9

    const/4 v7, 0x1

    aget v7, v10, v7

    mul-float v18, v14, v15

    const v19, 0x3ecccccd    # 0.4f

    mul-float v18, v18, v19

    add-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0xa

    const/high16 v7, 0x40000000    # 2.0f

    aput v7, v17, v5

    const/16 v5, 0xb

    const/4 v7, 0x0

    aget v7, v10, v7

    const v18, 0x3d4ccccd    # 0.05f

    mul-float v18, v18, v11

    add-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0xc

    const/4 v7, 0x1

    aget v7, v10, v7

    const v18, 0x3d4ccccd    # 0.05f

    mul-float v18, v18, v12

    add-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0xd

    const/4 v7, 0x0

    aget v7, v10, v7

    const v18, 0x3d4ccccd    # 0.05f

    mul-float v18, v18, v11

    add-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0xe

    const/4 v7, 0x1

    aget v7, v10, v7

    const v18, 0x3d4ccccd    # 0.05f

    mul-float v18, v18, v12

    add-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0xf

    const/4 v7, 0x0

    aget v7, v10, v7

    mul-float v18, v13, v15

    const v19, 0x3ecccccd    # 0.4f

    mul-float v18, v18, v19

    sub-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0x10

    const/4 v7, 0x1

    aget v7, v10, v7

    mul-float v18, v14, v15

    const v19, 0x3ecccccd    # 0.4f

    mul-float v18, v18, v19

    sub-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0x11

    const/high16 v7, 0x40000000    # 2.0f

    aput v7, v17, v5

    const/16 v5, 0x12

    const/4 v7, 0x0

    aget v7, v16, v7

    mul-float v18, v13, v15

    sub-float v7, v7, v18

    const/high16 v18, 0x3e800000    # 0.25f

    mul-float v18, v18, v11

    add-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0x13

    const/4 v7, 0x1

    aget v7, v16, v7

    mul-float v18, v14, v15

    sub-float v7, v7, v18

    const/high16 v18, 0x3e800000    # 0.25f

    mul-float v18, v18, v12

    add-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0x14

    const/4 v7, 0x0

    aget v7, v16, v7

    mul-float v18, v13, v15

    const v19, 0x3f99999a    # 1.2f

    mul-float v18, v18, v19

    sub-float v7, v7, v18

    const v18, 0x3e4ccccd    # 0.2f

    mul-float v18, v18, v11

    sub-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0x15

    const/4 v7, 0x1

    aget v7, v16, v7

    mul-float v18, v14, v15

    const v19, 0x3f99999a    # 1.2f

    mul-float v18, v18, v19

    sub-float v7, v7, v18

    const v18, 0x3e4ccccd    # 0.2f

    mul-float v18, v18, v12

    sub-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0x16

    const/4 v7, 0x0

    aget v7, v9, v7

    mul-float v18, v13, v15

    const v19, 0x3f333333    # 0.7f

    mul-float v18, v18, v19

    sub-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0x17

    const/4 v7, 0x1

    aget v7, v9, v7

    mul-float v18, v14, v15

    const v19, 0x3f333333    # 0.7f

    mul-float v18, v18, v19

    sub-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0x18

    const/high16 v7, 0x40000000    # 2.0f

    aput v7, v17, v5

    const/16 v5, 0x19

    const/4 v7, 0x0

    aget v7, v9, v7

    const v18, 0x3d8f5c29    # 0.07f

    mul-float v18, v18, v11

    sub-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0x1a

    const/4 v7, 0x1

    aget v7, v9, v7

    const v18, 0x3d8f5c29    # 0.07f

    mul-float v18, v18, v12

    sub-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0x1b

    const/4 v7, 0x0

    aget v7, v9, v7

    const v18, 0x3d8f5c29    # 0.07f

    mul-float v18, v18, v11

    sub-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0x1c

    const/4 v7, 0x1

    aget v7, v9, v7

    const v18, 0x3d8f5c29    # 0.07f

    mul-float v18, v18, v12

    sub-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0x1d

    const/4 v7, 0x0

    aget v7, v9, v7

    mul-float v18, v13, v15

    const v19, 0x3f333333    # 0.7f

    mul-float v18, v18, v19

    add-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0x1e

    const/4 v7, 0x1

    aget v7, v9, v7

    mul-float v18, v14, v15

    const v19, 0x3f333333    # 0.7f

    mul-float v18, v18, v19

    add-float v7, v7, v18

    aput v7, v17, v5

    const/16 v5, 0x1f

    const/high16 v7, 0x40400000    # 3.0f

    aput v7, v17, v5

    .line 414
    if-eqz v8, :cond_386

    const v5, 0x3eb33333    # 0.35f

    move v7, v5

    .line 415
    :goto_232
    const v5, 0x3ca3d70a    # 0.02f

    cmpl-float v5, v6, v5

    if-lez v5, :cond_25f

    if-nez v8, :cond_25f

    .line 416
    new-instance v18, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v5, 0x8

    const/16 v19, 0x1

    move-object/from16 v0, v18

    move-object/from16 v1, v17

    move/from16 v2, v19

    invoke-direct {v0, v5, v1, v2}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 417
    move-object/from16 v0, p1

    iget-boolean v5, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->sensory:Z

    if-eqz v5, :cond_38b

    const v5, 0x3ee66666    # 0.45f

    mul-float/2addr v5, v6

    :goto_254
    move-object/from16 v0, v18

    iput v5, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 418
    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 420
    :cond_25f
    new-instance v5, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v18, 0x6

    const/16 v19, 0x1

    move/from16 v0, v18

    move-object/from16 v1, v17

    move/from16 v2, v19

    invoke-direct {v5, v0, v1, v2}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 421
    const v17, 0x3eb851ec    # 0.36f

    const/high16 v18, 0x3f000000    # 0.5f

    mul-float v18, v18, v4

    add-float v17, v17, v18

    mul-float v17, v17, v7

    move/from16 v0, v17

    iput v0, v5, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 422
    move-object/from16 v0, p0

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 423
    const/4 v5, -0x2

    :goto_283
    const/16 v17, 0x2

    move/from16 v0, v17

    if-gt v5, v0, :cond_38e

    .line 424
    int-to-float v0, v5

    move/from16 v17, v0

    mul-float v17, v17, v15

    const v18, 0x3ec28f5c    # 0.38f

    mul-float v17, v17, v18

    .line 425
    const/16 v18, 0xa

    move/from16 v0, v18

    new-array v0, v0, [F

    move-object/from16 v18, v0

    const/16 v19, 0x0

    const/16 v20, 0x0

    aput v20, v18, v19

    const/16 v19, 0x1

    const/16 v20, 0x0

    aget v20, v9, v20

    mul-float v21, v13, v17

    const v22, 0x3f19999a    # 0.6f

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aput v20, v18, v19

    const/16 v19, 0x2

    const/16 v20, 0x1

    aget v20, v9, v20

    mul-float v21, v14, v17

    const v22, 0x3f19999a    # 0.6f

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aput v20, v18, v19

    const/16 v19, 0x3

    const/high16 v20, 0x40000000    # 2.0f

    aput v20, v18, v19

    const/16 v19, 0x4

    const/16 v20, 0x0

    aget v20, v16, v20

    mul-float v21, v13, v17

    const v22, 0x3f866666    # 1.05f

    mul-float v21, v21, v22

    add-float v20, v20, v21

    const v21, 0x3df5c28f    # 0.12f

    mul-float v21, v21, v11

    sub-float v20, v20, v21

    aput v20, v18, v19

    const/16 v19, 0x5

    const/16 v20, 0x1

    aget v20, v16, v20

    mul-float v21, v14, v17

    const v22, 0x3f866666    # 1.05f

    mul-float v21, v21, v22

    add-float v20, v20, v21

    const v21, 0x3df5c28f    # 0.12f

    mul-float v21, v21, v12

    sub-float v20, v20, v21

    aput v20, v18, v19

    const/16 v19, 0x6

    const/16 v20, 0x0

    aget v20, v16, v20

    mul-float v21, v13, v17

    add-float v20, v20, v21

    const v21, 0x3e4ccccd    # 0.2f

    mul-float v21, v21, v11

    add-float v20, v20, v21

    aput v20, v18, v19

    const/16 v19, 0x7

    const/16 v20, 0x1

    aget v20, v16, v20

    mul-float v21, v14, v17

    add-float v20, v20, v21

    const v21, 0x3e4ccccd    # 0.2f

    mul-float v21, v21, v12

    add-float v20, v20, v21

    aput v20, v18, v19

    const/16 v19, 0x8

    const/16 v20, 0x0

    aget v20, v10, v20

    mul-float v21, v13, v17

    const v22, 0x3eb33333    # 0.35f

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aput v20, v18, v19

    const/16 v19, 0x9

    const/16 v20, 0x1

    aget v20, v10, v20

    mul-float v17, v17, v14

    const v21, 0x3eb33333    # 0.35f

    mul-float v17, v17, v21

    add-float v17, v17, v20

    aput v17, v18, v19

    .line 429
    new-instance v17, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v19, 0x7

    const/16 v20, 0x0

    move-object/from16 v0, v17

    move/from16 v1, v19

    move-object/from16 v2, v18

    move/from16 v3, v20

    invoke-direct {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 430
    const v18, 0x3ee66666    # 0.45f

    const v19, 0x3f0ccccd    # 0.55f

    mul-float v19, v19, v4

    add-float v18, v18, v19

    mul-float v18, v18, v7

    move/from16 v0, v18

    move-object/from16 v1, v17

    iput v0, v1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 431
    const v18, 0x3f4ccccd    # 0.8f

    const/high16 v19, 0x3f000000    # 0.5f

    mul-float v19, v19, v4

    add-float v18, v18, v19

    move/from16 v0, v18

    move-object/from16 v1, v17

    iput v0, v1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->width:F

    .line 432
    move-object/from16 v0, p0

    move-object/from16 v1, v17

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 423
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_283

    .line 394
    :cond_37e
    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->level:[F

    aget v4, v4, p2

    goto/16 :goto_7

    .line 414
    :cond_386
    const/high16 v5, 0x3f800000    # 1.0f

    move v7, v5

    goto/16 :goto_232

    :cond_38b
    move v5, v6

    .line 417
    goto/16 :goto_254

    .line 434
    :cond_38e
    const v4, 0x3d4ccccd    # 0.05f

    cmpl-float v4, v6, v4

    if-lez v4, :cond_42b

    if-nez v8, :cond_42b

    .line 436
    move-object/from16 v0, p1

    iget-boolean v4, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->sensory:Z

    if-eqz v4, :cond_41d

    const/high16 v4, 0x3e800000    # 0.25f

    .line 437
    :goto_39f
    const/4 v5, 0x0

    :goto_3a0
    const/4 v7, 0x4

    if-ge v5, v7, :cond_42b

    .line 438
    move-object/from16 v0, p1

    iget v7, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->t:F

    mul-float/2addr v7, v4

    int-to-float v8, v5

    const/high16 v11, 0x3e800000    # 0.25f

    mul-float/2addr v8, v11

    add-float/2addr v7, v8

    move/from16 v0, p2

    int-to-float v8, v0

    const v11, 0x3d8f5c29    # 0.07f

    mul-float/2addr v8, v11

    add-float/2addr v7, v8

    invoke-static {v7}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->frac(F)F

    move-result v7

    .line 439
    invoke-static {v10, v9, v7}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->lerp([F[FF)[F

    move-result-object v8

    .line 440
    rem-int/lit8 v11, v5, 0x2

    mul-int/lit8 v11, v11, 0x2

    add-int/lit8 v11, v11, -0x1

    int-to-float v11, v11

    mul-float/2addr v11, v15

    const v12, 0x3eb33333    # 0.35f

    mul-float/2addr v11, v12

    float-to-double v0, v7

    move-wide/from16 v16, v0

    const-wide v18, 0x400921fb54442d18L    # Math.PI

    mul-double v16, v16, v18

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sin(D)D

    move-result-wide v16

    move-wide/from16 v0, v16

    double-to-float v12, v0

    mul-float/2addr v11, v12

    .line 441
    new-instance v12, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;

    const/16 v16, 0xe

    const/16 v17, 0x0

    aget v17, v8, v17

    mul-float v18, v13, v11

    add-float v17, v17, v18

    const/16 v18, 0x1

    aget v8, v8, v18

    mul-float/2addr v11, v14

    add-float/2addr v8, v11

    const/high16 v11, 0x40800000    # 4.0f

    const/high16 v18, 0x40200000    # 2.5f

    mul-float v18, v18, v6

    add-float v11, v11, v18

    move/from16 v0, v17

    invoke-static {v0, v8, v11}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->circle(FFF)[F

    move-result-object v8

    const/4 v11, 0x1

    move/from16 v0, v16

    invoke-direct {v12, v0, v8, v11}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;-><init>(I[FZ)V

    .line 442
    float-to-double v0, v7

    move-wide/from16 v16, v0

    const-wide v18, 0x400921fb54442d18L    # Math.PI

    mul-double v16, v16, v18

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sin(D)D

    move-result-wide v16

    move-wide/from16 v0, v16

    double-to-float v7, v0

    mul-float/2addr v7, v6

    iput v7, v12, Lcom/isaigu/gymapp/wearable/face/FaceArt$Prim;->alpha:F

    .line 443
    move-object/from16 v0, p0

    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 437
    add-int/lit8 v5, v5, 0x1

    goto :goto_3a0

    .line 436
    :cond_41d
    const v4, 0x3eb33333    # 0.35f

    move-object/from16 v0, p1

    iget v5, v0, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->hz:I

    int-to-float v5, v5

    const/high16 v7, 0x42f00000    # 120.0f

    div-float/2addr v5, v7

    add-float/2addr v4, v5

    goto/16 :goto_39f

    .line 446
    :cond_42b
    return-void
.end method
