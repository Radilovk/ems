.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Tex;
.super Ljava/lang/Object;
.source "BluetensVideo.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Tex"
.end annotation


# instance fields
.field final tv:Landroid/view/TextureView;

.field final v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;Landroid/view/TextureView;)V
    .registers 3

    .prologue
    .line 215
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 216
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Tex;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    .line 217
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Tex;->tv:Landroid/view/TextureView;

    .line 218
    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 6

    .prologue
    .line 222
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Tex;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Tex;->tv:Landroid/view/TextureView;

    invoke-virtual {v0, v1, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->available(Landroid/view/TextureView;Landroid/graphics/SurfaceTexture;)V

    .line 223
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 3

    .prologue
    .line 232
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Tex;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->destroyed(Landroid/graphics/SurfaceTexture;)V

    .line 233
    const/4 v0, 0x1

    return v0
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 6

    .prologue
    .line 227
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Tex;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Tex;->tv:Landroid/view/TextureView;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fit(Landroid/view/TextureView;)V

    .line 228
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    .prologue
    .line 237
    return-void
.end method
