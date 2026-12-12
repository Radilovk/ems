.class final Lcom/isaigu/gymapp/bodytech/BtAusScreen$Stp;
.super Ljava/lang/Object;
.source "BtAusScreen.java"

# interfaces
.implements Lcom/isaigu/gymapp/widget/XemsUi$OnStep;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/BtAusScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Stp"
.end annotation


# static fields
.field static final BMS:I = 0x4

.field static final LEVEL:I = 0x0

.field static final MIN:I = 0x1

.field static final OFF:I = 0x3

.field static final ON:I = 0x2

.field static final RAMP:I = 0x5


# instance fields
.field final s:Lcom/isaigu/gymapp/bodytech/BtAusScreen;

.field final what:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/BtAusScreen;I)V
    .registers 3

    .prologue
    .line 594
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 595
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/BtAusScreen$Stp;->s:Lcom/isaigu/gymapp/bodytech/BtAusScreen;

    .line 596
    iput p2, p0, Lcom/isaigu/gymapp/bodytech/BtAusScreen$Stp;->what:I

    .line 597
    return-void
.end method


# virtual methods
.method public onStep(I)V
    .registers 11

    .prologue
    const/4 v8, 0x0

    const/4 v4, 0x2

    const/4 v3, 0x5

    const/16 v1, 0xa

    const/4 v2, 0x1

    .line 601
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusScreen$Stp;->s:Lcom/isaigu/gymapp/bodytech/BtAusScreen;

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/BtAusScreen;->run:Lcom/isaigu/gymapp/bodytech/BtAusRun;

    .line 603
    iget v0, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->state:I

    if-eqz v0, :cond_47

    iget v0, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->cur:I

    if-ltz v0, :cond_47

    iget v0, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->cur:I

    .line 604
    :goto_14
    invoke-virtual {v5, v0}, Lcom/isaigu/gymapp/bodytech/BtAusRun;->ph(I)Lcom/isaigu/gymapp/bodytech/BtAus$Ph;

    move-result-object v6

    .line 605
    iget v7, p0, Lcom/isaigu/gymapp/bodytech/BtAusScreen$Stp;->what:I

    if-nez v7, :cond_52

    .line 606
    iget-object v6, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->level:[I

    aget v6, v6, v0

    .line 607
    if-ge v6, v1, :cond_4a

    move v1, v2

    .line 608
    :goto_23
    if-gez p1, :cond_2d

    if-le v6, v2, :cond_2d

    add-int/lit8 v3, v6, -0x1

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 609
    :cond_2d
    iget-object v3, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->level:[I

    const/16 v4, 0x63

    mul-int/2addr v1, p1

    add-int/2addr v1, v6

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    aput v1, v3, v0

    .line 610
    iget v0, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->state:I

    if-eqz v0, :cond_77

    .line 611
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusScreen$Stp;->s:Lcom/isaigu/gymapp/bodytech/BtAusScreen;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusScreen;->live()V

    .line 645
    :goto_46
    return-void

    .line 603
    :cond_47
    iget v0, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->sel:I

    goto :goto_14

    .line 607
    :cond_4a
    const/16 v1, 0x28

    if-ge v6, v1, :cond_50

    move v1, v4

    goto :goto_23

    :cond_50
    move v1, v3

    goto :goto_23

    .line 614
    :cond_52
    iget v7, p0, Lcom/isaigu/gymapp/bodytech/BtAusScreen$Stp;->what:I

    if-ne v7, v2, :cond_7f

    .line 615
    iget-object v4, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->minutes:[I

    aget v4, v4, v0

    .line 616
    if-ge v4, v1, :cond_7d

    move v1, v2

    .line 617
    :goto_5d
    if-gez p1, :cond_67

    if-le v4, v2, :cond_67

    add-int/lit8 v3, v4, -0x1

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 618
    :cond_67
    iget-object v3, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->minutes:[I

    const/16 v5, 0x3c

    mul-int/2addr v1, p1

    add-int/2addr v1, v4

    invoke-static {v5, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    aput v1, v3, v0

    .line 644
    :cond_77
    :goto_77
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusScreen$Stp;->s:Lcom/isaigu/gymapp/bodytech/BtAusScreen;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusScreen;->render()V

    goto :goto_46

    :cond_7d
    move v1, v3

    .line 616
    goto :goto_5d

    .line 619
    :cond_7f
    iget v7, p0, Lcom/isaigu/gymapp/bodytech/BtAusScreen$Stp;->what:I

    if-ne v7, v4, :cond_c3

    .line 620
    iget-object v7, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->offS:[I

    aget v7, v7, v0

    if-nez v7, :cond_a5

    .line 621
    if-lez p1, :cond_77

    .line 622
    iget-object v2, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->onS:[I

    iget v3, v6, Lcom/isaigu/gymapp/bodytech/BtAus$Ph;->onS:I

    if-lez v3, :cond_93

    iget v1, v6, Lcom/isaigu/gymapp/bodytech/BtAus$Ph;->onS:I

    :cond_93
    aput v1, v2, v0

    .line 623
    iget-object v2, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->offS:[I

    iget v1, v6, Lcom/isaigu/gymapp/bodytech/BtAus$Ph;->offS:I

    if-lez v1, :cond_a0

    iget v1, v6, Lcom/isaigu/gymapp/bodytech/BtAus$Ph;->offS:I

    :goto_9d
    aput v1, v2, v0

    goto :goto_77

    :cond_a0
    iget-object v1, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->onS:[I

    aget v1, v1, v0

    goto :goto_9d

    .line 626
    :cond_a5
    iget-object v6, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->onS:[I

    aget v6, v6, v0

    if-ge v6, v1, :cond_c1

    move v1, v2

    .line 627
    :goto_ac
    iget-object v2, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->onS:[I

    const/16 v3, 0x3c

    iget-object v5, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->onS:[I

    aget v5, v5, v0

    mul-int/2addr v1, p1

    add-int/2addr v1, v5

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    aput v1, v2, v0

    goto :goto_77

    :cond_c1
    move v1, v3

    .line 626
    goto :goto_ac

    .line 629
    :cond_c3
    iget v4, p0, Lcom/isaigu/gymapp/bodytech/BtAusScreen$Stp;->what:I

    const/4 v7, 0x3

    if-ne v4, v7, :cond_109

    .line 630
    iget-object v4, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->offS:[I

    aget v4, v4, v0

    if-nez v4, :cond_eb

    .line 631
    if-lez p1, :cond_77

    .line 632
    iget-object v3, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->onS:[I

    iget-object v2, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->onS:[I

    aget v2, v2, v0

    if-lez v2, :cond_e9

    iget-object v2, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->onS:[I

    aget v2, v2, v0

    :goto_dc
    aput v2, v3, v0

    .line 633
    iget-object v2, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->offS:[I

    iget v3, v6, Lcom/isaigu/gymapp/bodytech/BtAus$Ph;->offS:I

    if-lez v3, :cond_e6

    iget v1, v6, Lcom/isaigu/gymapp/bodytech/BtAus$Ph;->offS:I

    :cond_e6
    aput v1, v2, v0

    goto :goto_77

    :cond_e9
    move v2, v1

    .line 632
    goto :goto_dc

    .line 636
    :cond_eb
    iget-object v4, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->offS:[I

    aget v4, v4, v0

    if-ge v4, v1, :cond_107

    .line 637
    :goto_f1
    iget-object v1, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->offS:[I

    const/16 v3, 0x78

    iget-object v4, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->offS:[I

    aget v4, v4, v0

    mul-int/2addr v2, p1

    add-int/2addr v2, v4

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    aput v2, v1, v0

    goto/16 :goto_77

    :cond_107
    move v2, v3

    .line 636
    goto :goto_f1

    .line 639
    :cond_109
    iget v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusScreen$Stp;->what:I

    const/4 v4, 0x4

    if-ne v1, v4, :cond_130

    .line 640
    iget-object v1, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->burstHz:[I

    aget v1, v1, v0

    if-lez v1, :cond_77

    iget-object v1, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->burstMs:[I

    const/16 v3, 0x3e8

    iget-object v4, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->burstHz:[I

    aget v4, v4, v0

    div-int/2addr v3, v4

    add-int/lit8 v3, v3, -0x1

    iget-object v4, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->burstMs:[I

    aget v4, v4, v0

    add-int/2addr v4, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    aput v2, v1, v0

    goto/16 :goto_77

    .line 642
    :cond_130
    iget-object v1, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->rampS:[I

    iget-object v2, v5, Lcom/isaigu/gymapp/bodytech/BtAusRun;->rampS:[I

    aget v2, v2, v0

    add-int/2addr v2, p1

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    aput v2, v1, v0

    goto/16 :goto_77
.end method
