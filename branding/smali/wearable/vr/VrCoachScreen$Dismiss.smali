.class final Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Dismiss;
.super Ljava/lang/Object;
.source "VrCoachScreen.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Dismiss"
.end annotation


# instance fields
.field private final s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V
    .registers 2

    .prologue
    .line 455
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 456
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Dismiss;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 457
    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 461
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$500()Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Dismiss;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    if-ne v0, v1, :cond_12

    .line 462
    # setter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;
    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$502(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 463
    # setter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;
    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$702(Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;)Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;

    .line 464
    # setter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->twin:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;
    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$402(Lcom/isaigu/gymapp/wearable/vr/VrTwinView;)Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    .line 466
    :cond_12
    return-void
.end method
