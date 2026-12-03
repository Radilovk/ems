.class final Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapAnswer;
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
    name = "MapAnswer"
.end annotation


# instance fields
.field final beep:Z

.field final v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;Z)V
    .registers 3

    .prologue
    .line 1594
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1595
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapAnswer;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    .line 1596
    iput-boolean p2, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapAnswer;->beep:Z

    .line 1597
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 1601
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapAnswer;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->map:Lcom/isaigu/gymapp/wearable/face/MaskMap;

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapAnswer;->beep:Z

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->answer(Z)V

    .line 1602
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$MapAnswer;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->mapChanged()V

    .line 1603
    return-void
.end method
