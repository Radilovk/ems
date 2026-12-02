.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;
.super Ljava/lang/Object;
.source "BluetensMusicTab.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Part"
.end annotation


# instance fields
.field bytes:[B

.field file:Ljava/lang/String;

.field fromMs:I

.field r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

.field toMs:I

.field track:I


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
