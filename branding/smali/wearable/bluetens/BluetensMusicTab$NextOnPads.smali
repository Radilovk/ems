.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$NextOnPads;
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
    name = "NextOnPads"
.end annotation


# instance fields
.field final i:I

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final tok:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V
    .registers 4

    .prologue
    .line 2871
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2872
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$NextOnPads;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2873
    iput p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$NextOnPads;->tok:I

    .line 2874
    iput p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$NextOnPads;->i:I

    .line 2875
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2879
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$NextOnPads;->tok:I

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$NextOnPads;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    if-ne v0, v1, :cond_f

    .line 2880
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$NextOnPads;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$NextOnPads;->i:I

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextOnPads(I)V

    .line 2882
    :cond_f
    return-void
.end method
