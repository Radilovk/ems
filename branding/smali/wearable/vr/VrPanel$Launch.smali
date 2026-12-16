.class final Lcom/isaigu/gymapp/wearable/vr/VrPanel$Launch;
.super Ljava/lang/Object;
.source "VrPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Launch"
.end annotation


# instance fields
.field private final pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 639
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 640
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Launch;->pkg:Ljava/lang/String;

    .line 641
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 645
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 646
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Launch;->pkg:Ljava/lang/String;

    if-nez v0, :cond_11

    .line 647
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->INSTANCE:Lcom/isaigu/gymapp/wearable/vr/VrHeadset;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->home()V

    .line 651
    :goto_c
    const/4 v0, 0x0

    # setter for: Lcom/isaigu/gymapp/wearable/vr/VrPanel;->hsGames:Ljava/util/List;
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/vr/VrPanel;->access$1402(Ljava/util/List;)Ljava/util/List;

    .line 652
    return-void

    .line 649
    :cond_11
    sget-object v0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->INSTANCE:Lcom/isaigu/gymapp/wearable/vr/VrHeadset;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/vr/VrPanel$Launch;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/vr/VrHeadset;->launch(Ljava/lang/String;)V

    goto :goto_c
.end method
