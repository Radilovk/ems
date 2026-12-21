.class public final Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;
.super Ljava/lang/Object;
.source "FigureLook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/FigureLook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Hold"
.end annotation


# instance fields
.field private final cb:Lcom/isaigu/gymapp/bodytech/FigureLook$OnLook;

.field private hr:F

.field private hx:F

.field private hy:F

.field private on:Z

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private t0:J

.field private final v:Landroid/view/View;

.field private x0:F

.field private y0:F


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/isaigu/gymapp/bodytech/FigureLook$OnLook;)V
    .registers 5

    .prologue
    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->p:Landroid/graphics/Paint;

    .line 83
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->r:Landroid/graphics/RectF;

    .line 90
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->v:Landroid/view/View;

    .line 91
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->cb:Lcom/isaigu/gymapp/bodytech/FigureLook$OnLook;

    .line 92
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 93
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 94
    return-void
.end method


# virtual methods
.method public active()Z
    .registers 2

    .prologue
    .line 124
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->on:Z

    return v0
.end method

.method public cancel()V
    .registers 2

    .prologue
    .line 117
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->on:Z

    if-nez v0, :cond_5

    .line 121
    :goto_4
    return-void

    .line 118
    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->on:Z

    .line 119
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->v:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 120
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    goto :goto_4
.end method

.method public down(Landroid/graphics/RectF;FF)V
    .registers 8

    .prologue
    .line 98
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->cancel()V

    .line 99
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->on:Z

    .line 100
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->t0:J

    .line 101
    iput p2, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->x0:F

    .line 102
    iput p3, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->y0:F

    .line 103
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->hx:F

    .line 104
    iget v0, p1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const v2, 0x3d8f5c29    # 0.07f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->hy:F

    .line 105
    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v0

    const v1, 0x3dae147b    # 0.085f

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->hr:F

    .line 106
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->v:Landroid/view/View;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, p0, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 107
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->v:Landroid/view/View;

    const-wide/16 v2, 0x15e

    invoke-virtual {v0, v2, v3}, Landroid/view/View;->postInvalidateDelayed(J)V

    .line 108
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 10

    .prologue
    const-wide/16 v4, 0x15e

    .line 143
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->on:Z

    if-nez v0, :cond_7

    .line 158
    :goto_6
    return-void

    .line 144
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->t0:J

    sub-long/2addr v0, v2

    .line 145
    cmp-long v2, v0, v4

    if-gez v2, :cond_1a

    .line 146
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->v:Landroid/view/View;

    sub-long v0, v4, v0

    invoke-virtual {v2, v0, v1}, Landroid/view/View;->postInvalidateDelayed(J)V

    goto :goto_6

    .line 149
    :cond_1a
    const/high16 v2, 0x3f800000    # 1.0f

    long-to-float v0, v0

    const v1, 0x453b8000    # 3000.0f

    div-float/2addr v0, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 150
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->v:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 151
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->r:Landroid/graphics/RectF;

    iget v3, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->hx:F

    iget v4, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->hr:F

    sub-float/2addr v3, v4

    iget v4, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->hy:F

    iget v5, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->hr:F

    sub-float/2addr v4, v5

    iget v5, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->hx:F

    iget v6, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->hr:F

    add-float/2addr v5, v6

    iget v6, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->hy:F

    iget v7, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->hr:F

    add-float/2addr v6, v7

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 152
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x40400000    # 3.0f

    mul-float/2addr v1, v3

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 153
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->p:Landroid/graphics/Paint;

    const v2, 0x33ffffff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 154
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 155
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->p:Landroid/graphics/Paint;

    const v2, -0xff5111

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 156
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->r:Landroid/graphics/RectF;

    const/high16 v2, -0x3d4c0000    # -90.0f

    const/high16 v3, 0x43b40000    # 360.0f

    mul-float/2addr v3, v0

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 157
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->postInvalidateOnAnimation()V

    goto :goto_6
.end method

.method public move(FF)V
    .registers 5

    .prologue
    .line 112
    const/high16 v0, 0x41600000    # 14.0f

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->v:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    .line 113
    iget-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->on:Z

    if-eqz v1, :cond_2e

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->x0:F

    sub-float v1, p1, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v0

    if-gtz v1, :cond_2b

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->y0:F

    sub-float v1, p2, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v0, v1, v0

    if-lez v0, :cond_2e

    :cond_2b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->cancel()V

    .line 114
    :cond_2e
    return-void
.end method

.method public run()V
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 129
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->on:Z

    if-nez v0, :cond_6

    .line 139
    :goto_5
    return-void

    .line 130
    :cond_6
    iput-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->on:Z

    .line 131
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/FigureLook;->toggle(Landroid/content/Context;)I

    move-result v0

    .line 133
    :try_start_12
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->v:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 134
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->v:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0424\u0438\u0433\u0443\u0440\u0430: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/FigureLook;->name(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_3d} :catch_4c

    .line 137
    :goto_3d
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->cb:Lcom/isaigu/gymapp/bodytech/FigureLook$OnLook;

    if-eqz v1, :cond_46

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->cb:Lcom/isaigu/gymapp/bodytech/FigureLook$OnLook;

    invoke-interface {v1, v0}, Lcom/isaigu/gymapp/bodytech/FigureLook$OnLook;->onLook(I)V

    .line 138
    :cond_46
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureLook$Hold;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    goto :goto_5

    .line 135
    :catch_4c
    move-exception v1

    goto :goto_3d
.end method
