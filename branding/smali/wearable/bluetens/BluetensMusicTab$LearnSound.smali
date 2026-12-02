.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnSound;
.super Ljava/lang/Object;
.source "BluetensMusicTab.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "LearnSound"
.end annotation


# instance fields
.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V
    .registers 2

    .prologue
    .line 2711
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2712
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnSound;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2713
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 2717
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnSound;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSound()V

    .line 2718
    return-void
.end method
