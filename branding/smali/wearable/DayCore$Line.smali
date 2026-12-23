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
.field public final kind:I

.field public final level:I

.field public final usual:D

.field public final value:D


# direct methods
.method constructor <init>(IIDD)V
    .registers 8

    .prologue
    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput p1, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->kind:I

    .line 53
    iput p2, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->level:I

    .line 54
    iput-wide p3, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->value:D

    .line 55
    iput-wide p5, p0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->usual:D

    .line 56
    return-void
.end method
