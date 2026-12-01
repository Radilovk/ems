.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;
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
    name = "Analysed"
.end annotation


# instance fields
.field final count:I

.field final lo:[F

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final mp:Landroid/media/MediaPlayer;

.field final rh:[F

.field final tn:[F

.field final tok:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I[F[F[FILandroid/media/MediaPlayer;)V
    .registers 8

    .prologue
    .line 569
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 570
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 571
    iput p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;->tok:I

    .line 572
    iput-object p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;->lo:[F

    .line 573
    iput-object p4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;->rh:[F

    .line 574
    iput-object p5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;->tn:[F

    .line 575
    iput p6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;->count:I

    .line 576
    iput-object p7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;->mp:Landroid/media/MediaPlayer;

    .line 577
    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .prologue
    .line 581
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;->tok:I

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;->lo:[F

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;->rh:[F

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;->tn:[F

    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;->count:I

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;->mp:Landroid/media/MediaPlayer;

    invoke-virtual/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->analysed(I[F[F[FILandroid/media/MediaPlayer;)V

    .line 582
    return-void
.end method
