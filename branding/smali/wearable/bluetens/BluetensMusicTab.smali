.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;
.super Ljava/lang/Object;
.source "BluetensMusicTab.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeEvents;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Source;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtAdd;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Add;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Settings;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$More;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Select;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnSound;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnStop;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Seek;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Feel;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Sync;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Close;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$MoreItem;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtTyped;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Title;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Titled;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileFor;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ReadFile;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileRead;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Added;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$NextOnPads;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Resumed;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Clear;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FromFile;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Learn;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtForget;
    }
.end annotation


# static fields
.field static final AUDIO_LATENCY_MS:I = 0x78

.field static final BLE_MS:I = 0x28

.field static final MAX_FILES:I = 0x1e

.field static final MAX_SONGS:I = 0xa

.field static final PART_MS:I = 0x1d4c0

.field static final PRE_MS:I = 0x12c

.field static final RAMP_SHARE:F = 0.7f

.field static final RESUME:Ljava/lang/String; = "XMRS"

.field static final SYNC_MAX_MS:I = 0x258

.field static final SYNC_STEP_MS:I = 0x14

.field static final TAIL_MS:I = 0xbb8

.field static final TAIL_NEXT_MS:I = 0x4e20

.field static final UPLOAD_BPS:I = 0x2bc


# instance fields
.field final app:Landroid/content/Context;

.field autoPaused:Z

.field buildToken:I

.field building:Z

.field chained:Z

.field clockText:Landroid/widget/TextView;

.field cut:Z

.field feel:I

.field learnSilent:Z

.field learnText:Landroid/widget/TextView;

.field learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

.field learnWaiting:Z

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

.field final maps:Ljava/io/File;

.field nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

.field now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

.field order:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;",
            ">;"
        }
    .end annotation
.end field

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

.field padPart:I

.field padStartAt:J

.field parts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;",
            ">;"
        }
    .end annotation
.end field

.field final pauseStr:Ljava/util/Map;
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

.field paused:Z

.field pausedAt:J

.field pausedPos:I

.field pendingPart:I

.field player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

.field playing:Z

.field final prefs:Landroid/content/SharedPreferences;

.field prep:Landroid/widget/TextView;

.field reading:Landroid/net/Uri;

.field readyRow:Landroid/widget/LinearLayout;

.field resumeArmed:Z

.field resuming:Z

.field selected:I

.field settingsDialog:Landroid/app/Dialog;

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

.field final thumbs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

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

.field tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

.field final v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

.field final video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

.field final ytItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;)V
    .registers 12

    .prologue
    const/4 v9, 0x2

    const/4 v8, 0x1

    const/4 v2, 0x0

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    .line 102
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    .line 104
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    .line 105
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    .line 106
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    .line 107
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    .line 112
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    .line 113
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    .line 126
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingPart:I

    .line 127
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    .line 135
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pauseStr:Ljava/util/Map;

    .line 139
    iput-boolean v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    .line 151
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->thumbs:Ljava/util/Map;

    .line 155
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    .line 156
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    .line 157
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->prefs:Landroid/content/SharedPreferences;

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    .line 158
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v3, "xems_bluetens_maps"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    .line 159
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    .line 160
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "music_feel"

    invoke-interface {v0, v1, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    .line 161
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "music_sync"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    .line 162
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "music_list"

    const-string v3, ""

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    move v0, v2

    :goto_a3
    if-ge v0, v3, :cond_c3

    aget-object v4, v1, v0

    .line 163
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_c0

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    const/16 v6, 0xa

    if-ge v5, v6, :cond_c0

    .line 164
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 162
    :cond_c0
    add-int/lit8 v0, v0, 0x1

    goto :goto_a3

    .line 167
    :cond_c3
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "yt_items"

    const-string v3, ""

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v1, v2

    :goto_d5
    if-ge v1, v4, :cond_102

    aget-object v0, v3, v1

    .line 168
    const-string v5, "\t"

    invoke-virtual {v0, v5, v9}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 169
    aget-object v5, v0, v2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0xb

    if-ne v5, v6, :cond_fb

    .line 170
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    new-array v6, v9, [Ljava/lang/String;

    aget-object v7, v0, v2

    aput-object v7, v6, v2

    array-length v7, v0

    if-le v7, v8, :cond_ff

    aget-object v0, v0, v8

    :goto_f6
    aput-object v0, v6, v8

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 167
    :cond_fb
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_d5

    .line 170
    :cond_ff
    const-string v0, ""

    goto :goto_f6

    .line 173
    :cond_102
    return-void
.end method

.method static build(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILjava/util/List;I)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;",
            "I",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;",
            ">;I)V"
        }
    .end annotation

    .prologue
    .line 1500
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 1501
    const/4 v1, 0x0

    .line 1503
    const/4 v0, 0x0

    move v6, v0

    :goto_8
    :try_start_8
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v6, v0, :cond_99

    if-nez v1, :cond_99

    .line 1504
    invoke-interface {p2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    .line 1505
    invoke-virtual {v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v4

    .line 1506
    const/4 v3, 0x0

    move v5, v3

    .line 1507
    :goto_1e
    if-ge v5, v4, :cond_a4

    .line 1508
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    const/16 v2, 0x1e

    if-lt v0, v2, :cond_2e

    .line 1509
    const/4 v0, 0x1

    .line 1503
    :goto_29
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    move v1, v0

    goto :goto_8

    .line 1512
    :cond_2e
    const v0, 0x1d4c0

    add-int/2addr v0, v5

    add-int/lit16 v2, v4, -0x4e20

    if-lt v0, v2, :cond_74

    move v3, v4

    .line 1513
    :goto_37
    if-ge v3, v4, :cond_7a

    const/16 v0, 0xbb8

    move v2, v0

    .line 1514
    :goto_3c
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8a

    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;

    const/16 v9, 0xbb8

    const/4 v10, 0x0

    invoke-direct {v0, v9, v10, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;-><init>(III)V

    .line 1516
    :goto_4a
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;-><init>()V

    .line 1517
    iput v6, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    .line 1518
    iput v5, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->fromMs:I

    .line 1519
    iput v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->toMs:I

    .line 1520
    invoke-static {v8, v5, v3, p3, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->part(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;IIILcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v0

    iput-object v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    .line 1521
    iget-object v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->text:Ljava/lang/String;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ascii(Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->bytes:[B

    .line 1522
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->file(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    .line 1523
    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v5, v3

    .line 1525
    goto :goto_1e

    .line 1512
    :cond_74
    const v0, 0x1d4c0

    add-int/2addr v0, v5

    move v3, v0

    goto :goto_37

    .line 1513
    :cond_7a
    add-int/lit8 v0, v6, 0x1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_86

    const/16 v0, 0x4e20

    move v2, v0

    goto :goto_3c

    :cond_86
    const/16 v0, 0xbb8

    move v2, v0

    goto :goto_3c

    .line 1515
    :cond_8a
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;

    const/4 v9, 0x0

    const/16 v10, 0x12c

    invoke-direct {v0, v9, v10, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;-><init>(III)V
    :try_end_92
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_92} :catch_93

    goto :goto_4a

    .line 1527
    :catch_93
    move-exception v0

    .line 1528
    const-string v2, "BluetensMusic.build"

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1530
    :cond_99
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;

    invoke-direct {v2, p0, p1, v7, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILjava/util/List;Z)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1531
    return-void

    :cond_a4
    move v0, v1

    goto :goto_29
.end method

.method static file(I)Ljava/lang/String;
    .registers 6

    .prologue
    .line 184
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

.method static hasVideo(Landroid/content/Context;Landroid/net/Uri;)Z
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 1436
    new-instance v2, Landroid/media/MediaExtractor;

    invoke-direct {v2}, Landroid/media/MediaExtractor;-><init>()V

    .line 1438
    const/4 v1, 0x0

    :try_start_7
    invoke-virtual {v2, p0, p1, v1}, Landroid/media/MediaExtractor;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V

    move v1, v0

    .line 1439
    :goto_b
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v3

    if-ge v1, v3, :cond_2d

    .line 1440
    invoke-virtual {v2, v1}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v3

    const-string v4, "mime"

    invoke-virtual {v3, v4}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1441
    if-eqz v3, :cond_2a

    const-string v4, "video/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_22} :catch_31
    .catchall {:try_start_7 .. :try_end_22} :catchall_36

    move-result v3

    if-eqz v3, :cond_2a

    .line 1442
    const/4 v0, 0x1

    .line 1447
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    .line 1449
    :goto_29
    return v0

    .line 1439
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 1447
    :cond_2d
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    goto :goto_29

    .line 1445
    :catch_31
    move-exception v1

    .line 1447
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    goto :goto_29

    :catchall_36
    move-exception v0

    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    .line 1448
    throw v0
.end method

.method static loadThumb(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Landroid/widget/ImageView;)V
    .registers 10

    .prologue
    .line 800
    const/4 v1, 0x0

    .line 801
    new-instance v2, Ljava/io/File;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "thumb_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".jpg"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 803
    :try_start_21
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_85

    .line 804
    new-instance v0, Ljava/net/URL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "https://i.ytimg.com/vi/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/mqdefault.jpg"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 805
    const/16 v3, 0x1770

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 806
    const/16 v3, 0x1770

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 807
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 808
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 809
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 810
    const/16 v4, 0x2000

    new-array v4, v4, [B

    .line 812
    :goto_67
    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_7f

    .line 813
    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_71
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_71} :catch_72

    goto :goto_67

    .line 819
    :catch_72
    move-exception v0

    move-object v0, v1

    .line 821
    :goto_74
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;

    invoke-direct {v2, p0, p1, p2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 822
    return-void

    .line 815
    :cond_7f
    :try_start_7f
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 816
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 818
    :cond_85
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;
    :try_end_8c
    .catch Ljava/lang/Throwable; {:try_start_7f .. :try_end_8c} :catch_72

    move-result-object v0

    goto :goto_74
.end method

.method static readFile(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Landroid/net/Uri;)V
    .registers 6

    .prologue
    .line 1297
    const/4 v0, 0x0

    .line 1299
    :try_start_1
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    invoke-static {v1, p2}, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine;->buildEnvelope(Landroid/content/Context;Landroid/net/Uri;)Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_6} :catch_12

    move-result-object v0

    .line 1303
    :goto_7
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileRead;

    invoke-direct {v2, p0, p1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileRead;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1304
    return-void

    .line 1300
    :catch_12
    move-exception v1

    .line 1301
    const-string v2, "BluetensMusic.readFile"

    invoke-static {v2, v1}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_7
.end method

.method static title(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 1106
    const-string v1, ""

    .line 1108
    :try_start_2
    new-instance v0, Ljava/net/URL;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://www.youtube.com/oembed?format=json&url=https%3A%2F%2Fwww.youtube.com%2Fwatch%3Fv%3D"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1109
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 1110
    const/16 v2, 0x1770

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1111
    const/16 v2, 0x1770

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1112
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 1113
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1114
    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 1116
    :goto_37
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_4f

    .line 1117
    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_41} :catch_42

    goto :goto_37

    .line 1121
    :catch_42
    move-exception v0

    move-object v0, v1

    .line 1123
    :goto_44
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Titled;

    invoke-direct {v2, p0, p1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Titled;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1124
    return-void

    .line 1119
    :cond_4f
    :try_start_4f
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 1120
    new-instance v0, Lorg/json/JSONObject;

    const-string v3, "UTF-8"

    invoke-virtual {v2, v3}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "title"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_64
    .catch Ljava/lang/Throwable; {:try_start_4f .. :try_end_64} :catch_42

    move-result-object v0

    goto :goto_44
.end method

.method static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 176
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static work(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;Ljava/lang/String;)V
    .registers 19

    .prologue
    .line 1394
    new-instance v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    invoke-direct {v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;-><init>()V

    .line 1395
    move-object/from16 v0, p1

    iput-object v0, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    .line 1396
    move-object/from16 v0, p2

    iput-object v0, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 1397
    const-string v2, "yt"

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    .line 1398
    if-eqz v10, :cond_1f

    .line 1399
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    .line 1402
    :cond_1f
    :try_start_1f
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1403
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->load(Ljava/io/File;Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;

    move-result-object v2

    .line 1404
    if-nez v10, :cond_3d

    .line 1405
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    move-object/from16 v0, p1

    invoke-static {v4, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->hasVideo(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v4

    iput-boolean v4, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    .line 1407
    :cond_3d
    if-eqz v2, :cond_5c

    .line 1408
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->db:[F

    iget-object v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->rhythm:[F

    iget-object v5, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->tone:[F

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->n:I

    invoke-static {v3, v4, v5, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->analyse([F[F[FI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    move-result-object v2

    iput-object v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;
    :try_end_4d
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_4d} :catch_ba

    .line 1432
    :cond_4d
    :goto_4d
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;

    move-object/from16 v0, p0

    invoke-direct {v3, v0, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1433
    return-void

    .line 1409
    :cond_5c
    if-nez v10, :cond_4d

    .line 1410
    :try_start_5e
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    move-object/from16 v0, p1

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine;->buildEnvelope(Landroid/content/Context;Landroid/net/Uri;)Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;

    move-result-object v11

    .line 1411
    if-eqz v11, :cond_c6

    iget v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    const/4 v4, 0x1

    if-le v2, v4, :cond_c6

    .line 1412
    iget v8, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    .line 1413
    new-array v5, v8, [F

    .line 1414
    new-array v6, v8, [F

    .line 1415
    new-array v7, v8, [F

    .line 1416
    const/4 v2, 0x0

    move v4, v2

    :goto_79
    if-ge v4, v8, :cond_aa

    .line 1417
    iget-object v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->loudRms:[F

    aget v2, v2, v4

    float-to-double v12, v2

    .line 1418
    const-wide/16 v14, 0x0

    cmpl-double v2, v12, v14

    if-lez v2, :cond_a4

    const-wide/high16 v14, 0x4034000000000000L    # 20.0

    invoke-static {v12, v13}, Ljava/lang/Math;->log10(D)D

    move-result-wide v12

    mul-double/2addr v12, v14

    double-to-float v2, v12

    :goto_8e
    aput v2, v5, v4

    .line 1419
    iget-object v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->rhythm:[F

    aget v2, v2, v4

    aput v2, v6, v4

    .line 1420
    iget-object v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    if-eqz v2, :cond_a7

    iget-object v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    aget v2, v2, v4

    :goto_9e
    aput v2, v7, v4

    .line 1416
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_79

    .line 1418
    :cond_a4
    const/high16 v2, -0x3d380000    # -100.0f

    goto :goto_8e

    .line 1420
    :cond_a7
    const/high16 v2, 0x3f000000    # 0.5f

    goto :goto_9e

    .line 1422
    :cond_aa
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    move-object/from16 v4, p2

    invoke-static/range {v2 .. v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->save(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;[F[F[FI)V

    .line 1423
    invoke-static {v5, v6, v7, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->analyse([F[F[FI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    move-result-object v2

    iput-object v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;
    :try_end_b9
    .catch Ljava/lang/Throwable; {:try_start_5e .. :try_end_b9} :catch_ba

    goto :goto_4d

    .line 1428
    :catch_ba
    move-exception v2

    .line 1429
    const-string v3, "BluetensMusic.analyse"

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1430
    if-nez v10, :cond_ca

    const/4 v2, 0x1

    :goto_c3
    iput-boolean v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    goto :goto_4d

    .line 1425
    :cond_c6
    const/4 v2, 0x1

    :try_start_c7
    iput-boolean v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z
    :try_end_c9
    .catch Ljava/lang/Throwable; {:try_start_c7 .. :try_end_c9} :catch_ba

    goto :goto_4d

    .line 1430
    :cond_ca
    const/4 v2, 0x0

    goto :goto_c3
.end method

.method static ytUri(Ljava/lang/String;)Landroid/net/Uri;
    .registers 3

    .prologue
    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "yt:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method add()V
    .registers 3

    .prologue
    .line 1599
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_7

    .line 1603
    :goto_6
    return-void

    .line 1602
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
    .line 1606
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_7

    .line 1617
    :goto_6
    return-void

    .line 1609
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/dialog/MusicPlaylistStorage;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    .line 1610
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

    .line 1611
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1612
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_6

    .line 1615
    :cond_2e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1616
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_6
.end method

.method analysed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V
    .registers 4

    .prologue
    .line 1453
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_7

    .line 1470
    :goto_6
    return-void

    .line 1456
    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 1457
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_22

    .line 1458
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4b

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_20
    iput-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 1460
    :cond_22
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1461
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 1462
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 1463
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-nez v0, :cond_3a

    .line 1464
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->autoLearn()V

    .line 1466
    :cond_3a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_45

    .line 1467
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1469
    :cond_45
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_6

    .line 1458
    :cond_4b
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nameOf(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    goto :goto_20
.end method

.method autoLearn()V
    .registers 4

    .prologue
    .line 928
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->consent:Z

    if-eqz v0, :cond_1b

    .line 938
    :cond_1a
    :goto_1a
    return-void

    .line 931
    :cond_1b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_21
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 932
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 933
    if-eqz v0, :cond_21

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_21

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-nez v2, :cond_21

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    if-nez v2, :cond_21

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->learnFail:Z

    if-nez v2, :cond_21

    .line 934
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learn(Ljava/lang/String;)V

    goto :goto_1a
.end method

.method built(ILjava/util/List;Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;",
            ">;Z)V"
        }
    .end annotation

    .prologue
    .line 1534
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    if-ne p1, v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_b

    .line 1552
    :cond_a
    :goto_a
    return-void

    .line 1537
    :cond_b
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    .line 1538
    iput-boolean p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->cut:Z

    .line 1539
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    .line 1542
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1543
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 1544
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->bytes:[B

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->md5([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1f

    .line 1546
    :cond_35
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    .line 1547
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    .line 1548
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_48

    .line 1549
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1551
    :cond_48
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_a
.end method

.method canPause()Z
    .registers 2

    .prologue
    .line 252
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_18

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resuming:Z

    if-nez v0, :cond_18

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingPart:I

    if-gez v0, :cond_18

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-nez v0, :cond_16

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_18

    :cond_16
    const/4 v0, 0x1

    :goto_17
    return v0

    :cond_18
    const/4 v0, 0x0

    goto :goto_17
.end method

.method cardLp(I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 5

    .prologue
    .line 459
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x43380000    # 184.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 460
    if-lez p1, :cond_16

    .line 461
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 463
    :cond_16
    return-object v0
.end method

.method changed()V
    .registers 5

    .prologue
    .line 1350
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1351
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

    .line 1352
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_b

    .line 1354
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

    .line 1355
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 1356
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 1357
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->finished:Z

    .line 1358
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1359
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1360
    return-void
.end method

.method clear()V
    .registers 2

    .prologue
    .line 1342
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_7

    .line 1347
    :goto_6
    return-void

    .line 1345
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1346
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_6
.end method

.method close()V
    .registers 2

    .prologue
    .line 2088
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stopped()V

    .line 2089
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_f

    .line 2090
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->destroy()V

    .line 2091
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    .line 2093
    :cond_f
    return-void
.end method

.method completed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;)V
    .registers 7

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 1726
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eq p1, v0, :cond_7

    .line 1760
    :goto_6
    return-void

    .line 1729
    :cond_7
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->chained:Z

    .line 1730
    instance-of v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-eqz v0, :cond_2d

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v0, v0, 0x1

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_2d

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v2, v2, 0x1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_30

    .line 1731
    :cond_2d
    invoke-virtual {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->release()V

    .line 1733
    :cond_30
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    .line 1734
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_45

    .line 1735
    iput-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 1736
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    goto :goto_6

    .line 1739
    :cond_45
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_58

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 1740
    :goto_4b
    iput-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 1741
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->chained:Z

    .line 1742
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 1743
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-nez v0, :cond_67

    .line 1744
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    goto :goto_6

    .line 1739
    :cond_58
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->open(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    move-result-object v0

    goto :goto_4b

    .line 1747
    :cond_67
    if-eqz v1, :cond_77

    .line 1748
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->queueNext()V

    .line 1758
    :cond_6c
    :goto_6c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1759
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_6

    .line 1750
    :cond_77
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 1751
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->surfaceChanged()V

    .line 1752
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->firstPart(I)I

    move-result v0

    .line 1753
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padPart:I

    if-le v0, v1, :cond_9b

    :goto_86
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingPart:I

    .line 1754
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingPart:I

    if-gez v0, :cond_6c

    .line 1755
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    invoke-direct {v1, p0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_6c

    .line 1753
    :cond_9b
    const/4 v0, -0x1

    goto :goto_86
.end method

.method current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 228
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    const/4 v0, 0x0

    :goto_a
    return-object v0

    :cond_b
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v3, v0, -0x1

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_2c

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    :goto_1d
    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    goto :goto_a

    :cond_2c
    move v0, v1

    goto :goto_1d
.end method

.method dp(F)I
    .registers 3

    .prologue
    .line 180
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method feel(I)V
    .registers 4

    .prologue
    .line 1588
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    if-ne p1, v0, :cond_b

    .line 1596
    :cond_a
    :goto_a
    return-void

    .line 1591
    :cond_b
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    .line 1592
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "music_feel"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1593
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 1594
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1595
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_a
.end method

.method fileFor(Ljava/lang/String;Landroid/net/Uri;)V
    .registers 7

    .prologue
    .line 1281
    if-eqz p2, :cond_8

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_9

    .line 1294
    :cond_8
    :goto_8
    return-void

    .line 1284
    :cond_9
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1285
    if-eqz v0, :cond_8

    .line 1288
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 1289
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v2, "\u0427\u0435\u0442\u0430 \u0444\u0430\u0439\u043b\u0430 \u043d\u0430 \u043a\u043b\u0438\u043f\u0430\u2026"

    const-string v3, "Reading the clip\'s file\u2026"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1290
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1291
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ReadFile;

    invoke-direct {v2, p0, v0, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ReadFile;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Landroid/net/Uri;)V

    const-string v0, "xems-bluetens-file"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1292
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1293
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_8
.end method

.method fileRead(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;)V
    .registers 6

    .prologue
    .line 1307
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 1308
    if-eqz p2, :cond_b

    iget v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    const/16 v1, 0x32

    if-ge v0, v1, :cond_25

    .line 1309
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u0424\u0430\u0439\u043b\u044a\u0442 \u043d\u0435 \u0441\u0435 \u0447\u0435\u0442\u0435 \u2014 \u0438\u0437\u0431\u0435\u0440\u0438 \u0434\u0440\u0443\u0433."

    const-string v2, "That file cannot be read."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1315
    :goto_17
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 1316
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1317
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1318
    return-void

    .line 1311
    :cond_25
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->store(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V

    .line 1312
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u2713 \u041a\u0430\u0440\u0442\u0430\u0442\u0430 \u0435 \u0433\u043e\u0442\u043e\u0432\u0430 \u2014 \u043a\u043b\u0438\u043f\u044a\u0442 \u0449\u0435 \u0432\u044a\u0440\u0432\u0438 \u043e\u0442 YouTube."

    const-string v2, "\u2713 The map is ready \u2014 the clip plays from YouTube."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1313
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    goto :goto_17
.end method

.method fillPage(Landroid/widget/LinearLayout;)V
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 332
    if-nez p1, :cond_4

    .line 351
    :goto_3
    return-void

    .line 335
    :cond_4
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 336
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    .line 337
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prep:Landroid/widget/TextView;

    .line 338
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    .line 339
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    .line 340
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    .line 341
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 342
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 343
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/dialog/MusicPlaylistStorage;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    .line 344
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_2f

    .line 345
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->runLayout(Landroid/widget/LinearLayout;)V

    .line 349
    :goto_28
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderInfo()V

    .line 350
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->headNow()V

    goto :goto_3

    .line 347
    :cond_2f
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prepLayout(Landroid/widget/LinearLayout;)V

    goto :goto_28
.end method

.method finishPaused()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 2005
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 2006
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resuming:Z

    .line 2007
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    .line 2008
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->finished:Z

    .line 2009
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stopped()V

    .line 2010
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 2011
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillMinutes()V

    .line 2012
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 2013
    return-void
.end method

.method firstPart(I)I
    .registers 4

    .prologue
    .line 1716
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_1f

    .line 1717
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    if-ne v0, p1, :cond_1b

    .line 1721
    :goto_1a
    return v1

    .line 1716
    :cond_1b
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    .line 1721
    :cond_1f
    const/4 v1, -0x1

    goto :goto_1a
.end method

.method fromFile(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1274
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_b

    .line 1278
    :cond_a
    :goto_a
    return-void

    .line 1277
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileFor;

    invoke-direct {v1, p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileFor;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick;->pickOne(Landroid/app/Activity;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Done;)V

    goto :goto_a
.end method

.method go()V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 1622
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ready()Z

    move-result v0

    if-nez v0, :cond_8

    .line 1634
    :goto_7
    return-void

    .line 1625
    :cond_8
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1626
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->totalMs()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->lengthMs:J

    .line 1627
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->finished:Z

    .line 1628
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_21
    :goto_21
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1629
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_21

    .line 1630
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->bytes:[B

    invoke-virtual {v2, v3, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->start(Ljava/lang/String;[B)V

    goto :goto_21

    .line 1633
    :cond_50
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_7
.end method

.method hasYt(Ljava/lang/String;)Z
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 1053
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 1054
    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1055
    const/4 v0, 0x1

    .line 1058
    :goto_1c
    return v0

    :cond_1d
    move v0, v1

    goto :goto_1c
.end method

.method headNow()V
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 1828
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    if-nez v0, :cond_6

    .line 1847
    :cond_5
    :goto_5
    return-void

    .line 1831
    :cond_6
    const/high16 v0, -0x40800000    # -1.0f

    .line 1833
    :try_start_8
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v2, :cond_30

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->duration()I

    move-result v2

    .line 1834
    :goto_12
    iget-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v3, :cond_32

    if-lez v2, :cond_32

    .line 1835
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_1a} :catch_4a

    int-to-float v0, v0

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 1843
    :cond_1d
    :goto_1d
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head(F)V

    .line 1844
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    if-eqz v2, :cond_5

    .line 1845
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head(F)V

    goto :goto_5

    .line 1833
    :cond_30
    const/4 v2, 0x0

    goto :goto_12

    .line 1836
    :cond_32
    :try_start_32
    iget-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v3, :cond_42

    if-lez v2, :cond_42

    .line 1837
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I

    move-result v0

    int-to-float v0, v0

    int-to-float v2, v2

    div-float/2addr v0, v2

    goto :goto_1d

    .line 1838
    :cond_42
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z
    :try_end_46
    .catch Ljava/lang/Throwable; {:try_start_32 .. :try_end_46} :catch_4a

    if-eqz v2, :cond_1d

    move v0, v1

    .line 1839
    goto :goto_1d

    .line 1841
    :catch_4a
    move-exception v2

    goto :goto_1d
.end method

.method hint(Z)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v3, 0x1

    .line 256
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_e

    .line 257
    const-string v0, "\u0423\u0447\u0430 \u043a\u043b\u0438\u043f\u0430 \u043d\u0430 \u0442\u0438\u0445\u043e \u2014 \u043c\u0435\u0436\u0434\u0443\u0432\u0440\u0435\u043c\u0435\u043d\u043d\u043e \u0441\u043b\u043e\u0436\u0438 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438\u0442\u0435 \u043d\u0430 \u0445\u043e\u0440\u0430\u0442\u0430."

    const-string v1, "Learning the clip, silently \u2014 place the electrodes meanwhile."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 307
    :goto_d
    return-object v0

    .line 260
    :cond_e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->consent:Z

    if-eqz v0, :cond_21

    .line 261
    const-string v0, "YouTube \u0438\u0441\u043a\u0430 \u0441\u044a\u0433\u043b\u0430\u0441\u0438\u0435 \u0432\u0435\u0434\u043d\u044a\u0436 \u2014 \u043f\u0440\u0438\u0435\u043c\u0438 \u0433\u043e \u0432 \u043a\u0430\u0440\u0442\u0438\u043d\u0430\u0442\u0430."

    const-string v1, "YouTube asks for consent once \u2014 accept it in the picture."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 263
    :cond_21
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resuming:Z

    if-eqz v0, :cond_2e

    .line 264
    const-string v0, "\u041f\u043e\u0434\u0433\u043e\u0442\u0432\u044f\u043c \u043f\u0440\u043e\u0434\u044a\u043b\u0436\u0435\u043d\u0438\u0435\u0442\u043e\u2026"

    const-string v1, "Preparing to go on\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 266
    :cond_2e
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_48

    .line 267
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->autoPaused:Z

    if-eqz v0, :cond_3f

    const-string v0, "YouTube \u0437\u0430\u0440\u0435\u0436\u0434\u0430 \u2014 \u043f\u0440\u043e\u0434\u044a\u043b\u0436\u0430\u0432\u0430\u043c \u0441\u0430\u043c."

    const-string v1, "YouTube is loading \u2014 going on by itself."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 268
    :cond_3f
    const-string v0, "\u041f\u0430\u0443\u0437\u0430. \u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u043b\u0435\u043d\u0442\u0430\u0442\u0430, \u0437\u0430 \u0434\u0430 \u043f\u0440\u0435\u0432\u044a\u0440\u0442\u0438\u0448; \u25b6 \u041f\u0440\u043e\u0434\u044a\u043b\u0436\u0438 \u2014 \u043e\u0442\u0442\u0430\u043c."

    const-string v1, "Paused. Touch the strip to move; \u25b6 Resume goes on from there."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 271
    :cond_48
    if-eqz p1, :cond_73

    .line 272
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingPart:I

    if-ltz v0, :cond_57

    .line 273
    const-string v0, "\u0417\u0430\u0440\u0435\u0436\u0434\u0430\u043c \u0441\u043b\u0435\u0434\u0432\u0430\u0449\u0438\u044f \u043a\u043b\u0438\u043f\u2026"

    const-string v1, "Loading the next clip\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 275
    :cond_57
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v3, :cond_6a

    .line 276
    const-string v0, "\u201e\u0412\u0441\u0438\u0447\u043a\u0438\u201c \u0432\u0434\u0438\u0433\u0430 \u0432\u0441\u0435\u043a\u0438 \u0434\u043e \u043d\u0435\u0433\u043e\u0432\u0438\u044f \u0442\u0430\u0432\u0430\u043d. \u0421\u0432\u0430\u043b\u0438\u0448 \u043b\u0438 \u043d\u044f\u043a\u043e\u0433\u043e \u0441 \u2212, \u0442\u043e\u0432\u0430 \u0441\u0442\u0430\u0432\u0430 \u043d\u0435\u0433\u043e\u0432\u0438\u044f\u0442 \u0442\u0430\u0432\u0430\u043d."

    const-string v1, "\u201cAll\u201d raises everyone up to their own limit. Lower someone with \u2212 and that becomes their limit."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 278
    :cond_6a
    const-string v0, "\u041c\u0443\u0437\u0438\u043a\u0430\u0442\u0430 \u0435 \u0432 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435. \u0421\u0432\u0430\u043b\u0438\u0448 \u043b\u0438 \u0441\u0438\u043b\u0430\u0442\u0430 \u0441 \u2212, \u0442\u043e\u0432\u0430 \u0441\u0442\u0430\u0432\u0430 \u0442\u0430\u0432\u0430\u043d\u044a\u0442."

    const-string v1, "The music is in the muscles. Lower the strength with \u2212 and that becomes the limit."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 281
    :cond_73
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_84

    .line 282
    const-string v0, "\u0414\u043e\u0431\u0430\u0432\u0438 YouTube \u043b\u0438\u043d\u043a \u0438\u043b\u0438 \u0438\u0437\u0431\u0435\u0440\u0438 \u0437\u0430\u043f\u0438\u0441\u0438 \u043e\u0442\u043b\u044f\u0432\u043e \u2014 \u0432 \u0440\u0435\u0434\u0430, \u0432 \u043a\u043e\u0439\u0442\u043e \u0434\u0430 \u0432\u044a\u0440\u0432\u044f\u0442."

    const-string v1, "Add a YouTube link or pick items on the left \u2014 in the order to play."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 285
    :cond_84
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-nez v0, :cond_8c

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    if-eqz v0, :cond_96

    .line 286
    :cond_8c
    const-string v0, "\u041f\u043e\u0434\u0433\u043e\u0442\u0432\u044f\u043c \u0437\u0430\u043f\u0438\u0441\u0438\u0442\u0435\u2026"

    const-string v1, "Preparing the items\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_d

    .line 288
    :cond_96
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_9c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_cc

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 289
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 290
    if-eqz v0, :cond_9c

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_9c

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-nez v0, :cond_9c

    .line 291
    const-string v0, "\u041d\u0430\u0443\u0447\u0438 \u043a\u043b\u0438\u043f\u0430 (\ud83c\udfa7) \u0438\u043b\u0438 \u0434\u0430\u0439 \u0444\u0430\u0439\u043b\u0430 \u043c\u0443 (\ud83d\udcc1), \u0437\u0430 \u0434\u0430 \u0432\u043b\u0435\u0437\u0435 \u0432 \u043f\u043b\u0435\u0439\u043b\u0438\u0441\u0442\u0430."

    const-string v1, "Learn the clip (\ud83c\udfa7) or give its file (\ud83d\udcc1) to put it in the playlist."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_d

    .line 295
    :cond_cc
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->cut:Z

    if-eqz v0, :cond_da

    .line 296
    const-string v0, "\u041f\u043b\u0435\u0439\u043b\u0438\u0441\u0442\u044a\u0442 \u0435 \u043f\u043e-\u0434\u044a\u043b\u044a\u0433, \u043e\u0442\u043a\u043e\u043b\u043a\u043e\u0442\u043e \u0441\u044a\u0431\u0438\u0440\u0430\u0442 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 \u2014 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0442\u0435 \u0437\u0430\u043f\u0438\u0441\u0438 \u0441\u0430 \u0438\u0437\u0432\u044a\u043d \u043d\u0435\u0433\u043e."

    const-string v1, "The playlist is longer than the pads hold \u2014 the last items are left out."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_d

    .line 299
    :cond_da
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_140

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ready()Z

    move-result v0

    if-nez v0, :cond_140

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_140

    .line 300
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 301
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_115

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->ready(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_115

    .line 302
    const-string v0, "\u0417\u0430\u0440\u0435\u0436\u0434\u0430\u043c \u043a\u043b\u0438\u043f\u0430 \u043e\u0442 YouTube\u2026"

    const-string v1, "Loading the clip from YouTube\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_d

    .line 304
    :cond_115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0421\u043b\u0430\u0433\u0430\u043c \u0437\u0430\u043f\u0438\u0441\u0438\u0442\u0435 \u0432 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 \u2014 \u043e\u043a\u043e\u043b\u043e "

    const-string v2, "Putting the items on the pads \u2014 about "

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 305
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

    goto/16 :goto_d

    .line 307
    :cond_140
    const/4 v0, 0x0

    goto/16 :goto_d
.end method

.method learn(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1157
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_b

    .line 1169
    :cond_a
    :goto_a
    return-void

    .line 1160
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1161
    if-eqz v0, :cond_a

    .line 1164
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1165
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1166
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->load(Ljava/lang/String;)V

    .line 1167
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1168
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_a
.end method

.method learnPanel()Landroid/view/View;
    .registers 12

    .prologue
    const/16 v10, 0x30

    const/16 v9, 0x8

    const/4 v8, 0x1

    const/4 v7, 0x0

    const/high16 v6, 0x42400000    # 48.0f

    .line 583
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 584
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeHost(Z)Landroid/view/View;

    move-result-object v0

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v4, 0x433e0000    # 190.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 585
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v0, :cond_48

    .line 586
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "YouTube \u0438\u0441\u043a\u0430 \u0441\u044a\u0433\u043b\u0430\u0441\u0438\u0435 \u0432\u0435\u0434\u043d\u044a\u0436 \u2014 \u043f\u0440\u0438\u0435\u043c\u0438 \u0433\u043e \u0432 \u043a\u0430\u0440\u0442\u0438\u043d\u0430\u0442\u0430."

    const-string v3, "YouTube asks for consent once \u2014 accept it in the picture."

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41580000    # 13.5f

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    invoke-static {v0, v2, v3, v4, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    .line 588
    invoke-static {v2, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 586
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v1

    .line 605
    :goto_47
    return-object v0

    .line 591
    :cond_48
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 592
    const/16 v0, 0x10

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 593
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, ""

    const/high16 v4, 0x41600000    # 14.0f

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v3, v4, v5, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    .line 594
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 595
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    if-eqz v0, :cond_ce

    const-string v0, "\ud83d\udd07"

    :goto_7c
    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v3, v0, v4, v5, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 596
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnSound;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnSound;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 597
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 598
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u2715"

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v3, v4, v5, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 599
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnStop;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnStop;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 600
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 601
    const/high16 v4, 0x41000000    # 8.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 602
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 603
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 604
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderLearn()V

    move-object v0, v1

    .line 605
    goto/16 :goto_47

    .line 595
    :cond_ce
    const-string v0, "\ud83d\udd08"

    goto :goto_7c
.end method

.method learnSound()V
    .registers 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1173
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    if-nez v0, :cond_3b

    move v0, v1

    :goto_7
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    .line 1174
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    if-eqz v0, :cond_35

    .line 1175
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "XEMSYT.gain("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    if-eqz v4, :cond_3d

    :goto_24
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->js(Ljava/lang/String;)V

    .line 1177
    :cond_35
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1178
    return-void

    :cond_3b
    move v0, v2

    .line 1173
    goto :goto_7

    :cond_3d
    move v2, v1

    .line 1175
    goto :goto_24
.end method

.method learnStop()V
    .registers 2

    .prologue
    .line 1181
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_9

    .line 1182
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->stopLearning()V

    .line 1184
    :cond_9
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1185
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1186
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1187
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1188
    return-void
.end method

.method learned(Ljava/lang/String;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V
    .registers 7

    .prologue
    .line 1229
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1230
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1231
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1232
    if-eqz p2, :cond_c

    if-nez v0, :cond_39

    .line 1233
    :cond_c
    if-eqz v0, :cond_11

    .line 1234
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->learnFail:Z

    .line 1236
    :cond_11
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v0, "silent"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 1237
    const-string v0, "\u041d\u0435 \u0447\u0443\u0432\u0430\u043c \u0437\u0432\u0443\u043a\u0430 \u043d\u0430 \u043a\u043b\u0438\u043f\u0430 \u2014 \u0434\u0430\u0439 \u0444\u0430\u0439\u043b\u0430 \u043c\u0443 \u0441 \ud83d\udcc1."

    const-string v2, "The clip\'s sound cannot be heard \u2014 give its file with \ud83d\udcc1."

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1238
    :goto_23
    iput-object v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1239
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1240
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1249
    :goto_2f
    return-void

    .line 1238
    :cond_30
    const-string v0, "\u0423\u0447\u0435\u043d\u0435\u0442\u043e \u043d\u0435 \u0441\u0442\u0438\u0433\u043d\u0430 \u0434\u043e \u043a\u0440\u0430\u044f \u2014 \u043e\u043f\u0438\u0442\u0430\u0439 \u043f\u0430\u043a."

    const-string v2, "Learning did not finish \u2014 try again."

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_23

    .line 1243
    :cond_39
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, p2, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->store(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V

    .line 1244
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u2713 \u041a\u043b\u0438\u043f\u044a\u0442 \u0435 \u043d\u0430\u0443\u0447\u0435\u043d \u2014 \u043a\u0430\u0440\u0442\u0430\u0442\u0430 \u0435 \u043d\u0430 \u0442\u0430\u0431\u043b\u0435\u0442\u0430."

    const-string v2, "\u2713 Learned \u2014 the map is on the tablet."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1245
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 1246
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->autoLearn()V

    .line 1247
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1248
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_2f
.end method

.method legend(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 11

    .prologue
    const/4 v8, 0x3

    const/4 v1, 0x0

    .line 965
    new-instance v2, Landroid/text/SpannableStringBuilder;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "     "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 966
    new-array v3, v8, [Ljava/lang/String;

    const-string v0, "\u25cf \u0431\u0430\u0441 (\u0434\u044a\u043b\u0431\u043e\u043a\u043e)"

    const-string v4, "\u25cf bass (deep)"

    invoke-static {v0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v1

    const/4 v0, 0x1

    const-string v4, "\u25cf \u0443\u0434\u0430\u0440\u0438"

    const-string v5, "\u25cf punch"

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    const/4 v0, 0x2

    const-string v4, "\u25cf \u0432\u0438\u0441\u043e\u043a\u0438 (\u043b\u0435\u043a\u043e)"

    const-string v5, "\u25cf highs (light)"

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    .line 967
    new-array v4, v8, [I

    fill-array-data v4, :array_64

    move v0, v1

    .line 968
    :goto_42
    if-ge v0, v8, :cond_62

    .line 969
    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    .line 970
    aget-object v6, v3, v0

    invoke-virtual {v2, v6}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v6

    const-string v7, "   "

    invoke-virtual {v6, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 971
    new-instance v6, Landroid/text/style/ForegroundColorSpan;

    aget v7, v4, v0

    invoke-direct {v6, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    add-int/lit8 v7, v5, 0x1

    invoke-virtual {v2, v6, v5, v7, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 968
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 973
    :cond_62
    return-object v2

    .line 967
    nop

    :array_64
    .array-data 4
        -0x1fb430
        -0xc82f15
        -0xa4fdf
    .end array-data
.end method

.method lok()Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;
    .registers 3

    .prologue
    .line 201
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 202
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->lok:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    :goto_1c
    return-object v0

    :cond_1d
    const/4 v0, 0x0

    goto :goto_1c
.end method

.method more(Ljava/lang/String;Landroid/view/View;)V
    .registers 10

    .prologue
    const/4 v6, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 871
    new-instance v0, Landroid/widget/PopupMenu;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1, p2}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 872
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    const-string v2, "\ud83c\udfa7  \u041d\u0430\u0443\u0447\u0438 \u043e\u0442\u043d\u043e\u0432\u043e"

    const-string v3, "\ud83c\udfa7  Learn again"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v5, v4, v5, v2}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 873
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    const-string v2, "\ud83d\udcc1  \u041a\u0430\u0440\u0442\u0430 \u043e\u0442 \u0444\u0430\u0439\u043b"

    const-string v3, "\ud83d\udcc1  Map from a file"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v5, v6, v4, v2}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 874
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    const/4 v2, 0x3

    const-string v3, "\u2715  \u041c\u0430\u0445\u043d\u0438 \u043e\u0442 \u0441\u043f\u0438\u0441\u044a\u043a\u0430"

    const-string v4, "\u2715  Remove from the list"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v5, v2, v6, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 875
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$MoreItem;

    invoke-direct {v1, p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$MoreItem;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 876
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    .line 877
    return-void
.end method

.method moreItem(Ljava/lang/String;I)V
    .registers 5

    .prologue
    .line 880
    const/4 v0, 0x1

    if-ne p2, v0, :cond_1c

    .line 881
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 882
    if-eqz v0, :cond_18

    .line 883
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->learnFail:Z

    .line 885
    :cond_18
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learn(Ljava/lang/String;)V

    .line 891
    :cond_1b
    :goto_1b
    return-void

    .line 886
    :cond_1c
    const/4 v0, 0x2

    if-ne p2, v0, :cond_23

    .line 887
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->fromFile(Ljava/lang/String;)V

    goto :goto_1b

    .line 888
    :cond_23
    const/4 v0, 0x3

    if-ne p2, v0, :cond_1b

    .line 889
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytForget(Ljava/lang/String;)V

    goto :goto_1b
.end method

.method move(II)V
    .registers 6

    .prologue
    .line 894
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_10

    if-ltz p1, :cond_10

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_11

    .line 908
    :cond_10
    :goto_10
    return-void

    .line 897
    :cond_11
    if-nez p2, :cond_1c

    .line 898
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 907
    :goto_18
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_10

    .line 900
    :cond_1c
    add-int v1, p1, p2

    .line 901
    if-ltz v1, :cond_10

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_10

    .line 904
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 905
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v2, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_18
.end method

.method name()Ljava/lang/String;
    .registers 5

    .prologue
    .line 232
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v0

    .line 233
    if-nez v0, :cond_f

    .line 234
    const-string v0, "\u041c\u0443\u0437\u0438\u043a\u0430"

    const-string v1, "Music"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 237
    :cond_e
    :goto_e
    return-object v0

    .line 236
    :cond_f
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_5a

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 237
    :goto_19
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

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

    goto :goto_e

    .line 236
    :cond_5a
    const-string v0, "\u041c\u0443\u0437\u0438\u043a\u0430"

    const-string v1, "Music"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_19
.end method

.method nameOf(Landroid/net/Uri;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 1384
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;

    .line 1385
    iget-object v2, v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->uri:Landroid/net/Uri;

    invoke-virtual {v2, p1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1386
    iget-object v0, v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->name:Ljava/lang/String;

    .line 1389
    :goto_1c
    return-object v0

    :cond_1d
    const-string v0, ""

    goto :goto_1c
.end method

.method nextOnPads(I)V
    .registers 7

    .prologue
    .line 1850
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 1851
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_10
    :goto_10
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1852
    iget-object v3, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 1853
    iget-boolean v4, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v4, :cond_10

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v4, 0x2

    if-ne v1, v4, :cond_10

    .line 1854
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    iget v4, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-virtual {v3, v1, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->play(Ljava/lang/String;I)V

    goto :goto_10

    .line 1857
    :cond_33
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v0

    .line 1858
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    if-eqz v1, :cond_46

    if-eqz v0, :cond_46

    .line 1859
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 1861
    :cond_46
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    if-eqz v1, :cond_55

    if-eqz v0, :cond_55

    .line 1862
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 1864
    :cond_55
    return-void
.end method

.method onTube(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V
    .registers 7

    .prologue
    const/4 v4, 0x0

    .line 1205
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->ready(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 1206
    iput-boolean v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1207
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    invoke-virtual {p1, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learn(Ljava/lang/String;Z)V

    .line 1209
    :cond_1e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_26

    .line 1210
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderLearn()V

    .line 1226
    :cond_25
    :goto_25
    return-void

    .line 1213
    :cond_26
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_65

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->videoId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_65

    .line 1214
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3e
    :goto_3e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_65

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 1215
    aget-object v2, v0, v4

    iget-object v3, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->videoId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3e

    const/4 v2, 0x1

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_3e

    .line 1216
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->videoId:Ljava/lang/String;

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->title:Ljava/lang/String;

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->titled(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3e

    .line 1220
    :cond_65
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    instance-of v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-eqz v0, :cond_79

    iget v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_79

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v0, :cond_79

    .line 1221
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->completed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;)V

    .line 1223
    :cond_79
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_25

    .line 1224
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_25
.end method

.method padLost(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 1584
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1585
    return-void
.end method

.method padRunning(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)Z
    .registers 9

    .prologue
    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 1957
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resuming:Z

    if-eqz v0, :cond_34

    if-eqz p2, :cond_34

    .line 1958
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resumeArmed:Z

    if-nez v0, :cond_31

    .line 1959
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resumeArmed:Z

    .line 1960
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->startLatency()I

    move-result v0

    .line 1961
    :goto_18
    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    add-int/lit16 v2, v2, 0x118

    add-int/lit8 v2, v2, -0x78

    sub-int v0, v2, v0

    .line 1962
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Resumed;

    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    invoke-direct {v4, p0, v5, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Resumed;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {v2, v4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1977
    :cond_31
    :goto_31
    return v3

    :cond_32
    move v0, v1

    .line 1960
    goto :goto_18

    .line 1966
    :cond_34
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resuming:Z

    if-eqz v0, :cond_6d

    if-nez p2, :cond_6d

    .line 1968
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v2, v1

    :goto_43
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_58

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1969
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    or-int/2addr v0, v2

    move v2, v0

    .line 1970
    goto :goto_43

    .line 1971
    :cond_58
    if-nez v2, :cond_31

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resumeArmed:Z

    if-nez v0, :cond_31

    .line 1972
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resuming:Z

    .line 1973
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u0423\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 \u043d\u0435 \u043f\u0440\u043e\u0434\u044a\u043b\u0436\u0438\u0445\u0430 \u2014 \u043e\u043f\u0438\u0442\u0430\u0439 \u043f\u0430\u043a."

    const-string v2, "The pads did not go on \u2014 try again."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    goto :goto_31

    .line 1977
    :cond_6d
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_74

    if-nez p2, :cond_74

    move v1, v3

    :cond_74
    move v3, v1

    goto :goto_31
.end method

.method pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;
    .registers 8

    .prologue
    .line 355
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 356
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 357
    if-nez p3, :cond_19

    .line 358
    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 360
    :cond_19
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 361
    return-object v0
.end method

.method pause()V
    .registers 6

    .prologue
    const/4 v2, 0x0

    .line 1878
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->canPause()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-nez v0, :cond_10

    .line 1903
    :cond_f
    :goto_f
    return-void

    .line 1881
    :cond_10
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 1882
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->autoPaused:Z

    .line 1883
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedAt:J

    .line 1884
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 1886
    :try_start_21
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    .line 1887
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->pause()V
    :try_end_2e
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_2e} :catch_82

    .line 1890
    :goto_2e
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 1891
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pauseStr:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1892
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3d
    :goto_3d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_64

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1893
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 1894
    iget-boolean v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v3, :cond_3d

    .line 1895
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pauseStr:Ljava/util/Map;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    iget v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1896
    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->stop()V

    goto :goto_3d

    .line 1899
    :cond_64
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    invoke-direct {v1, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1900
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1901
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1902
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->renderFull()V

    goto :goto_f

    .line 1888
    :catch_82
    move-exception v0

    goto :goto_2e
.end method

.method pauseOrResume()V
    .registers 2

    .prologue
    .line 1869
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_b

    .line 1870
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->autoPaused:Z

    .line 1871
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resume()V

    .line 1875
    :goto_a
    return-void

    .line 1873
    :cond_b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pause()V

    goto :goto_a
.end method

.method picture()Landroid/view/View;
    .registers 9

    .prologue
    const/4 v4, 0x0

    const/4 v3, -0x1

    const/high16 v7, 0x42400000    # 48.0f

    const/high16 v6, 0x41000000    # 8.0f

    .line 758
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 759
    const/high16 v1, -0x1000000

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2, v4, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 760
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->view()Landroid/view/TextureView;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 762
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "\u26f6"

    const/high16 v3, -0x67000000

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v1, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    .line 763
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 764
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    const v5, 0x800035

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 765
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 766
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 767
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 768
    return-object v0
.end method

.method playCard(I)Landroid/view/View;
    .registers 13

    .prologue
    .line 530
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 531
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 532
    const-string v2, "yt"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 533
    if-eqz v1, :cond_206

    iget-object v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_206

    iget-object v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    move-object v4, v2

    .line 534
    :goto_2b
    if-eqz v1, :cond_21a

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->selected:I

    if-ne v2, v3, :cond_21a

    const/4 v2, 0x1

    .line 535
    :goto_38
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 536
    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    const/high16 v7, 0x41000000    # 8.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v7

    const/high16 v8, 0x41000000    # 8.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    const/high16 v9, 0x41000000    # 8.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v9

    invoke-virtual {v6, v3, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 537
    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    int-to-float v7, v3

    .line 538
    sget v8, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    if-eqz v2, :cond_21d

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    .line 539
    :goto_68
    if-eqz v2, :cond_221

    const/high16 v2, 0x40000000    # 2.0f

    :goto_6c
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    .line 538
    invoke-static {v8, v7, v3, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v2, v3, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 540
    const/4 v2, 0x1

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 541
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Select;

    invoke-direct {v2, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Select;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 542
    invoke-static {v6}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 543
    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v3, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 544
    if-eqz v5, :cond_225

    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v2

    :goto_9b
    const/high16 v7, 0x43280000    # 168.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v7

    const/high16 v8, 0x42bc0000    # 94.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    invoke-virtual {p0, v2, v1, v7, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->thumb(Ljava/lang/String;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;II)Landroid/view/View;

    move-result-object v2

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v8, 0x43280000    # 168.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    const/high16 v9, 0x42bc0000    # 94.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 545
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    add-int/lit8 v7, p1, 0x1

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x41600000    # 14.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->ON_ACCENT:I

    const/4 v10, 0x1

    invoke-static {v2, v7, v8, v9, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 546
    const/16 v7, 0x11

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 547
    const v7, -0x1fb430

    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    int-to-float v8, v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static {v7, v8, v9, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 548
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v8, 0x41d00000    # 26.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    const/high16 v9, 0x41d00000    # 26.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v9

    const v10, 0x800033

    invoke-direct {v7, v8, v9, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 549
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 550
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 551
    invoke-virtual {v3, v2, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 552
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 553
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/high16 v3, 0x41600000    # 14.0f

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v8, 0x1

    invoke-static {v2, v4, v3, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 554
    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 555
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 556
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v4, 0x8

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v6, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 557
    invoke-virtual {p0, v0, v1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stateOf(Landroid/net/Uri;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Z)[Ljava/lang/String;

    move-result-object v0

    .line 558
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v2, 0x0

    aget-object v2, v0, v2

    const/high16 v3, 0x41400000    # 12.0f

    const/4 v4, 0x1

    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v4, 0x1

    invoke-static {v1, v2, v3, v0, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 559
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 560
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 561
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 562
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 563
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "\u25c0"

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v0, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    .line 564
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u2715"

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/16 v7, 0x30

    invoke-static {v0, v3, v4, v5, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v3

    .line 565
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v4, "\u25b6"

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v8, 0x30

    invoke-static {v0, v4, v5, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v4

    .line 566
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;

    const/4 v5, -0x1

    invoke-direct {v0, p0, p1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 567
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;

    const/4 v5, 0x1

    invoke-direct {v0, p0, p1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 568
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;

    const/4 v5, 0x0

    invoke-direct {v0, p0, p1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 569
    if-lez p1, :cond_229

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1bc
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 570
    add-int/lit8 v0, p1, 0x1

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v0, v5, :cond_22d

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1cb
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 571
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 572
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42400000    # 48.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    const/high16 v5, 0x42400000    # 48.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v0, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 573
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 574
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 575
    invoke-virtual {v1, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 576
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 577
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v2, 0x8

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v6, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 578
    return-object v6

    .line 533
    :cond_206
    if-eqz v5, :cond_213

    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v4, v2

    goto/16 :goto_2b

    :cond_213
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nameOf(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    move-object v4, v2

    goto/16 :goto_2b

    .line 534
    :cond_21a
    const/4 v2, 0x0

    goto/16 :goto_38

    .line 538
    :cond_21d
    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->STROKE:I

    goto/16 :goto_68

    .line 539
    :cond_221
    const/high16 v2, 0x3f800000    # 1.0f

    goto/16 :goto_6c

    .line 544
    :cond_225
    const-string v2, ""

    goto/16 :goto_9b

    .line 569
    :cond_229
    const v0, 0x3e99999a    # 0.3f

    goto :goto_1bc

    .line 570
    :cond_22d
    const v0, 0x3e99999a    # 0.3f

    goto :goto_1cb
.end method

.method prepLayout(Landroid/widget/LinearLayout;)V
    .registers 16

    .prologue
    .line 367
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 368
    const/16 v1, 0x30

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 369
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v2, 0x4

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 370
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 371
    const v1, 0x3fa66666    # 1.3f

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 374
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "music_src"

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 375
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "\u25b6  YouTube"

    aput-object v6, v3, v5

    const/4 v5, 0x1

    const-string v6, "\u266a  \u041e\u0442 \u0442\u0430\u0431\u043b\u0435\u0442\u0430"

    const-string v7, "\u266a  On the tablet"

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v5

    new-instance v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Source;

    invoke-direct {v5, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Source;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-static {v1, v3, v0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->segmented(Landroid/content/Context;[Ljava/lang/String;ILcom/isaigu/gymapp/widget/XemsUi$OnIndex;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 377
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v1, :cond_62

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v1, :cond_73

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->consent:Z

    if-eqz v1, :cond_73

    .line 378
    :cond_62
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnPanel()Landroid/view/View;

    move-result-object v1

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v5, 0xc

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 380
    :cond_73
    if-nez v0, :cond_125

    .line 381
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\uff0b  \u041f\u043e\u0441\u0442\u0430\u0432\u0438 \u043b\u0438\u043d\u043a \u043e\u0442 YouTube"

    const-string v3, "\uff0b  Paste a YouTube link"

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    invoke-static {v0, v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 382
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtAdd;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtAdd;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 383
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v5, 0x42500000    # 52.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 384
    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 385
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d5

    .line 386
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\u041a\u043e\u043f\u0438\u0440\u0430\u0439 \u043b\u0438\u043d\u043a\u0430 \u043d\u0430 \u043a\u043b\u0438\u043f\u0430 \u0432 YouTube \u0438 \u0434\u043e\u043a\u043e\u0441\u043d\u0438 \u0431\u0443\u0442\u043e\u043d\u0430 \u2014 \u043e\u0441\u0442\u0430\u043d\u0430\u043b\u043e\u0442\u043e \u0441\u0442\u0430\u0432\u0430 \u0441\u0430\u043c\u043e."

    const-string v3, "Copy the clip\'s link in YouTube and tap the button \u2014 the rest happens by itself."

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v3, 0x41500000    # 13.0f

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v6, 0x0

    invoke-static {v0, v1, v3, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v3, 0xa

    .line 388
    invoke-static {v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 386
    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 390
    :cond_d5
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_db
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_184

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 391
    const/4 v1, 0x0

    aget-object v1, v0, v1

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    const/4 v1, 0x1

    aget-object v1, v0, v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_10e

    const/4 v1, 0x1

    aget-object v1, v0, v1

    :goto_fa
    const/4 v6, 0x0

    aget-object v0, v0, v6

    invoke-virtual {p0, v5, v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sourceRow(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v5, 0x6

    .line 392
    invoke-static {v1, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 391
    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_db

    :cond_10e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "YouTube \u00b7 "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v6, 0x0

    aget-object v6, v0, v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_fa

    .line 395
    :cond_125
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\uff0b  \u041f\u0435\u0441\u0435\u043d \u0438\u043b\u0438 \u043a\u043b\u0438\u043f \u043e\u0442 \u0442\u0430\u0431\u043b\u0435\u0442\u0430"

    const-string v3, "\uff0b  A song or clip from the tablet"

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    invoke-static {v0, v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 397
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Add;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Add;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 398
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v5, 0x42500000    # 52.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 399
    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 400
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_161
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_184

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;

    .line 401
    iget-object v3, v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->uri:Landroid/net/Uri;

    iget-object v0, v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->name:Ljava/lang/String;

    const-string v5, ""

    invoke-virtual {p0, v3, v0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sourceRow(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v5, 0x6

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_161

    .line 404
    :cond_184
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_1a1

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v0, :cond_1a1

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->consent:Z

    if-nez v0, :cond_1a1

    .line 405
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeHost(Z)Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x1

    const/4 v5, 0x1

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 409
    :cond_1a1
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 410
    const/16 v0, 0x10

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 411
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 412
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\u041f\u043b\u0435\u0439\u043b\u0438\u0441\u0442"

    const-string v2, "Playlist"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41a00000    # 20.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v7, 0x1

    invoke-static {v0, v1, v2, v3, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 413
    const-wide/16 v0, 0x0

    .line 414
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move-wide v2, v0

    :goto_1d7
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 415
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-eqz v1, :cond_1f1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v0

    int-to-long v0, v0

    :goto_1ee
    add-long/2addr v0, v2

    move-wide v2, v0

    .line 416
    goto :goto_1d7

    .line 415
    :cond_1f1
    const-wide/16 v0, 0x0

    goto :goto_1ee

    .line 417
    :cond_1f4
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_30c

    const-string v0, "\u0434\u043e\u043a\u043e\u0441\u043d\u0438 \uff0b \u043d\u0430 \u0437\u0430\u043f\u0438\u0441\u0438\u0442\u0435 \u043e\u0442\u043b\u044f\u0432\u043e"

    const-string v2, "tap \uff0b on the items on the left"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 419
    :goto_208
    const/high16 v2, 0x41500000    # 13.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v7, 0x0

    .line 417
    invoke-static {v1, v0, v2, v3, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 420
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 421
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\u2699"

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v6, 0x30

    invoke-static {v0, v1, v2, v3, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 422
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Settings;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Settings;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 423
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 424
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 425
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    .line 426
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 427
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 428
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 429
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 431
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 432
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 433
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 434
    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 435
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v3, 0xc

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v4, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 436
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2f5

    .line 437
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "\u0422\u0443\u043a \u0449\u0435 \u0441\u0435 \u043f\u043e\u0434\u0440\u0435\u0434\u044f\u0442 \u043a\u043b\u0438\u043f\u043e\u0432\u0435\u0442\u0435 \u0438 \u043f\u0435\u0441\u043d\u0438\u0442\u0435 \u2014 \u0432 \u0440\u0435\u0434\u0430, \u0432 \u043a\u043e\u0439\u0442\u043e \u0449\u0435 \u0432\u044a\u0440\u0432\u044f\u0442."

    const-string v3, "Clips and songs line up here \u2014 in the order they will play."

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41600000    # 14.0f

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v6, 0x0

    invoke-static {v0, v2, v3, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 439
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 440
    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    invoke-virtual {v0, v2, v3, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 441
    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    int-to-float v3, v3

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->STROKE:I

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    invoke-static {v2, v3, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 442
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x43d20000    # 420.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    const/high16 v5, 0x432a0000    # 170.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 444
    :cond_2f5
    const/4 v0, 0x0

    :goto_2f6
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_35e

    .line 445
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playCard(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->cardLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 444
    add-int/lit8 v0, v0, 0x1

    goto :goto_2f6

    .line 418
    :cond_30c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " \u0437\u0430\u043f\u0438\u0441\u0430"

    const-string v8, " items"

    invoke-static {v7, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-wide/16 v8, 0x0

    cmp-long v0, v2, v8

    if-lez v0, :cond_35b

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v8, " \u00b7 %d:%02d"

    const/4 v9, 0x2

    new-array v9, v9, [Ljava/lang/Object;

    const/4 v10, 0x0

    const-wide/32 v12, 0xea60

    div-long v12, v2, v12

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    aput-object v11, v9, v10

    const/4 v10, 0x1

    const-wide/16 v12, 0x3e8

    div-long/2addr v2, v12

    const-wide/16 v12, 0x3c

    rem-long/2addr v2, v12

    .line 419
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v9, v10

    .line 418
    invoke-static {v0, v8, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 419
    :goto_351
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_208

    :cond_35b
    const-string v0, ""

    goto :goto_351

    .line 447
    :cond_35e
    const/4 v0, 0x0

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->selected:I

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->selected:I

    .line 448
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3c9

    const/4 v0, 0x0

    .line 449
    :goto_37c
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 450
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 451
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x42980000    # 76.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 452
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 453
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {v4, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 454
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, ""

    const/high16 v2, 0x41480000    # 12.5f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v5, 0x0

    invoke-static {v0, v1, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    .line 455
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v2, 0x6

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 456
    return-void

    .line 448
    :cond_3c9
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    goto :goto_37c
.end method

.method prepare()V
    .registers 8

    .prologue
    const/4 v6, 0x0

    .line 1556
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_10

    .line 1581
    :cond_f
    :goto_f
    return-void

    .line 1559
    :cond_10
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1560
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3a

    .line 1561
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->load(Ljava/lang/String;)V

    .line 1562
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_3a

    .line 1563
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1566
    :cond_3a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_42
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1567
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 1568
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7d

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->idle()Z

    move-result v3

    if-eqz v3, :cond_7d

    iget v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_7d

    .line 1569
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1571
    :cond_7d
    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_42

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_42

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->idle()Z

    move-result v3

    if-eqz v3, :cond_42

    .line 1574
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    invoke-interface {v3, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1575
    iput v6, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    .line 1576
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_af
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_42

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 1577
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->bytes:[B

    invoke-virtual {v2, v4, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->upload(Ljava/lang/String;[B)V

    goto :goto_af

    .line 1580
    :cond_c3
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderInfo()V

    goto/16 :goto_f
.end method

.method queueNext()V
    .registers 3

    .prologue
    .line 1698
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->chained:Z

    .line 1699
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_17

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_18

    .line 1713
    :cond_17
    :goto_17
    return-void

    .line 1702
    :cond_18
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v1, v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1703
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3c

    .line 1704
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    instance-of v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-nez v1, :cond_17

    .line 1705
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->load(Ljava/lang/String;)V

    goto :goto_17

    .line 1709
    :cond_3c
    invoke-static {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->open(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 1710
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_17

    .line 1711
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->chain(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->chained:Z

    goto :goto_17
.end method

.method ramp()V
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 2034
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_8

    .line 2056
    :cond_7
    :goto_7
    return-void

    .line 2038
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

    .line 2039
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 2040
    iget-boolean v5, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v5, :cond_11

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    if-lez v5, :cond_11

    iget v5, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    iget v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    if-ge v5, v6, :cond_11

    .line 2043
    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    iget v6, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    add-int/lit8 v6, v6, 0x2

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 2044
    iput v5, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 2045
    invoke-virtual {v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength(I)V

    .line 2046
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->value:Landroid/widget/TextView;

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2047
    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    if-ge v5, v0, :cond_4f

    const/4 v0, 0x1

    :goto_4c
    or-int/2addr v0, v1

    move v1, v0

    .line 2048
    goto :goto_11

    :cond_4f
    move v0, v2

    .line 2047
    goto :goto_4c

    .line 2049
    :cond_51
    if-eqz v1, :cond_6f

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padStartAt:J

    sub-long/2addr v0, v4

    const-wide/16 v4, 0xbb8

    cmp-long v0, v0, v4

    if-gez v0, :cond_6f

    .line 2050
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    invoke-direct {v1, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v2, 0x96

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_7

    .line 2052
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

    .line 2053
    iput v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    goto :goto_77
.end method

.method readNext()V
    .registers 5

    .prologue
    .line 1364
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-eqz v0, :cond_5

    .line 1381
    :cond_4
    :goto_4
    return-void

    .line 1367
    :cond_5
    new-instance v1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1368
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 1369
    const/4 v3, 0x0

    aget-object v0, v0, v3

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 1371
    :cond_29
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 1372
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2d

    .line 1373
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 1374
    const-string v1, "yt"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6f

    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1375
    :goto_5b
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;

    invoke-direct {v3, p0, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;Ljava/lang/String;)V

    const-string v0, "xems-bluetens-music"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1376
    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1377
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    goto :goto_4

    .line 1374
    :cond_6f
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nameOf(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    goto :goto_5b
.end method

.method ready()Z
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 207
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 224
    :cond_d
    :goto_d
    return v2

    .line 210
    :cond_e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 211
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2a

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->ready(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 215
    :cond_2a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v1, v2

    :cond_33
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_69

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 216
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_33

    .line 219
    add-int/lit8 v1, v1, 0x1

    .line 220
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

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v0, v4, :cond_33

    goto :goto_d

    .line 224
    :cond_69
    if-lez v1, :cond_d

    const/4 v2, 0x1

    goto :goto_d
.end method

.method readyChip(Ljava/lang/String;I)V
    .registers 9

    .prologue
    const/4 v5, -0x2

    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v4, 0x40c00000    # 6.0f

    .line 729
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/high16 v1, 0x41500000    # 13.0f

    const/4 v2, 0x1

    invoke-static {v0, p1, v1, p2, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 730
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 731
    const/16 v1, 0x1f

    invoke-static {p2, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/16 v3, 0x66

    invoke-static {p2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-static {v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 732
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 734
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-lez v2, :cond_58

    .line 735
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 737
    :cond_58
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 738
    return-void
.end method

.method rebuild()V
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1474
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    .line 1475
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    .line 1476
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->cut:Z

    .line 1477
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1478
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_16
    :goto_16
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 1479
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1480
    if-nez v0, :cond_39

    .line 1481
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    .line 1482
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    .line 1497
    :cond_38
    :goto_38
    return-void

    .line 1485
    :cond_39
    iget-boolean v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    if-nez v5, :cond_16

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-eqz v5, :cond_16

    .line 1486
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 1489
    :cond_45
    iput-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    .line 1490
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6f

    move v0, v1

    :goto_4e
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    .line 1491
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    .line 1492
    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    if-eqz v2, :cond_38

    .line 1493
    new-instance v2, Ljava/lang/Thread;

    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;

    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    invoke-direct {v4, p0, v0, v3, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILjava/util/List;I)V

    const-string v0, "xems-bluetens-parts"

    invoke-direct {v2, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1494
    invoke-virtual {v2, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1495
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    goto :goto_38

    :cond_6f
    move v0, v2

    .line 1490
    goto :goto_4e
.end method

.method releasePlayers()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 2075
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_b

    .line 2076
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->release()V

    .line 2078
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_14

    .line 2079
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->release()V

    .line 2081
    :cond_14
    iput-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 2082
    iput-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 2083
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 2084
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->chained:Z

    .line 2085
    return-void
.end method

.method renderClock()V
    .registers 13

    .prologue
    const-wide/16 v10, 0x3c

    .line 978
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    if-nez v0, :cond_7

    .line 990
    :cond_6
    :goto_6
    return-void

    .line 981
    :cond_7
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v0, :cond_6

    .line 984
    const-wide/16 v0, 0x0

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-wide v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->lengthMs:J

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-wide v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->lengthMs:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-wide v8, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->startedAt:J

    sub-long/2addr v6, v8

    sub-long/2addr v4, v6

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 985
    const-wide/16 v2, 0x3e7

    add-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 986
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v3, "%d:%02d"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    div-long v6, v0, v10

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    rem-long/2addr v0, v10

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v4, v5

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 987
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 988
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6
.end method

.method renderInfo()V
    .registers 8

    .prologue
    const/4 v6, 0x0

    .line 941
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderReady()V

    .line 942
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    if-eqz v0, :cond_3e

    .line 943
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    if-lez v0, :cond_43

    const-string v0, "+"

    :goto_15
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u043c\u0441"

    const-string v3, " ms"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    if-nez v0, :cond_46

    const-string v0, "\u0437\u0430\u0435\u0434\u043d\u043e"

    const-string v3, "together"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_3b
    invoke-virtual {v1, v2, v0}, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 946
    :cond_3e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    if-nez v0, :cond_5c

    .line 961
    :goto_42
    return-void

    .line 943
    :cond_43
    const-string v0, ""

    goto :goto_15

    .line 944
    :cond_46
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    if-lez v0, :cond_53

    const-string v0, "\u0437\u0432\u0443\u043a\u044a\u0442 \u043f\u043e-\u043a\u044a\u0441\u043d\u043e"

    const-string v3, "sound later"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3b

    :cond_53
    const-string v0, "\u0437\u0432\u0443\u043a\u044a\u0442 \u043f\u043e-\u0440\u0430\u043d\u043e"

    const-string v3, "sound earlier"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3b

    .line 949
    :cond_5c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_8a

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v0

    .line 950
    :goto_66
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v1

    .line 952
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-nez v2, :cond_72

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    if-eqz v2, :cond_af

    :cond_72
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-nez v2, :cond_af

    .line 953
    const-string v0, "\u041f\u0440\u0435\u0432\u0440\u044a\u0449\u0430\u043c \u0437\u0430\u043f\u0438\u0441\u0438\u0442\u0435 \u0432 \u0438\u043c\u043f\u0443\u043b\u0441\u0438\u2026"

    const-string v1, "Turning the items into impulses\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 960
    :goto_7e
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_109

    :goto_86
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_42

    .line 949
    :cond_8a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_94

    const/4 v0, 0x0

    goto :goto_66

    :cond_94
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->selected:I

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v6, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    goto :goto_66

    .line 954
    :cond_af
    if-nez v1, :cond_b4

    .line 955
    const-string v0, ""

    goto :goto_7e

    .line 957
    :cond_b4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->beat:Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;

    if-eqz v3, :cond_106

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->beat:Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->steady()Z

    move-result v3

    if-eqz v3, :cond_106

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v4, "\u0420\u0438\u0442\u044a\u043c %d BPM \u00b7 "

    const-string v5, "Beat %d BPM \u00b7 "

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->beat:Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->bpm:F

    .line 958
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v5, v6

    .line 957
    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 958
    :goto_ea
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->perMinute:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0443\u0434\u0430\u0440\u0430 \u0432 \u043c\u0438\u043d\u0443\u0442\u0430"

    const-string v2, " hits a minute"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_7e

    :cond_106
    const-string v0, ""

    goto :goto_ea

    .line 960
    :cond_109
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->legend(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    goto/16 :goto_86
.end method

.method renderLearn()V
    .registers 5

    .prologue
    .line 1191
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v0, :cond_9

    .line 1202
    :cond_8
    :goto_8
    return-void

    .line 1195
    :cond_9
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    if-eqz v0, :cond_1b

    .line 1196
    const-string v0, "\u0417\u0430\u0440\u0435\u0436\u0434\u0430\u043c \u043a\u043b\u0438\u043f\u0430\u2026"

    const-string v1, "Loading the clip\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1201
    :goto_15
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8

    .line 1198
    :cond_1b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learnShare()F

    move-result v0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 1199
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0423\u0447\u0430 \u043a\u043b\u0438\u043f\u0430 \u00b7 "

    const-string v3, "Learning \u00b7 "

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " % \u00b7 2\u00d7"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    if-eqz v0, :cond_5a

    const-string v0, " \u0431\u0435\u0437 \u0437\u0432\u0443\u043a"

    const-string v2, " silent"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_51
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    :cond_5a
    const-string v0, ""

    goto :goto_51
.end method

.method renderReady()V
    .registers 11

    .prologue
    const/4 v6, 0x1

    const/4 v2, 0x0

    .line 690
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_d

    .line 726
    :cond_c
    :goto_c
    return-void

    .line 693
    :cond_d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 694
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 695
    const-string v0, "\u0422\u044a\u0440\u0441\u044f Bluetens\u2026"

    const-string v1, "Looking for Bluetens\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;I)V

    :cond_29
    move v1, v2

    move v3, v2

    move v4, v2

    .line 698
    :goto_2c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_ba

    .line 699
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 700
    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v7, 0x2

    if-ne v5, v7, :cond_aa

    move v5, v6

    .line 701
    :goto_48
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v8, v1, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u00b7 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->name:Landroid/widget/TextView;

    invoke-virtual {v8}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    if-eqz v5, :cond_ac

    const-string v7, " \u2713"

    :goto_67
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 702
    if-eqz v5, :cond_b5

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    .line 701
    :goto_73
    invoke-virtual {p0, v8, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;I)V

    .line 703
    if-eqz v5, :cond_a6

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v5, :cond_a6

    .line 704
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/2addr v3, v5

    .line 705
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v8, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b8

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_a5
    add-int/2addr v4, v0

    .line 698
    :cond_a6
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2c

    :cond_aa
    move v5, v2

    .line 700
    goto :goto_48

    .line 701
    :cond_ac
    const-string v7, " \u00b7 \u0441\u0432\u044a\u0440\u0437\u0432\u0430\u043c"

    const-string v9, " \u00b7 linking"

    invoke-static {v7, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_67

    .line 702
    :cond_b5
    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_73

    :cond_b8
    move v0, v2

    .line 705
    goto :goto_a5

    .line 709
    :cond_ba
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v1, v2

    :goto_c1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 710
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 711
    if-eqz v0, :cond_e3

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-eqz v0, :cond_e3

    move v0, v6

    :goto_e0
    add-int/2addr v0, v1

    move v1, v0

    .line 712
    goto :goto_c1

    :cond_e3
    move v0, v2

    .line 711
    goto :goto_e0

    .line 713
    :cond_e5
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_131

    .line 714
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u041a\u0430\u0440\u0442\u0438 "

    const-string v6, "Maps "

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "/"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v1, v0, :cond_176

    const-string v0, " \u2713"

    :goto_11c
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 715
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v1, v0, :cond_179

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    .line 714
    :goto_12e
    invoke-virtual {p0, v5, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;I)V

    .line 717
    :cond_131
    if-lez v3, :cond_145

    .line 718
    if-lt v4, v3, :cond_17c

    const-string v0, "\u0412 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 \u2713"

    const-string v1, "On the pads \u2713"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .line 719
    :goto_13e
    if-lt v4, v3, :cond_1a1

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    .line 718
    :goto_142
    invoke-virtual {p0, v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;I)V

    .line 721
    :cond_145
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1a4

    const/4 v0, 0x0

    .line 722
    :goto_14e
    if-eqz v0, :cond_c

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_c

    .line 723
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->ready(Ljava/lang/String;)Z

    move-result v2

    .line 724
    if-eqz v2, :cond_1ad

    const-string v0, "YouTube \u2713"

    const-string v1, "YouTube \u2713"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    :goto_16d
    if-eqz v2, :cond_1b7

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    :goto_171
    invoke-virtual {p0, v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;I)V

    goto/16 :goto_c

    .line 714
    :cond_176
    const-string v0, ""

    goto :goto_11c

    .line 715
    :cond_179
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_12e

    .line 719
    :cond_17c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0412 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 "

    const-string v5, "On the pads "

    .line 718
    invoke-static {v1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    goto :goto_13e

    .line 719
    :cond_1a1
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_142

    .line 721
    :cond_1a4
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    goto :goto_14e

    .line 724
    :cond_1ad
    const-string v0, "YouTube \u0437\u0430\u0440\u0435\u0436\u0434\u0430"

    const-string v1, "YouTube loading"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    goto :goto_16d

    :cond_1b7
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_171
.end method

.method resume()V
    .registers 12

    .prologue
    const/4 v4, 0x1

    const/4 v2, 0x0

    .line 1918
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resuming:Z

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-nez v0, :cond_f

    .line 1954
    :cond_e
    :goto_e
    return-void

    .line 1921
    :cond_f
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v5

    .line 1922
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    div-int/lit8 v0, v0, 0x14

    mul-int/lit8 v6, v0, 0x14

    .line 1923
    const/4 v0, -0x1

    move v1, v2

    move v3, v0

    .line 1924
    :goto_1c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_3d

    .line 1925
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 1926
    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    iget v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    if-ne v7, v8, :cond_39

    if-ltz v3, :cond_38

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->fromMs:I

    if-gt v0, v6, :cond_39

    :cond_38
    move v3, v1

    .line 1924
    :cond_39
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1c

    .line 1930
    :cond_3d
    if-ltz v3, :cond_e

    if-eqz v5, :cond_e

    .line 1933
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 1934
    iget-object v1, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->toMs:I

    iget v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    new-instance v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;

    const/16 v10, 0x12c

    .line 1935
    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->toMs:I

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    invoke-virtual {v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v5

    if-ge v0, v5, :cond_b4

    const/16 v0, 0xbb8

    :goto_5f
    invoke-direct {v9, v2, v10, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;-><init>(III)V

    .line 1934
    invoke-static {v1, v6, v7, v8, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->part(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;IIILcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v0

    .line 1936
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->text:Ljava/lang/String;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ascii(Ljava/lang/String;)[B

    move-result-object v1

    .line 1937
    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padPart:I

    .line 1938
    iput-boolean v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resuming:Z

    .line 1939
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resumeArmed:Z

    .line 1940
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 1941
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_80
    :goto_80
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1942
    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 1943
    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_80

    .line 1946
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pauseStr:Ljava/util/Map;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 1947
    const-string v5, "XMRS"

    invoke-virtual {v3, v5, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->upload(Ljava/lang/String;[B)V

    .line 1948
    const-string v5, "XMRS"

    if-eqz v0, :cond_b7

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_b0
    invoke-virtual {v3, v5, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->play(Ljava/lang/String;I)V

    goto :goto_80

    .line 1935
    :cond_b4
    const/16 v0, 0x4e20

    goto :goto_5f

    :cond_b7
    move v0, v4

    .line 1948
    goto :goto_b0

    .line 1950
    :cond_b9
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041f\u043e\u0434\u0433\u043e\u0442\u0432\u044f\u043c \u043f\u0440\u043e\u0434\u044a\u043b\u0436\u0435\u043d\u0438\u0435\u0442\u043e \u00b7 \u043e\u043a\u043e\u043b\u043e "

    const-string v5, "Preparing to go on \u00b7 about "

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v1, v1

    div-int/lit16 v1, v1, 0x2bc

    .line 1951
    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " s"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1952
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1953
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->renderFull()V

    goto/16 :goto_e
.end method

.method resumed(I)V
    .registers 11

    .prologue
    const/4 v8, 0x0

    .line 1981
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_c

    .line 2002
    :cond_b
    :goto_b
    return-void

    .line 1985
    :cond_c
    if-gez p1, :cond_16

    .line 1986
    :try_start_e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    sub-int/2addr v1, p1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->seekTo(I)V

    .line 1988
    :cond_16
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->start()V
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_1b} :catch_55

    .line 1992
    :goto_1b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->startedAt:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedAt:J

    sub-long/2addr v4, v6

    add-long/2addr v2, v4

    iput-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->startedAt:J

    .line 1993
    iput-boolean v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 1994
    iput-boolean v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->autoPaused:Z

    .line 1995
    iput-boolean v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resuming:Z

    .line 1996
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 1997
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1998
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    invoke-direct {v1, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v2, 0x28

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1999
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 2000
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 2001
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->renderFull()V

    goto :goto_b

    .line 1989
    :catch_55
    move-exception v0

    .line 1990
    const-string v1, "BluetensMusic.resume"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1b
.end method

.method runLayout(Landroid/widget/LinearLayout;)V
    .registers 15

    .prologue
    const/high16 v12, 0x41200000    # 10.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v10, -0x1

    const/4 v0, 0x0

    const/4 v2, 0x1

    .line 611
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 612
    const/16 v3, 0x30

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 613
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v4, 0x4

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 614
    const v3, 0x3fd33333    # 1.65f

    invoke-virtual {p0, v1, v3, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 615
    invoke-virtual {p0, v1, v11, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 616
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v5

    .line 618
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 619
    const/16 v6, 0x10

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 620
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->name()Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x41880000    # 17.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v6, v7, v8, v9, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 621
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 622
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 623
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v0, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 624
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v7, ""

    const/high16 v8, 0x41d00000    # 26.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v6, v7, v8, v9, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    .line 625
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 626
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 627
    const/high16 v1, 0x43c30000    # 390.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    .line 628
    if-eqz v5, :cond_263

    iget-object v1, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_263

    .line 629
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeHost(Z)Landroid/view/View;

    move-result-object v1

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 633
    :cond_91
    :goto_91
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v1, :cond_ab

    if-eqz v5, :cond_9f

    iget-object v1, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_ab

    .line 634
    :cond_9f
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeHost(Z)Landroid/view/View;

    move-result-object v1

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 636
    :cond_ab
    if-eqz v5, :cond_b9

    iget-boolean v1, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    if-nez v1, :cond_277

    iget-object v1, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_277

    :cond_b9
    move v1, v2

    .line 637
    :goto_ba
    if-eqz v1, :cond_f0

    .line 638
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v7, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 639
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v7

    invoke-virtual {v1, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 640
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    const/16 v7, 0x2710

    invoke-virtual {v1, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->window(I)V

    .line 641
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x428c0000    # 70.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v7

    sub-int/2addr v6, v7

    invoke-direct {v1, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 642
    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 643
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {v3, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 645
    :cond_f0
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 646
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 647
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    new-instance v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Seek;

    invoke-direct {v5, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Seek;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->seekable(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip$Seek;)V

    .line 648
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42680000    # 58.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v1, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 649
    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 650
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {v3, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 651
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v5, ""

    const/high16 v6, 0x41480000    # 12.5f

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v1, v5, v6, v7, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    .line 652
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v6, 0x6

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 654
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 655
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 656
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v7

    invoke-virtual {v1, v3, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 657
    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    const/16 v5, 0x1a

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v3

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    int-to-float v5, v5

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    const/16 v7, 0x66

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v6

    invoke-virtual {p0, v11}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v7

    invoke-static {v3, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 658
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 659
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v6, "\u0412\u0441\u0438\u0447\u043a\u0438 \u0437\u0430\u0435\u0434\u043d\u043e"

    const-string v7, "Everyone"

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x41900000    # 18.0f

    sget v8, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v5, v6, v7, v8, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 660
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v6, "\u0432\u0441\u0435\u043a\u0438 \u0434\u043e \u0441\u0432\u043e\u044f \ud83d\udd12"

    const-string v7, "each up to their \ud83d\udd12"

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x41400000    # 12.0f

    sget v8, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v5, v6, v7, v8, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 661
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v0, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 662
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v5, "\u2212"

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v8, 0x38

    invoke-static {v3, v5, v6, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v3

    .line 663
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v6, "+"

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v8, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v9, 0x38

    invoke-static {v5, v6, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v5

    .line 664
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-direct {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;)V

    invoke-static {v3, v6, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 665
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-direct {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;)V

    invoke-static {v5, v6, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 666
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 667
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42600000    # 56.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    const/high16 v6, 0x42600000    # 56.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    invoke-direct {v2, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 668
    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 669
    invoke-virtual {v1, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 670
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 671
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_246

    .line 672
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "\u041d\u044f\u043c\u0430 \u0441\u0432\u044a\u0440\u0437\u0430\u043d\u0438 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430."

    const-string v3, "No pads linked."

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41600000    # 14.0f

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v1, v2, v3, v5, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v3, 0xc

    .line 673
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 672
    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_246
    move v2, v0

    .line 675
    :goto_247
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_2a6

    .line 676
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 677
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    if-nez v1, :cond_27a

    .line 675
    :goto_25f
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_247

    .line 630
    :cond_263
    if-eqz v5, :cond_91

    iget-boolean v1, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    if-eqz v1, :cond_91

    .line 631
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->picture()Landroid/view/View;

    move-result-object v1

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_91

    :cond_277
    move v1, v0

    .line 636
    goto/16 :goto_ba

    .line 680
    :cond_27a
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_291

    .line 681
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 683
    :cond_291
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v5, 0xa

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 684
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v1, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->renderPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    goto :goto_25f

    .line 686
    :cond_2a6
    return-void
.end method

.method saveYt()V
    .registers 9

    .prologue
    const/16 v7, 0x20

    const/16 v6, 0xa

    const/16 v5, 0x9

    .line 1083
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1084
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 1085
    const/4 v3, 0x0

    aget-object v3, v0, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x1

    aget-object v0, v0, v4

    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v5, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_11

    .line 1087
    :cond_3b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "yt_items"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1088
    return-void
.end method

.method seek(F)V
    .registers 4

    .prologue
    .line 1906
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resuming:Z

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-nez v0, :cond_d

    .line 1915
    :cond_c
    :goto_c
    return-void

    .line 1910
    :cond_d
    :try_start_d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->duration()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int v0, v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    .line 1911
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->seekTo(I)V
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_1f} :catch_23

    .line 1914
    :goto_1f
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->headNow()V

    goto :goto_c

    .line 1912
    :catch_23
    move-exception v0

    goto :goto_1f
.end method

.method select(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V
    .registers 3

    .prologue
    .line 911
    if-nez p1, :cond_3

    .line 919
    :cond_2
    :goto_2
    return-void

    .line 914
    :cond_3
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 915
    if-ltz v0, :cond_2

    .line 916
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->selected:I

    .line 917
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    goto :goto_2
.end method

.method settings()V
    .registers 12

    .prologue
    const/high16 v10, 0x41480000    # 12.5f

    const/high16 v9, 0x41a00000    # 20.0f

    const/high16 v8, 0x41900000    # 18.0f

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 837
    new-instance v1, Landroid/app/Dialog;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 838
    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->settingsDialog:Landroid/app/Dialog;

    .line 839
    invoke-virtual {v1, v7}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 840
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 841
    const/high16 v0, 0x41b00000    # 22.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v0

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-virtual {v2, v0, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 842
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u0423\u0441\u0435\u0449\u0430\u043d\u0435"

    const-string v4, "Feel"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v3, v8, v4, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 843
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "\u0421\u0430\u043c\u043e \u0443\u0434\u0430\u0440\u0438\u0442\u0435"

    const-string v5, "Beats only"

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v6

    const-string v4, "\u0426\u044f\u043b\u0430\u0442\u0430 \u043c\u0443\u0437\u0438\u043a\u0430"

    const-string v5, "The whole music"

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v7

    iget v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    new-instance v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Feel;

    invoke-direct {v5, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Feel;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-static {v0, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->segmented(Landroid/content/Context;[Ljava/lang/String;ILcom/isaigu/gymapp/widget/XemsUi$OnIndex;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v4, 0xa

    .line 844
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 843
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 845
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u201e\u0426\u044f\u043b\u0430\u0442\u0430 \u043c\u0443\u0437\u0438\u043a\u0430\u201c \u0434\u043e\u0431\u0430\u0432\u044f \u0438 \u043c\u0435\u043b\u043e\u0434\u0438\u044f\u0442\u0430 \u043c\u0435\u0436\u0434\u0443 \u0443\u0434\u0430\u0440\u0438\u0442\u0435 \u2014 \u043f\u043e-\u0431\u044a\u0440\u0437\u043e \u0438 \u043f\u043e-\u043b\u0435\u043a\u043e \u043f\u0440\u0438 \u0441\u0432\u0435\u0442\u044a\u043b \u0437\u0432\u0443\u043a, \u043f\u043e-\u0431\u0430\u0432\u043d\u043e \u0438 \u043f\u043e-\u0434\u044a\u043b\u0431\u043e\u043a\u043e \u043f\u0440\u0438 \u0442\u044a\u043c\u0435\u043d."

    const-string v4, "\u201cThe whole music\u201d adds the melody between the hits."

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v0, v3, v10, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v4, 0x6

    .line 847
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 845
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 848
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u0417\u0432\u0443\u043a \u0441\u043f\u0440\u044f\u043c\u043e \u0442\u044f\u043b\u043e\u0442\u043e"

    const-string v4, "Sound against the body"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v3, v8, v4, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v4, 0x14

    .line 849
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 848
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 850
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, ""

    const-string v4, ""

    new-instance v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Sync;

    invoke-direct {v5, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Sync;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-static {v0, v3, v4, v9, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->stepper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FLcom/isaigu/gymapp/widget/XemsUi$OnStep;)Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    .line 851
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v4, 0xa

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 852
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u0410\u043a\u043e \u0443\u0434\u0430\u0440\u044a\u0442 \u0441\u0435 \u0443\u0441\u0435\u0449\u0430 \u043f\u0440\u0435\u0434\u0438 \u0434\u0430 \u0441\u0435 \u0447\u0443\u0435 (Bluetooth \u043a\u043e\u043b\u043e\u043d\u043a\u0430) \u2014 \u043f\u043b\u044e\u0441; \u0430\u043a\u043e \u0441\u043b\u0435\u0434 \u0442\u043e\u0432\u0430 \u2014 \u043c\u0438\u043d\u0443\u0441. \u0417\u0430\u043f\u043e\u043c\u043d\u044f \u0441\u0435."

    const-string v4, "Felt before heard (a Bluetooth speaker) \u2014 plus; after \u2014 minus. Kept."

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v0, v3, v10, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v4, 0x6

    .line 854
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 852
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 855
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v4, "Done"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 856
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Close;

    invoke-direct {v3, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Close;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 857
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/high16 v5, 0x42500000    # 52.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 858
    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 859
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 860
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 861
    if-eqz v0, :cond_162

    .line 862
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 863
    const/high16 v2, 0x440c0000    # 560.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v3, v3

    const v4, 0x3f666666    # 0.9f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, -0x2

    invoke-virtual {v0, v2, v3}, Landroid/view/Window;->setLayout(II)V

    .line 866
    :cond_162
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderInfo()V

    .line 867
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 868
    return-void
.end method

.method source(I)V
    .registers 4

    .prologue
    .line 922
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "music_src"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 923
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 924
    return-void
.end method

.method sourceRow(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .registers 12

    .prologue
    .line 468
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    .line 469
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 470
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_15e

    const v1, -0x10bbbc

    .line 471
    :goto_1b
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 472
    const/16 v2, 0x10

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 473
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v7

    invoke-virtual {v4, v2, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 474
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v5, v2

    .line 475
    if-eqz v3, :cond_163

    const/16 v2, 0x1c

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v2

    const/16 v6, 0x99

    invoke-static {v1, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v6

    const/high16 v7, 0x3fc00000    # 1.5f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v7

    invoke-static {v2, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    :goto_62
    invoke-static {v2, v1, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 477
    const/4 v1, 0x1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 478
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;

    invoke-direct {v1, p0, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 479
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 480
    const/high16 v1, 0x42e00000    # 112.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    const/high16 v2, 0x427c0000    # 63.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    invoke-virtual {p0, p3, v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->thumb(Ljava/lang/String;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;II)Landroid/view/View;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42e00000    # 112.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    const/high16 v6, 0x427c0000    # 63.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 481
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 482
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/high16 v5, 0x41700000    # 15.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v7, 0x1

    invoke-static {v1, p2, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 483
    const/4 v5, 0x2

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 484
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 485
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 486
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_16d

    const/4 v1, 0x1

    :goto_c4
    invoke-virtual {p0, p1, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stateOf(Landroid/net/Uri;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Z)[Ljava/lang/String;

    move-result-object v0

    .line 487
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v5, 0x0

    aget-object v5, v0, v5

    const/high16 v6, 0x41480000    # 12.5f

    const/4 v7, 0x1

    aget-object v0, v0, v7

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v7, 0x0

    invoke-static {v1, v5, v6, v0, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 488
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 489
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 490
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 491
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 492
    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 493
    invoke-virtual {v4, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 494
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    if-eqz v3, :cond_170

    const-string v0, "\u2713"

    move-object v2, v0

    :goto_109
    if-eqz v3, :cond_174

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO:I

    move v1, v0

    :goto_10e
    if-eqz v3, :cond_178

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->ON_ACCENT:I

    :goto_112
    const/16 v3, 0x30

    invoke-static {v5, v2, v1, v0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 495
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;

    invoke-direct {v1, p0, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 496
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 497
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_15d

    .line 498
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\u22ef"

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v0, v1, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 499
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$More;

    invoke-direct {v1, p0, p3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$More;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 500
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42400000    # 48.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    const/high16 v3, 0x42400000    # 48.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 501
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 502
    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 504
    :cond_15d
    return-object v4

    .line 470
    :cond_15e
    const v1, -0x1fb430

    goto/16 :goto_1b

    .line 476
    :cond_163
    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v2, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    goto/16 :goto_62

    .line 486
    :cond_16d
    const/4 v1, 0x0

    goto/16 :goto_c4

    .line 494
    :cond_170
    const-string v0, "\uff0b"

    move-object v2, v0

    goto :goto_109

    :cond_174
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    move v1, v0

    goto :goto_10e

    :cond_178
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    goto :goto_112
.end method

.method startAudio(I)V
    .registers 4

    .prologue
    .line 1680
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_b

    .line 1694
    :cond_a
    :goto_a
    return-void

    .line 1684
    :cond_b
    if-gez p1, :cond_13

    .line 1685
    :try_start_d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    neg-int v1, p1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->seekTo(I)V

    .line 1687
    :cond_13
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->start()V

    .line 1688
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 1689
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fitAll()V

    .line 1690
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->queueNext()V
    :try_end_23
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_23} :catch_24

    goto :goto_a

    .line 1691
    :catch_24
    move-exception v0

    .line 1692
    const-string v1, "BluetensMusic.start"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_a
.end method

.method startPending()V
    .registers 7

    .prologue
    .line 1764
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingPart:I

    .line 1765
    const/4 v1, -0x1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingPart:I

    .line 1766
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padPart:I

    .line 1767
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextOnPads(I)V

    .line 1768
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    add-int/lit16 v0, v0, 0x154

    add-int/lit8 v0, v0, -0x78

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->startLatency()I

    move-result v1

    sub-int/2addr v0, v1

    .line 1769
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    invoke-direct {v2, p0, v3, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    const/4 v3, 0x0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-long v4, v0

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1770
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1771
    return-void
.end method

.method started()V
    .registers 10

    .prologue
    const/4 v4, 0x1

    const/4 v2, 0x0

    .line 1637
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padStartAt:J

    .line 1638
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    .line 1639
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padPart:I

    .line 1640
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingPart:I

    .line 1641
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 1642
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 1643
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->autoPaused:Z

    .line 1644
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resuming:Z

    .line 1645
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1646
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    add-int/lit8 v5, v0, 0x1

    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 1648
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v1, v2

    :goto_2b
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_79

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1649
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

    .line 1650
    if-le v3, v4, :cond_75

    int-to-float v3, v3

    const v7, 0x3f333333    # 0.7f

    mul-float/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1651
    :goto_63
    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    if-lez v7, :cond_6d

    .line 1652
    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    invoke-static {v3, v7}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 1654
    :cond_6d
    iput v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    .line 1655
    if-le v3, v4, :cond_77

    move v0, v4

    :goto_72
    or-int/2addr v0, v1

    move v1, v0

    .line 1656
    goto :goto_2b

    :cond_75
    move v3, v2

    .line 1650
    goto :goto_63

    :cond_77
    move v0, v2

    .line 1655
    goto :goto_72

    .line 1657
    :cond_79
    if-eqz v1, :cond_87

    .line 1658
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;

    invoke-direct {v1, p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v6, 0xfa

    invoke-virtual {v0, v1, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1660
    :cond_87
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_90

    .line 1670
    :goto_8f
    return-void

    .line 1663
    :cond_90
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->open(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 1664
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->surfaceChanged()V

    .line 1665
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_d2

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->startLatency()I

    move-result v0

    .line 1666
    :goto_ab
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    add-int/lit16 v1, v1, 0xb40

    sub-int v0, v1, v0

    .line 1667
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;

    invoke-direct {v3, p0, v5, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$StartAudio;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-long v6, v0

    invoke-virtual {v1, v3, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1668
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;

    invoke-direct {v1, p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1669
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    goto :goto_8f

    :cond_d2
    move v0, v2

    .line 1665
    goto :goto_ab
.end method

.method stateOf(Landroid/net/Uri;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Z)[Ljava/lang/String;
    .registers 13

    .prologue
    const/4 v5, 0x2

    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 509
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    invoke-virtual {p1, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    if-nez p2, :cond_22

    .line 510
    :cond_d
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u043f\u043e\u0434\u0433\u043e\u0442\u0432\u044f\u043c\u2026"

    const-string v2, "preparing\u2026"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v7

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v8

    .line 525
    :goto_21
    return-object v0

    .line 512
    :cond_22
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-ne v0, p2, :cond_6f

    .line 513
    new-array v1, v5, [Ljava/lang/String;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    if-eqz v0, :cond_40

    const-string v0, "\u0437\u0430\u0440\u0435\u0436\u0434\u0430\u043c \u0437\u0430 \u0443\u0447\u0435\u043d\u0435\u2026"

    const-string v2, "loading to learn\u2026"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 514
    :goto_34
    aput-object v0, v1, v7

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v8

    move-object v0, v1

    .line 513
    goto :goto_21

    .line 514
    :cond_40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0443\u0447\u0430 \u00b7 "

    const-string v3, "learning \u00b7 "

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v2

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learnShare()F

    move-result v2

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " %"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_34

    .line 516
    :cond_6f
    iget-boolean v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    if-eqz v0, :cond_88

    .line 517
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u043d\u0435 \u0441\u0435 \u0447\u0435\u0442\u0435"

    const-string v2, "cannot be read"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v7

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->DANGER:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v8

    goto :goto_21

    .line 519
    :cond_88
    iget-object v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-nez v0, :cond_b0

    .line 520
    new-array v1, v5, [Ljava/lang/String;

    iget-boolean v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->learnFail:Z

    if-eqz v0, :cond_a7

    const-string v0, "\u043d\u0435 \u0441\u0435 \u0447\u0443 \u2014 \u22ef \u2192 \u201e\u041a\u0430\u0440\u0442\u0430 \u043e\u0442 \u0444\u0430\u0439\u043b\u201c"

    const-string v2, "not heard \u2014 \u22ef \u2192 \u201cMap from a file\u201d"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 521
    :goto_9a
    aput-object v0, v1, v7

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v8

    move-object v0, v1

    .line 520
    goto/16 :goto_21

    .line 521
    :cond_a7
    const-string v0, "\u0449\u0435 \u0433\u043e \u043d\u0430\u0443\u0447\u0430"

    const-string v2, "will be learned"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_9a

    .line 523
    :cond_b0
    iget-object v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v0

    div-int/lit16 v2, v0, 0x3e8

    .line 524
    iget-object v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->beat:Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;

    if-eqz v0, :cond_125

    iget-object v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->beat:Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->steady()Z

    move-result v0

    if-eqz v0, :cond_125

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->beat:Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->bpm:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " BPM \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 525
    :goto_e5
    new-array v1, v5, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u2713 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v4, "%d:%02d"

    new-array v5, v5, [Ljava/lang/Object;

    div-int/lit8 v6, v2, 0x3c

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v7

    rem-int/lit8 v2, v2, 0x3c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v5, v8

    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v7

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v8

    move-object v0, v1

    goto/16 :goto_21

    .line 524
    :cond_125
    const-string v0, ""

    goto :goto_e5
.end method

.method stopped()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 2016
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 2017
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

    .line 2018
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x1

    if-le v1, v3, :cond_11

    .line 2019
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

    .line 2022
    :cond_5b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2023
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->releasePlayers()V

    .line 2024
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->closeFull()V

    .line 2025
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    .line 2026
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padPart:I

    .line 2027
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingPart:I

    .line 2028
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 2029
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->autoPaused:Z

    .line 2030
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resuming:Z

    .line 2031
    return-void
.end method

.method store(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V
    .registers 16

    .prologue
    const/4 v7, 0x0

    .line 1253
    iget v6, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    .line 1254
    new-array v3, v6, [F

    .line 1255
    new-array v4, v6, [F

    .line 1256
    new-array v5, v6, [F

    move v1, v7

    .line 1257
    :goto_a
    if-ge v1, v6, :cond_3b

    .line 1258
    iget-object v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->loudRms:[F

    aget v0, v0, v1

    float-to-double v8, v0

    .line 1259
    const-wide/16 v10, 0x0

    cmpl-double v0, v8, v10

    if-lez v0, :cond_35

    const-wide/high16 v10, 0x4034000000000000L    # 20.0

    invoke-static {v8, v9}, Ljava/lang/Math;->log10(D)D

    move-result-wide v8

    mul-double/2addr v8, v10

    double-to-float v0, v8

    :goto_1f
    aput v0, v3, v1

    .line 1260
    iget-object v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->rhythm:[F

    aget v0, v0, v1

    aput v0, v4, v1

    .line 1261
    iget-object v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    if-eqz v0, :cond_38

    iget-object v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    aget v0, v0, v1

    :goto_2f
    aput v0, v5, v1

    .line 1257
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_a

    .line 1259
    :cond_35
    const/high16 v0, -0x3d380000    # -100.0f

    goto :goto_1f

    .line 1261
    :cond_38
    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_2f

    .line 1264
    :cond_3b
    :try_start_3b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v2, p3

    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->save(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;[F[F[FI)V
    :try_end_4b
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_4b} :catch_54

    .line 1268
    :goto_4b
    invoke-static {v3, v4, v5, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->analyse([F[F[FI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    move-result-object v0

    iput-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    .line 1269
    iput-boolean v7, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    .line 1270
    return-void

    .line 1265
    :catch_54
    move-exception v0

    .line 1266
    const-string v1, "BluetensMusic.store"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4b
.end method

.method surfaceChanged()V
    .registers 3

    .prologue
    .line 1673
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_14

    .line 1674
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->current()Landroid/view/Surface;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->surface(Landroid/view/Surface;)V

    .line 1675
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fitAll()V

    .line 1677
    :cond_14
    return-void
.end method

.method syncChange(I)V
    .registers 7

    .prologue
    .line 2059
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    .line 2060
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

    .line 2061
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    if-ne v1, v0, :cond_1a

    .line 2072
    :goto_19
    return-void

    .line 2064
    :cond_1a
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "music_sync"

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2065
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v1, :cond_49

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v1, :cond_49

    .line 2067
    :try_start_33
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I

    move-result v3

    iget v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    sub-int v0, v4, v0

    sub-int v0, v3, v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->seekTo(I)V
    :try_end_49
    .catch Ljava/lang/Throwable; {:try_start_33 .. :try_end_49} :catch_4d

    .line 2071
    :cond_49
    :goto_49
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderInfo()V

    goto :goto_19

    .line 2068
    :catch_4d
    move-exception v0

    goto :goto_49
.end method

.method thumb(Ljava/lang/String;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;II)Landroid/view/View;
    .registers 14

    .prologue
    const/4 v8, -0x1

    const/high16 v4, 0x41200000    # 10.0f

    const/4 v7, 0x1

    const v6, -0x1fb430

    const/4 v3, 0x0

    .line 773
    new-instance v1, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 774
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 775
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_43

    const v0, -0xe5e5e6

    :goto_1f
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v0, v2, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 776
    invoke-virtual {v1, v7}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 777
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_60

    .line 778
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->thumbs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 779
    if-eqz v0, :cond_4a

    .line 780
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_41
    move-object v0, v1

    .line 795
    :goto_42
    return-object v0

    .line 775
    :cond_43
    const/16 v0, 0x33

    invoke-static {v6, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v0

    goto :goto_1f

    .line 782
    :cond_4a
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 783
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;

    invoke-direct {v2, p0, p1, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Landroid/widget/ImageView;)V

    const-string v3, "xems-yt-thumb"

    invoke-direct {v0, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 784
    invoke-virtual {v0, v7}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 785
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_41

    .line 789
    :cond_60
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 790
    const/16 v0, 0x33

    invoke-static {v6, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v0

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v0, v2, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 791
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    if-eqz p2, :cond_b3

    iget-boolean v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    if-eqz v0, :cond_b3

    const-string v0, "\u25b6"

    :goto_87
    const/high16 v3, 0x41900000    # 18.0f

    int-to-float v4, p4

    const/high16 v5, 0x40400000    # 3.0f

    div-float/2addr v4, v5

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-virtual {v5}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v2, v0, v3, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 793
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 794
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v1

    .line 795
    goto :goto_42

    .line 791
    :cond_b3
    const-string v0, "\u266a"

    goto :goto_87
.end method

.method thumbed(Ljava/lang/String;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .registers 5

    .prologue
    .line 825
    if-nez p3, :cond_3

    .line 832
    :cond_2
    :goto_2
    return-void

    .line 828
    :cond_3
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->thumbs:Ljava/util/Map;

    invoke-interface {v0, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 829
    invoke-virtual {p2}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 830
    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_2
.end method

.method titled(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 1127
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_7

    .line 1143
    :cond_6
    :goto_6
    return-void

    .line 1130
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 1131
    const/4 v2, 0x0

    aget-object v2, v0, v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 1132
    const/4 v2, 0x1

    aput-object p2, v0, v2

    goto :goto_d

    .line 1135
    :cond_26
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1136
    if-eqz v0, :cond_3a

    .line 1137
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 1139
    :cond_3a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->saveYt()V

    .line 1140
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-nez v0, :cond_6

    .line 1141
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    goto :goto_6
.end method

.method toggle(Landroid/net/Uri;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 1323
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_b

    .line 1339
    :cond_a
    :goto_a
    return-void

    .line 1326
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_34

    .line 1327
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_2f

    .line 1328
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u0414\u043e 10 \u0437\u0430\u043f\u0438\u0441\u0430 \u0432 \u043f\u043b\u0435\u0439\u043b\u0438\u0441\u0442\u0430."

    const-string v2, "Up to 10 items."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1329
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_a

    .line 1332
    :cond_2f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1334
    :cond_34
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1335
    if-eqz v0, :cond_44

    .line 1336
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 1338
    :cond_44
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_a
.end method

.method totalMs()J
    .registers 6

    .prologue
    .line 241
    const-wide/16 v0, 0x0

    .line 242
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v2, :cond_29

    .line 243
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-wide v2, v0

    :goto_d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 244
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    add-int/2addr v0, v1

    int-to-long v0, v0

    add-long/2addr v0, v2

    move-wide v2, v0

    .line 245
    goto :goto_d

    .line 246
    :cond_26
    const-wide/16 v0, 0xbb8

    add-long/2addr v0, v2

    .line 248
    :cond_29
    return-wide v0
.end method

.method tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;
    .registers 5

    .prologue
    .line 192
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-nez v0, :cond_16

    .line 193
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeEvents;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeEvents;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-direct {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;-><init>(Landroid/app/Activity;Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;Landroid/content/SharedPreferences;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    .line 195
    :cond_16
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    return-object v0
.end method

.method tubeHost(Z)Landroid/view/View;
    .registers 10

    .prologue
    const/4 v4, 0x0

    const/4 v3, -0x1

    const/high16 v7, 0x42400000    # 48.0f

    const/high16 v6, 0x41000000    # 8.0f

    .line 742
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 743
    const/high16 v1, -0x1000000

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2, v4, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 744
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->attach(Landroid/view/ViewGroup;Landroid/view/ViewGroup$LayoutParams;)V

    .line 746
    if-eqz p1, :cond_64

    .line 747
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "\u26f6"

    const/high16 v3, -0x67000000

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v1, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    .line 748
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 749
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    const v5, 0x800035

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 750
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 751
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 752
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 754
    :cond_64
    return-object v0
.end method

.method uploadLeft()I
    .registers 10

    .prologue
    const/4 v3, 0x0

    .line 311
    .line 312
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v2, v3

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 313
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->bytes:[B

    array-length v0, v0

    add-int/2addr v0, v2

    move v2, v0

    .line 314
    goto :goto_8

    .line 316
    :cond_1a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move v4, v3

    :goto_23
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5b

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    move v5, v3

    move v6, v3

    .line 318
    :goto_31
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    invoke-static {v1, v8}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-ge v5, v1, :cond_53

    .line 319
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->bytes:[B

    array-length v1, v1

    add-int/2addr v6, v1

    .line 318
    add-int/lit8 v1, v5, 0x1

    move v5, v1

    goto :goto_31

    .line 321
    :cond_53
    sub-int v0, v2, v6

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v4, v0

    .line 322
    goto :goto_23

    .line 323
    :cond_5b
    return v4
.end method

.method view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;
    .registers 11

    .prologue
    .line 993
    if-eqz p1, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_a

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-nez v0, :cond_c

    .line 994
    :cond_a
    const/4 v0, 0x0

    .line 1021
    :goto_b
    return-object v0

    .line 996
    :cond_c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 997
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;-><init>()V

    .line 998
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v0

    iput v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    .line 999
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_25
    :goto_25
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 1000
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    if-ne v1, v3, :cond_25

    .line 1003
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3d
    :goto_3d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_75

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 1004
    iget v6, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v7, 0x4

    if-eq v6, v7, :cond_3d

    .line 1007
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    invoke-direct {v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;-><init>()V

    .line 1008
    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->fromMs:I

    iget v8, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    add-int/2addr v7, v8

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v8, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    sub-int/2addr v7, v8

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    .line 1009
    iget v7, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    .line 1010
    iget v7, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    .line 1011
    iget v7, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    .line 1012
    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    iput v1, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    .line 1013
    iget-object v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3d

    .line 1015
    :cond_75
    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    add-int/2addr v1, v5

    iput v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    .line 1016
    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    add-int/2addr v1, v5

    iput v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    .line 1017
    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    add-int/2addr v1, v5

    iput v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    .line 1018
    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->coarse:I

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->coarse:I

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->coarse:I

    goto :goto_25

    .line 1020
    :cond_9d
    iget v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    if-lez v0, :cond_b8

    iget v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    add-int/2addr v0, v1

    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    add-int/2addr v0, v1

    int-to-long v0, v0

    const-wide/32 v4, 0xea60

    mul-long/2addr v0, v4

    iget v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    int-to-long v4, v3

    div-long/2addr v0, v4

    long-to-int v0, v0

    :goto_b3
    iput v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->perMinute:I

    move-object v0, v2

    .line 1021
    goto/16 :goto_b

    .line 1020
    :cond_b8
    const/4 v0, 0x0

    goto :goto_b3
.end method

.method watch()V
    .registers 15

    .prologue
    const-wide/16 v12, 0x28

    const-wide/16 v10, 0x0

    .line 1774
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_b

    .line 1825
    :goto_a
    return-void

    .line 1777
    :cond_b
    iget v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 1778
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 1779
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_19
    :goto_19
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_59

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1780
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v1, :cond_19

    .line 1781
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 1782
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    if-eqz v1, :cond_57

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_45
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v3, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_19

    :cond_57
    const/4 v1, 0x0

    goto :goto_45

    .line 1785
    :cond_59
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_81

    .line 1786
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->autoPaused:Z

    if-eqz v0, :cond_74

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resuming:Z

    if-nez v0, :cond_74

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_74

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->ready()Z

    move-result v0

    if-eqz v0, :cond_74

    .line 1787
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resume()V

    .line 1789
    :cond_74
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;

    invoke-direct {v1, p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_a

    .line 1792
    :cond_81
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingPart:I

    if-ltz v0, :cond_94

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_94

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->ready()Z

    move-result v0

    if-eqz v0, :cond_94

    .line 1793
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->startPending()V

    .line 1795
    :cond_94
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v0, :cond_ac

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_ac

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->stalled()Z

    move-result v0

    if-eqz v0, :cond_ac

    .line 1796
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pause()V

    .line 1797
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->autoPaused:Z

    goto/16 :goto_a

    .line 1800
    :cond_ac
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padPart:I

    add-int/lit8 v1, v0, 0x1

    .line 1801
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v0, :cond_119

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_119

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_119

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_119

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingPart:I

    if-gez v0, :cond_119

    .line 1803
    :try_start_c8
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 1804
    const-wide/16 v2, -0x1

    .line 1805
    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    iget v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    if-ne v5, v8, :cond_130

    .line 1806
    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->fromMs:I

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-long v2, v2

    .line 1810
    :cond_e2
    :goto_e2
    cmp-long v5, v2, v10

    if-gez v5, :cond_ec

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    if-ne v0, v5, :cond_119

    .line 1811
    :cond_ec
    const-wide/16 v8, 0x0

    invoke-static {v8, v9, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    add-long/2addr v2, v6

    const-wide/16 v8, 0x78

    add-long/2addr v2, v8

    .line 1812
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    int-to-long v8, v0

    sub-long/2addr v2, v8

    const-wide/16 v8, 0x12c

    sub-long/2addr v2, v8

    sub-long/2addr v2, v12

    .line 1813
    sub-long v8, v2, v6

    const-wide/16 v10, 0x50

    cmp-long v0, v8, v10

    if-gtz v0, :cond_119

    .line 1814
    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padPart:I

    .line 1815
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$NextOnPads;

    invoke-direct {v5, p0, v4, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$NextOnPads;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    const-wide/16 v8, 0x0

    sub-long/2addr v2, v6

    invoke-static {v8, v9, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-virtual {v0, v5, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_119
    .catch Ljava/lang/Throwable; {:try_start_c8 .. :try_end_119} :catch_14b

    .line 1821
    :cond_119
    :goto_119
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->headNow()V

    .line 1822
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderClock()V

    .line 1823
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->renderFull()V

    .line 1824
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;

    invoke-direct {v1, p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    invoke-virtual {v0, v1, v12, v13}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_a

    .line 1807
    :cond_130
    :try_start_130
    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    iget v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v8, v8, 0x1

    if-ne v5, v8, :cond_e2

    iget-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->chained:Z

    if-eqz v5, :cond_e2

    .line 1808
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->duration()I

    move-result v2

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I
    :try_end_147
    .catch Ljava/lang/Throwable; {:try_start_130 .. :try_end_147} :catch_14b

    move-result v3

    sub-int/2addr v2, v3

    int-to-long v2, v2

    goto :goto_e2

    .line 1818
    :catch_14b
    move-exception v0

    goto :goto_119
.end method

.method ytAdd()V
    .registers 6

    .prologue
    const/4 v2, 0x0

    .line 1027
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_c

    .line 1050
    :cond_b
    :goto_b
    return-void

    .line 1030
    :cond_c
    const-string v1, ""

    .line 1032
    :try_start_e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "clipboard"

    invoke-virtual {v0, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1033
    if-eqz v0, :cond_5c

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    .line 1034
    :goto_20
    if-eqz v0, :cond_ae

    invoke-virtual {v0}, Landroid/content/ClipData;->getItemCount()I

    move-result v3

    if-lez v3, :cond_ae

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v3

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-virtual {v3, v4}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_ae

    .line 1035
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-virtual {v0, v3}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    :try_end_47
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_47} :catch_5e

    move-result-object v0

    .line 1039
    :goto_48
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->idOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1040
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_61

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->hasYt(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_61

    .line 1041
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytAdded(Ljava/lang/String;)V

    goto :goto_b

    :cond_5c
    move-object v0, v2

    .line 1033
    goto :goto_20

    .line 1037
    :catch_5e
    move-exception v0

    move-object v0, v1

    goto :goto_48

    .line 1044
    :cond_61
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1045
    const-string v1, "https://youtu.be/\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1046
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1047
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u041b\u0438\u043d\u043a \u043a\u044a\u043c \u043a\u043b\u0438\u043f \u0432 YouTube"

    const-string v4, "A YouTube link"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v3, "\u0414\u043e\u0431\u0430\u0432\u0438"

    const-string v4, "Add"

    .line 1048
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtTyped;

    invoke-direct {v4, p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtTyped;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/widget/EditText;)V

    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043a\u0430\u0437"

    const-string v3, "Cancel"

    .line 1049
    invoke-static {v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto/16 :goto_b

    :cond_ae
    move-object v0, v1

    goto :goto_48
.end method

.method ytAdded(Ljava/lang/String;)V
    .registers 7

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 1062
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xb

    if-eq v0, v1, :cond_1c

    .line 1063
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u0422\u043e\u0432\u0430 \u043d\u0435 \u0435 \u043b\u0438\u043d\u043a \u043a\u044a\u043c \u043a\u043b\u0438\u043f \u0432 YouTube."

    const-string v2, "That is not a YouTube clip link."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1064
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1080
    :goto_1b
    return-void

    .line 1067
    :cond_1c
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->hasYt(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_45

    .line 1068
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    aput-object p1, v1, v3

    const-string v2, ""

    aput-object v2, v1, v4

    invoke-interface {v0, v3, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1069
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->saveYt()V

    .line 1070
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Title;

    invoke-direct {v1, p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Title;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V

    const-string v2, "xems-yt-title"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1071
    invoke-virtual {v0, v4}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1072
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1074
    :cond_45
    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1075
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_60

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0xa

    if-ge v1, v2, :cond_60

    .line 1076
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1078
    :cond_60
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1079
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_1b
.end method

.method ytForget(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 1091
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_b

    .line 1102
    :cond_a
    :goto_a
    return-void

    .line 1094
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_14
    if-ltz v1, :cond_30

    .line 1095
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 1096
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1094
    :cond_2c
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_14

    .line 1099
    :cond_30
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->saveYt()V

    .line 1100
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1101
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_a
.end method

.method ytName(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v3, 0x1

    .line 1146
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 1147
    const/4 v2, 0x0

    aget-object v2, v0, v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    aget-object v2, v0, v3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_7

    .line 1148
    aget-object v0, v0, v3

    .line 1151
    :goto_26
    return-object v0

    :cond_27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "YouTube \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_26
.end method
