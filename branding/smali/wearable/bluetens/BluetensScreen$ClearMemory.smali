.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$ClearMemory;
.super Ljava/lang/Object;
.source "BluetensScreen.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ClearMemory"
.end annotation


# instance fields
.field final d:Landroid/app/Dialog;

.field final v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;Landroid/app/Dialog;)V
    .registers 3

    .prologue
    .line 1908
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1909
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$ClearMemory;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    .line 1910
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$ClearMemory;->d:Landroid/app/Dialog;

    .line 1911
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 1915
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$ClearMemory;->d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 1916
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$ClearMemory;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->clearMemory()V

    .line 1917
    return-void
.end method
