.class public final Lcom/isaigu/gymapp/wearable/DayCore$In;
.super Ljava/lang/Object;
.source "DayCore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/DayCore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "In"
.end annotation


# instance fields
.field public at:J

.field public emsEnd:J

.field public hrv:I

.field public hrv14:I

.field public now:J

.field public rhr:I

.field public rhr14:I

.field public sleep:D

.field public steps:I

.field public steps7:I

.field public today:Z

.field public final workouts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<[J>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->sleep:D

    .line 35
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->steps:I

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$In;->workouts:Ljava/util/List;

    return-void
.end method
