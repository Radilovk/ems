.class final Lcom/isaigu/gymapp/wearable/vr/VrPanel$SoundStep;
.super Ljava/lang/Object;
.source "VrPanel.java"

# interfaces
.implements Lcom/isaigu/gymapp/widget/XemsUi$OnStep;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SoundStep"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 537
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStep(I)V
    .registers 6

    .prologue
    .line 540
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrPanel;->activity:Landroid/app/Activity;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->access$800()Landroid/app/Activity;

    move-result-object v0

    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->nudgeMs()I

    move-result v1

    mul-int/lit8 v2, p1, 0xa

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->setNudgeMs(Landroid/content/Context;I)V

    .line 541
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrPanel;->nudgeStepper:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->access$1200()Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v0

    if-eqz v0, :cond_27

    .line 542
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrPanel;->nudgeStepper:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->access$1200()Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v0

    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrPanel;->nudgeText()Ljava/lang/String;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->access$1300()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u2212 \u043f\u043e-\u0440\u0430\u043d\u043e \u00b7 + \u043f\u043e-\u043a\u044a\u0441\u043d\u043e"

    const-string v3, "\u2212 earlier \u00b7 + later"

    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrPanel;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->access$1000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 544
    :cond_27
    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrPanel;->updateReset()V
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->access$1100()V

    .line 545
    return-void
.end method
