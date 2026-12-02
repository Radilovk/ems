.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Select;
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
    name = "Select"
.end annotation


# instance fields
.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V
    .registers 3

    .prologue
    .line 3281
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3282
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Select;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 3283
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Select;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 3284
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 3288
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Select;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Select;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->select(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V

    .line 3289
    return-void
.end method
