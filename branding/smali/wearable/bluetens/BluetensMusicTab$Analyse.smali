.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;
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
    name = "Analyse"
.end annotation


# instance fields
.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final u:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;)V
    .registers 3

    .prologue
    .line 1301
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1302
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 1303
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;->u:Landroid/net/Uri;

    .line 1304
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1308
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;->u:Landroid/net/Uri;

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->work(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;)V

    .line 1309
    return-void
.end method
