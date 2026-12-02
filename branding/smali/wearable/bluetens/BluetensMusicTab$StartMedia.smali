.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartMedia;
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
    name = "StartMedia"
.end annotation


# instance fields
.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final tok:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V
    .registers 3

    .prologue
    .line 2397
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2398
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartMedia;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2399
    iput p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartMedia;->tok:I

    .line 2400
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2404
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartMedia;->tok:I

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartMedia;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    if-ne v0, v1, :cond_d

    .line 2405
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartMedia;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->startMedia()V

    .line 2407
    :cond_d
    return-void
.end method
