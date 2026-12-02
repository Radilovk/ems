.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtForget;
.super Ljava/lang/Object;
.source "BluetensMusicTab.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "YtForget"
.end annotation


# instance fields
.field final id:Ljava/lang/String;

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 2408
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2409
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtForget;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2410
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtForget;->id:Ljava/lang/String;

    .line 2411
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 2415
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtForget;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtForget;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytForget(Ljava/lang/String;)V

    .line 2416
    return-void
.end method
