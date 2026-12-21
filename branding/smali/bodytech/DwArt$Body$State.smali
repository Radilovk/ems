.class final Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;
.super Ljava/lang/Object;
.source "DwArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwArt$Body;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "State"
.end annotation


# static fields
.field static final CONTRACT:I = 0x1

.field static final FLOW:I = 0x0

.field static final RIPPLE:I = 0x2

.field static final SETTLE:I = 0x3


# instance fields
.field color:I

.field flow:Z

.field final level:[I

.field final live:[F

.field final locked:[Z

.field mode:I

.field final on:[Z

.field speed:F


# direct methods
.method constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x4

    .line 414
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 415
    new-array v0, v1, [Z

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->on:[Z

    .line 416
    new-array v0, v1, [Z

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->locked:[Z

    .line 417
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->live:[F

    .line 418
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->level:[I

    .line 419
    const v0, -0xff5111

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->color:I

    .line 423
    const v0, 0x3f19999a    # 0.6f

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->speed:F

    .line 426
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$State;->mode:I

    return-void
.end method
