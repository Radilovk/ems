.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;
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
    name = "Thumbed"
.end annotation


# instance fields
.field final b:Landroid/graphics/Bitmap;

.field final id:Ljava/lang/String;

.field final iv:Landroid/widget/ImageView;

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .registers 5

    .prologue
    .line 3315
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3316
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 3317
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;->id:Ljava/lang/String;

    .line 3318
    iput-object p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;->iv:Landroid/widget/ImageView;

    .line 3319
    iput-object p4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;->b:Landroid/graphics/Bitmap;

    .line 3320
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 3324
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;->id:Ljava/lang/String;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;->iv:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->thumbed(Ljava/lang/String;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    .line 3325
    return-void
.end method
