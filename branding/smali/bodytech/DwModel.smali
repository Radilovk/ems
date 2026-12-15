.class public final Lcom/isaigu/gymapp/bodytech/DwModel;
.super Ljava/lang/Object;
.source "DwModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/bodytech/DwModel$Kind;,
        Lcom/isaigu/gymapp/bodytech/DwModel$Ph;,
        Lcom/isaigu/gymapp/bodytech/DwModel$Program;
    }
.end annotation


# static fields
.field public static final ABS:I = 0x0

.field private static final ALL:[Z

.field public static final BLOCK_RAMP:F = 1.0f

.field public static final BLOCK_S:F = 6.0f

.field public static final CALM:I = 0x8

.field public static final CONTRA:Ljava/lang/String; = "\u041f\u0435\u0439\u0441\u043c\u0435\u0439\u043a\u044a\u0440, \u0434\u0435\u0444\u0438\u0431\u0440\u0438\u043b\u0430\u0442\u043e\u0440 \u0438\u043b\u0438 \u0434\u0440\u0443\u0433 \u0438\u043c\u043f\u043b\u0430\u043d\u0442\u0438\u0440\u0430\u043d \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u043d\u0435\u043d \u0443\u0440\u0435\u0434\n\u0411\u0440\u0435\u043c\u0435\u043d\u043d\u043e\u0441\u0442\n\u0415\u043f\u0438\u043b\u0435\u043f\u0441\u0438\u044f\n\u0422\u0440\u043e\u043c\u0431\u043e\u0437\u0430 \u0441\u0435\u0433\u0430 \u0438\u043b\u0438 \u0432 \u043c\u0438\u043d\u0430\u043b\u043e\u0442\u043e (\u043a\u0440\u0430\u043a\u0430\u0442\u0430)\n\u0410\u043a\u0442\u0438\u0432\u043d\u043e \u043e\u043d\u043a\u043e\u043b\u043e\u0433\u0438\u0447\u043d\u043e \u0437\u0430\u0431\u043e\u043b\u044f\u0432\u0430\u043d\u0435\n\u0422\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u0430, \u043e\u0441\u0442\u0440\u043e \u0432\u044a\u0437\u043f\u0430\u043b\u0435\u043d\u0438\u0435 \u0438\u043b\u0438 \u0438\u043d\u0444\u0435\u043a\u0446\u0438\u044f\n\u041c\u0435\u0442\u0430\u043b\u0435\u043d \u0438\u043c\u043f\u043b\u0430\u043d\u0442 \u0432 \u0437\u043e\u043d\u0430\u0442\u0430 \u043d\u0430 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438\u0442\u0435\n\u0420\u0430\u043d\u0430, \u0435\u043a\u0437\u0435\u043c\u0430, \u0438\u0437\u0433\u0430\u0440\u044f\u043d\u0435 \u0438\u043b\u0438 \u043f\u0440\u044f\u0441\u043d\u0430 \u043e\u043f\u0435\u0440\u0430\u0446\u0438\u044f \u0432 \u0437\u043e\u043d\u0430\u0442\u0430\n\u041d\u0435\u043a\u043e\u043d\u0442\u0440\u043e\u043b\u0438\u0440\u0430\u043d\u043e \u0432\u0438\u0441\u043e\u043a\u043e \u043a\u0440\u044a\u0432\u043d\u043e \u0438\u043b\u0438 \u0441\u044a\u0440\u0434\u0435\u0447\u043d\u043e \u0437\u0430\u0431\u043e\u043b\u044f\u0432\u0430\u043d\u0435\n\u041d\u0430\u0440\u0443\u0448\u0435\u043d\u0430 \u0447\u0443\u0432\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u043d\u043e\u0441\u0442 \u043d\u0430 \u043a\u043e\u0436\u0430\u0442\u0430 \u0432 \u0437\u043e\u043d\u0430\u0442\u0430"

.field public static final CONTRA_DAYS:I = 0x5a

.field public static final COUNTS_FROM:F = 0.6f

.field public static final C_CALM:I = -0x401601

.field public static final C_FIRM:I = -0xff5111

.field public static final C_LIFT:I = -0x29e074

.field public static final C_MICRO:I = -0x746301

.field public static final C_PELVIC:I = -0x4a9401

.field public static final C_PUMP:I = -0xd22b41

.field public static final C_WAKE:I = -0xa13701

.field public static final C_WAVE:I = -0xe62c3b

.field public static final FIRM:I = 0x1

.field public static final GAP_S:F = 0.5f

.field public static final GLUTES:I = 0x1

.field public static final G_CORE:I = 0x6

.field public static final G_DRAIN:I = 0x2

.field public static final G_FLAT:I = 0x7

.field public static final G_LIFT:I = 0x0

.field public static final G_MAMA:I = 0x5

.field public static final G_RENEW:I = 0x4

.field public static final G_SHAPE:I = 0x1

.field public static final G_SMOOTH:I = 0x3

.field public static final HOLD:I = 0x6

.field public static final KIND:[Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

.field public static final KINDS:I = 0x9

.field public static final LIFT:I = 0x2

.field public static final MAX_LEVEL:I = 0x63

.field public static final MICRO:I = 0x5

.field public static final PP_CS_WEEKS:I = 0xc

.field public static final PP_WEEKS:I = 0x6

.field public static final PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

.field public static final PUMP:I = 0x4

.field public static final QUICK:I = 0x7

.field public static final SEX_ANY:I = 0x0

.field public static final SEX_FEMALE:I = 0x1

.field public static final SINE:I = 0x1

.field public static final SQUARE:I = 0x0

.field public static final STEADY:I = 0x2

.field public static final THIGHS:I = 0x2

.field public static final TOGETHER:I = 0x0

.field public static final WAKE:I = 0x0

.field public static final WAVE:I = 0x3

.field public static final WAVE_ORDER:[I

.field public static final WAVE_REST:F = 4.5f

.field public static final WAVE_UP:I = 0x1

.field public static final ZONE:[Ljava/lang/String;

.field public static final ZONES:I = 0x3

.field static final ZONE_SLIDERS:[[I


# direct methods
.method static constructor <clinit>()V
    .registers 24

    .prologue
    .line 20
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "\u041a\u043e\u0440\u0435\u043c"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "\u0421\u0435\u0434\u0430\u043b\u0438\u0449\u0435"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "\u0411\u0435\u0434\u0440\u0430"

    aput-object v3, v1, v2

    sput-object v1, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    .line 22
    const/4 v1, 0x3

    new-array v1, v1, [[I

    const/4 v2, 0x0

    const/4 v3, 0x1

    new-array v3, v3, [I

    const/4 v4, 0x0

    const/4 v5, 0x1

    aput v5, v3, v4

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const/4 v3, 0x1

    new-array v3, v3, [I

    const/4 v4, 0x0

    const/16 v5, 0x8

    aput v5, v3, v4

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const/4 v3, 0x3

    new-array v3, v3, [I

    fill-array-data v3, :array_53c

    aput-object v3, v1, v2

    sput-object v1, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE_SLIDERS:[[I

    .line 24
    const/4 v1, 0x3

    new-array v1, v1, [I

    fill-array-data v1, :array_546

    sput-object v1, Lcom/isaigu/gymapp/bodytech/DwModel;->WAVE_ORDER:[I

    .line 130
    const/16 v1, 0x9

    new-array v0, v1, [Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    const/4 v2, 0x0

    const-string v3, "\u0421\u044a\u0431\u0443\u0436\u0434\u0430\u043d\u0435"

    const-string v4, "\u041b\u0435\u043a\u043e \u0440\u0438\u0442\u043c\u0438\u0447\u043d\u043e \u043f\u043e\u0442\u0440\u0435\u043f\u0432\u0430\u043d\u0435 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0430 \u2014 \u043f\u0440\u0438\u044f\u0442\u043d\u043e, \u0431\u0435\u0437 \u0431\u043e\u043b\u043a\u0430."

    const-string v5, "\u0420\u0438\u0442\u043c\u0438\u0447\u043d\u0438 \u0435\u0434\u0438\u043d\u0438\u0447\u043d\u0438 \u043f\u043e\u0442\u0440\u0435\u043f\u0432\u0430\u043d\u0438\u044f (6 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430) \u0437\u0430\u0442\u043e\u043f\u043b\u044f\u0442 \u043c\u0443\u0441\u043a\u0443\u043b\u0430 \u0438 \u043e\u0442\u0432\u0430\u0440\u044f\u0442 \u043a\u0440\u044a\u0432\u043e\u0442\u043e\u043a\u0430; \u043a\u043e\u0436\u0430\u0442\u0430 \u043f\u043e\u0434 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438\u0442\u0435 \u0441\u0435 \u043d\u0430\u0432\u043b\u0430\u0436\u043d\u044f\u0432\u0430 \u0438 \u043f\u0440\u043e\u043f\u0443\u0441\u043a\u0430 \u0442\u043e\u043a\u0430 \u043f\u043e-\u0440\u0430\u0432\u043d\u043e. \u041f\u043e\u0434\u0433\u043e\u0442\u0432\u044f \u0437\u0430 \u0434\u044a\u043b\u0431\u043e\u043a\u0430\u0442\u0430 \u0440\u0430\u0431\u043e\u0442\u0430."

    const/16 v6, 0x3e8

    const/16 v7, 0x1f4

    const/4 v8, 0x6

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/high16 v12, 0x40800000    # 4.0f

    const/4 v13, 0x2

    const/4 v14, 0x6

    const v15, -0xa13701

    const/16 v16, 0x0

    invoke-direct/range {v1 .. v16}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFFFIIIZ)V

    aput-object v1, v17, v18

    const/16 v18, 0x1

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    const/4 v2, 0x1

    const-string v3, "\u0421\u0442\u044f\u0433\u0430\u043d\u0435"

    const-string v4, "\u042f\u0441\u043d\u043e \u0441\u0442\u044f\u0433\u0430\u043d\u0435 \u0438 \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u043d\u0435 \u0432 \u0440\u0438\u0442\u044a\u043c \u2014 \u0441\u0438\u043b\u043d\u043e, \u043d\u043e \u0441\u043f\u043e\u043a\u043e\u0439\u043d\u043e."

    const-string v5, "1 kHz \u043d\u0430 \u043f\u0430\u043a\u0435\u0442\u0438 \u043f\u043e 2 ms (Aussie, \u043e\u043f\u0442\u0438\u043c\u0443\u043c\u044a\u0442 \u043d\u0430 \u043a\u043e\u043c\u0444\u043e\u0440\u0442\u0430 \u043f\u0440\u0438 Ward): \u043f\u043b\u044a\u0442\u043d\u043e, \u0433\u043b\u0430\u0434\u043a\u043e \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435 \u043f\u043e 4 \u0441 \u043d\u0430 \u0437\u043e\u043d\u0430, \u0437\u043e\u043d\u0438\u0442\u0435 \u0441\u0435 \u0440\u0435\u0434\u0443\u0432\u0430\u0442 \u2014 \u043c\u043d\u043e\u0433\u043e \u043f\u043e\u0432\u0442\u043e\u0440\u0435\u043d\u0438\u044f, \u0442\u043e\u043d\u0443\u0441 \u0438 \u0438\u0437\u0434\u0440\u044a\u0436\u043b\u0438\u0432\u043e\u0441\u0442 \u043d\u0430 \u0432\u043b\u0430\u043a\u043d\u0430\u0442\u0430 (\u0442\u0438\u043f IIa), \u043f\u043e\u0432\u0442\u0430\u0440\u044f\u0449\u043e \u0441\u0435 \u043e\u043f\u044a\u0432\u0430\u043d\u0435 \u043d\u0430 \u0444\u0430\u0441\u0446\u0438\u044f\u0442\u0430 \u0438 \u043a\u043e\u0436\u0430\u0442\u0430 \u043d\u0430\u0434 \u043c\u0443\u0441\u043a\u0443\u043b\u0430."

    const/16 v6, 0x3e8

    const/16 v7, 0x1f4

    const/16 v8, 0x32

    const/4 v9, 0x2

    const/high16 v10, 0x40800000    # 4.0f

    const/high16 v11, 0x40800000    # 4.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    const/16 v14, 0x8

    const v15, -0xff5111

    const/16 v16, 0x0

    invoke-direct/range {v1 .. v16}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFFFIIIZ)V

    aput-object v1, v17, v18

    const/16 v18, 0x2

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    const/4 v2, 0x2

    const-string v3, "\u041b\u0438\u0444\u0442"

    const-string v4, "\u0414\u044a\u043b\u0431\u043e\u043a\u043e, \u0441\u0438\u043b\u043d\u043e \u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u043e \u0441\u0442\u044f\u0433\u0430\u043d\u0435 \u2014 \u043d\u0430\u0439-\u043c\u043d\u043e\u0433\u043e, \u043a\u043e\u043b\u043a\u043e\u0442\u043e \u0441\u0435 \u0442\u044a\u0440\u043f\u0438 \u0441\u043f\u043e\u043a\u043e\u0439\u043d\u043e."

    const-string v5, "1 kHz \u043d\u0430 \u043f\u0430\u043a\u0435\u0442\u0438 \u043f\u043e 4 ms (Aussie, \u043d\u0430\u0439-\u0433\u043e\u043b\u044f\u043c\u0430\u0442\u0430 \u0441\u0438\u043b\u0430 \u043f\u0440\u0438 Ward), 50 \u043f\u0430\u043a\u0435\u0442\u0430 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430 \u2014 \u043f\u044a\u043b\u043d\u043e (\u0442\u0435\u0442\u0430\u043d\u0438\u0447\u043d\u043e) \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435. \u0422\u043e\u043a\u044a\u0442 \u0432\u043a\u043b\u044e\u0447\u0432\u0430 \u0438 \u0431\u044a\u0440\u0437\u0438\u0442\u0435 \u0432\u043b\u0430\u043a\u043d\u0430 \u0442\u0438\u043f II \u043e\u0442 \u043f\u044a\u0440\u0432\u0430\u0442\u0430 \u0441\u0435\u043a\u0443\u043d\u0434\u0430, \u0431\u0435\u0437 \u0442\u0435\u0436\u0435\u0441\u0442 \u0437\u0430 \u0441\u0442\u0430\u0432\u0438\u0442\u0435 \u2014 \u0442\u0435 \u0434\u0430\u0432\u0430\u0442 \u043f\u043b\u044a\u0442\u043d\u043e\u0441\u0442\u0442\u0430 \u0438 \u0444\u043e\u0440\u043c\u0430\u0442\u0430 \u0438 \u043f\u044a\u0440\u0432\u0438 \u043d\u0430\u043c\u0430\u043b\u044f\u0432\u0430\u0442 \u0441 \u0432\u044a\u0437\u0440\u0430\u0441\u0442\u0442\u0430. 6 \u0441 \u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0435 \u043d\u0430 \u0437\u043e\u043d\u0430, \u043f\u043e\u0441\u043b\u0435 \u0441\u043b\u0435\u0434\u0432\u0430\u0449\u0430\u0442\u0430 \u2014 \u0432\u0441\u044f\u043a\u0430 \u043f\u043e\u0447\u0438\u0432\u0430 \u043f\u043e\u043d\u0435 12 \u0441: \u0432\u043b\u0430\u043a\u043d\u0430\u0442\u0430 \u0441\u0435 \u0432\u044a\u0437\u0441\u0442\u0430\u043d\u043e\u0432\u044f\u0432\u0430\u0442 \u0438 \u0432\u0441\u044f\u043a\u043e \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435 \u0435 \u043f\u044a\u043b\u043d\u043e."

    const/16 v6, 0x3e8

    const/16 v7, 0x1f4

    const/16 v8, 0x32

    const/4 v9, 0x4

    const/high16 v10, 0x40c00000    # 6.0f

    const/high16 v11, 0x41400000    # 12.0f

    const/high16 v12, 0x3fc00000    # 1.5f

    const/4 v13, 0x0

    const/16 v14, 0x8

    const v15, -0x29e074

    const/16 v16, 0x0

    invoke-direct/range {v1 .. v16}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFFFIIIZ)V

    aput-object v1, v17, v18

    const/16 v18, 0x3

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    const/4 v2, 0x3

    const-string v3, "\u0412\u044a\u043b\u043d\u0430"

    const-string v4, "\u0421\u0442\u044f\u0433\u0430\u043d\u0435, \u043a\u043e\u0435\u0442\u043e \u0442\u0440\u044a\u0433\u0432\u0430 \u043e\u0442 \u0431\u0435\u0434\u0440\u0430\u0442\u0430 \u0438 \u0441\u0435 \u043a\u0430\u0447\u0432\u0430 \u043a\u044a\u043c \u043a\u043e\u0440\u0435\u043c\u0430 \u2014 \u043a\u0430\u0442\u043e \u0432\u044a\u043b\u043d\u0430."

    const-string v5, "\u0417\u043e\u043d\u0438\u0442\u0435 \u0441\u0435 \u0441\u0442\u044f\u0433\u0430\u0442 \u0435\u0434\u043d\u0430 \u0441\u043b\u0435\u0434 \u0434\u0440\u0443\u0433\u0430 \u043e\u0442 \u043a\u043e\u043b\u044f\u043d\u043e\u0442\u043e \u043d\u0430\u0433\u043e\u0440\u0435: \u0431\u0435\u0434\u0440\u0430 \u2192 \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435 \u2192 \u043a\u043e\u0440\u0435\u043c, \u043f\u043e\u0441\u043b\u0435 \u043f\u043e\u0447\u0438\u0432\u043a\u0430. \u0412\u0441\u044f\u043a\u043e \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435 \u043f\u0440\u0438\u0442\u0438\u0441\u043a\u0430 \u0432\u0435\u043d\u0438\u0442\u0435 \u0438 \u043b\u0438\u043c\u0444\u043d\u0438\u0442\u0435 \u0441\u044a\u0434\u043e\u0432\u0435 \u0438 \u0433\u0438 \u0438\u0437\u043f\u0440\u0430\u0437\u0432\u0430 \u043d\u0430\u0433\u043e\u0440\u0435, \u0432\u0441\u044f\u043a\u043e \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u043d\u0435 \u0433\u0438 \u043f\u044a\u043b\u043d\u0438 \u043e\u0442\u043d\u043e\u0432\u043e \u2014 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u043f\u043e\u043c\u043f\u0430 \u0432 \u043f\u043e\u0441\u043e\u043a\u0430\u0442\u0430 \u043d\u0430 \u043e\u0442\u0442\u043e\u043a\u0430 (\u043a\u0430\u0442\u043e \u043f\u0440\u0435\u0441\u043e\u0442\u0435\u0440\u0430\u043f\u0438\u044f, \u043d\u043e \u043e\u0442\u0432\u044a\u0442\u0440\u0435). 30 \u043f\u0430\u043a\u0435\u0442\u0430 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430 \u2014 \u0433\u043b\u0430\u0434\u043a\u043e, \u043f\u043e-\u043c\u0430\u043b\u043a\u043e \u0443\u043c\u043e\u0440\u044f\u0432\u0430\u0449\u043e \u0441\u0442\u044f\u0433\u0430\u043d\u0435."

    const/16 v6, 0x3e8

    const/16 v7, 0x1f4

    const/16 v8, 0x1e

    const/4 v9, 0x4

    const/high16 v10, 0x40600000    # 3.5f

    const/4 v11, 0x0

    const v12, 0x3f4ccccd    # 0.8f

    const/4 v13, 0x1

    const/16 v14, 0x8

    const v15, -0xe62c3b

    const/16 v16, 0x0

    invoke-direct/range {v1 .. v16}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFFFIIIZ)V

    aput-object v1, v17, v18

    const/16 v18, 0x4

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    const/4 v2, 0x4

    const-string v3, "\u041f\u043e\u043c\u043f\u0430"

    const-string v4, "\u0411\u0430\u0432\u043d\u0438 \u0440\u0438\u0442\u043c\u0438\u0447\u043d\u0438 \u043f\u043e\u0442\u0440\u0435\u043f\u0432\u0430\u043d\u0438\u044f, \u0434\u0432\u0430 \u043f\u044a\u0442\u0438 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430."

    const-string v5, "\u0415\u0434\u0438\u043d\u0438\u0447\u043d\u0438 \u043f\u043e\u0442\u0440\u0435\u043f\u0432\u0430\u043d\u0438\u044f 2 \u043f\u044a\u0442\u0438 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430: \u043a\u0440\u0430\u0442\u043a\u043e \u043f\u0440\u0438\u0442\u0438\u0441\u043a\u0430\u043d\u0435 \u043d\u0430 \u0432\u0435\u043d\u0438\u0442\u0435 \u0438 \u043b\u0438\u043c\u0444\u043d\u0438\u0442\u0435 \u0441\u044a\u0434\u043e\u0432\u0435 \u043f\u0440\u0438 \u043c\u043d\u043e\u0433\u043e \u043c\u0430\u043b\u043a\u0430 \u0443\u043c\u043e\u0440\u0430 \u2014 \u043d\u0430\u0439-\u0438\u043a\u043e\u043d\u043e\u043c\u0438\u0447\u043d\u0438\u044f\u0442 \u0440\u0438\u0442\u044a\u043c \u0437\u0430 \u043e\u0442\u0442\u043e\u043a\u0430 (\u0438\u0437\u0441\u043b\u0435\u0434\u0432\u0430\u043d\u0438\u044f\u0442\u0430 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430\u0442\u0430 \u043f\u043e\u043c\u043f\u0430 \u043d\u0430\u043c\u0438\u0440\u0430\u0442 1\u20132 Hz \u0437\u0430 \u0435\u0434\u043d\u0430\u043a\u0432\u043e \u0435\u0444\u0435\u043a\u0442\u0438\u0432\u043d\u0438 \u0438 \u043f\u043e-\u0443\u0434\u043e\u0431\u043d\u0438 \u043e\u0442 \u043f\u043e-\u0432\u0438\u0441\u043e\u043a\u0438\u0442\u0435 \u0447\u0435\u0441\u0442\u043e\u0442\u0438)."

    const/16 v6, 0x3e8

    const/16 v7, 0x1f4

    const/4 v8, 0x2

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/high16 v12, 0x40400000    # 3.0f

    const/4 v13, 0x2

    const/16 v14, 0x8

    const v15, -0xd22b41

    const/16 v16, 0x0

    invoke-direct/range {v1 .. v16}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFFFIIIZ)V

    aput-object v1, v17, v18

    const/16 v18, 0x5

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    const/4 v2, 0x5

    const-string v3, "\u041c\u0438\u043a\u0440\u043e\u043c\u0430\u0441\u0430\u0436"

    const-string v4, "\u0411\u044a\u0440\u0437\u043e, \u043f\u043b\u044a\u0442\u043d\u043e \u0442\u0440\u0435\u043f\u0442\u0435\u043d\u0435 \u043f\u043e\u0434 \u043a\u043e\u0436\u0430\u0442\u0430 \u2014 \u043a\u0430\u0442\u043e \u0432\u0438\u0431\u0440\u0430\u0446\u0438\u043e\u043d\u0435\u043d \u043c\u0430\u0441\u0430\u0436."

    const-string v5, "8 \u043f\u043e\u0442\u0440\u0435\u043f\u0432\u0430\u043d\u0438\u044f \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430: \u043d\u0430\u0439-\u0441\u0438\u043b\u043d\u043e\u0442\u043e \u0443\u0441\u0438\u043b\u0432\u0430\u043d\u0435 \u043d\u0430 \u043a\u0440\u044a\u0432\u043e\u0442\u043e\u043a\u0430 \u043e\u0442 \u0440\u0438\u0442\u043c\u0438\u0447\u043d\u0430 \u0441\u0442\u0438\u043c\u0443\u043b\u0430\u0446\u0438\u044f. \u0422\u044a\u043a\u0430\u043d\u0438\u0442\u0435 \u0441\u0435 \u0440\u0430\u0437\u0434\u0432\u0438\u0436\u0432\u0430\u0442 \u043e\u0442\u0432\u044a\u0442\u0440\u0435, \u043a\u043e\u0436\u0430\u0442\u0430 \u0441\u0435 \u0437\u0430\u0442\u043e\u043f\u043b\u044f; \u0444\u0438\u0431\u0440\u043e\u0431\u043b\u0430\u0441\u0442\u0438\u0442\u0435 \u043f\u043e\u043b\u0443\u0447\u0430\u0432\u0430\u0442 \u043c\u0435\u0445\u0430\u043d\u0438\u0447\u0435\u043d \u0441\u0442\u0438\u043c\u0443\u043b \u0438 \u043f\u043e\u0432\u0435\u0447\u0435 \u043a\u0440\u044a\u0432 \u2014 \u0443\u0441\u043b\u043e\u0432\u0438\u044f\u0442\u0430 \u0437\u0430 \u043e\u0431\u043d\u043e\u0432\u044f\u0432\u0430\u043d\u0435 \u043d\u0430 \u043a\u043e\u043b\u0430\u0433\u0435\u043d\u0430."

    const/16 v6, 0x3e8

    const/16 v7, 0x1f4

    const/16 v8, 0x8

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/high16 v12, 0x40400000    # 3.0f

    const/4 v13, 0x2

    const/4 v14, 0x7

    const v15, -0x746301

    const/16 v16, 0x0

    invoke-direct/range {v1 .. v16}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFFFIIIZ)V

    aput-object v1, v17, v18

    const/16 v18, 0x6

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    const/4 v2, 0x6

    const-string v3, "\u0422\u0430\u0437\u043e\u0432\u043e \u0434\u044a\u043d\u043e \u00b7 \u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0435"

    const-string v4, "\u0421\u0442\u044f\u0433\u0430\u043d\u0435 \u043e\u0442\u0434\u043e\u043b\u0443 \u0438 \u043d\u0430\u0432\u044a\u0442\u0440\u0435, \u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u043e. \u041a\u043b\u0438\u0435\u043d\u0442\u043a\u0430\u0442\u0430 \u0441\u0442\u044f\u0433\u0430 \u0437\u0430\u0435\u0434\u043d\u043e \u0441 \u0438\u043c\u043f\u0443\u043b\u0441\u0430."

    const-string v5, "20 \u043f\u0430\u043a\u0435\u0442\u0430 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430, 8 \u0441 \u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0435 / 10 \u0441 \u043f\u043e\u0447\u0438\u0432\u043a\u0430 \u2014 \u0440\u0438\u0442\u044a\u043c\u044a\u0442 \u043d\u0430 \u0431\u0430\u0432\u043d\u0438\u0442\u0435 \u0432\u043b\u0430\u043a\u043d\u0430, \u043a\u043e\u0438\u0442\u043e \u0441\u0430 ~70 % \u043e\u0442 \u0442\u0430\u0437\u043e\u0432\u043e\u0442\u043e \u0434\u044a\u043d\u043e. \u041a\u043e\u0440\u0435\u043c\u044a\u0442 \u0438\u043b\u0438 \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435\u0442\u043e (\u0440\u0435\u0434\u0443\u0432\u0430\u0442 \u0441\u0435) \u0441\u0435 \u0441\u0442\u044f\u0433\u0430 \u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u043d\u0430 \u0442\u0430\u0437\u043e\u0432\u043e\u0442\u043e \u0434\u044a\u043d\u043e \u0441\u0435 \u0432\u043a\u043b\u044e\u0447\u0432\u0430\u0442 \u0437\u0430\u0435\u0434\u043d\u043e \u0441 \u043d\u0435\u0433\u043e (\u043a\u043e-\u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u044f); \u0441\u044a\u0437\u043d\u0430\u0442\u0435\u043b\u043d\u043e\u0442\u043e \u0441\u0442\u044f\u0433\u0430\u043d\u0435 \u0432 \u0442\u0430\u043a\u0442 \u0441 \u0438\u043c\u043f\u0443\u043b\u0441\u0430 \u0435 \u043d\u0430\u0439-\u0435\u0444\u0435\u043a\u0442\u0438\u0432\u043d\u043e\u0442\u043e."

    const/16 v6, 0x3e8

    const/16 v7, 0x1f4

    const/16 v8, 0x14

    const/4 v9, 0x4

    const/high16 v10, 0x41000000    # 8.0f

    const/high16 v11, 0x41200000    # 10.0f

    const/high16 v12, 0x3fc00000    # 1.5f

    const/4 v13, 0x0

    const/4 v14, 0x6

    const v15, -0x4a9401

    const/16 v16, 0x1

    invoke-direct/range {v1 .. v16}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFFFIIIZ)V

    aput-object v1, v17, v18

    const/16 v18, 0x7

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    const/4 v2, 0x7

    const-string v3, "\u0422\u0430\u0437\u043e\u0432\u043e \u0434\u044a\u043d\u043e \u00b7 \u0431\u044a\u0440\u0437\u0438"

    const-string v4, "\u041a\u0440\u0430\u0442\u043a\u0438 \u0431\u044a\u0440\u0437\u0438 \u0441\u0442\u044f\u0433\u0430\u043d\u0438\u044f. \u041a\u043b\u0438\u0435\u043d\u0442\u043a\u0430\u0442\u0430 \u0441\u0442\u044f\u0433\u0430 \u0437\u0430\u0435\u0434\u043d\u043e \u0441 \u0432\u0441\u044f\u043a\u043e."

    const-string v5, "\u041a\u0440\u0430\u0442\u043a\u0438 \u043f\u044a\u043b\u043d\u0438 \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u044f (50 \u043f\u0430\u043a\u0435\u0442\u0430 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430, 3 \u0441 / 6 \u0441) \u0437\u0430 \u0431\u044a\u0440\u0437\u0438\u0442\u0435 \u0432\u043b\u0430\u043a\u043d\u0430 \u2014 \u0440\u0435\u0444\u043b\u0435\u043a\u0441\u043d\u043e\u0442\u043e \u0441\u0442\u044f\u0433\u0430\u043d\u0435 \u043f\u0440\u0438 \u043a\u0430\u0448\u043b\u0438\u0446\u0430, \u0441\u043c\u044f\u0445 \u0438 \u0432\u0434\u0438\u0433\u0430\u043d\u0435."

    const/16 v6, 0x3e8

    const/16 v7, 0x1f4

    const/16 v8, 0x32

    const/4 v9, 0x2

    const/high16 v10, 0x40400000    # 3.0f

    const/high16 v11, 0x40c00000    # 6.0f

    const/high16 v12, 0x3f000000    # 0.5f

    const/4 v13, 0x0

    const/4 v14, 0x6

    const v15, -0x4a9401

    const/16 v16, 0x1

    invoke-direct/range {v1 .. v16}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFFFIIIZ)V

    aput-object v1, v17, v18

    const/16 v18, 0x8

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    const/16 v2, 0x8

    const-string v3, "\u041e\u0442\u043f\u0443\u0441\u043a\u0430\u043d\u0435"

    const-string v4, "\u041c\u0435\u043a\u043e \u0438\u0437\u0442\u0440\u044a\u043f\u0432\u0430\u043d\u0435, \u0431\u0435\u0437 \u0434\u0432\u0438\u0436\u0435\u043d\u0438\u0435 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0430."

    const-string v5, "4 kHz (\u043d\u0430\u0439-\u043a\u043e\u043c\u0444\u043e\u0440\u0442\u043d\u0438\u044f\u0442 Aussie \u0442\u043e\u043a), 80 \u043f\u0430\u043a\u0435\u0442\u0430 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430, \u043f\u043e\u0434 \u043f\u0440\u0430\u0433\u0430 \u043d\u0430 \u0441\u0432\u0438\u0432\u0430\u043d\u0435: \u0441\u0435\u0442\u0438\u0432\u043d\u0438\u044f\u0442 \u0432\u0445\u043e\u0434 \u0443\u0441\u043f\u043e\u043a\u043e\u044f\u0432\u0430, \u043c\u0443\u0441\u043a\u0443\u043b\u044a\u0442 \u0441\u0435 \u043e\u0442\u043f\u0443\u0441\u043a\u0430, \u043a\u0440\u044a\u0432\u043e\u0442\u043e\u043a\u044a\u0442 \u043e\u0441\u0442\u0430\u0432\u0430 \u0432\u0438\u0441\u043e\u043a."

    const/16 v6, 0xfa0

    const/16 v7, 0x7d

    const/16 v8, 0x50

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/high16 v12, 0x40400000    # 3.0f

    const/4 v13, 0x2

    const/4 v14, 0x6

    const v15, -0x401601

    const/16 v16, 0x0

    invoke-direct/range {v1 .. v16}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFFFIIIZ)V

    aput-object v1, v17, v18

    sput-object v17, Lcom/isaigu/gymapp/bodytech/DwModel;->KIND:[Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    .line 311
    const/4 v1, 0x3

    new-array v1, v1, [Z

    fill-array-data v1, :array_550

    sput-object v1, Lcom/isaigu/gymapp/bodytech/DwModel;->ALL:[Z

    .line 316
    const/16 v1, 0x8

    new-array v0, v1, [Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    const-string v2, "lift"

    const-string v3, "\u041b\u0438\u0444\u0442 \u043d\u0430 \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435\u0442\u043e"

    const-string v4, "Lift"

    const-string v5, "\u041f\u043e\u0432\u0434\u0438\u0433\u043d\u0430\u0442\u043e, \u0441\u0442\u0435\u0433\u043d\u0430\u0442\u043e, \u0437\u0430\u043e\u0431\u043b\u0435\u043d\u043e \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435"

    const-string v6, "\u0423\u0432\u0438\u0441\u043d\u0430\u043b\u043e \u0438\u043b\u0438 \u201e\u043f\u043b\u043e\u0441\u043a\u043e\u201c \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435; \u0444\u043e\u0440\u043c\u0430 \u0431\u0435\u0437 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430."

    const v7, -0x29e074

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x1

    .line 320
    invoke-static {v9, v10, v11}, Lcom/isaigu/gymapp/bodytech/DwModel;->z(ZZZ)[Z

    move-result-object v9

    sget-object v10, Lcom/isaigu/gymapp/bodytech/DwModel;->ALL:[Z

    const/16 v11, 0xa

    const/16 v12, 0x30

    const-string v13, "2 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e"

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-string v16, "\u0414\u044a\u043b\u0431\u043e\u043a\u043e\u0442\u043e Aussie \u0441\u0442\u044f\u0433\u0430\u043d\u0435 \u043d\u0430\u0442\u043e\u0432\u0430\u0440\u0432\u0430 \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u043d\u0438\u0442\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u0441 \u043f\u044a\u043b\u043d\u0430 \u0441\u0438\u043b\u0430, \u0434\u043e\u043a\u0430\u0442\u043e \u043a\u043b\u0438\u0435\u043d\u0442\u044a\u0442 \u043b\u0435\u0436\u0438. \u0411\u044a\u0440\u0437\u0438\u0442\u0435 \u0432\u043b\u0430\u043a\u043d\u0430 \u0442\u0438\u043f II (\u0442\u0435 \u0434\u044a\u0440\u0436\u0430\u0442 \u043f\u043b\u044a\u0442\u043d\u043e\u0441\u0442\u0442\u0430 \u0438 \u0444\u043e\u0440\u043c\u0430\u0442\u0430 \u0438 \u043f\u044a\u0440\u0432\u0438 \u043d\u0430\u043c\u0430\u043b\u044f\u0432\u0430\u0442 \u0441\u043b\u0435\u0434 25 \u0433.) \u0441\u0435 \u0432\u043a\u043b\u044e\u0447\u0432\u0430\u0442 \u043e\u0449\u0435 \u043e\u0442 \u043f\u044a\u0440\u0432\u0438\u0442\u0435 \u043c\u0438\u043d\u0443\u0442\u0438. \u0420\u0438\u0442\u044a\u043c 6 \u0441 \u0440\u0430\u0431\u043e\u0442\u0430 / 12 \u0441 \u043f\u043e\u0447\u0438\u0432\u043a\u0430 \u2014 \u043f\u044a\u043b\u043d\u0438 \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u044f \u0431\u0435\u0437 \u0438\u0437\u0442\u043e\u0449\u0430\u0432\u0430\u043d\u0435. \u041d\u0430\u043a\u0440\u0430\u044f \u0432\u044a\u043b\u043d\u0430\u0442\u0430 \u0438\u0437\u0442\u0435\u0433\u043b\u044f \u043c\u0435\u0442\u0430\u0431\u043e\u043b\u0438\u0442\u0438\u0442\u0435 \u0438 \u0432\u043e\u0434\u0430\u0442\u0430, \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u043d\u0435\u0442\u043e \u0443\u0441\u043f\u043e\u043a\u043e\u044f\u0432\u0430."

    const-string v17, "\u041c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u0445\u0438\u043f\u0435\u0440\u0442\u0440\u043e\u0444\u0438\u044f \u043e\u0442 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0441\u0442\u0438\u043c\u0443\u043b\u0430\u0446\u0438\u044f: \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u0430 (\u043f\u043e\u0432\u0435\u0447\u0435 \u0441\u0438\u043d\u0442\u0435\u0437 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0435\u043d \u043f\u0440\u043e\u0442\u0435\u0438\u043d, \u043f\u043e-\u0433\u043e\u043b\u044f\u043c \u043d\u0430\u043f\u0440\u0435\u0447\u0435\u043d \u0441\u0440\u0435\u0437 \u043f\u0440\u0438 \u043a\u0443\u0440\u0441 6\u20138 \u0441\u0435\u0434\u043c\u0438\u0446\u0438). Aussie 1 kHz / 4 ms \u0434\u0430\u0432\u0430 \u043d\u0430\u0439-\u0433\u043e\u043b\u044f\u043c\u0430\u0442\u0430 \u0441\u0438\u043b\u0430 \u043e\u0442 kHz \u0442\u043e\u043a\u043e\u0432\u0435\u0442\u0435 (Ward); \u0441\u043f\u0440\u044f\u043c\u043e \u043e\u0431\u0438\u043a\u043d\u043e\u0432\u0435\u043d\u0438 \u0438\u043c\u043f\u0443\u043b\u0441\u0438 \u2014 \u0441\u0440\u0430\u0432\u043d\u0438\u043c\u043e. \u0412\u0438\u0434\u0438\u043c\u0438\u044f\u0442 \u043b\u0438\u0444\u0442 \u0438\u0434\u0432\u0430 \u043e\u0442 \u043f\u043e-\u043f\u043b\u044a\u0442\u043d\u0438\u044f \u043c\u0443\u0441\u043a\u0443\u043b; \u0440\u0435\u0437\u0443\u043b\u0442\u0430\u0442\u044a\u0442 \u0437\u0430\u0432\u0438\u0441\u0438 \u0438 \u043e\u0442 \u0445\u0440\u0430\u043d\u0435\u043d\u0435\u0442\u043e."

    const/16 v18, 0x5

    move/from16 v0, v18

    new-array v0, v0, [Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-object/from16 v18, v0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x3

    .line 331
    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x1

    const/16 v22, 0x1

    const/16 v23, 0x4

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x2

    const/16 v22, 0x2

    const/16 v23, 0xc

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x3

    const/16 v22, 0x3

    const/16 v23, 0x4

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x4

    const/16 v22, 0x8

    const/16 v23, 0x2

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    invoke-direct/range {v1 .. v18}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[Z[ZIILjava/lang/String;IZLjava/lang/String;Ljava/lang/String;[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;)V

    aput-object v1, v19, v20

    const/16 v20, 0x1

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    const-string v2, "shape"

    const-string v3, "\u041e\u0444\u043e\u0440\u043c\u044f\u043d\u0435 \u0438 \u0441\u0442\u044f\u0433\u0430\u043d\u0435"

    const-string v4, "Shape"

    const-string v5, "\u041f\u043e-\u0438\u0437\u0432\u0430\u044f\u043d\u0430 \u043b\u0438\u043d\u0438\u044f \u043d\u0430 \u0445\u0430\u043d\u0448\u0430, \u0431\u0435\u0434\u0440\u0430\u0442\u0430 \u0438 \u043a\u043e\u0440\u0435\u043c\u0430"

    const-string v6, "\u0424\u043e\u0440\u043c\u0430, \u0430 \u043d\u0435 \u043f\u0440\u043e\u0441\u0442\u043e \u043f\u043e-\u043c\u0430\u043b\u043a\u043e \u043a\u0438\u043b\u043e\u0433\u0440\u0430\u043c\u0438; \u0441\u0442\u044f\u0433\u0430\u043d\u0435 \u0441\u043b\u0435\u0434 \u043e\u0442\u0441\u043b\u0430\u0431\u0432\u0430\u043d\u0435."

    const v7, -0xff5111

    const/4 v8, 0x1

    sget-object v9, Lcom/isaigu/gymapp/bodytech/DwModel;->ALL:[Z

    sget-object v10, Lcom/isaigu/gymapp/bodytech/DwModel;->ALL:[Z

    const/16 v11, 0xa

    const/16 v12, 0x30

    const-string v13, "2 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e"

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-string v16, "\u0422\u0440\u0438\u0442\u0435 \u0437\u043e\u043d\u0438 \u0440\u0430\u0431\u043e\u0442\u044f\u0442 \u043d\u0430 \u0441\u043c\u0435\u043d\u0438, \u043e\u0442 \u043a\u043e\u043b\u044f\u043d\u043e\u0442\u043e \u043d\u0430\u0433\u043e\u0440\u0435: \u043f\u044a\u0440\u0432\u043e \u0441\u0442\u044f\u0433\u0430\u043d\u0435 \u0432 \u0440\u0438\u0442\u044a\u043c (\u0442\u043e\u043d\u0443\u0441, \u043f\u043b\u044a\u0442\u043d\u043e\u0441\u0442), \u043f\u043e\u0441\u043b\u0435 \u0441\u0438\u043b\u0435\u043d \u043b\u0438\u0444\u0442, \u043d\u0430\u043a\u0440\u0430\u044f \u0432\u044a\u043b\u043d\u0430 \u043e\u0442 \u043a\u043e\u043b\u044f\u043d\u043e\u0442\u043e \u043d\u0430\u0433\u043e\u0440\u0435. \u0421\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430 \u0435 \u043e\u0442\u0434\u0435\u043b\u043d\u0430 \u2014 \u0438\u0437\u0431\u0438\u0440\u0430\u0442\u0435\u043b\u043d\u043e \u0442\u043e\u0447\u043d\u043e \u0442\u0430\u043c, \u043a\u044a\u0434\u0435\u0442\u043e \u0442\u0440\u044f\u0431\u0432\u0430, \u0431\u0435\u0437 \u043e\u0431\u0435\u043c\u0430, \u043a\u043e\u0439\u0442\u043e \u0434\u0430\u0432\u0430 \u0442\u0435\u0436\u043a\u0430\u0442\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430 \u043d\u0430 \u0431\u0435\u0434\u0440\u0430\u0442\u0430."

    const-string v17, "\u0422\u043e\u043d\u0443\u0441 \u0438 \u0441\u0438\u043b\u0430 \u043e\u0442 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0441\u0442\u0438\u043c\u0443\u043b\u0430\u0446\u0438\u044f: \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u0438. \u041e\u0444\u043e\u0440\u043c\u044f\u043d\u0435\u0442\u043e \u0435 \u0440\u0435\u0437\u0443\u043b\u0442\u0430\u0442 \u043e\u0442 \u043f\u043e-\u043f\u043b\u044a\u0442\u043d\u0438\u044f \u043c\u0443\u0441\u043a\u0443\u043b \u0438 \u043f\u043e-\u043c\u0430\u043b\u043a\u043e \u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0430 \u0432\u043e\u0434\u0430; \u043c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u0441\u0435 \u0442\u043e\u043f\u044f\u0442 \u043e\u0442 \u043e\u0431\u0449\u0438\u044f \u0440\u0430\u0437\u0445\u043e\u0434 \u0438 \u0445\u0440\u0430\u043d\u0435\u043d\u0435\u0442\u043e, \u043d\u0435 \u043b\u043e\u043a\u0430\u043b\u043d\u043e."

    const/16 v18, 0x5

    move/from16 v0, v18

    new-array v0, v0, [Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-object/from16 v18, v0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x3

    .line 342
    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x1

    const/16 v22, 0x1

    const/16 v23, 0x8

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x2

    const/16 v22, 0x2

    const/16 v23, 0x8

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x3

    const/16 v22, 0x3

    const/16 v23, 0x4

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x4

    const/16 v22, 0x8

    const/16 v23, 0x2

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    invoke-direct/range {v1 .. v18}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[Z[ZIILjava/lang/String;IZLjava/lang/String;Ljava/lang/String;[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;)V

    aput-object v1, v19, v20

    const/16 v20, 0x2

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    const-string v2, "drain"

    const-string v3, "\u0414\u0440\u0435\u043d\u0430\u0436"

    const-string v4, "Drain"

    const-string v5, "\u041f\u043e-\u043f\u0440\u0438\u0431\u0440\u0430\u043d\u0438 \u043e\u0431\u0438\u043a\u043e\u043b\u043a\u0438, \u043b\u0435\u043a\u0438 \u043a\u0440\u0430\u043a\u0430"

    const-string v6, "\u0417\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0430 \u0432\u043e\u0434\u0430, \u0442\u0435\u0436\u043a\u0438 \u0438 \u043f\u043e\u0434\u0443\u0442\u0438 \u043a\u0440\u0430\u043a\u0430, \u0434\u044a\u043b\u0433\u043e \u0441\u0435\u0434\u0435\u043d\u0435 \u0438\u043b\u0438 \u0441\u0442\u043e\u0435\u043d\u0435."

    const v7, -0xe62c3b

    const/4 v8, 0x2

    sget-object v9, Lcom/isaigu/gymapp/bodytech/DwModel;->ALL:[Z

    sget-object v10, Lcom/isaigu/gymapp/bodytech/DwModel;->ALL:[Z

    const/16 v11, 0x8

    const/16 v12, 0x18

    const-string v13, "2\u20133 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e"

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-string v16, "\u041c\u0443\u0441\u043a\u0443\u043b\u043d\u0430\u0442\u0430 \u043f\u043e\u043c\u043f\u0430 \u043d\u0430 \u0446\u0435\u043b\u0438\u044f \u043a\u0440\u0430\u043a: \u0432\u044a\u043b\u043d\u0430 \u043e\u0442 \u043a\u043e\u043b\u044f\u043d\u043e\u0442\u043e \u043d\u0430\u0433\u043e\u0440\u0435 (\u0431\u0435\u0434\u0440\u0430 \u2192 \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435 \u2192 \u043a\u043e\u0440\u0435\u043c) \u0438 \u0431\u0430\u0432\u043d\u0438 \u0440\u0438\u0442\u043c\u0438\u0447\u043d\u0438 \u043f\u043e\u0442\u0440\u0435\u043f\u0432\u0430\u043d\u0438\u044f. \u0412\u0441\u044f\u043a\u043e \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435 \u043f\u0440\u0438\u0442\u0438\u0441\u043a\u0430 \u0432\u0435\u043d\u0438\u0442\u0435 \u0438 \u043b\u0438\u043c\u0444\u043d\u0438\u0442\u0435 \u0441\u044a\u0434\u043e\u0432\u0435 \u0438 \u0433\u0438 \u0438\u0437\u043f\u0440\u0430\u0437\u0432\u0430 \u043a\u044a\u043c \u0441\u044a\u0440\u0446\u0435\u0442\u043e; \u0440\u0430\u0431\u043e\u0442\u0438 \u043e\u0442\u0432\u044a\u0442\u0440\u0435, \u043a\u0430\u0442\u043e \u043f\u0440\u0435\u0441\u043e\u0442\u0435\u0440\u0430\u043f\u0438\u044f. \u041c\u0435\u043a\u0430, \u043f\u0440\u0438\u044f\u0442\u043d\u0430 \u2014 \u043f\u043e\u0434\u0445\u043e\u0434\u044f\u0449\u0430 \u0437\u0430 \u043d\u0430\u0447\u0430\u043b\u043e \u043d\u0430 \u043a\u0443\u0440\u0441. \u041a\u0440\u0430\u043a\u0430\u0442\u0430 \u043b\u0435\u043a\u043e \u043f\u043e\u0432\u0434\u0438\u0433\u043d\u0430\u0442\u0438; \u0432\u043e\u0434\u0430 \u0441\u043b\u0435\u0434 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430\u0442\u0430."

    const-string v17, "\u0415\u043b\u0435\u043a\u0442\u0440\u043e\u0441\u0442\u0438\u043c\u0443\u043b\u0430\u0446\u0438\u044f\u0442\u0430 \u0443\u0441\u0438\u043b\u0432\u0430 \u0432\u0435\u043d\u043e\u0437\u043d\u0438\u044f \u0438 \u043b\u0438\u043c\u0444\u043d\u0438\u044f \u043e\u0442\u043e\u043a (\u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e \u0437\u0430 \u043f\u0440\u0430\u0441\u0435\u0446\u0430 \u0438 \u0431\u0435\u0434\u0440\u043e\u0442\u043e; \u043f\u043e-\u043c\u0430\u043b\u043a\u043e \u0438\u0437\u0441\u043b\u0435\u0434\u0432\u0430\u043d\u043e \u0437\u0430 \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435\u0442\u043e). \u041e\u0431\u0438\u043a\u043e\u043b\u043a\u0438\u0442\u0435 \u0441\u0435 \u043f\u0440\u0438\u0431\u0438\u0440\u0430\u0442 \u043e\u0442 \u0438\u0437\u0432\u0435\u0434\u0435\u043d\u0430\u0442\u0430 \u0432\u043e\u0434\u0430 \u2014 \u0431\u044a\u0440\u0437, \u043d\u043e \u0432\u0440\u0435\u043c\u0435\u043d\u0435\u043d \u0435\u0444\u0435\u043a\u0442, \u043a\u043e\u0439\u0442\u043e \u0441\u0435 \u043f\u043e\u0434\u0434\u044a\u0440\u0436\u0430 \u0441 \u043a\u0443\u0440\u0441 \u0438 \u0434\u0432\u0438\u0436\u0435\u043d\u0438\u0435. \u041d\u0435 \u0435 \u043b\u0435\u0447\u0435\u043d\u0438\u0435 \u043d\u0430 \u043b\u0438\u043c\u0444\u0435\u0434\u0435\u043c."

    const/16 v18, 0x5

    move/from16 v0, v18

    new-array v0, v0, [Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-object/from16 v18, v0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x2

    .line 355
    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x1

    const/16 v22, 0x4

    const/16 v23, 0x4

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x2

    const/16 v22, 0x3

    const/16 v23, 0xf

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x3

    const/16 v22, 0x4

    const/16 v23, 0x2

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x4

    const/16 v22, 0x8

    const/16 v23, 0x2

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    invoke-direct/range {v1 .. v18}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[Z[ZIILjava/lang/String;IZLjava/lang/String;Ljava/lang/String;[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;)V

    aput-object v1, v19, v20

    const/16 v20, 0x3

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    const-string v2, "smooth"

    const-string v3, "\u0413\u043b\u0430\u0434\u043a\u0430 \u043a\u043e\u0436\u0430 \u00b7 \u0430\u043d\u0442\u0438\u0446\u0435\u043b\u0443\u043b\u0438\u0442"

    const-string v4, "Smooth"

    const-string v5, "\u041f\u043e-\u0433\u043b\u0430\u0434\u043a\u0430, \u043f\u043b\u044a\u0442\u043d\u0430 \u043a\u043e\u0436\u0430; \u043a\u043e\u043b\u0430\u0433\u0435\u043d \u0438 \u043f\u043e-\u043c\u0430\u043b\u043a\u043e \u0446\u0435\u043b\u0443\u043b\u0438\u0442"

    const-string v6, "\u0426\u0435\u043b\u0443\u043b\u0438\u0442, \u043d\u0435\u0440\u0430\u0432\u043d\u0430 \u0438 \u043e\u0442\u043f\u0443\u0441\u043d\u0430\u0442\u0430 \u043a\u043e\u0436\u0430 \u043d\u0430 \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435\u0442\u043e \u0438 \u0431\u0435\u0434\u0440\u0430\u0442\u0430."

    const v7, -0x746301

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x1

    .line 359
    invoke-static {v9, v10, v11}, Lcom/isaigu/gymapp/bodytech/DwModel;->z(ZZZ)[Z

    move-result-object v9

    sget-object v10, Lcom/isaigu/gymapp/bodytech/DwModel;->ALL:[Z

    const/16 v11, 0xa

    const/16 v12, 0x30

    const-string v13, "2 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e"

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-string v16, "\u0422\u0440\u0438 \u043c\u0435\u0445\u0430\u043d\u0438\u0437\u043c\u0430 \u0432 \u0435\u0434\u043d\u0430 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430: \u043c\u0438\u043a\u0440\u043e\u043c\u0430\u0441\u0430\u0436 (8 Hz \u2014 \u043d\u0430\u0439-\u0441\u0438\u043b\u043d\u0438\u044f\u0442 \u043f\u0440\u0438\u043b\u0438\u0432 \u043d\u0430 \u043a\u0440\u044a\u0432, \u0437\u0430\u0442\u043e\u043f\u043b\u044f\u043d\u0435, \u043c\u0435\u0445\u0430\u043d\u0438\u0447\u0435\u043d \u0441\u0442\u0438\u043c\u0443\u043b \u0437\u0430 \u0444\u0438\u0431\u0440\u043e\u0431\u043b\u0430\u0441\u0442\u0438\u0442\u0435, \u043a\u043e\u0438\u0442\u043e \u043f\u0440\u0430\u0432\u044f\u0442 \u043a\u043e\u043b\u0430\u0433\u0435\u043d), \u0432\u044a\u043b\u043d\u0430 (\u0438\u0437\u0442\u0435\u0433\u043b\u044f \u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0430\u0442\u0430 \u0432\u043e\u0434\u0430 \u0438 \u043f\u043e\u0434\u0443\u0432\u0430\u043d\u0435\u0442\u043e, \u043a\u043e\u0435\u0442\u043e \u043f\u0440\u0430\u0432\u0438 \u201e\u043f\u043e\u0440\u0442\u043e\u043a\u0430\u043b\u043e\u0432\u0430\u0442\u0430 \u043a\u043e\u0440\u0430\u201c \u043f\u043e-\u0432\u0438\u0434\u0438\u043c\u0430) \u0438 \u0441\u0442\u044f\u0433\u0430\u043d\u0435 + \u043b\u0438\u0444\u0442 (\u043f\u043e-\u043f\u043b\u044a\u0442\u0435\u043d, \u0433\u043b\u0430\u0434\u044a\u043a \u043c\u0443\u0441\u043a\u0443\u043b \u043f\u043e\u0434 \u043a\u043e\u0436\u0430\u0442\u0430, \u043a\u043e\u0439\u0442\u043e \u044f \u043e\u043f\u044a\u0432\u0430 \u043e\u0442\u0432\u044a\u0442\u0440\u0435)."

    const-string v17, "\u041a\u0440\u044a\u0432\u043e\u0442\u043e\u043a\u044a\u0442 \u0438 \u0434\u0440\u0435\u043d\u0430\u0436\u044a\u0442 \u043e\u0442 \u0441\u0442\u0438\u043c\u0443\u043b\u0430\u0446\u0438\u044f\u0442\u0430 \u0441\u0430 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u0438; \u043a\u043e\u043b\u0430\u0433\u0435\u043d\u044a\u0442 \u043e\u0442 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0441\u0442\u0438\u043c\u0443\u043b\u0430\u0446\u0438\u044f \u0435 \u0434\u043e\u043a\u0430\u0437\u0430\u043d \u0432 \u043b\u0430\u0431\u043e\u0440\u0430\u0442\u043e\u0440\u0438\u044f \u0438 \u043f\u0440\u0438 \u0436\u0438\u0432\u043e\u0442\u043d\u0438, \u043f\u0440\u0438 \u0445\u043e\u0440\u0430 \u2014 \u043d\u0435\u043f\u0440\u044f\u043a\u043e. \u0426\u0435\u043b\u0443\u043b\u0438\u0442\u044a\u0442 \u043d\u0430\u043c\u0430\u043b\u044f\u0432\u0430 \u0432\u0438\u0434\u0438\u043c\u043e, \u043d\u043e \u043d\u0435 \u0438\u0437\u0447\u0435\u0437\u0432\u0430 \u043d\u0430\u043f\u044a\u043b\u043d\u043e; \u043d\u0430\u0439-\u0434\u043e\u0431\u0440\u0435 \u0441 \u0434\u0432\u0438\u0436\u0435\u043d\u0438\u0435, \u0432\u043e\u0434\u0430 \u0438 \u0445\u0440\u0430\u043d\u0435\u043d\u0435."

    const/16 v18, 0x6

    move/from16 v0, v18

    new-array v0, v0, [Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-object/from16 v18, v0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x2

    .line 368
    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x1

    const/16 v22, 0x5

    const/16 v23, 0x6

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x2

    const/16 v22, 0x3

    const/16 v23, 0x6

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x3

    const/16 v22, 0x1

    const/16 v23, 0x5

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x4

    const/16 v22, 0x2

    const/16 v23, 0x4

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x5

    const/16 v22, 0x8

    const/16 v23, 0x2

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    invoke-direct/range {v1 .. v18}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[Z[ZIILjava/lang/String;IZLjava/lang/String;Ljava/lang/String;[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;)V

    aput-object v1, v19, v20

    const/16 v20, 0x4

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    const-string v2, "renew"

    const-string v3, "\u0410\u043d\u0442\u0438\u0435\u0439\u0434\u0436\u0438\u043d\u0433 40+"

    const-string v4, "Renew"

    const-string v5, "\u0422\u043e\u043d\u0443\u0441, \u0441\u0442\u043e\u0439\u043a\u0430 \u0438 \u0441\u0432\u0435\u0436\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u0437\u0430 \u0446\u044f\u043b\u043e\u0442\u043e \u0442\u044f\u043b\u043e"

    const-string v6, "\u041d\u0430\u0434 40 \u0433., \u043a\u043e\u0433\u0430\u0442\u043e \u0442\u044f\u043b\u043e\u0442\u043e \u201e\u0441\u0435 \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u201c; \u043c\u0430\u043b\u043a\u043e \u0432\u0440\u0435\u043c\u0435 \u0437\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430."

    const/16 v7, -0x4ab9

    const/4 v8, 0x4

    sget-object v9, Lcom/isaigu/gymapp/bodytech/DwModel;->ALL:[Z

    sget-object v10, Lcom/isaigu/gymapp/bodytech/DwModel;->ALL:[Z

    const/16 v11, 0xa

    const/16 v12, 0x48

    const-string v13, "2 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e, \u043f\u043e\u0441\u043b\u0435 \u043f\u043e\u0434\u0434\u0440\u044a\u0436\u043a\u0430"

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-string v16, "\u0420\u0430\u0431\u043e\u0442\u044f\u0442 \u043d\u0430\u0439-\u0433\u043e\u043b\u0435\u043c\u0438\u0442\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u043d\u0430 \u0442\u044f\u043b\u043e\u0442\u043e \u2014 \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435, \u0431\u0435\u0434\u0440\u0430, \u043a\u043e\u0440\u0435\u043c \u2014 \u0441 \u0430\u043a\u0446\u0435\u043d\u0442 \u0432\u044a\u0440\u0445\u0443 \u0431\u044a\u0440\u0437\u0438\u0442\u0435 \u0432\u043b\u0430\u043a\u043d\u0430, \u043a\u043e\u0438\u0442\u043e \u0441\u0442\u0430\u0440\u0435\u044f\u0442 \u043f\u044a\u0440\u0432\u0438. \u0421\u0438\u043b\u043d\u0430\u0442\u0430 \u0440\u0430\u0431\u043e\u0442\u0430 \u0432\u043a\u043b\u044e\u0447\u0432\u0430 \u0435\u043d\u0435\u0440\u0433\u0438\u0439\u043d\u0438\u044f \u0441\u0435\u043d\u0437\u043e\u0440 \u043d\u0430 \u043a\u043b\u0435\u0442\u043a\u0430\u0442\u0430 (AMPK), \u043c\u0443\u0441\u043a\u0443\u043b\u044a\u0442 \u043f\u043e\u0435\u043c\u0430 \u043f\u043e\u0432\u0435\u0447\u0435 \u0437\u0430\u0445\u0430\u0440 \u043e\u0442 \u043a\u0440\u044a\u0432\u0442\u0430 \u0438 \u043e\u0442\u0434\u0435\u043b\u044f \u0441\u0438\u0433\u043d\u0430\u043b\u043d\u0438 \u0432\u0435\u0449\u0435\u0441\u0442\u0432\u0430 (\u043c\u0438\u043e\u043a\u0438\u043d\u0438), \u043a\u043e\u0438\u0442\u043e \u043f\u043e\u0434\u0434\u044a\u0440\u0436\u0430\u0442 \u043e\u0431\u043c\u044f\u043d\u0430\u0442\u0430 \u0432 \u0446\u0435\u043b\u0438\u044f \u043e\u0440\u0433\u0430\u043d\u0438\u0437\u044a\u043c. \u041f\u043e-\u0434\u044a\u043b\u0433\u0438 \u043f\u043e\u0447\u0438\u0432\u043a\u0438 \u2014 \u0432\u044a\u0437\u0441\u0442\u0430\u043d\u043e\u0432\u044f\u0432\u0430\u043d\u0435\u0442\u043e \u0441\u043b\u0435\u0434 40 \u0435 \u043f\u043e-\u0431\u0430\u0432\u043d\u043e."

    const-string v17, "\u041f\u0440\u0438 \u043f\u043e-\u0432\u044a\u0437\u0440\u0430\u0441\u0442\u043d\u0438 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0441\u0442\u0438\u043c\u0443\u043b\u0430\u0446\u0438\u044f\u0442\u0430 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e \u0443\u0432\u0435\u043b\u0438\u0447\u0430\u0432\u0430 \u0441\u0438\u043d\u0442\u0435\u0437\u0430 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0435\u043d \u043f\u0440\u043e\u0442\u0435\u0438\u043d, \u0441\u0438\u043b\u0430\u0442\u0430 \u0438 \u0447\u0443\u0432\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u043d\u043e\u0441\u0442\u0442\u0430 \u043a\u044a\u043c \u0438\u043d\u0441\u0443\u043b\u0438\u043d. \u041c\u0438\u043e\u043a\u0438\u043d\u0438\u0442\u0435 \u0438 AMPK \u0441\u0430 \u043c\u0435\u0445\u0430\u043d\u0438\u0437\u043c\u044a\u0442 \u043d\u0430 \u0432\u0441\u044f\u043a\u043e \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u043e \u043d\u0430\u0442\u043e\u0432\u0430\u0440\u0432\u0430\u043d\u0435; \u043f\u0440\u0438 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0441\u0442\u0438\u043c\u0443\u043b\u0430\u0446\u0438\u044f \u2014 \u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438 \u043f\u043e-\u043c\u0430\u043b\u043a\u043e \u0434\u0438\u0440\u0435\u043a\u0442\u043d\u043e."

    const/16 v18, 0x6

    move/from16 v0, v18

    new-array v0, v0, [Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-object/from16 v18, v0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x3

    .line 382
    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x1

    const/16 v22, 0x1

    const/16 v23, 0x4

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x2

    const/16 v22, 0x2

    const/16 v23, 0xa

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x3

    const/16 v22, 0x5

    const/16 v23, 0x3

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x4

    const/16 v22, 0x3

    const/16 v23, 0x3

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x5

    const/16 v22, 0x8

    const/16 v23, 0x2

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    invoke-direct/range {v1 .. v18}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[Z[ZIILjava/lang/String;IZLjava/lang/String;Ljava/lang/String;[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;)V

    aput-object v1, v19, v20

    const/16 v20, 0x5

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    const-string v2, "mama"

    const-string v3, "\u0421\u043b\u0435\u0434 \u0440\u0430\u0436\u0434\u0430\u043d\u0435"

    const-string v4, "Mama"

    const-string v5, "\u041a\u043e\u0440\u0435\u043c, \u0442\u0430\u0437\u043e\u0432\u043e \u0434\u044a\u043d\u043e \u0438 \u0444\u043e\u0440\u043c\u0430 \u2014 \u043c\u0435\u043a\u043e \u0432\u044a\u0437\u0441\u0442\u0430\u043d\u043e\u0432\u044f\u0432\u0430\u043d\u0435"

    const-string v6, "\u0421\u043b\u0435\u0434 6 \u0441\u0435\u0434\u043c\u0438\u0446\u0438 (\u0441\u043b\u0435\u0434 \u0441\u0435\u043a\u0446\u0438\u043e \u2014 12) \u0438 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435 \u043e\u0442 \u043b\u0435\u043a\u0430\u0440."

    const v7, -0x854a

    const/4 v8, 0x5

    sget-object v9, Lcom/isaigu/gymapp/bodytech/DwModel;->ALL:[Z

    sget-object v10, Lcom/isaigu/gymapp/bodytech/DwModel;->ALL:[Z

    const/16 v11, 0xc

    const/16 v12, 0x30

    const-string v13, "2\u20133 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e"

    const/4 v14, 0x1

    const/4 v15, 0x1

    const-string v16, "\u041c\u0435\u043a\u043e \u0438 \u043f\u043e\u0441\u0442\u0435\u043f\u0435\u043d\u043d\u043e: \u0442\u0430\u0437\u043e\u0432\u043e\u0442\u043e \u0434\u044a\u043d\u043e \u0432 \u0440\u0438\u0442\u044a\u043c\u0430 \u043d\u0430 \u0431\u0430\u0432\u043d\u0438\u0442\u0435 \u0438 \u0431\u044a\u0440\u0437\u0438\u0442\u0435 \u0432\u043b\u0430\u043a\u043d\u0430 (\u0441\u0442\u044f\u0433\u0430 \u0441\u0435 \u0437\u0430\u0435\u0434\u043d\u043e \u0441 \u0438\u043c\u043f\u0443\u043b\u0441\u0430), \u043a\u043e\u0440\u0435\u043c\u044a\u0442 \u2014 \u0441\u0442\u044f\u0433\u0430\u043d\u0435 \u0437\u0430 \u043f\u0440\u0430\u0432\u0438\u044f \u0438 \u043d\u0430\u043f\u0440\u0435\u0447\u043d\u0438\u044f \u043c\u0443\u0441\u043a\u0443\u043b (\u0434\u0438\u0430\u0441\u0442\u0430\u0437\u0430\u0442\u0430 \u0441\u0435 \u043f\u0440\u0438\u0431\u0438\u0440\u0430 \u0441 \u043f\u043e-\u0441\u0438\u043b\u0435\u043d \u043a\u043e\u0440\u0435\u043c), \u0432\u044a\u043b\u043d\u0430 \u0437\u0430 \u043f\u043e\u0434\u0443\u0432\u0430\u043d\u0435\u0442\u043e \u0438 \u0442\u0435\u0436\u0435\u0441\u0442\u0442\u0430 \u0432 \u043a\u0440\u0430\u043a\u0430\u0442\u0430. \u0421\u0438\u043b\u0430\u0442\u0430 \u0441\u0435 \u0432\u0434\u0438\u0433\u0430 \u0431\u0430\u0432\u043d\u043e, \u043f\u044a\u0440\u0432\u0438\u0442\u0435 \u0441\u0435\u0441\u0438\u0438 \u2014 \u043f\u043e-\u043d\u0438\u0441\u043a\u043e."

    const-string v17, "\u0415\u043b\u0435\u043a\u0442\u0440\u043e\u0441\u0442\u0438\u043c\u0443\u043b\u0430\u0446\u0438\u044f + \u0443\u043f\u0440\u0430\u0436\u043d\u0435\u043d\u0438\u044f \u043f\u0440\u0438\u0431\u0438\u0440\u0430\u0442 \u0434\u0438\u0430\u0441\u0442\u0430\u0437\u0430\u0442\u0430 \u043f\u043e\u0432\u0435\u0447\u0435 \u043e\u0442 \u0443\u043f\u0440\u0430\u0436\u043d\u0435\u043d\u0438\u044f\u0442\u0430 \u0441\u0430\u043c\u0438 (\u0440\u0430\u043d\u0434\u043e\u043c\u0438\u0437\u0438\u0440\u0430\u043d\u0438 \u043f\u0440\u043e\u0443\u0447\u0432\u0430\u043d\u0438\u044f \u0441\u043b\u0435\u0434 \u0440\u0430\u0436\u0434\u0430\u043d\u0435, 8 \u0441\u0435\u0434\u043c\u0438\u0446\u0438). \u0422\u0430\u0437\u043e\u0432\u043e\u0442\u043e \u0434\u044a\u043d\u043e \u043d\u0435 \u0441\u0435 \u0441\u0442\u0438\u043c\u0443\u043b\u0438\u0440\u0430 \u043f\u0440\u044f\u043a\u043e \u043e\u0442 \u043a\u043e\u0441\u0442\u044e\u043c\u0430 \u2014 \u0432\u043a\u043b\u044e\u0447\u0432\u0430 \u0441\u0435 \u0437\u0430\u0435\u0434\u043d\u043e \u0441 \u043a\u043e\u0440\u0435\u043c\u0430 \u0438 \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435\u0442\u043e \u0438 \u0441\u044a\u0441 \u0441\u044a\u0437\u043d\u0430\u0442\u0435\u043b\u043d\u043e\u0442\u043e \u0441\u0442\u044f\u0433\u0430\u043d\u0435; \u043f\u0440\u0438 \u0438\u0437\u043f\u0443\u0441\u043a\u0430\u043d\u0435 \u043d\u0430 \u0443\u0440\u0438\u043d\u0430 \u2014 \u0438 \u043f\u0440\u0438 \u0441\u043f\u0435\u0446\u0438\u0430\u043b\u0438\u0441\u0442."

    const/16 v18, 0x6

    move/from16 v0, v18

    new-array v0, v0, [Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-object/from16 v18, v0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x3

    .line 396
    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x1

    const/16 v22, 0x6

    const/16 v23, 0x5

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x2

    const/16 v22, 0x1

    const/16 v23, 0x6

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x3

    const/16 v22, 0x7

    const/16 v23, 0x3

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x4

    const/16 v22, 0x3

    const/16 v23, 0x5

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x5

    const/16 v22, 0x8

    const/16 v23, 0x3

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    invoke-direct/range {v1 .. v18}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[Z[ZIILjava/lang/String;IZLjava/lang/String;Ljava/lang/String;[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;)V

    aput-object v1, v19, v20

    const/16 v20, 0x6

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    const-string v2, "core"

    const-string v3, "\u0422\u0430\u0437\u043e\u0432\u043e \u0434\u044a\u043d\u043e"

    const-string v4, "Core"

    const-string v5, "\u0421\u0442\u0435\u0433\u043d\u0430\u0442\u043e \u0442\u0430\u0437\u043e\u0432\u043e \u0434\u044a\u043d\u043e \u0438 \u0441\u0438\u0433\u0443\u0440\u043d\u043e\u0441\u0442 \u043f\u0440\u0438 \u0441\u043c\u044f\u0445, \u043a\u0430\u0448\u043b\u0438\u0446\u0430, \u0441\u043f\u043e\u0440\u0442"

    const-string v6, "\u041e\u0442\u043f\u0443\u0441\u043d\u0430\u0442\u043e \u0442\u0430\u0437\u043e\u0432\u043e \u0434\u044a\u043d\u043e, \u0441\u043b\u0435\u0434 \u0440\u0430\u0436\u0434\u0430\u043d\u0435, \u0441\u043b\u0435\u0434 40, \u043f\u0440\u0438 \u0441\u043f\u043e\u0440\u0442 \u0441 \u043f\u043e\u0434\u0441\u043a\u043e\u0446\u0438."

    const v7, -0x4a9401

    const/4 v8, 0x6

    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x0

    .line 400
    invoke-static {v9, v10, v11}, Lcom/isaigu/gymapp/bodytech/DwModel;->z(ZZZ)[Z

    move-result-object v9

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x1

    invoke-static {v10, v11, v12}, Lcom/isaigu/gymapp/bodytech/DwModel;->z(ZZZ)[Z

    move-result-object v10

    const/16 v11, 0xc

    const/16 v12, 0x30

    const-string v13, "2\u20133 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e"

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-string v16, "\u041a\u043e\u0440\u0435\u043c\u044a\u0442 \u0438 \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435\u0442\u043e \u0441\u0435 \u0440\u0435\u0434\u0443\u0432\u0430\u0442 \u0432 \u0440\u0438\u0442\u044a\u043c\u0430 \u043d\u0430 \u0442\u0430\u0437\u043e\u0432\u043e\u0442\u043e \u0434\u044a\u043d\u043e: \u0434\u044a\u043b\u0433\u0438 \u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0438\u044f \u0437\u0430 \u0431\u0430\u0432\u043d\u0438\u0442\u0435 \u0432\u043b\u0430\u043a\u043d\u0430 \u0438 \u043a\u0440\u0430\u0442\u043a\u0438 \u0431\u044a\u0440\u0437\u0438 \u0441\u0442\u044f\u0433\u0430\u043d\u0438\u044f \u0437\u0430 \u0440\u0435\u0444\u043b\u0435\u043a\u0441\u0430. \u041a\u043b\u0438\u0435\u043d\u0442\u044a\u0442 \u0441\u0442\u044f\u0433\u0430 \u201e\u043e\u0442\u0434\u043e\u043b\u0443 \u0438 \u043d\u0430\u0432\u044a\u0442\u0440\u0435\u201c \u0437\u0430\u0435\u0434\u043d\u043e \u0441 \u0432\u0441\u0435\u043a\u0438 \u0438\u043c\u043f\u0443\u043b\u0441 \u2014 \u043d\u0430 \u0435\u043a\u0440\u0430\u043d\u0430 \u0441\u0435 \u0432\u0438\u0436\u0434\u0430 \u043a\u043e\u0433\u0430 (\u0421\u0422\u0415\u0413\u041d\u0418 / \u041e\u0422\u041f\u0423\u0421\u041d\u0418)."

    const-string v17, "\u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430\u0442\u0430 \u043d\u0430 \u0442\u0430\u0437\u043e\u0432\u043e\u0442\u043e \u0434\u044a\u043d\u043e \u0435 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u0430\u0442\u0430 \u043f\u044a\u0440\u0432\u0430 \u0441\u0442\u044a\u043f\u043a\u0430; \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0441\u0442\u0438\u043c\u0443\u043b\u0430\u0446\u0438\u044f\u0442\u0430 \u043f\u043e\u043c\u0430\u0433\u0430 \u043f\u043e\u0432\u0435\u0447\u0435, \u043a\u043e\u0433\u0430\u0442\u043e \u043a\u043b\u0438\u0435\u043d\u0442\u044a\u0442 \u0441\u0442\u044f\u0433\u0430 \u0437\u0430\u0435\u0434\u043d\u043e \u0441 \u043d\u0435\u044f. \u041a\u043e\u0441\u0442\u044e\u043c\u044a\u0442 \u043d\u0435 \u0441\u0442\u0438\u043c\u0443\u043b\u0438\u0440\u0430 \u0442\u0430\u0437\u043e\u0432\u043e\u0442\u043e \u0434\u044a\u043d\u043e \u043f\u0440\u044f\u043a\u043e \u2014 \u0442\u043e \u0441\u0435 \u0432\u043a\u043b\u044e\u0447\u0432\u0430 \u0437\u0430\u0435\u0434\u043d\u043e \u0441 \u043a\u043e\u0440\u0435\u043c\u0430 (\u043a\u043e-\u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u044f) \u0438 \u0441\u044a\u0441 \u0441\u044a\u0437\u043d\u0430\u0442\u0435\u043b\u043d\u043e\u0442\u043e \u0441\u0442\u044f\u0433\u0430\u043d\u0435."

    const/16 v18, 0x6

    move/from16 v0, v18

    new-array v0, v0, [Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-object/from16 v18, v0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x2

    .line 408
    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x1

    const/16 v22, 0x6

    const/16 v23, 0x6

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x2

    const/16 v22, 0x7

    const/16 v23, 0x4

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x3

    const/16 v22, 0x6

    const/16 v23, 0x4

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x4

    const/16 v22, 0x7

    const/16 v23, 0x2

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x5

    const/16 v22, 0x8

    const/16 v23, 0x2

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    invoke-direct/range {v1 .. v18}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[Z[ZIILjava/lang/String;IZLjava/lang/String;Ljava/lang/String;[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;)V

    aput-object v1, v19, v20

    const/16 v20, 0x7

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    const-string v2, "flat"

    const-string v3, "\u0421\u0442\u0435\u0433\u043d\u0430\u0442 \u043a\u043e\u0440\u0435\u043c"

    const-string v4, "Flat"

    const-string v5, "\u041f\u043e-\u043f\u043b\u043e\u0441\u044a\u043a, \u0441\u0442\u0435\u0433\u043d\u0430\u0442 \u043a\u043e\u0440\u0435\u043c \u0438 \u043f\u043e-\u0442\u044a\u043d\u043a\u0430 \u0442\u0430\u043b\u0438\u044f"

    const-string v6, "\u041e\u0442\u043f\u0443\u0441\u043d\u0430\u0442 \u043a\u043e\u0440\u0435\u043c, \u201e\u0438\u0437\u0442\u0435\u0433\u043d\u0430\u0442\u201c \u043a\u043e\u0440\u0435\u043c \u0441\u043b\u0435\u0434 \u0431\u0440\u0435\u043c\u0435\u043d\u043d\u043e\u0441\u0442 \u0438\u043b\u0438 \u043e\u0442\u0441\u043b\u0430\u0431\u0432\u0430\u043d\u0435."

    const v7, -0xc74208

    const/4 v8, 0x7

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 412
    invoke-static {v9, v10, v11}, Lcom/isaigu/gymapp/bodytech/DwModel;->z(ZZZ)[Z

    move-result-object v9

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x0

    invoke-static {v10, v11, v12}, Lcom/isaigu/gymapp/bodytech/DwModel;->z(ZZZ)[Z

    move-result-object v10

    const/16 v11, 0xa

    const/16 v12, 0x30

    const-string v13, "2\u20133 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e"

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-string v16, "\u041f\u0440\u0430\u0432\u0438\u044f\u0442 \u0438 \u043a\u043e\u0441\u0438\u0442\u0435 \u043a\u043e\u0440\u0435\u043c\u043d\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u0440\u0430\u0431\u043e\u0442\u044f\u0442 \u0432 \u0440\u0438\u0442\u044a\u043c \u0438 \u0441\u044a\u0441 \u0441\u0438\u043b\u043d\u0438 \u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0438 \u0441\u0442\u044f\u0433\u0430\u043d\u0438\u044f \u2014 \u043a\u0430\u0442\u043e \u0441\u0442\u043e\u0442\u0438\u0446\u0438 \u043a\u043e\u0440\u0435\u043c\u043d\u0438 \u043f\u0440\u0435\u0441\u0438 \u0431\u0435\u0437 \u043d\u0430\u0442\u043e\u0432\u0430\u0440\u0432\u0430\u043d\u0435 \u043d\u0430 \u043a\u0440\u044a\u0441\u0442\u0430. \u041f\u043e-\u0441\u0438\u043b\u043d\u0430\u0442\u0430 \u0441\u0442\u0435\u043d\u0430 \u043d\u0430 \u043a\u043e\u0440\u0435\u043c\u0430 \u043f\u0440\u0438\u0431\u0438\u0440\u0430 \u0442\u0430\u043b\u0438\u044f\u0442\u0430 \u043e\u0442\u0432\u044a\u0442\u0440\u0435; \u043c\u0438\u043a\u0440\u043e\u043c\u0430\u0441\u0430\u0436\u044a\u0442 \u0440\u0430\u0437\u0434\u0432\u0438\u0436\u0432\u0430 \u043a\u043e\u0436\u0430\u0442\u0430."

    const-string v17, "\u0415\u043b\u0435\u043a\u0442\u0440\u043e\u0441\u0442\u0438\u043c\u0443\u043b\u0430\u0446\u0438\u044f\u0442\u0430 \u0443\u0432\u0435\u043b\u0438\u0447\u0430\u0432\u0430 \u0441\u0438\u043b\u0430\u0442\u0430 \u0438 \u0434\u0435\u0431\u0435\u043b\u0438\u043d\u0430\u0442\u0430 \u043d\u0430 \u043a\u043e\u0440\u0435\u043c\u043d\u0438\u0442\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 (\u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e, \u0438 \u0441\u043b\u0435\u0434 \u0440\u0430\u0436\u0434\u0430\u043d\u0435). \u041c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u043d\u0430 \u043a\u043e\u0440\u0435\u043c\u0430 \u043d\u0435 \u0441\u0435 \u0442\u043e\u043f\u044f\u0442 \u043b\u043e\u043a\u0430\u043b\u043d\u043e \u2014 \u0442\u044a\u043d\u043a\u0430\u0442\u0430 \u0442\u0430\u043b\u0438\u044f \u0438\u0434\u0432\u0430 \u043e\u0442 \u043f\u043e-\u0441\u0442\u0435\u0433\u043d\u0430\u0442\u0430\u0442\u0430 \u0441\u0442\u0435\u043d\u0430 \u0438 \u043e\u0431\u0449\u0438\u044f \u0440\u0430\u0437\u0445\u043e\u0434. \u041d\u0435 \u043d\u0430 \u043f\u044a\u043b\u0435\u043d \u0441\u0442\u043e\u043c\u0430\u0445."

    const/16 v18, 0x5

    move/from16 v0, v18

    new-array v0, v0, [Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-object/from16 v18, v0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x2

    .line 420
    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x1

    const/16 v22, 0x1

    const/16 v23, 0x6

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x2

    const/16 v22, 0x2

    const/16 v23, 0xc

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x3

    const/16 v22, 0x5

    const/16 v23, 0x3

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    const/16 v21, 0x4

    const/16 v22, 0x8

    const/16 v23, 0x2

    invoke-static/range {v22 .. v23}, Lcom/isaigu/gymapp/bodytech/DwModel;->ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    move-result-object v22

    aput-object v22, v18, v21

    invoke-direct/range {v1 .. v18}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[Z[ZIILjava/lang/String;IZLjava/lang/String;Ljava/lang/String;[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;)V

    aput-object v1, v19, v20

    sput-object v19, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 316
    return-void

    .line 22
    :array_53c
    .array-data 4
        0x0
        0x2
        0x9
    .end array-data

    .line 24
    :array_546
    .array-data 4
        0x2
        0x1
        0x0
    .end array-data

    .line 311
    :array_550
    .array-data 1
        0x1t
        0x1t
        0x1t
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static absAllowedPostpartum(IZ)Z
    .registers 3

    .prologue
    .line 560
    if-eqz p1, :cond_6

    const/16 v0, 0xc

    if-lt p0, v0, :cond_8

    :cond_6
    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public static byId(Ljava/lang/String;)Lcom/isaigu/gymapp/bodytech/DwModel$Program;
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 424
    if-nez p0, :cond_4

    .line 428
    :cond_3
    :goto_3
    return-object v0

    .line 425
    :cond_4
    sget-object v3, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    array-length v4, v3

    const/4 v1, 0x0

    move v2, v1

    :goto_9
    if-ge v2, v4, :cond_3

    aget-object v1, v3, v2

    .line 426
    iget-object v5, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17

    move-object v0, v1

    goto :goto_3

    .line 425
    :cond_17
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_9
.end method

.method public static count([Z)I
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 495
    .line 496
    array-length v3, p0

    move v1, v2

    move v0, v2

    :goto_4
    if-ge v1, v3, :cond_f

    aget-boolean v2, p0, v1

    if-eqz v2, :cond_c

    add-int/lit8 v0, v0, 0x1

    :cond_c
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 497
    :cond_f
    return v0
.end method

.method public static cueLeft(ID)I
    .registers 14

    .prologue
    .line 510
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/DwModel;->kind(I)Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v0

    .line 511
    iget v1, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->onS:F

    iget v2, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->offS:F

    add-float/2addr v1, v2

    float-to-double v2, v1

    rem-double v2, p1, v2

    .line 512
    iget v1, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->onS:F

    float-to-double v4, v1

    iget v1, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->rampS:F

    float-to-double v6, v1

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v6, v8

    sub-double/2addr v4, v6

    .line 513
    cmpg-double v1, v2, v4

    if-gez v1, :cond_22

    sub-double v0, v4, v2

    :goto_1c
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    return v0

    :cond_22
    iget v1, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->onS:F

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->offS:F

    add-float/2addr v0, v1

    float-to-double v0, v0

    sub-double/2addr v0, v2

    goto :goto_1c
.end method

.method public static cycle(II)D
    .registers 6

    .prologue
    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v0, 0x1

    .line 212
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/DwModel;->kind(I)Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v1

    .line 213
    if-ge p1, v0, :cond_a

    move p1, v0

    .line 214
    :cond_a
    iget v2, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->mode:I

    packed-switch v2, :pswitch_data_40

    .line 220
    iget-boolean v0, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->cue:Z

    if-eqz v0, :cond_2f

    iget v0, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->onS:F

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->offS:F

    add-float/2addr v0, v1

    float-to-double v0, v0

    .line 221
    :goto_19
    return-wide v0

    .line 216
    :pswitch_1a
    if-ne p1, v0, :cond_1f

    const-wide/high16 v0, 0x4018000000000000L    # 6.0

    goto :goto_19

    :cond_1f
    int-to-float v0, p1

    const/high16 v1, 0x40d00000    # 6.5f

    mul-float/2addr v0, v1

    float-to-double v0, v0

    goto :goto_19

    .line 218
    :pswitch_25
    int-to-float v0, p1

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->onS:F

    add-float/2addr v1, v3

    mul-float/2addr v0, v1

    const/high16 v1, 0x40900000    # 4.5f

    add-float/2addr v0, v1

    float-to-double v0, v0

    goto :goto_19

    .line 221
    :cond_2f
    int-to-float v0, p1

    iget v2, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->onS:F

    add-float/2addr v2, v3

    mul-float/2addr v0, v2

    iget v2, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->onS:F

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->offS:F

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-double v0, v0

    goto :goto_19

    .line 214
    nop

    :pswitch_data_40
    .packed-switch 0x1
        :pswitch_25
        :pswitch_1a
    .end packed-switch
.end method

.method public static factor(IIID)F
    .registers 16

    .prologue
    const/4 v7, 0x1

    const/high16 v0, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f000000    # 0.5f

    const/4 v1, 0x0

    .line 467
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/DwModel;->kind(I)Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v2

    .line 468
    const-wide/16 v4, 0x0

    cmpg-double v3, p3, v4

    if-ltz v3, :cond_16

    if-lt p2, v7, :cond_16

    if-ltz p1, :cond_16

    if-lt p1, p2, :cond_18

    :cond_16
    move v0, v1

    .line 478
    :cond_17
    :goto_17
    return v0

    .line 469
    :cond_18
    invoke-static {p0, p2}, Lcom/isaigu/gymapp/bodytech/DwModel;->cycle(II)D

    move-result-wide v4

    .line 470
    iget v3, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->mode:I

    packed-switch v3, :pswitch_data_88

    .line 477
    iget-boolean v0, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->cue:Z

    if-eqz v0, :cond_74

    div-double v6, p3, v4

    double-to-long v6, v6

    int-to-long v8, p2

    rem-long/2addr v6, v8

    int-to-long v8, p1

    cmp-long v0, v6, v8

    if-nez v0, :cond_72

    iget v0, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->onS:F

    iget v1, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->rampS:F

    rem-double v2, p3, v4

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwModel;->pulse(FFD)F

    move-result v0

    goto :goto_17

    .line 472
    :pswitch_3a
    if-ne p2, v7, :cond_50

    iget v3, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->rampS:F

    cmpl-float v1, v3, v1

    if-lez v1, :cond_17

    iget v1, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->rampS:F

    float-to-double v4, v1

    cmpg-double v1, p3, v4

    if-gez v1, :cond_17

    iget v0, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->rampS:F

    float-to-double v0, v0

    div-double v0, p3, v0

    double-to-float v0, v0

    goto :goto_17

    .line 473
    :cond_50
    const/high16 v1, 0x40c00000    # 6.0f

    rem-double v2, p3, v4

    int-to-float v4, p1

    const/high16 v5, 0x40d00000    # 6.5f

    mul-float/2addr v4, v5

    float-to-double v4, v4

    sub-double/2addr v2, v4

    invoke-static {v1, v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwModel;->pulse(FFD)F

    move-result v0

    goto :goto_17

    .line 475
    :pswitch_5f
    iget v0, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->onS:F

    iget v1, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->rampS:F

    rem-double v4, p3, v4

    int-to-float v3, p1

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->onS:F

    add-float/2addr v2, v6

    mul-float/2addr v2, v3

    float-to-double v2, v2

    sub-double v2, v4, v2

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwModel;->pulse(FFD)F

    move-result v0

    goto :goto_17

    :cond_72
    move v0, v1

    .line 477
    goto :goto_17

    .line 478
    :cond_74
    iget v0, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->onS:F

    iget v1, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->rampS:F

    rem-double v4, p3, v4

    int-to-float v3, p1

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->onS:F

    add-float/2addr v2, v6

    mul-float/2addr v2, v3

    float-to-double v2, v2

    sub-double v2, v4, v2

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwModel;->pulse(FFD)F

    move-result v0

    goto :goto_17

    .line 470
    nop

    :pswitch_data_88
    .packed-switch 0x1
        :pswitch_5f
        :pswitch_3a
    .end packed-switch
.end method

.method static fmt(F)Ljava/lang/String;
    .registers 4

    .prologue
    .line 121
    float-to-int v0, p0

    int-to-float v0, v0

    cmpl-float v0, p0, v0

    if-nez v0, :cond_c

    float-to-int v0, p0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_b
    return-object v0

    :cond_c
    invoke-static {p0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    const/16 v2, 0x2c

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    goto :goto_b
.end method

.method public static kind(I)Lcom/isaigu/gymapp/bodytech/DwModel$Kind;
    .registers 3

    .prologue
    .line 189
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwModel;->KIND:[Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    if-gez p0, :cond_8

    const/4 p0, 0x0

    :cond_5
    :goto_5
    aget-object v0, v0, p0

    return-object v0

    :cond_8
    const/16 v1, 0x9

    if-lt p0, v1, :cond_5

    const/16 p0, 0x8

    goto :goto_5
.end method

.method public static pct(IFI)I
    .registers 7

    .prologue
    const/16 v0, 0x63

    const/4 v1, 0x1

    .line 518
    int-to-float v2, p0

    mul-float/2addr v2, p1

    int-to-float v3, p2

    mul-float/2addr v2, v3

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 519
    const/4 v3, 0x0

    cmpl-float v3, p1, v3

    if-lez v3, :cond_21

    if-ge v2, v1, :cond_21

    if-lez p0, :cond_21

    if-lez p2, :cond_21

    .line 520
    :goto_19
    if-gez v1, :cond_1d

    const/4 v0, 0x0

    :cond_1c
    :goto_1c
    return v0

    :cond_1d
    if-gt v1, v0, :cond_1c

    move v0, v1

    goto :goto_1c

    :cond_21
    move v1, v2

    goto :goto_19
.end method

.method static ph(II)Lcom/isaigu/gymapp/bodytech/DwModel$Ph;
    .registers 3

    .prologue
    .line 247
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    invoke-direct {v0, p0, p1}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;-><init>(II)V

    return-object v0
.end method

.method public static phaseAt([ID)[I
    .registers 12

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v1, 0x0

    .line 435
    move v0, v1

    move v2, v1

    .line 436
    :goto_5
    array-length v3, p0

    if-ge v0, v3, :cond_1e

    .line 437
    aget v3, p0, v0

    mul-int/lit8 v3, v3, 0x3c

    add-int/2addr v3, v2

    .line 438
    int-to-double v4, v3

    cmpg-double v4, p1, v4

    if-gez v4, :cond_1a

    new-array v3, v7, [I

    aput v0, v3, v1

    aput v2, v3, v6

    move-object v0, v3

    .line 441
    :goto_19
    return-object v0

    .line 436
    :cond_1a
    add-int/lit8 v0, v0, 0x1

    move v2, v3

    goto :goto_5

    .line 441
    :cond_1e
    new-array v0, v7, [I

    const/4 v3, -0x1

    aput v3, v0, v1

    aput v2, v0, v6

    goto :goto_19
.end method

.method public static postpartumBlock(IZ)Ljava/lang/String;
    .registers 3

    .prologue
    .line 554
    if-gez p0, :cond_5

    const-string v0, "\u041a\u043e\u0433\u0430 \u0431\u0435\u0448\u0435 \u0440\u0430\u0436\u0434\u0430\u043d\u0435\u0442\u043e?"

    .line 556
    :goto_4
    return-object v0

    .line 555
    :cond_5
    const/4 v0, 0x6

    if-ge p0, v0, :cond_b

    const-string v0, "\u0420\u0430\u043d\u043e \u0435 \u2014 \u043e\u0442 6-\u0430\u0442\u0430 \u0441\u0435\u0434\u043c\u0438\u0446\u0430 \u0438 \u0441 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435 \u043e\u0442 \u043b\u0435\u043a\u0430\u0440"

    goto :goto_4

    .line 556
    :cond_b
    const/4 v0, 0x0

    goto :goto_4
.end method

.method static pulse(FFD)F
    .registers 10

    .prologue
    const/high16 v4, 0x40000000    # 2.0f

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 446
    const-wide/16 v2, 0x0

    cmpg-double v2, p2, v2

    if-ltz v2, :cond_10

    float-to-double v2, p0

    cmpl-double v2, p2, v2

    if-ltz v2, :cond_12

    :cond_10
    move v0, v1

    .line 451
    :cond_11
    :goto_11
    return v0

    .line 447
    :cond_12
    mul-float v2, p1, v4

    cmpl-float v2, v2, p0

    if-lez v2, :cond_1a

    div-float p1, p0, v4

    .line 448
    :cond_1a
    cmpg-float v1, p1, v1

    if-lez v1, :cond_11

    .line 449
    float-to-double v2, p1

    cmpg-double v1, p2, v2

    if-gez v1, :cond_28

    float-to-double v0, p1

    div-double v0, p2, v0

    double-to-float v0, v0

    goto :goto_11

    .line 450
    :cond_28
    sub-float v1, p0, p1

    float-to-double v2, v1

    cmpl-double v1, p2, v2

    if-lez v1, :cond_11

    float-to-double v0, p0

    sub-double/2addr v0, p2

    float-to-double v2, p1

    div-double/2addr v0, v2

    double-to-float v0, v0

    goto :goto_11
.end method

.method public static squeeze(ID)Z
    .registers 14

    .prologue
    const/4 v0, 0x0

    .line 502
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/DwModel;->kind(I)Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v1

    .line 503
    iget-boolean v2, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->cue:Z

    if-nez v2, :cond_a

    .line 505
    :cond_9
    :goto_9
    return v0

    .line 504
    :cond_a
    iget v2, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->onS:F

    iget v3, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->offS:F

    add-float/2addr v2, v3

    float-to-double v2, v2

    rem-double v2, p1, v2

    .line 505
    iget v4, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->onS:F

    float-to-double v4, v4

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->rampS:F

    float-to-double v6, v1

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v6, v8

    sub-double/2addr v4, v6

    cmpg-double v1, v2, v4

    if-gez v1, :cond_9

    const/4 v0, 0x1

    goto :goto_9
.end method

.method public static startLevel(II)I
    .registers 6

    .prologue
    const/16 v1, 0x63

    .line 528
    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwModel;->kind(I)Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v0

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->level:I

    .line 529
    if-gtz p0, :cond_b

    .line 531
    :cond_a
    :goto_a
    return v0

    .line 530
    :cond_b
    int-to-float v2, p0

    const v3, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 531
    if-lt v2, v0, :cond_a

    if-le v2, v1, :cond_1a

    move v0, v1

    goto :goto_a

    :cond_1a
    move v0, v2

    goto :goto_a
.end method

.method public static step(II)I
    .registers 4

    .prologue
    const/16 v0, 0x63

    .line 536
    const/16 v1, 0xf

    if-ge p0, v1, :cond_d

    const/4 v1, 0x1

    .line 537
    :goto_7
    mul-int/2addr v1, p1

    add-int/2addr v1, p0

    .line 538
    if-gez v1, :cond_15

    const/4 v0, 0x0

    :cond_c
    :goto_c
    return v0

    .line 536
    :cond_d
    const/16 v1, 0x28

    if-ge p0, v1, :cond_13

    const/4 v1, 0x2

    goto :goto_7

    :cond_13
    const/4 v1, 0x3

    goto :goto_7

    .line 538
    :cond_15
    if-gt v1, v0, :cond_c

    move v0, v1

    goto :goto_c
.end method

.method public static waveCycle()F
    .registers 2

    .prologue
    const/4 v0, 0x3

    .line 227
    invoke-static {v0, v0}, Lcom/isaigu/gymapp/bodytech/DwModel;->cycle(II)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method private static z(ZZZ)[Z
    .registers 5

    .prologue
    .line 308
    const/4 v0, 0x3

    new-array v0, v0, [Z

    const/4 v1, 0x0

    aput-boolean p0, v0, v1

    const/4 v1, 0x1

    aput-boolean p1, v0, v1

    const/4 v1, 0x2

    aput-boolean p2, v0, v1

    return-object v0
.end method

.method public static zoneFactor(II[ZD)F
    .registers 12

    .prologue
    const/4 v3, 0x0

    .line 484
    const/4 v0, -0x1

    .line 485
    sget-object v4, Lcom/isaigu/gymapp/bodytech/DwModel;->WAVE_ORDER:[I

    array-length v5, v4

    move v2, v3

    move v1, v3

    :goto_7
    if-ge v2, v5, :cond_18

    aget v3, v4, v2

    .line 486
    aget-boolean v6, p2, v3

    if-nez v6, :cond_12

    .line 485
    :goto_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 487
    :cond_12
    if-ne v3, p1, :cond_15

    move v0, v1

    .line 488
    :cond_15
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 490
    :cond_18
    if-gez v0, :cond_1c

    const/4 v0, 0x0

    :goto_1b
    return v0

    :cond_1c
    invoke-static {p0, v0, v1, p3, p4}, Lcom/isaigu/gymapp/bodytech/DwModel;->factor(IIID)F

    move-result v0

    goto :goto_1b
.end method

.method public static zoneOfSlider(I)I
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 28
    move v0, v2

    :goto_2
    const/4 v1, 0x3

    if-ge v0, v1, :cond_18

    .line 29
    sget-object v1, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE_SLIDERS:[[I

    aget-object v3, v1, v0

    array-length v4, v3

    move v1, v2

    :goto_b
    if-ge v1, v4, :cond_15

    aget v5, v3, v1

    .line 30
    if-ne v5, p0, :cond_12

    .line 33
    :goto_11
    return v0

    .line 29
    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 28
    :cond_15
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 33
    :cond_18
    const/4 v0, -0x1

    goto :goto_11
.end method
