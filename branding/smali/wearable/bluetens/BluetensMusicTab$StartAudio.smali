.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;
.super Ljava/lang/Object;
.source "BluetensMusicTab.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "StartAudio"
.end annotation


# instance fields
.field final delay:I

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final tok:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V
    .registers 4

    .prologue
    .line 2616
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2617
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2618
    iput p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;->tok:I

    .line 2619
    iput p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;->delay:I

    .line 2620
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2624
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;->tok:I

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    if-ne v0, v1, :cond_f

    .line 2625
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;->delay:I

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->startAudio(I)V

    .line 2627
    :cond_f
    return-void
.end method
