.class final Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapPlug;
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
    name = "MapPlug"
.end annotation


# instance fields
.field final plug:I

.field final v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;I)V
    .registers 3

    .prologue
    .line 1626
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1627
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapPlug;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    .line 1628
    iput p2, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapPlug;->plug:I

    .line 1629
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 1633
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapPlug;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->map:Lcom/isaigu/gymapp/wearable/face/MaskMap;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->started()Z

    move-result v0

    if-nez v0, :cond_18

    .line 1634
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapPlug;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->map:Lcom/isaigu/gymapp/wearable/face/MaskMap;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapPlug;->plug:I

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->setPlug(I)V

    .line 1635
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapPlug;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->mapChanged()V

    .line 1637
    :cond_18
    return-void
.end method
