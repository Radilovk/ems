.class final Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Say;
.super Ljava/lang/Object;
.source "VrCoachScreen.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Say"
.end annotation


# instance fields
.field private final i:I


# direct methods
.method constructor <init>(I)V
    .registers 2

    .prologue
    .line 553
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 554
    iput p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Say;->i:I

    .line 555
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 559
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 560
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->SAY:[[Ljava/lang/String;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Say;->i:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    aget-object v0, v0, v1

    sget-object v1, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->SAY:[[Ljava/lang/String;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Say;->i:I

    aget-object v1, v1, v2

    const/4 v2, 0x1

    aget-object v1, v1, v2

    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$300(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 561
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoach;->say(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 562
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u2713 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u0418\u0437\u043f\u0440\u0430\u0442\u0435\u043d\u043e"

    const-string v2, "Sent"

    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$300(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->flashSent(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$500(Ljava/lang/String;)V

    .line 566
    :goto_3d
    return-void

    .line 564
    :cond_3e
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->activity:Landroid/app/Activity;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$200()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->notLinked(Landroid/content/Context;)V

    goto :goto_3d
.end method
