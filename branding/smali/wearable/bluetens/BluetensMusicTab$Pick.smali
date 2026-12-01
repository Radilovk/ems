.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Pick;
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
    name = "Pick"
.end annotation


# instance fields
.field final e:Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;)V
    .registers 3

    .prologue
    .line 508
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 509
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Pick;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 510
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Pick;->e:Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;

    .line 511
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 515
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Pick;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Pick;->e:Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pick(Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;)V

    .line 516
    return-void
.end method
