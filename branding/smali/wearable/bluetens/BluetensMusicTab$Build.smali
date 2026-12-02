.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;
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
    name = "Build"
.end annotation


# instance fields
.field final feel:I

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final tok:I

.field final ts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILjava/util/List;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;",
            "I",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;",
            ">;I)V"
        }
    .end annotation

    .prologue
    .line 2963
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2964
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 2965
    iput p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;->tok:I

    .line 2966
    iput-object p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;->ts:Ljava/util/List;

    .line 2967
    iput p4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;->feel:I

    .line 2968
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 2972
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;->tok:I

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;->ts:Ljava/util/List;

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;->feel:I

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->build(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILjava/util/List;I)V

    .line 2973
    return-void
.end method
