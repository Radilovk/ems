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
    .line 1865
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1866
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 1867
    return-void
.end method


# virtual methods
.method public fill(Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;J)V
    .registers 20

    .prologue
    .line 1871
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v5, v2, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 1872
    if-nez v5, :cond_65

    .line 1873
    const/4 v2, 0x0

    :goto_9
    const/4 v3, 0x3

    if-ge v2, v3, :cond_33

    .line 1874
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    const/4 v4, 0x1

    aput-boolean v4, v3, v2

    .line 1875
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    const v4, 0x3eb33333    # 0.35f

    const/high16 v5, 0x3e800000    # 0.25f

    move-wide/from16 v0, p2

    long-to-double v6, v0

    const-wide v8, 0x408c200000000000L    # 900.0

    div-double/2addr v6, v8

    int-to-double v8, v2

    add-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    aput v4, v3, v2

    .line 1873
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 1877
    :cond_33
    const v2, -0xff5111

    move-object/from16 v0, p1

    iput v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->color:I

    .line 1878
    const/4 v2, 0x1

    move-object/from16 v0, p1

    iput-boolean v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->flow:Z

    .line 1879
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    if-eqz v2, :cond_64

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->lit:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_64

    .line 1880
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    const/4 v3, -0x1

    iput v3, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->lit:I

    .line 1881
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->invalidate()V

    .line 1901
    :cond_64
    :goto_64
    return-void

    .line 1885
    :cond_65
    const-wide/16 v2, 0x1770

    div-long v2, p2, v2

    iget-object v4, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v4, v4

    int-to-long v6, v4

    rem-long/2addr v2, v6

    long-to-int v6, v2

    .line 1886
    iget-object v2, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v2, v2, v6

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v7

    .line 1887
    const-wide/16 v2, 0x1770

    rem-long v2, p2, v2

    long-to-double v2, v2

    const-wide v8, 0x408f400000000000L    # 1000.0

    div-double v8, v2, v8

    .line 1888
    const/4 v2, 0x0

    move v4, v2

    :goto_85
    const/4 v2, 0x3

    if-ge v4, v2, :cond_e8

    .line 1889
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_dd

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v2, v2, v4

    .line 1890
    :goto_9b
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    aput-boolean v2, v3, v4

    .line 1891
    move-object/from16 v0, p1

    iget-object v10, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v11, 0x2

    if-ne v3, v11, :cond_e2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v3, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_e2

    const/4 v3, 0x1

    :goto_b9
    aput-boolean v3, v10, v4

    .line 1892
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    if-eqz v2, :cond_e6

    const v10, 0x3e19999a    # 0.15f

    const v11, 0x3f59999a    # 0.85f

    iget v12, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    iget v2, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->mode:I

    const/4 v13, 0x2

    if-ne v2, v13, :cond_e4

    const/4 v2, 0x5

    :goto_cf
    int-to-double v14, v2

    add-double/2addr v14, v8

    invoke-static {v12, v4, v14, v15}, Lcom/isaigu/gymapp/bodytech/DwModel;->factor(IID)F

    move-result v2

    mul-float/2addr v2, v11

    add-float/2addr v2, v10

    :goto_d7
    aput v2, v3, v4

    .line 1888
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_85

    .line 1889
    :cond_dd
    iget-object v2, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->zones:[Z

    aget-boolean v2, v2, v4

    goto :goto_9b

    .line 1891
    :cond_e2
    const/4 v3, 0x0

    goto :goto_b9

    .line 1892
    :cond_e4
    const/4 v2, 0x0

    goto :goto_cf

    :cond_e6
    const/4 v2, 0x0

    goto :goto_d7

    .line 1894
    :cond_e8
    iget v2, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    move-object/from16 v0, p1

    iput v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->color:I

    .line 1895
    const/4 v2, 0x1

    move-object/from16 v0, p1

    iput-boolean v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->flow:Z

    .line 1896
    iget v2, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->mode:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_131

    const v2, 0x3fcccccd    # 1.6f

    const/high16 v3, 0x3e800000    # 0.25f

    iget v4, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->burstHz:I

    int-to-float v4, v4

    const/high16 v5, 0x41200000    # 10.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    :goto_108
    move-object/from16 v0, p1

    iput v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->speed:F

    .line 1897
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    if-eqz v2, :cond_64

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->lit:I

    if-eq v2, v6, :cond_64

    .line 1898
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iput v6, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->lit:I

    .line 1899
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->invalidate()V

    goto/16 :goto_64

    .line 1896
    :cond_131
    const/high16 v2, 0x3f000000    # 0.5f

    goto :goto_108
.end method
