.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;
.super Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;
.source "BluetensMedia.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Local"
.end annotation


# instance fields
.field mp:Landroid/media/MediaPlayer;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V
    .registers 6

    .prologue
    .line 82
    invoke-direct {p0, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V

    .line 84
    :try_start_3
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 85
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 86
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    iget-object v2, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 87
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    .line 88
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Ends;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Ends;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 89
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_20} :catch_21

    .line 93
    :goto_20
    return-void

    .line 90
    :catch_21
    move-exception v0

    .line 91
    const-string v1, "BluetensMedia.open"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_20
.end method


# virtual methods
.method chain(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;)Z
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 154
    instance-of v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;

    if-eqz v1, :cond_11

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->track:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    if-nez v1, :cond_11

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->track:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    if-eqz v1, :cond_12

    .line 162
    :cond_11
    :goto_11
    return v0

    .line 158
    :cond_12
    :try_start_12
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    check-cast p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setNextMediaPlayer(Landroid/media/MediaPlayer;)V
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_1b} :catch_1d

    .line 159
    const/4 v0, 0x1

    goto :goto_11

    .line 160
    :catch_1d
    move-exception v1

    .line 161
    const-string v2, "BluetensMedia.chain"

    invoke-static {v2, v1}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_11
.end method

.method duration()I
    .registers 2

    .prologue
    .line 141
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    return v0
.end method

.method pause()V
    .registers 2

    .prologue
    .line 102
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 103
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    .line 105
    :cond_d
    return-void
.end method

.method playing()Z
    .registers 2

    .prologue
    .line 120
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5} :catch_7

    move-result v0

    .line 122
    :goto_6
    return v0

    .line 121
    :catch_7
    move-exception v0

    .line 122
    const/4 v0, 0x0

    goto :goto_6
.end method

.method position()I
    .registers 2

    .prologue
    .line 114
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    return v0
.end method

.method rate(F)V
    .registers 4

    .prologue
    .line 128
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_7

    .line 137
    :cond_6
    :goto_6
    return-void

    .line 132
    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 133
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getPlaybackParams()Landroid/media/PlaybackParams;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setPlaybackParams(Landroid/media/PlaybackParams;)V
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_1e} :catch_1f

    goto :goto_6

    .line 135
    :catch_1f
    move-exception v0

    goto :goto_6
.end method

.method release()V
    .registers 2

    .prologue
    .line 147
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5} :catch_6

    .line 150
    :goto_5
    return-void

    .line 148
    :catch_6
    move-exception v0

    goto :goto_5
.end method

.method seekTo(I)V
    .registers 3

    .prologue
    .line 109
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 110
    return-void
.end method

.method start()V
    .registers 2

    .prologue
    .line 97
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 98
    return-void
.end method

.method surface(Landroid/view/Surface;)V
    .registers 3

    .prologue
    .line 168
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->track:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    if-eqz v0, :cond_b

    .line 170
    :try_start_6
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_b} :catch_c

    .line 174
    :cond_b
    :goto_b
    return-void

    .line 171
    :catch_c
    move-exception v0

    goto :goto_b
.end method

.method videoHeight()I
    .registers 2

    .prologue
    .line 181
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v0

    return v0
.end method

.method videoWidth()I
    .registers 2

    .prologue
    .line 177
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v0

    return v0
.end method
