.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$ResumeTimeout;
.super Ljava/lang/Object;
.source "BluetensScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ResumeTimeout"
.end annotation


# instance fields
.field final p:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

.field final v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;)V
    .registers 3

    .prologue
    .line 1924
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1925
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$ResumeTimeout;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    .line 1926
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$ResumeTimeout;->p:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1927
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1931
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$ResumeTimeout;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$ResumeTimeout;->p:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->resumeGaveUp(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;)V

    .line 1932
    return-void
.end method
