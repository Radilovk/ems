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
    .line 2370
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2371
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Live;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 2372
    return-void
.end method


# virtual methods
.method public fill(Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;J)V
    .registers 15

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    const/high16 v10, 0x3e800000    # 0.25f

    const/4 v1, 0x0

    .line 2376
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Live;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v5, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    .line 2377
    invoke-virtual {v5}, Lcom/isaigu/gymapp/bodytech/DwRun;->kind()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v6

    move v4, v3

    .line 2378
    :goto_e
    const/4 v0, 0x5

    if-ge v4, v0, :cond_4b

    .line 2379
    iget-object v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    iget-object v7, v5, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v7, v7, v4

    aput-boolean v7, v0, v4

    .line 2381
    iget-object v7, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    iget-object v0, v5, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v8, v0, v4

    iget-object v0, v5, Lcom/isaigu/gymapp/bodytech/DwRun;->twitch:[F

    aget v0, v0, v4

    cmpl-float v0, v0, v1

    if-lez v0, :cond_47

    const/high16 v0, 0x3f000000    # 0.5f

    iget-object v9, v5, Lcom/isaigu/gymapp/bodytech/DwRun;->twitch:[F

    aget v9, v9, v4

    mul-float/2addr v0, v9

    add-float/2addr v0, v10

    :goto_2f
    invoke-static {v8, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    aput v0, v7, v4

    .line 2382
    iget-object v7, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->level:[I

    iget-object v0, v5, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, v4

    if-eqz v0, :cond_49

    iget-object v0, v5, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v0, v0, v4

    :goto_41
    aput v0, v7, v4

    .line 2378
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_e

    :cond_47
    move v0, v1

    .line 2381
    goto :goto_2f

    .line 2382
    :cond_49
    const/4 v0, -0x1

    goto :goto_41

    .line 2384
    :cond_4b
    iget v0, v6, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    iput v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->color:I

    .line 2385
    invoke-static {v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->motion(Lcom/isaigu/gymapp/bodytech/DwModel$Kind;)I

    move-result v0

    iput v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->mode:I

    .line 2386
    iget v0, v5, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-ne v0, v2, :cond_72

    move v0, v2

    :goto_5a
    iput-boolean v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->flow:Z

    .line 2387
    iget v0, v6, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->mode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_74

    const v0, 0x3fcccccd    # 1.6f

    iget v1, v6, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->burstHz:I

    int-to-float v1, v1

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v1, v2

    add-float/2addr v1, v10

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    :goto_6f
    iput v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->speed:F

    .line 2388
    return-void

    :cond_72
    move v0, v3

    .line 2386
    goto :goto_5a

    .line 2387
    :cond_74
    const v0, 0x3f19999a    # 0.6f

    goto :goto_6f
.end method
