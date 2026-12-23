.class public final Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;
.super Ljava/lang/Object;
.source "ScaleLefu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Record"
.end annotation


# instance fields
.field public bpm:I

.field public kg:D

.field public time:J

.field public final z100:[I

.field public final z20:[I


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x5

    .line 563
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 567
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->z20:[I

    .line 568
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->z100:[I

    return-void
.end method


# virtual methods
.method public complete()Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 571
    move v1, v0

    :goto_2
    const/4 v2, 0x5

    if-ge v1, v2, :cond_15

    .line 572
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->z20:[I

    aget v2, v2, v1

    if-lez v2, :cond_11

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->z100:[I

    aget v2, v2, v1

    if-gtz v2, :cond_12

    .line 576
    :cond_11
    :goto_11
    return v0

    .line 571
    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 576
    :cond_15
    const/4 v0, 0x1

    goto :goto_11
.end method
