.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;
.super Ljava/lang/Object;
.source "BluetensMaps.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Map"
.end annotation


# instance fields
.field public db:[F

.field public n:I

.field public name:Ljava/lang/String;

.field public rhythm:[F

.field public tone:[F


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->name:Ljava/lang/String;

    return-void
.end method
