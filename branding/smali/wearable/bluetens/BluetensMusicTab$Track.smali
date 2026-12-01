.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;
.super Ljava/lang/Object;
.source "BluetensMusicTab.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Track"
.end annotation


# instance fields
.field db:[F

.field failed:Z

.field n:I

.field name:Ljava/lang/String;

.field rhythm:[F

.field tone:[F

.field uri:Landroid/net/Uri;


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    return-void
.end method
