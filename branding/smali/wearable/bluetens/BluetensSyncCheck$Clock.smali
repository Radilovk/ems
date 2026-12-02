.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;
.super Ljava/lang/Object;
.source "BluetensSyncCheck.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Clock"
.end annotation


# instance fields
.field public conflicts:I

.field public hi:J

.field public lo:J

.field public samples:I


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    .line 160
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 161
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->lo:J

    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->hi:J

    return-void
.end method


# virtual methods
.method public centreNs()J
    .registers 7

    .prologue
    .line 196
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->lo:J

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->hi:J

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->lo:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x2

    div-long/2addr v2, v4

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public reset()V
    .registers 3

    .prologue
    .line 165
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->lo:J

    .line 166
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->hi:J

    .line 167
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->samples:I

    .line 168
    return-void
.end method

.method public sample(JJI)V
    .registers 15

    .prologue
    const-wide/32 v4, 0x3b9aca00

    .line 172
    if-ltz p5, :cond_9

    cmp-long v0, p3, p1

    if-gez v0, :cond_a

    .line 188
    :cond_9
    :goto_9
    return-void

    .line 175
    :cond_a
    add-int/lit8 v0, p5, 0x1

    int-to-long v0, v0

    mul-long/2addr v0, v4

    sub-long v0, p1, v0

    .line 176
    int-to-long v2, p5

    mul-long/2addr v2, v4

    sub-long v2, p3, v2

    .line 177
    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->lo:J

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iget-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->hi:J

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    .line 178
    cmp-long v8, v4, v6

    if-lez v8, :cond_32

    .line 179
    iget v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->conflicts:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->conflicts:I

    .line 180
    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->lo:J

    .line 181
    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->hi:J

    .line 182
    const/4 v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->samples:I

    goto :goto_9

    .line 185
    :cond_32
    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->lo:J

    .line 186
    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->hi:J

    .line 187
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->samples:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->samples:I

    goto :goto_9
.end method

.method public widthMs()I
    .registers 7

    .prologue
    .line 192
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->samples:I

    if-nez v0, :cond_8

    const v0, 0x7fffffff

    :goto_7
    return v0

    :cond_8
    const-wide/32 v0, 0x7fffffff

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->hi:J

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->lo:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    goto :goto_7
.end method
