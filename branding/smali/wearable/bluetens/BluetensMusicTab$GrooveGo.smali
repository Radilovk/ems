.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveGo;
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
    name = "GrooveGo"
.end annotation


# instance fields
.field final b:I

.field final gen:I

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final sendAt:F

.field final var:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;IIIF)V
    .registers 6

    .prologue
    .line 3613
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3614
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveGo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 3615
    iput p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveGo;->gen:I

    .line 3616
    iput p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveGo;->b:I

    .line 3617
    iput p4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveGo;->var:I

    .line 3618
    iput p5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveGo;->sendAt:F

    .line 3619
    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 3623
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveGo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveGo;->gen:I

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveGo;->b:I

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveGo;->var:I

    iget v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveGo;->sendAt:F

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveGo(IIIF)V

    .line 3624
    return-void
.end method
