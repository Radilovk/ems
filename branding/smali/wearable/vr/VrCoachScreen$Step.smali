.class final Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Step;
.super Ljava/lang/Object;
.source "VrCoachScreen.java"

# interfaces
.implements Lcom/isaigu/gymapp/widget/XemsUi$OnStep;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Step"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 429
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStep(I)V
    .registers 3

    .prologue
    .line 432
    mul-int/lit8 v0, p1, 0x2

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->strength(I)V

    .line 433
    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refreshNow()V
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$600()V

    .line 434
    return-void
.end method
