.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TickProbe;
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
    name = "TickProbe"
.end annotation


# instance fields
.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final p:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

.field final tok:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V
    .registers 4

    .prologue
    .line 2595
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2596
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TickProbe;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2597
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TickProbe;->p:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2598
    iput p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TickProbe;->tok:I

    .line 2599
    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 2603
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TickProbe;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TickProbe;->p:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TickProbe;->tok:I

    invoke-virtual {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tickProbe(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    .line 2604
    return-void
.end method
