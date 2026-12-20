.class final Lcom/isaigu/gymapp/bodytech/DwScreen$Live;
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
    name = "Live"
.end annotation


# instance fields
.field final s:Lcom/isaigu/gymapp/bodytech/DwScreen;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V
    .registers 2

    .prologue
    .line 2043
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2044
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Live;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 2045
    return-void
.end method


# virtual methods
.method public fill(Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;J)V
    .registers 11

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 2049
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Live;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v4, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    .line 2050
    invoke-virtual {v4}, Lcom/isaigu/gymapp/bodytech/DwRun;->kind()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v5

    move v3, v2

    .line 2051
    :goto_b
    const/4 v0, 0x3

    if-ge v3, v0, :cond_32

    .line 2052
    iget-object v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    iget-object v6, v4, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v6, v6, v3

    aput-boolean v6, v0, v3

    .line 2053
    iget-object v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    iget-object v6, v4, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v6, v6, v3

    aput v6, v0, v3

    .line 2054
    iget-object v6, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->level:[I

    iget-object v0, v4, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, v3

    if-eqz v0, :cond_30

    iget-object v0, v4, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v0, v0, v3

    :goto_2a
    aput v0, v6, v3

    .line 2051
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_b

    .line 2054
    :cond_30
    const/4 v0, -0x1

    goto :goto_2a

    .line 2056
    :cond_32
    iget v0, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    iput v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->color:I

    .line 2057
    invoke-static {v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->motion(Lcom/isaigu/gymapp/bodytech/DwModel$Kind;)I

    move-result v0

    iput v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->mode:I

    .line 2058
    iget v0, v4, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-ne v0, v1, :cond_5b

    move v0, v1

    :goto_41
    iput-boolean v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->flow:Z

    .line 2059
    iget v0, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->mode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_5d

    const v0, 0x3fcccccd    # 1.6f

    const/high16 v1, 0x3e800000    # 0.25f

    iget v2, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->burstHz:I

    int-to-float v2, v2

    const/high16 v3, 0x41200000    # 10.0f

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    :goto_58
    iput v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->speed:F

    .line 2060
    return-void

    :cond_5b
    move v0, v2

    .line 2058
    goto :goto_41

    .line 2059
    :cond_5d
    const v0, 0x3f19999a    # 0.6f

    goto :goto_58
.end method
