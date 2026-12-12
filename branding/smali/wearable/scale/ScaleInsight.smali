.class public final Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;
.super Ljava/lang/Object;
.source "ScaleInsight.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;,
        Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$ByPrio;
    }
.end annotation


# static fields
.field static final AGES:[D

.field static final AGE_SPAN:D = 15.0

.field static final ALMI_F_P25:[D

.field static final ALMI_F_P50:[D

.field static final ALMI_F_P75:[D

.field static final ALMI_M_P25:[D

.field static final ALMI_M_P50:[D

.field static final ALMI_M_P75:[D

.field static final AMBER:I = -0xa61f5

.field static final BASE_GAP_MS:J = 0x1499700L

.field static final BASE_MAX:I = 0x8

.field static final BASE_MIN:I = 0x2

.field static final BLUE:I = -0xc74208

.field static final BOTH:[I

.field static final CH_BG:[Ljava/lang/String;

.field static final CH_EN:[Ljava/lang/String;

.field static final CH_N:[Ljava/lang/String;

.field static final CH_SEG:[[D

.field static final CYAN:I = -0xf9492c

.field static final DRY_AMBER:D = 5.0

.field static final ECW_EDGES:[D

.field static final EXCESS_LEAN:D = 0.25

.field static final FAT_RATE:D = 0.018

.field static final FFMI_MID_F:D = 15.4

.field static final FFMI_MID_M:D = 18.9

.field static final FMI_F_P25:[D

.field static final FMI_F_P50:[D

.field static final FMI_F_P75:[D

.field static final FMI_M_P25:[D

.field static final FMI_M_P50:[D

.field static final FMI_M_P75:[D

.field static final GREEN:I = -0xdd3aa2

.field static final HEART_YEARS_PER_SD:D = 4.0

.field static final IQR_SD:D = 1.349

.field public static final K_BODY:I = 0x2

.field public static final K_EMS:I = 0x1

.field public static final K_HABIT:I = 0x3

.field public static final K_TODAY:I = 0x0

.field static final LESS:[I

.field static final MIN_AGE:D = 18.0

.field static final MORE:[I

.field static final MUSCLE_RATE:D = 0.01

.field static final ORANGE:I = -0x68cea

.field static final OTHER_TIME_K:D = 1.5

.field static final RED:I = -0x10bbbc

.field static final RHR_AGES:[D

.field static final RHR_F_P25:[D

.field static final RHR_F_P50:[D

.field static final RHR_F_P75:[D

.field static final RHR_M_P25:[D

.field static final RHR_M_P50:[D

.field static final RHR_M_P75:[D

.field static final SAME_HOURS:D = 3.0

.field static final SEG_BG:[Ljava/lang/String;

.field static final SEG_EN:[Ljava/lang/String;

.field static final SEG_N:[Ljava/lang/String;

.field static final SWELL_AMBER:D = 1.2

.field static final SWELL_RED:D = 2.5

.field static final TEAL:I = -0xef467f

.field public static final TODAY_MS:J = 0x2932e00L

.field public static final TONE_ALERT:I = 0x3

.field public static final TONE_GOOD:I = 0x0

.field public static final TONE_INFO:I = 0x1

.field public static final TONE_WARN:I = 0x2

.field static final TRUNK_WEAK:D = 85.0

.field public static final T_ATHLETIC:I = 0x0

.field public static final T_BALANCED:I = 0x1

.field public static final T_FAT:I = 0x3

.field public static final T_FAT_LOW_MUSCLE:I = 0x4

.field public static final T_LEAN_LOW_MUSCLE:I = 0x5

.field public static final T_STRONG_FAT:I = 0x2

.field public static final T_VERY_LEAN:I = 0x6

.field static final WATER:[I

.field public static final WATER_BG:[Ljava/lang/String;

.field public static final WATER_EN:[Ljava/lang/String;

.field static final WEEK_MS:J = 0x240c8400L

.field static final WEIGHT_DROP:D = 2.0

.field static final W_FAT:D = 0.4

.field static final W_HEART:D = 0.2

.field static final W_MUSCLE:D = 0.4


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    const/4 v5, 0x5

    const/4 v4, 0x6

    const/4 v3, 0x3

    .line 330
    const/16 v0, 0xa

    new-array v0, v0, [[D

    new-array v1, v3, [D

    fill-array-data v1, :array_22a

    aput-object v1, v0, v6

    new-array v1, v3, [D

    fill-array-data v1, :array_23a

    aput-object v1, v0, v7

    const/4 v1, 0x2

    new-array v2, v3, [D

    fill-array-data v2, :array_24a

    aput-object v2, v0, v1

    new-array v1, v3, [D

    fill-array-data v1, :array_25a

    aput-object v1, v0, v3

    const/4 v1, 0x4

    new-array v2, v3, [D

    fill-array-data v2, :array_26a

    aput-object v2, v0, v1

    new-array v1, v3, [D

    fill-array-data v1, :array_27a

    aput-object v1, v0, v5

    new-array v1, v3, [D

    fill-array-data v1, :array_28a

    aput-object v1, v0, v4

    const/4 v1, 0x7

    new-array v2, v3, [D

    fill-array-data v2, :array_29a

    aput-object v2, v0, v1

    const/16 v1, 0x8

    new-array v2, v3, [D

    fill-array-data v2, :array_2aa

    aput-object v2, v0, v1

    const/16 v1, 0x9

    new-array v2, v3, [D

    fill-array-data v2, :array_2ba

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->CH_SEG:[[D

    .line 665
    new-array v0, v3, [D

    fill-array-data v0, :array_2ca

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_AGES:[D

    .line 666
    new-array v0, v3, [D

    fill-array-data v0, :array_2da

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_M_P25:[D

    new-array v0, v3, [D

    fill-array-data v0, :array_2ea

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_M_P50:[D

    new-array v0, v3, [D

    fill-array-data v0, :array_2fa

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_M_P75:[D

    .line 667
    new-array v0, v3, [D

    fill-array-data v0, :array_30a

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_F_P25:[D

    new-array v0, v3, [D

    fill-array-data v0, :array_31a

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_F_P50:[D

    new-array v0, v3, [D

    fill-array-data v0, :array_32a

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_F_P75:[D

    .line 702
    new-array v0, v4, [D

    fill-array-data v0, :array_33a

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    .line 703
    new-array v0, v4, [D

    fill-array-data v0, :array_356

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ALMI_M_P25:[D

    new-array v0, v4, [D

    fill-array-data v0, :array_372

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ALMI_M_P50:[D

    .line 704
    new-array v0, v4, [D

    fill-array-data v0, :array_38e

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ALMI_M_P75:[D

    .line 705
    new-array v0, v4, [D

    fill-array-data v0, :array_3aa

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ALMI_F_P25:[D

    new-array v0, v4, [D

    fill-array-data v0, :array_3c6

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ALMI_F_P50:[D

    .line 706
    new-array v0, v4, [D

    fill-array-data v0, :array_3e2

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ALMI_F_P75:[D

    .line 707
    new-array v0, v4, [D

    fill-array-data v0, :array_3fe

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->FMI_M_P25:[D

    new-array v0, v4, [D

    fill-array-data v0, :array_41a

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->FMI_M_P50:[D

    .line 708
    new-array v0, v4, [D

    fill-array-data v0, :array_436

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->FMI_M_P75:[D

    .line 709
    new-array v0, v4, [D

    fill-array-data v0, :array_452

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->FMI_F_P25:[D

    new-array v0, v4, [D

    fill-array-data v0, :array_46e

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->FMI_F_P50:[D

    .line 710
    new-array v0, v4, [D

    fill-array-data v0, :array_48a

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->FMI_F_P75:[D

    .line 757
    new-array v0, v5, [I

    fill-array-data v0, :array_4a6

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->BOTH:[I

    .line 759
    new-array v0, v5, [I

    fill-array-data v0, :array_4b4

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    .line 761
    new-array v0, v5, [I

    fill-array-data v0, :array_4c2

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->LESS:[I

    .line 847
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u043e\u0442\u043b\u0438\u0447\u043d\u043e"

    aput-object v1, v0, v6

    const-string v1, "\u0434\u043e\u0431\u0440\u0435"

    aput-object v1, v0, v7

    const/4 v1, 0x2

    const-string v2, "\u0432 \u0431\u0430\u043b\u0430\u043d\u0441"

    aput-object v2, v0, v1

    const-string v1, "\u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0435"

    aput-object v1, v0, v3

    const/4 v1, 0x4

    const-string v2, "\u043f\u043e\u0434\u0443\u0432\u0430\u043d\u0435"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->WATER_BG:[Ljava/lang/String;

    .line 848
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "excellent"

    aput-object v1, v0, v6

    const-string v1, "good"

    aput-object v1, v0, v7

    const/4 v1, 0x2

    const-string v2, "balanced"

    aput-object v2, v0, v1

    const-string v1, "retention"

    aput-object v1, v0, v3

    const/4 v1, 0x4

    const-string v2, "swelling"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->WATER_EN:[Ljava/lang/String;

    .line 851
    new-array v0, v4, [D

    fill-array-data v0, :array_4d0

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ECW_EDGES:[D

    .line 853
    new-array v0, v5, [I

    fill-array-data v0, :array_4ec

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->WATER:[I

    .line 909
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0442\u043e\u0440\u0441\u0430"

    aput-object v1, v0, v6

    const-string v1, "\u043b\u044f\u0432\u0430\u0442\u0430 \u0440\u044a\u043a\u0430"

    aput-object v1, v0, v7

    const/4 v1, 0x2

    const-string v2, "\u0434\u044f\u0441\u043d\u0430\u0442\u0430 \u0440\u044a\u043a\u0430"

    aput-object v2, v0, v1

    const-string v1, "\u043b\u0435\u0432\u0438\u044f \u043a\u0440\u0430\u043a"

    aput-object v1, v0, v3

    const/4 v1, 0x4

    const-string v2, "\u0434\u0435\u0441\u043d\u0438\u044f \u043a\u0440\u0430\u043a"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->SEG_BG:[Ljava/lang/String;

    .line 910
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "the trunk"

    aput-object v1, v0, v6

    const-string v1, "the left arm"

    aput-object v1, v0, v7

    const/4 v1, 0x2

    const-string v2, "the right arm"

    aput-object v2, v0, v1

    const-string v1, "the left leg"

    aput-object v1, v0, v3

    const/4 v1, 0x4

    const-string v2, "the right leg"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->SEG_EN:[Ljava/lang/String;

    .line 912
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0442\u043e\u0440\u0441"

    aput-object v1, v0, v6

    const-string v1, "\u043b\u044f\u0432\u0430 \u0440\u044a\u043a\u0430"

    aput-object v1, v0, v7

    const/4 v1, 0x2

    const-string v2, "\u0434\u044f\u0441\u043d\u0430 \u0440\u044a\u043a\u0430"

    aput-object v2, v0, v1

    const-string v1, "\u043b\u044f\u0432 \u043a\u0440\u0430\u043a"

    aput-object v1, v0, v3

    const/4 v1, 0x4

    const-string v2, "\u0434\u0435\u0441\u0435\u043d \u043a\u0440\u0430\u043a"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->SEG_N:[Ljava/lang/String;

    .line 913
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u0413\u044a\u0440\u0434\u0438"

    aput-object v1, v0, v6

    const-string v1, "\u041a\u043e\u0440\u0435\u043c"

    aput-object v1, v0, v7

    const/4 v1, 0x2

    const-string v2, "\u041f\u0440\u0435\u0434\u043d\u043e \u0431\u0435\u0434\u0440\u043e"

    aput-object v2, v0, v1

    const-string v1, "\u041f\u0440\u0430\u0441\u0446\u0438"

    aput-object v1, v0, v3

    const/4 v1, 0x4

    const-string v2, "\u0420\u044a\u0446\u0435"

    aput-object v2, v0, v1

    const-string v1, "\u0422\u0440\u0430\u043f\u0435\u0446"

    aput-object v1, v0, v5

    const-string v1, "\u0413\u0440\u044a\u0431"

    aput-object v1, v0, v4

    const/4 v1, 0x7

    const-string v2, "\u041a\u0440\u044a\u0441\u0442"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "\u0421\u0435\u0434\u0430\u043b\u0438\u0449\u0435"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "\u0417\u0430\u0434\u043d\u043e \u0431\u0435\u0434\u0440\u043e"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->CH_N:[Ljava/lang/String;

    .line 915
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u0433\u044a\u0440\u0434\u0438\u0442\u0435"

    aput-object v1, v0, v6

    const-string v1, "\u043a\u043e\u0440\u0435\u043c\u0430"

    aput-object v1, v0, v7

    const/4 v1, 0x2

    const-string v2, "\u043f\u0440\u0435\u0434\u043d\u043e\u0442\u043e \u0431\u0435\u0434\u0440\u043e"

    aput-object v2, v0, v1

    const-string v1, "\u043f\u0440\u0430\u0441\u0446\u0438\u0442\u0435"

    aput-object v1, v0, v3

    const/4 v1, 0x4

    const-string v2, "\u0440\u044a\u0446\u0435\u0442\u0435"

    aput-object v2, v0, v1

    const-string v1, "\u0442\u0440\u0430\u043f\u0435\u0446\u0430"

    aput-object v1, v0, v5

    const-string v1, "\u0433\u044a\u0440\u0431\u0430"

    aput-object v1, v0, v4

    const/4 v1, 0x7

    const-string v2, "\u043a\u0440\u044a\u0441\u0442\u0430"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "\u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435\u0442\u043e"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "\u0437\u0430\u0434\u043d\u043e\u0442\u043e \u0431\u0435\u0434\u0440\u043e"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->CH_BG:[Ljava/lang/String;

    .line 917
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "chest"

    aput-object v1, v0, v6

    const-string v1, "abs"

    aput-object v1, v0, v7

    const/4 v1, 0x2

    const-string v2, "front thigh"

    aput-object v2, v0, v1

    const-string v1, "calves"

    aput-object v1, v0, v3

    const/4 v1, 0x4

    const-string v2, "arms"

    aput-object v2, v0, v1

    const-string v1, "traps"

    aput-object v1, v0, v5

    const-string v1, "back"

    aput-object v1, v0, v4

    const/4 v1, 0x7

    const-string v2, "lower back"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "glutes"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "back thigh"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->CH_EN:[Ljava/lang/String;

    return-void

    .line 330
    nop

    :array_22a
    .array-data 8
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
    .end array-data

    :array_23a
    .array-data 8
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
    .end array-data

    :array_24a
    .array-data 8
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
    .end array-data

    :array_25a
    .array-data 8
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
    .end array-data

    :array_26a
    .array-data 8
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
    .end array-data

    :array_27a
    .array-data 8
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
    .end array-data

    :array_28a
    .array-data 8
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
    .end array-data

    :array_29a
    .array-data 8
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
    .end array-data

    :array_2aa
    .array-data 8
        0x3fe0000000000000L    # 0.5
        0x0
        0x3fe0000000000000L    # 0.5
    .end array-data

    :array_2ba
    .array-data 8
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
    .end array-data

    .line 665
    :array_2ca
    .array-data 8
        0x403e000000000000L    # 30.0
        0x4049000000000000L    # 50.0
        0x4051800000000000L    # 70.0
    .end array-data

    .line 666
    :array_2da
    .array-data 8
        0x404e800000000000L    # 61.0
        0x404e800000000000L    # 61.0
        0x404e000000000000L    # 60.0
    .end array-data

    :array_2ea
    .array-data 8
        0x4051400000000000L    # 69.0
        0x4051000000000000L    # 68.0
        0x4050c00000000000L    # 67.0
    .end array-data

    :array_2fa
    .array-data 8
        0x4053000000000000L    # 76.0
        0x4053400000000000L    # 77.0
        0x4052c00000000000L    # 75.0
    .end array-data

    .line 667
    :array_30a
    .array-data 8
        0x4050800000000000L    # 66.0
        0x4050000000000000L    # 64.0
        0x4050000000000000L    # 64.0
    .end array-data

    :array_31a
    .array-data 8
        0x4052800000000000L    # 74.0
        0x4051c00000000000L    # 71.0
        0x4051800000000000L    # 70.0
    .end array-data

    :array_32a
    .array-data 8
        0x4054800000000000L    # 82.0
        0x4053c00000000000L    # 79.0
        0x4053800000000000L    # 78.0
    .end array-data

    .line 702
    :array_33a
    .array-data 8
        0x4039000000000000L    # 25.0
        0x4041800000000000L    # 35.0
        0x4046800000000000L    # 45.0
        0x404b800000000000L    # 55.0
        0x4050400000000000L    # 65.0
        0x4052c00000000000L    # 75.0
    .end array-data

    .line 703
    :array_356
    .array-data 8
        0x4021333333333333L    # 8.6
        0x4021333333333333L    # 8.6
        0x402099999999999aL    # 8.3
        0x4020333333333333L    # 8.1
        0x4020000000000000L    # 8.0
        0x401e666666666666L    # 7.6
    .end array-data

    :array_372
    .array-data 8
        0x402299999999999aL    # 9.3
        0x4022333333333333L    # 9.1
        0x4021666666666666L    # 8.7
        0x4021333333333333L    # 8.6
        0x4021000000000000L    # 8.5
        0x4020000000000000L    # 8.0
    .end array-data

    .line 704
    :array_38e
    .array-data 8
        0x4024666666666666L    # 10.2
        0x4023333333333333L    # 9.6
        0x4022666666666666L    # 9.2
        0x4022666666666666L    # 9.2
        0x4022000000000000L    # 9.0
        0x402099999999999aL    # 8.3
    .end array-data

    .line 705
    :array_3aa
    .array-data 8
        0x401999999999999aL    # 6.4
        0x401999999999999aL    # 6.4
        0x4018666666666666L    # 6.1
        0x4018666666666666L    # 6.1
        0x4018666666666666L    # 6.1
        0x401799999999999aL    # 5.9
    .end array-data

    :array_3c6
    .array-data 8
        0x401b99999999999aL    # 6.9
        0x401b333333333333L    # 6.8
        0x401acccccccccccdL    # 6.7
        0x401a666666666666L    # 6.6
        0x401a000000000000L    # 6.5
        0x4019333333333333L    # 6.3
    .end array-data

    .line 706
    :array_3e2
    .array-data 8
        0x401d99999999999aL    # 7.4
        0x401d99999999999aL    # 7.4
        0x401ccccccccccccdL    # 7.2
        0x401c666666666666L    # 7.1
        0x401c666666666666L    # 7.1
        0x401acccccccccccdL    # 6.7
    .end array-data

    .line 707
    :array_3fe
    .array-data 8
        0x400999999999999aL    # 3.2
        0x4010000000000000L    # 4.0
        0x4014cccccccccccdL    # 5.2
        0x401799999999999aL    # 5.9
        0x4018cccccccccccdL    # 6.2
        0x4017333333333333L    # 5.8
    .end array-data

    :array_41a
    .array-data 8
        0x4014000000000000L    # 5.0
        0x401b333333333333L    # 6.8
        0x4020000000000000L    # 8.0
        0x4021666666666666L    # 8.7
        0x4021000000000000L    # 8.5
        0x401f99999999999aL    # 7.9
    .end array-data

    .line 708
    :array_436
    .array-data 8
        0x401c666666666666L    # 7.1
        0x4024333333333333L    # 10.1
        0x4025000000000000L    # 10.5
        0x402499999999999aL    # 10.3
        0x4024666666666666L    # 10.2
        0x4023333333333333L    # 9.6
    .end array-data

    .line 709
    :array_452
    .array-data 8
        0x4014000000000000L    # 5.0
        0x401599999999999aL    # 5.4
        0x401c000000000000L    # 7.0
        0x401e666666666666L    # 7.6
        0x4020000000000000L    # 8.0
        0x4020000000000000L    # 8.0
    .end array-data

    :array_46e
    .array-data 8
        0x401a666666666666L    # 6.6
        0x4021cccccccccccdL    # 8.9
        0x4023666666666666L    # 9.7
        0x402699999999999aL    # 11.3
        0x4026666666666666L    # 11.2
        0x4025000000000000L    # 10.5
    .end array-data

    .line 710
    :array_48a
    .array-data 8
        0x4020666666666666L    # 8.2
        0x4027cccccccccccdL    # 11.9
        0x402999999999999aL    # 12.8
        0x402ccccccccccccdL    # 14.4
        0x402c99999999999aL    # 14.3
        0x402999999999999aL    # 12.8
    .end array-data

    .line 757
    :array_4a6
    .array-data 4
        -0x10bbbc
        -0xa61f5
        -0xdd3aa2
        -0xa61f5
        -0x10bbbc
    .end array-data

    .line 759
    :array_4b4
    .array-data 4
        -0x10bbbc
        -0xa61f5
        -0xdd3aa2
        -0xef467f
        -0xf9492c
    .end array-data

    .line 761
    :array_4c2
    .array-data 4
        -0xc74208
        -0xef467f
        -0xdd3aa2
        -0xa61f5
        -0x10bbbc
    .end array-data

    .line 851
    :array_4d0
    .array-data 8
        0x4040800000000000L    # 33.0
        0x4041800000000000L    # 35.0
        0x4042000000000000L    # 36.0
        0x4043800000000000L    # 39.0
        0x4044000000000000L    # 40.0
        0x4045800000000000L    # 43.0
    .end array-data

    .line 853
    :array_4ec
    .array-data 4
        -0xef467f
        -0xdd3aa2
        -0xdd3aa2
        -0xa61f5
        -0x10bbbc
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adult(I)Z
    .registers 2

    .prologue
    .line 801
    if-lez p0, :cond_6

    const/16 v0, 0x12

    if-lt p0, v0, :cond_8

    :cond_6
    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public static advice(Lorg/json/JSONArray;IZII)Ljava/util/List;
    .registers 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "IZII)",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;",
            ">;"
        }
    .end annotation

    .prologue
    .line 929
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 930
    if-eqz p0, :cond_2b

    invoke-virtual/range {p0 .. p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    move-object v15, v4

    .line 931
    :goto_c
    if-eqz v15, :cond_16

    const-string v4, "fat"

    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2e

    .line 932
    :cond_16
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v7, 0x1

    const-string v8, "\u041d\u044f\u043c\u0430 \u0438\u0437\u043c\u0435\u0440\u0432\u0430\u043d\u0435"

    const-string v9, "\u0418\u0437\u043c\u0435\u0440\u0432\u0430\u043d\u0435\u0442\u043e \u0438\u0437\u0438\u0441\u043a\u0432\u0430 \u0431\u043e\u0441\u0438 \u043a\u0440\u0430\u043a\u0430 \u0438 \u0434\u0432\u0435\u0442\u0435 \u0440\u044a\u0446\u0435 \u043d\u0430 \u0434\u0440\u044a\u0436\u043a\u0430\u0442\u0430."

    const-string v10, "No measurement"

    const-string v11, "The measurement needs bare feet and both hands on the handle."

    invoke-direct/range {v4 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v4, v14

    .line 1114
    :goto_2a
    return-object v4

    .line 930
    :cond_2b
    const/4 v4, 0x0

    move-object v15, v4

    goto :goto_c

    .line 937
    :cond_2e
    const/4 v4, 0x5

    new-array v12, v4, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, ""

    aput-object v5, v12, v4

    const/4 v4, 0x1

    const-string v5, ""

    aput-object v5, v12, v4

    const/4 v4, 0x2

    const-string v5, ""

    aput-object v5, v12, v4

    const/4 v4, 0x3

    const-string v5, ""

    aput-object v5, v12, v4

    const/4 v4, 0x4

    const-string v5, ""

    aput-object v5, v12, v4

    .line 938
    const-string v4, "w"

    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v16

    .line 939
    const-string v4, "fat"

    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v18

    .line 940
    move/from16 v0, p2

    move/from16 v1, p4

    invoke-static {v15, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->body(Lorg/json/JSONObject;ZI)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;

    move-result-object v13

    .line 942
    invoke-static/range {p0 .. p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->readiness(Lorg/json/JSONArray;I)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;

    move-result-object v20

    .line 943
    invoke-virtual/range {v20 .. v20}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->known()Z

    move-result v4

    if-nez v4, :cond_25c

    .line 944
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;

    const/4 v5, 0x3

    const/4 v6, 0x3

    const/4 v7, 0x1

    const-string v8, "\u0418\u0437\u043c\u0435\u0440\u0432\u0430\u043d\u0435 \u043f\u0440\u0435\u0434\u0438 \u0432\u0441\u044f\u043a\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430"

    const-string v9, "\u041e\u0442 \u0441\u043b\u0435\u0434\u0432\u0430\u0449\u043e\u0442\u043e \u0438\u0437\u043c\u0435\u0440\u0432\u0430\u043d\u0435 \u0441\u0435 \u0438\u0437\u0447\u0438\u0441\u043b\u044f\u0432\u0430 \u0433\u043e\u0442\u043e\u0432\u043d\u043e\u0441\u0442\u0442\u0430 \u0437\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430."

    const-string v10, "Measure before every session"

    const-string v11, "Training readiness is calculated from the next measurement on."

    invoke-direct/range {v4 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 972
    :goto_7b
    move/from16 v0, p2

    invoke-static {v15, v0, v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->waterNorm(Lorg/json/JSONObject;Z[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v4

    .line 973
    invoke-virtual {v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->sector()I

    move-result v4

    const/4 v5, 0x3

    if-lt v4, v5, :cond_db

    .line 974
    invoke-static {v15}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->ecwPct(Lorg/json/JSONObject;)D

    move-result-wide v20

    .line 975
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x2

    const-string v8, "\u041f\u043e\u0432\u0435\u0447\u0435 \u0432\u043e\u0434\u0430 \u0438\u0437\u0432\u044a\u043d \u043a\u043b\u0435\u0442\u043a\u0438\u0442\u0435"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u0418\u0437\u0432\u044a\u043d\u043a\u043b\u0435\u0442\u044a\u0447\u043d\u0430\u0442\u0430 \u0432\u043e\u0434\u0430 \u0435 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 976
    invoke-static/range {v20 .. v21}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->f1(D)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " % (\u043d\u043e\u0440\u043c\u0430 \u0434\u043e 39 %): \u043f\u043e\u0434\u0443\u0432\u0430\u043d\u0435 \u0441\u043b\u0435\u0434 \u0442\u0435\u0436\u043a\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430, \u0437\u0430\u0434\u0440\u044a\u0436\u043a\u0430 \u043d\u0430 \u0442\u0435\u0447\u043d\u043e\u0441\u0442\u0438 \u0438\u043b\u0438 \u043a\u043b\u0435\u0442\u043a\u0438, \u0437\u0430\u0433\u0443\u0431\u0438\u043b\u0438 \u0432\u043e\u0434\u0430. \u0412\u043e\u0434\u0430 \u043f\u0440\u0435\u0434\u0438 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430\u0442\u0430 \u0438 \u043f\u043e-\u043b\u0435\u043a \u0441\u0442\u0430\u0440\u0442."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "More water outside the cells"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v22, "Extracellular water is "

    move-object/from16 v0, v22

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 979
    invoke-static/range {v20 .. v21}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->f1(D)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v0, v20

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v20, " % (normal up to 39 %): swelling after a hard session, fluid retention or cells that lost water. Water before the session and an easier start."

    move-object/from16 v0, v20

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct/range {v4 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 975
    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 983
    :cond_db
    move-wide/from16 v0, v18

    move/from16 v2, p2

    move/from16 v3, p3

    invoke-static {v0, v1, v2, v3, v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->fatNorm(DZI[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v4

    .line 984
    invoke-virtual {v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->sector()I

    move-result v20

    .line 985
    const/4 v5, 0x3

    move/from16 v0, v20

    if-lt v0, v5, :cond_3e8

    .line 988
    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->edges:[D

    const/4 v5, 0x3

    aget-wide v4, v4, v5

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    div-double/2addr v4, v6

    .line 989
    const-wide/16 v6, 0x0

    const-string v8, "fatKg"

    mul-double v10, v16, v18

    const-wide/high16 v18, 0x4059000000000000L    # 100.0

    div-double v10, v10, v18

    invoke-virtual {v15, v8, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    mul-double v10, v4, v16

    sub-double/2addr v8, v10

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    sub-double v4, v10, v4

    div-double v4, v8, v4

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v18

    .line 990
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;

    const/4 v5, 0x1

    const/4 v6, 0x2

    const/4 v7, 0x4

    move/from16 v0, v20

    if-ne v0, v7, :cond_3dd

    const/4 v7, 0x3

    :goto_11b
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 991
    const/4 v8, 0x4

    move/from16 v0, v20

    if-ne v0, v8, :cond_3e0

    const-string v8, "\u0412\u0438\u0441\u043e\u043a\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    :goto_127
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ": \u2212"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static/range {v18 .. v19}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->f1(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u043a\u0433 \u0434\u043e \u043d\u043e\u0440\u043c\u0430\u0442\u0430"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "\u041f\u0440\u043e\u0433\u0440\u0430\u043c\u0430 \u201e\u041e\u0442\u0441\u043b\u0430\u0431\u0432\u0430\u043d\u0435\u201c 2 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e \u0438 \u0443\u043c\u0435\u0440\u0435\u043d \u043a\u0430\u043b\u043e\u0440\u0438\u0435\u043d \u0434\u0435\u0444\u0438\u0446\u0438\u0442 \u043f\u0440\u0438 \u0437\u0430\u043f\u0430\u0437\u0432\u0430\u043d\u0435 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430\u0442\u0430 \u043c\u0430\u0441\u0430."

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 993
    const/4 v10, 0x4

    move/from16 v0, v20

    if-ne v0, v10, :cond_3e4

    const-string v10, "High body fat"

    :goto_151
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ": \u2212"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-static/range {v18 .. v19}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->f1(D)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " kg to normal"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "The \"Fat loss\" program twice a week and a moderate calorie deficit while keeping muscle mass."

    invoke-direct/range {v4 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 990
    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1002
    :cond_175
    :goto_175
    iget-wide v4, v13, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->ffmi:D

    move/from16 v0, p2

    invoke-static {v4, v5, v0, v12}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->muscleNorm(DZ[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v4

    .line 1003
    invoke-virtual {v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->sector()I

    move-result v4

    .line 1004
    if-ltz v4, :cond_3ff

    const/4 v5, 0x1

    if-gt v4, v5, :cond_3ff

    .line 1005
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;

    const/4 v5, 0x1

    const/4 v6, 0x2

    const/4 v7, 0x2

    const-string v8, "\u041d\u0438\u0441\u043a\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043c\u0430\u0441\u0430"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u0421\u0438\u043b\u043e\u0432\u0430 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430 2 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e \u0438 \u043e\u043a\u043e\u043b\u043e "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-wide v10, 0x3ff999999999999aL    # 1.6

    mul-double v10, v10, v16

    .line 1006
    invoke-static {v10, v11}, Ljava/lang/Math;->round(D)J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u0433 \u0431\u0435\u043b\u0442\u044a\u043a \u0434\u043d\u0435\u0432\u043d\u043e (1,6 \u0433/\u043a\u0433)."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "Low muscle mass"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "A strength program twice a week and about "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-wide v12, 0x3ff999999999999aL    # 1.6

    mul-double v12, v12, v16

    .line 1008
    invoke-static {v12, v13}, Ljava/lang/Math;->round(D)J

    move-result-wide v12

    invoke-virtual {v11, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " g of protein a day (1.6 g/kg)."

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct/range {v4 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1005
    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1018
    :cond_1dd
    :goto_1dd
    const-string v4, "visc"

    const/4 v5, 0x0

    invoke-virtual {v15, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    .line 1019
    const/16 v4, 0xa

    if-lt v11, v4, :cond_229

    .line 1020
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;

    const/4 v5, 0x1

    const/4 v6, 0x2

    const/16 v7, 0xf

    if-lt v11, v7, :cond_466

    const/4 v7, 0x3

    :goto_1f1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0412\u0438\u0441\u0446\u0435\u0440\u0430\u043b\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1021
    const/16 v9, 0xf

    if-lt v11, v9, :cond_469

    const-string v9, "\u041f\u0440\u0435\u043f\u043e\u0440\u044a\u0447\u0432\u0430 \u0441\u0435 \u043a\u043e\u043d\u0441\u0443\u043b\u0442\u0430\u0446\u0438\u044f \u0441 \u043b\u0435\u043a\u0430\u0440 \u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430 \u0437\u0430 \u043e\u0442\u0441\u043b\u0430\u0431\u0432\u0430\u043d\u0435."

    .line 1022
    :goto_20a
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Visceral fat: "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 1023
    const/16 v12, 0xf

    if-lt v11, v12, :cond_46d

    const-string v11, "A doctor\'s advice and a fat-loss program are recommended."

    .line 1024
    :goto_223
    invoke-direct/range {v4 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1020
    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1027
    :cond_229
    move/from16 v0, p2

    move/from16 v1, p3

    move/from16 v2, p4

    invoke-static {v15, v0, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ofNormal(Lorg/json/JSONObject;ZII)[[D

    move-result-object v8

    .line 1028
    const/4 v10, -0x1

    .line 1029
    const-wide v12, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .line 1030
    const/4 v7, 0x0

    :goto_23a
    const/4 v4, 0x5

    if-ge v7, v4, :cond_471

    .line 1031
    const/4 v4, 0x0

    aget-object v4, v8, v4

    aget-wide v4, v4, v7

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_843

    const/4 v4, 0x0

    aget-object v4, v8, v4

    aget-wide v4, v4, v7

    cmpg-double v4, v4, v12

    if-gez v4, :cond_843

    .line 1032
    const/4 v4, 0x0

    aget-object v4, v8, v4

    aget-wide v4, v4, v7

    move v6, v7

    .line 1030
    :goto_257
    add-int/lit8 v7, v7, 0x1

    move-wide v12, v4

    move v10, v6

    goto :goto_23a

    .line 948
    :cond_25c
    move-object/from16 v0, v20

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->factor:D

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    cmpg-double v4, v4, v6

    if-gez v4, :cond_3c8

    .line 949
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    move-object/from16 v0, v20

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->factor:D

    sub-double/2addr v4, v6

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v10, v4

    .line 950
    move-object/from16 v0, v20

    iget-boolean v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->water:Z

    if-nez v4, :cond_329

    move-object/from16 v0, v20

    iget v4, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->worst:I

    if-ltz v4, :cond_329

    const/4 v4, 0x1

    move v11, v4

    .line 951
    :goto_283
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, v20

    iget-wide v8, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->factor:D

    const-wide v22, 0x3fe6666666666666L    # 0.7

    cmpg-double v7, v8, v22

    if-gtz v7, :cond_32d

    const/4 v7, 0x3

    :goto_295
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0418\u043d\u0442\u0435\u043d\u0437\u0438\u0442\u0435\u0442 \u0434\u043d\u0435\u0441: \u2212"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " %"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 952
    if-eqz v11, :cond_330

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v21, "\u041d\u0435\u043f\u044a\u043b\u043d\u043e \u0432\u044a\u0437\u0441\u0442\u0430\u043d\u043e\u0432\u044f\u0432\u0430\u043d\u0435 \u0432 "

    move-object/from16 v0, v21

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-object v21, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->SEG_BG:[Ljava/lang/String;

    move-object/from16 v0, v20

    iget v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->worst:I

    move/from16 v22, v0

    aget-object v21, v21, v22

    move-object/from16 v0, v21

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v21, ". \u0410\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u043d\u0438\u044f\u0442 \u0440\u0435\u0436\u0438\u043c \u0432\u0435\u0447\u0435 \u0435 \u043d\u0430\u043c\u0430\u043b\u0438\u043b \u0438\u043d\u0442\u0435\u043d\u0437\u0438\u0442\u0435\u0442\u0430."

    move-object/from16 v0, v21

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 957
    :goto_2d9
    new-instance v21, Ljava/lang/StringBuilder;

    invoke-direct/range {v21 .. v21}, Ljava/lang/StringBuilder;-><init>()V

    const-string v22, "Intensity today: \u2212"

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v21, " %"

    move-object/from16 v0, v21

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 959
    if-eqz v11, :cond_37c

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v21, "Incomplete recovery in "

    move-object/from16 v0, v21

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    sget-object v21, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->SEG_EN:[Ljava/lang/String;

    move-object/from16 v0, v20

    iget v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->worst:I

    move/from16 v20, v0

    aget-object v20, v21, v20

    move-object/from16 v0, v20

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v20, ". Auto mode has already lowered the intensity."

    move-object/from16 v0, v20

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 964
    :goto_321
    invoke-direct/range {v4 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 951
    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_7b

    .line 950
    :cond_329
    const/4 v4, 0x0

    move v11, v4

    goto/16 :goto_283

    .line 951
    :cond_32d
    const/4 v7, 0x2

    goto/16 :goto_295

    .line 954
    :cond_330
    move-object/from16 v0, v20

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->weight:D

    move-wide/from16 v22, v0

    invoke-static/range {v22 .. v23}, Ljava/lang/Double;->isNaN(D)Z

    move-result v9

    if-nez v9, :cond_378

    move-object/from16 v0, v20

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->weight:D

    move-wide/from16 v22, v0

    const-wide/high16 v24, -0x4000000000000000L    # -2.0

    cmpg-double v9, v22, v24

    if-gtz v9, :cond_378

    .line 955
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v21, "\u0422\u0435\u0433\u043b\u043e\u0442\u043e \u0435 \u0441 "

    move-object/from16 v0, v21

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object/from16 v0, v20

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->weight:D

    move-wide/from16 v22, v0

    move-wide/from16 v0, v22

    neg-double v0, v0

    move-wide/from16 v22, v0

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->f1(D)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v21, " % \u043f\u043e\u0434 \u043e\u0431\u0438\u0447\u0430\u0439\u043d\u043e\u0442\u043e \u0437\u0430 \u0441\u0435\u0434\u043c\u0438\u0446\u0430\u0442\u0430 \u2014 \u0437\u0430\u0433\u0443\u0431\u0435\u043d\u0430 \u0432\u043e\u0434\u0430. \u041f\u0440\u0435\u043f\u043e\u0440\u044a\u0447\u0432\u0430\u0442 \u0441\u0435 0,5 \u043b \u0432\u043e\u0434\u0430 \u043f\u0440\u0435\u0434\u0438 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430\u0442\u0430."

    move-object/from16 v0, v21

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto/16 :goto_2d9

    .line 957
    :cond_378
    const-string v9, "\u041f\u043e\u043d\u0438\u0436\u0435\u043d\u0430 \u0445\u0438\u0434\u0440\u0430\u0442\u0430\u0446\u0438\u044f. \u041f\u0440\u0435\u043f\u043e\u0440\u044a\u0447\u0432\u0430 \u0441\u0435 \u0432\u043e\u0434\u0430 \u043f\u0440\u0435\u0434\u0438 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430\u0442\u0430."

    goto/16 :goto_2d9

    .line 961
    :cond_37c
    move-object/from16 v0, v20

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->weight:D

    move-wide/from16 v22, v0

    invoke-static/range {v22 .. v23}, Ljava/lang/Double;->isNaN(D)Z

    move-result v11

    if-nez v11, :cond_3c4

    move-object/from16 v0, v20

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->weight:D

    move-wide/from16 v22, v0

    const-wide/high16 v24, -0x4000000000000000L    # -2.0

    cmpg-double v11, v22, v24

    if-gtz v11, :cond_3c4

    .line 962
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v21, "Weight "

    move-object/from16 v0, v21

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    move-object/from16 v0, v20

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->weight:D

    move-wide/from16 v20, v0

    move-wide/from16 v0, v20

    neg-double v0, v0

    move-wide/from16 v20, v0

    invoke-static/range {v20 .. v21}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->f1(D)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v0, v20

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v20, " % under the week\'s usual \u2014 water lost. 0.5 l of water before the session is advised."

    move-object/from16 v0, v20

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    goto/16 :goto_321

    .line 964
    :cond_3c4
    const-string v11, "Low hydration. Water before the session is advised."

    goto/16 :goto_321

    .line 966
    :cond_3c8
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v8, "\u0413\u043e\u0442\u043e\u0432\u043d\u043e\u0441\u0442 \u0437\u0430 \u043f\u044a\u043b\u043d\u0430 \u0438\u043d\u0442\u0435\u043d\u0437\u0438\u0432\u043d\u043e\u0441\u0442"

    const-string v9, "\u0422\u044f\u043b\u043e\u0442\u043e \u0435 \u0432\u044a\u0437\u0441\u0442\u0430\u043d\u043e\u0432\u0435\u043d\u043e \u0441\u043b\u0435\u0434 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0430\u0442\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430."

    const-string v10, "Ready for full intensity"

    const-string v11, "The body has recovered from the last session."

    invoke-direct/range {v4 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_7b

    .line 990
    :cond_3dd
    const/4 v7, 0x2

    goto/16 :goto_11b

    .line 991
    :cond_3e0
    const-string v8, "\u041f\u043e\u0432\u0438\u0448\u0435\u043d\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    goto/16 :goto_127

    .line 993
    :cond_3e4
    const-string v10, "Elevated body fat"

    goto/16 :goto_151

    .line 996
    :cond_3e8
    if-nez v20, :cond_175

    .line 997
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;

    const/4 v5, 0x1

    const/4 v6, 0x2

    const/4 v7, 0x2

    const-string v8, "\u041c\u043d\u043e\u0433\u043e \u043d\u0438\u0441\u043a\u0438 \u043c\u0430\u0437\u043d\u0438\u043d\u0438"

    const-string v9, "\u0411\u0435\u0437 \u043a\u0430\u043b\u043e\u0440\u0438\u0435\u043d \u0434\u0435\u0444\u0438\u0446\u0438\u0442; \u043f\u043e\u0432\u0435\u0447\u0435 \u0432\u0440\u0435\u043c\u0435 \u0437\u0430 \u0432\u044a\u0437\u0441\u0442\u0430\u043d\u043e\u0432\u044f\u0432\u0430\u043d\u0435 \u043c\u0435\u0436\u0434\u0443 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0438\u0442\u0435."

    const-string v10, "Very low body fat"

    const-string v11, "No calorie deficit; more recovery time between sessions."

    invoke-direct/range {v4 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_175

    .line 1010
    :cond_3ff
    const/4 v5, 0x3

    if-lt v4, v5, :cond_1dd

    const/4 v4, 0x2

    move/from16 v0, v20

    if-gt v0, v4, :cond_1dd

    .line 1011
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;

    const/4 v5, 0x4

    const/4 v6, 0x2

    const/4 v7, 0x0

    const-string v8, "\u0410\u0442\u043b\u0435\u0442\u0438\u0447\u043d\u043e \u0442\u0435\u043b\u043e\u0441\u043b\u043e\u0436\u0435\u043d\u0438\u0435"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 1012
    const-string v9, "bmi"

    const-wide/16 v12, 0x0

    invoke-virtual {v15, v9, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    const-wide/high16 v16, 0x4039000000000000L    # 25.0

    cmpl-double v9, v12, v16

    if-ltz v9, :cond_460

    const-string v9, "\u041f\u043e\u0432\u0438\u0448\u0435\u043d\u0438\u044f\u0442 \u0418\u0422\u041c \u0441\u0435 \u0434\u044a\u043b\u0436\u0438 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043c\u0430\u0441\u0430. "

    :goto_423
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\u041f\u0440\u0435\u043f\u043e\u0440\u044a\u0447\u0432\u0430 \u0441\u0435 \u043f\u043e\u0434\u0434\u044a\u0440\u0436\u0430\u0449\u0430 \u0441\u0438\u043b\u043e\u0432\u0430 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "Athletic build"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 1014
    const-string v11, "bmi"

    const-wide/16 v16, 0x0

    move-wide/from16 v0, v16

    invoke-virtual {v15, v11, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v16

    const-wide/high16 v18, 0x4039000000000000L    # 25.0

    cmpl-double v11, v16, v18

    if-ltz v11, :cond_463

    const-string v11, "The raised BMI is due to muscle mass. "

    :goto_44a
    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "A maintenance strength program is advised."

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct/range {v4 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1011
    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1dd

    .line 1012
    :cond_460
    const-string v9, ""

    goto :goto_423

    .line 1014
    :cond_463
    const-string v11, ""

    goto :goto_44a

    .line 1020
    :cond_466
    const/4 v7, 0x2

    goto/16 :goto_1f1

    .line 1022
    :cond_469
    const-string v9, "\u041f\u0440\u0435\u043f\u043e\u0440\u044a\u0447\u0432\u0430\u0442 \u0441\u0435 \u0430\u0435\u0440\u043e\u0431\u043d\u043e \u043d\u0430\u0442\u043e\u0432\u0430\u0440\u0432\u0430\u043d\u0435 \u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430 \u0437\u0430 \u043e\u0442\u0441\u043b\u0430\u0431\u0432\u0430\u043d\u0435."

    goto/16 :goto_20a

    .line 1024
    :cond_46d
    const-string v11, "Aerobic exercise and a fat-loss program are recommended."

    goto/16 :goto_223

    .line 1036
    :cond_471
    if-ltz v10, :cond_4f5

    const-wide v4, 0x4056800000000000L    # 90.0

    cmpg-double v4, v12, v4

    if-gez v4, :cond_4f5

    .line 1037
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0424\u043e\u043a\u0443\u0441\u043d\u0430 \u0437\u043e\u043d\u0430: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget-object v9, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->SEG_N:[Ljava/lang/String;

    aget-object v9, v9, v10

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u041c\u0443\u0441\u043a\u0443\u043b\u0430\u0442\u0443\u0440\u0430\u0442\u0430 \u0435 "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 1038
    invoke-static {v12, v13}, Ljava/lang/Math;->round(D)J

    move-result-wide v16

    move-wide/from16 v0, v16

    invoke-virtual {v9, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " % \u043e\u0442 \u043d\u043e\u0440\u043c\u0430\u0442\u0430. \u041f\u0440\u0435\u043f\u043e\u0440\u044a\u0447\u0432\u0430 \u0441\u0435 \u043a\u0430\u0442\u043e \u0444\u043e\u043a\u0443\u0441\u043d\u0430 \u0437\u043e\u043d\u0430."

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v16, "Focus zone: "

    move-object/from16 v0, v16

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    sget-object v16, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->SEG_EN:[Ljava/lang/String;

    aget-object v10, v16, v10

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v16, "The muscle is "

    move-object/from16 v0, v16

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 1039
    invoke-static {v12, v13}, Ljava/lang/Math;->round(D)J

    move-result-wide v12

    invoke-virtual {v11, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " % of the norm. Recommended as a focus zone."

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct/range {v4 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1037
    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1042
    :cond_4f5
    const-string v4, "segMus"

    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 1043
    const/4 v4, 0x1

    const/4 v5, 0x2

    invoke-static {v6, v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->asymmetry(Lorg/json/JSONArray;II)D

    move-result-wide v4

    .line 1044
    const/4 v7, 0x3

    const/4 v8, 0x4

    invoke-static {v6, v7, v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->asymmetry(Lorg/json/JSONArray;II)D

    move-result-wide v6

    .line 1045
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    cmpl-double v8, v8, v10

    if-ltz v8, :cond_5d9

    move-wide v10, v4

    .line 1046
    :goto_514
    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    move-result v8

    if-nez v8, :cond_5c3

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    const-wide/high16 v12, 0x4018000000000000L    # 6.0

    cmpl-double v8, v8, v12

    if-ltz v8, :cond_5c3

    .line 1047
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    cmpl-double v4, v4, v6

    if-ltz v4, :cond_5dc

    const/4 v4, 0x1

    move v13, v4

    .line 1048
    :goto_532
    const-wide/16 v4, 0x0

    cmpl-double v4, v10, v4

    if-lez v4, :cond_5e0

    const/4 v4, 0x1

    move v12, v4

    .line 1049
    :goto_53a
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x1

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0410\u0441\u0438\u043c\u0435\u0442\u0440\u0438\u044f \u043b\u044f\u0432\u043e/\u0434\u044f\u0441\u043d\u043e: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->round(D)J

    move-result-wide v16

    move-wide/from16 v0, v16

    invoke-virtual {v8, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " %"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    .line 1050
    if-eqz v13, :cond_5e7

    if-eqz v12, :cond_5e4

    const-string v9, "\u0414\u044f\u0441\u043d\u0430\u0442\u0430 \u0440\u044a\u043a\u0430 \u0435 \u043f\u043e-\u0441\u043b\u0430\u0431\u0430."

    .line 1051
    :goto_56d
    move-object/from16 v0, v16

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v16, " \u041f\u0440\u0435\u043f\u043e\u0440\u044a\u0447\u0432\u0430\u0442 \u0441\u0435 \u0435\u0434\u043d\u043e\u0441\u0442\u0440\u0430\u043d\u043d\u0438 \u0443\u043f\u0440\u0430\u0436\u043d\u0435\u043d\u0438\u044f."

    move-object/from16 v0, v16

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    const-string v17, "Left/right asymmetry: "

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    .line 1053
    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Math;->round(D)J

    move-result-wide v10

    move-object/from16 v0, v16

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " %"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    .line 1054
    if-eqz v13, :cond_5f3

    if-eqz v12, :cond_5f0

    const-string v11, "The right arm"

    :goto_5ad
    move-object/from16 v0, v16

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " is weaker. Single-side exercises are advised."

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct/range {v4 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1049
    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1058
    :cond_5c3
    invoke-static {v15}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->channelFat(Lorg/json/JSONObject;)[D

    move-result-object v11

    .line 1059
    if-eqz v11, :cond_6b9

    .line 1060
    const-wide/16 v6, 0x0

    .line 1061
    array-length v5, v11

    const/4 v4, 0x0

    :goto_5cd
    if-ge v4, v5, :cond_5fb

    aget-wide v8, v11, v4

    .line 1062
    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->reachFactor(D)D

    move-result-wide v8

    add-double/2addr v6, v8

    .line 1061
    add-int/lit8 v4, v4, 0x1

    goto :goto_5cd

    :cond_5d9
    move-wide v10, v6

    .line 1045
    goto/16 :goto_514

    .line 1047
    :cond_5dc
    const/4 v4, 0x0

    move v13, v4

    goto/16 :goto_532

    .line 1048
    :cond_5e0
    const/4 v4, 0x0

    move v12, v4

    goto/16 :goto_53a

    .line 1050
    :cond_5e4
    const-string v9, "\u041b\u044f\u0432\u0430\u0442\u0430 \u0440\u044a\u043a\u0430 \u0435 \u043f\u043e-\u0441\u043b\u0430\u0431\u0430."

    goto :goto_56d

    .line 1051
    :cond_5e7
    if-eqz v12, :cond_5ec

    const-string v9, "\u0414\u0435\u0441\u043d\u0438\u044f\u0442 \u043a\u0440\u0430\u043a \u0435 \u043f\u043e-\u0441\u043b\u0430\u0431."

    goto :goto_56d

    :cond_5ec
    const-string v9, "\u041b\u0435\u0432\u0438\u044f\u0442 \u043a\u0440\u0430\u043a \u0435 \u043f\u043e-\u0441\u043b\u0430\u0431."

    goto/16 :goto_56d

    .line 1054
    :cond_5f0
    const-string v11, "The left arm"

    goto :goto_5ad

    :cond_5f3
    if-eqz v12, :cond_5f8

    const-string v11, "The right leg"

    goto :goto_5ad

    :cond_5f8
    const-string v11, "The left leg"

    goto :goto_5ad

    .line 1064
    :cond_5fb
    array-length v4, v11

    int-to-double v4, v4

    div-double v12, v6, v4

    .line 1065
    const/4 v5, -0x1

    .line 1066
    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    .line 1067
    const/4 v4, 0x0

    move v10, v5

    :goto_604
    array-length v5, v11

    if-ge v4, v5, :cond_618

    .line 1068
    aget-wide v8, v11, v4

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->reachFactor(D)D

    move-result-wide v8

    div-double/2addr v8, v12

    .line 1069
    cmpg-double v5, v8, v6

    if-gez v5, :cond_840

    move-wide v6, v8

    move v5, v4

    .line 1067
    :goto_614
    add-int/lit8 v4, v4, 0x1

    move v10, v5

    goto :goto_604

    .line 1074
    :cond_618
    if-ltz v10, :cond_6b9

    const-wide v4, 0x3fee666666666666L    # 0.95

    cmpg-double v4, v6, v4

    if-gez v4, :cond_6b9

    .line 1075
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v4, v6

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v11, v4

    .line 1076
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x1

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u041a\u0430\u043d\u0430\u043b \u201e"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget-object v9, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->CH_N:[Ljava/lang/String;

    aget-object v9, v9, v10

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\u201c: +"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " % \u0441\u0438\u043b\u0430"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u041f\u0440\u043e\u0432\u043e\u0434\u0438\u043c\u043e\u0441\u0442\u0442\u0430 \u0442\u0430\u043c \u0435 \u0441 "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v12, " % \u043f\u043e\u0434 \u0441\u0440\u0435\u0434\u043d\u0430\u0442\u0430 \u0437\u0430\u0440\u0430\u0434\u0438 \u043f\u043e\u0434\u043a\u043e\u0436\u043d\u0438\u0442\u0435 \u043c\u0430\u0437\u043d\u0438\u043d\u0438."

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Channel \""

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    sget-object v13, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->CH_EN:[Ljava/lang/String;

    aget-object v10, v13, v10

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, "\": +"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " % strength"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Conductivity there is "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " % below average due to subcutaneous fat."

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct/range {v4 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1083
    :cond_6b9
    if-lez p1, :cond_78c

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 1084
    :goto_6c2
    if-eqz v4, :cond_76d

    const-string v5, "muscle"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_76d

    const-string v5, "fatKg"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_76d

    .line 1085
    const-string v5, "muscle"

    invoke-virtual {v15, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v6

    const-string v5, "muscle"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v8

    sub-double v12, v6, v8

    .line 1086
    const-string v5, "fatKg"

    invoke-virtual {v15, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v6

    const-string v5, "fatKg"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v4

    sub-double v16, v6, v4

    .line 1087
    const-wide v4, 0x3fc999999999999aL    # 0.2

    cmpl-double v4, v12, v4

    if-ltz v4, :cond_78f

    const-wide v4, -0x4036666666666666L    # -0.2

    cmpg-double v4, v16, v4

    if-gtz v4, :cond_78f

    .line 1088
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;

    const/4 v5, 0x4

    const/4 v6, 0x2

    const/4 v7, 0x0

    const-string v8, "\u041f\u043e\u0434\u043e\u0431\u0440\u0435\u043d \u0441\u044a\u0441\u0442\u0430\u0432 \u043d\u0430 \u0442\u044f\u043b\u043e\u0442\u043e"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "+"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 1089
    invoke-static {v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->f1(D)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u043a\u0433 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043c\u0430\u0441\u0430 \u0438 \u2212"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move-wide/from16 v0, v16

    neg-double v10, v0

    invoke-static {v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->f1(D)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u043a\u0433 \u043c\u0430\u0437\u043d\u0438\u043d\u0438 \u043e\u0442 \u043f\u044a\u0440\u0432\u043e\u0442\u043e \u0438\u0437\u043c\u0435\u0440\u0432\u0430\u043d\u0435."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "Improved body composition"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "+"

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 1090
    invoke-static {v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->f1(D)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " kg muscle mass and \u2212"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    move-wide/from16 v0, v16

    neg-double v12, v0

    invoke-static {v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->f1(D)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " kg fat since the first measurement."

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct/range {v4 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1088
    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1105
    :cond_76d
    :goto_76d
    invoke-static/range {p3 .. p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->adult(I)Z

    move-result v4

    if-nez v4, :cond_835

    .line 1107
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_777
    :goto_777
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_835

    .line 1108
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;

    iget v4, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;->kind:I

    const/4 v6, 0x2

    if-ne v4, v6, :cond_777

    .line 1109
    invoke-interface {v5}, Ljava/util/Iterator;->remove()V

    goto :goto_777

    .line 1083
    :cond_78c
    const/4 v4, 0x0

    goto/16 :goto_6c2

    .line 1092
    :cond_78f
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpl-double v4, v16, v4

    if-ltz v4, :cond_7df

    .line 1093
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;

    const/4 v5, 0x1

    const/4 v6, 0x2

    const/4 v7, 0x2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u041c\u0430\u0437\u043d\u0438\u043d\u0438: +"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static/range {v16 .. v17}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->f1(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u043a\u0433"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "\u0423\u0432\u0435\u043b\u0438\u0447\u0435\u043d\u0438\u0435 \u043e\u0442 \u043f\u044a\u0440\u0432\u043e\u0442\u043e \u0438\u0437\u043c\u0435\u0440\u0432\u0430\u043d\u0435. \u041f\u0440\u0435\u043f\u043e\u0440\u044a\u0447\u0432\u0430 \u0441\u0435 \u043f\u0440\u0435\u0433\u043b\u0435\u0434 \u043d\u0430 \u0445\u0440\u0430\u043d\u0435\u043d\u0435\u0442\u043e \u0438 \u0447\u0435\u0441\u0442\u043e\u0442\u0430\u0442\u0430 \u043d\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0438\u0442\u0435."

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Fat: +"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 1096
    invoke-static/range {v16 .. v17}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->f1(D)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " kg"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "An increase since the first measurement. Review the diet and the training frequency."

    invoke-direct/range {v4 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1093
    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_76d

    .line 1098
    :cond_7df
    const-wide v4, -0x4016666666666666L    # -0.8

    cmpg-double v4, v12, v4

    if-gtz v4, :cond_76d

    .line 1099
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;

    const/4 v5, 0x1

    const/4 v6, 0x2

    const/4 v7, 0x2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u041c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043c\u0430\u0441\u0430: \u2212"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    neg-double v10, v12

    invoke-static {v10, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->f1(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u043a\u0433"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "\u041f\u0440\u0435\u043f\u043e\u0440\u044a\u0447\u0432\u0430\u0442 \u0441\u0435 \u043f\u043e\u0432\u0435\u0447\u0435 \u0431\u0435\u043b\u0442\u044a\u043a \u0438 \u0441\u0438\u043b\u043e\u0432\u0430 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430; \u043f\u0440\u0438 \u043e\u0442\u0441\u043b\u0430\u0431\u0432\u0430\u043d\u0435 \u2014 \u043f\u043e-\u0443\u043c\u0435\u0440\u0435\u043d \u0434\u0435\u0444\u0438\u0446\u0438\u0442."

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Muscle mass: \u2212"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    neg-double v12, v12

    .line 1101
    invoke-static {v12, v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->f1(D)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " kg"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "More protein and a strength program; when losing weight, a more moderate deficit."

    invoke-direct/range {v4 .. v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Advice;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1099
    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_76d

    .line 1113
    :cond_835
    new-instance v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$ByPrio;

    invoke-direct {v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$ByPrio;-><init>()V

    invoke-static {v14, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    move-object v4, v14

    .line 1114
    goto/16 :goto_2a

    :cond_840
    move v5, v10

    goto/16 :goto_614

    :cond_843
    move-wide v4, v12

    move v6, v10

    goto/16 :goto_257
.end method

.method public static ageNorm(DI[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;
    .registers 14

    .prologue
    .line 857
    int-to-double v2, p2

    .line 858
    const/4 v0, 0x6

    new-array v1, v0, [D

    const/4 v0, 0x0

    const-wide/high16 v4, 0x4039000000000000L    # 25.0

    sub-double v4, v2, v4

    aput-wide v4, v1, v0

    const/4 v0, 0x1

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    sub-double v4, v2, v4

    aput-wide v4, v1, v0

    const/4 v0, 0x2

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    sub-double v4, v2, v4

    aput-wide v4, v1, v0

    const/4 v0, 0x3

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    add-double/2addr v4, v2

    aput-wide v4, v1, v0

    const/4 v0, 0x4

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    add-double/2addr v4, v2

    aput-wide v4, v1, v0

    const/4 v0, 0x5

    const-wide/high16 v4, 0x4039000000000000L    # 25.0

    add-double/2addr v2, v4

    aput-wide v2, v1, v0

    .line 859
    const/4 v0, 0x5

    new-array v2, v0, [I

    fill-array-data v2, :array_3e

    const-string v6, ""

    const/4 v7, 0x0

    const-string v8, "Imboden 2017 (DXA, 3 327)"

    move-object v3, p3

    move-wide v4, p0

    invoke-static/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    return-object v0

    nop

    :array_3e
    .array-data 4
        -0xf9492c
        -0xef467f
        -0xdd3aa2
        -0xa61f5
        -0x10bbbc
    .end array-data
.end method

.method public static asymmetry(Lorg/json/JSONArray;II)D
    .registers 13

    .prologue
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 429
    if-eqz p0, :cond_10

    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v2

    if-nez v2, :cond_10

    invoke-virtual {p0, p2}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 433
    :cond_10
    :goto_10
    return-wide v0

    .line 432
    :cond_11
    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v2

    invoke-virtual {p0, p2}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v4

    .line 433
    add-double v6, v2, v4

    const-wide/16 v8, 0x0

    cmpl-double v6, v6, v8

    if-lez v6, :cond_10

    sub-double v0, v2, v4

    add-double/2addr v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    div-double/2addr v2, v4

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, v2

    goto :goto_10
.end method

.method static atAge([DI)D
    .registers 10

    .prologue
    .line 688
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    const/4 v1, 0x0

    aget-wide v0, v0, v1

    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    sget-object v3, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    aget-wide v2, v2, v3

    int-to-double v4, p1

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    .line 689
    const/4 v0, 0x1

    :goto_18
    sget-object v1, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    array-length v1, v1

    if-ge v0, v1, :cond_4a

    .line 690
    sget-object v1, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    aget-wide v4, v1, v0

    cmpg-double v1, v2, v4

    if-gtz v1, :cond_47

    .line 691
    sget-object v1, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    add-int/lit8 v4, v0, -0x1

    aget-wide v4, v1, v4

    sub-double/2addr v2, v4

    sget-object v1, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    aget-wide v4, v1, v0

    sget-object v1, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    add-int/lit8 v6, v0, -0x1

    aget-wide v6, v1, v6

    sub-double/2addr v4, v6

    div-double/2addr v2, v4

    .line 692
    add-int/lit8 v1, v0, -0x1

    aget-wide v4, p0, v1

    aget-wide v6, p0, v0

    add-int/lit8 v0, v0, -0x1

    aget-wide v0, p0, v0

    sub-double v0, v6, v0

    mul-double/2addr v0, v2

    add-double/2addr v0, v4

    .line 695
    :goto_46
    return-wide v0

    .line 689
    :cond_47
    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    .line 695
    :cond_4a
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-wide v0, p0, v0

    goto :goto_46
.end method

.method public static bmiNorm(D[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;
    .registers 13

    .prologue
    .line 870
    const/4 v0, 0x6

    new-array v1, v0, [D

    fill-array-data v1, :array_14

    .line 871
    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->BOTH:[I

    const-string v6, ""

    const/4 v7, 0x1

    const-string v8, "WHO"

    move-object v3, p2

    move-wide v4, p0

    invoke-static/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    return-object v0

    .line 870
    :array_14
    .array-data 8
        0x4028000000000000L    # 12.0
        0x4030000000000000L    # 16.0
        0x4032800000000000L    # 18.5
        0x4039000000000000L    # 25.0
        0x403e000000000000L    # 30.0
        0x4044000000000000L    # 40.0
    .end array-data
.end method

.method public static body(Lorg/json/JSONObject;ZI)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;
    .registers 19

    .prologue
    .line 480
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;

    invoke-direct {v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;-><init>()V

    .line 481
    if-eqz p0, :cond_17

    const-string v2, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_17

    const/16 v2, 0x64

    move/from16 v0, p2

    if-ge v0, v2, :cond_19

    :cond_17
    move-object v2, v10

    .line 532
    :goto_18
    return-object v2

    .line 484
    :cond_19
    move/from16 v0, p2

    int-to-double v2, v0

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    .line 485
    const-string v2, "w"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 486
    const-string v6, "fat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v6

    .line 487
    const-string v8, "fatKg"

    mul-double v12, v2, v6

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    div-double/2addr v12, v14

    move-object/from16 v0, p0

    invoke-virtual {v0, v8, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    .line 488
    const-string v11, "lean"

    sub-double v12, v2, v8

    move-object/from16 v0, p0

    invoke-virtual {v0, v11, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    .line 489
    div-double v14, v12, v4

    iput-wide v14, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->ffmi:D

    .line 490
    div-double/2addr v8, v4

    iput-wide v8, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->fmi:D

    .line 491
    const-string v8, "skel"

    const-wide/high16 v14, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v8, v14, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    .line 492
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v11

    if-eqz v11, :cond_12e

    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    :goto_65
    iput-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->smi:D

    .line 493
    if-eqz p1, :cond_167

    .line 494
    iget-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->ffmi:D

    const-wide/high16 v8, 0x4031000000000000L    # 17.0

    cmpg-double v2, v2, v8

    if-gez v2, :cond_135

    const/4 v2, 0x0

    :goto_72
    iput v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->muscleCls:I

    .line 495
    const-wide/high16 v2, 0x4018000000000000L    # 6.0

    cmpg-double v2, v6, v2

    if-gez v2, :cond_14e

    const/4 v2, 0x0

    :goto_7b
    iput v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->fatCls:I

    .line 500
    :goto_7d
    iget v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->fatCls:I

    if-nez v2, :cond_1ac

    .line 501
    const/4 v2, 0x6

    iput v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->type:I

    .line 507
    :goto_84
    const-string v2, "segMus"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 508
    const-string v3, "ash"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    .line 509
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-nez v3, :cond_1d5

    const-wide/16 v8, 0x0

    cmpl-double v3, v6, v8

    if-lez v3, :cond_1d5

    .line 511
    mul-double v2, v6, v12

    div-double/2addr v2, v4

    iput-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    .line 516
    :cond_a7
    :goto_a7
    const-string v2, "pa"

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    .line 517
    const-string v2, "rhr"

    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    iput-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->restHr:D

    .line 518
    const/16 v2, 0x12

    if-lt v9, v2, :cond_de

    .line 519
    iget-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    move/from16 v0, p1

    invoke-static {v2, v3, v0, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->muscleAge(DZI)D

    move-result-wide v2

    iput-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->ageFromMuscle:D

    .line 520
    iget-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->fmi:D

    move/from16 v0, p1

    invoke-static {v2, v3, v0, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->fatAge(DZI)D

    move-result-wide v2

    iput-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->ageFromFat:D

    .line 521
    iget-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->restHr:D

    move/from16 v0, p1

    invoke-static {v2, v3, v0, v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->heartAge(DZI)D

    move-result-wide v2

    iput-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->ageFromHeart:D

    .line 523
    :cond_de
    const-string v2, "pag"

    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    .line 524
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_1fb

    :goto_ee
    iput-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->physicalAge:D

    .line 525
    const-string v2, "segFat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 526
    if-eqz v2, :cond_12b

    .line 527
    const/4 v3, 0x3

    const-wide/16 v4, 0x0

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v4

    const/4 v3, 0x4

    const-wide/16 v6, 0x0

    invoke-virtual {v2, v3, v6, v7}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v6

    add-double/2addr v4, v6

    .line 528
    const/4 v3, 0x0

    const-wide/16 v6, 0x0

    invoke-virtual {v2, v3, v6, v7}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v6

    add-double/2addr v6, v4

    const/4 v3, 0x1

    const-wide/16 v8, 0x0

    invoke-virtual {v2, v3, v8, v9}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v8

    add-double/2addr v6, v8

    const/4 v3, 0x2

    const-wide/16 v8, 0x0

    .line 529
    invoke-virtual {v2, v3, v8, v9}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v2

    add-double/2addr v2, v6

    .line 530
    const-wide/16 v6, 0x0

    cmpl-double v6, v2, v6

    if-lez v6, :cond_209

    div-double v2, v4, v2

    :goto_129
    iput-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->legFatShare:D

    :cond_12b
    move-object v2, v10

    .line 532
    goto/16 :goto_18

    .line 492
    :cond_12e
    mul-double/2addr v2, v8

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v8

    div-double/2addr v2, v4

    goto/16 :goto_65

    .line 494
    :cond_135
    iget-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->ffmi:D

    const-wide/high16 v8, 0x4034000000000000L    # 20.0

    cmpg-double v2, v2, v8

    if-gez v2, :cond_140

    const/4 v2, 0x1

    goto/16 :goto_72

    :cond_140
    iget-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->ffmi:D

    const-wide/high16 v8, 0x4037000000000000L    # 23.0

    cmpg-double v2, v2, v8

    if-gez v2, :cond_14b

    const/4 v2, 0x2

    goto/16 :goto_72

    :cond_14b
    const/4 v2, 0x3

    goto/16 :goto_72

    .line 495
    :cond_14e
    iget-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->fmi:D

    const-wide/high16 v6, 0x4018000000000000L    # 6.0

    cmpg-double v2, v2, v6

    if-gtz v2, :cond_159

    const/4 v2, 0x1

    goto/16 :goto_7b

    :cond_159
    iget-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->fmi:D

    const-wide/high16 v6, 0x4022000000000000L    # 9.0

    cmpg-double v2, v2, v6

    if-gtz v2, :cond_164

    const/4 v2, 0x2

    goto/16 :goto_7b

    :cond_164
    const/4 v2, 0x3

    goto/16 :goto_7b

    .line 497
    :cond_167
    iget-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->ffmi:D

    const-wide/high16 v8, 0x402c000000000000L    # 14.0

    cmpg-double v2, v2, v8

    if-gez v2, :cond_17d

    const/4 v2, 0x0

    :goto_170
    iput v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->muscleCls:I

    .line 498
    const-wide/high16 v2, 0x402c000000000000L    # 14.0

    cmpg-double v2, v6, v2

    if-gez v2, :cond_196

    const/4 v2, 0x0

    :goto_179
    iput v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->fatCls:I

    goto/16 :goto_7d

    .line 497
    :cond_17d
    iget-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->ffmi:D

    const-wide/high16 v8, 0x4031000000000000L    # 17.0

    cmpg-double v2, v2, v8

    if-gez v2, :cond_187

    const/4 v2, 0x1

    goto :goto_170

    :cond_187
    iget-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->ffmi:D

    const-wide v8, 0x4033800000000000L    # 19.5

    cmpg-double v2, v2, v8

    if-gez v2, :cond_194

    const/4 v2, 0x2

    goto :goto_170

    :cond_194
    const/4 v2, 0x3

    goto :goto_170

    .line 498
    :cond_196
    iget-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->fmi:D

    const-wide/high16 v6, 0x4022000000000000L    # 9.0

    cmpg-double v2, v2, v6

    if-gtz v2, :cond_1a0

    const/4 v2, 0x1

    goto :goto_179

    :cond_1a0
    iget-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->fmi:D

    const-wide/high16 v6, 0x402a000000000000L    # 13.0

    cmpg-double v2, v2, v6

    if-gtz v2, :cond_1aa

    const/4 v2, 0x2

    goto :goto_179

    :cond_1aa
    const/4 v2, 0x3

    goto :goto_179

    .line 502
    :cond_1ac
    iget v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->fatCls:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1c3

    .line 503
    iget v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->muscleCls:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_1bb

    const/4 v2, 0x0

    :goto_1b7
    iput v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->type:I

    goto/16 :goto_84

    :cond_1bb
    iget v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->muscleCls:I

    if-nez v2, :cond_1c1

    const/4 v2, 0x5

    goto :goto_1b7

    :cond_1c1
    const/4 v2, 0x1

    goto :goto_1b7

    .line 505
    :cond_1c3
    iget v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->muscleCls:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_1cd

    const/4 v2, 0x2

    :goto_1c9
    iput v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->type:I

    goto/16 :goto_84

    :cond_1cd
    iget v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->muscleCls:I

    if-nez v2, :cond_1d3

    const/4 v2, 0x4

    goto :goto_1c9

    :cond_1d3
    const/4 v2, 0x3

    goto :goto_1c9

    .line 512
    :cond_1d5
    if-eqz v2, :cond_a7

    .line 513
    const/4 v3, 0x1

    const-wide/16 v6, 0x0

    invoke-virtual {v2, v3, v6, v7}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v6

    const/4 v3, 0x2

    const-wide/16 v8, 0x0

    invoke-virtual {v2, v3, v8, v9}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v8

    add-double/2addr v6, v8

    const/4 v3, 0x3

    const-wide/16 v8, 0x0

    .line 514
    invoke-virtual {v2, v3, v8, v9}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v8

    add-double/2addr v6, v8

    const/4 v3, 0x4

    const-wide/16 v8, 0x0

    invoke-virtual {v2, v3, v8, v9}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v2

    add-double/2addr v2, v6

    div-double/2addr v2, v4

    iput-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    goto/16 :goto_a7

    .line 524
    :cond_1fb
    iget-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->almi:D

    iget-wide v4, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->fmi:D

    iget-wide v6, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;->restHr:D

    move/from16 v8, p1

    invoke-static/range {v2 .. v9}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->physicalAge(DDDZI)D

    move-result-wide v2

    goto/16 :goto_ee

    .line 530
    :cond_209
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    goto/16 :goto_129
.end method

.method public static channelFat(Lorg/json/JSONObject;)[D
    .registers 27

    .prologue
    .line 336
    if-eqz p0, :cond_31

    const-string v4, "segFat"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    move-object/from16 v17, v4

    .line 337
    :goto_c
    if-eqz p0, :cond_35

    const-string v4, "segMus"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    move-object/from16 v16, v4

    .line 338
    :goto_18
    if-eqz p0, :cond_39

    const-string v4, "fat"

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    move-wide v14, v4

    .line 339
    :goto_25
    if-eqz v17, :cond_2f

    if-eqz v16, :cond_2f

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-eqz v4, :cond_3d

    .line 340
    :cond_2f
    const/4 v4, 0x0

    .line 368
    :goto_30
    return-object v4

    .line 336
    :cond_31
    const/4 v4, 0x0

    move-object/from16 v17, v4

    goto :goto_c

    .line 337
    :cond_35
    const/4 v4, 0x0

    move-object/from16 v16, v4

    goto :goto_18

    .line 338
    :cond_39
    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    move-wide v14, v4

    goto :goto_25

    .line 342
    :cond_3d
    const/4 v4, 0x3

    new-array v0, v4, [D

    move-object/from16 v18, v0

    .line 343
    const-wide/16 v8, 0x0

    const-wide/16 v6, 0x0

    .line 344
    const/4 v4, 0x3

    new-array v0, v4, [[I

    move-object/from16 v19, v0

    const/4 v4, 0x0

    const/4 v5, 0x1

    new-array v5, v5, [I

    const/4 v10, 0x0

    const/4 v11, 0x0

    aput v11, v5, v10

    aput-object v5, v19, v4

    const/4 v4, 0x1

    const/4 v5, 0x2

    new-array v5, v5, [I

    fill-array-data v5, :array_ec

    aput-object v5, v19, v4

    const/4 v4, 0x2

    const/4 v5, 0x2

    new-array v5, v5, [I

    fill-array-data v5, :array_f4

    aput-object v5, v19, v4

    .line 346
    const/4 v4, 0x0

    move v5, v4

    move-wide v10, v6

    move-wide v12, v8

    :goto_6b
    const/4 v4, 0x3

    if-ge v5, v4, :cond_b7

    .line 347
    const-wide/16 v8, 0x0

    const-wide/16 v6, 0x0

    .line 348
    aget-object v20, v19, v5

    move-object/from16 v0, v20

    array-length v0, v0

    move/from16 v21, v0

    const/4 v4, 0x0

    :goto_7a
    move/from16 v0, v21

    if-ge v4, v0, :cond_9f

    aget v22, v20, v4

    .line 349
    const-wide/16 v24, 0x0

    move-object/from16 v0, v17

    move/from16 v1, v22

    move-wide/from16 v2, v24

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v24

    add-double v8, v8, v24

    .line 350
    const-wide/16 v24, 0x0

    move-object/from16 v0, v16

    move/from16 v1, v22

    move-wide/from16 v2, v24

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v22

    add-double v6, v6, v22

    .line 348
    add-int/lit8 v4, v4, 0x1

    goto :goto_7a

    .line 352
    :cond_9f
    add-double v20, v8, v6

    const-wide/16 v22, 0x0

    cmpg-double v4, v20, v22

    if-gtz v4, :cond_a9

    .line 353
    const/4 v4, 0x0

    goto :goto_30

    .line 355
    :cond_a9
    add-double v20, v8, v6

    div-double v20, v8, v20

    aput-wide v20, v18, v5

    .line 356
    add-double/2addr v12, v8

    .line 357
    add-double/2addr v6, v8

    add-double/2addr v6, v10

    .line 346
    add-int/lit8 v4, v5, 0x1

    move v5, v4

    move-wide v10, v6

    goto :goto_6b

    .line 359
    :cond_b7
    div-double v10, v12, v10

    .line 360
    sget-object v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->CH_SEG:[[D

    array-length v4, v4

    new-array v5, v4, [D

    .line 361
    const/4 v4, 0x0

    :goto_bf
    array-length v6, v5

    if-ge v4, v6, :cond_e9

    .line 362
    const-wide/16 v8, 0x0

    .line 363
    const/4 v6, 0x0

    :goto_c5
    const/4 v7, 0x3

    if-ge v6, v7, :cond_d6

    .line 364
    sget-object v7, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->CH_SEG:[[D

    aget-object v7, v7, v4

    aget-wide v12, v7, v6

    aget-wide v16, v18, v6

    mul-double v12, v12, v16

    add-double/2addr v8, v12

    .line 363
    add-int/lit8 v6, v6, 0x1

    goto :goto_c5

    .line 366
    :cond_d6
    const-wide/high16 v6, 0x4008000000000000L    # 3.0

    const-wide/high16 v12, 0x404e000000000000L    # 60.0

    mul-double/2addr v8, v14

    div-double/2addr v8, v10

    invoke-static {v12, v13, v8, v9}, Ljava/lang/Math;->min(DD)D

    move-result-wide v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    aput-wide v6, v5, v4

    .line 361
    add-int/lit8 v4, v4, 0x1

    goto :goto_bf

    :cond_e9
    move-object v4, v5

    .line 368
    goto/16 :goto_30

    .line 344
    :array_ec
    .array-data 4
        0x1
        0x2
    .end array-data

    :array_f4
    .array-data 4
        0x3
        0x4
    .end array-data
.end method

.method public static channelMuscle(Lorg/json/JSONObject;ZI)[D
    .registers 17

    .prologue
    .line 378
    invoke-static/range {p0 .. p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->muscleOfNormal(Lorg/json/JSONObject;ZI)[D

    move-result-object v0

    .line 379
    const/4 v1, 0x0

    aget-wide v2, v0, v1

    .line 380
    const/4 v1, 0x1

    aget-wide v4, v0, v1

    const/4 v1, 0x2

    aget-wide v6, v0, v1

    add-double/2addr v4, v6

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    div-double/2addr v4, v6

    .line 381
    const/4 v1, 0x3

    aget-wide v6, v0, v1

    const/4 v1, 0x4

    aget-wide v0, v0, v1

    add-double/2addr v0, v6

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v6

    .line 382
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_2d

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_2d

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-eqz v6, :cond_2f

    .line 383
    :cond_2d
    const/4 v0, 0x0

    .line 400
    :goto_2e
    return-object v0

    .line 385
    :cond_2f
    const/4 v6, 0x3

    new-array v8, v6, [D

    const/4 v6, 0x0

    aput-wide v2, v8, v6

    const/4 v2, 0x1

    aput-wide v4, v8, v2

    const/4 v2, 0x2

    aput-wide v0, v8, v2

    .line 386
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->CH_SEG:[[D

    array-length v0, v0

    new-array v1, v0, [D

    .line 387
    const-wide/16 v2, 0x0

    .line 388
    const/4 v0, 0x0

    :goto_43
    array-length v4, v1

    if-ge v0, v4, :cond_5f

    .line 389
    const-wide/16 v6, 0x0

    .line 390
    const/4 v4, 0x0

    :goto_49
    const/4 v5, 0x3

    if-ge v4, v5, :cond_59

    .line 391
    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->CH_SEG:[[D

    aget-object v5, v5, v0

    aget-wide v10, v5, v4

    aget-wide v12, v8, v4

    mul-double/2addr v10, v12

    add-double/2addr v6, v10

    .line 390
    add-int/lit8 v4, v4, 0x1

    goto :goto_49

    .line 393
    :cond_59
    aput-wide v6, v1, v0

    .line 394
    add-double/2addr v2, v6

    .line 388
    add-int/lit8 v0, v0, 0x1

    goto :goto_43

    .line 396
    :cond_5f
    array-length v0, v1

    int-to-double v4, v0

    div-double/2addr v2, v4

    .line 397
    const/4 v0, 0x0

    :goto_63
    array-length v4, v1

    if-ge v0, v4, :cond_80

    .line 398
    const-wide v4, 0x3fe6666666666666L    # 0.7

    const-wide v6, 0x3ff6666666666666L    # 1.4

    aget-wide v8, v1, v0

    div-double/2addr v8, v2

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(DD)D

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    aput-wide v4, v1, v0

    .line 397
    add-int/lit8 v0, v0, 0x1

    goto :goto_63

    :cond_80
    move-object v0, v1

    .line 400
    goto :goto_2e
.end method

.method static clockGap(JJ)D
    .registers 12

    .prologue
    const-wide v6, 0x414b774000000000L    # 3600000.0

    const-wide/32 v4, 0x5265c00

    .line 210
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    .line 211
    invoke-virtual {v0, p0, p1}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v1

    int-to-long v2, v1

    add-long/2addr v2, p0

    rem-long/2addr v2, v4

    add-long/2addr v2, v4

    rem-long/2addr v2, v4

    long-to-double v2, v2

    div-double/2addr v2, v6

    .line 212
    invoke-virtual {v0, p2, p3}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v0

    int-to-long v0, v0

    add-long/2addr v0, p2

    rem-long/2addr v0, v4

    add-long/2addr v0, v4

    rem-long/2addr v0, v4

    long-to-double v0, v0

    div-double/2addr v0, v6

    .line 213
    sub-double v0, v2, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    .line 214
    const-wide/high16 v2, 0x4038000000000000L    # 24.0

    sub-double/2addr v2, v0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    return-wide v0
.end method

.method static f1(D)Ljava/lang/String;
    .registers 8

    .prologue
    .line 921
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.1f"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static fatAge(DZI)D
    .registers 12

    .prologue
    .line 580
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_c

    const-wide/16 v0, 0x0

    cmpg-double v0, p0, v0

    if-gtz v0, :cond_f

    .line 581
    :cond_c
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 583
    :goto_e
    return-wide v0

    :cond_f
    invoke-static {p0, p1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    if-eqz p2, :cond_23

    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->FMI_M_P50:[D

    :goto_17
    const-wide v4, 0x3f926e978d4fdf3bL    # 0.018

    const/4 v6, 0x1

    move v3, p3

    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->onCurve(D[DIDI)D

    move-result-wide v0

    goto :goto_e

    :cond_23
    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->FMI_F_P50:[D

    goto :goto_17
.end method

.method public static fatMid(Z)D
    .registers 3

    .prologue
    .line 321
    if-eqz p0, :cond_5

    const-wide/high16 v0, 0x402e000000000000L    # 15.0

    :goto_4
    return-wide v0

    :cond_5
    const-wide/high16 v0, 0x4039000000000000L    # 25.0

    goto :goto_4
.end method

.method public static fatNorm(DZI[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;
    .registers 15

    .prologue
    .line 785
    const-wide v0, 0x4032800000000000L    # 18.5

    invoke-static {p2, p3, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->gallagher(ZID)D

    move-result-wide v4

    const-wide/high16 v0, 0x4039000000000000L    # 25.0

    invoke-static {p2, p3, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->gallagher(ZID)D

    move-result-wide v6

    const-wide/high16 v0, 0x403e000000000000L    # 30.0

    invoke-static {p2, p3, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->gallagher(ZID)D

    move-result-wide v8

    .line 786
    const/4 v0, 0x6

    new-array v1, v0, [D

    const/4 v0, 0x0

    const-wide/16 v2, 0x0

    aput-wide v2, v1, v0

    const/4 v0, 0x1

    if-eqz p2, :cond_49

    const-wide/high16 v2, 0x4014000000000000L    # 5.0

    :goto_22
    aput-wide v2, v1, v0

    const/4 v0, 0x2

    aput-wide v4, v1, v0

    const/4 v0, 0x3

    aput-wide v6, v1, v0

    const/4 v0, 0x4

    aput-wide v8, v1, v0

    const/4 v0, 0x5

    if-eqz p2, :cond_4c

    const-wide/high16 v2, 0x402d000000000000L    # 14.5

    :goto_32
    add-double/2addr v2, v8

    aput-wide v2, v1, v0

    .line 787
    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->LESS:[I

    invoke-static {p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->adult(I)Z

    move-result v0

    if-eqz v0, :cond_4f

    move-wide v4, p0

    :goto_3e
    const-string v6, " %"

    const/4 v7, 0x1

    const-string v8, "Gallagher 2000 \u00b7 AJCN"

    move-object v3, p4

    invoke-static/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    return-object v0

    .line 786
    :cond_49
    const-wide/high16 v2, 0x4028000000000000L    # 12.0

    goto :goto_22

    :cond_4c
    const-wide/high16 v2, 0x4027000000000000L    # 11.5

    goto :goto_32

    .line 787
    :cond_4f
    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    goto :goto_3e
.end method

.method public static forAge(Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;I)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;
    .registers 4

    .prologue
    .line 806
    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->adult(I)Z

    move-result v0

    if-nez v0, :cond_a

    .line 807
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->value:D

    .line 809
    :cond_a
    return-object p0
.end method

.method static g(D[D)D
    .registers 11

    .prologue
    const/4 v2, 0x0

    .line 631
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    array-length v3, v0

    .line 632
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    aget-wide v0, v0, v2

    cmpg-double v0, p0, v0

    if-gtz v0, :cond_16

    .line 633
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    aget-wide v0, v0, v2

    sub-double v0, p0, v0

    aget-wide v2, p2, v2

    mul-double/2addr v0, v2

    .line 643
    :cond_15
    :goto_15
    return-wide v0

    .line 635
    :cond_16
    const-wide/16 v4, 0x0

    .line 636
    const/4 v0, 0x1

    move v2, v0

    :goto_1a
    if-ge v2, v3, :cond_3b

    .line 637
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    aget-wide v0, v0, v2

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    .line 638
    sget-object v6, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    add-int/lit8 v7, v2, -0x1

    aget-wide v6, v6, v7

    sub-double/2addr v0, v6

    aget-wide v6, p2, v2

    mul-double/2addr v0, v6

    add-double/2addr v0, v4

    .line 639
    sget-object v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    aget-wide v4, v4, v2

    cmpg-double v4, p0, v4

    if-lez v4, :cond_15

    .line 636
    add-int/lit8 v2, v2, 0x1

    move-wide v4, v0

    goto :goto_1a

    .line 643
    :cond_3b
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    add-int/lit8 v1, v3, -0x1

    aget-wide v0, v0, v1

    sub-double v0, p0, v0

    aget-wide v2, p2, v3

    mul-double/2addr v0, v2

    add-double/2addr v0, v4

    goto :goto_15
.end method

.method static gallagher(ZID)D
    .registers 12

    .prologue
    .line 792
    const/16 v0, 0x14

    const/16 v1, 0x4f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-double v2, v0

    if-eqz p0, :cond_3c

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 793
    :goto_11
    const-wide v4, 0x4050200000000000L    # 64.5

    const-wide v6, 0x408a800000000000L    # 848.0

    div-double/2addr v6, p2

    sub-double/2addr v4, v6

    const-wide v6, 0x3fb4395810624dd3L    # 0.079

    mul-double/2addr v6, v2

    add-double/2addr v4, v6

    const-wide v6, 0x4030666666666666L    # 16.4

    mul-double/2addr v6, v0

    sub-double/2addr v4, v6

    const-wide v6, 0x3fa999999999999aL    # 0.05

    mul-double/2addr v6, v0

    mul-double/2addr v2, v6

    add-double/2addr v2, v4

    const-wide v4, 0x4043800000000000L    # 39.0

    mul-double/2addr v0, v4

    div-double/2addr v0, p2

    add-double/2addr v0, v2

    return-wide v0

    .line 792
    :cond_3c
    const-wide/16 v0, 0x0

    goto :goto_11
.end method

.method public static heartAge(DZI)D
    .registers 10

    .prologue
    .line 596
    invoke-static {p0, p1, p2, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->zHeart(DZI)D

    move-result-wide v0

    .line 597
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-eqz v2, :cond_d

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    :goto_c
    return-wide v0

    :cond_d
    int-to-double v2, p3

    const-wide/high16 v4, 0x4010000000000000L    # 4.0

    mul-double/2addr v0, v4

    add-double/2addr v0, v2

    goto :goto_c
.end method

.method public static leanRatio(Lorg/json/JSONObject;ZI)D
    .registers 11

    .prologue
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    .line 260
    if-eqz p0, :cond_38

    const-string v0, "w"

    invoke-virtual {p0, v0, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    move-wide v4, v0

    .line 261
    :goto_b
    if-eqz p0, :cond_3a

    const-string v0, "lean"

    invoke-virtual {p0, v0, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    .line 262
    :goto_13
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-eqz v6, :cond_2b

    if-eqz p0, :cond_2b

    const-string v6, "fatKg"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2b

    .line 263
    const-string v0, "fatKg"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v0

    sub-double v0, v4, v0

    .line 265
    :cond_2b
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_37

    const-wide/16 v6, 0x0

    cmpg-double v6, v0, v6

    if-gtz v6, :cond_3c

    :cond_37
    :goto_37
    return-wide v2

    :cond_38
    move-wide v4, v2

    .line 260
    goto :goto_b

    :cond_3a
    move-wide v0, v2

    .line 261
    goto :goto_13

    .line 265
    :cond_3c
    invoke-static {v4, v5, p1, p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->leanStd(DZI)D

    move-result-wide v2

    div-double v2, v0, v2

    goto :goto_37
.end method

.method public static leanStd(DZI)D
    .registers 12

    .prologue
    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    .line 230
    const/16 v0, 0x64

    if-lt p3, v0, :cond_c

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 231
    :cond_c
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 235
    :goto_e
    return-wide v0

    .line 233
    :cond_f
    if-eqz p2, :cond_38

    const-wide v0, 0x4032e66666666666L    # 18.9

    :goto_16
    int-to-double v2, p3

    div-double/2addr v2, v6

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    mul-double/2addr v0, v2

    .line 234
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const/16 v4, 0x1e

    invoke-static {p2, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->fatTarget(ZI)D

    move-result-wide v4

    div-double/2addr v4, v6

    sub-double/2addr v2, v4

    div-double v2, v0, v2

    .line 235
    const-wide/high16 v4, 0x3fd0000000000000L    # 0.25

    const-wide/16 v6, 0x0

    sub-double v2, p0, v2

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    goto :goto_e

    .line 233
    :cond_38
    const-wide v0, 0x402ecccccccccccdL    # 15.4

    goto :goto_16
.end method

.method static legsZ20(Lorg/json/JSONObject;)D
    .registers 6

    .prologue
    const/4 v4, 0x4

    const/4 v2, 0x3

    .line 104
    const-string v0, "z20"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 105
    if-eqz v0, :cond_16

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v1

    if-nez v1, :cond_16

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 106
    :cond_16
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 108
    :goto_18
    return-wide v0

    :cond_19
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v2

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v0

    add-double/2addr v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    goto :goto_18
.end method

.method static median(Ljava/util/List;)D
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/Double;",
            ">;)D"
        }
    .end annotation

    .prologue
    .line 94
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 95
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 100
    :goto_8
    return-wide v0

    .line 97
    :cond_9
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 98
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 99
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    .line 100
    rem-int/lit8 v0, v2, 0x2

    const/4 v3, 0x1

    if-ne v0, v3, :cond_27

    div-int/lit8 v0, v2, 0x2

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    goto :goto_8

    :cond_27
    div-int/lit8 v0, v2, 0x2

    add-int/lit8 v0, v0, -0x1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    div-int/lit8 v0, v2, 0x2

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    add-double/2addr v0, v4

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    goto :goto_8
.end method

.method public static musLowEdge(Z)D
    .registers 5

    .prologue
    .line 270
    if-eqz p0, :cond_11

    const/16 v0, 0x11

    :goto_4
    mul-int/lit8 v0, v0, 0x64

    int-to-double v2, v0

    if-eqz p0, :cond_14

    const-wide v0, 0x4032e66666666666L    # 18.9

    :goto_e
    div-double v0, v2, v0

    return-wide v0

    :cond_11
    const/16 v0, 0xe

    goto :goto_4

    :cond_14
    const-wide v0, 0x402ecccccccccccdL    # 15.4

    goto :goto_e
.end method

.method static musShare(ZI)[D
    .registers 14

    .prologue
    .line 244
    int-to-double v2, p1

    if-eqz p0, :cond_8a

    const-wide v0, 0x4032e66666666666L    # 18.9

    :goto_8
    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    div-double v4, v2, v4

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    mul-double/2addr v0, v4

    .line 245
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    const/16 v6, 0x1e

    invoke-static {p0, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->fatTarget(ZI)D

    move-result-wide v6

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double/2addr v6, v8

    sub-double/2addr v4, v6

    div-double v8, v0, v4

    .line 246
    const-wide v4, 0x3f947ae147ae147bL    # 0.02

    mul-double/2addr v4, v8

    const-wide v6, 0x3fba1cac083126e9L    # 0.102

    mul-double/2addr v6, v0

    add-double/2addr v4, v6

    const-wide v6, -0x4058f5c28f5c28f6L    # -0.045

    mul-double/2addr v6, v2

    add-double/2addr v4, v6

    const-wide v6, 0x400e04189374bc6aL    # 3.752

    add-double/2addr v6, v4

    .line 247
    const-wide v4, 0x3fae353f7ced9168L    # 0.059

    mul-double/2addr v4, v8

    const-wide v10, 0x3fc5810624dd2f1bL    # 0.168

    mul-double/2addr v10, v0

    add-double/2addr v4, v10

    const-wide v10, -0x405353f7ced91687L    # -0.056

    mul-double/2addr v10, v2

    add-double/2addr v4, v10

    const-wide v10, 0x401319999999999aL    # 4.775

    add-double/2addr v4, v10

    .line 248
    const-wide v10, 0x3fc53f7ced916873L    # 0.166

    mul-double/2addr v8, v10

    const-wide v10, 0x3fdf0a3d70a3d70aL    # 0.485

    mul-double/2addr v0, v10

    add-double/2addr v0, v8

    const-wide v8, -0x403b851eb851eb85L    # -0.16

    mul-double/2addr v2, v8

    add-double/2addr v0, v2

    const-wide v2, 0x402b30a3d70a3d71L    # 13.595

    add-double/2addr v2, v0

    .line 249
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    mul-double/2addr v0, v6

    add-double/2addr v0, v2

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v8, v4

    add-double v10, v0, v8

    .line 250
    const/4 v0, 0x5

    new-array v9, v0, [D

    .line 251
    const/4 v0, 0x0

    move v8, v0

    :goto_7d
    const/4 v0, 0x5

    if-ge v8, v0, :cond_9b

    .line 252
    if-nez v8, :cond_91

    move-wide v0, v2

    .line 253
    :goto_83
    div-double/2addr v0, v10

    aput-wide v0, v9, v8

    .line 251
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_7d

    .line 244
    :cond_8a
    const-wide v0, 0x402ecccccccccccdL    # 15.4

    goto/16 :goto_8

    .line 252
    :cond_91
    const/4 v0, 0x1

    if-eq v8, v0, :cond_97

    const/4 v0, 0x2

    if-ne v8, v0, :cond_99

    :cond_97
    move-wide v0, v6

    .line 253
    goto :goto_83

    :cond_99
    move-wide v0, v4

    goto :goto_83

    .line 255
    :cond_9b
    return-object v9
.end method

.method public static muscleAge(DZI)D
    .registers 12

    .prologue
    .line 588
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_c

    const-wide/16 v0, 0x0

    cmpg-double v0, p0, v0

    if-gtz v0, :cond_f

    .line 589
    :cond_c
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 591
    :goto_e
    return-wide v0

    :cond_f
    invoke-static {p0, p1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    if-eqz p2, :cond_23

    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ALMI_M_P50:[D

    :goto_17
    const-wide v4, 0x3f847ae147ae147bL    # 0.01

    const/4 v6, -0x1

    move v3, p3

    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->onCurve(D[DIDI)D

    move-result-wide v0

    goto :goto_e

    :cond_23
    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ALMI_F_P50:[D

    goto :goto_17
.end method

.method public static muscleNorm(DZ[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;
    .registers 14

    .prologue
    const/4 v0, 0x6

    .line 818
    if-eqz p2, :cond_16

    new-array v1, v0, [D

    fill-array-data v1, :array_1c

    .line 819
    :goto_8
    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    const-string v6, ""

    const/4 v7, 0x1

    const-string v8, "FFMI \u00b7 Schutz 2002 \u00b7 Kelly 2009 (NHANES)"

    move-object v3, p3

    move-wide v4, p0

    invoke-static/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    return-object v0

    .line 818
    :cond_16
    new-array v1, v0, [D

    fill-array-data v1, :array_38

    goto :goto_8

    :array_1c
    .array-data 8
        0x402a000000000000L    # 13.0
        0x4030000000000000L    # 16.0
        0x4031000000000000L    # 17.0
        0x4034000000000000L    # 20.0
        0x4037000000000000L    # 23.0
        0x403b000000000000L    # 27.0
    .end array-data

    :array_38
    .array-data 8
        0x4024000000000000L    # 10.0
        0x402a000000000000L    # 13.0
        0x402c000000000000L    # 14.0
        0x4031000000000000L    # 17.0
        0x4033800000000000L    # 19.5
        0x4037000000000000L    # 23.0
    .end array-data
.end method

.method public static muscleOfNormal(Lorg/json/JSONObject;ZI)[D
    .registers 19

    .prologue
    .line 279
    const/4 v2, 0x5

    new-array v6, v2, [D

    .line 280
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    invoke-static {v6, v2, v3}, Ljava/util/Arrays;->fill([DD)V

    .line 281
    if-eqz p0, :cond_30

    const-string v2, "segMus"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    move-object v12, v2

    .line 282
    :goto_13
    if-eqz p0, :cond_33

    const-string v2, "w"

    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    move-wide v10, v2

    .line 283
    :goto_20
    if-eqz v12, :cond_2e

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_2e

    const/16 v2, 0x64

    move/from16 v0, p2

    if-ge v0, v2, :cond_37

    :cond_2e
    move-object v2, v6

    .line 304
    :goto_2f
    return-object v2

    .line 281
    :cond_30
    const/4 v2, 0x0

    move-object v12, v2

    goto :goto_13

    .line 282
    :cond_33
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    move-wide v10, v2

    goto :goto_20

    .line 286
    :cond_37
    const-string v2, "lean"

    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    .line 287
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-eqz v4, :cond_5b

    const-string v4, "fatKg"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5b

    .line 288
    const-string v2, "fatKg"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    sub-double v2, v10, v2

    .line 290
    :cond_5b
    const-wide/16 v8, 0x0

    .line 291
    const/4 v4, 0x0

    move v7, v4

    :goto_5f
    const/4 v4, 0x5

    if-ge v7, v4, :cond_7a

    .line 292
    invoke-virtual {v12, v7}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_6f

    const-wide/16 v4, 0x0

    :goto_6a
    add-double/2addr v8, v4

    .line 291
    add-int/lit8 v4, v7, 0x1

    move v7, v4

    goto :goto_5f

    .line 292
    :cond_6f
    const-wide/16 v4, 0x0

    invoke-virtual {v12, v7}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v14

    invoke-static {v4, v5, v14, v15}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    goto :goto_6a

    .line 294
    :cond_7a
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_8c

    const-wide/16 v4, 0x0

    cmpg-double v4, v2, v4

    if-lez v4, :cond_8c

    const-wide/16 v4, 0x0

    cmpg-double v4, v8, v4

    if-gtz v4, :cond_8e

    :cond_8c
    move-object v2, v6

    .line 295
    goto :goto_2f

    .line 297
    :cond_8e
    move/from16 v0, p1

    move/from16 v1, p2

    invoke-static {v10, v11, v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->leanStd(DZI)D

    move-result-wide v4

    div-double v4, v2, v4

    .line 298
    invoke-static/range {p1 .. p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->musShare(ZI)[D

    move-result-object v3

    .line 299
    const/4 v2, 0x0

    :goto_9d
    const/4 v7, 0x5

    if-ge v2, v7, :cond_b7

    .line 300
    invoke-virtual {v12, v2}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v7

    if-nez v7, :cond_b4

    .line 301
    invoke-virtual {v12, v2}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v10

    div-double/2addr v10, v8

    aget-wide v14, v3, v2

    div-double/2addr v10, v14

    mul-double/2addr v10, v4

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    mul-double/2addr v10, v14

    aput-wide v10, v6, v2

    .line 299
    :cond_b4
    add-int/lit8 v2, v2, 0x1

    goto :goto_9d

    :cond_b7
    move-object v2, v6

    .line 304
    goto/16 :goto_2f
.end method

.method static norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;
    .registers 13

    .prologue
    const/4 v4, 0x5

    const/4 v3, 0x0

    .line 764
    new-instance v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;-><init>()V

    .line 765
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->edges:[D

    const/4 v2, 0x6

    invoke-static {p0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 766
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->colors:[I

    invoke-static {p1, v3, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 767
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->names:[Ljava/lang/String;

    invoke-static {p2, v3, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 768
    iput-wide p3, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->value:D

    .line 769
    iput-object p5, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->unit:Ljava/lang/String;

    .line 770
    iput p6, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->decimals:I

    .line 771
    iput-object p7, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;->source:Ljava/lang/String;

    .line 772
    return-object v0
.end method

.method public static ofNormal(Lorg/json/JSONObject;ZII)[[D
    .registers 12

    .prologue
    const/4 v7, 0x5

    const/4 v6, 0x1

    const/4 v0, 0x0

    .line 309
    const/4 v1, 0x2

    new-array v1, v1, [[D

    .line 310
    invoke-static {p0, p1, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->muscleOfNormal(Lorg/json/JSONObject;ZI)[D

    move-result-object v2

    aput-object v2, v1, v0

    .line 311
    new-array v2, v7, [D

    aput-object v2, v1, v6

    .line 312
    invoke-static {p0, p1, p2, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->zones(Lorg/json/JSONObject;ZII)[Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;

    move-result-object v2

    .line 313
    :goto_14
    if-ge v0, v7, :cond_21

    .line 314
    aget-object v3, v1, v6

    aget-object v4, v2, v0

    iget-wide v4, v4, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Zone;->fatPct:D

    aput-wide v4, v3, v0

    .line 313
    add-int/lit8 v0, v0, 0x1

    goto :goto_14

    .line 316
    :cond_21
    return-object v1
.end method

.method static onCurve(D[DIDI)D
    .registers 19

    .prologue
    .line 607
    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    array-length v3, v2

    .line 608
    add-int/lit8 v2, v3, 0x1

    new-array v4, v2, [D

    .line 609
    const/4 v2, 0x1

    :goto_8
    if-ge v2, v3, :cond_34

    .line 610
    move/from16 v0, p6

    int-to-double v6, v0

    aget-wide v8, p2, v2

    invoke-static {v8, v9}, Ljava/lang/Math;->log(D)D

    move-result-wide v8

    add-int/lit8 v5, v2, -0x1

    aget-wide v10, p2, v5

    invoke-static {v10, v11}, Ljava/lang/Math;->log(D)D

    move-result-wide v10

    sub-double/2addr v8, v10

    mul-double/2addr v6, v8

    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    aget-wide v8, v5, v2

    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    add-int/lit8 v10, v2, -0x1

    aget-wide v10, v5, v10

    sub-double/2addr v8, v10

    div-double/2addr v6, v8

    move-wide/from16 v0, p4

    invoke-static {v0, v1, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    aput-wide v6, v4, v2

    .line 609
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 612
    :cond_34
    const/4 v2, 0x0

    const/4 v5, 0x1

    aget-wide v6, v4, v5

    aput-wide v6, v4, v2

    .line 613
    aput-wide p4, v4, v3

    .line 614
    int-to-double v6, p3

    invoke-static {v6, v7, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->g(D[D)D

    move-result-wide v6

    move/from16 v0, p6

    int-to-double v8, v0

    invoke-static {p2, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->atAge([DI)D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Math;->log(D)D

    move-result-wide v10

    sub-double v10, p0, v10

    mul-double/2addr v8, v10

    add-double/2addr v6, v8

    .line 616
    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    const/4 v5, 0x0

    aget-wide v8, v2, v5

    invoke-static {v8, v9, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->g(D[D)D

    move-result-wide v8

    .line 617
    cmpg-double v2, v6, v8

    if-gtz v2, :cond_6a

    .line 618
    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    const/4 v3, 0x0

    aget-wide v2, v2, v3

    sub-double/2addr v6, v8

    const/4 v5, 0x0

    aget-wide v4, v4, v5

    div-double v4, v6, v4

    add-double/2addr v2, v4

    .line 626
    :goto_69
    return-wide v2

    .line 620
    :cond_6a
    const/4 v2, 0x1

    :goto_6b
    if-ge v2, v3, :cond_93

    .line 621
    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    aget-wide v8, v5, v2

    invoke-static {v8, v9, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->g(D[D)D

    move-result-wide v8

    .line 622
    cmpg-double v5, v6, v8

    if-gtz v5, :cond_90

    .line 623
    sget-object v3, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    add-int/lit8 v5, v2, -0x1

    aget-wide v8, v3, v5

    sget-object v3, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    add-int/lit8 v5, v2, -0x1

    aget-wide v10, v3, v5

    invoke-static {v10, v11, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->g(D[D)D

    move-result-wide v10

    sub-double/2addr v6, v10

    aget-wide v2, v4, v2

    div-double v2, v6, v2

    add-double/2addr v2, v8

    goto :goto_69

    .line 620
    :cond_90
    add-int/lit8 v2, v2, 0x1

    goto :goto_6b

    .line 626
    :cond_93
    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    add-int/lit8 v5, v3, -0x1

    aget-wide v8, v2, v5

    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->AGES:[D

    add-int/lit8 v5, v3, -0x1

    aget-wide v10, v2, v5

    invoke-static {v10, v11, v4}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->g(D[D)D

    move-result-wide v10

    sub-double/2addr v6, v10

    aget-wide v2, v4, v3

    div-double v2, v6, v2

    add-double/2addr v2, v8

    goto :goto_69
.end method

.method public static physicalAge(DDDZI)D
    .registers 26

    .prologue
    .line 561
    const/16 v4, 0x12

    move/from16 v0, p7

    if-lt v0, v4, :cond_12

    invoke-static/range {p2 .. p3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_12

    const-wide/16 v4, 0x0

    cmpg-double v4, p2, v4

    if-gtz v4, :cond_15

    .line 562
    :cond_12
    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    .line 575
    :goto_14
    return-wide v4

    .line 564
    :cond_15
    const/4 v4, 0x3

    new-array v9, v4, [D

    const/4 v4, 0x0

    move-wide/from16 v0, p2

    move/from16 v2, p6

    move/from16 v3, p7

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->fatAge(DZI)D

    move-result-wide v6

    aput-wide v6, v9, v4

    const/4 v4, 0x1

    move-wide/from16 v0, p0

    move/from16 v2, p6

    move/from16 v3, p7

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->muscleAge(DZI)D

    move-result-wide v6

    aput-wide v6, v9, v4

    const/4 v4, 0x2

    .line 565
    invoke-static/range {p4 .. p7}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->heartAge(DZI)D

    move-result-wide v6

    aput-wide v6, v9, v4

    .line 566
    const/4 v4, 0x3

    new-array v10, v4, [D

    fill-array-data v10, :array_7a

    .line 567
    const-wide/16 v6, 0x0

    const-wide/16 v4, 0x0

    .line 568
    const/4 v8, 0x0

    :goto_44
    const/4 v11, 0x3

    if-ge v8, v11, :cond_62

    .line 569
    aget-wide v12, v9, v8

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    move-result v11

    if-nez v11, :cond_5f

    .line 570
    aget-wide v12, v10, v8

    aget-wide v14, v9, v8

    move/from16 v0, p7

    int-to-double v0, v0

    move-wide/from16 v16, v0

    sub-double v14, v14, v16

    mul-double/2addr v12, v14

    add-double/2addr v6, v12

    .line 571
    aget-wide v12, v10, v8

    add-double/2addr v4, v12

    .line 568
    :cond_5f
    add-int/lit8 v8, v8, 0x1

    goto :goto_44

    .line 574
    :cond_62
    div-double v4, v6, v4

    .line 575
    const-wide/high16 v6, 0x4032000000000000L    # 18.0

    move/from16 v0, p7

    int-to-double v8, v0

    const-wide/high16 v10, 0x402e000000000000L    # 15.0

    const-wide/high16 v12, 0x402e000000000000L    # 15.0

    div-double/2addr v4, v12

    invoke-static {v4, v5}, Ljava/lang/Math;->tanh(D)D

    move-result-wide v4

    mul-double/2addr v4, v10

    add-double/2addr v4, v8

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    goto :goto_14

    .line 566
    nop

    :array_7a
    .array-data 8
        0x3fd999999999999aL    # 0.4
        0x3fd999999999999aL    # 0.4
        0x3fc999999999999aL    # 0.2
    .end array-data
.end method

.method public static physicalAge(DDZI)D
    .registers 14

    .prologue
    .line 556
    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    move-wide v0, p0

    move-wide v2, p2

    move v6, p4

    move v7, p5

    invoke-static/range {v0 .. v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->physicalAge(DDDZI)D

    move-result-wide v0

    return-wide v0
.end method

.method static ratio(Lorg/json/JSONArray;Lorg/json/JSONArray;I)D
    .registers 13

    .prologue
    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 85
    if-eqz p0, :cond_14

    if-eqz p1, :cond_14

    invoke-virtual {p0, p2}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v2

    if-nez v2, :cond_14

    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 90
    :cond_14
    :goto_14
    return-wide v0

    .line 88
    :cond_15
    invoke-virtual {p0, p2, v0, v1}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v2

    .line 89
    invoke-virtual {p1, p2, v0, v1}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v4

    .line 90
    cmpl-double v6, v2, v8

    if-lez v6, :cond_14

    cmpl-double v6, v4, v8

    if-lez v6, :cond_14

    div-double v0, v4, v2

    goto :goto_14
.end method

.method static reachFactor(D)D
    .registers 10

    .prologue
    .line 1118
    const-wide v0, 0x3fe3333333333333L    # 0.6

    const-wide v2, 0x3ff4cccccccccccdL    # 1.3

    const-wide/high16 v4, 0x4039000000000000L    # 25.0

    sub-double v4, p0, v4

    neg-double v4, v4

    const-wide v6, 0x4041800000000000L    # 35.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    return-wide v0
.end method

.method public static readiness(Lorg/json/JSONArray;I)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;
    .registers 28

    .prologue
    .line 113
    new-instance v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;

    invoke-direct {v10}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;-><init>()V

    .line 114
    if-eqz p0, :cond_10

    invoke-virtual/range {p0 .. p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    move-object v13, v2

    .line 115
    :goto_c
    if-nez v13, :cond_13

    move-object v2, v10

    .line 205
    :goto_f
    return-object v2

    .line 114
    :cond_10
    const/4 v2, 0x0

    move-object v13, v2

    goto :goto_c

    .line 118
    :cond_13
    const-string v2, "t"

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v14

    .line 119
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 120
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 121
    add-int/lit8 v4, p1, -0x1

    :goto_25
    if-ltz v4, :cond_7d

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    const/16 v6, 0x8

    if-ge v5, v6, :cond_7d

    .line 122
    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 124
    if-eqz v5, :cond_7a

    const-string v6, "t"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    sub-long v6, v14, v6

    const-wide/32 v8, 0x1499700

    cmp-long v6, v6, v8

    if-ltz v6, :cond_7a

    const-string v6, "z20"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-eqz v6, :cond_7a

    const-string v6, "f1"

    .line 125
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    const-string v7, "f1"

    invoke-virtual {v13, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    if-ne v6, v7, :cond_7a

    .line 126
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    const/16 v7, 0x8

    if-ge v6, v7, :cond_67

    .line 127
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 129
    :cond_67
    const-string v6, "t"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    invoke-static {v14, v15, v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->clockGap(JJ)D

    move-result-wide v6

    const-wide/high16 v8, 0x4008000000000000L    # 3.0

    cmpg-double v6, v6, v8

    if-gtz v6, :cond_7a

    .line 130
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 121
    :cond_7a
    add-int/lit8 v4, v4, -0x1

    goto :goto_25

    .line 134
    :cond_7d
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x2

    if-lt v4, v5, :cond_a1

    move-object v12, v2

    .line 135
    :goto_85
    if-ne v12, v2, :cond_a3

    const/4 v2, 0x1

    :goto_88
    iput-boolean v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->sameTime:Z

    .line 136
    iget-boolean v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->sameTime:Z

    if-eqz v2, :cond_a5

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    move-wide v4, v2

    .line 137
    :goto_91
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v2

    iput v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->base:I

    .line 138
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_a9

    move-object v2, v10

    .line 139
    goto/16 :goto_f

    :cond_a1
    move-object v12, v3

    .line 134
    goto :goto_85

    .line 135
    :cond_a3
    const/4 v2, 0x0

    goto :goto_88

    .line 136
    :cond_a5
    const-wide/high16 v2, 0x3ff8000000000000L    # 1.5

    move-wide v4, v2

    goto :goto_91

    .line 141
    :cond_a9
    const-string v2, "f1"

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_108

    const/4 v2, 0x1

    move v3, v2

    .line 142
    :goto_b4
    const-wide/16 v8, 0x0

    .line 143
    const/4 v2, 0x0

    move v11, v2

    :goto_b8
    const/4 v2, 0x5

    if-ge v11, v2, :cond_14e

    if-nez v3, :cond_14e

    .line 144
    const-string v2, "z20"

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    const-string v6, "z100"

    invoke-virtual {v13, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-static {v2, v6, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ratio(Lorg/json/JSONArray;Lorg/json/JSONArray;I)D

    move-result-wide v6

    .line 145
    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    .line 146
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :cond_d6
    :goto_d6
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10b

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    .line 147
    const-string v18, "z20"

    move-object/from16 v0, v18

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v18

    const-string v19, "z100"

    move-object/from16 v0, v19

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    move-object/from16 v0, v18

    invoke-static {v0, v2, v11}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ratio(Lorg/json/JSONArray;Lorg/json/JSONArray;I)D

    move-result-wide v18

    .line 148
    invoke-static/range {v18 .. v19}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_d6

    .line 149
    invoke-static/range {v18 .. v19}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    move-object/from16 v0, v16

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d6

    .line 141
    :cond_108
    const/4 v2, 0x0

    move v3, v2

    goto :goto_b4

    .line 152
    :cond_10b
    invoke-static/range {v16 .. v16}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->median(Ljava/util/List;)D

    move-result-wide v16

    .line 153
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_2c8

    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_2c8

    .line 154
    iget-object v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->swell:[D

    div-double v6, v6, v16

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    sub-double v6, v6, v16

    const-wide/high16 v16, 0x4059000000000000L    # 100.0

    mul-double v6, v6, v16

    aput-wide v6, v2, v11

    .line 156
    const/4 v2, 0x1

    if-eq v11, v2, :cond_12f

    const/4 v2, 0x2

    if-ne v11, v2, :cond_14b

    :cond_12f
    const-wide v6, 0x3fe6666666666666L    # 0.7

    .line 157
    :goto_134
    iget-object v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->swell:[D

    aget-wide v16, v2, v11

    mul-double v16, v16, v6

    cmpl-double v2, v16, v8

    if-lez v2, :cond_2c8

    .line 158
    iget-object v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->swell:[D

    aget-wide v8, v2, v11

    mul-double/2addr v6, v8

    .line 159
    iput v11, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->worst:I

    .line 143
    :goto_145
    add-int/lit8 v2, v11, 0x1

    move v11, v2

    move-wide v8, v6

    goto/16 :goto_b8

    .line 156
    :cond_14b
    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    goto :goto_134

    .line 163
    :cond_14e
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 164
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 165
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_15c
    :goto_15c
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_17a

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    .line 166
    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->legsZ20(Lorg/json/JSONObject;)D

    move-result-wide v16

    .line 167
    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_15c

    .line 168
    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_15c

    .line 172
    :cond_17a
    add-int/lit8 v2, p1, -0x1

    :goto_17c
    if-ltz v2, :cond_195

    .line 173
    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    .line 174
    if-eqz v11, :cond_195

    const-string v12, "t"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v16

    sub-long v16, v14, v16

    const-wide/32 v18, 0x240c8400

    cmp-long v12, v16, v18

    if-lez v12, :cond_256

    .line 182
    :cond_195
    invoke-static {v13}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->legsZ20(Lorg/json/JSONObject;)D

    move-result-wide v14

    .line 183
    invoke-static {v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->median(Ljava/util/List;)D

    move-result-wide v16

    .line 184
    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_1bb

    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_1bb

    const-wide/16 v18, 0x0

    cmpl-double v2, v16, v18

    if-lez v2, :cond_1bb

    .line 185
    div-double v14, v14, v16

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    sub-double v14, v14, v16

    const-wide/high16 v16, 0x4059000000000000L    # 100.0

    mul-double v14, v14, v16

    iput-wide v14, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->dry:D

    .line 187
    :cond_1bb
    invoke-static {v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->median(Ljava/util/List;)D

    move-result-wide v6

    .line 188
    const-string v2, "w"

    const-wide/high16 v14, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v13, v2, v14, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    .line 189
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_1e3

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_1e3

    const-wide/16 v14, 0x0

    cmpl-double v2, v6, v14

    if-lez v2, :cond_1e3

    .line 190
    div-double v6, v12, v6

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v6, v12

    const-wide/high16 v12, 0x4059000000000000L    # 100.0

    mul-double/2addr v6, v12

    iput-wide v6, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->weight:D

    .line 193
    :cond_1e3
    iget-wide v6, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->dry:D

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_1ed

    if-eqz v3, :cond_289

    :cond_1ed
    const-wide/16 v2, 0x0

    .line 194
    :goto_1ef
    iget-wide v6, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->weight:D

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-eqz v6, :cond_293

    const-wide/16 v6, 0x0

    .line 195
    :goto_1f9
    const-wide/16 v12, 0x0

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    const-wide/high16 v16, 0x4059000000000000L    # 100.0

    const-wide/high16 v18, 0x4036000000000000L    # 22.0

    const-wide/16 v20, 0x0

    div-double v22, v8, v4

    const-wide v24, 0x3fd999999999999aL    # 0.4

    sub-double v22, v22, v24

    .line 196
    invoke-static/range {v20 .. v23}, Ljava/lang/Math;->max(DD)D

    move-result-wide v20

    mul-double v18, v18, v20

    sub-double v16, v16, v18

    const-wide/high16 v18, 0x4014000000000000L    # 5.0

    const-wide/16 v20, 0x0

    div-double v22, v2, v4

    const-wide/high16 v24, 0x4000000000000000L    # 2.0

    sub-double v22, v22, v24

    invoke-static/range {v20 .. v23}, Ljava/lang/Math;->max(DD)D

    move-result-wide v20

    mul-double v18, v18, v20

    sub-double v16, v16, v18

    const-wide/high16 v18, 0x4024000000000000L    # 10.0

    const-wide/16 v20, 0x0

    const-wide/high16 v22, 0x3ff0000000000000L    # 1.0

    sub-double v22, v6, v22

    invoke-static/range {v20 .. v23}, Ljava/lang/Math;->max(DD)D

    move-result-wide v20

    mul-double v18, v18, v20

    sub-double v16, v16, v18

    .line 195
    invoke-static/range {v14 .. v17}, Ljava/lang/Math;->min(DD)D

    move-result-wide v14

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->max(DD)D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Math;->round(D)J

    move-result-wide v12

    long-to-int v11, v12

    iput v11, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->score:I

    .line 197
    const-wide/high16 v12, 0x4004000000000000L    # 2.5

    mul-double/2addr v12, v4

    cmpl-double v11, v8, v12

    if-ltz v11, :cond_29e

    .line 198
    const-wide v2, 0x3fe6666666666666L    # 0.7

    iput-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->factor:D

    :cond_253
    :goto_253
    move-object v2, v10

    .line 205
    goto/16 :goto_f

    .line 177
    :cond_256
    const-string v12, "w"

    const-wide/high16 v16, 0x7ff8000000000000L    # Double.NaN

    move-wide/from16 v0, v16

    invoke-virtual {v11, v12, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v16

    .line 178
    const-string v12, "t"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v18

    sub-long v18, v14, v18

    const-wide/32 v20, 0x1499700

    cmp-long v11, v18, v20

    if-ltz v11, :cond_285

    const-wide/high16 v18, 0x4034000000000000L    # 20.0

    cmpl-double v11, v16, v18

    if-ltz v11, :cond_285

    const-wide v18, 0x406f400000000000L    # 250.0

    cmpg-double v11, v16, v18

    if-gtz v11, :cond_285

    .line 179
    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    invoke-interface {v7, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 172
    :cond_285
    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_17c

    .line 193
    :cond_289
    const-wide/16 v2, 0x0

    iget-wide v6, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->dry:D

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    goto/16 :goto_1ef

    .line 194
    :cond_293
    const-wide/16 v6, 0x0

    iget-wide v12, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->weight:D

    neg-double v12, v12

    invoke-static {v6, v7, v12, v13}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    goto/16 :goto_1f9

    .line 199
    :cond_29e
    const-wide v12, 0x3ff3333333333333L    # 1.2

    mul-double/2addr v12, v4

    cmpl-double v8, v8, v12

    if-ltz v8, :cond_2b0

    .line 200
    const-wide v2, 0x3feb333333333333L    # 0.85

    iput-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->factor:D

    goto :goto_253

    .line 201
    :cond_2b0
    const-wide/high16 v8, 0x4014000000000000L    # 5.0

    mul-double/2addr v4, v8

    cmpl-double v2, v2, v4

    if-gez v2, :cond_2bd

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    cmpl-double v2, v6, v2

    if-ltz v2, :cond_253

    .line 202
    :cond_2bd
    const-wide v2, 0x3feb333333333333L    # 0.85

    iput-wide v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->factor:D

    .line 203
    const/4 v2, 0x1

    iput-boolean v2, v10, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;->water:Z

    goto :goto_253

    :cond_2c8
    move-wide v6, v8

    goto/16 :goto_145
.end method

.method public static readyNorm(D[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;
    .registers 13

    .prologue
    .line 882
    const/4 v0, 0x6

    new-array v1, v0, [D

    fill-array-data v1, :array_18

    .line 883
    const/4 v0, 0x5

    new-array v2, v0, [I

    fill-array-data v2, :array_34

    const-string v6, ""

    const/4 v7, 0x0

    const-string v8, "XEMS"

    move-object v3, p2

    move-wide v4, p0

    invoke-static/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    return-object v0

    .line 882
    :array_18
    .array-data 8
        0x0
        0x4044000000000000L    # 40.0
        0x404e000000000000L    # 60.0
        0x4054000000000000L    # 80.0
        0x4056800000000000L    # 90.0
        0x4059000000000000L    # 100.0
    .end array-data

    .line 883
    :array_34
    .array-data 4
        -0x10bbbc
        -0x68cea
        -0xa61f5
        -0xdd3aa2
        -0xdd3aa2
    .end array-data
.end method

.method public static visceralNorm(D[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;
    .registers 13

    .prologue
    .line 864
    const/4 v0, 0x6

    new-array v1, v0, [D

    fill-array-data v1, :array_18

    .line 865
    const/4 v0, 0x5

    new-array v2, v0, [I

    fill-array-data v2, :array_34

    const-string v6, ""

    const/4 v7, 0x0

    const-string v8, "WLA25 / Fitdays"

    move-object v3, p2

    move-wide v4, p0

    invoke-static/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    return-object v0

    .line 864
    :array_18
    .array-data 8
        0x0
        0x4000000000000000L    # 2.0
        0x4010000000000000L    # 4.0
        0x4024000000000000L    # 10.0
        0x402e000000000000L    # 15.0
        0x4035000000000000L    # 21.0
    .end array-data

    .line 865
    :array_34
    .array-data 4
        -0xef467f
        -0xdd3aa2
        -0xdd3aa2
        -0xa61f5
        -0x10bbbc
    .end array-data
.end method

.method public static waterNorm(Lorg/json/JSONObject;Z[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;
    .registers 15

    .prologue
    const/4 v7, 0x1

    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    const/4 v6, 0x6

    .line 831
    if-eqz p0, :cond_30

    const-string v0, "water"

    invoke-virtual {p0, v0, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    move-wide v10, v0

    .line 832
    :goto_d
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->ecwPct(Lorg/json/JSONObject;)D

    move-result-wide v2

    .line 834
    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_1d

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 835
    :cond_1d
    if-eqz p1, :cond_32

    new-array v1, v6, [D

    fill-array-data v1, :array_56

    .line 836
    :goto_24
    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->WATER:[I

    const-string v6, " %"

    const-string v8, "Wang 1999 \u00b7 \u0431\u0435\u0437 \u0440\u0430\u0437\u0434\u0435\u043b\u044f\u043d\u0435 \u043d\u0430 \u0432\u043e\u0434\u0430\u0442\u0430"

    move-object v3, p2

    invoke-static/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    .line 843
    :goto_2f
    return-object v0

    :cond_30
    move-wide v10, v4

    .line 831
    goto :goto_d

    .line 835
    :cond_32
    new-array v1, v6, [D

    fill-array-data v1, :array_72

    goto :goto_24

    .line 839
    :cond_38
    new-array v1, v6, [D

    .line 840
    const/4 v0, 0x0

    :goto_3b
    if-ge v0, v6, :cond_48

    .line 841
    sget-object v4, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ECW_EDGES:[D

    aget-wide v4, v4, v0

    mul-double/2addr v4, v10

    div-double/2addr v4, v2

    aput-wide v4, v1, v0

    .line 840
    add-int/lit8 v0, v0, 0x1

    goto :goto_3b

    .line 843
    :cond_48
    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->WATER:[I

    const-string v6, " %"

    const-string v8, "Hanai \u00b7 InBody 36\u201339 % \u0438\u0437\u0432\u044a\u043d\u043a\u043b\u0435\u0442\u044a\u0447\u043d\u0430"

    move-object v3, p2

    move-wide v4, v10

    invoke-static/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    goto :goto_2f

    .line 835
    nop

    :array_56
    .array-data 8
        0x4041800000000000L    # 35.0
        0x4046800000000000L    # 45.0
        0x4049000000000000L    # 50.0
        0x4050400000000000L    # 65.0
        0x4051800000000000L    # 70.0
        0x4054000000000000L    # 80.0
    .end array-data

    :array_72
    .array-data 8
        0x403e000000000000L    # 30.0
        0x4044000000000000L    # 40.0
        0x4046800000000000L    # 45.0
        0x404e000000000000L    # 60.0
        0x4050400000000000L    # 65.0
        0x4052c00000000000L    # 75.0
    .end array-data
.end method

.method public static weakFocus(Lorg/json/JSONObject;ZI)Ljava/lang/String;
    .registers 13

    .prologue
    .line 408
    invoke-static {p0, p1, p2}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->muscleOfNormal(Lorg/json/JSONObject;ZI)[D

    move-result-object v6

    .line 409
    const/4 v4, -0x1

    .line 410
    const-wide/16 v2, 0x0

    .line 411
    const/4 v5, 0x0

    :goto_8
    const/4 v0, 0x5

    if-ge v5, v0, :cond_30

    .line 414
    if-nez v5, :cond_2a

    const-wide v0, 0x4055400000000000L    # 85.0

    .line 415
    :goto_12
    aget-wide v8, v6, v5

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v7

    if-nez v7, :cond_45

    aget-wide v8, v6, v5

    sub-double v8, v0, v8

    cmpl-double v7, v8, v2

    if-lez v7, :cond_45

    .line 416
    aget-wide v2, v6, v5

    sub-double/2addr v0, v2

    move v4, v5

    .line 411
    :goto_26
    add-int/lit8 v5, v5, 0x1

    move-wide v2, v0

    goto :goto_8

    .line 414
    :cond_2a
    const-wide v0, 0x4056800000000000L    # 90.0

    goto :goto_12

    .line 420
    :cond_30
    if-gez v4, :cond_34

    .line 421
    const/4 v0, 0x0

    .line 423
    :goto_33
    return-object v0

    :cond_34
    if-nez v4, :cond_39

    const-string v0, "abs"

    goto :goto_33

    .line 424
    :cond_39
    const/4 v0, 0x1

    if-eq v4, v0, :cond_3f

    const/4 v0, 0x2

    if-ne v4, v0, :cond_42

    :cond_3f
    const-string v0, "arms"

    goto :goto_33

    :cond_42
    const-string v0, "legs"

    goto :goto_33

    :cond_45
    move-wide v0, v2

    goto :goto_26
.end method

.method static zFat(DZI)D
    .registers 10

    .prologue
    .line 681
    if-eqz p2, :cond_2c

    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->FMI_M_P25:[D

    :goto_4
    invoke-static {v0, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->atAge([DI)D

    move-result-wide v2

    if-eqz p2, :cond_2f

    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->FMI_M_P50:[D

    :goto_c
    invoke-static {v0, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->atAge([DI)D

    move-result-wide v4

    .line 682
    if-eqz p2, :cond_32

    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->FMI_M_P75:[D

    :goto_14
    invoke-static {v0, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->atAge([DI)D

    move-result-wide v0

    .line 683
    div-double v4, p0, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->log(D)D

    move-result-wide v4

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide v2, 0x3ff595810624dd2fL    # 1.349

    div-double/2addr v0, v2

    div-double v0, v4, v0

    return-wide v0

    .line 681
    :cond_2c
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->FMI_F_P25:[D

    goto :goto_4

    :cond_2f
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->FMI_F_P50:[D

    goto :goto_c

    .line 682
    :cond_32
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->FMI_F_P75:[D

    goto :goto_14
.end method

.method static zHeart(DZI)D
    .registers 16

    .prologue
    const/4 v2, 0x2

    const/4 v1, 0x1

    .line 648
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_17

    const-wide v4, 0x4041800000000000L    # 35.0

    cmpg-double v0, p0, v4

    if-ltz v0, :cond_17

    const-wide/high16 v4, 0x405e000000000000L    # 120.0

    cmpl-double v0, p0, v4

    if-lez v0, :cond_1a

    .line 649
    :cond_17
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 658
    :goto_19
    return-wide v0

    .line 651
    :cond_1a
    if-eqz p2, :cond_8b

    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_M_P25:[D

    move-object v4, v0

    :goto_1f
    if-eqz p2, :cond_8f

    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_M_P50:[D

    move-object v3, v0

    .line 652
    :goto_24
    if-eqz p2, :cond_93

    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_M_P75:[D

    .line 653
    :goto_28
    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_AGES:[D

    const/4 v6, 0x0

    aget-wide v6, v5, v6

    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_AGES:[D

    aget-wide v8, v5, v2

    int-to-double v10, p3

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->min(DD)D

    move-result-wide v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    .line 654
    sget-object v5, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_AGES:[D

    aget-wide v8, v5, v1

    cmpg-double v5, v6, v8

    if-gtz v5, :cond_96

    .line 655
    :goto_42
    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_AGES:[D

    add-int/lit8 v5, v1, -0x1

    aget-wide v8, v2, v5

    sub-double/2addr v6, v8

    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_AGES:[D

    aget-wide v8, v2, v1

    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_AGES:[D

    add-int/lit8 v5, v1, -0x1

    aget-wide v10, v2, v5

    sub-double/2addr v8, v10

    div-double/2addr v6, v8

    .line 656
    add-int/lit8 v2, v1, -0x1

    aget-wide v8, v4, v2

    aget-wide v10, v4, v1

    add-int/lit8 v2, v1, -0x1

    aget-wide v4, v4, v2

    sub-double v4, v10, v4

    mul-double/2addr v4, v6

    add-double/2addr v4, v8

    add-int/lit8 v2, v1, -0x1

    aget-wide v8, v3, v2

    aget-wide v10, v3, v1

    add-int/lit8 v2, v1, -0x1

    aget-wide v2, v3, v2

    sub-double v2, v10, v2

    mul-double/2addr v2, v6

    add-double/2addr v2, v8

    .line 657
    add-int/lit8 v8, v1, -0x1

    aget-wide v8, v0, v8

    aget-wide v10, v0, v1

    add-int/lit8 v1, v1, -0x1

    aget-wide v0, v0, v1

    sub-double v0, v10, v0

    mul-double/2addr v0, v6

    add-double/2addr v0, v8

    .line 658
    sub-double v2, p0, v2

    sub-double/2addr v0, v4

    const-wide v4, 0x3ff595810624dd2fL    # 1.349

    div-double/2addr v0, v4

    div-double v0, v2, v0

    goto :goto_19

    .line 651
    :cond_8b
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_F_P25:[D

    move-object v4, v0

    goto :goto_1f

    :cond_8f
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_F_P50:[D

    move-object v3, v0

    goto :goto_24

    .line 652
    :cond_93
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->RHR_F_P75:[D

    goto :goto_28

    :cond_96
    move v1, v2

    .line 654
    goto :goto_42
.end method

.method static zMuscle(DZI)D
    .registers 10

    .prologue
    .line 671
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_c

    const-wide/16 v0, 0x0

    cmpg-double v0, p0, v0

    if-gtz v0, :cond_f

    .line 672
    :cond_c
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 676
    :goto_e
    return-wide v0

    .line 674
    :cond_f
    if-eqz p2, :cond_33

    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ALMI_M_P25:[D

    :goto_13
    invoke-static {v0, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->atAge([DI)D

    move-result-wide v2

    if-eqz p2, :cond_36

    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ALMI_M_P50:[D

    :goto_1b
    invoke-static {v0, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->atAge([DI)D

    move-result-wide v4

    .line 675
    if-eqz p2, :cond_39

    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ALMI_M_P75:[D

    :goto_23
    invoke-static {v0, p3}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->atAge([DI)D

    move-result-wide v0

    .line 676
    sub-double v4, p0, v4

    sub-double/2addr v0, v2

    const-wide v2, 0x3ff595810624dd2fL    # 1.349

    div-double/2addr v0, v2

    div-double v0, v4, v0

    goto :goto_e

    .line 674
    :cond_33
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ALMI_F_P25:[D

    goto :goto_13

    :cond_36
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ALMI_F_P50:[D

    goto :goto_1b

    .line 675
    :cond_39
    sget-object v0, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->ALMI_F_P75:[D

    goto :goto_23
.end method

.method public static zoneNorm(D[Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;
    .registers 13

    .prologue
    .line 876
    const/4 v0, 0x6

    new-array v1, v0, [D

    fill-array-data v1, :array_14

    .line 877
    sget-object v2, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->MORE:[I

    const-string v6, " %"

    const/4 v7, 0x0

    const-string v8, "WLA25 / Fitdays segment standard"

    move-object v3, p2

    move-wide v4, p0

    invoke-static/range {v1 .. v8}, Lcom/isaigu/gymapp/wearable/scale/ScaleInsight;->norm([D[I[Ljava/lang/String;DLjava/lang/String;ILjava/lang/String;)Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Norm;

    move-result-object v0

    return-object v0

    .line 876
    :array_14
    .array-data 8
        0x404e000000000000L    # 60.0
        0x4054000000000000L    # 80.0
        0x4056800000000000L    # 90.0
        0x405b800000000000L    # 110.0
        0x405e000000000000L    # 120.0
        0x4062c00000000000L    # 150.0
    .end array-data
.end method
