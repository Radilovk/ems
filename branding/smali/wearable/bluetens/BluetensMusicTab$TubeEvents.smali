.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeEvents;
.super Ljava/lang/Object;
.source "BluetensMusicTab.java"

# interfaces
.implements Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TubeEvents"
.end annotation


# instance fields
.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V
    .registers 2

    .prologue
    .line 2776
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2777
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeEvents;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2778
    return-void
.end method


# virtual methods
.method public onLearned(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;Ljava/lang/String;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 2787
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeEvents;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    invoke-virtual {v0, p2, p3, p4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learned(Ljava/lang/String;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V

    .line 2788
    return-void
.end method

.method public onTube(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V
    .registers 3

    .prologue
    .line 2782
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeEvents;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->onTube(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V

    .line 2783
    return-void
.end method
