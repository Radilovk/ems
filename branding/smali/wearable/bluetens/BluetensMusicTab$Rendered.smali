.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Rendered;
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
    name = "Rendered"
.end annotation


# instance fields
.field final b:[B

.field final from:I

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final tok:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II[B)V
    .registers 5

    .prologue
    .line 2516
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2517
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Rendered;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2518
    iput p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Rendered;->tok:I

    .line 2519
    iput p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Rendered;->from:I

    .line 2520
    iput-object p4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Rendered;->b:[B

    .line 2521
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 2525
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Rendered;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Rendered;->tok:I

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Rendered;->from:I

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Rendered;->b:[B

    invoke-virtual {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rendered(II[B)V

    .line 2526
    return-void
.end method
