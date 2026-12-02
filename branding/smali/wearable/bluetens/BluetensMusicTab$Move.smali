.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;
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
    name = "Move"
.end annotation


# instance fields
.field final dir:I

.field final i:I

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V
    .registers 4

    .prologue
    .line 2282
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2283
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2284
    iput p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;->i:I

    .line 2285
    iput p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;->dir:I

    .line 2286
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 2290
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;->i:I

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;->dir:I

    invoke-virtual {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->move(II)V

    .line 2291
    return-void
.end method
