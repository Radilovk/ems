.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;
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
    name = "Watch"
.end annotation


# instance fields
.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final tok:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V
    .registers 3

    .prologue
    .line 2807
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2808
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2809
    iput p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;->tok:I

    .line 2810
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2814
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;->tok:I

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    if-ne v0, v1, :cond_d

    .line 2815
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->watch()V

    .line 2817
    :cond_d
    return-void
.end method
