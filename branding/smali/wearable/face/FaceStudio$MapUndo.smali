.class final Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapUndo;
.super Ljava/lang/Object;
.source "FaceStudio.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/face/FaceStudio;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MapUndo"
.end annotation


# instance fields
.field final all:Z

.field final v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;Z)V
    .registers 3

    .prologue
    .line 1645
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1646
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapUndo;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    .line 1647
    iput-boolean p2, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapUndo;->all:Z

    .line 1648
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 1652
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapUndo;->all:Z

    if-eqz v0, :cond_11

    .line 1653
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapUndo;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->map:Lcom/isaigu/gymapp/wearable/face/MaskMap;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->reset()V

    .line 1657
    :goto_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapUndo;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->mapChanged()V

    .line 1658
    return-void

    .line 1655
    :cond_11
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapUndo;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->map:Lcom/isaigu/gymapp/wearable/face/MaskMap;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->undo()Z

    goto :goto_b
.end method
