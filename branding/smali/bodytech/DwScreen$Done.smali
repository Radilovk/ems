.class final Lcom/isaigu/gymapp/bodytech/DwScreen$Done;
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
    name = "Done"
.end annotation


# instance fields
.field final s:Lcom/isaigu/gymapp/bodytech/DwScreen;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V
    .registers 2

    .prologue
    .line 2208
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2209
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Done;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 2210
    return-void
.end method


# virtual methods
.method public fill(Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;J)V
    .registers 12

    .prologue
    .line 2214
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/4 v0, 0x5

    if-ge v1, v0, :cond_39

    .line 2215
    iget-object v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Done;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v2, v2, v1

    aput-boolean v2, v0, v1

    .line 2216
    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Done;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_37

    const v0, 0x3ee66666    # 0.45f

    const v3, 0x3e19999a    # 0.15f

    long-to-double v4, p2

    const-wide v6, 0x4092c00000000000L    # 1200.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v0, v3

    :goto_31
    aput v0, v2, v1

    .line 2214
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    .line 2216
    :cond_37
    const/4 v0, 0x0

    goto :goto_31

    .line 2218
    :cond_39
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Done;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_53

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Done;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    :goto_45
    iput v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->color:I

    .line 2219
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->flow:Z

    .line 2220
    const/4 v0, 0x3

    iput v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->mode:I

    .line 2221
    const v0, 0x3e99999a    # 0.3f

    iput v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->speed:F

    .line 2222
    return-void

    .line 2218
    :cond_53
    const v0, -0xff5111

    goto :goto_45
.end method
