.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Click;
.super Ljava/lang/Object;
.source "BluetensVideo.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Click"
.end annotation


# instance fields
.field final v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

.field final what:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;I)V
    .registers 3

    .prologue
    .line 240
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 241
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Click;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    .line 242
    iput p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Click;->what:I

    .line 243
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 247
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Click;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Click;->what:I

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->click(I)V

    .line 248
    return-void
.end method
