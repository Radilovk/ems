.class public final Lcom/isaigu/gymapp/wearable/face/FaceProgram;
.super Ljava/lang/Object;
.source "FaceProgram.java"


# static fields
.field private static final ALL:[Lcom/isaigu/gymapp/wearable/face/FaceProgram;

.field public static final AUSSIE:I = 0x8

.field public static final BLUETENS:[I

.field public static final CALM:I = 0x7

.field public static final CHEEK:I = 0x0

.field public static final CHIN:I = 0x1

.field public static final CONTOUR:I = 0x5

.field public static final DRAIN:I = 0x2

.field public static final FIRM:I = 0x1

.field public static final FOREHEAD:I = 0x2

.field public static final JAW:I = 0x3

.field public static final JAW_RELAX:I = 0x4

.field public static final LIFT:I = 0x0

.field public static final OVAL:I = 0x6

.field public static final RELAX:I = 0x3

.field public static final SCULPT:I = 0x9

.field public static final SCULPT_DRAIN:I = 0x0

.field public static final SCULPT_LIFT:I = 0x1

.field public static final SCULPT_LIGHT:I = 0x2

.field public static final SCULPT_STAGES:[J

.field public static final XEMS:[I


# instance fields
.field public final evidence:I

.field public final gapEarly:I

.field public final gapLater:I

.field public final glyph:Ljava/lang/String;

.field public final hz:I

.field public final id:I

.field public final latin:Ljava/lang/String;

.field public final muscleBg:Ljava/lang/String;

.field public final muscleEn:Ljava/lang/String;

.field public final nameBg:Ljava/lang/String;

.field public final nameEn:Ljava/lang/String;

.field public final offS:I

.field public final onS:I

.field public final planned:I

.field public final sensory:Z

.field public final tagBg:Ljava/lang/String;

.field public final tagEn:Ljava/lang/String;

.field public final target:I

.field public final tint:I

.field public final weeks:I


# direct methods
.method static constructor <clinit>()V
    .registers 24

    .prologue
    .line 21
    const/16 v1, 0x8

    new-array v1, v1, [I

    fill-array-data v1, :array_1e6

    sput-object v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->XEMS:[I

    .line 23
    const/16 v1, 0xa

    new-array v1, v1, [I

    fill-array-data v1, :array_1fa

    sput-object v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->BLUETENS:[I

    .line 29
    const/4 v1, 0x3

    new-array v1, v1, [J

    fill-array-data v1, :array_212

    sput-object v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->SCULPT_STAGES:[J

    .line 188
    const/16 v1, 0xa

    new-array v0, v1, [Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    move-object/from16 v22, v0

    const/16 v23, 0x0

    new-instance v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    const/16 v2, 0x9

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, "Face Sculpt"

    const-string v6, "Face Sculpt"

    const-string v7, "\u0414\u0440\u0435\u043d\u0430\u0436, \u043b\u0438\u0444\u0442\u0438\u043d\u0433 \u0438 \u0441\u0432\u0435\u0442\u043b\u0438\u043d\u0430 \u0432 \u0435\u0434\u043d\u0430 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430"

    const-string v8, "Drainage, lift and light in one session"

    const-string v9, "\u0421\u043a\u0443\u043b\u0438\u0442\u0435, \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430 \u0438 \u043a\u043e\u0436\u0430\u0442\u0430 \u043d\u0430 \u043b\u0438\u0446\u0435\u0442\u043e"

    const-string v10, "Cheekbones, chin and the skin of the face"

    const-string v11, "m. zygomaticus \u00b7 m. digastricus \u00b7 LED 633\u20131072 nm"

    const/16 v12, 0x46

    const/4 v13, 0x3

    const/4 v14, 0x6

    const v15, -0xa28d

    const-string v16, "\u2726"

    const/16 v17, 0x2

    const/16 v18, 0x2

    const/16 v19, 0x2

    const/16 v20, 0xc

    const/16 v21, 0x24

    invoke-direct/range {v1 .. v21}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;-><init>(IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;IIIII)V

    aput-object v1, v22, v23

    const/16 v23, 0x1

    new-instance v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, "\u041b\u0438\u0444\u0442\u0438\u043d\u0433 \u043d\u0430 \u0441\u043a\u0443\u043b\u0438\u0442\u0435"

    const-string v6, "Cheekbone lift"

    const-string v7, "\u0418\u0437\u0440\u0430\u0437\u0438\u0442\u0435\u043b\u043d\u0438 \u0441\u043a\u0443\u043b\u0438, \u043f\u043e-\u043c\u0435\u043a\u0430 \u0433\u044a\u043d\u043a\u0430"

    const-string v8, "Defined cheekbones, a softer fold"

    const-string v9, "\u041c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u043d\u0430 \u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u0438 \u0433\u043e\u0440\u043d\u0430\u0442\u0430 \u0443\u0441\u0442\u043d\u0430"

    const-string v10, "Cheekbone and upper-lip muscles"

    const-string v11, "m. zygomaticus major et minor \u00b7 m. levator labii sup."

    const/16 v12, 0x46

    const/4 v13, 0x3

    const/4 v14, 0x6

    const v15, -0x906f

    const-string v16, "\u2197"

    const/16 v17, 0x3

    const/16 v18, 0x2

    const/16 v19, 0x1

    const/16 v20, 0xc

    const/16 v21, 0x38

    invoke-direct/range {v1 .. v21}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;-><init>(IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;IIIII)V

    aput-object v1, v22, v23

    const/16 v23, 0x2

    new-instance v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    const/16 v2, 0x8

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, "Aussie \u043b\u0438\u0444\u0442\u0438\u043d\u0433"

    const-string v6, "Aussie lift"

    const-string v7, "\u041f\u043e-\u0441\u0438\u043b\u043d\u043e \u0441\u0432\u0438\u0432\u0430\u043d\u0435 \u043d\u0430 \u0441\u043a\u0443\u043b\u0438\u0442\u0435, \u043f\u043e-\u043c\u0435\u043a\u043e \u0443\u0441\u0435\u0449\u0430\u043d\u0435"

    const-string v8, "A stronger cheek contraction, a softer feel"

    const-string v9, "\u041c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u043d\u0430 \u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u0438 \u0433\u043e\u0440\u043d\u0430\u0442\u0430 \u0443\u0441\u0442\u043d\u0430"

    const-string v10, "Cheekbone and upper-lip muscles"

    const-string v11, "m. zygomaticus major et minor \u00b7 m. levator labii sup."

    const/16 v12, 0x32

    const/4 v13, 0x3

    const/4 v14, 0x6

    const/16 v15, -0x75b4

    const-string v16, "\u2248"

    const/16 v17, 0x2

    const/16 v18, 0x2

    const/16 v19, 0x1

    const/16 v20, 0xc

    const/16 v21, 0x38

    invoke-direct/range {v1 .. v21}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;-><init>(IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;IIIII)V

    aput-object v1, v22, v23

    const/16 v23, 0x3

    new-instance v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, "\u0422\u043e\u043d\u0443\u0441 \u0438 \u0441\u0442\u0435\u0433\u043d\u0430\u0442\u043e\u0441\u0442"

    const-string v6, "Tone & firmness"

    const-string v7, "\u041f\u043e\u0434\u0434\u044a\u0440\u0436\u0430 \u0435\u0444\u0435\u043a\u0442\u0430 \u043e\u0442 \u043b\u0438\u0444\u0442\u0438\u043d\u0433\u0430"

    const-string v8, "Keeps the lift\'s effect"

    const-string v9, "\u041c\u0438\u043c\u0438\u0447\u0435\u0441\u043a\u0438\u0442\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u043d\u0430 \u0431\u0443\u0437\u0438\u0442\u0435"

    const-string v10, "The cheeks\' expression muscles"

    const-string v11, "mm. faciei"

    const/16 v12, 0x23

    const/4 v13, 0x5

    const/4 v14, 0x5

    const v15, -0x3f7b04

    const-string v16, "\u25c7"

    const/16 v17, 0x2

    const/16 v18, 0x3

    const/16 v19, 0x3

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-direct/range {v1 .. v21}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;-><init>(IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;IIIII)V

    aput-object v1, v22, v23

    const/16 v23, 0x4

    new-instance v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, "\u041b\u0438\u043c\u0444\u043e\u0434\u0440\u0435\u043d\u0430\u0436 \u043d\u0430 \u043b\u0438\u0446\u0435\u0442\u043e"

    const-string v6, "Facial lymph drainage"

    const-string v7, "\u041f\u043e-\u043c\u0430\u043b\u043a\u043e \u043f\u043e\u0434\u043f\u0443\u0445\u0432\u0430\u043d\u0435, \u0441\u0432\u0435\u0436 \u0442\u0435\u043d"

    const-string v8, "Less puffiness, a fresh complexion"

    const-string v9, "\u041c\u0438\u043c\u0438\u0447\u0435\u0441\u043a\u0438\u0442\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u043d\u0430 \u0431\u0443\u0437\u0438\u0442\u0435"

    const-string v10, "The cheeks\' expression muscles"

    const-string v11, "m. zygomaticus \u00b7 m. buccinator"

    const/16 v12, 0x1e

    const/4 v13, 0x1

    const/4 v14, 0x2

    const v15, -0xc74208

    const-string v16, "\u224b"

    const/16 v17, 0x2

    const/16 v18, 0x1

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-direct/range {v1 .. v21}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;-><init>(IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;IIIII)V

    aput-object v1, v22, v23

    const/16 v23, 0x5

    new-instance v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    const/4 v2, 0x6

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, "\u0421\u043a\u0443\u043b\u043f\u0442\u0443\u0440\u0438\u0440\u0430\u043d\u0435 \u043d\u0430 \u043b\u0438\u0446\u0435\u0442\u043e"

    const-string v6, "Face sculpting"

    const-string v7, "\u041e\u0444\u043e\u0440\u043c\u044f \u0438 \u0441\u0442\u044f\u0433\u0430 \u043a\u043e\u043d\u0442\u0443\u0440\u0430 \u043d\u0430 \u043b\u0438\u0446\u0435\u0442\u043e"

    const-string v8, "Shapes and firms the face contour"

    const-string v9, "\u041c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u043d\u0430 \u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u0438 \u043f\u043e\u0434 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430"

    const-string v10, "Cheekbone and under-chin muscles"

    const-string v11, "m. zygomaticus \u00b7 m. digastricus"

    const/16 v12, 0x46

    const/4 v13, 0x3

    const/4 v14, 0x6

    const v15, -0x48e7b

    const-string v16, "\u25ce"

    const/16 v17, 0x2

    const/16 v18, 0x2

    const/16 v19, 0x1

    const/16 v20, 0xc

    const/16 v21, 0x38

    invoke-direct/range {v1 .. v21}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;-><init>(IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;IIIII)V

    aput-object v1, v22, v23

    const/16 v23, 0x6

    new-instance v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    const/4 v2, 0x7

    const/4 v3, 0x2

    const/4 v4, 0x1

    const-string v5, "\u0421\u0432\u0435\u0436\u043e \u043b\u0438\u0446\u0435"

    const-string v6, "Fresh face"

    const-string v7, "\u041e\u0442\u043f\u0443\u0441\u043a\u0430 \u043d\u0430\u043f\u0440\u0435\u0436\u0435\u043d\u0438\u0435\u0442\u043e \u0432 \u0447\u0435\u043b\u043e\u0442\u043e \u0438 \u0447\u0435\u043b\u044e\u0441\u0442\u0442\u0430"

    const-string v8, "Eases tension in the forehead and jaw"

    const-string v9, "\u0427\u0435\u043b\u043e\u0442\u043e \u0438 \u0434\u044a\u0432\u043a\u0430\u0442\u0435\u043b\u043d\u0438\u0442\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438"

    const-string v10, "The forehead and the jaw muscles"

    const-string v11, "n. supraorbitalis \u00b7 m. masseter"

    const/16 v12, 0x64

    const/4 v13, 0x0

    const/4 v14, 0x0

    const v15, -0xd22b41

    const-string v16, "\u25cc"

    const/16 v17, 0x2

    const/16 v18, 0x1

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-direct/range {v1 .. v21}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;-><init>(IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;IIIII)V

    aput-object v1, v22, v23

    const/16 v23, 0x7

    new-instance v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const-string v5, "\u0411\u043e\u0442\u043e\u043a\u0441 \u0435\u0444\u0435\u043a\u0442"

    const-string v6, "Botox effect"

    const-string v7, "\u041e\u0442\u043f\u0443\u0441\u043a\u0430 \u043c\u0438\u043c\u0438\u0447\u0435\u0441\u043a\u0438\u0442\u0435 \u043b\u0438\u043d\u0438\u0438, \u0431\u0435\u0437 \u0438\u0433\u043b\u0430"

    const-string v8, "Softens expression lines, no needle"

    const-string v9, "\u041c\u0438\u043c\u0438\u0447\u0435\u0441\u043a\u0438\u0442\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u043d\u0430 \u0447\u0435\u043b\u043e\u0442\u043e"

    const-string v10, "The forehead\'s expression muscles"

    const-string v11, "n. supraorbitalis \u00b7 n. supratrochlearis"

    const/16 v12, 0x64

    const/4 v13, 0x0

    const/4 v14, 0x0

    const v15, -0xa4fdf

    const-string v16, "\u223f"

    const/16 v17, 0x2

    const/16 v18, 0x1

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-direct/range {v1 .. v21}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;-><init>(IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;IIIII)V

    aput-object v1, v22, v23

    const/16 v23, 0x8

    new-instance v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x1

    const-string v5, "\u0420\u0435\u043b\u0430\u043a\u0441\u0430\u0446\u0438\u044f \u043d\u0430 \u0447\u0435\u043b\u044e\u0441\u0442\u0442\u0430"

    const-string v6, "Jaw relaxation"

    const-string v7, "\u041e\u0442\u043f\u0443\u0441\u043a\u0430 \u0434\u044a\u0432\u043a\u0430\u0442\u0435\u043b\u043d\u0438\u0442\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438"

    const-string v8, "Relaxes the jaw muscles"

    const-string v9, "\u0414\u044a\u0432\u043a\u0430\u0442\u0435\u043b\u043d\u0438\u0442\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438"

    const-string v10, "The jaw muscles"

    const-string v11, "m. masseter"

    const/4 v12, 0x2

    const/4 v13, 0x0

    const/4 v14, 0x0

    const v15, -0xcb2c67

    const-string v16, "\u25e0"

    const/16 v17, 0x2

    const/16 v18, 0x2

    const/16 v19, 0x2

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-direct/range {v1 .. v21}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;-><init>(IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;IIIII)V

    aput-object v1, v22, v23

    const/16 v23, 0x9

    new-instance v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    const/4 v2, 0x5

    const/4 v3, 0x1

    const/4 v4, 0x0

    const-string v5, "\u0421\u0442\u0435\u0433\u043d\u0430\u0442 \u043f\u0440\u043e\u0444\u0438\u043b"

    const-string v6, "Firm profile"

    const-string v7, "\u041e\u0444\u043e\u0440\u043c\u044f \u043b\u0438\u043d\u0438\u044f\u0442\u0430 \u043f\u043e\u0434 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430"

    const-string v8, "Defines the line under the chin"

    const-string v9, "\u041c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u043f\u043e\u0434 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430"

    const-string v10, "The muscles under the chin"

    const-string v11, "m. digastricus \u00b7 m. mylohyoideus"

    const/16 v12, 0x1e

    const/4 v13, 0x4

    const/16 v14, 0x8

    const v15, -0x7e7308

    const-string v16, "\u25e1"

    const/16 v17, 0x1

    const/16 v18, 0x2

    const/16 v19, 0x2

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-direct/range {v1 .. v21}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;-><init>(IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;IIIII)V

    aput-object v1, v22, v23

    sput-object v22, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->ALL:[Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    return-void

    .line 21
    :array_1e6
    .array-data 4
        0x0
        0x6
        0x1
        0x2
        0x3
        0x7
        0x4
        0x5
    .end array-data

    .line 23
    :array_1fa
    .array-data 4
        0x9
        0x0
        0x8
        0x6
        0x1
        0x2
        0x3
        0x7
        0x4
        0x5
    .end array-data

    .line 29
    :array_212
    .array-data 8
        0x493e0
        0x927c0
        0x927c0
    .end array-data
.end method

.method private constructor <init>(IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;IIIII)V
    .registers 22

    .prologue
    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    iput p1, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    .line 167
    iput p2, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->target:I

    .line 168
    iput-boolean p3, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->sensory:Z

    .line 169
    iput-object p4, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->nameBg:Ljava/lang/String;

    .line 170
    iput-object p5, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->nameEn:Ljava/lang/String;

    .line 171
    iput-object p6, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->tagBg:Ljava/lang/String;

    .line 172
    iput-object p7, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->tagEn:Ljava/lang/String;

    .line 173
    iput-object p8, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->muscleBg:Ljava/lang/String;

    .line 174
    iput-object p9, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->muscleEn:Ljava/lang/String;

    .line 175
    iput-object p10, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->latin:Ljava/lang/String;

    .line 176
    iput p11, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->hz:I

    .line 177
    iput p12, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->onS:I

    .line 178
    iput p13, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->offS:I

    .line 179
    iput p14, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->tint:I

    .line 180
    move-object/from16 v0, p15

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->glyph:Ljava/lang/String;

    .line 181
    move/from16 v0, p16

    iput v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->evidence:I

    .line 182
    move/from16 v0, p17

    iput v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->gapEarly:I

    .line 183
    move/from16 v0, p18

    iput v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->gapLater:I

    .line 184
    move/from16 v0, p19

    iput v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->weeks:I

    .line 185
    move/from16 v0, p20

    iput v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->planned:I

    .line 186
    return-void
.end method

.method public static get(I)Lcom/isaigu/gymapp/wearable/face/FaceProgram;
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 242
    sget-object v3, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->ALL:[Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    array-length v4, v3

    move v1, v2

    :goto_5
    if-ge v1, v4, :cond_12

    aget-object v0, v3, v1

    .line 243
    iget v5, v0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    if-ne v5, p0, :cond_e

    .line 247
    :goto_d
    return-object v0

    .line 242
    :cond_e
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_5

    .line 247
    :cond_12
    sget-object v0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->ALL:[Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    aget-object v0, v0, v2

    goto :goto_d
.end method

.method public static sculptDo(IJZZ)Ljava/lang/String;
    .registers 8

    .prologue
    .line 79
    packed-switch p0, :pswitch_data_66

    .line 91
    if-eqz p4, :cond_45

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041c\u0430\u0441\u043a\u0430\u0442\u0430: \u0441\u0432\u0430\u043b\u0438 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438\u0442\u0435 \u043e\u0442 \u0431\u0443\u0437\u0438\u0442\u0435"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 91
    if-eqz p3, :cond_42

    const-string v0, " (3 \u043e\u0441\u0442\u0430\u0432\u0430 \u043f\u043e\u0434 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430)"

    :goto_14
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 \u0441\u043b\u043e\u0436\u0438 \u043c\u0430\u0441\u043a\u0430\u0442\u0430 \u00b7 \u0437\u0430\u0434\u0440\u044a\u0436 \u23fb \u2192 F1 \u00b7 \u0437\u0430\u0434\u0440\u044a\u0436 EMS \u2192 L1, \u043a\u0430\u0447\u0432\u0430\u0439 \u0434\u043e \u043f\u0440\u0438\u044f\u0442\u043d\u043e \u043f\u043e\u0442\u0440\u0435\u043f\u0432\u0430\u043d\u0435."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_22
    return-object v0

    .line 81
    :pswitch_23
    if-eqz p4, :cond_28

    const-string v0, "\u0414\u0440\u0435\u043d\u0430\u0436 \u2014 \u0431\u0443\u0437\u0438\u0442\u0435 \u0438 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430 \u043f\u043e\u043c\u043f\u044f\u0442 \u0442\u0435\u0447\u043d\u043e\u0441\u0442\u0442\u0430 \u043a\u044a\u043c \u043b\u0438\u043c\u0444\u043d\u0438\u0442\u0435 \u0432\u044a\u0437\u043b\u0438. \u041a\u043b\u0438\u0435\u043d\u0442\u044a\u0442 \u0435 \u043e\u0442\u043f\u0443\u0441\u043d\u0430\u0442."

    goto :goto_22

    .line 82
    :cond_28
    const-string v0, "Drainage \u2014 the cheeks and the chin pump the fluid towards the lymph nodes. The client relaxes."

    goto :goto_22

    .line 84
    :pswitch_2b
    const-wide/32 v0, 0xea60

    cmp-long v0, p1, v0

    if-gtz v0, :cond_3a

    .line 85
    if-eqz p4, :cond_37

    const-string v0, "\u0421\u043b\u0435\u0434 \u043c\u0438\u043d\u0443\u0442\u0430 \u2014 \u043c\u0430\u0441\u043a\u0430\u0442\u0430. \u041f\u043e\u0434\u0433\u043e\u0442\u0432\u0438 \u044f: \u0437\u0430\u0440\u0435\u0434\u0435\u043d\u0430, \u043b\u0435\u043d\u0442\u0438\u0442\u0435 \u0440\u0430\u0437\u0445\u043b\u0430\u0431\u0435\u043d\u0438, \u0434\u043e \u043a\u043b\u0438\u0435\u043d\u0442\u0430."

    goto :goto_22

    .line 86
    :cond_37
    const-string v0, "The mask in a minute. Get it ready: charged, straps loose, next to the client."

    goto :goto_22

    .line 88
    :cond_3a
    if-eqz p4, :cond_3f

    const-string v0, "\u041b\u0438\u0444\u0442\u0438\u043d\u0433 \u2014 \u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u0440\u0430\u0431\u043e\u0442\u044f\u0442 3 s, \u043f\u043e\u0447\u0438\u0432\u0430\u0442 6 s. \u042a\u0433\u044a\u043b\u044a\u0442 \u043d\u0430 \u0443\u0441\u0442\u0430\u0442\u0430 \u0441\u0435 \u043f\u043e\u0432\u0434\u0438\u0433\u0430, \u0431\u0435\u0437 \u043c\u0438\u0433\u0430\u043d\u0435."

    goto :goto_22

    .line 89
    :cond_3f
    const-string v0, "Lift \u2014 the cheekbones work 3 s, rest 6 s. The mouth corner lifts, no blinking."

    goto :goto_22

    .line 91
    :cond_42
    const-string v0, ""

    goto :goto_14

    .line 94
    :cond_45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "The mask: take the pads off the cheeks"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 93
    if-eqz p3, :cond_63

    const-string v0, " (3 stays under the chin)"

    :goto_54
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 put the mask on \u00b7 hold \u23fb \u2192 F1 \u00b7 hold EMS \u2192 L1, raise to a pleasant twitch."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_22

    :cond_63
    const-string v0, ""

    goto :goto_54

    .line 79
    :pswitch_data_66
    .packed-switch 0x0
        :pswitch_23
        :pswitch_2b
    .end packed-switch
.end method

.method public static sculptMs()J
    .registers 8

    .prologue
    .line 34
    const-wide/16 v2, 0x0

    .line 35
    sget-object v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->SCULPT_STAGES:[J

    array-length v4, v1

    const/4 v0, 0x0

    :goto_6
    if-ge v0, v4, :cond_e

    aget-wide v6, v1, v0

    .line 36
    add-long/2addr v2, v6

    .line 35
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 38
    :cond_e
    return-wide v2
.end method

.method public static sculptStage(J)I
    .registers 8

    .prologue
    .line 43
    const-wide/16 v2, 0x0

    .line 44
    const/4 v0, 0x0

    :goto_3
    sget-object v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->SCULPT_STAGES:[J

    array-length v1, v1

    if-ge v0, v1, :cond_15

    .line 45
    sget-object v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->SCULPT_STAGES:[J

    aget-wide v4, v1, v0

    add-long/2addr v2, v4

    .line 46
    cmp-long v1, p0, v2

    if-gez v1, :cond_12

    .line 50
    :goto_11
    return v0

    .line 44
    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 50
    :cond_15
    sget-object v0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->SCULPT_STAGES:[J

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_11
.end method

.method public static sculptStageLeft(J)J
    .registers 10

    .prologue
    const-wide/16 v4, 0x0

    .line 55
    .line 56
    const/4 v0, 0x0

    move-wide v2, v4

    :goto_4
    sget-object v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->SCULPT_STAGES:[J

    array-length v1, v1

    if-ge v0, v1, :cond_14

    .line 57
    sget-object v1, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->SCULPT_STAGES:[J

    aget-wide v6, v1, v0

    add-long/2addr v2, v6

    .line 58
    cmp-long v1, p0, v2

    if-gez v1, :cond_15

    .line 59
    sub-long v4, v2, p0

    .line 62
    :cond_14
    return-wide v4

    .line 56
    :cond_15
    add-int/lit8 v0, v0, 0x1

    goto :goto_4
.end method

.method public static sculptStageName(IZ)Ljava/lang/String;
    .registers 3

    .prologue
    .line 67
    packed-switch p0, :pswitch_data_1c

    .line 70
    if-eqz p1, :cond_18

    const-string v0, "\u0421\u0432\u0435\u0442\u043b\u0438\u043d\u0430"

    :goto_7
    return-object v0

    .line 68
    :pswitch_8
    if-eqz p1, :cond_d

    const-string v0, "\u0414\u0440\u0435\u043d\u0430\u0436"

    goto :goto_7

    :cond_d
    const-string v0, "Drainage"

    goto :goto_7

    .line 69
    :pswitch_10
    if-eqz p1, :cond_15

    const-string v0, "\u041b\u0438\u0444\u0442\u0438\u043d\u0433"

    goto :goto_7

    :cond_15
    const-string v0, "Lift"

    goto :goto_7

    .line 70
    :cond_18
    const-string v0, "Light"

    goto :goto_7

    .line 67
    nop

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_8
        :pswitch_10
    .end packed-switch
.end method

.method public static siteName(IZ)Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v3, 0x1

    const/16 v5, 0x9

    const/4 v4, 0x0

    .line 137
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u0441\u043a\u0443\u043b\u0430 \u00b7 \u043b\u044f\u0432\u0430"

    aput-object v1, v0, v4

    const-string v1, "\u0441\u043a\u0443\u043b\u0430 \u00b7 \u0434\u044f\u0441\u043d\u0430"

    aput-object v1, v0, v3

    const-string v1, "\u043d\u0430\u0437\u043e\u043b\u0430\u0431\u0438\u0430\u043b\u043d\u0430 \u00b7 \u043b\u044f\u0432\u0430"

    aput-object v1, v0, v6

    const-string v1, "\u043d\u0430\u0437\u043e\u043b\u0430\u0431\u0438\u0430\u043b\u043d\u0430 \u00b7 \u0434\u044f\u0441\u043d\u0430"

    aput-object v1, v0, v7

    const/4 v1, 0x4

    const-string v2, "\u0434\u043e\u043b\u043d\u0430 \u0431\u0443\u0437\u0430 \u00b7 \u043b\u044f\u0432\u0430"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "\u0434\u043e\u043b\u043d\u0430 \u0431\u0443\u0437\u0430 \u00b7 \u0434\u044f\u0441\u043d\u0430"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "\u0447\u0435\u043b\u044e\u0441\u0442 \u00b7 \u043b\u044f\u0432\u0430"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "\u0447\u0435\u043b\u044e\u0441\u0442 \u00b7 \u0434\u044f\u0441\u043d\u0430"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "\u0447\u0435\u043b\u043e"

    aput-object v2, v0, v1

    const-string v1, "\u043f\u043e\u0434 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430"

    aput-object v1, v0, v5

    .line 139
    const/16 v1, 0xa

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "cheekbone \u00b7 left"

    aput-object v2, v1, v4

    const-string v2, "cheekbone \u00b7 right"

    aput-object v2, v1, v3

    const-string v2, "nasolabial \u00b7 left"

    aput-object v2, v1, v6

    const-string v2, "nasolabial \u00b7 right"

    aput-object v2, v1, v7

    const/4 v2, 0x4

    const-string v3, "lower cheek \u00b7 left"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "lower cheek \u00b7 right"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "jaw \u00b7 left"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "jaw \u00b7 right"

    aput-object v3, v1, v2

    const/16 v2, 0x8

    const-string v3, "forehead"

    aput-object v3, v1, v2

    const-string v2, "under the chin"

    aput-object v2, v1, v5

    .line 141
    if-eqz p1, :cond_77

    :goto_6c
    invoke-static {v5, p0}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    aget-object v0, v0, v1

    return-object v0

    :cond_77
    move-object v0, v1

    goto :goto_6c
.end method


# virtual methods
.method public bluetensSites()[I
    .registers 6

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    const/4 v1, 0x3

    .line 121
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    packed-switch v0, :pswitch_data_36

    .line 131
    :pswitch_9
    new-array v0, v3, [I

    const/16 v1, 0x9

    aput v1, v0, v2

    :goto_f
    return-object v0

    .line 124
    :pswitch_10
    new-array v0, v4, [I

    fill-array-data v0, :array_4e

    goto :goto_f

    .line 126
    :pswitch_16
    new-array v0, v1, [I

    fill-array-data v0, :array_56

    goto :goto_f

    .line 127
    :pswitch_1c
    new-array v0, v1, [I

    fill-array-data v0, :array_60

    goto :goto_f

    .line 128
    :pswitch_22
    new-array v0, v3, [I

    const/16 v1, 0x8

    aput v1, v0, v2

    goto :goto_f

    .line 129
    :pswitch_29
    new-array v0, v1, [I

    fill-array-data v0, :array_6a

    goto :goto_f

    .line 130
    :pswitch_2f
    new-array v0, v4, [I

    fill-array-data v0, :array_74

    goto :goto_f

    .line 121
    nop

    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_10
        :pswitch_10
        :pswitch_1c
        :pswitch_22
        :pswitch_2f
        :pswitch_9
        :pswitch_16
        :pswitch_29
        :pswitch_10
        :pswitch_16
    .end packed-switch

    .line 124
    :array_4e
    .array-data 4
        0x0
        0x1
    .end array-data

    .line 126
    :array_56
    .array-data 4
        0x0
        0x1
        0x9
    .end array-data

    .line 127
    :array_60
    .array-data 4
        0x0
        0x1
        0x9
    .end array-data

    .line 129
    :array_6a
    .array-data 4
        0x8
        0x6
        0x7
    .end array-data

    .line 130
    :array_74
    .array-data 4
        0x6
        0x7
    .end array-data
.end method

.method public carrier()Z
    .registers 3

    .prologue
    .line 100
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public course(Z)Ljava/lang/String;
    .registers 3

    .prologue
    .line 292
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    packed-switch v0, :pswitch_data_4e

    .line 302
    :pswitch_5
    if-eqz p1, :cond_4a

    const-string v0, "3 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e"

    :goto_9
    return-object v0

    .line 294
    :pswitch_a
    if-eqz p1, :cond_f

    const-string v0, "\u043a\u0443\u0440\u0441 12 \u0441\u0435\u0434\u043c\u0438\u0446\u0438"

    goto :goto_9

    :cond_f
    const-string v0, "12-week course"

    goto :goto_9

    .line 295
    :pswitch_12
    if-eqz p1, :cond_17

    const-string v0, "3 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e \u00b7 12 \u0441\u0435\u0434\u043c."

    goto :goto_9

    :cond_17
    const-string v0, "3 times a week \u00b7 12 wk"

    goto :goto_9

    .line 296
    :pswitch_1a
    if-eqz p1, :cond_1f

    const-string v0, "2\u20133 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e"

    goto :goto_9

    :cond_1f
    const-string v0, "2\u20133 times a week"

    goto :goto_9

    .line 297
    :pswitch_22
    if-eqz p1, :cond_27

    const-string v0, "\u0441\u0443\u0442\u0440\u0438\u043d \u00b7 \u043f\u0440\u0435\u0434\u0438 \u0441\u044a\u0431\u0438\u0442\u0438\u0435"

    goto :goto_9

    :cond_27
    const-string v0, "mornings \u00b7 before an event"

    goto :goto_9

    .line 298
    :pswitch_2a
    if-eqz p1, :cond_2f

    const-string v0, "\u043a\u0443\u0440\u0441 12 \u0441\u0435\u0434\u043c\u0438\u0446\u0438"

    goto :goto_9

    :cond_2f
    const-string v0, "12-week course"

    goto :goto_9

    .line 299
    :pswitch_32
    if-eqz p1, :cond_37

    const-string v0, "20 \u043c\u0438\u043d \u00b7 \u0432\u0435\u0447\u0435\u0440"

    goto :goto_9

    :cond_37
    const-string v0, "20 min \u00b7 evenings"

    goto :goto_9

    .line 300
    :pswitch_3a
    if-eqz p1, :cond_3f

    const-string v0, "20 \u043c\u0438\u043d \u0434\u043d\u0435\u0432\u043d\u043e"

    goto :goto_9

    :cond_3f
    const-string v0, "20 min daily"

    goto :goto_9

    .line 301
    :pswitch_42
    if-eqz p1, :cond_47

    const-string v0, "\u043f\u0440\u0438 \u043d\u0430\u043f\u0440\u0435\u0436\u0435\u043d\u0438\u0435"

    goto :goto_9

    :cond_47
    const-string v0, "when tense"

    goto :goto_9

    .line 302
    :cond_4a
    const-string v0, "3 times a week"

    goto :goto_9

    .line 292
    nop

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_a
        :pswitch_1a
        :pswitch_22
        :pswitch_3a
        :pswitch_42
        :pswitch_5
        :pswitch_2a
        :pswitch_32
        :pswitch_a
        :pswitch_12
    .end packed-switch
.end method

.method public evidenceText(Z)Ljava/lang/String;
    .registers 3

    .prologue
    .line 312
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->evidence:I

    packed-switch v0, :pswitch_data_1e

    .line 315
    if-eqz p1, :cond_1a

    const-string v0, "\u25cf\u25cb\u25cb \u0444\u0438\u0437\u0438\u043e\u043b\u043e\u0433\u0438\u0447\u043d\u0430 \u043b\u043e\u0433\u0438\u043a\u0430, \u0435\u0444\u0435\u043a\u0442\u044a\u0442 \u043d\u0435 \u0435 \u0438\u0437\u043c\u0435\u0440\u0435\u043d"

    :goto_9
    return-object v0

    .line 313
    :pswitch_a
    if-eqz p1, :cond_f

    const-string v0, "\u25cf\u25cf\u25cf \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e \u0432 \u043a\u043b\u0438\u043d\u0438\u0447\u043d\u043e \u043f\u0440\u043e\u0443\u0447\u0432\u0430\u043d\u0435 \u043d\u0430 \u043b\u0438\u0446\u0435\u0442\u043e"

    goto :goto_9

    :cond_f
    const-string v0, "\u25cf\u25cf\u25cf shown in a clinical trial on the face"

    goto :goto_9

    .line 314
    :pswitch_12
    if-eqz p1, :cond_17

    const-string v0, "\u25cf\u25cf\u25cb \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e \u0437\u0430 \u0441\u044a\u0449\u0438\u044f \u043c\u0435\u0445\u0430\u043d\u0438\u0437\u044a\u043c \u0432 \u0434\u0440\u0443\u0433\u0438 \u043e\u0431\u043b\u0430\u0441\u0442\u0438"

    goto :goto_9

    :cond_17
    const-string v0, "\u25cf\u25cf\u25cb the mechanism is proven elsewhere"

    goto :goto_9

    .line 315
    :cond_1a
    const-string v0, "\u25cf\u25cb\u25cb physiological rationale, effect not measured"

    goto :goto_9

    .line 312
    nop

    :pswitch_data_1e
    .packed-switch 0x2
        :pswitch_12
        :pswitch_a
    .end packed-switch
.end method

.method public how(Z)Ljava/lang/String;
    .registers 3

    .prologue
    .line 321
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    packed-switch v0, :pswitch_data_56

    .line 404
    :pswitch_5
    if-eqz p1, :cond_52

    const-string v0, "\u0421\u0442\u044f\u0433\u0430\u043d\u0435 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u043f\u043e\u0434 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430 \u2014 \u0442\u0435 \u043e\u0444\u043e\u0440\u043c\u044f\u0442 \u043b\u0438\u043d\u0438\u044f\u0442\u0430 \u043c\u0435\u0436\u0434\u0443 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430 \u0438 \u0448\u0438\u044f\u0442\u0430.\n\n\u041f\u0440\u043e\u0444\u0438\u043b\u044a\u0442 \u0438\u0437\u0433\u043b\u0435\u0436\u0434\u0430 \u043f\u043e-\u0441\u0442\u0435\u0433\u043d\u0430\u0442 \u0438 \u043e\u0444\u043e\u0440\u043c\u0435\u043d.\n\n\u041a\u043b\u0438\u0435\u043d\u0442\u044a\u0442 \u0441\u0435\u0434\u0438 \u0438 \u043d\u0435 \u044f\u0434\u0435 \u0438 \u043d\u0435 \u043f\u0438\u0435 \u043f\u043e \u0432\u0440\u0435\u043c\u0435 \u043d\u0430 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430\u0442\u0430."

    :goto_9
    return-object v0

    .line 323
    :pswitch_a
    if-eqz p1, :cond_f

    const-string v0, "\u0415\u043b\u0435\u043a\u0442\u0440\u043e\u0441\u0442\u0438\u043c\u0443\u043b\u0430\u0446\u0438\u044f \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u043d\u0430 \u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u0438 \u0433\u043e\u0440\u043d\u0430\u0442\u0430 \u0443\u0441\u0442\u043d\u0430. \u041c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u0441\u0435 \u0441\u044a\u043a\u0440\u0430\u0449\u0430\u0432\u0430\u0442 \u0441\u0430\u043c\u0438 \u2014 3 \u0441\u0435\u043a\u0443\u043d\u0434\u0438 \u0440\u0430\u0431\u043e\u0442\u0430, 6 \u0441\u0435\u043a\u0443\u043d\u0434\u0438 \u043e\u0442\u0434\u0438\u0445, \u0431\u0435\u0437 \u0443\u0441\u0438\u043b\u0438\u0435 \u043e\u0442 \u043a\u043b\u0438\u0435\u043d\u0442\u0430 \u0438 \u0431\u0435\u0437 \u043c\u0438\u043c\u0438\u0447\u0435\u0441\u043a\u0438 \u0431\u0440\u044a\u0447\u043a\u0438.\n\n\u0421 \u0432\u0441\u0435\u043a\u0438 \u043a\u0443\u0440\u0441 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u0441\u0442\u0430\u0432\u0430\u0442 \u043f\u043e-\u043f\u043b\u044a\u0442\u043d\u0438 \u0438 \u043f\u043e\u0432\u0434\u0438\u0433\u0430\u0442 \u0442\u044a\u043a\u0430\u043d\u0438\u0442\u0435 \u043e\u0442\u0432\u044a\u0442\u0440\u0435: \u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u0441\u0430 \u043f\u043e-\u0438\u0437\u0440\u0430\u0437\u0438\u0442\u0435\u043b\u043d\u0438, \u043d\u0430\u0437\u043e\u043b\u0430\u0431\u0438\u0430\u043b\u043d\u0430\u0442\u0430 \u0433\u044a\u043d\u043a\u0430 \u2014 \u043f\u043e-\u043c\u0435\u043a\u0430, \u043b\u0438\u0446\u0435\u0442\u043e \u0438\u0437\u0433\u043b\u0435\u0436\u0434\u0430 \u0441\u0442\u0435\u0433\u043d\u0430\u0442\u043e \u0438 \u043e\u0442\u043f\u043e\u0447\u0438\u043d\u0430\u043b\u043e. \u0412 \u043a\u043b\u0438\u043d\u0438\u0447\u043d\u043e \u043f\u0440\u043e\u0443\u0447\u0432\u0430\u043d\u0435 \u0437\u0430 12 \u0441\u0435\u0434\u043c\u0438\u0446\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u044a\u0442 \u0435 \u0441\u0442\u0430\u043d\u0430\u043b \u0441 \u043e\u043a\u043e\u043b\u043e 18 % \u043f\u043e-\u043f\u043b\u044a\u0442\u0435\u043d.\n\n\u041a\u0443\u0440\u0441 12 \u0441\u0435\u0434\u043c\u0438\u0446\u0438, \u043f\u043e\u0441\u043b\u0435 \u201e\u0422\u043e\u043d\u0443\u0441 \u0438 \u0441\u0442\u0435\u0433\u043d\u0430\u0442\u043e\u0441\u0442\u201c 2\u20133 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e \u043f\u0430\u0437\u0438 \u0440\u0435\u0437\u0443\u043b\u0442\u0430\u0442\u0430."

    goto :goto_9

    .line 329
    :cond_f
    const-string v0, "Electrical stimulation of the cheekbone and upper-lip muscles. They contract by themselves \u2014 3 seconds on, 6 off, no effort and no expression lines.\n\nOver the course the muscles grow fuller and lift the tissue from within: defined cheekbones, a softer nasolabial fold. In a clinical trial the muscle grew about 18 % thicker in 12 weeks.\n\nA 12-week course, then Tone & firmness 2\u20133 times a week."

    goto :goto_9

    .line 334
    :pswitch_12
    if-eqz p1, :cond_17

    const-string v0, "\u041f\u043e\u0434\u043f\u0438\u0441\u043d\u0430\u0442\u0430 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430 \u2014 25 \u043c\u0438\u043d\u0443\u0442\u0438 \u0432 \u0442\u0440\u0438 \u0435\u0442\u0430\u043f\u0430.\n\n1. \u0414\u0440\u0435\u043d\u0430\u0436 (5 \u043c\u0438\u043d): \u0440\u0438\u0442\u043c\u0438\u0447\u043d\u0438 \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u044f \u043d\u0430 \u0431\u0443\u0437\u0438\u0442\u0435 \u0438 \u043f\u043e\u0434 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430 \u0438\u0437\u043f\u043e\u043c\u043f\u0432\u0430\u0442 \u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0430\u0442\u0430 \u0442\u0435\u0447\u043d\u043e\u0441\u0442 \u043a\u044a\u043c \u043b\u0438\u043c\u0444\u043d\u0438\u0442\u0435 \u0432\u044a\u0437\u043b\u0438 \u2014 \u043f\u043e\u0434\u043f\u0443\u0445\u0432\u0430\u043d\u0435\u0442\u043e \u0441\u043f\u0430\u0434\u0430.\n2. \u041b\u0438\u0444\u0442\u0438\u043d\u0433 (10 \u043c\u0438\u043d): \u0441\u043a\u0443\u043b\u043e\u0432\u0438\u0442\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u0440\u0430\u0431\u043e\u0442\u044f\u0442 3 s \u0438 \u043f\u043e\u0447\u0438\u0432\u0430\u0442 6 s \u2014 \u0441\u044a\u0449\u0438\u044f\u0442 \u0438\u043c\u043f\u0443\u043b\u0441 \u043a\u0430\u0442\u043e \u0432 \u043a\u043b\u0438\u043d\u0438\u0447\u043d\u043e\u0442\u043e \u043f\u0440\u043e\u0443\u0447\u0432\u0430\u043d\u0435, \u043a\u044a\u0434\u0435\u0442\u043e \u043c\u0443\u0441\u043a\u0443\u043b\u044a\u0442 \u0441\u0442\u0430\u0432\u0430 \u0441 \u043e\u043a\u043e\u043b\u043e 18 % \u043f\u043e-\u043f\u043b\u044a\u0442\u0435\u043d \u0437\u0430 12 \u0441\u0435\u0434\u043c\u0438\u0446\u0438.\n3. \u0421\u0432\u0435\u0442\u043b\u0438\u043d\u0430 (10 \u043c\u0438\u043d): \u043c\u0430\u0441\u043a\u0430\u0442\u0430 Silk\'n \u2014 \u0447\u0435\u0440\u0432\u0435\u043d\u0430, \u0442\u044a\u043c\u043d\u043e\u0447\u0435\u0440\u0432\u0435\u043d\u0430 \u0438 \u0438\u043d\u0444\u0440\u0430\u0447\u0435\u0440\u0432\u0435\u043d\u0430 \u0441\u0432\u0435\u0442\u043b\u0438\u043d\u0430 (633, 660, 830, 1072 nm) \u0437\u0430 \u043a\u043e\u043b\u0430\u0433\u0435\u043d\u0430 \u0438 \u0435\u043b\u0430\u0441\u0442\u0438\u0447\u043d\u043e\u0441\u0442\u0442\u0430 \u043d\u0430 \u043a\u043e\u0436\u0430\u0442\u0430, \u043f\u043b\u044e\u0441 \u043d\u0435\u0439\u043d\u0430\u0442\u0430 \u043b\u0435\u043a\u0430 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0441\u0442\u0438\u043c\u0443\u043b\u0430\u0446\u0438\u044f; \u043f\u043e\u0434 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430 \u0440\u0430\u0431\u043e\u0442\u0438 \u0442\u0440\u0435\u0442\u043e\u0442\u043e \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e.\n\n\u041a\u0443\u0440\u0441 12 \u0441\u0435\u0434\u043c\u0438\u0446\u0438 \u043f\u043e 3 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e (\u043d\u0435 \u043f\u043e-\u0447\u0435\u0441\u0442\u043e \u2014 \u043e\u0433\u0440\u0430\u043d\u0438\u0447\u0435\u043d\u0438\u0435\u0442\u043e \u043d\u0430 \u043c\u0430\u0441\u043a\u0430\u0442\u0430)."

    goto :goto_9

    .line 343
    :cond_17
    const-string v0, "The signature procedure \u2014 25 minutes in three stages.\n\n1. Drainage (5 min): rhythmic contractions of the cheeks and under the chin pump held fluid to the lymph nodes \u2014 less puffiness.\n2. Lift (10 min): the cheekbone muscles work 3 s and rest 6 s \u2014 the pulse of the clinical trial in which the muscle grew about 18 % thicker in 12 weeks.\n3. Light (10 min): the Silk\'n mask \u2014 red, deep red and infrared light (633, 660, 830, 1072 nm) for the skin\'s collagen and elasticity, plus its gentle stimulation; the third pad works under the chin.\n\nA 12-week course, 3 times a week (not more often \u2014 the mask\'s limit)."

    goto :goto_9

    .line 352
    :pswitch_1a
    if-eqz p1, :cond_1f

    const-string v0, "\u0410\u0432\u0441\u0442\u0440\u0430\u043b\u0438\u0439\u0441\u043a\u0438 \u0442\u043e\u043a \u2014 \u0441\u0440\u0435\u0434\u043d\u043e\u0447\u0435\u0441\u0442\u043e\u0442\u0435\u043d (1000 Hz), \u043f\u043e\u0434\u0430\u0432\u0430\u043d \u043d\u0430 \u043a\u0440\u0430\u0442\u043a\u0438 \u043f\u0430\u043a\u0435\u0442\u0438 50 \u043f\u044a\u0442\u0438 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430. \u041a\u043e\u0436\u0430\u0442\u0430 \u043f\u0440\u043e\u043f\u0443\u0441\u043a\u0430 \u0432\u0438\u0441\u043e\u043a\u0430\u0442\u0430 \u0447\u0435\u0441\u0442\u043e\u0442\u0430 \u043f\u043e-\u043b\u0435\u0441\u043d\u043e, \u043d\u0435\u0440\u0432\u044a\u0442 \u0441\u0443\u043c\u0438\u0440\u0430 \u043f\u0430\u043a\u0435\u0442\u0430 \u043a\u0430\u0442\u043e \u0435\u0434\u0438\u043d \u0438\u043c\u043f\u0443\u043b\u0441 \u2014 \u0441\u0432\u0438\u0432\u0430\u043d\u0435\u0442\u043e \u0435 \u043f\u043b\u044a\u0442\u043d\u043e \u0438 \u0441\u0438\u043b\u043d\u043e \u043f\u0440\u0438 \u043f\u043e-\u043c\u0435\u043a\u043e \u0443\u0441\u0435\u0449\u0430\u043d\u0435 \u043f\u043e \u043a\u043e\u0436\u0430\u0442\u0430.\n\n\u0421\u044a\u0449\u0438\u044f\u0442 \u0440\u0438\u0442\u044a\u043c \u043a\u0430\u0442\u043e \u043b\u0438\u0444\u0442\u0438\u043d\u0433\u0430: 3 \u0441\u0435\u043a\u0443\u043d\u0434\u0438 \u0440\u0430\u0431\u043e\u0442\u0430, 6 \u043e\u0442\u0434\u0438\u0445. \u0421\u0442\u044a\u043f\u043a\u0430\u0442\u0430 \u201e\u041f\u0430\u043a\u0435\u0442\u201c \u0438\u0437\u0431\u0438\u0440\u0430 2 ms (\u043d\u0430\u0439-\u043c\u0435\u043a\u043e) \u0434\u043e 4 ms (\u043d\u0430\u0439-\u0441\u0438\u043b\u043d\u043e \u0441\u0432\u0438\u0432\u0430\u043d\u0435).\n\n\u041a\u0443\u0440\u0441 12 \u0441\u0435\u0434\u043c\u0438\u0446\u0438, \u043a\u0430\u0442\u043e \u043b\u0438\u0444\u0442\u0438\u043d\u0433\u0430."

    goto :goto_9

    .line 357
    :cond_1f
    const-string v0, "The Aussie current \u2014 medium frequency (1000 Hz) in short bursts 50 times a second. The skin passes the high frequency more easily and the nerve sums the burst like one pulse \u2014 a full, strong contraction with a softer feel on the skin.\n\nThe lift\'s rhythm: 3 seconds on, 6 off. The Burst step picks 2 ms (softest) to 4 ms (strongest).\n\nA 12-week course, like the lift."

    goto :goto_9

    .line 362
    :pswitch_22
    if-eqz p1, :cond_27

    const-string v0, "\u041f\u043e-\u043c\u0435\u043a\u043e \u0438 \u043f\u043e-\u0434\u044a\u043b\u0433\u043e \u0441\u0442\u044f\u0433\u0430\u043d\u0435 \u043d\u0430 \u043c\u0438\u043c\u0438\u0447\u0435\u0441\u043a\u0438\u0442\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u043d\u0430 \u0431\u0443\u0437\u0438\u0442\u0435. \u0422\u043e\u043d\u0438\u0437\u0438\u0440\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u0438 \u043f\u0430\u0437\u0438 \u0441\u0442\u0435\u0433\u043d\u0430\u0442\u043e\u0441\u0442\u0442\u0430, \u043f\u043e\u0441\u0442\u0438\u0433\u043d\u0430\u0442\u0430 \u0441 \u043b\u0438\u0444\u0442\u0438\u043d\u0433\u0430.\n\n2\u20133 \u043f\u044a\u0442\u0438 \u0441\u0435\u0434\u043c\u0438\u0447\u043d\u043e \u0441\u043b\u0435\u0434 \u043a\u0443\u0440\u0441\u0430 \u0437\u0430 \u043b\u0438\u0444\u0442\u0438\u043d\u0433."

    goto :goto_9

    .line 365
    :cond_27
    const-string v0, "A softer, longer hold of the cheek muscles. It tones them and keeps the firmness the lift built.\n\n2\u20133 times a week after the lift course."

    goto :goto_9

    .line 368
    :pswitch_2a
    if-eqz p1, :cond_2f

    const-string v0, "\u041a\u0440\u0430\u0442\u043a\u0438 \u0440\u0438\u0442\u043c\u0438\u0447\u043d\u0438 \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u044f \u0434\u0435\u0439\u0441\u0442\u0432\u0430\u0442 \u043a\u0430\u0442\u043e \u043f\u043e\u043c\u043f\u0430: \u0438\u0437\u0442\u043b\u0430\u0441\u043a\u0432\u0430\u0442 \u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0430\u0442\u0430 \u0442\u0435\u0447\u043d\u043e\u0441\u0442 \u043a\u044a\u043c \u043b\u0438\u043c\u0444\u043d\u0438\u0442\u0435 \u0432\u044a\u0437\u043b\u0438 \u043f\u0440\u0435\u0434 \u0443\u0445\u043e\u0442\u043e \u0438 \u043f\u043e\u0434 \u0447\u0435\u043b\u044e\u0441\u0442\u0442\u0430.\n\n\u041f\u043e\u0434\u043f\u0443\u0445\u0432\u0430\u043d\u0435\u0442\u043e \u043d\u0430\u043c\u0430\u043b\u044f\u0432\u0430, \u0442\u0435\u043d\u044a\u0442 \u0435 \u043f\u043e-\u0441\u0432\u0435\u0436, \u0447\u0435\u0440\u0442\u0438\u0442\u0435 \u2014 \u043f\u043e-\u044f\u0441\u043d\u0438. \u0420\u0435\u0437\u0443\u043b\u0442\u0430\u0442\u044a\u0442 \u0441\u0435 \u0432\u0438\u0436\u0434\u0430 \u043e\u0449\u0435 \u0441\u043b\u0435\u0434 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430\u0442\u0430.\n\n\u041d\u0430\u0439-\u0434\u043e\u0431\u0440\u0435 \u0441\u0443\u0442\u0440\u0438\u043d \u0438\u043b\u0438 \u043f\u0440\u0435\u0434\u0438 \u0441\u044a\u0431\u0438\u0442\u0438\u0435."

    goto :goto_9

    .line 372
    :cond_2f
    const-string v0, "Short rhythmic contractions work like a pump, moving held fluid towards the lymph nodes in front of the ear and under the jaw.\n\nLess puffiness, a fresher complexion \u2014 visible right after.\n\nBest in the morning or before an event."

    goto :goto_9

    .line 376
    :pswitch_32
    if-eqz p1, :cond_37

    const-string v0, "\u041d\u0435\u0436\u0435\u043d \u0442\u043e\u043a \u043f\u043e \u0447\u0435\u043b\u043e\u0442\u043e \u2014 \u0443\u0441\u0435\u0449\u0430 \u0441\u0435 \u043a\u0430\u0442\u043e \u043f\u0440\u0438\u044f\u0442\u043d\u043e \u0438\u0437\u0442\u0440\u044a\u043f\u0432\u0430\u043d\u0435, \u0432\u0435\u0436\u0434\u0438\u0442\u0435 \u043d\u0435 \u043c\u044a\u0440\u0434\u0430\u0442.\n\n\u041c\u0438\u043c\u0438\u0447\u0435\u0441\u043a\u0438\u0442\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u043d\u0430 \u0447\u0435\u043b\u043e\u0442\u043e \u0441\u0435 \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u0442, \u043b\u0438\u043d\u0438\u0438\u0442\u0435 \u043e\u0442 \u043c\u0438\u043c\u0438\u043a\u0430 \u043e\u043c\u0435\u043a\u0432\u0430\u0442, \u0447\u0435\u043b\u043e\u0442\u043e \u0438\u0437\u0433\u043b\u0435\u0436\u0434\u0430 \u0433\u043b\u0430\u0434\u043a\u043e \u0438 \u043e\u0442\u043f\u043e\u0447\u0438\u043d\u0430\u043b\u043e. \u0415\u0444\u0435\u043a\u0442\u044a\u0442 \u0435 \u0437\u0430 \u043d\u044f\u043a\u043e\u043b\u043a\u043e \u0447\u0430\u0441\u0430 \u0438 \u0441\u0435 \u043d\u0430\u0442\u0440\u0443\u043f\u0432\u0430 \u0441 \u0440\u0435\u0434\u043e\u0432\u043d\u0438 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0438."

    goto :goto_9

    .line 379
    :cond_37
    const-string v0, "A gentle current on the forehead \u2014 a pleasant tingle, the brows stay still.\n\nThe forehead\'s expression muscles relax and the lines soften. The effect lasts a few hours and builds with regular sessions."

    goto :goto_9

    .line 383
    :pswitch_3a
    if-eqz p1, :cond_3f

    const-string v0, "\u0421\u043a\u0443\u043b\u0438\u0442\u0435 \u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u043f\u043e\u0434 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430 \u0440\u0430\u0431\u043e\u0442\u044f\u0442 \u043d\u0430 \u0441\u043c\u0435\u043d\u0438 \u2014 3 \u0441\u0435\u043a\u0443\u043d\u0434\u0438 \u0435\u0434\u043d\u0438\u0442\u0435, 3 \u0441\u0435\u043a\u0443\u043d\u0434\u0438 \u0434\u0440\u0443\u0433\u0438\u0442\u0435.\n\n\u0422\u0430\u043a\u0430 \u0432 \u0435\u0434\u043d\u0430 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430 \u0441\u0435 \u043e\u0444\u043e\u0440\u043c\u044f \u0446\u0435\u043b\u0438\u044f\u0442 \u043a\u043e\u043d\u0442\u0443\u0440: \u043f\u043e\u0432\u0434\u0438\u0433\u043d\u0430\u0442\u0438 \u0441\u043a\u0443\u043b\u0438 \u0438 \u043f\u043e-\u0441\u0442\u0435\u0433\u043d\u0430\u0442\u0430 \u043b\u0438\u043d\u0438\u044f \u043f\u043e\u0434 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430.\n\n\u041a\u043b\u0438\u0435\u043d\u0442\u044a\u0442 \u0441\u0435\u0434\u0438 \u0438 \u043d\u0435 \u044f\u0434\u0435 \u0438 \u043d\u0435 \u043f\u0438\u0435 \u043f\u043e \u0432\u0440\u0435\u043c\u0435 \u043d\u0430 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430\u0442\u0430."

    goto :goto_9

    .line 386
    :cond_3f
    const-string v0, "The cheekbones and the muscles under the chin take turns \u2014 3 seconds each.\n\nOne session sculpts the whole contour: lifted cheekbones and a firmer line under the chin.\n\nSeated, no food or drink during the session."

    goto :goto_9

    .line 390
    :pswitch_42
    if-eqz p1, :cond_47

    const-string v0, "\u041d\u0435\u0436\u0435\u043d \u0442\u043e\u043a \u043f\u043e \u0447\u0435\u043b\u043e\u0442\u043e \u0438 \u0434\u044a\u0432\u043a\u0430\u0442\u0435\u043b\u043d\u0438\u0442\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438 \u2014 \u0442\u0430\u043c, \u043a\u044a\u0434\u0435\u0442\u043e \u043b\u0438\u0446\u0435\u0442\u043e \u0434\u044a\u0440\u0436\u0438 \u043d\u0430\u043f\u0440\u0435\u0436\u0435\u043d\u0438\u0435\u0442\u043e \u043e\u0442 \u0434\u0435\u043d\u044f. \u041c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u043d\u0435 \u0441\u0435 \u0434\u0432\u0438\u0436\u0430\u0442, \u0443\u0441\u0435\u0449\u0430 \u0441\u0435 \u0441\u0430\u043c\u043e \u043b\u0435\u043a\u043e \u0438\u0437\u0442\u0440\u044a\u043f\u0432\u0430\u043d\u0435.\n\n\u0427\u0435\u043b\u043e\u0442\u043e \u0438 \u0447\u0435\u043b\u044e\u0441\u0442\u0442\u0430 \u0441\u0435 \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u0442, \u0447\u0435\u0440\u0442\u0438\u0442\u0435 \u043e\u043c\u0435\u043a\u0432\u0430\u0442, \u043b\u0438\u0446\u0435\u0442\u043e \u0438\u0437\u0433\u043b\u0435\u0436\u0434\u0430 \u0441\u0432\u0435\u0436\u043e.\n\n\u0418\u0434\u0435\u0430\u043b\u043d\u043e \u0432\u0435\u0447\u0435\u0440 \u0438\u043b\u0438 \u0441\u043b\u0435\u0434 \u043d\u0430\u043f\u0440\u0435\u0433\u043d\u0430\u0442 \u0434\u0435\u043d."

    goto :goto_9

    .line 394
    :cond_47
    const-string v0, "A gentle current on the forehead and the jaw muscles, where the face holds the day\'s tension. Nothing moves, only a light tingle.\n\nThe forehead and the jaw relax, the features soften.\n\nBest in the evening or after a long day."

    goto :goto_9

    .line 398
    :pswitch_4a
    if-eqz p1, :cond_4f

    const-string v0, "\u0411\u0430\u0432\u043d\u043e \u0440\u0438\u0442\u043c\u0438\u0447\u043d\u043e \u043f\u043e\u0442\u0443\u043f\u0432\u0430\u043d\u0435 \u043f\u043e \u0434\u044a\u0432\u043a\u0430\u0442\u0435\u043b\u043d\u0438\u0442\u0435 \u043c\u0443\u0441\u043a\u0443\u043b\u0438.\n\n\u041c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u0441\u0435 \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u0442, \u043d\u0430\u043f\u0440\u0435\u0436\u0435\u043d\u0438\u0435\u0442\u043e \u043e\u0442 \u0441\u0442\u0438\u0441\u043a\u0430\u043d\u0435 \u043d\u0430 \u0437\u044a\u0431\u0438 \u043d\u0430\u043c\u0430\u043b\u044f\u0432\u0430, \u0430 \u0434\u043e\u043b\u043d\u0430\u0442\u0430 \u0447\u0430\u0441\u0442 \u043d\u0430 \u043b\u0438\u0446\u0435\u0442\u043e \u0438\u0437\u0433\u043b\u0435\u0436\u0434\u0430 \u043f\u043e-\u043c\u0435\u043a\u0430.\n\n\u0412\u0438\u043d\u0430\u0433\u0438, \u043a\u043e\u0433\u0430\u0442\u043e \u0447\u0435\u043b\u044e\u0441\u0442\u0442\u0430 \u0435 \u043d\u0430\u043f\u0440\u0435\u0433\u043d\u0430\u0442\u0430."

    goto :goto_9

    .line 401
    :cond_4f
    const-string v0, "A slow rhythmic tapping on the jaw muscles.\n\nThey relax, the tension from clenching eases and the lower face looks softer.\n\nWhenever the jaw feels tense."

    goto :goto_9

    .line 407
    :cond_52
    const-string v0, "Toning the muscles under the chin, which shape the line between the chin and the neck.\n\nA firmer, more defined profile.\n\nSeated, no food or drink during the session."

    goto :goto_9

    .line 321
    nop

    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_a
        :pswitch_22
        :pswitch_2a
        :pswitch_32
        :pswitch_4a
        :pswitch_5
        :pswitch_3a
        :pswitch_42
        :pswitch_1a
        :pswitch_12
    .end packed-switch
.end method

.method public muscle(Z)Ljava/lang/String;
    .registers 3

    .prologue
    .line 264
    if-eqz p1, :cond_5

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->muscleBg:Ljava/lang/String;

    :goto_4
    return-object v0

    :cond_5
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->muscleEn:Ljava/lang/String;

    goto :goto_4
.end method

.method public name(Z)Ljava/lang/String;
    .registers 3

    .prologue
    .line 251
    if-eqz p1, :cond_5

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->nameBg:Ljava/lang/String;

    :goto_4
    return-object v0

    :cond_5
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->nameEn:Ljava/lang/String;

    goto :goto_4
.end method

.method public place(ZZ)[Ljava/lang/String;
    .registers 9

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x0

    const/4 v3, 0x2

    const/4 v2, 0x1

    .line 414
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_2a

    .line 415
    if-eqz p1, :cond_1b

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u041f\u043e\u0447\u0438\u0441\u0442\u0438 \u043b\u0438\u0446\u0435\u0442\u043e, \u0431\u0435\u0437 \u043a\u0440\u0435\u043c \u00b7 \u043c\u0430\u0441\u043a\u0430\u0442\u0430 \u2014 \u0437\u0430\u0440\u0435\u0434\u0435\u043d\u0430, \u0434\u043e \u043a\u043b\u0438\u0435\u043d\u0442\u0430"

    aput-object v1, v0, v4

    const-string v1, "1 \u0438 2 \u2014 \u043f\u043e \u043b\u0438\u043d\u0438\u044f\u0442\u0430 \u043d\u0430 \u0441\u043a\u0443\u043b\u0430\u0442\u0430, \u043a\u0430\u0442\u043e \u043d\u0430 \u043a\u0430\u0440\u0442\u0438\u043d\u0430\u0442\u0430 \u00b7 3 \u2014 \u043f\u043e\u0434 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430"

    aput-object v1, v0, v2

    const-string v1, "\u041d\u0430 15-\u0442\u0430\u0442\u0430 \u043c\u0438\u043d\u0443\u0442\u0430 \u0431\u0443\u0437\u0438\u0442\u0435 \u0441\u0435 \u043e\u0441\u0432\u043e\u0431\u043e\u0436\u0434\u0430\u0432\u0430\u0442 \u0438 \u0438\u0434\u0432\u0430 \u043c\u0430\u0441\u043a\u0430\u0442\u0430 \u2014 \u0441\u0442\u0443\u0434\u0438\u043e\u0442\u043e \u043a\u0430\u0437\u0432\u0430 \u043a\u043e\u0433\u0430"

    aput-object v1, v0, v3

    .line 459
    :goto_1a
    return-object v0

    .line 418
    :cond_1b
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "Clean the face, no cream \u00b7 the mask charged, next to the client"

    aput-object v1, v0, v4

    const-string v1, "1 and 2 \u2014 along the cheekbone line, as in the picture \u00b7 3 \u2014 under the chin"

    aput-object v1, v0, v2

    const-string v1, "At minute 15 the cheeks come free and the mask goes on \u2014 the studio says when"

    aput-object v1, v0, v3

    goto :goto_1a

    .line 422
    :cond_2a
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_4f

    .line 423
    if-eqz p1, :cond_40

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u041f\u043e\u0447\u0438\u0441\u0442\u0438 \u0447\u0435\u043b\u043e\u0442\u043e \u0438 \u0431\u0443\u0437\u0438\u0442\u0435, \u0431\u0435\u0437 \u043a\u0440\u0435\u043c"

    aput-object v1, v0, v4

    const-string v1, "\u0427\u0435\u043b\u043e \u2014 \u0434\u0432\u043e\u0439\u043a\u0430\u0442\u0430 \u0431\u043b\u0438\u0437\u043e, \u0434\u0432\u0430 \u043f\u0440\u044a\u0441\u0442\u0430 \u043d\u0430\u0434 \u0432\u0435\u0436\u0434\u0438\u0442\u0435 \u00b7 \u0447\u0435\u043b\u044e\u0441\u0442 \u2014 \u0441\u0442\u0438\u0441\u043d\u0438 \u0437\u044a\u0431\u0438, \u0441\u043b\u043e\u0436\u0438 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0430"

    aput-object v1, v0, v2

    const-string v1, "\u041d\u0438\u043a\u043e\u0433\u0430 \u043a\u044a\u043c \u043e\u043a\u043e\u0442\u043e, \u043d\u0438\u043a\u043e\u0433\u0430 \u043e\u0442\u0441\u0442\u0440\u0430\u043d\u0438 \u043d\u0430 \u0448\u0438\u044f\u0442\u0430"

    aput-object v1, v0, v3

    goto :goto_1a

    .line 426
    :cond_40
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "Clean the forehead and the cheeks, no cream"

    aput-object v1, v0, v4

    const-string v1, "Forehead \u2014 two fingers above the brows \u00b7 jaw \u2014 clench and place on the muscle"

    aput-object v1, v0, v2

    const-string v1, "Never towards the eye, never on the side of the neck"

    aput-object v1, v0, v3

    goto :goto_1a

    .line 430
    :cond_4f
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_62

    if-eqz p2, :cond_82

    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    if-eqz v0, :cond_62

    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    if-eq v0, v2, :cond_62

    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    if-ne v0, v3, :cond_82

    .line 431
    :cond_62
    if-eqz p1, :cond_73

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u041f\u043e\u0447\u0438\u0441\u0442\u0438 \u043b\u0438\u0446\u0435\u0442\u043e, \u0431\u0435\u0437 \u043a\u0440\u0435\u043c"

    aput-object v1, v0, v4

    const-string v1, "\u0412\u0441\u044f\u043a\u0430 \u0434\u0432\u043e\u0439\u043a\u0430 \u2014 \u043f\u043e \u043b\u0438\u043d\u0438\u044f\u0442\u0430 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0430 \u0441\u0438, \u043a\u0430\u043a\u0442\u043e \u043d\u0430 \u043a\u0430\u0440\u0442\u0438\u043d\u0430\u0442\u0430"

    aput-object v1, v0, v2

    const-string v1, "\u041d\u0438\u0449\u043e \u043f\u043e-\u0431\u043b\u0438\u0437\u043e \u043e\u0442 2 \u043f\u0440\u044a\u0441\u0442\u0430 \u0434\u043e \u043e\u043a\u043e\u0442\u043e, \u043d\u0438\u0449\u043e \u043d\u0430 \u0443\u0441\u0442\u043d\u0430\u0442\u0430"

    aput-object v1, v0, v3

    goto :goto_1a

    .line 434
    :cond_73
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "Clean the face, no cream"

    aput-object v1, v0, v4

    const-string v1, "Each pair along its muscle, as in the picture"

    aput-object v1, v0, v2

    const-string v1, "Nothing closer than 2 fingers to the eye, nothing on the lip"

    aput-object v1, v0, v3

    goto :goto_1a

    .line 437
    :cond_82
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->target:I

    packed-switch v0, :pswitch_data_10e

    .line 459
    if-eqz p1, :cond_fe

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u041f\u043e\u0447\u0438\u0441\u0442\u0438 \u043a\u043e\u0436\u0430\u0442\u0430, \u0431\u0435\u0437 \u043a\u0440\u0435\u043c"

    aput-object v1, v0, v4

    const-string v1, "1 \u2014 \u043f\u043e\u0434 \u0441\u043a\u0443\u043b\u0430\u0442\u0430, \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0430, \u043d\u0435 \u0432\u044a\u0440\u0445\u0443 \u043a\u043e\u0441\u0442\u0442\u0430"

    aput-object v1, v0, v2

    const-string v1, "2 \u2014 \u043f\u043e \u043b\u0438\u043d\u0438\u044f\u0442\u0430 \u043a\u044a\u043c \u044a\u0433\u044a\u043b\u0430 \u043d\u0430 \u0443\u0441\u0442\u0430\u0442\u0430, \u043d\u0435 \u043d\u0430 \u0443\u0441\u0442\u043d\u0430\u0442\u0430"

    aput-object v1, v0, v3

    goto :goto_1a

    .line 439
    :pswitch_98
    if-eqz p1, :cond_aa

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u041f\u043e\u0447\u0438\u0441\u0442\u0438 \u043a\u043e\u0436\u0430\u0442\u0430 \u043f\u043e\u0434 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430"

    aput-object v1, v0, v4

    const-string v1, "1 \u0438 2 \u2014 \u043f\u043e\u0434 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430, \u043e\u0442 \u0434\u0432\u0435\u0442\u0435 \u0441\u0442\u0440\u0430\u043d\u0438 \u043d\u0430 \u0441\u0440\u0435\u0434\u0430\u0442\u0430"

    aput-object v1, v0, v2

    const-string v1, "\u041c\u0435\u0436\u0434\u0443 \u043a\u043e\u0441\u0442\u0442\u0430 \u043d\u0430 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430 \u0438 \u043f\u043e\u0434\u0435\u0437\u0438\u0447\u043d\u0430\u0442\u0430 \u043a\u043e\u0441\u0442 \u2014 \u043d\u0438\u043a\u043e\u0433\u0430 \u043e\u0442\u0441\u0442\u0440\u0430\u043d\u0438 \u043d\u0430 \u0448\u0438\u044f\u0442\u0430"

    aput-object v1, v0, v3

    goto/16 :goto_1a

    .line 442
    :cond_aa
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "Clean the skin under the chin"

    aput-object v1, v0, v4

    const-string v1, "1 and 2 \u2014 under the chin, either side of the midline"

    aput-object v1, v0, v2

    const-string v1, "Between the chin bone and the hyoid \u2014 never on the side of the neck"

    aput-object v1, v0, v3

    goto/16 :goto_1a

    .line 445
    :pswitch_ba
    if-eqz p1, :cond_cc

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u041f\u043e\u0447\u0438\u0441\u0442\u0438 \u0447\u0435\u043b\u043e\u0442\u043e, \u0431\u0435\u0437 \u043a\u0440\u0435\u043c"

    aput-object v1, v0, v4

    const-string v1, "\u0414\u0432\u043e\u0439\u043a\u0430\u0442\u0430 \u0431\u043b\u0438\u0437\u043e \u2014 \u0435\u0434\u0438\u043d \u043f\u0440\u044a\u0441\u0442 \u043c\u0435\u0436\u0434\u0443 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438\u0442\u0435, \u0432 \u0441\u0440\u0435\u0434\u0430\u0442\u0430 \u043d\u0430 \u0447\u0435\u043b\u043e\u0442\u043e"

    aput-object v1, v0, v2

    const-string v1, "\u0414\u0432\u0430 \u043f\u0440\u044a\u0441\u0442\u0430 \u043d\u0430\u0434 \u0432\u0435\u0436\u0434\u0438\u0442\u0435, \u043f\u043e\u0434 \u043a\u043e\u0441\u0430\u0442\u0430 \u2014 \u043d\u0438\u043a\u043e\u0433\u0430 \u043a\u044a\u043c \u043e\u043a\u043e\u0442\u043e"

    aput-object v1, v0, v3

    goto/16 :goto_1a

    .line 448
    :cond_cc
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "Clean the forehead, no cream"

    aput-object v1, v0, v4

    const-string v1, "The pair close \u2014 one finger between the pads, mid-forehead"

    aput-object v1, v0, v2

    const-string v1, "Two fingers above the brows, below the hair \u2014 never towards the eye"

    aput-object v1, v0, v3

    goto/16 :goto_1a

    .line 452
    :pswitch_dc
    if-eqz p1, :cond_ee

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0421\u0442\u0438\u0441\u043d\u0438 \u0437\u044a\u0431\u0438 \u2014 \u043f\u043e\u0434 \u043f\u0440\u044a\u0441\u0442\u0438\u0442\u0435 \u0441\u0435 \u043d\u0430\u0434\u0443\u0432\u0430 \u0434\u044a\u0432\u043a\u0430\u0442\u0435\u043b\u043d\u0438\u044f\u0442 \u043c\u0443\u0441\u043a\u0443\u043b"

    aput-object v1, v0, v4

    const-string v1, "1 \u2014 \u0433\u043e\u0440\u0435 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0430, \u043f\u043e\u0434 \u0441\u043a\u0443\u043b\u0430\u0442\u0430 \u00b7 2 \u2014 \u0434\u043e\u043b\u0443, \u043d\u0430\u0434 \u044a\u0433\u044a\u043b\u0430 \u043d\u0430 \u0447\u0435\u043b\u044e\u0441\u0442\u0442\u0430"

    aput-object v1, v0, v2

    const-string v1, "\u041b\u044f\u0432\u0430 \u0438 \u0434\u044f\u0441\u043d\u0430 \u0441\u0442\u0440\u0430\u043d\u0430 \u2014 \u043f\u043e \u0435\u0434\u043d\u043e \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e"

    aput-object v1, v0, v3

    goto/16 :goto_1a

    .line 455
    :cond_ee
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "Clench \u2014 the masseter bulges under the fingers"

    aput-object v1, v0, v4

    const-string v1, "1 \u2014 top of the muscle, under the cheekbone \u00b7 2 \u2014 low, above the jaw angle"

    aput-object v1, v0, v2

    const-string v1, "Left and right \u2014 a pad each"

    aput-object v1, v0, v3

    goto/16 :goto_1a

    .line 462
    :cond_fe
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "Clean the skin, no cream"

    aput-object v1, v0, v4

    const-string v1, "1 \u2014 under the cheekbone, on the muscle, not on the bone"

    aput-object v1, v0, v2

    const-string v1, "2 \u2014 along the line to the mouth corner, not on the lip"

    aput-object v1, v0, v3

    goto/16 :goto_1a

    .line 437
    :pswitch_data_10e
    .packed-switch 0x1
        :pswitch_98
        :pswitch_ba
        :pswitch_dc
    .end packed-switch
.end method

.method public result(Z)Ljava/lang/String;
    .registers 3

    .prologue
    .line 260
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->tag(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public rhythm(Z)Ljava/lang/String;
    .registers 4

    .prologue
    .line 269
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_d

    .line 270
    if-eqz p1, :cond_a

    const-string v0, "\u0431\u0430\u0432\u043d\u0438 \u0438\u043c\u043f\u0443\u043b\u0441\u0438 \u00b7 2/s"

    .line 287
    :goto_9
    return-object v0

    .line 270
    :cond_a
    const-string v0, "slow impulses \u00b7 2/s"

    goto :goto_9

    .line 272
    :cond_d
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_1a

    .line 273
    if-eqz p1, :cond_17

    const-string v0, "80 \u2194 100 Hz \u00b7 \u0431\u0435\u0437 \u0434\u0432\u0438\u0436\u0435\u043d\u0438\u0435"

    goto :goto_9

    :cond_17
    const-string v0, "80 \u2194 100 Hz \u00b7 no movement"

    goto :goto_9

    .line 275
    :cond_1a
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_28

    .line 276
    if-eqz p1, :cond_25

    const-string v0, "3 \u0435\u0442\u0430\u043f\u0430 \u00b7 25 \u043c\u0438\u043d"

    goto :goto_9

    :cond_25
    const-string v0, "3 stages \u00b7 25 min"

    goto :goto_9

    .line 278
    :cond_28
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_36

    .line 279
    if-eqz p1, :cond_33

    const-string v0, "1 kHz \u00b7 \u043f\u0430\u043a\u0435\u0442\u0438 \u00b7 3/6 s"

    goto :goto_9

    :cond_33
    const-string v0, "1 kHz \u00b7 bursts \u00b7 3/6 s"

    goto :goto_9

    .line 281
    :cond_36
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_43

    .line 282
    if-eqz p1, :cond_40

    const-string v0, "70 Hz \u00b7 \u0441\u043a\u0443\u043b\u0438 \u2194 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430"

    goto :goto_9

    :cond_40
    const-string v0, "70 Hz \u00b7 cheeks \u2194 chin"

    goto :goto_9

    .line 284
    :cond_43
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->sensory:Z

    if-eqz v0, :cond_62

    .line 285
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->hz:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz p1, :cond_5f

    const-string v0, " Hz \u00b7 \u0431\u0435\u0437 \u0434\u0432\u0438\u0436\u0435\u043d\u0438\u0435"

    :goto_56
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    :cond_5f
    const-string v0, " Hz \u00b7 no movement"

    goto :goto_56

    .line 287
    :cond_62
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->hz:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Hz \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->onS:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->offS:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_9
.end method

.method public runHint(ZZ)Ljava/lang/String;
    .registers 5

    .prologue
    .line 493
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->sensory:Z

    if-eqz v0, :cond_26

    .line 494
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_11

    if-eqz p2, :cond_e

    const-string v0, "\u0417\u0430\u0442\u0432\u043e\u0440\u0438 \u043e\u0447\u0438 \u0438 \u043e\u0442\u043f\u0443\u0441\u043d\u0438 \u0447\u0435\u043b\u043e\u0442\u043e"

    .line 501
    :goto_d
    return-object v0

    .line 494
    :cond_e
    const-string v0, "Close the eyes, let the forehead go"

    goto :goto_d

    .line 495
    :cond_11
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_1e

    if-eqz p2, :cond_1b

    const-string v0, "\u0417\u0430\u0442\u0432\u043e\u0440\u0438 \u043e\u0447\u0438, \u043e\u0442\u043f\u0443\u0441\u043d\u0438 \u0447\u0435\u043b\u043e\u0442\u043e \u0438 \u0447\u0435\u043b\u044e\u0441\u0442\u0442\u0430"

    goto :goto_d

    :cond_1b
    const-string v0, "Close the eyes, let the forehead and the jaw go"

    goto :goto_d

    .line 496
    :cond_1e
    if-eqz p2, :cond_23

    const-string v0, "\u041e\u0442\u043f\u0443\u0441\u043d\u0438 \u0447\u0435\u043b\u044e\u0441\u0442\u0442\u0430, \u0437\u044a\u0431\u0438\u0442\u0435 \u0434\u0430 \u043d\u0435 \u0441\u0435 \u0434\u043e\u043f\u0438\u0440\u0430\u0442"

    goto :goto_d

    :cond_23
    const-string v0, "Let the jaw hang, teeth apart"

    goto :goto_d

    .line 498
    :cond_26
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_33

    .line 499
    if-eqz p2, :cond_30

    const-string v0, "\u041c\u0443\u0441\u043a\u0443\u043b\u044a\u0442 \u0438\u0437\u043f\u043e\u043c\u043f\u0432\u0430 \u0442\u0435\u0447\u043d\u043e\u0441\u0442\u0442\u0430 \u043a\u044a\u043c \u043b\u0438\u043c\u0444\u043d\u0438\u0442\u0435 \u0432\u044a\u0437\u043b\u0438"

    goto :goto_d

    :cond_30
    const-string v0, "The muscle pumps the fluid towards the nodes"

    goto :goto_d

    .line 501
    :cond_33
    if-eqz p1, :cond_3d

    if-eqz p2, :cond_3a

    const-string v0, "\u041b\u0438\u0446\u0435\u0442\u043e \u043e\u0442\u043f\u0443\u0441\u043d\u0430\u0442\u043e \u2014 \u043c\u0443\u0441\u043a\u0443\u043b\u044a\u0442 \u0440\u0430\u0431\u043e\u0442\u0438 \u0441\u0430\u043c"

    goto :goto_d

    :cond_3a
    const-string v0, "Face relaxed \u2014 the muscle works by itself"

    goto :goto_d

    .line 502
    :cond_3d
    if-eqz p2, :cond_42

    const-string v0, "\u041e\u0442\u0434\u0438\u0445 \u2014 \u043a\u0440\u044a\u0432\u0442\u0430 \u0441\u0435 \u0432\u0440\u044a\u0449\u0430 \u0432 \u043c\u0443\u0441\u043a\u0443\u043b\u0430"

    goto :goto_d

    :cond_42
    const-string v0, "Rest \u2014 the blood returns to the muscle"

    goto :goto_d
.end method

.method public stars()Ljava/lang/String;
    .registers 3

    .prologue
    .line 308
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->evidence:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_8

    const-string v0, "\u25cf\u25cf\u25cf"

    :goto_7
    return-object v0

    :cond_8
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->evidence:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_10

    const-string v0, "\u25cf\u25cf\u25cb"

    goto :goto_7

    :cond_10
    const-string v0, "\u25cf\u25cb\u25cb"

    goto :goto_7
.end method

.method public strengthGoal(Z)Ljava/lang/String;
    .registers 3

    .prologue
    .line 469
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    packed-switch v0, :pswitch_data_3e

    .line 486
    :pswitch_5
    if-eqz p1, :cond_3a

    const-string v0, "\u041a\u0430\u0447\u0432\u0430\u0439, \u0434\u043e\u043a\u0430\u0442\u043e \u044a\u0433\u044a\u043b\u044a\u0442 \u043d\u0430 \u0443\u0441\u0442\u0430\u0442\u0430 \u0432\u0438\u0434\u0438\u043c\u043e \u0441\u0435 \u043f\u043e\u0432\u0434\u0438\u0433\u043d\u0435 \u2014 \u0431\u0435\u0437 \u0431\u043e\u043b\u043a\u0430, \u0431\u0435\u0437 \u043c\u0438\u0433\u0430\u043d\u0435"

    :goto_9
    return-object v0

    .line 471
    :pswitch_a
    if-eqz p1, :cond_f

    const-string v0, "\u041a\u0430\u0447\u0432\u0430\u0439 \u0434\u043e \u044f\u0441\u043d\u043e, \u043f\u0440\u0438\u044f\u0442\u043d\u043e \u0438\u0437\u0442\u0440\u044a\u043f\u0432\u0430\u043d\u0435 \u2014 \u0432\u0435\u0436\u0434\u0438\u0442\u0435 \u043d\u0435 \u043c\u044a\u0440\u0434\u0430\u0442"

    goto :goto_9

    .line 472
    :cond_f
    const-string v0, "Raise to a clear, pleasant tingle \u2014 the brows stay still"

    goto :goto_9

    .line 474
    :pswitch_12
    if-eqz p1, :cond_17

    const-string v0, "\u041a\u0430\u0447\u0432\u0430\u0439 \u0434\u043e \u0434\u044a\u043b\u0431\u043e\u043a\u043e, \u043f\u0440\u0438\u044f\u0442\u043d\u043e \u043f\u043e\u0442\u0443\u043f\u0432\u0430\u043d\u0435 \u0432 \u043c\u0443\u0441\u043a\u0443\u043b\u0430 \u2014 \u0431\u0435\u0437 \u0431\u043e\u043b\u043a\u0430"

    goto :goto_9

    :cond_17
    const-string v0, "Raise to a deep, pleasant tapping \u2014 no pain"

    goto :goto_9

    .line 476
    :pswitch_1a
    if-eqz p1, :cond_1f

    const-string v0, "\u041a\u0430\u0447\u0432\u0430\u0439, \u0434\u043e\u043a\u0430\u0442\u043e \u043f\u043e\u0434 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430 \u0441\u0435 \u0443\u0441\u0435\u0442\u0438 \u044f\u0441\u043d\u043e \u0441\u0442\u044f\u0433\u0430\u043d\u0435 \u2014 \u0431\u0435\u0437 \u0431\u043e\u043b\u043a\u0430"

    goto :goto_9

    .line 477
    :cond_1f
    const-string v0, "Raise until a clear tightening is felt under the chin \u2014 no pain"

    goto :goto_9

    .line 479
    :pswitch_22
    if-eqz p1, :cond_27

    const-string v0, "\u041a\u0430\u0447\u0432\u0430\u0439 \u0434\u043e \u044f\u0441\u043d\u043e, \u043f\u0440\u0438\u044f\u0442\u043d\u043e \u0438\u0437\u0442\u0440\u044a\u043f\u0432\u0430\u043d\u0435 \u2014 \u043d\u0438\u0449\u043e \u043d\u0435 \u043c\u044a\u0440\u0434\u0430"

    goto :goto_9

    :cond_27
    const-string v0, "Raise to a clear, pleasant tingle \u2014 nothing moves"

    goto :goto_9

    .line 481
    :pswitch_2a
    if-eqz p1, :cond_2f

    const-string v0, "\u0411\u0443\u0437\u0438\u0442\u0435 \u2014 \u0434\u043e\u043a\u0430\u0442\u043e \u0440\u0438\u0442\u043c\u0438\u0447\u043d\u043e \u0441\u0435 \u043f\u043e\u0432\u0434\u0438\u0433\u0430\u0442 \u00b7 \u0431\u0440\u0430\u0434\u0438\u0447\u043a\u0430\u0442\u0430 \u2014 \u044f\u0441\u043d\u043e \u0441\u0442\u044f\u0433\u0430\u043d\u0435 \u00b7 \u0431\u0435\u0437 \u0431\u043e\u043b\u043a\u0430"

    goto :goto_9

    .line 482
    :cond_2f
    const-string v0, "The cheeks \u2014 until they lift rhythmically \u00b7 the chin \u2014 a clear tightening \u00b7 no pain"

    goto :goto_9

    .line 484
    :pswitch_32
    if-eqz p1, :cond_37

    const-string v0, "\u041a\u0430\u0447\u0432\u0430\u0439, \u0434\u043e\u043a\u0430\u0442\u043e \u0431\u0443\u0437\u0430\u0442\u0430 \u0440\u0438\u0442\u043c\u0438\u0447\u043d\u043e \u0441\u0435 \u043f\u043e\u0432\u0434\u0438\u0433\u0430 \u2014 \u043c\u0435\u043a\u043e, \u0431\u0435\u0437 \u0431\u043e\u043b\u043a\u0430"

    goto :goto_9

    :cond_37
    const-string v0, "Raise until the cheek lifts rhythmically \u2014 soft, no pain"

    goto :goto_9

    .line 487
    :cond_3a
    const-string v0, "Raise until the mouth corner visibly lifts \u2014 no pain, no blinking"

    goto :goto_9

    .line 469
    nop

    :pswitch_data_3e
    .packed-switch 0x2
        :pswitch_32
        :pswitch_a
        :pswitch_12
        :pswitch_1a
        :pswitch_5
        :pswitch_22
        :pswitch_5
        :pswitch_2a
    .end packed-switch
.end method

.method public tag(Z)Ljava/lang/String;
    .registers 3

    .prologue
    .line 255
    if-eqz p1, :cond_5

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->tagBg:Ljava/lang/String;

    :goto_4
    return-object v0

    :cond_5
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->tagEn:Ljava/lang/String;

    goto :goto_4
.end method

.method public xemsSites()[I
    .registers 5

    .prologue
    const/4 v3, 0x7

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 105
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    packed-switch v0, :pswitch_data_38

    .line 115
    :pswitch_8
    new-array v0, v1, [I

    const/16 v1, 0x9

    aput v1, v0, v2

    :goto_e
    return-object v0

    .line 108
    :pswitch_f
    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_50

    goto :goto_e

    .line 110
    :pswitch_16
    new-array v0, v3, [I

    fill-array-data v0, :array_60

    goto :goto_e

    .line 111
    :pswitch_1c
    new-array v0, v3, [I

    fill-array-data v0, :array_72

    goto :goto_e

    .line 112
    :pswitch_22
    new-array v0, v1, [I

    const/16 v1, 0x8

    aput v1, v0, v2

    goto :goto_e

    .line 113
    :pswitch_29
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_84

    goto :goto_e

    .line 114
    :pswitch_30
    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_8e

    goto :goto_e

    .line 105
    nop

    :pswitch_data_38
    .packed-switch 0x0
        :pswitch_f
        :pswitch_f
        :pswitch_1c
        :pswitch_22
        :pswitch_30
        :pswitch_8
        :pswitch_16
        :pswitch_29
        :pswitch_f
        :pswitch_16
    .end packed-switch

    .line 108
    :array_50
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
    .end array-data

    .line 110
    :array_60
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x9
    .end array-data

    .line 111
    :array_72
    .array-data 4
        0x9
        0x2
        0x3
        0x4
        0x5
        0x0
        0x1
    .end array-data

    .line 113
    :array_84
    .array-data 4
        0x8
        0x6
        0x7
    .end array-data

    .line 114
    :array_8e
    .array-data 4
        0x6
        0x7
    .end array-data
.end method
