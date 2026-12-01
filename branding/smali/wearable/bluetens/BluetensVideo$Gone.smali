.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Gone;
.super Ljava/lang/Object;
.source "BluetensVideo.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Gone"
.end annotation


# instance fields
.field final v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;)V
    .registers 2

    .prologue
    .line 258
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 259
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Gone;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    .line 260
    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 264
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Gone;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->full:Landroid/app/Dialog;

    .line 265
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Gone;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fPause:Landroid/widget/TextView;

    .line 266
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Gone;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fPads:Landroid/widget/TextView;

    .line 267
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Gone;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 268
    return-void
.end method
