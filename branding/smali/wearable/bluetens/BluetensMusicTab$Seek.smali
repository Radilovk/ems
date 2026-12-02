.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Seek;
.super Ljava/lang/Object;
.source "BluetensMusicTab.java"

# interfaces
.implements Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip$Seek;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Seek"
.end annotation


# instance fields
.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V
    .registers 2

    .prologue
    .line 3656
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3657
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Seek;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 3658
    return-void
.end method


# virtual methods
.method public onSeek(F)V
    .registers 3

    .prologue
    .line 3662
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Seek;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seek(F)V

    .line 3663
    return-void
.end method

.method public onSeekEnd(F)V
    .registers 3

    .prologue
    .line 3667
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Seek;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seekEnd(F)V

    .line 3668
    return-void
.end method
