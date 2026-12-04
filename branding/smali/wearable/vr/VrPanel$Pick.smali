.class final Lcom/isaigu/gymapp/wearable/vr/VrPanel$Pick;
.super Ljava/lang/Object;
.source "VrPanel.java"

# interfaces
.implements Lcom/isaigu/gymapp/widget/XemsUi$OnIndex;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pick"
.end annotation


# static fields
.field static final SENS:I = 0x0

.field static final SMOOTH:I = 0x1

.field static final SOUND:I = 0x2


# instance fields
.field private final what:I


# direct methods
.method constructor <init>(I)V
    .registers 2

    .prologue
    .line 500
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 501
    iput p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Pick;->what:I

    .line 502
    return-void
.end method


# virtual methods
.method public onIndex(I)V
    .registers 5

    .prologue
    .line 506
    # getter for: Lcom/isaigu/gymapp/wearable/vr/VrPanel;->activity:Landroid/app/Activity;
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->access$800()Landroid/app/Activity;

    move-result-object v0

    .line 507
    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Pick;->what:I

    if-nez v1, :cond_f

    .line 508
    invoke-static {v0, p1}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->setSensitivity(Landroid/content/Context;I)V

    .line 514
    :goto_b
    # invokes: Lcom/isaigu/gymapp/wearable/vr/VrPanel;->fillFeel()V
    invoke-static {}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->access$900()V

    .line 515
    return-void

    .line 509
    :cond_f
    iget v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Pick;->what:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_18

    .line 510
    invoke-static {v0, p1}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->setSound(Landroid/content/Context;I)V

    goto :goto_b

    .line 512
    :cond_18
    invoke-static {v0, p1}, Lcom/isaigu/gymapp/wearable/vr/VrSettings;->setSmoothIndex(Landroid/content/Context;I)V

    goto :goto_b
.end method
