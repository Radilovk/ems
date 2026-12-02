.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShareMap;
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
    name = "ShareMap"
.end annotation


# instance fields
.field final dir:Ljava/io/File;

.field final id:Ljava/lang/String;

.field final key:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 2399
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2400
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShareMap;->id:Ljava/lang/String;

    .line 2401
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShareMap;->dir:Ljava/io/File;

    .line 2402
    iput-object p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShareMap;->key:Ljava/lang/String;

    .line 2403
    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 2407
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShareMap;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShareMap;->dir:Ljava/io/File;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShareMap;->key:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMapShare;->send(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Z

    .line 2408
    return-void
.end method
