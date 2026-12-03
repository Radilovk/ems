.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;
.super Ljava/lang/Object;
.source "BluetensGroove.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Grid"
.end annotation


# instance fields
.field public beatMs:D

.field public bpm:F

.field public origin:D

.field public residual:F

.field public steady:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    const-wide v0, 0x407f400000000000L    # 500.0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->beatMs:D

    .line 46
    const/high16 v0, 0x42f00000    # 120.0f

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->bpm:F

    return-void
.end method


# virtual methods
.method public at(J)D
    .registers 10

    .prologue
    .line 61
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->origin:D

    long-to-double v2, p1

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->stepMs()D

    move-result-wide v4

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    return-wide v0
.end method

.method public phraseMs()D
    .registers 5

    .prologue
    .line 56
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->stepMs()D

    move-result-wide v0

    const-wide/high16 v2, 0x4050000000000000L    # 64.0

    mul-double/2addr v0, v2

    return-wide v0
.end method

.method public stepMs()D
    .registers 5

    .prologue
    .line 52
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->beatMs:D

    const-wide/high16 v2, 0x4010000000000000L    # 4.0

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public stepOf(D)J
    .registers 8

    .prologue
    .line 66
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->origin:D

    sub-double v0, p1, v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->stepMs()D

    move-result-wide v2

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-long v0, v0

    return-wide v0
.end method
