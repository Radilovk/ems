.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileFor;
.super Ljava/lang/Object;
.source "BluetensMusicTab.java"

# interfaces
.implements Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Done;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "FileFor"
.end annotation


# instance fields
.field final id:Ljava/lang/String;

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 2552
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2553
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileFor;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2554
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileFor;->id:Ljava/lang/String;

    .line 2555
    return-void
.end method


# virtual methods
.method public onAdded(Landroid/net/Uri;)V
    .registers 4

    .prologue
    .line 2559
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileFor;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileFor;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->fileFor(Ljava/lang/String;Landroid/net/Uri;)V

    .line 2560
    return-void
.end method
