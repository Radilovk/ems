.class public final Lcom/isaigu/gymapp/wearable/DayCore$Out;
.super Ljava/lang/Object;
.source "DayCore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/DayCore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Out"
.end annotation


# instance fields
.field public final lines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/DayCore$Line;",
            ">;"
        }
    .end annotation
.end field

.field public overall:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public get(I)Lcom/isaigu/gymapp/wearable/DayCore$Line;
    .registers 5

    .prologue
    .line 65
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/DayCore$Line;

    .line 66
    iget v2, v0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->kind:I

    if-ne v2, p1, :cond_6

    .line 70
    :goto_16
    return-object v0

    :cond_17
    const/4 v0, 0x0

    goto :goto_16
.end method

.method lowest()I
    .registers 4

    .prologue
    .line 74
    const/4 v0, 0x5

    .line 75
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayCore$Out;->lines:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v1, v0

    :goto_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/DayCore$Line;

    .line 76
    iget v0, v0, Lcom/isaigu/gymapp/wearable/DayCore$Line;->level:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    move v1, v0

    .line 77
    goto :goto_8

    .line 78
    :cond_1c
    return v1
.end method
