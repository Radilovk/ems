.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;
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
    name = "Built"
.end annotation


# instance fields
.field final cut:Z

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final out:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;",
            ">;"
        }
    .end annotation
.end field

.field final tok:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILjava/util/List;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;",
            "I",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;",
            ">;Z)V"
        }
    .end annotation

    .prologue
    .line 2772
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2773
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2774
    iput p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;->tok:I

    .line 2775
    iput-object p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;->out:Ljava/util/List;

    .line 2776
    iput-boolean p4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;->cut:Z

    .line 2777
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 2781
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;->tok:I

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;->out:Ljava/util/List;

    iget-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;->cut:Z

    invoke-virtual {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->built(ILjava/util/List;Z)V

    .line 2782
    return-void
.end method
