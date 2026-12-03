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
    .line 79
    invoke-direct {p0, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V

    .line 81
    :try_start_3
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 82
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 83
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    iget-object v2, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 84
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    .line 85
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Ends;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Ends;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 86
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_20} :catch_21

    .line 90
    :goto_20
    return-void

    .line 87
    :catch_21
    move-exception v0

    .line 88
    const-string v1, "BluetensMedia.open"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_20
.end method


# virtual methods
.method chain(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;)Z
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 159
    instance-of v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;

    if-eqz v1, :cond_11

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->track:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    if-nez v1, :cond_11

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->track:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    if-eqz v1, :cond_12

    .line 167
    :cond_11
    :goto_11
    return v0

    .line 163
    :cond_12
    :try_start_12
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    check-cast p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setNextMediaPlayer(Landroid/media/MediaPlayer;)V
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_1b} :catch_1d

    .line 164
    const/4 v0, 0x1

    goto :goto_11

    .line 165
    :catch_1d
    move-exception v1

    .line 166
    const-string v2, "BluetensMedia.chain"

    invoke-static {v2, v1}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_11
.end method

.method duration()I
    .registers 2

    .prologue
    .line 125
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    return v0
.end method

.method pause()V
    .registers 2

    .prologue
    .line 99
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 100
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    .line 102
    :cond_d
    return-void
.end method

.method playing()Z
    .registers 2

    .prologue
    .line 117
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5} :catch_7

    move-result v0

    .line 119
    :goto_6
    return v0

    .line 118
    :catch_7
    move-exception v0

    .line 119
    const/4 v0, 0x0

    goto :goto_6
.end method

.method position()I
    .registers 2

    .prologue
    .line 111
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    return v0
.end method

.method presented()D
    .registers 11

    .prologue
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    .line 133
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x17

    if-ge v2, v3, :cond_9

    .line 145
    :cond_8
    :goto_8
    return-wide v0

    .line 137
    :cond_9
    :try_start_9
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getTimestamp()Landroid/media/MediaTimestamp;

    move-result-object v2

    .line 138
    if-eqz v2, :cond_8

    invoke-virtual {v2}, Landroid/media/MediaTimestamp;->getMediaClockRate()F

    move-result v3

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-lez v3, :cond_8

    .line 141
    invoke-virtual {v2}, Landroid/media/MediaTimestamp;->getAnchorMediaTimeUs()J

    move-result-wide v4

    long-to-double v4, v4

    const-wide v6, 0x408f400000000000L    # 1000.0

    div-double/2addr v4, v6

    .line 142
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    invoke-virtual {v2}, Landroid/media/MediaTimestamp;->getAnchorSytemNanoTime()J

    move-result-wide v8

    sub-long/2addr v6, v8

    long-to-double v6, v6

    const-wide v8, 0x412e848000000000L    # 1000000.0

    div-double/2addr v6, v8

    invoke-virtual {v2}, Landroid/media/MediaTimestamp;->getMediaClockRate()F
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_38} :catch_3d

    move-result v0

    float-to-double v0, v0

    mul-double/2addr v0, v6

    add-double/2addr v0, v4

    .line 143
    goto :goto_8

    .line 144
    :catch_3d
    move-exception v2

    goto :goto_8
.end method

.method release()V
    .registers 2

    .prologue
    .line 152
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5} :catch_6

    .line 155
    :goto_5
    return-void

    .line 153
    :catch_6
    move-exception v0

    goto :goto_5
.end method

.method seekTo(I)V
    .registers 3

    .prologue
    .line 106
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 107
    return-void
.end method

.method start()V
    .registers 2

    .prologue
    .line 94
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 95
    return-void
.end method

.method surface(Landroid/view/Surface;)V
    .registers 3

    .prologue
    .line 173
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->track:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    if-eqz v0, :cond_b

    .line 175
    :try_start_6
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_b} :catch_c

    .line 179
    :cond_b
    :goto_b
    return-void

    .line 176
    :catch_c
    move-exception v0

    goto :goto_b
.end method

.method videoHeight()I
    .registers 2

    .prologue
    .line 186
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v0

    return v0
.end method

.method videoWidth()I
    .registers 2

    .prologue
    .line 182
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v0

    return v0
.end method
