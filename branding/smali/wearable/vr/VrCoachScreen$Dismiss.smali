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
    .line 595
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 596
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Dismiss;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 597
    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 601
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$700()Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Dismiss;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    if-ne v0, v1, :cond_15

    .line 602
    # setter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->shell:Lcom/isaigu/gymapp/widget/XemsUi$Shell;
    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$702(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 603
    # setter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->refresh:Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;
    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$902(Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;)Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$Refresh;

    .line 604
    # setter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->twin:Lcom/isaigu/gymapp/wearable/vr/VrTwinView;
    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$602(Lcom/isaigu/gymapp/wearable/vr/VrTwinView;)Lcom/isaigu/gymapp/wearable/vr/VrTwinView;

    .line 605
    # setter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxSec:Landroid/widget/LinearLayout;
    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$1102(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    .line 607
    :cond_15
    return-void
.end method
