.class abstract Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;
.super Ljava/lang/Object;
.source "BluetensMedia.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Ends;
    }
.end annotation


# instance fields
.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field speedSet:F

.field final track:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V
    .registers 4

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->speedSet:F

    .line 18
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 19
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->track:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 20
    return-void
.end method

.method static open(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;
    .registers 5

    .prologue
    .line 72
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_17

    .line 73
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    invoke-direct {v0, p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V

    .line 74
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->load(Ljava/lang/String;)V

    .line 78
    :cond_16
    :goto_16
    return-object v0

    .line 77
    :cond_17
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;

    invoke-direct {v0, p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V

    .line 78
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    if-nez v1, :cond_16

    const/4 v0, 0x0

    goto :goto_16
.end method


# virtual methods
.method chain(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;)Z
    .registers 3

    .prologue
    .line 54
    const/4 v0, 0x0

    return v0
.end method

.method abstract duration()I
.end method

.method abstract pause()V
.end method

.method abstract playing()Z
.end method

.method abstract position()I
.end method

.method ready()Z
    .registers 2

    .prologue
    .line 39
    const/4 v0, 0x1

    return v0
.end method

.method abstract release()V
.end method

.method abstract seekTo(I)V
.end method

.method speed(F)V
    .registers 2

    .prologue
    .line 64
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->speedSet:F

    .line 65
    return-void
.end method

.method stalled()Z
    .registers 2

    .prologue
    .line 44
    const/4 v0, 0x0

    return v0
.end method

.method abstract start()V
.end method

.method startLatency()I
    .registers 2

    .prologue
    .line 49
    const/4 v0, 0x0

    return v0
.end method

.method surface(Landroid/view/Surface;)V
    .registers 2

    .prologue
    .line 57
    return-void
.end method

.method video()Z
    .registers 2

    .prologue
    .line 68
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->track:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->track:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_12

    :cond_10
    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method
