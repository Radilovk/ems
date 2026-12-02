.class final Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;
.super Ljava/lang/Object;
.source "VrCoachOverlay.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Drag"
.end annotation


# instance fields
.field private lx0:I

.field private ly0:I

.field private moved:Z

.field private x0:F

.field private y0:F


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 297
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 10

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 306
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->lp:Landroid/view/WindowManager$LayoutParams;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$700()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_e

    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->root:Landroid/widget/FrameLayout;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$800()Landroid/widget/FrameLayout;

    move-result-object v2

    if-nez v2, :cond_f

    .line 334
    :cond_e
    :goto_e
    return v0

    .line 309
    :cond_f
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    packed-switch v2, :pswitch_data_92

    .line 334
    :pswitch_16
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;->moved:Z

    goto :goto_e

    .line 311
    :pswitch_19
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iput v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;->x0:F

    .line 312
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    iput v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;->y0:F

    .line 313
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->lp:Landroid/view/WindowManager$LayoutParams;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$700()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;->lx0:I

    .line 314
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->lp:Landroid/view/WindowManager$LayoutParams;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$700()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    iput v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;->ly0:I

    .line 315
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;->moved:Z

    .line 316
    instance-of v2, p1, Landroid/widget/TextView;

    if-nez v2, :cond_e

    move v0, v1

    goto :goto_e

    .line 318
    :pswitch_3d
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iget v3, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;->x0:F

    sub-float/2addr v2, v3

    .line 319
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    iget v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;->y0:F

    sub-float/2addr v3, v4

    .line 320
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v5

    add-float/2addr v4, v5

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_65

    .line 321
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;->moved:Z

    .line 323
    :cond_65
    iget-boolean v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;->moved:Z

    if-eqz v4, :cond_e

    .line 324
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->lp:Landroid/view/WindowManager$LayoutParams;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$700()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v4, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;->lx0:I

    float-to-int v2, v2

    sub-int v2, v4, v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 325
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->lp:Landroid/view/WindowManager$LayoutParams;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$700()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay$Drag;->ly0:I

    float-to-int v3, v3

    add-int/2addr v2, v3

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 327
    :try_start_7e
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->wm:Landroid/view/WindowManager;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$900()Landroid/view/WindowManager;

    move-result-object v0

    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->root:Landroid/widget/FrameLayout;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$800()Landroid/widget/FrameLayout;

    move-result-object v2

    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->lp:Landroid/view/WindowManager$LayoutParams;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachOverlay;->access$700()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_8d
    .catch Ljava/lang/Throwable; {:try_start_7e .. :try_end_8d} :catch_8f

    :goto_8d
    move v0, v1

    .line 330
    goto :goto_e

    .line 328
    :catch_8f
    move-exception v0

    goto :goto_8d

    .line 309
    nop

    :pswitch_data_92
    .packed-switch 0x0
        :pswitch_19
        :pswitch_16
        :pswitch_3d
    .end packed-switch
.end method
