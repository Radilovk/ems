.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Ends;
.super Ljava/lang/Object;
.source "BluetensMedia.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Ends"
.end annotation


# instance fields
.field final l:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;)V
    .registers 2

    .prologue
    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 189
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Ends;->l:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;

    .line 190
    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .registers 4

    .prologue
    .line 194
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Ends;->l:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Ends;->l:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->completed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;)V

    .line 195
    return-void
.end method
