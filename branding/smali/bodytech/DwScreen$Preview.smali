.class final Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;
.super Ljava/lang/Object;
.source "DwScreen.java"

# interfaces
.implements Lcom/isaigu/gymapp/bodytech/DwArt$Source;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Preview"
.end annotation


# instance fields
.field final s:Lcom/isaigu/gymapp/bodytech/DwScreen;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V
    .registers 2

    .prologue
    .line 1876
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1877
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 1878
    return-void
.end method


# virtual methods
.method public fill(Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;J)V
    .registers 16

    .prologue
    .line 1882
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 1883
    if-nez v3, :cond_51

    .line 1884
    const/4 v0, 0x0

    :goto_7
    const/4 v1, 0x3

    if-ge v0, v1, :cond_2b

    .line 1885
    iget-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    const/4 v2, 0x1

    aput-boolean v2, v1, v0

    .line 1886
    iget-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    const v2, 0x3eb33333    # 0.35f

    const/high16 v3, 0x3e800000    # 0.25f

    long-to-double v4, p2

    const-wide v6, 0x408c200000000000L    # 900.0

    div-double/2addr v4, v6

    int-to-double v6, v0

    add-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    aput v2, v1, v0

    .line 1884
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 1888
    :cond_2b
    const v0, -0xff5111

    iput v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->color:I

    .line 1889
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->flow:Z

    .line 1890
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    if-eqz v0, :cond_50

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->lit:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_50

    .line 1891
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    const/4 v1, -0x1

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->lit:I

    .line 1892
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->invalidate()V

    .line 1915
    :cond_50
    :goto_50
    return-void

    .line 1897
    :cond_51
    const-wide/16 v0, 0x2ee0

    div-long v0, p2, v0

    iget-object v2, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v2, v2

    int-to-long v4, v2

    rem-long/2addr v0, v4

    long-to-int v4, v0

    .line 1898
    iget-object v0, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v0, v0, v4

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v5

    .line 1899
    const-wide/16 v0, 0x2ee0

    rem-long v0, p2, v0

    long-to-double v0, v0

    const-wide v6, 0x408f400000000000L    # 1000.0

    div-double v6, v0, v6

    .line 1900
    const/4 v0, 0x3

    new-array v8, v0, [Z

    .line 1901
    const/4 v0, 0x0

    move v1, v0

    :goto_74
    const/4 v0, 0x3

    if-ge v1, v0, :cond_91

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_8c

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, v1

    :goto_86
    aput-boolean v0, v8, v1

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_74

    :cond_8c
    iget-object v0, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->zones:[Z

    aget-boolean v0, v0, v1

    goto :goto_86

    .line 1902
    :cond_91
    const/4 v0, 0x0

    move v2, v0

    :goto_93
    const/4 v0, 0x3

    if-ge v2, v0, :cond_de

    .line 1903
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_d5

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, v2

    .line 1904
    :goto_a5
    iget-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    aput-boolean v0, v1, v2

    .line 1905
    iget-object v9, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v10, 0x2

    if-ne v1, v10, :cond_da

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v1, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_da

    const/4 v1, 0x1

    :goto_bb
    aput-boolean v1, v9, v2

    .line 1906
    iget-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    if-eqz v0, :cond_dc

    const v0, 0x3e19999a    # 0.15f

    const v9, 0x3f59999a    # 0.85f

    iget v10, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    invoke-static {v10, v2, v8, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwModel;->zoneFactor(II[ZD)F

    move-result v10

    mul-float/2addr v9, v10

    add-float/2addr v0, v9

    :goto_cf
    aput v0, v1, v2

    .line 1902
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_93

    .line 1903
    :cond_d5
    iget-object v0, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->zones:[Z

    aget-boolean v0, v0, v2

    goto :goto_a5

    .line 1905
    :cond_da
    const/4 v1, 0x0

    goto :goto_bb

    .line 1906
    :cond_dc
    const/4 v0, 0x0

    goto :goto_cf

    .line 1908
    :cond_de
    iget v0, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    iput v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->color:I

    .line 1909
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->flow:Z

    .line 1910
    iget v0, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->mode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_119

    const v0, 0x3fcccccd    # 1.6f

    const/high16 v1, 0x3e800000    # 0.25f

    iget v2, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->burstHz:I

    int-to-float v2, v2

    const/high16 v3, 0x41200000    # 10.0f

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    :goto_fa
    iput v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->speed:F

    .line 1911
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    if-eqz v0, :cond_50

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->lit:I

    if-eq v0, v4, :cond_50

    .line 1912
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iput v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->lit:I

    .line 1913
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->invalidate()V

    goto/16 :goto_50

    .line 1910
    :cond_119
    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_fa
.end method
