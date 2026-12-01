.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;
.super Ljava/lang/Object;
.source "BluetensMusicTab.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Clear;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Add;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Feel;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Sync;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Added;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Done;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$NextOnPads;
    }
.end annotation


# static fields
.field static final AUDIO_LATENCY_MS:I = 0x78

.field static final BLE_MS:I = 0x28

.field static final MAX_SONGS:I = 0xa

.field static final PRE_MS:I = 0x12c

.field static final RAMP_SHARE:F = 0.7f

.field static final SYNC_MAX_MS:I = 0x258

.field static final SYNC_STEP_MS:I = 0x14

.field static final TAIL_MS:I = 0xbb8

.field static final UPLOAD_BPS:I = 0x2bc


# instance fields
.field final app:Landroid/content/Context;

.field final bytes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<[B>;"
        }
    .end annotation
.end field

.field feel:I

.field library:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;",
            ">;"
        }
    .end annotation
.end field

.field final list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field final main:Landroid/os/Handler;

.field nextPlayer:Landroid/media/MediaPlayer;

.field final padHas:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field padSong:I

.field padStartAt:J

.field player:Landroid/media/MediaPlayer;

.field playing:Z

.field final prefs:Landroid/content/SharedPreferences;

.field prep:Landroid/widget/TextView;

.field programs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;",
            ">;"
        }
    .end annotation
.end field

.field reading:Landroid/net/Uri;

.field signature:Ljava/lang/String;

.field song:I

.field status:Landroid/widget/TextView;

.field strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

.field final strongest:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

.field syncMs:I

.field token:I

.field final tracks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;",
            ">;"
        }
    .end annotation
.end field

.field final v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;)V
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    .line 72
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    .line 73
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    .line 74
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    .line 77
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->bytes:Ljava/util/List;

    .line 78
    const-string v1, ""

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    .line 80
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    .line 91
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    .line 99
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    .line 100
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    .line 101
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->prefs:Landroid/content/SharedPreferences;

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    .line 102
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "music_feel"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    .line 103
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "music_sync"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    .line 104
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "music_list"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    :goto_71
    if-ge v0, v2, :cond_91

    aget-object v3, v1, v0

    .line 105
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_8e

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/16 v5, 0xa

    if-ge v4, v5, :cond_8e

    .line 106
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 104
    :cond_8e
    add-int/lit8 v0, v0, 0x1

    goto :goto_71

    .line 109
    :cond_91
    return-void
.end method

.method static file(I)Ljava/lang/String;
    .registers 6

    .prologue
    .line 120
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "XM%02d"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 112
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static work(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;I)V
    .registers 13

    .prologue
    const/4 v7, 0x1

    .line 414
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;-><init>()V

    .line 415
    iput-object p1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    .line 417
    :try_start_8
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine;->buildEnvelope(Landroid/content/Context;Landroid/net/Uri;)Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;

    move-result-object v3

    .line 418
    if-eqz v3, :cond_65

    iget v0, v3, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    if-le v0, v7, :cond_65

    .line 419
    iget v0, v3, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    iput v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->n:I

    .line 420
    iget v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->n:I

    new-array v0, v0, [F

    iput-object v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->db:[F

    .line 421
    iget v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->n:I

    new-array v0, v0, [F

    iput-object v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->rhythm:[F

    .line 422
    iget v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->n:I

    new-array v0, v0, [F

    iput-object v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->tone:[F

    .line 423
    const/4 v0, 0x0

    move v1, v0

    :goto_2c
    iget v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->n:I

    if-ge v1, v0, :cond_68

    .line 424
    iget-object v0, v3, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->loudRms:[F

    aget v0, v0, v1

    float-to-double v4, v0

    .line 425
    iget-object v6, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->db:[F

    const-wide/16 v8, 0x0

    cmpl-double v0, v4, v8

    if-lez v0, :cond_5f

    const-wide/high16 v8, 0x4034000000000000L    # 20.0

    invoke-static {v4, v5}, Ljava/lang/Math;->log10(D)D

    move-result-wide v4

    mul-double/2addr v4, v8

    double-to-float v0, v4

    :goto_45
    aput v0, v6, v1

    .line 426
    iget-object v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->rhythm:[F

    iget-object v4, v3, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->rhythm:[F

    aget v4, v4, v1

    aput v4, v0, v1

    .line 427
    iget-object v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->tone:[F

    iget-object v0, v3, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    if-eqz v0, :cond_62

    iget-object v0, v3, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    aget v0, v0, v1

    :goto_59
    aput v0, v4, v1

    .line 423
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2c

    .line 425
    :cond_5f
    const/high16 v0, -0x3d380000    # -100.0f

    goto :goto_45

    .line 427
    :cond_62
    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_59

    .line 430
    :cond_65
    const/4 v0, 0x1

    iput-boolean v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z
    :try_end_68
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_68} :catch_73

    .line 436
    :cond_68
    :goto_68
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;

    invoke-direct {v1, p0, p2, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 437
    return-void

    .line 432
    :catch_73
    move-exception v0

    .line 433
    const-string v1, "BluetensMusic.analyse"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 434
    iput-boolean v7, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    goto :goto_68
.end method


# virtual methods
.method add()V
    .registers 3

    .prologue
    .line 542
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_7

    .line 546
    :goto_6
    return-void

    .line 545
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Added;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Added;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick;->pick(Landroid/app/Activity;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Done;)V

    goto :goto_6
.end method

.method added(Landroid/net/Uri;)V
    .registers 4

    .prologue
    .line 549
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_7

    .line 560
    :goto_6
    return-void

    .line 552
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/dialog/MusicPlaylistStorage;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    .line 553
    if-eqz p1, :cond_2e

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xa

    if-ge v0, v1, :cond_2e

    .line 554
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 555
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_6

    .line 558
    :cond_2e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 559
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_6
.end method

.method analysed(ILcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V
    .registers 7

    .prologue
    .line 440
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_7

    .line 456
    :goto_6
    return-void

    .line 443
    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 444
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_10
    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;

    .line 445
    iget-object v2, v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->uri:Landroid/net/Uri;

    iget-object v3, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    invoke-virtual {v2, v3}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 446
    iget-object v0, v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->name:Ljava/lang/String;

    iput-object v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    goto :goto_10

    .line 449
    :cond_2b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    iget-object v1, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 451
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 452
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_47

    .line 453
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 455
    :cond_47
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_6
.end method

.method changed()V
    .registers 5

    .prologue
    .line 384
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 385
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 386
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_b

    .line 388
    :cond_21
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "music_list"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 389
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 390
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 391
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->finished:Z

    .line 392
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 393
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 394
    return-void
.end method

.method clear()V
    .registers 2

    .prologue
    .line 376
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_7

    .line 381
    :goto_6
    return-void

    .line 379
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 380
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_6
.end method

.method close()V
    .registers 1

    .prologue
    .line 805
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stopped()V

    .line 806
    return-void
.end method

.method completed(Landroid/media/MediaPlayer;)V
    .registers 4

    .prologue
    .line 660
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    if-eq p1, v0, :cond_5

    .line 680
    :goto_4
    return-void

    .line 664
    :cond_5
    :try_start_5
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_8} :catch_38

    .line 667
    :goto_8
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Landroid/media/MediaPlayer;

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    .line 668
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Landroid/media/MediaPlayer;

    .line 669
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    .line 670
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    if-nez v0, :cond_1d

    .line 671
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    goto :goto_4

    .line 674
    :cond_1d
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->queueNext()V

    .line 675
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    if-eqz v0, :cond_2d

    .line 676
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->shown()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 678
    :cond_2d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 679
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_4

    .line 665
    :catch_38
    move-exception v0

    goto :goto_8
.end method

.method dp(F)I
    .registers 3

    .prologue
    .line 116
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method feel(I)V
    .registers 4

    .prologue
    .line 531
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    if-ne p1, v0, :cond_b

    .line 539
    :cond_a
    :goto_a
    return-void

    .line 534
    :cond_b
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    .line 535
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "music_feel"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 536
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 537
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 538
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_a
.end method

.method fill(Landroid/widget/LinearLayout;)V
    .registers 14

    .prologue
    .line 212
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    .line 213
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/dialog/MusicPlaylistStorage;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    .line 214
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 215
    const/16 v0, 0x10

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 216
    const-wide/16 v0, 0x0

    .line 217
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-wide v2, v0

    :goto_24
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 218
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 219
    if-eqz v0, :cond_46

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->n:I

    mul-int/lit8 v0, v0, 0x14

    int-to-long v0, v0

    :goto_43
    add-long/2addr v0, v2

    move-wide v2, v0

    .line 220
    goto :goto_24

    .line 219
    :cond_46
    const-wide/16 v0, 0x0

    goto :goto_43

    .line 221
    :cond_49
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_129

    const-string v0, "\u041f\u0435\u0441\u043d\u0438"

    const-string v1, "Songs"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 223
    :goto_59
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_aa

    .line 225
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\u0418\u0437\u0447\u0438\u0441\u0442\u0438"

    const-string v2, "Clear"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v1

    .line 226
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Clear;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Clear;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 227
    if-eqz v4, :cond_17b

    const v0, 0x3ecccccd    # 0.4f

    :goto_95
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 228
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 230
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 231
    invoke-virtual {v5, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 233
    :cond_aa
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\uff0b \u041f\u0435\u0441\u043d\u0438"

    const-string v2, "\uff0b Songs"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v1

    .line 234
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Add;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Add;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 235
    if-eqz v4, :cond_17f

    const v0, 0x3ecccccd    # 0.4f

    :goto_ca
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 236
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 237
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 239
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_106

    .line 240
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\u0414\u043e\u0431\u0430\u0432\u0438 \u043f\u0435\u0441\u043d\u0438 \u043e\u0442 \u0442\u0430\u0431\u043b\u0435\u0442\u0430 \u0441 \u201e\uff0b \u041f\u0435\u0441\u043d\u0438\u201c \u2014 \u0441\u044a\u0449\u0438\u044f\u0442 \u0441\u043f\u0438\u0441\u044a\u043a \u043a\u0430\u0442\u043e \u0432 \u043f\u043b\u0435\u0439\u044a\u0440\u0430."

    const-string v2, "Add songs from the tablet with \u201c\uff0b Songs\u201d \u2014 the same list as the player\'s."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41500000    # 13.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v5, 0x0

    invoke-static {v0, v1, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v2, 0x6

    .line 242
    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 240
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    :cond_106
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_183

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;

    .line 245
    invoke-virtual {p0, v0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->songRow(Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;Z)Landroid/view/View;

    move-result-object v0

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v3, 0x3

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_10c

    .line 222
    :cond_129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041f\u043b\u0435\u0439\u043b\u0438\u0441\u0442 \u00b7 "

    const-string v6, "Playlist \u00b7 "

    .line 221
    invoke-static {v1, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 222
    const-wide/16 v6, 0x0

    cmp-long v0, v2, v6

    if-lez v0, :cond_178

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v6, " \u00b7 %d:%02d"

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    const-wide/32 v10, 0xea60

    div-long v10, v2, v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    aput-object v9, v7, v8

    const/4 v8, 0x1

    const-wide/16 v10, 0x3e8

    div-long/2addr v2, v10

    const-wide/16 v10, 0x3c

    rem-long/2addr v2, v10

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v7, v8

    invoke-static {v0, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_16e
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_59

    :cond_178
    const-string v0, ""

    goto :goto_16e

    .line 227
    :cond_17b
    const/high16 v0, 0x3f800000    # 1.0f

    goto/16 :goto_95

    .line 235
    :cond_17f
    const/high16 v0, 0x3f800000    # 1.0f

    goto/16 :goto_ca

    .line 248
    :cond_183
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "\u0421\u0430\u043c\u043e \u0443\u0434\u0430\u0440\u0438\u0442\u0435"

    const-string v5, "Beats only"

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "\u0426\u044f\u043b\u0430\u0442\u0430 \u043c\u0443\u0437\u0438\u043a\u0430"

    const-string v5, "The whole music"

    .line 249
    invoke-static {v3, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Feel;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Feel;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    .line 248
    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->segmented(Landroid/content/Context;[Ljava/lang/String;ILcom/isaigu/gymapp/widget/XemsUi$OnIndex;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 250
    if-eqz v4, :cond_276

    const v0, 0x3ecccccd    # 0.4f

    :goto_1b0
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 251
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v2, 0xc

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 254
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->shown()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 255
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x42780000    # 62.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 256
    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 257
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, ""

    const/high16 v2, 0x41480000    # 12.5f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    .line 259
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v2, 0x6

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 260
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, ""

    const/high16 v2, 0x41480000    # 12.5f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    const/4 v4, 0x1

    invoke-static {v0, v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prep:Landroid/widget/TextView;

    .line 261
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prep:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v2, 0x4

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 263
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\u0417\u0432\u0443\u043a \u0441\u043f\u0440\u044f\u043c\u043e \u0442\u044f\u043b\u043e\u0442\u043e"

    const-string v2, "Sound against the body"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41480000    # 12.5f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v4, 0x1

    invoke-static {v0, v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v2, 0xc

    .line 264
    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 263
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 265
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, ""

    const-string v2, ""

    const/high16 v3, 0x41900000    # 18.0f

    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Sync;

    invoke-direct {v4, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Sync;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-static {v0, v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->stepper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FLcom/isaigu/gymapp/widget/XemsUi$OnStep;)Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    .line 266
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v2, 0x4

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 267
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderInfo()V

    .line 268
    return-void

    .line 250
    :cond_276
    const/high16 v0, 0x3f800000    # 1.0f

    goto/16 :goto_1b0
.end method

.method go()V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 566
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ready()Z

    move-result v0

    if-nez v0, :cond_8

    .line 578
    :goto_7
    return-void

    .line 569
    :cond_8
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 570
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->totalMs()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->lengthMs:J

    .line 571
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->finished:Z

    .line 572
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_21
    :goto_21
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_48

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 573
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_21

    .line 574
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->file(I)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->bytes:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-virtual {v2, v3, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->start(Ljava/lang/String;[B)V

    goto :goto_21

    .line 577
    :cond_48
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_7
.end method

.method hint(Z)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v3, 0x1

    .line 172
    if-eqz p1, :cond_1f

    .line 173
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v3, :cond_16

    .line 174
    const-string v0, "\u201e\u0412\u0441\u0438\u0447\u043a\u0438\u201c \u0432\u0434\u0438\u0433\u0430 \u0432\u0441\u0435\u043a\u0438 \u0434\u043e \u043d\u0435\u0433\u043e\u0432\u0438\u044f \u0442\u0430\u0432\u0430\u043d. \u0421\u0432\u0430\u043b\u0438\u0448 \u043b\u0438 \u043d\u044f\u043a\u043e\u0433\u043e \u0441 \u2212, \u0442\u043e\u0432\u0430 \u0441\u0442\u0430\u0432\u0430 \u043d\u0435\u0433\u043e\u0432\u0438\u044f\u0442 \u0442\u0430\u0432\u0430\u043d."

    const-string v1, "\u201cAll\u201d raises everyone up to their own limit. Lower someone with \u2212 and that becomes their limit."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 189
    :goto_15
    return-object v0

    .line 176
    :cond_16
    const-string v0, "\u041c\u0443\u0437\u0438\u043a\u0430\u0442\u0430 \u0435 \u0432 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435. \u0421\u0432\u0430\u043b\u0438\u0448 \u043b\u0438 \u0441\u0438\u043b\u0430\u0442\u0430 \u0441 \u2212, \u0442\u043e\u0432\u0430 \u0441\u0442\u0430\u0432\u0430 \u0442\u0430\u0432\u0430\u043d\u044a\u0442."

    const-string v1, "The music is in the muscles. Lower the strength with \u2212 and that becomes the limit."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    .line 179
    :cond_1f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 180
    const-string v0, "\u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u043f\u0435\u0441\u043d\u0438\u0442\u0435 \u043e\u0442\u043b\u044f\u0432\u043e \u0432 \u0440\u0435\u0434\u0430, \u0432 \u043a\u043e\u0439\u0442\u043e \u0434\u0430 \u0432\u044a\u0440\u0432\u044f\u0442."

    const-string v1, "Tap the songs on the left in the order to play."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    .line 182
    :cond_30
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-eqz v0, :cond_3d

    .line 183
    const-string v0, "\u0421\u043b\u0443\u0448\u0430\u043c \u043f\u0435\u0441\u043d\u0438\u0442\u0435\u2026"

    const-string v1, "Listening to the songs\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    .line 185
    :cond_3d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->programs:Ljava/util/List;

    if-eqz v0, :cond_7b

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ready()Z

    move-result v0

    if-nez v0, :cond_7b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7b

    .line 186
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0421\u043b\u0430\u0433\u0430\u043c \u043f\u0435\u0441\u043d\u0438\u0442\u0435 \u0432 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 \u2014 \u043e\u043a\u043e\u043b\u043e "

    const-string v2, "Putting the songs on the pads \u2014 about "

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 187
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->uploadLeft()I

    move-result v1

    div-int/lit16 v1, v1, 0x2bc

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    .line 189
    :cond_7b
    const/4 v0, 0x0

    goto :goto_15
.end method

.method lok()Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;
    .registers 3

    .prologue
    .line 127
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 128
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->programs:Ljava/util/List;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->programs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->programs:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->lok:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    :goto_1a
    return-object v0

    :cond_1b
    const/4 v0, 0x0

    goto :goto_1a
.end method

.method name()Ljava/lang/String;
    .registers 5

    .prologue
    .line 150
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 151
    const-string v0, "\u041c\u0443\u0437\u0438\u043a\u0430"

    const-string v1, "Music"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 156
    :cond_10
    :goto_10
    return-object v0

    .line 153
    :cond_11
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_79

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    move v1, v0

    .line 154
    :goto_26
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 155
    if-eqz v0, :cond_7c

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_7c

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 156
    :goto_46
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_10

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_10

    .line 153
    :cond_79
    const/4 v0, 0x0

    move v1, v0

    goto :goto_26

    .line 155
    :cond_7c
    const-string v0, "\u041c\u0443\u0437\u0438\u043a\u0430"

    const-string v2, "Music"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_46
.end method

.method nextOnPads(I)V
    .registers 6

    .prologue
    .line 724
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8
    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 725
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 726
    iget-boolean v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v3, :cond_8

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_8

    .line 727
    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->file(I)Ljava/lang/String;

    move-result-object v0

    iget v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-virtual {v2, v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->play(Ljava/lang/String;I)V

    goto :goto_8

    .line 730
    :cond_2d
    return-void
.end method

.method open(Landroid/net/Uri;)Landroid/media/MediaPlayer;
    .registers 4

    .prologue
    .line 616
    :try_start_0
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 617
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 618
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    invoke-virtual {v0, v1, p1}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 619
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    .line 620
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Done;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Done;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_19} :catch_1a

    .line 624
    :goto_19
    return-object v0

    .line 622
    :catch_1a
    move-exception v0

    .line 623
    const-string v1, "BluetensMusic.open"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 624
    const/4 v0, 0x0

    goto :goto_19
.end method

.method padLost(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 527
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 528
    return-void
.end method

.method playable()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;",
            ">;"
        }
    .end annotation

    .prologue
    .line 493
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 494
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_b
    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 495
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 496
    if-eqz v0, :cond_b

    iget-boolean v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    if-nez v3, :cond_b

    .line 497
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 500
    :cond_2d
    return-object v1
.end method

.method prepare()V
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 505
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->programs:Ljava/util/List;

    if-nez v0, :cond_c

    .line 523
    :cond_b
    :goto_b
    return-void

    .line 508
    :cond_c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_14
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_97

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 509
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 510
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4f

    invoke-virtual {v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->idle()Z

    move-result v1

    if-eqz v1, :cond_4f

    iget v1, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->bytes:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v1, v5, :cond_4f

    .line 511
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v1, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 513
    :cond_4f
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v5, 0x2

    if-ne v1, v5, :cond_14

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    invoke-virtual {v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->idle()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 516
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    invoke-interface {v1, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 517
    iput v2, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    move v1, v2

    .line 518
    :goto_7c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->bytes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_14

    .line 519
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->file(I)Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->bytes:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-virtual {v4, v5, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->upload(Ljava/lang/String;[B)V

    .line 518
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_7c

    .line 522
    :cond_97
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderInfo()V

    goto/16 :goto_b
.end method

.method queueNext()V
    .registers 4

    .prologue
    .line 644
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playable()Ljava/util/List;

    move-result-object v0

    .line 645
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v1, v1, 0x1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_12

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    if-nez v1, :cond_13

    .line 656
    :cond_12
    :goto_12
    return-void

    .line 648
    :cond_13
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v1, v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->open(Landroid/net/Uri;)Landroid/media/MediaPlayer;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Landroid/media/MediaPlayer;

    .line 649
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_12

    .line 651
    :try_start_29
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setNextMediaPlayer(Landroid/media/MediaPlayer;)V
    :try_end_30
    .catch Ljava/lang/Throwable; {:try_start_29 .. :try_end_30} :catch_31

    goto :goto_12

    .line 652
    :catch_31
    move-exception v0

    .line 653
    const-string v1, "BluetensMusic.next"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_12
.end method

.method ramp()V
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 749
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_8

    .line 771
    :cond_7
    :goto_7
    return-void

    .line 753
    :cond_8
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v1, v2

    :cond_11
    :goto_11
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_51

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 754
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 755
    iget-boolean v5, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v5, :cond_11

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    if-lez v5, :cond_11

    iget v5, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    iget v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    if-ge v5, v6, :cond_11

    .line 758
    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    iget v6, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    add-int/lit8 v6, v6, 0x2

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 759
    iput v5, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 760
    invoke-virtual {v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength(I)V

    .line 761
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->value:Landroid/widget/TextView;

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 762
    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    if-ge v5, v0, :cond_4f

    const/4 v0, 0x1

    :goto_4c
    or-int/2addr v0, v1

    move v1, v0

    .line 763
    goto :goto_11

    :cond_4f
    move v0, v2

    .line 762
    goto :goto_4c

    .line 764
    :cond_51
    if-eqz v1, :cond_6f

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padStartAt:J

    sub-long/2addr v0, v4

    const-wide/16 v4, 0xbb8

    cmp-long v0, v0, v4

    if-gez v0, :cond_6f

    .line 765
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    invoke-direct {v1, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v2, 0x96

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_7

    .line 767
    :cond_6f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_77
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 768
    iput v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    goto :goto_77
.end method

.method readNext()V
    .registers 5

    .prologue
    .line 398
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-eqz v0, :cond_5

    .line 410
    :cond_4
    :goto_4
    return-void

    .line 401
    :cond_5
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 402
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    .line 403
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 404
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    invoke-direct {v2, p0, v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;I)V

    const-string v0, "xems-bluetens-music"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 405
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 406
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_4
.end method

.method ready()Z
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 133
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->programs:Ljava/util/List;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->programs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 146
    :cond_d
    :goto_d
    return v2

    .line 137
    :cond_e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v1, v2

    :cond_17
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 138
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_17

    .line 141
    add-int/lit8 v1, v1, 0x1

    .line 142
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->bytes:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v0, v4, :cond_17

    goto :goto_d

    .line 146
    :cond_4d
    if-lez v1, :cond_d

    const/4 v2, 0x1

    goto :goto_d
.end method

.method rebuild()V
    .registers 12

    .prologue
    const/16 v10, 0xbb8

    const/4 v7, 0x0

    .line 460
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->programs:Ljava/util/List;

    .line 461
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->bytes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 462
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    .line 463
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 464
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move v6, v7

    .line 465
    :goto_1a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v6, v0, :cond_79

    .line 466
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 467
    if-nez v3, :cond_3a

    .line 489
    :cond_39
    :goto_39
    return-void

    .line 470
    :cond_3a
    iget-boolean v0, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    if-eqz v0, :cond_42

    .line 465
    :goto_3e
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_1a

    .line 473
    :cond_42
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_71

    new-instance v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;

    invoke-direct {v5, v10, v7, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;-><init>(III)V

    .line 475
    :goto_4d
    iget-object v0, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->db:[F

    iget-object v1, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->rhythm:[F

    iget-object v2, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->tone:[F

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->n:I

    iget v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->build([F[F[FIILcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v0

    .line 476
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->text:Ljava/lang/String;

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ascii(Ljava/lang/String;)[B

    move-result-object v1

    .line 477
    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 478
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->bytes:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 479
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->md5([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3e

    .line 474
    :cond_71
    new-instance v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;

    const/16 v0, 0x12c

    invoke-direct {v5, v7, v0, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;-><init>(III)V

    goto :goto_4d

    .line 481
    :cond_79
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_39

    .line 484
    iput-object v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->programs:Ljava/util/List;

    .line 485
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    .line 486
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    if-eqz v0, :cond_39

    .line 487
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->shown()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    goto :goto_39
.end method

.method releasePlayers()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    const/4 v1, 0x0

    .line 790
    const/4 v0, 0x2

    new-array v2, v0, [Landroid/media/MediaPlayer;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    aput-object v0, v2, v1

    const/4 v0, 0x1

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Landroid/media/MediaPlayer;

    aput-object v3, v2, v0

    .line 791
    array-length v3, v2

    move v0, v1

    :goto_10
    if-ge v0, v3, :cond_1c

    aget-object v4, v2, v0

    .line 792
    if-eqz v4, :cond_19

    .line 794
    :try_start_16
    invoke-virtual {v4}, Landroid/media/MediaPlayer;->release()V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_19} :catch_23

    .line 791
    :cond_19
    :goto_19
    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    .line 799
    :cond_1c
    iput-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    .line 800
    iput-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Landroid/media/MediaPlayer;

    .line 801
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 802
    return-void

    .line 795
    :catch_23
    move-exception v4

    goto :goto_19
.end method

.method renderInfo()V
    .registers 10

    .prologue
    const/4 v8, 0x2

    const/4 v2, 0x0

    .line 312
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    if-nez v0, :cond_7

    .line 352
    :cond_6
    :goto_6
    return-void

    .line 315
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    if-eqz v0, :cond_41

    .line 316
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    if-lez v0, :cond_bd

    const-string v0, "+"

    :goto_18
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u043c\u0441"

    const-string v4, " ms"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    if-nez v0, :cond_c1

    const-string v0, "\u0437\u0430\u0435\u0434\u043d\u043e"

    const-string v4, "together"

    invoke-static {v0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_3e
    invoke-virtual {v1, v3, v0}, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 319
    :cond_41
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->shown()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v1

    .line 321
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-eqz v0, :cond_d9

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->programs:Ljava/util/List;

    if-nez v0, :cond_d9

    .line 322
    const-string v0, "\u0421\u043b\u0443\u0448\u0430\u043c \u043f\u0435\u0441\u043d\u0438\u0442\u0435 \u0438 \u0433\u0438 \u043f\u0440\u0435\u0432\u0440\u044a\u0449\u0430\u043c \u0432 \u0438\u043c\u043f\u0443\u043b\u0441\u0438\u2026"

    const-string v1, "Listening and turning the songs into impulses\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 332
    :cond_55
    :goto_55
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 333
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prep:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    .line 334
    const-string v0, ""

    .line 335
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->programs:Ljava/util/List;

    if-eqz v1, :cond_137

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_137

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v1, :cond_137

    .line 338
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v1, v2

    move v3, v2

    :goto_7e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_133

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 339
    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    if-ne v5, v8, :cond_18d

    .line 340
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->bytes:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/2addr v1, v5

    .line 341
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v7, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_131

    .line 342
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->bytes:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_b9
    add-int/2addr v3, v0

    move v0, v1

    :goto_bb
    move v1, v0

    .line 344
    goto :goto_7e

    .line 316
    :cond_bd
    const-string v0, ""

    goto/16 :goto_18

    .line 317
    :cond_c1
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    if-lez v0, :cond_cf

    const-string v0, "\u0437\u0432\u0443\u043a\u044a\u0442 \u043f\u043e-\u043a\u044a\u0441\u043d\u043e"

    const-string v4, "sound later"

    invoke-static {v0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_3e

    :cond_cf
    const-string v0, "\u0437\u0432\u0443\u043a\u044a\u0442 \u043f\u043e-\u0440\u0430\u043d\u043e"

    const-string v4, "sound earlier"

    invoke-static {v0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_3e

    .line 323
    :cond_d9
    if-nez v1, :cond_df

    .line 324
    const-string v0, ""

    goto/16 :goto_55

    .line 326
    :cond_df
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v3, "\u25cf \u0431\u0430\u0441 %d   \u25cf \u0443\u0434\u0430\u0440\u0438 %d   \u25cf \u0432\u0438\u0441\u043e\u043a\u0438 %d   \u00b7 %d \u0432 \u043c\u0438\u043d\u0443\u0442\u0430"

    const-string v4, "\u25cf bass %d   \u25cf hits %d   \u25cf highs %d   \u00b7 %d a minute"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    iget v5, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    .line 327
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v2

    const/4 v5, 0x1

    iget v6, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    iget v5, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v8

    const/4 v5, 0x3

    iget v6, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->perMinute:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    .line 326
    invoke-static {v0, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 328
    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->coarse:I

    if-lez v1, :cond_55

    .line 329
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 \u043e\u043f\u0440\u043e\u0441\u0442\u0435\u043d\u0430, \u0437\u0430 \u0434\u0430 \u0441\u0435 \u043f\u043e\u0431\u0435\u0440\u0435"

    const-string v3, " \u00b7 simplified to fit the pad"

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_55

    :cond_131
    move v0, v2

    .line 342
    goto :goto_b9

    .line 345
    :cond_133
    if-nez v1, :cond_158

    const-string v0, ""

    .line 348
    :cond_137
    :goto_137
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prep:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 349
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prep:Landroid/widget/TextView;

    const-string v1, "\u2713"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_187

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    :goto_148
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 350
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prep:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_18a

    :goto_153
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_6

    .line 345
    :cond_158
    if-lt v3, v1, :cond_163

    const-string v0, "\u2713 \u041f\u0435\u0441\u043d\u0438\u0442\u0435 \u0441\u0430 \u0432\u044a\u0432 \u0432\u0441\u0438\u0447\u043a\u0438 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430"

    const-string v1, "\u2713 The songs are on every pad"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_137

    .line 346
    :cond_163
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0421\u043b\u0430\u0433\u0430\u043c \u043f\u0435\u0441\u043d\u0438\u0442\u0435 \u0432 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 \u00b7 "

    const-string v5, "Putting the songs on the pads \u00b7 "

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_137

    .line 349
    :cond_187
    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    goto :goto_148

    .line 350
    :cond_18a
    const/16 v2, 0x8

    goto :goto_153

    :cond_18d
    move v0, v1

    goto/16 :goto_bb
.end method

.method shown()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;
    .registers 4

    .prologue
    .line 305
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->programs:Ljava/util/List;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->programs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 306
    :cond_c
    const/4 v0, 0x0

    .line 308
    :goto_d
    return-object v0

    :cond_e
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->programs:Ljava/util/List;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_2b

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->programs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_24
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    goto :goto_d

    :cond_2b
    const/4 v0, 0x0

    goto :goto_24
.end method

.method songRow(Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;Z)Landroid/view/View;
    .registers 16

    .prologue
    const/high16 v11, 0x40e00000    # 7.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v12, 0x41200000    # 10.0f

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 271
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    iget-object v3, p1, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->uri:Landroid/net/Uri;

    invoke-interface {v0, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v6

    .line 272
    if-ltz v6, :cond_104

    move v5, v1

    .line 273
    :goto_13
    if-eqz p2, :cond_107

    if-eqz v5, :cond_107

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    if-ne v6, v0, :cond_107

    move v0, v1

    .line 274
    :goto_1c
    const v3, -0x1fb430

    .line 275
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v7, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v7}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 276
    const/16 v8, 0x10

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 277
    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    invoke-virtual {p0, v11}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v9

    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v10

    invoke-virtual {p0, v11}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v11

    invoke-virtual {v7, v8, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 278
    const/high16 v8, 0x41400000    # 12.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    int-to-float v8, v8

    .line 279
    if-eqz v0, :cond_10a

    const/16 v0, 0x40

    invoke-static {v3, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v0

    const/high16 v9, 0x40000000    # 2.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v9

    invoke-static {v0, v8, v3, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    :goto_58
    invoke-static {v0, v3, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 282
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 283
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;

    invoke-direct {v0, p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;)V

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 284
    invoke-static {v7}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 285
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    if-eqz v5, :cond_12a

    add-int/lit8 v0, v6, 0x1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_79
    const/high16 v6, 0x41500000    # 13.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->ON_ACCENT:I

    invoke-static {v8, v0, v6, v9, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 286
    const/16 v0, 0x11

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 287
    if-eqz v5, :cond_12e

    move v0, v3

    :goto_89
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v0, v3, v2, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 288
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    const/high16 v8, 0x41c00000    # 24.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    invoke-direct {v0, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 289
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    iget-object v6, p1, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->name:Ljava/lang/String;

    const/high16 v8, 0x41700000    # 15.0f

    if-eqz v5, :cond_136

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    :goto_b7
    invoke-static {v3, v6, v8, v0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 290
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 291
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 292
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v3, v2, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 293
    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 294
    invoke-virtual {v7, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    iget-object v3, p1, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->uri:Landroid/net/Uri;

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 296
    if-nez v5, :cond_13a

    const-string v1, ""

    .line 298
    :goto_e4
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/high16 v6, 0x41480000    # 12.5f

    if-eqz v0, :cond_173

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    if-eqz v0, :cond_173

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->DANGER:I

    :goto_f2
    invoke-static {v3, v1, v6, v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 299
    if-eqz p2, :cond_177

    if-nez v5, :cond_177

    const v0, 0x3ecccccd    # 0.4f

    :goto_100
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 300
    return-object v7

    :cond_104
    move v5, v2

    .line 272
    goto/16 :goto_13

    :cond_107
    move v0, v2

    .line 273
    goto/16 :goto_1c

    .line 280
    :cond_10a
    if-eqz v5, :cond_124

    const/16 v0, 0x1e

    invoke-static {v3, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v0

    const/16 v9, 0x99

    invoke-static {v3, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v9

    const/high16 v10, 0x3fc00000    # 1.5f

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v10

    invoke-static {v0, v8, v9, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto/16 :goto_58

    .line 281
    :cond_124
    invoke-static {v2, v8, v2, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto/16 :goto_58

    .line 285
    :cond_12a
    const-string v0, "\u266a"

    goto/16 :goto_79

    .line 287
    :cond_12e
    const/16 v0, 0x44

    invoke-static {v3, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v0

    goto/16 :goto_89

    .line 289
    :cond_136
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    goto/16 :goto_b7

    .line 296
    :cond_13a
    if-eqz v0, :cond_146

    iget-object v3, p1, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->uri:Landroid/net/Uri;

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    invoke-virtual {v3, v6}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_149

    :cond_146
    const-string v1, "\u2026"

    goto :goto_e4

    :cond_149
    iget-boolean v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    if-eqz v3, :cond_150

    const-string v1, "\u2717"

    goto :goto_e4

    .line 297
    :cond_150
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v6, "%d:%02d"

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/Object;

    iget v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->n:I

    div-int/lit16 v9, v9, 0xbb8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v2

    iget v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->n:I

    div-int/lit8 v9, v9, 0x32

    rem-int/lit8 v9, v9, 0x3c

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v1

    invoke-static {v3, v6, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_e4

    .line 298
    :cond_173
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    goto/16 :goto_f2

    :cond_177
    move v0, v4

    .line 299
    goto :goto_100
.end method

.method startAudio(I)V
    .registers 5

    .prologue
    .line 629
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_b

    .line 640
    :cond_a
    :goto_a
    return-void

    .line 633
    :cond_b
    :try_start_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    neg-int v2, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 634
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 635
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 636
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->queueNext()V
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_21} :catch_22

    goto :goto_a

    .line 637
    :catch_22
    move-exception v0

    .line 638
    const-string v1, "BluetensMusic.start"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_a
.end method

.method started()V
    .registers 10

    .prologue
    const/4 v4, 0x1

    const/4 v2, 0x0

    .line 582
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padStartAt:J

    .line 583
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    .line 584
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padSong:I

    .line 585
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 586
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 587
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    add-int/lit8 v5, v0, 0x1

    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 589
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v1, v2

    :goto_22
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_70

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 590
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "music_str_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v8, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v7, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 591
    if-le v3, v4, :cond_6c

    int-to-float v3, v3

    const v7, 0x3f333333    # 0.7f

    mul-float/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 592
    :goto_5a
    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    if-lez v7, :cond_64

    .line 593
    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    invoke-static {v3, v7}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 595
    :cond_64
    iput v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    .line 596
    if-le v3, v4, :cond_6e

    move v0, v4

    :goto_69
    or-int/2addr v0, v1

    move v1, v0

    .line 597
    goto :goto_22

    :cond_6c
    move v3, v2

    .line 591
    goto :goto_5a

    :cond_6e
    move v0, v2

    .line 596
    goto :goto_69

    .line 598
    :cond_70
    if-eqz v1, :cond_7e

    .line 599
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;

    invoke-direct {v1, p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v6, 0xfa

    invoke-virtual {v0, v1, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 601
    :cond_7e
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playable()Ljava/util/List;

    move-result-object v0

    .line 602
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_89

    .line 612
    :cond_88
    :goto_88
    return-void

    .line 605
    :cond_89
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->open(Landroid/net/Uri;)Landroid/media/MediaPlayer;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    .line 606
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    add-int/lit16 v0, v0, 0xb40

    .line 607
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;

    invoke-direct {v3, p0, v5, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-long v6, v0

    invoke-virtual {v1, v3, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 608
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;

    invoke-direct {v1, p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 609
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    if-eqz v0, :cond_88

    .line 610
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->shown()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    goto :goto_88
.end method

.method stopped()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 733
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 734
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_11
    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 735
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x1

    if-le v1, v3, :cond_11

    .line 736
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "music_str_"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {v3, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_11

    .line 739
    :cond_5b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 740
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->releasePlayers()V

    .line 741
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    .line 742
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padSong:I

    .line 743
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    if-eqz v0, :cond_74

    .line 744
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->shown()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 746
    :cond_74
    return-void
.end method

.method syncChange(I)V
    .registers 7

    .prologue
    .line 774
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    .line 775
    const/16 v1, -0x258

    const/16 v2, 0x258

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    mul-int/lit8 v4, p1, 0x14

    add-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    .line 776
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    if-ne v1, v0, :cond_1a

    .line 787
    :goto_19
    return-void

    .line 779
    :cond_1a
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "music_sync"

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 780
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v1, :cond_49

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_49

    .line 782
    :try_start_33
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v3

    iget v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    sub-int v0, v4, v0

    sub-int v0, v3, v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->seekTo(I)V
    :try_end_49
    .catch Ljava/lang/Throwable; {:try_start_33 .. :try_end_49} :catch_4d

    .line 786
    :cond_49
    :goto_49
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderInfo()V

    goto :goto_19

    .line 783
    :catch_4d
    move-exception v0

    goto :goto_49
.end method

.method toggle(Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;)V
    .registers 5

    .prologue
    .line 357
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_7

    .line 373
    :goto_6
    return-void

    .line 360
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    iget-object v1, p1, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->uri:Landroid/net/Uri;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_34

    .line 361
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_2d

    .line 362
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u0414\u043e 10 \u043f\u0435\u0441\u043d\u0438 \u0432 \u043f\u043b\u0435\u0439\u043b\u0438\u0441\u0442\u0430."

    const-string v2, "Up to 10 songs."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 363
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_6

    .line 366
    :cond_2d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    iget-object v1, p1, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->uri:Landroid/net/Uri;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 368
    :cond_34
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    iget-object v1, p1, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->uri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 369
    if-eqz v0, :cond_48

    .line 370
    iget-object v1, p1, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->name:Ljava/lang/String;

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 372
    :cond_48
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_6
.end method

.method totalMs()J
    .registers 6

    .prologue
    .line 161
    const-wide/16 v0, 0x0

    .line 162
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->programs:Ljava/util/List;

    if-eqz v2, :cond_25

    .line 163
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->programs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-wide v2, v0

    :goto_d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    .line 164
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    add-int/2addr v0, v1

    int-to-long v0, v0

    add-long/2addr v0, v2

    move-wide v2, v0

    .line 165
    goto :goto_d

    .line 166
    :cond_22
    const-wide/16 v0, 0xbb8

    add-long/2addr v0, v2

    .line 168
    :cond_25
    return-wide v0
.end method

.method uploadLeft()I
    .registers 10

    .prologue
    const/4 v3, 0x0

    .line 194
    .line 195
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->bytes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v2, v3

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 196
    array-length v0, v0

    add-int/2addr v0, v2

    move v2, v0

    .line 197
    goto :goto_8

    .line 199
    :cond_18
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move v4, v3

    :goto_21
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_57

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    move v5, v3

    move v6, v3

    .line 201
    :goto_2f
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->bytes:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    invoke-static {v1, v8}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-ge v5, v1, :cond_4f

    .line 202
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->bytes:Ljava/util/List;

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    array-length v1, v1

    add-int/2addr v6, v1

    .line 201
    add-int/lit8 v1, v5, 0x1

    move v5, v1

    goto :goto_2f

    .line 204
    :cond_4f
    sub-int v0, v2, v6

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v4, v0

    .line 205
    goto :goto_21

    .line 206
    :cond_57
    return v4
.end method

.method watch()V
    .registers 13

    .prologue
    const-wide/16 v10, 0x28

    .line 687
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_9

    .line 721
    :goto_8
    return-void

    .line 690
    :cond_9
    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 691
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 692
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_17
    :goto_17
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_57

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 693
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v1, :cond_17

    .line 694
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 695
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v7, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    if-eqz v1, :cond_55

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_43
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v6, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_17

    :cond_55
    const/4 v1, 0x0

    goto :goto_43

    .line 698
    :cond_57
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v0, :cond_ae

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_ae

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padSong:I

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    if-ne v0, v1, :cond_ae

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padSong:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playable()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_ae

    .line 700
    :try_start_73
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-long v0, v0

    .line 701
    add-long/2addr v0, v4

    const-wide/16 v6, 0x78

    add-long/2addr v0, v6

    .line 702
    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    int-to-long v6, v3

    sub-long/2addr v0, v6

    const-wide/16 v6, 0x12c

    sub-long/2addr v0, v6

    sub-long/2addr v0, v10

    .line 703
    sub-long v6, v0, v4

    const-wide/16 v8, 0x50

    cmp-long v3, v6, v8

    if-gtz v3, :cond_ae

    .line 704
    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padSong:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padSong:I

    .line 705
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$NextOnPads;

    iget v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padSong:I

    invoke-direct {v6, p0, v2, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$NextOnPads;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    const-wide/16 v8, 0x0

    sub-long/2addr v0, v4

    invoke-static {v8, v9, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {v3, v6, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_ae
    .catch Ljava/lang/Throwable; {:try_start_73 .. :try_end_ae} :catch_e6

    .line 710
    :cond_ae
    :goto_ae
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    if-eqz v0, :cond_d8

    .line 711
    const/4 v0, 0x0

    .line 713
    :try_start_b3
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v1, :cond_d3

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_d3

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v1

    if-lez v1, :cond_d3

    .line 714
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->getDuration()I
    :try_end_cf
    .catch Ljava/lang/Throwable; {:try_start_b3 .. :try_end_cf} :catch_e4

    move-result v0

    int-to-float v0, v0

    div-float v0, v1, v0

    .line 718
    :cond_d3
    :goto_d3
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head(F)V

    .line 720
    :cond_d8
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;

    invoke-direct {v1, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    invoke-virtual {v0, v1, v10, v11}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_8

    .line 716
    :catch_e4
    move-exception v1

    goto :goto_d3

    .line 707
    :catch_e6
    move-exception v0

    goto :goto_ae
.end method
