.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ReadFile;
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
    name = "ReadFile"
.end annotation


# instance fields
.field final file:Landroid/net/Uri;

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Landroid/net/Uri;)V
    .registers 4

    .prologue
    .line 2624
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2625
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ReadFile;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2626
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ReadFile;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 2627
    iput-object p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ReadFile;->file:Landroid/net/Uri;

    .line 2628
    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 2632
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ReadFile;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ReadFile;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ReadFile;->file:Landroid/net/Uri;

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readFile(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Landroid/net/Uri;)V

    .line 2633
    return-void
.end method
