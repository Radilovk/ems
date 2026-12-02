.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShowTube;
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
    name = "ShowTube"
.end annotation


# instance fields
.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V
    .registers 2

    .prologue
    .line 2612
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2613
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShowTube;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2614
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 2618
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShowTube;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->showTube()V

    .line 2619
    return-void
.end method
