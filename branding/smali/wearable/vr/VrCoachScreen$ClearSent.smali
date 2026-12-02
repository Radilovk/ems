.class final Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen$ClearSent;
.super Ljava/lang/Object;
.source "VrCoachScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ClearSent"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 417
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 420
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->sent:Landroid/widget/TextView;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$000()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_f

    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->sent:Landroid/widget/TextView;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$000()Landroid/widget/TextView;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 421
    :cond_f
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxCue:Landroid/widget/TextView;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$100()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1e

    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->boxCue:Landroid/widget/TextView;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrCoachScreen;->access$100()Landroid/widget/TextView;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 422
    :cond_1e
    return-void
.end method
