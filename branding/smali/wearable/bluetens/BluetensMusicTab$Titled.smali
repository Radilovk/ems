.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Titled;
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
    name = "Titled"
.end annotation


# instance fields
.field final id:Ljava/lang/String;

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 3527
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3528
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Titled;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 3529
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Titled;->id:Ljava/lang/String;

    .line 3530
    iput-object p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Titled;->title:Ljava/lang/String;

    .line 3531
    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 3535
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Titled;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Titled;->id:Ljava/lang/String;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Titled;->title:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->titled(Ljava/lang/String;Ljava/lang/String;)V

    .line 3536
    return-void
.end method
