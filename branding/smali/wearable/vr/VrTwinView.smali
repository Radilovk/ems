.class public final Lcom/isaigu/gymapp/wearable/vr/VrTwinView;
.super Landroid/view/View;
.source "VrTwinView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;
    }
.end annotation


# static fields
.field private static final AHEAD_M:F = 5.0f

.field private static final BEHIND_M:F = 1.4f

.field private static final FRAME_MS:J = 0x42L

.field private static final GOLD:I = -0x36b3

.field private static final HAND_L:I = -0xc82f15

.field private static final HAND_R:I = -0x853a

.field private static final MARK_MS:J = 0x2ee0L

.field private static final RED:I = -0xb2b3

.field private static final SIDE_M:F = 2.4f


# instance fields
.field private attached:Z

.field private final compact:Z

.field private cx:F

.field private cy:F

.field private downX:F

.field private downY:F

.field private final fill:Landroid/graphics/Paint;

.field private final line:Landroid/graphics/Paint;

.field private markAt:J

.field private markX:I

.field private markZ:I

.field private final path:Landroid/graphics/Path;

.field private final rect:Landroid/graphics/RectF;

.field private scale:F

.field private final text:Landroid/graphics/Paint;

.field private final tick:Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .registers 6

    .prologue
    const/4 v0, 0x1

    .line 53
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 34
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    .line 35
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    .line 36
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    .line 37
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->rect:Landroid/graphics/RectF;

    .line 38
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->path:Landroid/graphics/Path;

    .line 40
    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;-><init>(Lcom/isaigu/gymapp/wearable/vr/VrTwinView;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tick:Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;

    .line 54
    iput-boolean p2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->compact:Z

    .line 55
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 56
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 57
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 58
    if-nez p2, :cond_49

    :goto_45
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->setClickable(Z)V

    .line 59
    return-void

    .line 58
    :cond_49
    const/4 v0, 0x0

    goto :goto_45
.end method

.method static synthetic access$000(Lcom/isaigu/gymapp/wearable/vr/VrTwinView;)Z
    .registers 2

    .prologue
    .line 23
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->attached:Z

    return v0
.end method

.method public static alert(Lcom/isaigu/gymapp/wearable/vr/VrView;Z)Ljava/lang/String;
    .registers 7

    .prologue
    const/16 v2, 0x3c

    .line 65
    if-nez p0, :cond_d

    .line 66
    const-string v0, "\u041d\u044f\u043c\u0430 \u043a\u0430\u0440\u0442\u0438\u043d\u0430 \u2014 \u043f\u0443\u0441\u043d\u0438 XEMS Studio \u0432 \u043e\u0447\u0438\u043b\u0430\u0442\u0430"

    const-string v1, "No picture \u2014 start XEMS Studio on the headset"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 89
    :goto_c
    return-object v0

    .line 68
    :cond_d
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcL:I

    if-nez v0, :cond_29

    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcR:I

    if-nez v0, :cond_29

    .line 69
    if-eqz p1, :cond_20

    const-string v0, "\u041d\u0435 \u0432\u0438\u0436\u0434\u0430 \u0440\u044a\u0446\u0435\u0442\u0435"

    const-string v1, "Hands not seen"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 70
    :cond_20
    const-string v0, "\u041d\u0435 \u0432\u0438\u0436\u0434\u0430 \u0440\u044a\u0446\u0435\u0442\u0435 \u2014 \u043d\u0435\u043a\u0430 \u0433\u0438 \u0432\u0434\u0438\u0433\u043d\u0435 \u043f\u0440\u0435\u0434 \u043e\u0447\u0438\u043b\u0430\u0442\u0430"

    const-string v1, "Hands not seen \u2014 raise them in front of the headset"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 72
    :cond_29
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcL:I

    if-eqz v0, :cond_31

    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcR:I

    if-nez v0, :cond_7d

    .line 73
    :cond_31
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcL:I

    if-nez v0, :cond_74

    const-string v0, "\u043b\u044f\u0432\u0430\u0442\u0430"

    const-string v1, "the left"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 74
    :goto_3d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041d\u0435 \u0432\u0438\u0436\u0434\u0430 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0440\u044a\u043a\u0430"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can\'t see "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " hand"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 73
    :cond_74
    const-string v0, "\u0434\u044f\u0441\u043d\u0430\u0442\u0430"

    const-string v1, "the right"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3d

    .line 76
    :cond_7d
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrView;->offCentreCm()I

    move-result v0

    .line 77
    if-le v0, v2, :cond_f9

    .line 78
    if-eqz p1, :cond_b9

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0418\u0437\u0432\u044a\u043d \u0441\u0440\u0435\u0434\u0430\u0442\u0430 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->metres(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Off the middle "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->metres(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 79
    :cond_b9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0418\u0437\u043b\u0435\u0437\u0435 \u043e\u0442 \u0441\u0440\u0435\u0434\u0430\u0442\u0430 \u0441 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->metres(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2014 \u201e\u0412\u044a\u0440\u043d\u0438 \u0432 \u0441\u0440\u0435\u0434\u0430\u0442\u0430\u201c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Off the middle by "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->metres(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u2014 \"Back to the middle\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 82
    :cond_f9
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrView;->yawDeg()I

    move-result v1

    .line 83
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrView;->playing()Z

    move-result v0

    if-eqz v0, :cond_1a4

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrView;->paused()Z

    move-result v0

    if-nez v0, :cond_1a4

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-le v0, v2, :cond_1a4

    .line 84
    if-lez v1, :cond_147

    const-string v0, "\u0432\u0434\u044f\u0441\u043d\u043e"

    const-string v2, "right"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 85
    :goto_119
    if-eqz p1, :cond_150

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0413\u043b\u0435\u0434\u0430 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Looks "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 84
    :cond_147
    const-string v0, "\u0432\u043b\u044f\u0432\u043e"

    const-string v2, "left"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_119

    .line 86
    :cond_150
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0413\u043b\u0435\u0434\u0430 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u00b0 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u2014 \u0430\u043a\u043e \u043d\u0430\u043f\u0440\u0435\u0434 \u0435 \u0442\u0430\u043c: \u201e\u0426\u0435\u043d\u0442\u0440\u0438\u0440\u0430\u0439\u201c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Looks "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\u00b0 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u2014 if ahead is there: \"Centre\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 89
    :cond_1a4
    const/4 v0, 0x0

    goto/16 :goto_c
.end method

.method private drawAlert(Landroid/graphics/Canvas;Ljava/lang/String;IFIF)V
    .registers 16

    .prologue
    const/high16 v7, 0x40c00000    # 6.0f

    const/high16 v8, 0x40000000    # 2.0f

    .line 273
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->compact:Z

    if-eqz v0, :cond_7c

    const/16 v0, 0xc

    :goto_c
    int-to-float v0, v0

    mul-float/2addr v0, p6

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 274
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 275
    const/high16 v0, 0x41400000    # 12.0f

    mul-float v2, v0, p6

    .line 276
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->compact:Z

    if-eqz v0, :cond_7f

    const/16 v0, 0x18

    :goto_21
    int-to-float v0, v0

    mul-float/2addr v0, p6

    .line 277
    int-to-float v3, p5

    sub-float/2addr v3, v0

    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v4, p6

    sub-float/2addr v3, v4

    .line 278
    mul-float v4, v7, p6

    div-float v5, p4, v8

    div-float v6, v1, v8

    sub-float/2addr v5, v6

    sub-float/2addr v5, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 279
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->rect:Landroid/graphics/RectF;

    mul-float v6, v7, p6

    sub-float v6, p4, v6

    div-float v7, p4, v8

    div-float/2addr v1, v8

    add-float/2addr v1, v7

    add-float/2addr v1, v2

    invoke-static {v6, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    add-float v2, v3, v0

    invoke-virtual {v5, v4, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 280
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    const/16 v2, 0xe6

    invoke-static {p3, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 281
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->rect:Landroid/graphics/RectF;

    div-float v2, v0, v8

    div-float v4, v0, v8

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 282
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    const v2, -0xf9ede4

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 283
    div-float v1, p4, v8

    div-float/2addr v0, v8

    add-float/2addr v0, v3

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    const v3, 0x3eb851ec    # 0.36f

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v1, v0, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 284
    return-void

    .line 273
    :cond_7c
    const/16 v0, 0x11

    goto :goto_c

    .line 276
    :cond_7f
    const/16 v0, 0x26

    goto :goto_21
.end method

.method private drawGauge(Landroid/graphics/Canvas;Lcom/isaigu/gymapp/wearable/vr/VrView;FIFF)V
    .registers 16

    .prologue
    .line 252
    invoke-virtual {p2}, Lcom/isaigu/gymapp/wearable/vr/VrView;->heightPct()I

    move-result v8

    .line 253
    const/high16 v0, 0x42200000    # 40.0f

    mul-float v2, v0, p6

    .line 254
    int-to-float v0, p4

    const/high16 v1, 0x42600000    # 56.0f

    mul-float/2addr v1, p6

    sub-float v4, v0, v1

    .line 255
    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, p5, v0

    add-float v1, p3, v0

    .line 256
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, p6

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 257
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 258
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/16 v5, 0x30

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 259
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    move-object v0, p1

    move v3, v1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 260
    if-lez v8, :cond_89

    .line 261
    const/4 v0, 0x0

    const v3, 0x3f8ccccd    # 1.1f

    int-to-float v5, v8

    const/high16 v6, 0x42c80000    # 100.0f

    div-float/2addr v5, v6

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 262
    sub-float v2, v4, v2

    mul-float/2addr v0, v2

    const v2, 0x3f8ccccd    # 1.1f

    div-float/2addr v0, v2

    sub-float v6, v4, v0

    .line 263
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/16 v0, 0x55

    if-ge v8, v0, :cond_91

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    :goto_5a
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 264
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    move-object v2, p1

    move v3, v1

    move v5, v1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 265
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    const/high16 v2, 0x41300000    # 11.0f

    mul-float/2addr v2, p6

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 266
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 267
    const/16 v0, 0x55

    if-ge v8, v0, :cond_94

    const-string v0, "\u043a\u043b\u0435\u043a"

    const-string v2, "squat"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_80
    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v2, p6

    add-float/2addr v2, v4

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 269
    :cond_89
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 270
    return-void

    .line 263
    :cond_91
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    goto :goto_5a

    .line 267
    :cond_94
    const-string v0, "\u0440\u044a\u0441\u0442"

    const-string v2, "tall"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_80
.end method

.method private hand(Landroid/graphics/Canvas;[IIILjava/lang/String;F)V
    .registers 12

    .prologue
    .line 237
    if-nez p3, :cond_3

    .line 248
    :goto_2
    return-void

    .line 240
    :cond_3
    const/4 v0, 0x0

    aget v0, p2, v0

    int-to-float v0, v0

    invoke-direct {p0, v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->sx(F)F

    move-result v0

    .line 241
    const/4 v1, 0x2

    aget v1, p2, v1

    int-to-float v1, v1

    invoke-direct {p0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->sy(F)F

    move-result v1

    .line 242
    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, p6

    const v3, 0x3db851ec    # 0.09f

    iget v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 243
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v3, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 244
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 245
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    const v4, -0xf9ede4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 246
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    const v4, 0x3f8ccccd    # 1.1f

    mul-float/2addr v4, v2

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 247
    const v3, 0x3ec28f5c    # 0.38f

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    invoke-virtual {p1, p5, v0, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_2
.end method

.method static kindColor(I)I
    .registers 2

    .prologue
    .line 287
    packed-switch p0, :pswitch_data_1a

    .line 301
    :pswitch_3
    const v0, -0xb2b3

    :goto_6
    return v0

    .line 289
    :pswitch_7
    const v0, -0xd92601

    goto :goto_6

    .line 291
    :pswitch_b
    const v0, -0x47b201

    goto :goto_6

    .line 294
    :pswitch_f
    const/16 v0, -0x61cd

    goto :goto_6

    .line 297
    :pswitch_12
    const v0, -0xbf008d

    goto :goto_6

    .line 299
    :pswitch_16
    const v0, -0x9941

    goto :goto_6

    .line 287
    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_7
        :pswitch_b
        :pswitch_f
        :pswitch_12
        :pswitch_16
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_f
        :pswitch_12
    .end packed-switch
.end method

.method static metres(I)Ljava/lang/String;
    .registers 7

    .prologue
    .line 93
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.1f \u043c"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    int-to-float v4, p0

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    const/16 v2, 0x2c

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private sx(F)F
    .registers 5

    .prologue
    .line 118
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    const/high16 v1, 0x42c80000    # 100.0f

    div-float v1, p1, v1

    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method private sy(F)F
    .registers 5

    .prologue
    .line 122
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cy:F

    const/high16 v1, 0x42c80000    # 100.0f

    div-float v1, p1, v1

    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method private static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 97
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/widget/XemsLang;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method markMiddle()V
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 343
    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markX:I

    .line 344
    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markZ:I

    .line 345
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nowMs()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markAt:J

    .line 346
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->invalidate()V

    .line 347
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .prologue
    .line 104
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 105
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->attached:Z

    .line 106
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tick:Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 107
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tick:Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->post(Ljava/lang/Runnable;)Z

    .line 108
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .prologue
    .line 112
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->attached:Z

    .line 113
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tick:Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 114
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 115
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 23

    .prologue
    .line 127
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->getWidth()I

    move-result v3

    .line 128
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->getHeight()I

    move-result v18

    .line 129
    if-lez v3, :cond_c

    if-gtz v18, :cond_d

    .line 234
    :cond_c
    :goto_c
    return-void

    .line 132
    :cond_d
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v8, v2, Landroid/util/DisplayMetrics;->density:F

    .line 133
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->compact:Z

    if-eqz v2, :cond_c3

    const/4 v2, 0x0

    move/from16 v16, v2

    .line 134
    :goto_20
    int-to-float v2, v3

    sub-float v19, v2, v16

    .line 135
    const v2, 0x4099999a    # 4.8f

    div-float v2, v19, v2

    move/from16 v0, v18

    int-to-float v4, v0

    const v5, 0x40cccccd    # 6.4f

    div-float/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    move-object/from16 v0, p0

    iput v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    .line 136
    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v19, v2

    move-object/from16 v0, p0

    iput v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    .line 137
    move/from16 v0, v18

    int-to-float v2, v0

    const v4, 0x3fb33333    # 1.4f

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v4, v5

    sub-float/2addr v2, v4

    move-object/from16 v0, p0

    iput v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cy:F

    .line 139
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 140
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    sget-boolean v2, Lcom/isaigu/gymapp/widget/XemsUi;->dark:Z

    if-eqz v2, :cond_ca

    const v2, -0xf8eee4

    :goto_63
    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 141
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->rect:Landroid/graphics/RectF;

    const/4 v4, 0x0

    const/4 v5, 0x0

    int-to-float v3, v3

    move/from16 v0, v18

    int-to-float v6, v0

    invoke-virtual {v2, v4, v5, v3, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 142
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->rect:Landroid/graphics/RectF;

    const/high16 v3, 0x41900000    # 18.0f

    mul-float/2addr v3, v8

    const/high16 v4, 0x41900000    # 18.0f

    mul-float/2addr v4, v8

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 145
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const v3, 0x3f99999a    # 1.2f

    mul-float/2addr v3, v8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 146
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/16 v4, 0x40

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 147
    const/16 v2, 0x32

    :goto_a2
    const/16 v3, 0x96

    if-gt v2, v3, :cond_ce

    .line 148
    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cy:F

    int-to-float v5, v2

    const/high16 v6, 0x42c80000    # 100.0f

    div-float/2addr v5, v6

    move-object/from16 v0, p0

    iget v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v5, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 147
    add-int/lit8 v2, v2, 0x32

    goto :goto_a2

    .line 133
    :cond_c3
    const/high16 v2, 0x42080000    # 34.0f

    mul-float/2addr v2, v8

    move/from16 v16, v2

    goto/16 :goto_20

    .line 140
    :cond_ca
    const v2, -0x150e09

    goto :goto_63

    .line 150
    :cond_ce
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/16 v4, 0x28

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 151
    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cy:F

    const/high16 v4, 0x40a00000    # 5.0f

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v4, v5

    sub-float v4, v2, v4

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cy:F

    const v6, 0x3fb33333    # 1.4f

    move-object/from16 v0, p0

    iget v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v6, v7

    add-float/2addr v6, v2

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 152
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    const v3, 0x4019999a    # 2.4f

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v3, v4

    sub-float v3, v2, v3

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cy:F

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    const v5, 0x4019999a    # 2.4f

    move-object/from16 v0, p0

    iget v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v5, v6

    add-float/2addr v5, v2

    move-object/from16 v0, p0

    iget v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cy:F

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 153
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->compact:Z

    if-nez v2, :cond_165

    .line 154
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    const/high16 v3, 0x41500000    # 13.0f

    mul-float/2addr v3, v8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 155
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 156
    const-string v2, "\u25b2 \u041d\u0410\u041f\u0420\u0415\u0414"

    const-string v3, "\u25b2 AHEAD"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    const/high16 v4, 0x41b00000    # 22.0f

    mul-float/2addr v4, v8

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 159
    :cond_165
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->view()Lcom/isaigu/gymapp/wearable/vr/VrView;

    move-result-object v20

    .line 160
    if-nez v20, :cond_183

    .line 161
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->compact:Z

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->alert(Lcom/isaigu/gymapp/wearable/vr/VrView;Z)Ljava/lang/String;

    move-result-object v4

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v6, v19

    move/from16 v7, v18

    invoke-direct/range {v2 .. v8}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->drawAlert(Landroid/graphics/Canvas;Ljava/lang/String;IFIF)V

    goto/16 :goto_c

    .line 166
    :cond_183
    move-object/from16 v0, v20

    iget v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->n:I

    add-int/lit8 v2, v2, -0x1

    :goto_189
    if-ltz v2, :cond_23b

    .line 167
    move-object/from16 v0, v20

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->elem:[[I

    aget-object v3, v3, v2

    .line 168
    const/4 v4, 0x0

    aget v4, v3, v4

    int-to-float v4, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->sx(F)F

    move-result v4

    .line 169
    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v5, v8

    const/4 v6, 0x2

    aget v3, v3, v6

    int-to-float v3, v3

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->sy(F)F

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 170
    move-object/from16 v0, v20

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->kind:[I

    aget v5, v5, v2

    .line 171
    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->kindColor(I)I

    move-result v6

    .line 172
    const/high16 v7, 0x40800000    # 4.0f

    mul-float/2addr v7, v8

    const v9, 0x3e051eb8    # 0.13f

    move-object/from16 v0, p0

    iget v10, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v9, v10

    invoke-static {v7, v9}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 173
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v9, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 174
    const/4 v6, 0x5

    if-lt v5, v6, :cond_231

    const/16 v6, 0x9

    if-gt v5, v6, :cond_231

    .line 175
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->rect:Landroid/graphics/RectF;

    const v6, 0x3fcccccd    # 1.6f

    mul-float/2addr v6, v7

    sub-float v6, v4, v6

    const/high16 v9, 0x3f000000    # 0.5f

    mul-float/2addr v9, v7

    sub-float v9, v3, v9

    const v10, 0x3fcccccd    # 1.6f

    mul-float/2addr v10, v7

    add-float/2addr v10, v4

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float/2addr v11, v7

    add-float/2addr v11, v3

    invoke-virtual {v5, v6, v9, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 176
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->rect:Landroid/graphics/RectF;

    const v6, 0x3e99999a    # 0.3f

    mul-float/2addr v6, v7

    const v9, 0x3e99999a    # 0.3f

    mul-float/2addr v9, v7

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v6, v9, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 180
    :goto_203
    move-object/from16 v0, v20

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->eflags:[I

    aget v5, v5, v2

    and-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_22d

    .line 181
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/16 v6, -0x36b3

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 182
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/high16 v6, 0x40200000    # 2.5f

    mul-float/2addr v6, v8

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 183
    const/high16 v5, 0x40400000    # 3.0f

    mul-float/2addr v5, v8

    add-float/2addr v5, v7

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v3, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 166
    :cond_22d
    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_189

    .line 178
    :cond_231
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v3, v7, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_203

    .line 188
    :cond_23b
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nowMs()J

    move-result-wide v2

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markAt:J

    sub-long/2addr v2, v4

    .line 189
    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markAt:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_29f

    const-wide/16 v4, 0x2ee0

    cmp-long v4, v2, v4

    if-gez v4, :cond_29f

    .line 190
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/16 v5, -0x36b3

    const/high16 v6, 0x437f0000    # 255.0f

    const/high16 v7, 0x3f800000    # 1.0f

    long-to-float v2, v2

    const v3, 0x463b8000    # 12000.0f

    div-float/2addr v2, v3

    sub-float v2, v7, v2

    mul-float/2addr v2, v6

    float-to-int v2, v2

    invoke-static {v5, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 191
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/high16 v3, 0x40400000    # 3.0f

    mul-float/2addr v3, v8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 192
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markX:I

    int-to-float v2, v2

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->sx(F)F

    move-result v2

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markZ:I

    int-to-float v3, v3

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->sy(F)F

    move-result v3

    const v4, 0x3e99999a    # 0.3f

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 196
    :cond_29f
    invoke-virtual/range {v20 .. v20}, Lcom/isaigu/gymapp/wearable/vr/VrView;->offCentreCm()I

    move-result v3

    .line 197
    const/16 v2, 0x23

    if-gt v3, v2, :cond_33f

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    move/from16 v17, v2

    .line 198
    :goto_2ab
    move-object/from16 v0, v20

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->head:[I

    const/4 v4, 0x0

    aget v2, v2, v4

    int-to-float v2, v2

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->sx(F)F

    move-result v5

    .line 199
    move-object/from16 v0, v20

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->head:[I

    const/4 v4, 0x2

    aget v2, v2, v4

    int-to-float v2, v2

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->sy(F)F

    move-result v6

    .line 200
    const/16 v2, 0x23

    if-le v3, v2, :cond_2f5

    .line 201
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/16 v3, 0x90

    move/from16 v0, v17

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 202
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 203
    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cy:F

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 205
    :cond_2f5
    move-object/from16 v0, v20

    iget v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->yawDeci:I

    int-to-float v2, v2

    const/high16 v3, 0x41200000    # 10.0f

    div-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    double-to-float v3, v2

    .line 206
    const v2, 0x3fa66666    # 1.3f

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v4, v2

    .line 207
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 208
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 209
    const/16 v2, -0x2d

    :goto_31b
    const/16 v7, 0x2d

    if-gt v2, v7, :cond_350

    .line 210
    float-to-double v10, v3

    int-to-double v12, v2

    invoke-static {v12, v13}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v12

    add-double/2addr v10, v12

    .line 211
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->path:Landroid/graphics/Path;

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v9, v12

    mul-float/2addr v9, v4

    add-float/2addr v9, v5

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v10, v10

    mul-float/2addr v10, v4

    sub-float v10, v6, v10

    invoke-virtual {v7, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 209
    add-int/lit8 v2, v2, 0xf

    goto :goto_31b

    .line 197
    :cond_33f
    const/16 v2, 0x3c

    if-gt v3, v2, :cond_349

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    move/from16 v17, v2

    goto/16 :goto_2ab

    :cond_349
    const v2, -0xb2b3

    move/from16 v17, v2

    goto/16 :goto_2ab

    .line 213
    :cond_350
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 214
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    const/16 v7, 0x30

    invoke-static {v4, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 215
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->path:Landroid/graphics/Path;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 216
    move-object/from16 v0, v20

    iget-object v11, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->handL:[I

    move-object/from16 v0, v20

    iget v12, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcL:I

    const v13, -0xc82f15

    const-string v2, "\u041b"

    const-string v4, "L"

    invoke-static {v2, v4}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move v15, v8

    invoke-direct/range {v9 .. v15}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->hand(Landroid/graphics/Canvas;[IIILjava/lang/String;F)V

    .line 217
    move-object/from16 v0, v20

    iget-object v11, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->handR:[I

    move-object/from16 v0, v20

    iget v12, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcR:I

    const v13, -0x853a

    const-string v2, "\u0414"

    const-string v4, "R"

    invoke-static {v2, v4}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move v15, v8

    invoke-direct/range {v9 .. v15}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->hand(Landroid/graphics/Canvas;[IIILjava/lang/String;F)V

    .line 218
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    move/from16 v0, v17

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 219
    const/high16 v2, 0x41100000    # 9.0f

    mul-float/2addr v2, v8

    const v4, 0x3e2e147b    # 0.17f

    move-object/from16 v0, p0

    iget v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v4, v7

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 220
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v6, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 221
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    const v7, -0xf9ede4

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 222
    float-to-double v10, v3

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v4, v10

    mul-float/2addr v4, v2

    const v7, 0x3f0ccccd    # 0.55f

    mul-float/2addr v4, v7

    add-float/2addr v4, v5

    float-to-double v10, v3

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v3, v10

    mul-float/2addr v3, v2

    const v5, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, v5

    sub-float v3, v6, v3

    const v5, 0x3e8f5c29    # 0.28f

    mul-float/2addr v2, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v3, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 224
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->compact:Z

    if-nez v2, :cond_40f

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, v20

    move/from16 v5, v19

    move/from16 v6, v18

    move/from16 v7, v16

    .line 225
    invoke-direct/range {v2 .. v8}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->drawGauge(Landroid/graphics/Canvas;Lcom/isaigu/gymapp/wearable/vr/VrView;FIFF)V

    .line 227
    :cond_40f
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->compact:Z

    move-object/from16 v0, v20

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->alert(Lcom/isaigu/gymapp/wearable/vr/VrView;Z)Ljava/lang/String;

    move-result-object v4

    .line 228
    if-eqz v4, :cond_43f

    .line 229
    move-object/from16 v0, v20

    iget v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcL:I

    if-eqz v2, :cond_427

    move-object/from16 v0, v20

    iget v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcR:I

    if-nez v2, :cond_43a

    :cond_427
    const/4 v2, 0x1

    .line 230
    :goto_428
    if-eqz v2, :cond_43c

    const v5, -0xb2b3

    :goto_42d
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v6, v19

    move/from16 v7, v18

    invoke-direct/range {v2 .. v8}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->drawAlert(Landroid/graphics/Canvas;Ljava/lang/String;IFIF)V

    goto/16 :goto_c

    .line 229
    :cond_43a
    const/4 v2, 0x0

    goto :goto_428

    .line 230
    :cond_43c
    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_42d

    .line 231
    :cond_43f
    invoke-virtual/range {v20 .. v20}, Lcom/isaigu/gymapp/wearable/vr/VrView;->paused()Z

    move-result v2

    if-eqz v2, :cond_c

    .line 232
    const-string v2, "\u275a\u275a \u0418\u0433\u0440\u0430\u0442\u0430 \u0447\u0430\u043a\u0430"

    const-string v3, "\u275a\u275a The game waits"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->PAUSE:I

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v6, v19

    move/from16 v7, v18

    invoke-direct/range {v2 .. v8}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->drawAlert(Landroid/graphics/Canvas;Ljava/lang/String;IFIF)V

    goto/16 :goto_c
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    .prologue
    const/high16 v4, 0x42c80000    # 100.0f

    const/4 v0, 0x1

    .line 309
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->compact:Z

    if-nez v1, :cond_e

    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_10

    .line 310
    :cond_e
    const/4 v0, 0x0

    .line 333
    :cond_f
    :goto_f
    return v0

    .line 312
    :cond_10
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_23

    .line 313
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->downX:F

    .line 314
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->downY:F

    goto :goto_f

    .line 317
    :cond_23
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-ne v1, v0, :cond_f

    .line 318
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v1, v2

    .line 319
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->downX:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v1

    if-gez v2, :cond_f

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->downY:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v1, v2, v1

    if-gez v1, :cond_f

    .line 320
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    div-float/2addr v1, v2

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 321
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cy:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    div-float/2addr v2, v3

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 322
    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->mark(II)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 323
    iput v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markX:I

    .line 324
    iput v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markZ:I

    .line 325
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nowMs()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markAt:J

    .line 326
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 327
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->performClick()Z

    .line 328
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->invalidate()V

    goto :goto_f
.end method

.method public performClick()Z
    .registers 2

    .prologue
    .line 338
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method
