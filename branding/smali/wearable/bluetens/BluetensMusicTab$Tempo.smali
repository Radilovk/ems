.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Tempo;
.super Ljava/lang/Object;
.source "BluetensMusicTab.java"

# interfaces
.implements Lcom/isaigu/gymapp/widget/XemsUi$OnIndex;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Tempo"
.end annotation


# instance fields
.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V
    .registers 2

    .prologue
    .line 2432
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2433
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Tempo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2434
    return-void
.end method


# virtual methods
.method public onIndex(I)V
    .registers 4

    .prologue
    .line 2438
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Tempo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    sget-object v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro;->TEMPI:[I

    aget v1, v1, p1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tempo(I)V

    .line 2439
    return-void
.end method
