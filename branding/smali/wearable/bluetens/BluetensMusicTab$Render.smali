.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Render;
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
    name = "Render"
.end annotation


# instance fields
.field final from:I

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

.field final to:I

.field final tok:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;II)V
    .registers 6

    .prologue
    .line 2322
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2323
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Render;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2324
    iput p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Render;->tok:I

    .line 2325
    iput-object p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Render;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 2326
    iput p4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Render;->from:I

    .line 2327
    iput p5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Render;->to:I

    .line 2328
    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 2332
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Render;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Render;->tok:I

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Render;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Render;->from:I

    iget v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Render;->to:I

    invoke-static {v0, v1, v2, v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->render(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;II)V

    .line 2333
    return-void
.end method
