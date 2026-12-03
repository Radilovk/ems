.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveStart;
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
    name = "GrooveStart"
.end annotation


# instance fields
.field final file:Ljava/lang/String;

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final p:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

.field final phrase:I

.field final tok:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;Ljava/lang/String;II)V
    .registers 6

    .prologue
    .line 2428
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2429
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveStart;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2430
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveStart;->p:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2431
    iput-object p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveStart;->file:Ljava/lang/String;

    .line 2432
    iput p4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveStart;->phrase:I

    .line 2433
    iput p5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveStart;->tok:I

    .line 2434
    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 2438
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveStart;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveStart;->p:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveStart;->file:Ljava/lang/String;

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveStart;->phrase:I

    iget v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveStart;->tok:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveStart(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;Ljava/lang/String;II)V

    .line 2439
    return-void
.end method
