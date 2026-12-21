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
    .line 2133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2134
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 2135
    return-void
.end method


# virtual methods
.method public fill(Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;J)V
    .registers 16

    .prologue
    .line 2139
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v7, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 2140
    if-nez v7, :cond_51

    .line 2141
    const/4 v0, 0x0

    :goto_7
    const/4 v1, 0x5

    if-ge v0, v1, :cond_2b

    .line 2142
    iget-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    const/4 v2, 0x1

    aput-boolean v2, v1, v0

    .line 2143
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

    .line 2141
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 2145
    :cond_2b
    const v0, -0xff5111

    iput v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->color:I

    .line 2146
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->flow:Z

    .line 2147
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    if-eqz v0, :cond_50

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->lit:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_50

    .line 2148
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    const/4 v1, -0x1

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->lit:I

    .line 2149
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->invalidate()V

    .line 2176
    :cond_50
    :goto_50
    return-void

    .line 2154
    :cond_51
    const-wide/16 v0, 0x2ee0

    div-long v0, p2, v0

    iget-object v2, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v2, v2

    int-to-long v2, v2

    rem-long/2addr v0, v2

    long-to-int v8, v0

    .line 2155
    iget-object v0, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v0, v0, v8

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v9

    .line 2156
    const/4 v0, 0x5

    new-array v3, v0, [Z

    .line 2157
    const/4 v0, 0x0

    move v1, v0

    :goto_68
    const/4 v0, 0x5

    if-ge v1, v0, :cond_85

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_80

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, v1

    :goto_7a
    aput-boolean v0, v3, v1

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_68

    :cond_80
    iget-object v0, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->zones:[Z

    aget-boolean v0, v0, v1

    goto :goto_7a

    .line 2160
    :cond_85
    iget v0, v9, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    const/4 v1, 0x1

    invoke-static {v3}, Lcom/isaigu/gymapp/bodytech/DwModel;->turns([Z)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwStore;->smooth()Z

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwModel;->cycle(IIZ)D

    move-result-wide v0

    .line 2161
    const-wide/16 v4, 0x2ee0

    rem-long v4, p2, v4

    long-to-double v4, v4

    const-wide v10, 0x40c7700000000000L    # 12000.0

    div-double/2addr v4, v10

    const-wide/high16 v10, 0x4028000000000000L    # 12.0

    invoke-static {v10, v11, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    mul-double/2addr v4, v0

    .line 2162
    const/4 v2, 0x0

    :goto_af
    const/4 v0, 0x5

    if-ge v2, v0, :cond_10b

    .line 2163
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_102

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, v2

    .line 2164
    :goto_c1
    iget-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    aput-boolean v0, v1, v2

    .line 2165
    iget-object v6, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v10, 0x2

    if-ne v1, v10, :cond_107

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v1, v1, v2

    if-eqz v1, :cond_107

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v1, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_107

    const/4 v1, 0x1

    :goto_e1
    aput-boolean v1, v6, v2

    .line 2166
    iget-object v10, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    if-eqz v0, :cond_109

    const v0, 0x3e19999a    # 0.15f

    const v11, 0x3f59999a    # 0.85f

    iget v1, v9, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v6, v6, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v6}, Lcom/isaigu/gymapp/bodytech/DwStore;->smooth()Z

    move-result v6

    invoke-static/range {v1 .. v6}, Lcom/isaigu/gymapp/bodytech/DwModel;->zoneFactor(II[ZDZ)F

    move-result v1

    mul-float/2addr v1, v11

    add-float/2addr v0, v1

    :goto_fd
    aput v0, v10, v2

    .line 2162
    add-int/lit8 v2, v2, 0x1

    goto :goto_af

    .line 2163
    :cond_102
    iget-object v0, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->zones:[Z

    aget-boolean v0, v0, v2

    goto :goto_c1

    .line 2165
    :cond_107
    const/4 v1, 0x0

    goto :goto_e1

    .line 2166
    :cond_109
    const/4 v0, 0x0

    goto :goto_fd

    .line 2168
    :cond_10b
    iget v0, v9, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    iput v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->color:I

    .line 2169
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->flow:Z

    .line 2170
    invoke-static {v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->motion(Lcom/isaigu/gymapp/bodytech/DwModel$Kind;)I

    move-result v0

    iput v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->mode:I

    .line 2171
    iget v0, v9, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->mode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_14c

    const v0, 0x3fcccccd    # 1.6f

    const/high16 v1, 0x3e800000    # 0.25f

    iget v2, v9, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->burstHz:I

    int-to-float v2, v2

    const/high16 v3, 0x41200000    # 10.0f

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    :goto_12d
    iput v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->speed:F

    .line 2172
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    if-eqz v0, :cond_50

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->lit:I

    if-eq v0, v8, :cond_50

    .line 2173
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iput v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->lit:I

    .line 2174
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->invalidate()V

    goto/16 :goto_50

    .line 2171
    :cond_14c
    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_12d
.end method
