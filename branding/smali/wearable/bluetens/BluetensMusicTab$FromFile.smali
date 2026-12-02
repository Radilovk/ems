.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FromFile;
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
    name = "FromFile"
.end annotation


# instance fields
.field final id:Ljava/lang/String;

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 2593
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2594
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FromFile;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2595
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FromFile;->id:Ljava/lang/String;

    .line 2596
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 2600
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FromFile;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FromFile;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->fromFile(Ljava/lang/String;)V

    .line 2601
    return-void
.end method
