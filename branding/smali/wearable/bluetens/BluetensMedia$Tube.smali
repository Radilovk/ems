.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;
.super Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;
.source "BluetensMedia.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Tube"
.end annotation


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V
    .registers 3

    .prologue
    .line 206
    invoke-direct {p0, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V

    .line 207
    return-void
.end method


# virtual methods
.method duration()I
    .registers 2

    .prologue
    .line 246
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;->t()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->durationMs()I

    move-result v0

    .line 247
    if-lez v0, :cond_b

    :goto_a
    return v0

    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;->track:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;->track:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v0

    goto :goto_a

    :cond_1a
    const/4 v0, 0x0

    goto :goto_a
.end method

.method pause()V
    .registers 2

    .prologue
    .line 220
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;->t()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->pause()V

    .line 221
    return-void
.end method

.method playing()Z
    .registers 3

    .prologue
    .line 241
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;->t()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    :goto_a
    return v0

    :cond_b
    const/4 v0, 0x0

    goto :goto_a
.end method

.method position()I
    .registers 2

    .prologue
    .line 236
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;->t()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->position()I

    move-result v0

    return v0
.end method

.method ready()Z
    .registers 3

    .prologue
    .line 257
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;->t()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;->track:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->ready(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method release()V
    .registers 2

    .prologue
    .line 252
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;->t()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->pause()V

    .line 253
    return-void
.end method

.method seekTo(I)V
    .registers 3

    .prologue
    .line 225
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;->t()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->seek(I)V

    .line 226
    return-void
.end method

.method speed(F)V
    .registers 6

    .prologue
    .line 230
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;->t()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    float-to-double v2, p1

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->speed(D)V

    .line 231
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;->speedSet:F

    .line 232
    return-void
.end method

.method stalled()Z
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 262
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;->t()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget-wide v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->playAsked:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1770

    cmp-long v1, v2, v4

    if-gez v1, :cond_13

    .line 266
    :cond_12
    :goto_12
    return v0

    .line 265
    :cond_13
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;->t()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    .line 266
    const/4 v2, 0x4

    if-eq v1, v2, :cond_1f

    const/4 v2, 0x5

    if-ne v1, v2, :cond_12

    :cond_1f
    const/4 v0, 0x1

    goto :goto_12
.end method

.method start()V
    .registers 2

    .prologue
    .line 215
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;->t()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->play()V

    .line 216
    return-void
.end method

.method startLatency()I
    .registers 2

    .prologue
    .line 271
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;->t()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->latencyMs:I

    return v0
.end method

.method t()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;
    .registers 2

    .prologue
    .line 210
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    return-object v0
.end method
