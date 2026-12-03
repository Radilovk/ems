.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Added;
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
    name = "Added"
.end annotation


# instance fields
.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V
    .registers 2

    .prologue
    .line 2996
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2997
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Added;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2998
    return-void
.end method


# virtual methods
.method public onAdded(Landroid/net/Uri;)V
    .registers 3

    .prologue
    .line 3002
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Added;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->added(Landroid/net/Uri;)V

    .line 3003
    return-void
.end method
