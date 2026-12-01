.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;
.super Ljava/lang/Object;
.source "BluetensMusic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Hit"
.end annotation


# instance fields
.field public hz:I

.field public kind:I

.field public level:F

.field public pulses:I

.field public pw:I

.field public startMs:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ms()I
    .registers 3

    .prologue
    .line 53
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    mul-int/lit16 v0, v0, 0x3e8

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    div-int/2addr v0, v1

    return v0
.end method
