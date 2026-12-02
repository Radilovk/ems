.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;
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
    name = "Thumb"
.end annotation


# instance fields
.field final id:Ljava/lang/String;

.field final iv:Landroid/widget/ImageView;

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Landroid/widget/ImageView;)V
    .registers 4

    .prologue
    .line 2378
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2379
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2380
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;->id:Ljava/lang/String;

    .line 2381
    iput-object p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;->iv:Landroid/widget/ImageView;

    .line 2382
    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 2386
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;->id:Ljava/lang/String;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;->iv:Landroid/widget/ImageView;

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->loadThumb(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 2387
    return-void
.end method
