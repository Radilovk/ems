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
.field drive:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;

.field failed:Z

.field fromLibrary:Z

.field gBytes:[[B

.field gView:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

.field groove:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;

.field learnFail:Z

.field name:Ljava/lang/String;

.field song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

.field uri:Landroid/net/Uri;

.field video:Z

.field yt:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    .line 92
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    return-void
.end method
