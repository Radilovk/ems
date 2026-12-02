.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Realign;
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
    name = "Realign"
.end annotation


# instance fields
.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final p:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

.field final tok:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V
    .registers 4

    .prologue
    .line 2415
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2416
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Realign;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2417
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Realign;->p:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2418
    iput p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Realign;->tok:I

    .line 2419
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2423
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Realign;->tok:I

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Realign;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    if-ne v0, v1, :cond_f

    .line 2424
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Realign;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Realign;->p:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->realignNow(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;)V

    .line 2426
    :cond_f
    return-void
.end method
