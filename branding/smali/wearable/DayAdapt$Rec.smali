.class final Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;
.super Ljava/lang/Object;
.source "DayAdapt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/DayAdapt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Rec"
.end annotation


# instance fields
.field final at:J

.field final base:[I

.field final mode:I

.field final on:[Z

.field final program:Ljava/lang/String;

.field final user:J

.field where:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/isaigu/gymapp/bean/TrainProgram;",
            ">;"
        }
    .end annotation
.end field

.field final written:[I


# direct methods
.method constructor <init>(JLjava/lang/String;I[I)V
    .registers 9

    .prologue
    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const/4 v0, 0x4

    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->on:[Z

    .line 31
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->at:J

    .line 35
    iput-wide p1, p0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->user:J

    .line 36
    if-eqz p3, :cond_21

    :goto_12
    iput-object p3, p0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->program:Ljava/lang/String;

    .line 37
    iput p4, p0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->mode:I

    .line 38
    iput-object p5, p0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->base:[I

    .line 39
    invoke-virtual {p5}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->written:[I

    .line 40
    return-void

    .line 36
    :cond_21
    const-string p3, ""

    goto :goto_12
.end method


# virtual methods
.method of(JLcom/isaigu/gymapp/bean/TrainProgram;)Z
    .registers 7

    .prologue
    .line 43
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->user:J

    cmp-long v0, v0, p1

    if-nez v0, :cond_1b

    if-eqz p3, :cond_1b

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayAdapt$Rec;->program:Ljava/lang/String;

    iget-object v0, p3, Lcom/isaigu/gymapp/bean/TrainProgram;->name:Ljava/lang/String;

    if-eqz v0, :cond_18

    iget-object v0, p3, Lcom/isaigu/gymapp/bean/TrainProgram;->name:Ljava/lang/String;

    :goto_10
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    const/4 v0, 0x1

    :goto_17
    return v0

    :cond_18
    const-string v0, ""

    goto :goto_10

    :cond_1b
    const/4 v0, 0x0

    goto :goto_17
.end method
