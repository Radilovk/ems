.class final Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapPin;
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
    name = "MapPin"
.end annotation


# instance fields
.field final pin:I

.field final v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;I)V
    .registers 3

    .prologue
    .line 1610
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1611
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapPin;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    .line 1612
    iput p2, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapPin;->pin:I

    .line 1613
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 1617
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapPin;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->map:Lcom/isaigu/gymapp/wearable/face/MaskMap;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapPin;->pin:I

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pin(I)V

    .line 1618
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapPin;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->mapChanged()V

    .line 1619
    return-void
.end method
