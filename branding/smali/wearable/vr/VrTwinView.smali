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

.field private static final BOX_AHEAD_M:F = 2.2f

.field private static final BOX_BEHIND_M:F = 1.3f

.field private static final BOX_SIDE_M:F = 1.8f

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

    .line 56
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 37
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    .line 38
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    .line 39
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    .line 40
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->rect:Landroid/graphics/RectF;

    .line 41
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->path:Landroid/graphics/Path;

    .line 43
    new-instance v1, Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;-><init>(Lcom/isaigu/gymapp/wearable/vr/VrTwinView;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tick:Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;

    .line 57
    iput-boolean p2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->compact:Z

    .line 58
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 59
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 60
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 61
    if-nez p2, :cond_49

    :goto_45
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->setClickable(Z)V

    .line 62
    return-void

    .line 61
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
    const/16 v1, 0x3c

    .line 68
    if-nez p0, :cond_d

    .line 69
    const-string v0, "\u041d\u044f\u043c\u0430 \u043a\u0430\u0440\u0442\u0438\u043d\u0430 \u2014 \u043f\u0443\u0441\u043d\u0438 \u0438\u0433\u0440\u0430\u0442\u0430 \u0432 \u043e\u0447\u0438\u043b\u0430\u0442\u0430 (XEMS Studio \u0438\u043b\u0438 \u043f\u0430\u0447\u043d\u0430\u0442\u0430 \u0438\u0433\u0440\u0430)"

    const-string v1, "No picture \u2014 start the game on the headset (XEMS Studio or a patched game)"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 100
    :goto_c
    return-object v0

    .line 72
    :cond_d
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcL:I

    if-nez v0, :cond_36

    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcR:I

    if-nez v0, :cond_36

    .line 73
    if-eqz p1, :cond_20

    const-string v0, "\u041d\u0435 \u0432\u0438\u0436\u0434\u0430 \u0440\u044a\u0446\u0435\u0442\u0435"

    const-string v1, "Hands not seen"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 74
    :cond_20
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->layer:Z

    if-eqz v0, :cond_2d

    const-string v0, "\u041d\u0435 \u0432\u0438\u0436\u0434\u0430 \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u0435\u0440\u0438\u0442\u0435 \u2014 \u0434\u0430 \u0433\u0438 \u0445\u0432\u0430\u043d\u0435 \u0438 \u0432\u0434\u0438\u0433\u043d\u0435"

    const-string v1, "Controllers not seen \u2014 pick them up"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 75
    :cond_2d
    const-string v0, "\u041d\u0435 \u0432\u0438\u0436\u0434\u0430 \u0440\u044a\u0446\u0435\u0442\u0435 \u2014 \u043d\u0435\u043a\u0430 \u0433\u0438 \u0432\u0434\u0438\u0433\u043d\u0435 \u043f\u0440\u0435\u0434 \u043e\u0447\u0438\u043b\u0430\u0442\u0430"

    const-string v1, "Hands not seen \u2014 raise them in front of the headset"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 77
    :cond_36
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcL:I

    if-eqz v0, :cond_3e

    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcR:I

    if-nez v0, :cond_8a

    .line 78
    :cond_3e
    iget v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcL:I

    if-nez v0, :cond_81

    const-string v0, "\u043b\u044f\u0432\u0430\u0442\u0430"

    const-string v1, "the left"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 79
    :goto_4a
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

    .line 78
    :cond_81
    const-string v0, "\u0434\u044f\u0441\u043d\u0430\u0442\u0430"

    const-string v1, "the right"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4a

    .line 81
    :cond_8a
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->layer:Z

    if-eqz v0, :cond_aa

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrBox;->guardDown()Z

    move-result v0

    if-eqz v0, :cond_aa

    .line 82
    if-eqz p1, :cond_a0

    const-string v0, "\u0413\u0430\u0440\u0434\u044a\u0442 \u0435 \u0434\u043e\u043b\u0443"

    const-string v1, "Guard down"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 83
    :cond_a0
    const-string v0, "\u0413\u0430\u0440\u0434\u044a\u0442 \u0435 \u0434\u043e\u043b\u0443 \u2014 \u0440\u044a\u0446\u0435\u0442\u0435 \u043f\u0440\u0435\u0434 \u043b\u0438\u0446\u0435\u0442\u043e (\ud83d\udcf3 \u0441\u0438\u0433\u043d\u0430\u043b)"

    const-string v1, "Guard down \u2014 hands up to the face (\ud83d\udcf3 cue)"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 85
    :cond_aa
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrView;->offCentreCm()I

    move-result v2

    .line 86
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->layer:Z

    if-eqz v0, :cond_ec

    const/16 v0, 0x5a

    :goto_b4
    if-le v2, v0, :cond_172

    .line 87
    if-eqz p1, :cond_ee

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0418\u0437\u0432\u044a\u043d \u0441\u0440\u0435\u0434\u0430\u0442\u0430 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->metres(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Off the middle "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->metres(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    :cond_ec
    move v0, v1

    .line 86
    goto :goto_b4

    .line 88
    :cond_ee
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->layer:Z

    if-eqz v0, :cond_132

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041e\u0442\u0438\u0434\u0435 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->metres(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u043e\u0442 \u0441\u0440\u0435\u0434\u0430\u0442\u0430 \u2014 \u0434\u0430 \u0441\u0435 \u0432\u044a\u0440\u043d\u0435"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Moved "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->metres(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " off the middle \u2014 bring them back"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 90
    :cond_132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0418\u0437\u043b\u0435\u0437\u0435 \u043e\u0442 \u0441\u0440\u0435\u0434\u0430\u0442\u0430 \u0441 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->metres(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u2014 \u201e\u0412\u044a\u0440\u043d\u0438 \u0432 \u0441\u0440\u0435\u0434\u0430\u0442\u0430\u201c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Off the middle by "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->metres(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2014 \"Back to the middle\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 93
    :cond_172
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrView;->yawDeg()I

    move-result v2

    .line 94
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrView;->layer:Z

    if-nez v0, :cond_221

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrView;->playing()Z

    move-result v0

    if-eqz v0, :cond_221

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrView;->paused()Z

    move-result v0

    if-nez v0, :cond_221

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-le v0, v1, :cond_221

    .line 95
    if-lez v2, :cond_1c4

    const-string v0, "\u0432\u0434\u044f\u0441\u043d\u043e"

    const-string v1, "right"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 96
    :goto_196
    if-eqz p1, :cond_1cd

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

    .line 95
    :cond_1c4
    const-string v0, "\u0432\u043b\u044f\u0432\u043e"

    const-string v1, "left"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_196

    .line 97
    :cond_1cd
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0413\u043b\u0435\u0434\u0430 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\u00b0 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u2014 \u0430\u043a\u043e \u043d\u0430\u043f\u0440\u0435\u0434 \u0435 \u0442\u0430\u043c: \u201e\u0426\u0435\u043d\u0442\u0440\u0438\u0440\u0430\u0439\u201c"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Looks "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u00b0 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u2014 if ahead is there: \"Centre\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 100
    :cond_221
    const/4 v0, 0x0

    goto/16 :goto_c
.end method

.method private boxFlashes(Landroid/graphics/Canvas;Lcom/isaigu/gymapp/wearable/vr/VrView;FFFF)V
    .registers 24

    .prologue
    .line 256
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nowMs()J

    move-result-wide v6

    .line 257
    const/4 v4, 0x2

    new-array v5, v4, [J

    const/4 v4, 0x0

    sget-wide v8, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punchLAt:J

    aput-wide v8, v5, v4

    const/4 v4, 0x1

    sget-wide v8, Lcom/isaigu/gymapp/wearable/vr/VrBox;->punchRAt:J

    aput-wide v8, v5, v4

    .line 258
    const/4 v4, 0x2

    new-array v8, v4, [[I

    const/4 v4, 0x0

    move-object/from16 v0, p2

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->handL:[I

    aput-object v9, v8, v4

    const/4 v4, 0x1

    move-object/from16 v0, p2

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->handR:[I

    aput-object v9, v8, v4

    .line 259
    const/4 v4, 0x0

    :goto_23
    const/4 v9, 0x2

    if-ge v4, v9, :cond_8d

    .line 260
    aget-wide v10, v5, v4

    sub-long v10, v6, v10

    .line 261
    aget-wide v12, v5, v4

    const-wide/16 v14, 0x0

    cmp-long v9, v12, v14

    if-lez v9, :cond_8a

    const-wide/16 v12, 0x15e

    cmp-long v9, v10, v12

    if-gez v9, :cond_8a

    .line 262
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/4 v12, -0x1

    const/high16 v13, 0x43660000    # 230.0f

    const/high16 v14, 0x3f800000    # 1.0f

    long-to-float v15, v10

    const/high16 v16, 0x43af0000    # 350.0f

    div-float v15, v15, v16

    sub-float/2addr v14, v15

    mul-float/2addr v13, v14

    float-to-int v13, v13

    invoke-static {v12, v13}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v12

    invoke-virtual {v9, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 263
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/high16 v12, 0x40400000    # 3.0f

    mul-float v12, v12, p6

    invoke-virtual {v9, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 264
    aget-object v9, v8, v4

    const/4 v12, 0x0

    aget v9, v9, v12

    int-to-float v9, v9

    move-object/from16 v0, p0

    invoke-direct {v0, v9}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->sx(F)F

    move-result v9

    aget-object v12, v8, v4

    const/4 v13, 0x2

    aget v12, v12, v13

    int-to-float v12, v12

    move-object/from16 v0, p0

    invoke-direct {v0, v12}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->sy(F)F

    move-result v12

    const/high16 v13, 0x41200000    # 10.0f

    mul-float v13, v13, p6

    long-to-float v10, v10

    const/high16 v11, 0x43af0000    # 350.0f

    div-float/2addr v10, v11

    const/high16 v11, 0x41600000    # 14.0f

    mul-float/2addr v10, v11

    mul-float v10, v10, p6

    add-float/2addr v10, v13

    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v9, v12, v10, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 259
    :cond_8a
    add-int/lit8 v4, v4, 0x1

    goto :goto_23

    .line 267
    :cond_8d
    sget-wide v4, Lcom/isaigu/gymapp/wearable/vr/VrBox;->takenAt:J

    sub-long/2addr v6, v4

    .line 268
    sget-wide v4, Lcom/isaigu/gymapp/wearable/vr/VrBox;->takenAt:J

    const-wide/16 v8, 0x0

    cmp-long v4, v4, v8

    if-lez v4, :cond_e4

    const-wide/16 v4, 0x1f4

    cmp-long v4, v6, v4

    if-gez v4, :cond_e4

    .line 269
    sget v4, Lcom/isaigu/gymapp/wearable/vr/VrBox;->takenRegion:I

    .line 270
    const/4 v5, 0x5

    if-ne v4, v5, :cond_e5

    const v4, -0xb2b3

    .line 271
    :goto_a6
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/high16 v8, 0x437f0000    # 255.0f

    const/high16 v9, 0x3f800000    # 1.0f

    long-to-float v10, v6

    const/high16 v11, 0x43fa0000    # 500.0f

    div-float/2addr v10, v11

    sub-float/2addr v9, v10

    mul-float/2addr v8, v9

    float-to-int v8, v8

    invoke-static {v4, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v4

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 272
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/high16 v5, 0x40800000    # 4.0f

    mul-float v5, v5, p6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 273
    const/high16 v4, 0x40800000    # 4.0f

    mul-float v4, v4, p6

    add-float v4, v4, p5

    long-to-float v5, v6

    const/high16 v6, 0x43fa0000    # 500.0f

    div-float/2addr v5, v6

    const/high16 v6, 0x41900000    # 18.0f

    mul-float/2addr v5, v6

    mul-float v5, v5, p6

    add-float/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, p3

    move/from16 v2, p4

    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 275
    :cond_e4
    return-void

    .line 270
    :cond_e5
    const/4 v5, 0x6

    if-eq v4, v5, :cond_eb

    const/4 v5, 0x7

    if-ne v4, v5, :cond_ef

    :cond_eb
    const v4, -0xb25c01

    goto :goto_a6

    :cond_ef
    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_a6
.end method

.method private drawAlert(Landroid/graphics/Canvas;Ljava/lang/String;IFIF)V
    .registers 16

    .prologue
    const/high16 v7, 0x40c00000    # 6.0f

    const/high16 v8, 0x40000000    # 2.0f

    .line 314
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->compact:Z

    if-eqz v0, :cond_7c

    const/16 v0, 0xc

    :goto_c
    int-to-float v0, v0

    mul-float/2addr v0, p6

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 315
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 316
    const/high16 v0, 0x41400000    # 12.0f

    mul-float v2, v0, p6

    .line 317
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->compact:Z

    if-eqz v0, :cond_7f

    const/16 v0, 0x18

    :goto_21
    int-to-float v0, v0

    mul-float/2addr v0, p6

    .line 318
    int-to-float v3, p5

    sub-float/2addr v3, v0

    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v4, p6

    sub-float/2addr v3, v4

    .line 319
    mul-float v4, v7, p6

    div-float v5, p4, v8

    div-float v6, v1, v8

    sub-float/2addr v5, v6

    sub-float/2addr v5, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 320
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

    .line 321
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    const/16 v2, 0xe6

    invoke-static {p3, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 322
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->rect:Landroid/graphics/RectF;

    div-float v2, v0, v8

    div-float v4, v0, v8

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 323
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    const v2, -0xf9ede4

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 324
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

    .line 325
    return-void

    .line 314
    :cond_7c
    const/16 v0, 0x11

    goto :goto_c

    .line 317
    :cond_7f
    const/16 v0, 0x26

    goto :goto_21
.end method

.method private drawGauge(Landroid/graphics/Canvas;Lcom/isaigu/gymapp/wearable/vr/VrView;FIFF)V
    .registers 16

    .prologue
    .line 293
    invoke-virtual {p2}, Lcom/isaigu/gymapp/wearable/vr/VrView;->heightPct()I

    move-result v8

    .line 294
    const/high16 v0, 0x42200000    # 40.0f

    mul-float v2, v0, p6

    .line 295
    int-to-float v0, p4

    const/high16 v1, 0x42600000    # 56.0f

    mul-float/2addr v1, p6

    sub-float v4, v0, v1

    .line 296
    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, p5, v0

    add-float v1, p3, v0

    .line 297
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, p6

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 298
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 299
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/16 v5, 0x30

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 300
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    move-object v0, p1

    move v3, v1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 301
    if-lez v8, :cond_89

    .line 302
    const/4 v0, 0x0

    const v3, 0x3f8ccccd    # 1.1f

    int-to-float v5, v8

    const/high16 v6, 0x42c80000    # 100.0f

    div-float/2addr v5, v6

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 303
    sub-float v2, v4, v2

    mul-float/2addr v0, v2

    const v2, 0x3f8ccccd    # 1.1f

    div-float/2addr v0, v2

    sub-float v6, v4, v0

    .line 304
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/16 v0, 0x55

    if-ge v8, v0, :cond_91

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    :goto_5a
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 305
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    move-object v2, p1

    move v3, v1

    move v5, v1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 306
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    const/high16 v2, 0x41300000    # 11.0f

    mul-float/2addr v2, p6

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 307
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 308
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

    .line 310
    :cond_89
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 311
    return-void

    .line 304
    :cond_91
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    goto :goto_5a

    .line 308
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
    .line 278
    if-nez p3, :cond_3

    .line 289
    :goto_2
    return-void

    .line 281
    :cond_3
    const/4 v0, 0x0

    aget v0, p2, v0

    int-to-float v0, v0

    invoke-direct {p0, v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->sx(F)F

    move-result v0

    .line 282
    const/4 v1, 0x2

    aget v1, p2, v1

    int-to-float v1, v1

    invoke-direct {p0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->sy(F)F

    move-result v1

    .line 283
    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, p6

    const v3, 0x3db851ec    # 0.09f

    iget v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 284
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v3, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 285
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 286
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    const v4, -0xf9ede4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 287
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    const v4, 0x3f8ccccd    # 1.1f

    mul-float/2addr v4, v2

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 288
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
    .line 328
    packed-switch p0, :pswitch_data_1a

    .line 342
    :pswitch_3
    const v0, -0xb2b3

    :goto_6
    return v0

    .line 330
    :pswitch_7
    const v0, -0xd92601

    goto :goto_6

    .line 332
    :pswitch_b
    const v0, -0x47b201

    goto :goto_6

    .line 335
    :pswitch_f
    const/16 v0, -0x61cd

    goto :goto_6

    .line 338
    :pswitch_12
    const v0, -0xbf008d

    goto :goto_6

    .line 340
    :pswitch_16
    const v0, -0x9941

    goto :goto_6

    .line 328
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
    .line 104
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
    .line 129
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
    .line 133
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
    .line 108
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/widget/XemsLang;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method markMiddle()V
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 384
    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markX:I

    .line 385
    iput v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markZ:I

    .line 386
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nowMs()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markAt:J

    .line 387
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->invalidate()V

    .line 388
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .prologue
    .line 115
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 116
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->attached:Z

    .line 117
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tick:Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 118
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tick:Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->post(Ljava/lang/Runnable;)Z

    .line 119
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .prologue
    .line 123
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->attached:Z

    .line 124
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tick:Lcom/isaigu/gymapp/wearable/vr/VrTwinView$Tick;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 125
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 126
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 24

    .prologue
    .line 138
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->getWidth()I

    move-result v5

    .line 139
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->getHeight()I

    move-result v18

    .line 140
    if-lez v5, :cond_c

    if-gtz v18, :cond_d

    .line 252
    :cond_c
    :goto_c
    return-void

    .line 143
    :cond_d
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v8, v2, Landroid/util/DisplayMetrics;->density:F

    .line 144
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->compact:Z

    if-eqz v2, :cond_df

    const/4 v2, 0x0

    move/from16 v16, v2

    .line 145
    :goto_20
    int-to-float v2, v5

    sub-float v19, v2, v16

    .line 146
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->view()Lcom/isaigu/gymapp/wearable/vr/VrView;

    move-result-object v20

    .line 147
    if-eqz v20, :cond_e6

    move-object/from16 v0, v20

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->layer:Z

    if-eqz v2, :cond_e6

    const/4 v2, 0x1

    move v3, v2

    .line 148
    :goto_31
    if-eqz v3, :cond_ea

    const v2, 0x400ccccd    # 2.2f

    move v4, v2

    .line 149
    :goto_37
    if-eqz v3, :cond_ef

    const v2, 0x3fa66666    # 1.3f

    move v6, v2

    .line 150
    :goto_3d
    if-eqz v3, :cond_f5

    const v2, 0x3fe66666    # 1.8f

    move v9, v2

    .line 151
    :goto_43
    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v9

    div-float v2, v19, v2

    move/from16 v0, v18

    int-to-float v3, v0

    add-float v7, v4, v6

    div-float/2addr v3, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    move-object/from16 v0, p0

    iput v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    .line 152
    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v19, v2

    move-object/from16 v0, p0

    iput v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    .line 153
    move/from16 v0, v18

    int-to-float v2, v0

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v3, v6

    sub-float/2addr v2, v3

    move-object/from16 v0, p0

    iput v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cy:F

    .line 155
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 156
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    sget-boolean v2, Lcom/isaigu/gymapp/widget/XemsUi;->dark:Z

    if-eqz v2, :cond_fb

    const v2, -0xf8eee4

    :goto_7f
    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 157
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->rect:Landroid/graphics/RectF;

    const/4 v3, 0x0

    const/4 v7, 0x0

    int-to-float v5, v5

    move/from16 v0, v18

    int-to-float v10, v0

    invoke-virtual {v2, v3, v7, v5, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 158
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->rect:Landroid/graphics/RectF;

    const/high16 v3, 0x41900000    # 18.0f

    mul-float/2addr v3, v8

    const/high16 v5, 0x41900000    # 18.0f

    mul-float/2addr v5, v8

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v5, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 161
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const v3, 0x3f99999a    # 1.2f

    mul-float/2addr v3, v8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 162
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/16 v5, 0x40

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 163
    const/16 v2, 0x32

    :goto_be
    const/16 v3, 0x96

    if-gt v2, v3, :cond_ff

    .line 164
    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cy:F

    int-to-float v7, v2

    const/high16 v10, 0x42c80000    # 100.0f

    div-float/2addr v7, v10

    move-object/from16 v0, p0

    iget v10, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v7, v10

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v3, v5, v7, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 163
    add-int/lit8 v2, v2, 0x32

    goto :goto_be

    .line 144
    :cond_df
    const/high16 v2, 0x42080000    # 34.0f

    mul-float/2addr v2, v8

    move/from16 v16, v2

    goto/16 :goto_20

    .line 147
    :cond_e6
    const/4 v2, 0x0

    move v3, v2

    goto/16 :goto_31

    .line 148
    :cond_ea
    const/high16 v2, 0x40a00000    # 5.0f

    move v4, v2

    goto/16 :goto_37

    .line 149
    :cond_ef
    const v2, 0x3fb33333    # 1.4f

    move v6, v2

    goto/16 :goto_3d

    .line 150
    :cond_f5
    const v2, 0x4019999a    # 2.4f

    move v9, v2

    goto/16 :goto_43

    .line 156
    :cond_fb
    const v2, -0x150e09

    goto :goto_7f

    .line 166
    :cond_ff
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/16 v5, 0x28

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 167
    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cy:F

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v4, v5

    sub-float v4, v2, v4

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cy:F

    move-object/from16 v0, p0

    iget v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v6, v7

    add-float/2addr v6, v2

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 168
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v3, v9

    sub-float v3, v2, v3

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cy:F

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v5, v9

    add-float/2addr v5, v2

    move-object/from16 v0, p0

    iget v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cy:F

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 169
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->compact:Z

    if-nez v2, :cond_18b

    .line 170
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    const/high16 v3, 0x41500000    # 13.0f

    mul-float/2addr v3, v8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 171
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->text:Landroid/graphics/Paint;

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 172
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

    .line 175
    :cond_18b
    if-nez v20, :cond_1a5

    .line 176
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

    .line 181
    :cond_1a5
    move-object/from16 v0, v20

    iget v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->n:I

    add-int/lit8 v2, v2, -0x1

    :goto_1ab
    if-ltz v2, :cond_25d

    .line 182
    move-object/from16 v0, v20

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->elem:[[I

    aget-object v3, v3, v2

    .line 183
    const/4 v4, 0x0

    aget v4, v3, v4

    int-to-float v4, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->sx(F)F

    move-result v4

    .line 184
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

    .line 185
    move-object/from16 v0, v20

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->kind:[I

    aget v5, v5, v2

    .line 186
    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->kindColor(I)I

    move-result v6

    .line 187
    const/high16 v7, 0x40800000    # 4.0f

    mul-float/2addr v7, v8

    const v9, 0x3e051eb8    # 0.13f

    move-object/from16 v0, p0

    iget v10, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v9, v10

    invoke-static {v7, v9}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 188
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v9, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 189
    const/4 v6, 0x5

    if-lt v5, v6, :cond_253

    const/16 v6, 0x9

    if-gt v5, v6, :cond_253

    .line 190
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

    .line 191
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

    .line 195
    :goto_225
    move-object/from16 v0, v20

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->eflags:[I

    aget v5, v5, v2

    and-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_24f

    .line 196
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/16 v6, -0x36b3

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 197
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/high16 v6, 0x40200000    # 2.5f

    mul-float/2addr v6, v8

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 198
    const/high16 v5, 0x40400000    # 3.0f

    mul-float/2addr v5, v8

    add-float/2addr v5, v7

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v3, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 181
    :cond_24f
    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_1ab

    .line 193
    :cond_253
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v3, v7, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_225

    .line 203
    :cond_25d
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nowMs()J

    move-result-wide v2

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markAt:J

    sub-long/2addr v2, v4

    .line 204
    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markAt:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_2c1

    const-wide/16 v4, 0x2ee0

    cmp-long v4, v2, v4

    if-gez v4, :cond_2c1

    .line 205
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

    .line 206
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/high16 v3, 0x40400000    # 3.0f

    mul-float/2addr v3, v8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 207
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

    .line 211
    :cond_2c1
    invoke-virtual/range {v20 .. v20}, Lcom/isaigu/gymapp/wearable/vr/VrView;->offCentreCm()I

    move-result v3

    .line 212
    const/16 v2, 0x23

    if-gt v3, v2, :cond_365

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    move/from16 v17, v2

    .line 213
    :goto_2cd
    move-object/from16 v0, v20

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->head:[I

    const/4 v4, 0x0

    aget v2, v2, v4

    int-to-float v2, v2

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->sx(F)F

    move-result v5

    .line 214
    move-object/from16 v0, v20

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->head:[I

    const/4 v4, 0x2

    aget v2, v2, v4

    int-to-float v2, v2

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->sy(F)F

    move-result v6

    .line 215
    const/16 v2, 0x23

    if-le v3, v2, :cond_317

    .line 216
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/16 v3, 0x90

    move/from16 v0, v17

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 217
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 218
    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cy:F

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->line:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 220
    :cond_317
    move-object/from16 v0, v20

    iget v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->yawDeci:I

    int-to-float v2, v2

    const/high16 v3, 0x41200000    # 10.0f

    div-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    double-to-float v0, v2

    move/from16 v21, v0

    .line 221
    const v2, 0x3fa66666    # 1.3f

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v3, v2

    .line 222
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 223
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 224
    const/16 v2, -0x2d

    :goto_33f
    const/16 v4, 0x2d

    if-gt v2, v4, :cond_376

    .line 225
    move/from16 v0, v21

    float-to-double v10, v0

    int-to-double v12, v2

    invoke-static {v12, v13}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v12

    add-double/2addr v10, v12

    .line 226
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->path:Landroid/graphics/Path;

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v7, v12

    mul-float/2addr v7, v3

    add-float/2addr v7, v5

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v9, v10

    mul-float/2addr v9, v3

    sub-float v9, v6, v9

    invoke-virtual {v4, v7, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 224
    add-int/lit8 v2, v2, 0xf

    goto :goto_33f

    .line 212
    :cond_365
    const/16 v2, 0x3c

    if-gt v3, v2, :cond_36f

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    move/from16 v17, v2

    goto/16 :goto_2cd

    :cond_36f
    const v2, -0xb2b3

    move/from16 v17, v2

    goto/16 :goto_2cd

    .line 228
    :cond_376
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 229
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    const/16 v4, 0x30

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 230
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->path:Landroid/graphics/Path;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 231
    move-object/from16 v0, v20

    iget-object v11, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->handL:[I

    move-object/from16 v0, v20

    iget v12, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcL:I

    const v13, -0xc82f15

    const-string v2, "\u041b"

    const-string v3, "L"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move v15, v8

    invoke-direct/range {v9 .. v15}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->hand(Landroid/graphics/Canvas;[IIILjava/lang/String;F)V

    .line 232
    move-object/from16 v0, v20

    iget-object v11, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->handR:[I

    move-object/from16 v0, v20

    iget v12, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcR:I

    const v13, -0x853a

    const-string v2, "\u0414"

    const-string v3, "R"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move v15, v8

    invoke-direct/range {v9 .. v15}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->hand(Landroid/graphics/Canvas;[IIILjava/lang/String;F)V

    .line 233
    const/high16 v2, 0x41100000    # 9.0f

    mul-float/2addr v2, v8

    const v3, 0x3e2e147b    # 0.17f

    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    mul-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 234
    move-object/from16 v0, v20

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->layer:Z

    if-eqz v2, :cond_3ed

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, v20

    .line 235
    invoke-direct/range {v2 .. v8}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->boxFlashes(Landroid/graphics/Canvas;Lcom/isaigu/gymapp/wearable/vr/VrView;FFFF)V

    .line 237
    :cond_3ed
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    move/from16 v0, v17

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 238
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v6, v7, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 239
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    const v3, -0xf9ede4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 240
    move/from16 v0, v21

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v7

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, v3

    add-float/2addr v2, v5

    move/from16 v0, v21

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v3, v4

    mul-float/2addr v3, v7

    const v4, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, v4

    sub-float v3, v6, v3

    const v4, 0x3e8f5c29    # 0.28f

    mul-float/2addr v4, v7

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 242
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->compact:Z

    if-nez v2, :cond_448

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, v20

    move/from16 v5, v19

    move/from16 v6, v18

    move/from16 v7, v16

    .line 243
    invoke-direct/range {v2 .. v8}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->drawGauge(Landroid/graphics/Canvas;Lcom/isaigu/gymapp/wearable/vr/VrView;FIFF)V

    .line 245
    :cond_448
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->compact:Z

    move-object/from16 v0, v20

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->alert(Lcom/isaigu/gymapp/wearable/vr/VrView;Z)Ljava/lang/String;

    move-result-object v4

    .line 246
    if-eqz v4, :cond_478

    .line 247
    move-object/from16 v0, v20

    iget v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcL:I

    if-eqz v2, :cond_460

    move-object/from16 v0, v20

    iget v2, v0, Lcom/isaigu/gymapp/wearable/vr/VrView;->srcR:I

    if-nez v2, :cond_473

    :cond_460
    const/4 v2, 0x1

    .line 248
    :goto_461
    if-eqz v2, :cond_475

    const v5, -0xb2b3

    :goto_466
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v6, v19

    move/from16 v7, v18

    invoke-direct/range {v2 .. v8}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->drawAlert(Landroid/graphics/Canvas;Ljava/lang/String;IFIF)V

    goto/16 :goto_c

    .line 247
    :cond_473
    const/4 v2, 0x0

    goto :goto_461

    .line 248
    :cond_475
    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_466

    .line 249
    :cond_478
    invoke-virtual/range {v20 .. v20}, Lcom/isaigu/gymapp/wearable/vr/VrView;->paused()Z

    move-result v2

    if-eqz v2, :cond_c

    .line 250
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

    .line 350
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->compact:Z

    if-nez v1, :cond_14

    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-lez v1, :cond_14

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->layerOnly()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 351
    :cond_14
    const/4 v0, 0x0

    .line 374
    :cond_15
    :goto_15
    return v0

    .line 353
    :cond_16
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_29

    .line 354
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->downX:F

    .line 355
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->downY:F

    goto :goto_15

    .line 358
    :cond_29
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-ne v1, v0, :cond_15

    .line 359
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v1, v2

    .line 360
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->downX:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v1

    if-gez v2, :cond_15

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->downY:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v1, v2, v1

    if-gez v1, :cond_15

    .line 361
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cx:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    div-float/2addr v1, v2

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 362
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->cy:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->scale:F

    div-float/2addr v2, v3

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 363
    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->mark(II)Z

    move-result v3

    if-eqz v3, :cond_15

    .line 364
    iput v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markX:I

    .line 365
    iput v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markZ:I

    .line 366
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->nowMs()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->markAt:J

    .line 367
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 368
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->performClick()Z

    .line 369
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/vr/VrTwinView;->invalidate()V

    goto :goto_15
.end method

.method public performClick()Z
    .registers 2

    .prologue
    .line 379
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method
