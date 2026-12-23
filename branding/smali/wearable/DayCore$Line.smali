.class public final Lcom/isaigu/gymapp/wearable/DayCore$Line;
.super Ljava/lang/Object;
.source "DayCore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/DayCore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Line"
.end annotation


# instance fields
.field public final before:D

.field public final kind:I

.field public final level:I

.field public final usual:D

.field public final value:D


# direct methods
.method constructor <init>(IIDD)V
    .registers 18

    .prologue
    .line 59
    const-wide/high16 v8, -0x4010000000000000L    # -1.0

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-wide v4, p3

    move-wide/from16 v6, p5

    invoke-direct/range {v1 .. v9}, Lcom/isaigu/gymapp/wearable/DayCore$Line;-><init>(IIDDD)V

    .line 60
    return-void
.end method

.method constructor <init>(IIDDD)V
    .registers 10

    .prologue
    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput p1, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->kind:I

    .line 64
    iput p2, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->level:I

    .line 65
    iput-wide p3, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->value:D

    .line 66
    iput-wide p5, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->usual:D

    .line 67
    iput-wide p7, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->before:D

    .line 68
    return-void
.end method
