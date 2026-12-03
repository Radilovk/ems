.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;
.super Ljava/lang/Object;
.source "BluetensGroove.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Score"
.end annotation


# instance fields
.field public grid:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;

.field public hits:I

.field public kind:[B

.field public level:[B

.field public offset:I

.field public onGridMs:F

.field public final patKind:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<[B>;"
        }
    .end annotation
.end field

.field public final patLevel:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<[B>;"
        }
    .end annotation
.end field

.field public phraseOf:[I


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 151
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->patKind:Ljava/util/List;

    .line 152
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->patLevel:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public phraseAt(D)I
    .registers 8

    .prologue
    .line 168
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->grid:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;

    invoke-virtual {v0, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->stepOf(D)J

    move-result-wide v0

    .line 169
    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->offset:I

    int-to-long v2, v2

    sub-long/2addr v0, v2

    long-to-double v0, v0

    const-wide/high16 v2, 0x4050000000000000L    # 64.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    return v0
.end method

.method public phraseStep(I)J
    .registers 8

    .prologue
    .line 163
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->offset:I

    int-to-long v0, v0

    int-to-long v2, p1

    const-wide/16 v4, 0x40

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public phrases()I
    .registers 2

    .prologue
    .line 158
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->phraseOf:[I

    array-length v0, v0

    return v0
.end method
