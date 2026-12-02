.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;
.super Ljava/lang/Object;
.source "BluetensMusicTab.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeEvents;,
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
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Speaker;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Log;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShowTube;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$CopyLog;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Retry;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Close;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeBack;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Feel;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$MoreItem;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtTyped;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Title;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Titled;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShareMap;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileFor;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ReadFile;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileRead;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Added;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Render;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Rendered;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Sync;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Clear;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FromFile;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Learn;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtForget;
    }
.end annotation


# static fields
.field static final AUDIO_LATENCY_MS:I = 0x78

.field static final BLE_MS:I = 0x28

.field static final MAX_FILES:I = 0x258

.field static final MAX_SONGS:I = 0xa

.field static final NUDGE_MS:I = 0x12c

.field static final PART_MS:I = 0x7530

.field static final PREFETCH:I = 0x2

.field static final PRE_MS:I = 0x12c

.field static final RAMP_SHARE:F = 0.7f

.field static final RESUME:Ljava/lang/String; = "XMRS"

.field static final RESYNC_FILE:Ljava/lang/String; = "XSR"

.field static final RESYNC_MS:I = 0x5dc

.field static final SEG_MS:I = 0x1d4c0

.field static final SYNC_MAX_MS:I = 0x258

.field static final SYNC_STEP_MS:I = 0x14

.field static final TAIL_MS:I = 0xbb8

.field static final TAIL_NEXT_MS:I = 0x4e20

.field static final TAIL_PART_MS:I = 0x1f40

.field static final TAIL_SEG_MS:I = 0x4e20

.field static final UPLOAD_BPS:I = 0x2bc

.field static final WATCH_MS:I = 0x32

.field static localLatency:I


# instance fields
.field alignFrom:I

.field alignSongStart:I

.field aligning:Z

.field final app:Landroid/content/Context;

.field autoPaused:Z

.field buildToken:I

.field building:Z

.field chained:Z

.field clockFixMs:I

.field clockSeq:I

.field clockText:Landroid/widget/TextView;

.field clockWarned:Z

.field correcting:Z

.field cut:Z

.field feel:I

.field final heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

.field final lags:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field lastHeard:I

.field lastHeardAt:J

.field lastNote:J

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

.field mapDelta:I

.field final maps:Ljava/io/File;

.field mediaDue:Z

.field mediaStartedAt:J

.field nextHearAt:J

.field nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

.field nextStatAt:J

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

.field ourSeekAt:J

.field final padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

.field final padFail:Ljava/util/Map;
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

.field padNs:J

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

.field pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

.field rateNow:F

.field reading:Landroid/net/Uri;

.field readyRow:Landroid/widget/LinearLayout;

.field resumeArmed:Z

.field resuming:Z

.field resyncing:Z

.field seenStarts:I

.field seg:I

.field segFrom:I

.field segSongStart:I

.field selected:I

.field settingsDialog:Landroid/app/Dialog;

.field signature:Ljava/lang/String;

.field song:I

.field speakerMs:I

.field speakerText:Landroid/widget/TextView;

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

.field switchedTo:I

.field sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

.field syncBadge:Landroid/widget/TextView;

.field syncErr:I

.field syncMs:I

.field syncState:I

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

.field final tries:Ljava/util/Map;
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

.field tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

.field tubeStopTicks:I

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
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 1871
    const/4 v0, -0x1

    sput v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->localLatency:I

    return-void
.end method

.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;)V
    .registers 12

    .prologue
    const/4 v9, 0x2

    const/4 v8, 0x1

    const/4 v3, -0x1

    const/4 v2, 0x0

    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    .line 120
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    .line 122
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    .line 123
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    .line 124
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    .line 125
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    .line 130
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    .line 131
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    .line 133
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    .line 134
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tries:Ljava/util/Map;

    .line 147
    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingPart:I

    .line 148
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    .line 156
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pauseStr:Ljava/util/Map;

    .line 160
    iput-boolean v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    .line 174
    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    .line 183
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->thumbs:Ljava/util/Map;

    .line 1861
    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seenStarts:I

    .line 1868
    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->switchedTo:I

    .line 1869
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rateNow:F

    .line 1874
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    .line 1875
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    .line 1876
    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockSeq:I

    .line 1882
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lags:Ljava/util/ArrayList;

    .line 187
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    .line 188
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    .line 189
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->prefs:Landroid/content/SharedPreferences;

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    .line 190
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "bt_speaker_ms"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerMs:I

    .line 191
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v3, "xems_bluetens_maps"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    .line 192
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    .line 193
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "music_feel"

    invoke-interface {v0, v1, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    .line 194
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    .line 195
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

    :goto_d4
    if-ge v0, v3, :cond_f4

    aget-object v4, v1, v0

    .line 196
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_f1

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    const/16 v6, 0xa

    if-ge v5, v6, :cond_f1

    .line 197
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 195
    :cond_f1
    add-int/lit8 v0, v0, 0x1

    goto :goto_d4

    .line 200
    :cond_f4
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

    :goto_106
    if-ge v1, v4, :cond_133

    aget-object v0, v3, v1

    .line 201
    const-string v5, "\t"

    invoke-virtual {v0, v5, v9}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 202
    aget-object v5, v0, v2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0xb

    if-ne v5, v6, :cond_12c

    .line 203
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    new-array v6, v9, [Ljava/lang/String;

    aget-object v7, v0, v2

    aput-object v7, v6, v2

    array-length v7, v0

    if-le v7, v8, :cond_130

    aget-object v0, v0, v8

    :goto_127
    aput-object v0, v6, v8

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 200
    :cond_12c
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_106

    .line 203
    :cond_130
    const-string v0, ""

    goto :goto_127

    .line 206
    :cond_133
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
    .line 1732
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1733
    const/4 v1, 0x0

    .line 1735
    const/4 v0, 0x0

    move v5, v0

    :goto_8
    :try_start_8
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_88

    if-nez v1, :cond_88

    .line 1736
    invoke-interface {p2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    .line 1737
    invoke-virtual {v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v3

    .line 1738
    const/4 v2, 0x0

    move v4, v2

    :goto_1e
    if-ge v4, v3, :cond_93

    .line 1739
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    const/16 v2, 0x258

    if-lt v0, v2, :cond_2e

    .line 1740
    const/4 v0, 0x1

    .line 1735
    :goto_29
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    move v1, v0

    goto :goto_8

    .line 1743
    :cond_2e
    const v0, 0x1d4c0

    add-int/2addr v0, v4

    add-int/lit16 v2, v3, -0x7530

    if-lt v0, v2, :cond_71

    move v2, v3

    .line 1744
    :goto_37
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_77

    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;

    const/16 v8, 0xbb8

    const/4 v9, 0x0

    const/16 v10, 0x4e20

    invoke-direct {v0, v8, v9, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;-><init>(III)V

    .line 1746
    :goto_47
    new-instance v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    invoke-direct {v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;-><init>()V

    .line 1747
    iput v5, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    .line 1748
    iput v4, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->fromMs:I

    .line 1749
    iput v2, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->toMs:I

    .line 1750
    invoke-static {v7, v4, v2, p3, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->part(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;IIILcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v0

    iput-object v0, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    .line 1751
    iget-object v0, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->text:Ljava/lang/String;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ascii(Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->bytes:[B

    .line 1752
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->file(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    .line 1753
    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v4, v2

    .line 1755
    goto :goto_1e

    .line 1743
    :cond_71
    const v0, 0x1d4c0

    add-int/2addr v0, v4

    move v2, v0

    goto :goto_37

    .line 1745
    :cond_77
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;

    const/4 v8, 0x0

    const/16 v9, 0x12c

    const/16 v10, 0x4e20

    invoke-direct {v0, v8, v9, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;-><init>(III)V
    :try_end_81
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_81} :catch_82

    goto :goto_47

    .line 1757
    :catch_82
    move-exception v0

    .line 1758
    const-string v2, "BluetensMusic.build"

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1760
    :cond_88
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;

    invoke-direct {v2, p0, p1, v6, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILjava/util/List;Z)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1761
    return-void

    :cond_93
    move v0, v1

    goto :goto_29
.end method

.method static file(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 218
    rem-int/lit8 v0, p0, 0x2

    if-nez v0, :cond_7

    const-string v0, "XSA"

    :goto_6
    return-object v0

    :cond_7
    const-string v0, "XSB"

    goto :goto_6
.end method

.method static hasVideo(Landroid/content/Context;Landroid/net/Uri;)Z
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 1663
    new-instance v2, Landroid/media/MediaExtractor;

    invoke-direct {v2}, Landroid/media/MediaExtractor;-><init>()V

    .line 1665
    const/4 v1, 0x0

    :try_start_7
    invoke-virtual {v2, p0, p1, v1}, Landroid/media/MediaExtractor;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V

    move v1, v0

    .line 1666
    :goto_b
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v3

    if-ge v1, v3, :cond_2d

    .line 1667
    invoke-virtual {v2, v1}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v3

    const-string v4, "mime"

    invoke-virtual {v3, v4}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1668
    if-eqz v3, :cond_2a

    const-string v4, "video/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_22} :catch_31
    .catchall {:try_start_7 .. :try_end_22} :catchall_36

    move-result v3

    if-eqz v3, :cond_2a

    .line 1669
    const/4 v0, 0x1

    .line 1674
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    .line 1676
    :goto_29
    return v0

    .line 1666
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 1674
    :cond_2d
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    goto :goto_29

    .line 1672
    :catch_31
    move-exception v1

    .line 1674
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    goto :goto_29

    :catchall_36
    move-exception v0

    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    .line 1675
    throw v0
.end method

.method static loadThumb(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Landroid/widget/ImageView;)V
    .registers 10

    .prologue
    .line 903
    const/4 v1, 0x0

    .line 904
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

    .line 906
    :try_start_21
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_85

    .line 907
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

    .line 908
    const/16 v3, 0x1770

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 909
    const/16 v3, 0x1770

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 910
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 911
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 912
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 913
    const/16 v4, 0x2000

    new-array v4, v4, [B

    .line 915
    :goto_67
    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_7f

    .line 916
    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_71
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_71} :catch_72

    goto :goto_67

    .line 922
    :catch_72
    move-exception v0

    move-object v0, v1

    .line 924
    :goto_74
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;

    invoke-direct {v2, p0, p1, p2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 925
    return-void

    .line 918
    :cond_7f
    :try_start_7f
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 919
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 921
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
    .line 1518
    const/4 v0, 0x0

    .line 1520
    :try_start_1
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    invoke-static {v1, p2}, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine;->buildEnvelope(Landroid/content/Context;Landroid/net/Uri;)Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_6} :catch_12

    move-result-object v0

    .line 1524
    :goto_7
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileRead;

    invoke-direct {v2, p0, p1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileRead;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1525
    return-void

    .line 1521
    :catch_12
    move-exception v1

    .line 1522
    const-string v2, "BluetensMusic.readFile"

    invoke-static {v2, v1}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_7
.end method

.method static render(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;II)V
    .registers 13

    .prologue
    .line 2298
    const/4 v0, 0x0

    .line 2300
    :try_start_1
    iget-object v1, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    add-int/lit16 v2, p3, 0x7d0

    invoke-static {v2, p4}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;

    const/4 v5, 0x0

    const/16 v6, 0x12c

    const/16 v7, 0x4e20

    invoke-direct {v4, v5, v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;-><init>(III)V

    invoke-static {v1, p3, v2, v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->part(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;IIILcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v1

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->text:Ljava/lang/String;

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ascii(Ljava/lang/String;)[B
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1e} :catch_2a

    move-result-object v0

    .line 2305
    :goto_1f
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Rendered;

    invoke-direct {v2, p0, p1, p3, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Rendered;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II[B)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2306
    return-void

    .line 2302
    :catch_2a
    move-exception v1

    .line 2303
    const-string v2, "BluetensMusic.resync"

    invoke-static {v2, v1}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1f
.end method

.method static title(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 1314
    const-string v1, ""

    .line 1316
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

    .line 1317
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 1318
    const/16 v2, 0x1770

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1319
    const/16 v2, 0x1770

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1320
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 1321
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1322
    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 1324
    :goto_37
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_4f

    .line 1325
    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_41} :catch_42

    goto :goto_37

    .line 1329
    :catch_42
    move-exception v0

    move-object v0, v1

    .line 1331
    :goto_44
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Titled;

    invoke-direct {v2, p0, p1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Titled;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1332
    return-void

    .line 1327
    :cond_4f
    :try_start_4f
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 1328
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
    .line 209
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static work(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;Ljava/lang/String;)V
    .registers 19

    .prologue
    .line 1615
    new-instance v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    invoke-direct {v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;-><init>()V

    .line 1616
    move-object/from16 v0, p1

    iput-object v0, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    .line 1617
    move-object/from16 v0, p2

    iput-object v0, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 1618
    const-string v2, "yt"

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    .line 1619
    if-eqz v10, :cond_1f

    .line 1620
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    .line 1623
    :cond_1f
    :try_start_1f
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1624
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->load(Ljava/io/File;Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;

    move-result-object v2

    .line 1625
    if-nez v2, :cond_4a

    if-eqz v10, :cond_4a

    iget-object v4, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    invoke-static {v4, v5, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMapShare;->fetch(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4a

    .line 1626
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->load(Ljava/io/File;Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;

    move-result-object v2

    .line 1627
    const/4 v4, 0x1

    iput-boolean v4, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->fromLibrary:Z

    .line 1629
    :cond_4a
    if-nez v10, :cond_58

    .line 1630
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    move-object/from16 v0, p1

    invoke-static {v4, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->hasVideo(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v4

    iput-boolean v4, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    .line 1632
    :cond_58
    if-eqz v2, :cond_77

    .line 1633
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->db:[F

    iget-object v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->rhythm:[F

    iget-object v5, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->tone:[F

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->n:I

    invoke-static {v3, v4, v5, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->analyse([F[F[FI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    move-result-object v2

    iput-object v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;
    :try_end_68
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_68} :catch_d5
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_68} :catch_e0

    .line 1659
    :cond_68
    :goto_68
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;

    move-object/from16 v0, p0

    invoke-direct {v3, v0, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1660
    return-void

    .line 1634
    :cond_77
    if-nez v10, :cond_68

    .line 1635
    :try_start_79
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    move-object/from16 v0, p1

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine;->buildEnvelope(Landroid/content/Context;Landroid/net/Uri;)Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;

    move-result-object v11

    .line 1636
    if-eqz v11, :cond_dc

    iget v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    const/4 v4, 0x1

    if-le v2, v4, :cond_dc

    .line 1637
    iget v8, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    .line 1638
    new-array v5, v8, [F

    .line 1639
    new-array v6, v8, [F

    .line 1640
    new-array v7, v8, [F

    .line 1641
    const/4 v2, 0x0

    move v4, v2

    :goto_94
    if-ge v4, v8, :cond_c5

    .line 1642
    iget-object v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->loudRms:[F

    aget v2, v2, v4

    float-to-double v12, v2

    .line 1643
    const-wide/16 v14, 0x0

    cmpl-double v2, v12, v14

    if-lez v2, :cond_bf

    const-wide/high16 v14, 0x4034000000000000L    # 20.0

    invoke-static {v12, v13}, Ljava/lang/Math;->log10(D)D

    move-result-wide v12

    mul-double/2addr v12, v14

    double-to-float v2, v12

    :goto_a9
    aput v2, v5, v4

    .line 1644
    iget-object v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->rhythm:[F

    aget v2, v2, v4

    aput v2, v6, v4

    .line 1645
    iget-object v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    if-eqz v2, :cond_c2

    iget-object v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    aget v2, v2, v4

    :goto_b9
    aput v2, v7, v4

    .line 1641
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_94

    .line 1643
    :cond_bf
    const/high16 v2, -0x3d380000    # -100.0f

    goto :goto_a9

    .line 1645
    :cond_c2
    const/high16 v2, 0x3f000000    # 0.5f

    goto :goto_b9

    .line 1647
    :cond_c5
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    move-object/from16 v4, p2

    invoke-static/range {v2 .. v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->save(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;[F[F[FI)V

    .line 1648
    invoke-static {v5, v6, v7, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->analyse([F[F[FI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    move-result-object v2

    iput-object v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;
    :try_end_d4
    .catch Ljava/io/IOException; {:try_start_79 .. :try_end_d4} :catch_d5
    .catch Ljava/lang/Throwable; {:try_start_79 .. :try_end_d4} :catch_e0

    goto :goto_68

    .line 1653
    :catch_d5
    move-exception v2

    .line 1654
    if-nez v10, :cond_ed

    const/4 v2, 0x1

    :goto_d9
    iput-boolean v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    goto :goto_68

    .line 1650
    :cond_dc
    const/4 v2, 0x1

    :try_start_dd
    iput-boolean v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z
    :try_end_df
    .catch Ljava/io/IOException; {:try_start_dd .. :try_end_df} :catch_d5
    .catch Ljava/lang/Throwable; {:try_start_dd .. :try_end_df} :catch_e0

    goto :goto_68

    .line 1655
    :catch_e0
    move-exception v2

    .line 1656
    const-string v3, "BluetensMusic.analyse"

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1657
    if-nez v10, :cond_ef

    const/4 v2, 0x1

    :goto_e9
    iput-boolean v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    goto/16 :goto_68

    .line 1654
    :cond_ed
    const/4 v2, 0x0

    goto :goto_d9

    .line 1657
    :cond_ef
    const/4 v2, 0x0

    goto :goto_e9
.end method

.method static ytUri(Ljava/lang/String;)Landroid/net/Uri;
    .registers 3

    .prologue
    .line 248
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
    .line 1820
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_7

    .line 1824
    :goto_6
    return-void

    .line 1823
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
    .line 1827
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_7

    .line 1838
    :goto_6
    return-void

    .line 1830
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/dialog/MusicPlaylistStorage;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    .line 1831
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

    .line 1832
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1833
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_6

    .line 1836
    :cond_2e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1837
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_6
.end method

.method analysed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V
    .registers 4

    .prologue
    .line 1680
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_7

    .line 1697
    :goto_6
    return-void

    .line 1683
    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 1684
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_22

    .line 1685
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4b

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_20
    iput-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 1687
    :cond_22
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1688
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 1689
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 1690
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-nez v0, :cond_3a

    .line 1691
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->autoLearn()V

    .line 1693
    :cond_3a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_45

    .line 1694
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1696
    :cond_45
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_6

    .line 1685
    :cond_4b
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nameOf(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    goto :goto_20
.end method

.method audioLatency()I
    .registers 3

    .prologue
    .line 2397
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->measuredLatency()I

    move-result v0

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerMs:I

    add-int/2addr v0, v1

    return v0
.end method

.method autoLearn()V
    .registers 4

    .prologue
    .line 1135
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

    .line 1145
    :cond_1a
    :goto_1a
    return-void

    .line 1138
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

    .line 1139
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1140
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

    .line 1141
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learn(Ljava/lang/String;)V

    goto :goto_1a
.end method

.method built(ILjava/util/List;Z)V
    .registers 8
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
    .line 1764
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    if-ne p1, v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_b

    .line 1784
    :cond_a
    :goto_a
    return-void

    .line 1767
    :cond_b
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    .line 1768
    iput-boolean p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->cut:Z

    .line 1769
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    .line 1772
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1773
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 1774
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v3, 0x2c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1f

    .line 1776
    :cond_3d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1777
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1778
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    .line 1779
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    .line 1780
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_5a

    .line 1781
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1783
    :cond_5a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_a
.end method

.method canPause()Z
    .registers 2

    .prologue
    .line 2467
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_18

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    if-nez v0, :cond_18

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
    .line 504
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x43380000    # 184.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 505
    if-lez p1, :cond_16

    .line 506
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 508
    :cond_16
    return-object v0
.end method

.method changed()V
    .registers 5

    .prologue
    .line 1571
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1572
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

    .line 1573
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_b

    .line 1575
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

    .line 1576
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 1577
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 1578
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->finished:Z

    .line 1579
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1580
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1581
    return-void
.end method

.method checkClock(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V
    .registers 15

    .prologue
    const-wide/32 v10, 0xf4240

    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 2147
    if-nez p1, :cond_8

    .line 2180
    :cond_7
    :goto_7
    return-void

    .line 2150
    :cond_8
    iget v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSeq:I

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockSeq:I

    if-eq v0, v1, :cond_2d

    .line 2151
    iget v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSeq:I

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockSeq:I

    .line 2152
    iget-wide v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSentNs:J

    iget-wide v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->startedNs:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_2d

    iget-wide v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statGotNs:J

    iget-wide v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSentNs:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_2d

    .line 2153
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    iget-wide v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSentNs:J

    iget-wide v4, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statGotNs:J

    iget v6, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->tickS:I

    invoke-virtual/range {v1 .. v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->sample(JJI)V

    .line 2156
    :cond_2d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 2157
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_de

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 2158
    :goto_45
    if-eqz v0, :cond_e1

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    add-int/lit8 v1, v1, 0x1

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_e1

    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->toMs:I

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    iget v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    add-int/lit8 v4, v4, 0x1

    .line 2159
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    sub-int v0, v1, v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rtt()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    add-int/lit16 v0, v0, -0x5dc

    if-lt p2, v0, :cond_e1

    move v0, v7

    .line 2160
    :goto_73
    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextStatAt:J

    cmp-long v1, v2, v4

    if-ltz v1, :cond_95

    if-nez v0, :cond_95

    iget-boolean v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->uploading:Z

    if-nez v0, :cond_95

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_95

    .line 2161
    iput-boolean v7, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->quietStat:Z

    .line 2162
    invoke-virtual {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statQuery()V

    .line 2163
    const-wide/16 v0, 0xe6

    add-long/2addr v0, v2

    const-wide/16 v4, 0x29

    rem-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextStatAt:J

    .line 2165
    :cond_95
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->widthMs()I

    move-result v0

    .line 2166
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->samples:I

    const/4 v2, 0x6

    if-lt v1, v2, :cond_7

    const/16 v1, 0x46

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rtt()I

    move-result v2

    add-int/lit8 v2, v2, 0x1e

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-gt v0, v1, :cond_7

    .line 2167
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->centreNs()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padNs:J

    sub-long/2addr v2, v4

    div-long/2addr v2, v10

    long-to-int v1, v2

    .line 2168
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/16 v3, 0x190

    if-le v2, v3, :cond_e3

    .line 2169
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockWarned:Z

    if-nez v0, :cond_7

    .line 2170
    iput-boolean v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockWarned:Z

    .line 2171
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "\u23f1 \u0447\u0430\u0441\u043e\u0432\u043d\u0438\u043a\u044a\u0442 \u043d\u0430 \u043f\u0430\u0434\u0430 \u043a\u0430\u0437\u0432\u0430 \u0441\u0442\u0430\u0440\u0442 \u0441 %+d ms \u2014 \u0442\u0432\u044a\u0440\u0434\u0435 \u0434\u0430\u043b\u0435\u0447, \u043d\u0435 \u043f\u0438\u043f\u0430\u043c"

    new-array v3, v7, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v8

    invoke-static {v0, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    goto/16 :goto_7

    .line 2157
    :cond_de
    const/4 v0, 0x0

    goto/16 :goto_45

    :cond_e1
    move v0, v8

    .line 2159
    goto :goto_73

    .line 2173
    :cond_e3
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/16 v3, 0xf

    if-le v2, v3, :cond_7

    .line 2174
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padNs:J

    int-to-long v4, v1

    mul-long/2addr v4, v10

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padNs:J

    .line 2175
    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockFixMs:I

    .line 2176
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v3, "\u23f1 \u0447\u0430\u0441\u043e\u0432\u043d\u0438\u043a\u044a\u0442 \u043d\u0430 \u043f\u0430\u0434\u0430: \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430 \u0435 \u0442\u0440\u044a\u0433\u043d\u0430\u043b\u0430 \u0441 %+d ms \u0441\u043f\u0440\u044f\u043c\u043e \u201eok\u201c \u2192 \u043f\u043e\u043f\u0440\u0430\u0432\u0435\u043d\u043e (\u043f\u0440\u043e\u0437\u043e\u0440\u0435\u0446 %d ms, %d \u043e\u0442\u0433\u043e\u0432\u043e\u0440\u0430)"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    .line 2177
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v7

    const/4 v0, 0x2

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->samples:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v0

    .line 2176
    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    goto/16 :goto_7
.end method

.method checkSound(I)V
    .registers 14

    .prologue
    const-wide/16 v10, 0xfa0

    const/4 v9, 0x3

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 2187
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v0

    .line 2188
    if-eqz v0, :cond_1c

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-eqz v1, :cond_1c

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1c

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-nez v1, :cond_1d

    .line 2226
    :cond_1c
    :goto_1c
    return-void

    .line 2191
    :cond_1d
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->hear:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    if-eq v1, v2, :cond_3e

    .line 2192
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->clear()V

    .line 2193
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lags:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 2194
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->listen(Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;)V

    .line 2195
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    add-long/2addr v0, v10

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextHearAt:J

    goto :goto_1c

    .line 2198
    :cond_3e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 2199
    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextHearAt:J

    cmp-long v1, v2, v4

    if-ltz v1, :cond_1c

    .line 2202
    add-long/2addr v2, v10

    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextHearAt:J

    .line 2203
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->felt:[F

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->rhythm:[F

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->n:I

    invoke-virtual {v1, v2, v3, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->offset([F[FI)F

    move-result v1

    .line 2204
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_85

    .line 2205
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "\ud83d\udc42 \u0437\u0432\u0443\u043a\u044a\u0442 \u0441\u0440\u0435\u0449\u0443 \u043a\u0430\u0440\u0442\u0430\u0442\u0430: \u043e\u0449\u0435 \u043d\u044f\u043c\u0430 \u044f\u0441\u0435\u043d \u043e\u0442\u0433\u043e\u0432\u043e\u0440 (\u0441\u044a\u0432\u043f\u0430\u0434\u0435\u043d\u0438\u0435 %.2f, %d \u043e\u0442\u0447\u0435\u0442\u0430)"

    new-array v2, v8, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->quality:F

    .line 2206
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v2, v6

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->count:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    .line 2205
    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    goto :goto_1c

    .line 2209
    :cond_85
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lags:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2210
    :goto_8e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lags:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x5

    if-le v0, v2, :cond_9d

    .line 2211
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lags:Ljava/util/ArrayList;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_8e

    .line 2213
    :cond_9d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lags:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v0, v9, :cond_106

    .line 2214
    new-instance v2, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lags:Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2215
    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 2216
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v3

    .line 2217
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    sub-float v0, v4, v0

    .line 2218
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 2219
    const/high16 v3, 0x42700000    # 60.0f

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_106

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mapDelta:I

    sub-int v0, v2, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v3, 0xf

    if-le v0, v3, :cond_106

    .line 2220
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v3, "\ud83d\udc42 \u0437\u0432\u0443\u043a\u044a\u0442 \u0441\u0440\u0435\u0449\u0443 \u043a\u0430\u0440\u0442\u0430\u0442\u0430: \u043a\u0430\u0440\u0442\u0430\u0442\u0430 \u0435 \u0441 %+d ms \u2192 \u043f\u043e\u043f\u0440\u0430\u0432\u0435\u043d\u043e"

    new-array v4, v7, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-static {v0, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2221
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mapDelta:I

    .line 2224
    :cond_106
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "\ud83d\udc42 \u0437\u0432\u0443\u043a\u044a\u0442 \u0441\u0440\u0435\u0449\u0443 \u043a\u0430\u0440\u0442\u0430\u0442\u0430: %+.0f ms (\u0441\u044a\u0432\u043f\u0430\u0434\u0435\u043d\u0438\u0435 %.2f) \u00b7 \u0432 \u0441\u0438\u043b\u0430 %+d ms"

    new-array v3, v9, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, v3, v6

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->quality:F

    .line 2225
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, v3, v7

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mapDelta:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v8

    .line 2224
    invoke-static {v0, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    goto/16 :goto_1c
.end method

.method clear()V
    .registers 2

    .prologue
    .line 1563
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_7

    .line 1568
    :goto_6
    return-void

    .line 1566
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1567
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_6
.end method

.method close()V
    .registers 2

    .prologue
    .line 2607
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stopped()V

    .line 2608
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_f

    .line 2609
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->destroy()V

    .line 2610
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    .line 2612
    :cond_f
    return-void
.end method

.method completed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;)V
    .registers 8

    .prologue
    .line 2339
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eq p1, v0, :cond_5

    .line 2378
    :cond_4
    :goto_4
    return-void

    .line 2342
    :cond_5
    instance-of v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-nez v0, :cond_c

    .line 2343
    invoke-virtual {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->release()V

    .line 2345
    :cond_c
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    .line 2346
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 2347
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_46

    .line 2348
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 2349
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2a
    :goto_2a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2350
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v2, :cond_2a

    .line 2351
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->stop()V

    goto :goto_2a

    .line 2356
    :cond_46
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->open(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 2357
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->surfaceChanged()V

    .line 2358
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->firstPart(I)I

    move-result v2

    .line 2359
    if-ltz v2, :cond_4

    .line 2362
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    .line 2363
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->switchedTo:I

    .line 2364
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 2365
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->fromMs:I

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    invoke-virtual {p0, v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->expect(II)V

    .line 2366
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_7e
    :goto_7e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2367
    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v4, :cond_7e

    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_7e

    .line 2368
    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {p0, v4, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->onPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)Z

    move-result v4

    if-eqz v4, :cond_b3

    .line 2369
    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-virtual {v4, v5, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->play(Ljava/lang/String;I)V

    goto :goto_7e

    .line 2371
    :cond_b3
    invoke-virtual {p0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sendPart(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    .line 2372
    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-virtual {v4, v5, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->play(Ljava/lang/String;I)V

    goto :goto_7e

    .line 2376
    :cond_c6
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 2377
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto/16 :goto_4
.end method

.method copyLog(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 1009
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1010
    const-string v1, "XEMS Bluetens"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1011
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u2713 \u041a\u043e\u043f\u0438\u0440\u0430\u043d\u043e \u2014 \u0438\u0437\u043f\u0440\u0430\u0442\u0438 \u0433\u043e."

    const-string v2, "\u2713 Copied \u2014 send it."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1012
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_26} :catch_27

    .line 1015
    :goto_26
    return-void

    .line 1013
    :catch_27
    move-exception v0

    goto :goto_26
.end method

.method current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 288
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
    .line 213
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method expect(II)V
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 1937
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->alignFrom:I

    .line 1938
    iput p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->alignSongStart:I

    .line 1939
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->aligning:Z

    .line 1940
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    .line 1941
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->primary()Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    move-result-object v0

    .line 1942
    if-eqz v0, :cond_14

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->starts:I

    :goto_11
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seenStarts:I

    .line 1943
    return-void

    .line 1942
    :cond_14
    const/4 v0, -0x1

    goto :goto_11
.end method

.method feel(I)V
    .registers 4

    .prologue
    .line 1809
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    if-ne p1, v0, :cond_b

    .line 1817
    :cond_a
    :goto_a
    return-void

    .line 1812
    :cond_b
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    .line 1813
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "music_feel"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1814
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 1815
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1816
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_a
.end method

.method fileFor(Ljava/lang/String;Landroid/net/Uri;)V
    .registers 7

    .prologue
    .line 1502
    if-eqz p2, :cond_8

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_9

    .line 1515
    :cond_8
    :goto_8
    return-void

    .line 1505
    :cond_9
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1506
    if-eqz v0, :cond_8

    .line 1509
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 1510
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v2, "\u0427\u0435\u0442\u0430 \u0444\u0430\u0439\u043b\u0430 \u043d\u0430 \u043a\u043b\u0438\u043f\u0430\u2026"

    const-string v3, "Reading the clip\'s file\u2026"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1511
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1512
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ReadFile;

    invoke-direct {v2, p0, v0, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ReadFile;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Landroid/net/Uri;)V

    const-string v0, "xems-bluetens-file"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1513
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1514
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_8
.end method

.method fileRead(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;)V
    .registers 6

    .prologue
    .line 1528
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 1529
    if-eqz p2, :cond_b

    iget v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    const/16 v1, 0x32

    if-ge v0, v1, :cond_25

    .line 1530
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u0424\u0430\u0439\u043b\u044a\u0442 \u043d\u0435 \u0441\u0435 \u0447\u0435\u0442\u0435 \u2014 \u0438\u0437\u0431\u0435\u0440\u0438 \u0434\u0440\u0443\u0433."

    const-string v2, "That file cannot be read."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1536
    :goto_17
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 1537
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1538
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1539
    return-void

    .line 1532
    :cond_25
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->store(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V

    .line 1533
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u2713 \u041a\u0430\u0440\u0442\u0430\u0442\u0430 \u0435 \u0433\u043e\u0442\u043e\u0432\u0430 \u2014 \u043a\u043b\u0438\u043f\u044a\u0442 \u0449\u0435 \u0432\u044a\u0440\u0432\u0438 \u043e\u0442 YouTube."

    const-string v2, "\u2713 The map is ready \u2014 the clip plays from YouTube."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1534
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    goto :goto_17
.end method

.method fillPage(Landroid/widget/LinearLayout;)V
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 374
    if-nez p1, :cond_4

    .line 396
    :goto_3
    return-void

    .line 377
    :cond_4
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 378
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    .line 379
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prep:Landroid/widget/TextView;

    .line 380
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    .line 381
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    .line 382
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    .line 383
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    .line 384
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 385
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 386
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    .line 387
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerText:Landroid/widget/TextView;

    .line 388
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/dialog/MusicPlaylistStorage;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    .line 389
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_35

    .line 390
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->runLayout(Landroid/widget/LinearLayout;)V

    .line 394
    :goto_2e
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderInfo()V

    .line 395
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->headNow()V

    goto :goto_3

    .line 392
    :cond_35
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prepLayout(Landroid/widget/LinearLayout;)V

    goto :goto_2e
.end method

.method finishPaused()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 2550
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 2551
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    .line 2552
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->finished:Z

    .line 2553
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stopped()V

    .line 2554
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 2555
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillMinutes()V

    .line 2556
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 2557
    return-void
.end method

.method firstPart(I)I
    .registers 4

    .prologue
    .line 2381
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_1f

    .line 2382
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    if-ne v0, p1, :cond_1b

    .line 2386
    :goto_1a
    return v1

    .line 2381
    :cond_1b
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    .line 2386
    :cond_1f
    const/4 v1, -0x1

    goto :goto_1a
.end method

.method fromFile(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1495
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_b

    .line 1499
    :cond_a
    :goto_a
    return-void

    .line 1498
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

    .line 1918
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ready()Z

    move-result v0

    if-nez v0, :cond_8

    .line 1933
    :goto_7
    return-void

    .line 1921
    :cond_8
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1922
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->totalMs()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->lengthMs:J

    .line 1923
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->finished:Z

    .line 1924
    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    .line 1925
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    invoke-virtual {p0, v4, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->expect(II)V

    .line 1926
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_32
    :goto_32
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_67

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1927
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_32

    .line 1928
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iput-boolean v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->quietStr:Z

    .line 1929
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

    goto :goto_32

    .line 1932
    :cond_67
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_7
.end method

.method hasYt(Ljava/lang/String;)Z
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 1261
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

    .line 1262
    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1263
    const/4 v0, 0x1

    .line 1266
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

    .line 2420
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    if-nez v0, :cond_6

    .line 2437
    :cond_5
    :goto_5
    return-void

    .line 2423
    :cond_6
    const/high16 v0, -0x40800000    # -1.0f

    .line 2425
    :try_start_8
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v2, :cond_38

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->duration()I

    move-result v2

    .line 2426
    :goto_12
    if-lez v2, :cond_3a

    iget-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-nez v3, :cond_1c

    iget-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v3, :cond_3a

    .line 2427
    :cond_1c
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_21} :catch_42

    move-result v0

    int-to-float v0, v0

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 2433
    :cond_25
    :goto_25
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head(F)V

    .line 2434
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    if-eqz v2, :cond_5

    .line 2435
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head(F)V

    goto :goto_5

    .line 2425
    :cond_38
    const/4 v2, 0x0

    goto :goto_12

    .line 2428
    :cond_3a
    :try_start_3a
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_3e} :catch_42

    if-eqz v2, :cond_25

    move v0, v1

    .line 2429
    goto :goto_25

    .line 2431
    :catch_42
    move-exception v2

    goto :goto_25
.end method

.method heardMs()I
    .registers 3

    .prologue
    .line 1989
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I

    move-result v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->audioLatency()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method hint(Z)Ljava/lang/String;
    .registers 5

    .prologue
    .line 313
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_d

    .line 314
    const-string v0, "\u0423\u0447\u0430 \u043a\u043b\u0438\u043f\u0430 \u043d\u0430 \u0442\u0438\u0445\u043e \u2014 \u043c\u0435\u0436\u0434\u0443\u0432\u0440\u0435\u043c\u0435\u043d\u043d\u043e \u0441\u043b\u043e\u0436\u0438 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438\u0442\u0435 \u043d\u0430 \u0445\u043e\u0440\u0430\u0442\u0430."

    const-string v1, "Learning the clip, silently \u2014 place the electrodes meanwhile."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 361
    :goto_c
    return-object v0

    .line 317
    :cond_d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->consent:Z

    if-eqz v0, :cond_20

    .line 318
    const-string v0, "YouTube \u0438\u0441\u043a\u0430 \u0441\u044a\u0433\u043b\u0430\u0441\u0438\u0435 \u0432\u0435\u0434\u043d\u044a\u0436 \u2014 \u043f\u0440\u0438\u0435\u043c\u0438 \u0433\u043e \u0432 \u043a\u0430\u0440\u0442\u0438\u043d\u0430\u0442\u0430."

    const-string v1, "YouTube asks for consent once \u2014 accept it in the picture."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 320
    :cond_20
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resuming:Z

    if-eqz v0, :cond_2d

    .line 321
    const-string v0, "\u041f\u043e\u0434\u0433\u043e\u0442\u0432\u044f\u043c \u043f\u0440\u043e\u0434\u044a\u043b\u0436\u0435\u043d\u0438\u0435\u0442\u043e\u2026"

    const-string v1, "Preparing to go on\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 323
    :cond_2d
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_3a

    .line 324
    const-string v0, "\u041f\u0430\u0443\u0437\u0430. \u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u043b\u0435\u043d\u0442\u0430\u0442\u0430, \u0437\u0430 \u0434\u0430 \u043f\u0440\u0435\u0432\u044a\u0440\u0442\u0438\u0448; \u25b6 \u041f\u0440\u043e\u0434\u044a\u043b\u0436\u0438 \u2014 \u0432\u0435\u0434\u043d\u0430\u0433\u0430 \u043e\u0442\u0442\u0430\u043c."

    const-string v1, "Paused. Touch the strip to move; \u25b6 Resume goes on from there at once."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 327
    :cond_3a
    if-eqz p1, :cond_56

    .line 328
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->aligning:Z

    if-nez v0, :cond_44

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    if-eqz v0, :cond_4d

    .line 329
    :cond_44
    const-string v0, "\u041f\u0443\u0441\u043a\u0430\u043c \u2014 \u043c\u0443\u0437\u0438\u043a\u0430\u0442\u0430 \u0442\u0440\u044a\u0433\u0432\u0430 \u0437\u0430\u0435\u0434\u043d\u043e \u0441 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430 \u043d\u0430 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e\u2026"

    const-string v1, "Starting \u2014 the music starts with the pad\'s program\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 332
    :cond_4d
    const-string v0, "\u0421\u0438\u043d\u0445\u0440\u043e\u043d\u044a\u0442 \u0441\u0435 \u043f\u0430\u0437\u0438 \u0441\u0430\u043c. \u0421\u0432\u0430\u043b\u0438\u0448 \u043b\u0438 \u043d\u044f\u043a\u043e\u0433\u043e \u0441 \u2212, \u0442\u043e\u0432\u0430 \u0441\u0442\u0430\u0432\u0430 \u043d\u0435\u0433\u043e\u0432\u0438\u044f\u0442 \u0442\u0430\u0432\u0430\u043d."

    const-string v1, "Sync keeps itself. Lower someone with \u2212 and that becomes their limit."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 335
    :cond_56
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_67

    .line 336
    const-string v0, "\u0414\u043e\u0431\u0430\u0432\u0438 YouTube \u043b\u0438\u043d\u043a \u0438\u043b\u0438 \u0438\u0437\u0431\u0435\u0440\u0438 \u0437\u0430\u043f\u0438\u0441\u0438 \u043e\u0442\u043b\u044f\u0432\u043e \u2014 \u0432 \u0440\u0435\u0434\u0430, \u0432 \u043a\u043e\u0439\u0442\u043e \u0434\u0430 \u0432\u044a\u0440\u0432\u044f\u0442."

    const-string v1, "Add a YouTube link or pick items on the left \u2014 in the order to play."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 339
    :cond_67
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-nez v0, :cond_6f

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    if-eqz v0, :cond_78

    .line 340
    :cond_6f
    const-string v0, "\u041f\u043e\u0434\u0433\u043e\u0442\u0432\u044f\u043c \u0437\u0430\u043f\u0438\u0441\u0438\u0442\u0435\u2026"

    const-string v1, "Preparing the items\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 342
    :cond_78
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_7e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ae

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 343
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 344
    if-eqz v0, :cond_7e

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_7e

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-nez v0, :cond_7e

    .line 345
    const-string v0, "\u041d\u0430\u0443\u0447\u0438 \u043a\u043b\u0438\u043f\u0430 (\ud83c\udfa7) \u0438\u043b\u0438 \u0434\u0430\u0439 \u0444\u0430\u0439\u043b\u0430 \u043c\u0443 (\ud83d\udcc1), \u0437\u0430 \u0434\u0430 \u0432\u043b\u0435\u0437\u0435 \u0432 \u043f\u043b\u0435\u0439\u043b\u0438\u0441\u0442\u0430."

    const-string v1, "Learn the clip (\ud83c\udfa7) or give its file (\ud83d\udcc1) to put it in the playlist."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 349
    :cond_ae
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->cut:Z

    if-eqz v0, :cond_bc

    .line 350
    const-string v0, "\u041f\u043b\u0435\u0439\u043b\u0438\u0441\u0442\u044a\u0442 \u0435 \u043f\u043e-\u0434\u044a\u043b\u044a\u0433, \u043e\u0442\u043a\u043e\u043b\u043a\u043e\u0442\u043e \u0441\u044a\u0431\u0438\u0440\u0430\u0442 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 \u2014 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0442\u0435 \u0437\u0430\u043f\u0438\u0441\u0438 \u0441\u0430 \u0438\u0437\u0432\u044a\u043d \u043d\u0435\u0433\u043e."

    const-string v1, "The playlist is longer than the pads hold \u2014 the last items are left out."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 353
    :cond_bc
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_123

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ready()Z

    move-result v0

    if-nez v0, :cond_123

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_123

    .line 354
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 355
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_f7

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->ready(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f7

    .line 356
    const-string v0, "\u0417\u0430\u0440\u0435\u0436\u0434\u0430\u043c \u043a\u043b\u0438\u043f\u0430 \u043e\u0442 YouTube\u2026"

    const-string v1, "Loading the clip from YouTube\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 358
    :cond_f7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0421\u043b\u0430\u0433\u0430\u043c \u0437\u0430\u043f\u0438\u0441\u0438\u0442\u0435 \u0432 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 \u2014 \u043e\u043a\u043e\u043b\u043e "

    const-string v2, "Putting the items on the pads \u2014 about "

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x1

    .line 359
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->uploadLeft()I

    move-result v2

    div-int/lit16 v2, v2, 0x2bc

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 361
    :cond_123
    const/4 v0, 0x0

    goto/16 :goto_c
.end method

.method learn(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1365
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_b

    .line 1377
    :cond_a
    :goto_a
    return-void

    .line 1368
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1369
    if-eqz v0, :cond_a

    .line 1372
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1373
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1374
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->load(Ljava/lang/String;)V

    .line 1375
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1376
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

    .line 629
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 630
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeHost(Z)Landroid/view/View;

    move-result-object v0

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v4, 0x433e0000    # 190.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 631
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v0, :cond_48

    .line 632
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

    .line 634
    invoke-static {v2, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 632
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v1

    .line 651
    :goto_47
    return-object v0

    .line 637
    :cond_48
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 638
    const/16 v0, 0x10

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 639
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, ""

    const/high16 v4, 0x41600000    # 14.0f

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v3, v4, v5, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    .line 640
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 641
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

    .line 642
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnSound;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnSound;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 643
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 644
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u2715"

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v3, v4, v5, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 645
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnStop;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnStop;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 646
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 647
    const/high16 v4, 0x41000000    # 8.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 648
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 649
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 650
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderLearn()V

    move-object v0, v1

    .line 651
    goto/16 :goto_47

    .line 641
    :cond_ce
    const-string v0, "\ud83d\udd08"

    goto :goto_7c
.end method

.method learnSound()V
    .registers 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1381
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    if-nez v0, :cond_3b

    move v0, v1

    :goto_7
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    .line 1382
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    if-eqz v0, :cond_35

    .line 1383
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

    .line 1385
    :cond_35
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1386
    return-void

    :cond_3b
    move v0, v2

    .line 1381
    goto :goto_7

    :cond_3d
    move v2, v1

    .line 1383
    goto :goto_24
.end method

.method learnStop()V
    .registers 2

    .prologue
    .line 1389
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_9

    .line 1390
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->stopLearning()V

    .line 1392
    :cond_9
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1393
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1394
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1395
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1396
    return-void
.end method

.method learned(Ljava/lang/String;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 1437
    const-string v0, "redo"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_2b

    .line 1438
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1439
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->load(Ljava/lang/String;)V

    .line 1440
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->seek(I)V

    .line 1441
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    const/4 v2, 0x2

    invoke-virtual {v0, p1, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learn(Ljava/lang/String;ZI)V

    .line 1442
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1465
    :goto_2a
    return-void

    .line 1445
    :cond_2b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1446
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1447
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1448
    if-eqz p2, :cond_36

    if-nez v0, :cond_63

    .line 1449
    :cond_36
    if-eqz v0, :cond_3b

    .line 1450
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->learnFail:Z

    .line 1452
    :cond_3b
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v0, "silent"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 1453
    const-string v0, "\u041d\u0435 \u0447\u0443\u0432\u0430\u043c \u0437\u0432\u0443\u043a\u0430 \u043d\u0430 \u043a\u043b\u0438\u043f\u0430 \u2014 \u0434\u0430\u0439 \u0444\u0430\u0439\u043b\u0430 \u043c\u0443 \u0441 \ud83d\udcc1."

    const-string v2, "The clip\'s sound cannot be heard \u2014 give its file with \ud83d\udcc1."

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1454
    :goto_4d
    iput-object v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1455
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1456
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_2a

    .line 1454
    :cond_5a
    const-string v0, "\u0423\u0447\u0435\u043d\u0435\u0442\u043e \u043d\u0435 \u0441\u0442\u0438\u0433\u043d\u0430 \u0434\u043e \u043a\u0440\u0430\u044f \u2014 \u043e\u043f\u0438\u0442\u0430\u0439 \u043f\u0430\u043a."

    const-string v2, "Learning did not finish \u2014 try again."

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4d

    .line 1459
    :cond_63
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, p2, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->store(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V

    .line 1460
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u2713 \u041a\u043b\u0438\u043f\u044a\u0442 \u0435 \u043d\u0430\u0443\u0447\u0435\u043d \u2014 \u043a\u0430\u0440\u0442\u0430\u0442\u0430 \u0435 \u043d\u0430 \u0442\u0430\u0431\u043b\u0435\u0442\u0430."

    const-string v2, "\u2713 Learned \u2014 the map is on the tablet."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1461
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 1462
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->autoLearn()V

    .line 1463
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1464
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_2a
.end method

.method legend(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 11

    .prologue
    const/4 v8, 0x3

    const/4 v1, 0x0

    .line 1172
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

    .line 1173
    new-array v3, v8, [Ljava/lang/String;

    const-string v0, "\u25cf \u0431\u0430\u0441 50 Hz (\u0434\u044a\u043b\u0431\u043e\u043a\u043e)"

    const-string v4, "\u25cf bass 50 Hz (deep)"

    invoke-static {v0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v1

    const/4 v0, 0x1

    const-string v4, "\u25cf \u0443\u0434\u0430\u0440\u0438 100 Hz"

    const-string v5, "\u25cf punch 100 Hz"

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    const/4 v0, 0x2

    const-string v4, "\u25cf \u0432\u0438\u0441\u043e\u043a\u0438 1 kHz (\u043b\u0435\u043a\u043e)"

    const-string v5, "\u25cf highs 1 kHz (light)"

    .line 1174
    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    .line 1175
    new-array v4, v8, [I

    fill-array-data v4, :array_64

    move v0, v1

    .line 1176
    :goto_42
    if-ge v0, v8, :cond_62

    .line 1177
    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    .line 1178
    aget-object v6, v3, v0

    invoke-virtual {v2, v6}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v6

    const-string v7, "   "

    invoke-virtual {v6, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1179
    new-instance v6, Landroid/text/style/ForegroundColorSpan;

    aget v7, v4, v0

    invoke-direct {v6, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    add-int/lit8 v7, v5, 0x1

    invoke-virtual {v2, v6, v5, v7, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1176
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 1181
    :cond_62
    return-object v2

    .line 1175
    nop

    :array_64
    .array-data 4
        -0x1fb430
        -0xc82f15
        -0xa4fdf
    .end array-data
.end method

.method logDialog()V
    .registers 13

    .prologue
    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v10, 0x1

    const/high16 v7, 0x41900000    # 18.0f

    const/16 v9, 0xa

    const/4 v2, 0x0

    .line 941
    new-instance v3, Landroid/app/Dialog;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v3, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 942
    invoke-virtual {v3, v10}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 943
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 944
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v0

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    invoke-virtual {v4, v0, v1, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 945
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\u041a\u0430\u043a\u0432\u043e \u043a\u0430\u0437\u0432\u0430\u0442 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430"

    const-string v5, "What the pads say"

    invoke-static {v1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v1, v7, v5, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 946
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move v1, v2

    .line 947
    :goto_4e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_f0

    .line 948
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 949
    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 950
    const-string v7, "== "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    add-int/lit8 v8, v1, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u00b7 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->name:Landroid/widget/TextView;

    invoke-virtual {v8}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u00b7 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " \u00b7 v"

    .line 951
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->version:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-boolean v0, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->v2:Z

    if-eqz v0, :cond_e3

    const-string v0, " (v2)"

    :goto_a2
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " \u00b7 \u0444\u0430\u0439\u043b\u043e\u0432\u0435 "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    .line 952
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v7, 0x2f

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_e6

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_c2
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 953
    iget-object v0, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->log:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_cf
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 954
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_cf

    .line 951
    :cond_e3
    const-string v0, ""

    goto :goto_a2

    :cond_e6
    move v0, v2

    .line 952
    goto :goto_c2

    .line 956
    :cond_e8
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 947
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_4e

    .line 958
    :cond_f0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_127

    .line 959
    const-string v0, "== \u0447\u0430\u0441\u0442\u0438: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 960
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_ff
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_124

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 961
    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0x20

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->bytes:[B

    array-length v0, v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " B  "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_ff

    .line 963
    :cond_124
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 965
    :cond_127
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 966
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/high16 v5, 0x41380000    # 11.5f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v1, v0, v5, v6, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 967
    sget-object v5, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 968
    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 969
    new-instance v5, Landroid/widget/ScrollView;

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 970
    invoke-virtual {v5, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 971
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v7, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    .line 972
    invoke-virtual {v7}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v7, v7

    const v8, 0x3f0ccccd    # 0.55f

    mul-float/2addr v7, v8

    float-to-int v7, v7

    invoke-direct {v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 971
    invoke-virtual {v4, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 973
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 974
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v6, "\u041a\u043e\u043f\u0438\u0440\u0430\u0439"

    const-string v7, "Copy"

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    invoke-static {v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v5

    .line 975
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$CopyLog;

    invoke-direct {v6, p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$CopyLog;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 976
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v6, "\u041e\u043f\u0438\u0442\u0430\u0439 \u043f\u0430\u043a"

    const-string v7, "Try again"

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 977
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Retry;

    invoke-direct {v6, p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Retry;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/app/Dialog;)V

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 978
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42500000    # 52.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v7

    invoke-direct {v6, v2, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 979
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42500000    # 52.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    invoke-direct {v5, v2, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 980
    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 981
    invoke-virtual {v1, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 982
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v5, 0xe

    invoke-static {v0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v4, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 983
    invoke-virtual {v3, v4}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 984
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 985
    if-eqz v0, :cond_1fb

    .line 986
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 987
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    .line 989
    :cond_1fb
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    .line 990
    return-void
.end method

.method lok()Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;
    .registers 3

    .prologue
    .line 261
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 262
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

.method measuredLatency()I
    .registers 8

    .prologue
    .line 2401
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    instance-of v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-eqz v1, :cond_15

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v1, :cond_15

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->outLatencyMs:I

    if-lez v1, :cond_15

    .line 2402
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->outLatencyMs:I

    .line 2416
    :goto_14
    return v1

    .line 2404
    :cond_15
    sget v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->localLatency:I

    if-gez v1, :cond_68

    .line 2405
    const/16 v1, 0x78

    sput v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->localLatency:I

    .line 2407
    :try_start_1d
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    const-string v2, "audio"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    .line 2408
    const-class v2, Landroid/media/AudioManager;

    const-string v3, "getOutputLatency"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    const/4 v5, 0x3

    .line 2409
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 2410
    instance-of v1, v2, Ljava/lang/Integer;

    if-eqz v1, :cond_68

    move-object v0, v2

    check-cast v0, Ljava/lang/Integer;

    move-object v1, v0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lez v1, :cond_68

    move-object v0, v2

    check-cast v0, Ljava/lang/Integer;

    move-object v1, v0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v3, 0x320

    if-ge v1, v3, :cond_68

    .line 2411
    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sput v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->localLatency:I
    :try_end_68
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_68} :catch_6b

    .line 2416
    :cond_68
    :goto_68
    sget v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->localLatency:I

    goto :goto_14

    .line 2413
    :catch_6b
    move-exception v1

    goto :goto_68
.end method

.method more(Ljava/lang/String;Landroid/view/View;)V
    .registers 10

    .prologue
    const/4 v6, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 1078
    new-instance v0, Landroid/widget/PopupMenu;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1, p2}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 1079
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    const-string v2, "\ud83c\udfa7  \u041d\u0430\u0443\u0447\u0438 \u043e\u0442\u043d\u043e\u0432\u043e"

    const-string v3, "\ud83c\udfa7  Learn again"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v5, v4, v5, v2}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1080
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    const-string v2, "\ud83d\udcc1  \u041a\u0430\u0440\u0442\u0430 \u043e\u0442 \u0444\u0430\u0439\u043b"

    const-string v3, "\ud83d\udcc1  Map from a file"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v5, v6, v4, v2}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1081
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    const/4 v2, 0x3

    const-string v3, "\u2715  \u041c\u0430\u0445\u043d\u0438 \u043e\u0442 \u0441\u043f\u0438\u0441\u044a\u043a\u0430"

    const-string v4, "\u2715  Remove from the list"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v5, v2, v6, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1082
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$MoreItem;

    invoke-direct {v1, p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$MoreItem;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 1083
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    .line 1084
    return-void
.end method

.method moreItem(Ljava/lang/String;I)V
    .registers 5

    .prologue
    .line 1087
    const/4 v0, 0x1

    if-ne p2, v0, :cond_1c

    .line 1088
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1089
    if-eqz v0, :cond_18

    .line 1090
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->learnFail:Z

    .line 1092
    :cond_18
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learn(Ljava/lang/String;)V

    .line 1098
    :cond_1b
    :goto_1b
    return-void

    .line 1093
    :cond_1c
    const/4 v0, 0x2

    if-ne p2, v0, :cond_23

    .line 1094
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->fromFile(Ljava/lang/String;)V

    goto :goto_1b

    .line 1095
    :cond_23
    const/4 v0, 0x3

    if-ne p2, v0, :cond_1b

    .line 1096
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytForget(Ljava/lang/String;)V

    goto :goto_1b
.end method

.method move(II)V
    .registers 6

    .prologue
    .line 1101
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_10

    if-ltz p1, :cond_10

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_11

    .line 1115
    :cond_10
    :goto_10
    return-void

    .line 1104
    :cond_11
    if-nez p2, :cond_1c

    .line 1105
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1114
    :goto_18
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_10

    .line 1107
    :cond_1c
    add-int v1, p1, p2

    .line 1108
    if-ltz v1, :cond_10

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_10

    .line 1111
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 1112
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v2, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_18
.end method

.method name()Ljava/lang/String;
    .registers 5

    .prologue
    .line 292
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v0

    .line 293
    if-nez v0, :cond_f

    .line 294
    const-string v0, "\u041c\u0443\u0437\u0438\u043a\u0430"

    const-string v1, "Music"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 297
    :cond_e
    :goto_e
    return-object v0

    .line 296
    :cond_f
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_5a

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 297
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

    .line 296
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
    .line 1605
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

    .line 1606
    iget-object v2, v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->uri:Landroid/net/Uri;

    invoke-virtual {v2, p1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1607
    iget-object v0, v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->name:Ljava/lang/String;

    .line 1610
    :goto_1c
    return-object v0

    :cond_1d
    const-string v0, ""

    goto :goto_1c
.end method

.method nextReady(I)Z
    .registers 6

    .prologue
    .line 2256
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2257
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v2, :cond_8

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_8

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {p0, v0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->onPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)Z

    move-result v0

    if-nez v0, :cond_8

    .line 2258
    const/4 v0, 0x0

    .line 2261
    :goto_2e
    return v0

    :cond_2f
    const/4 v0, 0x1

    goto :goto_2e
.end method

.method note(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 1889
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8
    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1890
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v2, :cond_8

    .line 1891
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    goto :goto_8

    .line 1894
    :cond_24
    return-void
.end method

.method onPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)Z
    .registers 5

    .prologue
    .line 223
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 224
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->bytes:[B

    invoke-virtual {p1, v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->has(Ljava/lang/String;[B)Z

    move-result v0

    return v0
.end method

.method onTube(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V
    .registers 7

    .prologue
    const/4 v4, 0x0

    .line 1413
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->ready(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 1414
    iput-boolean v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1415
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    invoke-virtual {p1, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learn(Ljava/lang/String;Z)V

    .line 1417
    :cond_1e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_26

    .line 1418
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderLearn()V

    .line 1434
    :cond_25
    :goto_25
    return-void

    .line 1421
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

    .line 1422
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

    .line 1423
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

    .line 1424
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->videoId:Ljava/lang/String;

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->title:Ljava/lang/String;

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->titled(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3e

    .line 1428
    :cond_65
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    instance-of v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-eqz v0, :cond_79

    iget v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_79

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v0, :cond_79

    .line 1429
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->completed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;)V

    .line 1431
    :cond_79
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_25

    .line 1432
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_25
.end method

.method padLost(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 1805
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1806
    return-void
.end method

.method padRunning(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)Z
    .registers 4

    .prologue
    .line 2546
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v0, :cond_e

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    if-nez v0, :cond_e

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->aligning:Z

    if-eqz v0, :cond_10

    if-nez p2, :cond_10

    :cond_e
    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method padSongMs()I
    .registers 7

    .prologue
    .line 1981
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padNs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_a

    .line 1982
    const/4 v0, -0x1

    .line 1984
    :goto_9
    return v0

    :cond_a
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->segFrom:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padNs:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    long-to-int v1, v2

    add-int/2addr v0, v1

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->segSongStart:I

    sub-int/2addr v0, v1

    goto :goto_9
.end method

.method pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;
    .registers 8

    .prologue
    .line 400
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 401
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 402
    if-nez p3, :cond_19

    .line 403
    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 405
    :cond_19
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 406
    return-object v0
.end method

.method partsInfo()Ljava/lang/String;
    .registers 7

    .prologue
    const/16 v5, 0xa

    .line 993
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 994
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_3e

    .line 995
    const-string v0, "== \u0447\u0430\u0441\u0442\u0438: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 996
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_16
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 997
    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->bytes:[B

    array-length v0, v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " B  "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_16

    .line 999
    :cond_3b
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1001
    :cond_3e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_4f

    .line 1002
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->diag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1004
    :cond_4f
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method pause()V
    .registers 6

    .prologue
    .line 2479
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->canPause()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_b

    .line 2501
    :cond_a
    :goto_a
    return-void

    .line 2482
    :cond_b
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 2483
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedAt:J

    .line 2485
    :try_start_14
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    .line 2486
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->pause()V
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_21} :catch_68

    .line 2489
    :goto_21
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 2490
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pauseStr:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2491
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_31
    :goto_31
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_58

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2492
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 2493
    iget-boolean v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v3, :cond_31

    .line 2494
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pauseStr:Ljava/util/Map;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    iget v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2495
    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->stop()V

    goto :goto_31

    .line 2498
    :cond_58
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 2499
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 2500
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->renderFull()V

    goto :goto_a

    .line 2487
    :catch_68
    move-exception v0

    goto :goto_21
.end method

.method pauseOrResume()V
    .registers 2

    .prologue
    .line 2471
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_8

    .line 2472
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resume()V

    .line 2476
    :goto_7
    return-void

    .line 2474
    :cond_8
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pause()V

    goto :goto_7
.end method

.method picture()Landroid/view/View;
    .registers 9

    .prologue
    const/4 v4, 0x0

    const/4 v3, -0x1

    const/high16 v7, 0x42400000    # 48.0f

    const/high16 v6, 0x41000000    # 8.0f

    .line 861
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 862
    const/high16 v1, -0x1000000

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2, v4, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 863
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->view()Landroid/view/TextureView;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 865
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "\u26f6"

    const/high16 v3, -0x67000000

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v1, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    .line 866
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 867
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    const v5, 0x800035

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 868
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 869
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 870
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 871
    return-object v0
.end method

.method playCard(I)Landroid/view/View;
    .registers 13

    .prologue
    .line 576
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 577
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 578
    const-string v2, "yt"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 579
    if-eqz v1, :cond_206

    iget-object v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_206

    iget-object v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    move-object v4, v2

    .line 580
    :goto_2b
    if-eqz v1, :cond_21a

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->selected:I

    if-ne v2, v3, :cond_21a

    const/4 v2, 0x1

    .line 581
    :goto_38
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 582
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

    .line 583
    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    int-to-float v7, v3

    .line 584
    sget v8, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    if-eqz v2, :cond_21d

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    .line 585
    :goto_68
    if-eqz v2, :cond_221

    const/high16 v2, 0x40000000    # 2.0f

    :goto_6c
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    .line 584
    invoke-static {v8, v7, v3, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v2, v3, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 586
    const/4 v2, 0x1

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 587
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Select;

    invoke-direct {v2, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Select;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 588
    invoke-static {v6}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 589
    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v3, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 590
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

    .line 591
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

    .line 592
    const/16 v7, 0x11

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 593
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

    .line 594
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v8, 0x41d00000    # 26.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    const/high16 v9, 0x41d00000    # 26.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v9

    const v10, 0x800033

    invoke-direct {v7, v8, v9, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 595
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 596
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 597
    invoke-virtual {v3, v2, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 598
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 599
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/high16 v3, 0x41600000    # 14.0f

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v8, 0x1

    invoke-static {v2, v4, v3, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 600
    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 601
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 602
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v4, 0x8

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v6, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 603
    invoke-virtual {p0, v0, v1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stateOf(Landroid/net/Uri;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Z)[Ljava/lang/String;

    move-result-object v0

    .line 604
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

    .line 605
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 606
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 607
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 608
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 609
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "\u25c0"

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v0, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    .line 610
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u2715"

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/16 v7, 0x30

    invoke-static {v0, v3, v4, v5, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v3

    .line 611
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v4, "\u25b6"

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v8, 0x30

    invoke-static {v0, v4, v5, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v4

    .line 612
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;

    const/4 v5, -0x1

    invoke-direct {v0, p0, p1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 613
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;

    const/4 v5, 0x1

    invoke-direct {v0, p0, p1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 614
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;

    const/4 v5, 0x0

    invoke-direct {v0, p0, p1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 615
    if-lez p1, :cond_229

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1bc
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 616
    add-int/lit8 v0, p1, 0x1

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v0, v5, :cond_22d

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1cb
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 617
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 618
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42400000    # 48.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    const/high16 v5, 0x42400000    # 48.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v0, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 619
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 620
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 621
    invoke-virtual {v1, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 622
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 623
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v2, 0x8

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v6, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 624
    return-object v6

    .line 579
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

    .line 580
    :cond_21a
    const/4 v2, 0x0

    goto/16 :goto_38

    .line 584
    :cond_21d
    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->STROKE:I

    goto/16 :goto_68

    .line 585
    :cond_221
    const/high16 v2, 0x3f800000    # 1.0f

    goto/16 :goto_6c

    .line 590
    :cond_225
    const-string v2, ""

    goto/16 :goto_9b

    .line 615
    :cond_229
    const v0, 0x3e99999a    # 0.3f

    goto :goto_1bc

    .line 616
    :cond_22d
    const v0, 0x3e99999a    # 0.3f

    goto :goto_1cb
.end method

.method prepLayout(Landroid/widget/LinearLayout;)V
    .registers 16

    .prologue
    .line 412
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 413
    const/16 v1, 0x30

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 414
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v2, 0x4

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 415
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 416
    const v1, 0x3fa66666    # 1.3f

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 419
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "music_src"

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 420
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

    .line 422
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v1, :cond_62

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v1, :cond_73

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->consent:Z

    if-eqz v1, :cond_73

    .line 423
    :cond_62
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnPanel()Landroid/view/View;

    move-result-object v1

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v5, 0xc

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 425
    :cond_73
    if-nez v0, :cond_125

    .line 426
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\uff0b  \u041f\u043e\u0441\u0442\u0430\u0432\u0438 \u043b\u0438\u043d\u043a \u043e\u0442 YouTube"

    const-string v3, "\uff0b  Paste a YouTube link"

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    invoke-static {v0, v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 427
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtAdd;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtAdd;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 428
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v5, 0x42500000    # 52.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 429
    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 430
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d5

    .line 431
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

    .line 433
    invoke-static {v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 431
    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 435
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

    .line 436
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

    .line 437
    invoke-static {v1, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 436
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

    .line 440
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

    .line 442
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Add;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Add;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 443
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v5, 0x42500000    # 52.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 444
    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 445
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

    .line 446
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

    .line 449
    :cond_184
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_1a1

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v0, :cond_1a1

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->consent:Z

    if-nez v0, :cond_1a1

    .line 450
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeHost(Z)Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x1

    const/4 v5, 0x1

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 454
    :cond_1a1
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 455
    const/16 v0, 0x10

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 456
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 457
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

    .line 458
    const-wide/16 v0, 0x0

    .line 459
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

    .line 460
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-eqz v1, :cond_1f1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v0

    int-to-long v0, v0

    :goto_1ee
    add-long/2addr v0, v2

    move-wide v2, v0

    .line 461
    goto :goto_1d7

    .line 460
    :cond_1f1
    const-wide/16 v0, 0x0

    goto :goto_1ee

    .line 462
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

    .line 464
    :goto_208
    const/high16 v2, 0x41500000    # 13.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v7, 0x0

    .line 462
    invoke-static {v1, v0, v2, v3, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 465
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 466
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\u2699"

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v6, 0x30

    invoke-static {v0, v1, v2, v3, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 467
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Settings;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Settings;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 468
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 469
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 470
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    .line 471
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 472
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 473
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 474
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 476
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 477
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 478
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 479
    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 480
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v3, 0xc

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v4, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 481
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2f5

    .line 482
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

    .line 484
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 485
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

    .line 486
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

    .line 487
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x43d20000    # 420.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    const/high16 v5, 0x432a0000    # 170.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 489
    :cond_2f5
    const/4 v0, 0x0

    :goto_2f6
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_35e

    .line 490
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playCard(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->cardLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 489
    add-int/lit8 v0, v0, 0x1

    goto :goto_2f6

    .line 463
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

    .line 464
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v9, v10

    .line 463
    invoke-static {v0, v8, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 464
    :goto_351
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_208

    :cond_35b
    const-string v0, ""

    goto :goto_351

    .line 492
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

    .line 493
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3c9

    const/4 v0, 0x0

    .line 494
    :goto_37c
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 495
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 496
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x42980000    # 76.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 497
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 498
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {v4, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 499
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, ""

    const/high16 v2, 0x41480000    # 12.5f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v5, 0x0

    invoke-static {v0, v1, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    .line 500
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v2, 0x6

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 501
    return-void

    .line 493
    :cond_3c9
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    goto :goto_37c
.end method

.method prepare()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 1788
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_10

    .line 1802
    :cond_f
    :goto_f
    return-void

    .line 1791
    :cond_10
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1792
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3a

    .line 1793
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->load(Ljava/lang/String;)V

    .line 1794
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_3a

    .line 1795
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1798
    :cond_3a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_42
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_52

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1799
    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sendPart(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    goto :goto_42

    .line 1801
    :cond_52
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderInfo()V

    goto :goto_f
.end method

.method primary()Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;
    .registers 5

    .prologue
    .line 1897
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1898
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_8

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v2, :cond_8

    .line 1899
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 1902
    :goto_27
    return-object v0

    :cond_28
    const/4 v0, 0x0

    goto :goto_27
.end method

.method queueNext()V
    .registers 1

    .prologue
    .line 2390
    return-void
.end method

.method ramp()V
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 2440
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_8

    .line 2462
    :cond_7
    :goto_7
    return-void

    .line 2444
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

    .line 2445
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 2446
    iget-boolean v5, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v5, :cond_11

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    if-lez v5, :cond_11

    iget v5, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    iget v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    if-ge v5, v6, :cond_11

    .line 2449
    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    iget v6, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    add-int/lit8 v6, v6, 0x2

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 2450
    iput v5, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 2451
    invoke-virtual {v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength(I)V

    .line 2452
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->value:Landroid/widget/TextView;

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2453
    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    if-ge v5, v0, :cond_4f

    const/4 v0, 0x1

    :goto_4c
    or-int/2addr v0, v1

    move v1, v0

    .line 2454
    goto :goto_11

    :cond_4f
    move v0, v2

    .line 2453
    goto :goto_4c

    .line 2455
    :cond_51
    if-eqz v1, :cond_6f

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padStartAt:J

    sub-long/2addr v0, v4

    const-wide/16 v4, 0xbb8

    cmp-long v0, v0, v4

    if-gez v0, :cond_6f

    .line 2456
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    invoke-direct {v1, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v2, 0x96

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_7

    .line 2458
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

    .line 2459
    iput v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    goto :goto_77
.end method

.method readNext()V
    .registers 5

    .prologue
    .line 1585
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-eqz v0, :cond_5

    .line 1602
    :cond_4
    :goto_4
    return-void

    .line 1588
    :cond_5
    new-instance v1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1589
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

    .line 1590
    const/4 v3, 0x0

    aget-object v0, v0, v3

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 1592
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

    .line 1593
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2d

    .line 1594
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 1595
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

    .line 1596
    :goto_5b
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;

    invoke-direct {v3, p0, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;Ljava/lang/String;)V

    const-string v0, "xems-bluetens-music"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1597
    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1598
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    goto :goto_4

    .line 1595
    :cond_6f
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nameOf(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    goto :goto_5b
.end method

.method ready()Z
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 267
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 284
    :cond_d
    :goto_d
    return v2

    .line 270
    :cond_e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 271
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

    .line 275
    :cond_2a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v1, v2

    :cond_33
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_53

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 276
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_33

    .line 279
    add-int/lit8 v1, v1, 0x1

    .line 280
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->onPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)Z

    move-result v0

    if-nez v0, :cond_33

    goto :goto_d

    .line 284
    :cond_53
    if-lez v1, :cond_d

    const/4 v2, 0x1

    goto :goto_d
.end method

.method readyChip(Ljava/lang/String;ILandroid/view/View$OnClickListener;)V
    .registers 10

    .prologue
    const/4 v5, -0x2

    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v4, 0x40c00000    # 6.0f

    .line 828
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/high16 v1, 0x41500000    # 13.0f

    const/4 v2, 0x1

    invoke-static {v0, p1, v1, p2, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 829
    if-eqz p3, :cond_18

    .line 830
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 831
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 833
    :cond_18
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 834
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

    .line 835
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 837
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-lez v2, :cond_60

    .line 838
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 840
    :cond_60
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 841
    return-void
.end method

.method rebuild()V
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1701
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    .line 1702
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    .line 1703
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->cut:Z

    .line 1704
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1705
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

    .line 1706
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1707
    if-nez v0, :cond_39

    .line 1708
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    .line 1709
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    .line 1724
    :cond_38
    :goto_38
    return-void

    .line 1712
    :cond_39
    iget-boolean v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    if-nez v5, :cond_16

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-eqz v5, :cond_16

    .line 1713
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 1716
    :cond_45
    iput-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    .line 1717
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6f

    move v0, v1

    :goto_4e
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    .line 1718
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    .line 1719
    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    if-eqz v2, :cond_38

    .line 1720
    new-instance v2, Ljava/lang/Thread;

    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;

    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    invoke-direct {v4, p0, v0, v3, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILjava/util/List;I)V

    const-string v0, "xems-bluetens-parts"

    invoke-direct {v2, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1721
    invoke-virtual {v2, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1722
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    goto :goto_38

    :cond_6f
    move v0, v2

    .line 1717
    goto :goto_4e
.end method

.method releasePlayers()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 2594
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_b

    .line 2595
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->release()V

    .line 2597
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_14

    .line 2598
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->release()V

    .line 2600
    :cond_14
    iput-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 2601
    iput-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 2602
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 2603
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->chained:Z

    .line 2604
    return-void
.end method

.method renderClock()V
    .registers 13

    .prologue
    const-wide/16 v10, 0x3c

    .line 1186
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    if-nez v0, :cond_7

    .line 1198
    :cond_6
    :goto_6
    return-void

    .line 1189
    :cond_7
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v0, :cond_6

    .line 1192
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

    .line 1193
    const-wide/16 v2, 0x3e7

    add-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 1194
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

    .line 1195
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 1196
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6
.end method

.method renderInfo()V
    .registers 8

    .prologue
    const/4 v6, 0x0

    .line 1148
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderReady()V

    .line 1149
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    if-eqz v0, :cond_3e

    .line 1150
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

    .line 1153
    :cond_3e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    if-nez v0, :cond_5c

    .line 1168
    :goto_42
    return-void

    .line 1150
    :cond_43
    const-string v0, ""

    goto :goto_15

    .line 1151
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

    .line 1156
    :cond_5c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_8a

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v0

    .line 1157
    :goto_66
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v1

    .line 1159
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-nez v2, :cond_72

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    if-eqz v2, :cond_af

    :cond_72
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-nez v2, :cond_af

    .line 1160
    const-string v0, "\u041f\u0440\u0435\u0432\u0440\u044a\u0449\u0430\u043c \u0437\u0430\u043f\u0438\u0441\u0438\u0442\u0435 \u0432 \u0438\u043c\u043f\u0443\u043b\u0441\u0438\u2026"

    const-string v1, "Turning the items into impulses\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1167
    :goto_7e
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_109

    :goto_86
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_42

    .line 1156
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

    .line 1161
    :cond_af
    if-nez v1, :cond_b4

    .line 1162
    const-string v0, ""

    goto :goto_7e

    .line 1164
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

    .line 1165
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v5, v6

    .line 1164
    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1165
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

    .line 1167
    :cond_109
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->legend(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    goto/16 :goto_86
.end method

.method renderLearn()V
    .registers 5

    .prologue
    .line 1399
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v0, :cond_9

    .line 1410
    :cond_8
    :goto_8
    return-void

    .line 1403
    :cond_9
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    if-eqz v0, :cond_1b

    .line 1404
    const-string v0, "\u0417\u0430\u0440\u0435\u0436\u0434\u0430\u043c \u043a\u043b\u0438\u043f\u0430\u2026"

    const-string v1, "Loading the clip\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1409
    :goto_15
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8

    .line 1406
    :cond_1b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learnShare()F

    move-result v0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 1407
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

    const-string v1, " % \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learnRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00d7"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    if-eqz v0, :cond_6a

    const-string v0, " \u0431\u0435\u0437 \u0437\u0432\u0443\u043a"

    const-string v2, " silent"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_61
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    :cond_6a
    const-string v0, ""

    goto :goto_61
.end method

.method renderReady()V
    .registers 15

    .prologue
    const/4 v13, 0x2

    const/4 v10, 0x0

    const/4 v8, 0x1

    const/4 v3, 0x0

    .line 782
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_f

    .line 825
    :cond_e
    :goto_e
    return-void

    .line 785
    :cond_f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 786
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 787
    const-string v0, "\u0422\u044a\u0440\u0441\u044f Bluetens\u2026"

    const-string v1, "Looking for Bluetens\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    invoke-virtual {p0, v0, v1, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    :cond_2b
    move v2, v3

    move v4, v3

    move v5, v3

    move v6, v3

    .line 791
    :goto_2f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_d0

    .line 792
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 793
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    if-ne v1, v13, :cond_b4

    move v7, v8

    .line 794
    :goto_4a
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v9, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 795
    if-eqz v1, :cond_b6

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lt v1, v13, :cond_b6

    move v1, v8

    .line 796
    :goto_5f
    or-int/2addr v6, v1

    .line 797
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v11, v2, 0x1

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " \u00b7 "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v11, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->name:Landroid/widget/TextView;

    invoke-virtual {v11}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v11

    if-eqz v1, :cond_b8

    const-string v9, " \u2717 \u00b7 \u0434\u043d\u0435\u0432\u043d\u0438\u043a"

    const-string v12, " \u2717 \u00b7 log"

    invoke-static {v9, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 798
    :goto_85
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    if-eqz v1, :cond_c6

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->DANGER:I

    :goto_91
    new-instance v11, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Log;

    invoke-direct {v11, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Log;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    .line 797
    invoke-virtual {p0, v9, v1, v11}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 800
    if-eqz v7, :cond_1ea

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v1, :cond_1ea

    .line 801
    add-int/lit8 v4, v4, 0x1

    .line 802
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->onPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)Z

    move-result v0

    if-eqz v0, :cond_ce

    move v0, v8

    :goto_ac
    add-int/2addr v5, v0

    move v1, v4

    .line 791
    :goto_ae
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    move v4, v1

    goto/16 :goto_2f

    :cond_b4
    move v7, v3

    .line 793
    goto :goto_4a

    :cond_b6
    move v1, v3

    .line 795
    goto :goto_5f

    .line 797
    :cond_b8
    if-eqz v7, :cond_bd

    const-string v9, " \u2713"

    goto :goto_85

    .line 798
    :cond_bd
    const-string v9, " \u00b7 \u0441\u0432\u044a\u0440\u0437\u0432\u0430\u043c"

    const-string v12, " \u00b7 linking"

    invoke-static {v9, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_85

    :cond_c6
    if-eqz v7, :cond_cb

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    goto :goto_91

    :cond_cb
    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_91

    :cond_ce
    move v0, v3

    .line 802
    goto :goto_ac

    .line 806
    :cond_d0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v1, v3

    :goto_d7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_fb

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 807
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 808
    if-eqz v0, :cond_f9

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-eqz v0, :cond_f9

    move v0, v8

    :goto_f6
    add-int/2addr v0, v1

    move v1, v0

    .line 809
    goto :goto_d7

    :cond_f9
    move v0, v3

    .line 808
    goto :goto_f6

    .line 810
    :cond_fb
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_147

    .line 811
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041a\u0430\u0440\u0442\u0438 "

    const-string v7, "Maps "

    invoke-static {v2, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v1, v0, :cond_196

    const-string v0, " \u2713"

    :goto_132
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 812
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v1, v0, :cond_199

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    .line 811
    :goto_144
    invoke-virtual {p0, v2, v0, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 814
    :cond_147
    if-lez v4, :cond_160

    .line 815
    if-lt v5, v4, :cond_19c

    const-string v0, "\u0412 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 \u2713"

    const-string v1, "On the pads \u2713"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .line 816
    :goto_154
    if-lt v5, v4, :cond_1cc

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    .line 817
    :goto_158
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Log;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Log;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    .line 815
    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 819
    :cond_160
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1d4

    move-object v0, v10

    .line 820
    :goto_169
    if-eqz v0, :cond_e

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_e

    .line 821
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->ready(Ljava/lang/String;)Z

    move-result v2

    .line 822
    if-eqz v2, :cond_1dd

    const-string v0, "YouTube \u2713"

    const-string v1, "YouTube \u2713"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .line 823
    :goto_188
    if-eqz v2, :cond_1e7

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    :goto_18c
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShowTube;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShowTube;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    .line 822
    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    goto/16 :goto_e

    .line 811
    :cond_196
    const-string v0, ""

    goto :goto_132

    .line 812
    :cond_199
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_144

    .line 816
    :cond_19c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 815
    if-eqz v6, :cond_1c3

    const-string v0, "\u0412 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 \u2717 "

    const-string v2, "On the pads \u2717 "

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 816
    :goto_1ab
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    goto :goto_154

    :cond_1c3
    const-string v0, "\u0412 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 "

    const-string v2, "On the pads "

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1ab

    .line 817
    :cond_1cc
    if-eqz v6, :cond_1d1

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->DANGER:I

    goto :goto_158

    :cond_1d1
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_158

    .line 819
    :cond_1d4
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    goto :goto_169

    .line 822
    :cond_1dd
    const-string v0, "YouTube \u0437\u0430\u0440\u0435\u0436\u0434\u0430 \u00b7 \u0432\u0438\u0436"

    const-string v1, "YouTube loading \u00b7 look"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    goto :goto_188

    .line 823
    :cond_1e7
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_18c

    :cond_1ea
    move v1, v4

    goto/16 :goto_ae
.end method

.method renderSpeaker()V
    .registers 7

    .prologue
    .line 764
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerText:Landroid/widget/TextView;

    if-nez v0, :cond_5

    .line 770
    :goto_4
    return-void

    .line 767
    :cond_5
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerText:Landroid/widget/TextView;

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerMs:I

    if-nez v0, :cond_17

    .line 768
    const-string v0, "0 \u043c\u0441 \u00b7 \u043f\u043e \u0441\u043b\u0443\u0445\u0430, \u0431\u0435\u0437 \u0441\u043f\u0438\u0440\u0430\u043d\u0435"

    const-string v2, "0 ms \u00b7 by ear, no stopping"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 767
    :goto_13
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 769
    :cond_17
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "\u0437\u0430\u043a\u044a\u0441\u043d\u0435\u043d\u0438\u0435 %+d \u043c\u0441 \u00b7 \u043e\u0431\u0449\u043e %d \u043c\u0441"

    const-string v3, "delay %+d ms \u00b7 total %d ms"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerMs:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->audioLatency()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v0, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_13
.end method

.method renderSync()V
    .registers 4

    .prologue
    .line 2230
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    if-nez v0, :cond_5

    .line 2253
    :cond_4
    :goto_4
    return-void

    .line 2235
    :cond_5
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v0, :cond_11

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    if-nez v0, :cond_11

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-nez v0, :cond_38

    .line 2236
    :cond_11
    const-string v1, ""

    .line 2237
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    .line 2248
    :goto_15
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 2249
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2250
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2251
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_c7

    const/4 v0, 0x0

    :goto_34
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_4

    .line 2238
    :cond_38
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_7d

    .line 2239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0421\u0438\u043d\u0445\u0440\u043e\u043d \u2713 "

    const-string v2, "In sync \u2713 "

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00b1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncErr:I

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->widthMs()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u043c\u0441"

    const-string v2, " ms"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2240
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    goto :goto_15

    .line 2241
    :cond_7d
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_bb

    .line 2242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0418\u0437\u0440\u0430\u0432\u043d\u044f\u0432\u0430\u043c "

    const-string v2, "Aligning "

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncErr:I

    if-lez v0, :cond_b8

    const-string v0, "+"

    :goto_99
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncErr:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u043c\u0441"

    const-string v2, " ms"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2243
    const v0, -0x1f5fd0

    goto/16 :goto_15

    .line 2242
    :cond_b8
    const-string v0, ""

    goto :goto_99

    .line 2245
    :cond_bb
    const-string v0, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u0432\u0430\u043c \u0441\u0438\u043d\u0445\u0440\u043e\u043d\u0430\u2026"

    const-string v1, "Checking sync\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2246
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    goto/16 :goto_15

    .line 2251
    :cond_c7
    const/16 v0, 0x8

    goto/16 :goto_34
.end method

.method rendered(II[B)V
    .registers 10

    .prologue
    const/4 v5, 0x0

    .line 2309
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    if-ne p1, v0, :cond_d

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_d

    if-nez p3, :cond_10

    .line 2310
    :cond_d
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    .line 2335
    :goto_f
    return-void

    .line 2313
    :cond_10
    const/16 v0, 0x12c

    invoke-virtual {p0, p2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->expect(II)V

    .line 2314
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1d
    :goto_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_66

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2315
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 2316
    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1d

    .line 2319
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pauseStr:Ljava/util/Map;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 2320
    if-eqz v0, :cond_55

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 2321
    :goto_46
    const-string v3, "XSR"

    invoke-virtual {v2, v3, p3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->upload(Ljava/lang/String;[B)V

    .line 2322
    iget-boolean v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v3, :cond_5d

    .line 2323
    const-string v3, "XSR"

    invoke-virtual {v2, v3, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->play(Ljava/lang/String;I)V

    goto :goto_1d

    .line 2320
    :cond_55
    const/4 v0, 0x1

    iget v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_46

    .line 2325
    :cond_5d
    const-string v3, "XSR"

    invoke-virtual {v2, v3, p3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->start(Ljava/lang/String;[B)V

    .line 2326
    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength(I)V

    goto :goto_1d

    .line 2329
    :cond_66
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    .line 2330
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 2331
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    invoke-direct {v1, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2332
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 2333
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 2334
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_f
.end method

.method resume()V
    .registers 9

    .prologue
    .line 2531
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-nez v0, :cond_9

    .line 2542
    :cond_8
    :goto_8
    return-void

    .line 2534
    :cond_9
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    instance-of v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-eqz v0, :cond_17

    .line 2536
    :try_start_f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_17} :catch_30

    .line 2540
    :cond_17
    :goto_17
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->startedAt:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedAt:J

    sub-long/2addr v4, v6

    add-long/2addr v2, v4

    iput-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->startedAt:J

    .line 2541
    const/4 v0, 0x0

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resync(I)V

    goto :goto_8

    .line 2537
    :catch_30
    move-exception v0

    goto :goto_17
.end method

.method resync(I)V
    .registers 10

    .prologue
    const/4 v7, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 2269
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    if-nez v1, :cond_c

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-nez v1, :cond_d

    .line 2295
    :cond_c
    :goto_c
    return-void

    .line 2272
    :cond_d
    iput-boolean v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    .line 2273
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rateNow:F

    .line 2275
    :try_start_11
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->pause()V

    .line 2276
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->rate(F)V

    .line 2277
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v1, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->seekTo(I)V
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_22} :catch_8c

    .line 2280
    :goto_22
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    move v1, v0

    move v4, v0

    .line 2282
    :goto_26
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_4e

    .line 2283
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    if-ne v0, v2, :cond_8e

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->fromMs:I

    if-gt v0, p1, :cond_8e

    move v2, v1

    .line 2282
    :goto_49
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    move v4, v2

    goto :goto_26

    .line 2287
    :cond_4e
    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    .line 2288
    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->switchedTo:I

    .line 2289
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v3

    .line 2290
    new-instance v6, Ljava/lang/Thread;

    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Render;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget v5, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->toMs:I

    move-object v1, p0

    move v4, p1

    invoke-direct/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Render;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;II)V

    const-string v1, "xems-bluetens-resync"

    invoke-direct {v6, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2291
    invoke-virtual {v6, v7}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 2292
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 2293
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u041f\u043e\u0434\u0433\u043e\u0442\u0432\u044f\u043c \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430 \u043e\u0442\u0442\u0443\u043a\u2026"

    const-string v2, "Preparing the program from here\u2026"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 2294
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_c

    .line 2278
    :catch_8c
    move-exception v1

    goto :goto_22

    :cond_8e
    move v2, v4

    goto :goto_49
.end method

.method retry()V
    .registers 3

    .prologue
    .line 1018
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1019
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1020
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1021
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1022
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1023
    return-void
.end method

.method rtt()I
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 1906
    .line 1907
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v1, v0

    move v2, v0

    :goto_b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1908
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v4, :cond_32

    .line 1909
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->rttMs:I

    add-int/2addr v2, v0

    .line 1910
    add-int/lit8 v0, v1, 0x1

    :goto_28
    move v1, v0

    .line 1912
    goto :goto_b

    .line 1913
    :cond_2a
    if-lez v1, :cond_2f

    div-int v0, v2, v1

    :goto_2e
    return v0

    :cond_2f
    const/16 v0, 0x50

    goto :goto_2e

    :cond_32
    move v0, v1

    goto :goto_28
.end method

.method runLayout(Landroid/widget/LinearLayout;)V
    .registers 15

    .prologue
    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v11, -0x1

    const/high16 v10, 0x41400000    # 12.0f

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 657
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 658
    const/16 v3, 0x30

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 659
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v4, 0x4

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 660
    const v3, 0x3fd33333    # 1.65f

    invoke-virtual {p0, v0, v3, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 661
    invoke-virtual {p0, v0, v12, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 662
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v5

    .line 664
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 665
    const/16 v6, 0x10

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 666
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->name()Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x41880000    # 17.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v6, v7, v8, v9, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 667
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 668
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 669
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v1, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 670
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v7, ""

    const/high16 v8, 0x41500000    # 13.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v6, v7, v8, v9, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    .line 671
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    new-instance v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$ShowLog;

    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-direct {v7, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$ShowLog;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 672
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 673
    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 674
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 675
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v7, ""

    const/high16 v8, 0x41d00000    # 26.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v6, v7, v8, v9, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    .line 676
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 677
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 678
    const/high16 v0, 0x43c30000    # 390.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    .line 679
    const/high16 v0, 0x438d0000    # 282.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v7

    .line 680
    if-eqz v5, :cond_291

    iget-object v0, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_291

    .line 681
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeHost(Z)Landroid/view/View;

    move-result-object v0

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 685
    :cond_c5
    :goto_c5
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_df

    if-eqz v5, :cond_d3

    iget-object v0, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_df

    .line 686
    :cond_d3
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeHost(Z)Landroid/view/View;

    move-result-object v0

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 688
    :cond_df
    if-eqz v5, :cond_ed

    iget-boolean v0, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    if-nez v0, :cond_2a5

    iget-object v0, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2a5

    :cond_ed
    move v0, v2

    .line 690
    :goto_ee
    new-instance v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    iget-object v9, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v9, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v8, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;-><init>(Landroid/content/Context;)V

    iput-object v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    .line 691
    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 692
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 693
    if-eqz v0, :cond_2a8

    const/high16 v0, 0x428c0000    # 70.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v0

    sub-int v0, v6, v0

    :goto_10e
    invoke-direct {v8, v11, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 694
    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v0

    iput v0, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 695
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    invoke-virtual {v3, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 696
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 697
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 698
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    new-instance v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Seek;

    invoke-direct {v5, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Seek;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->seekable(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip$Seek;)V

    .line 699
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42680000    # 58.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v0, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 700
    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 701
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {v3, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 702
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v5, ""

    const/high16 v6, 0x41480000    # 12.5f

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v0, v5, v6, v7, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    .line 703
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v6, 0x6

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 705
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 706
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 707
    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    const/high16 v5, 0x41200000    # 10.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    const/high16 v7, 0x41200000    # 10.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v7

    invoke-virtual {v0, v3, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 708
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

    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v7

    invoke-static {v3, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 709
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 710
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

    .line 711
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v6, "\u0432\u0441\u0435\u043a\u0438 \u0434\u043e \u0441\u0432\u043e\u044f \ud83d\udd12"

    const-string v7, "each up to their \ud83d\udd12"

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v5, v6, v10, v7, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 712
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v1, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 713
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v5, "\u2212"

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v8, 0x38

    invoke-static {v3, v5, v6, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v3

    .line 714
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v6, "+"

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v8, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v9, 0x38

    invoke-static {v5, v6, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v5

    .line 715
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-direct {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;)V

    invoke-static {v3, v6, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 716
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-direct {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;)V

    invoke-static {v5, v6, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 717
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 718
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42600000    # 56.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    const/high16 v6, 0x42600000    # 56.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    invoke-direct {v2, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 719
    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 720
    invoke-virtual {v0, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 721
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 722
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_274

    .line 723
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "\u041d\u044f\u043c\u0430 \u0441\u0432\u044a\u0440\u0437\u0430\u043d\u0438 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430."

    const-string v3, "No pads linked."

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41600000    # 14.0f

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v0, v2, v3, v5, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v3, 0xc

    .line 724
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 723
    invoke-virtual {v4, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_274
    move v2, v1

    .line 726
    :goto_275
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_2dd

    .line 727
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 728
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    if-nez v1, :cond_2b1

    .line 726
    :goto_28d
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_275

    .line 682
    :cond_291
    if-eqz v5, :cond_c5

    iget-boolean v0, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    if-eqz v0, :cond_c5

    .line 683
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->picture()Landroid/view/View;

    move-result-object v0

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_c5

    :cond_2a5
    move v0, v1

    .line 688
    goto/16 :goto_ee

    .line 693
    :cond_2a8
    sub-int v0, v6, v7

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    sub-int/2addr v0, v6

    goto/16 :goto_10e

    .line 731
    :cond_2b1
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_2c8

    .line 732
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 734
    :cond_2c8
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v5, 0xa

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 735
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v1, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->renderPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    goto :goto_28d

    .line 737
    :cond_2dd
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerRow()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v2, 0xe

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 738
    return-void
.end method

.method saveYt()V
    .registers 9

    .prologue
    const/16 v7, 0x20

    const/16 v6, 0xa

    const/16 v5, 0x9

    .line 1291
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1292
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

    .line 1293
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

    .line 1295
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

    .line 1296
    return-void
.end method

.method seek(F)V
    .registers 4

    .prologue
    .line 2519
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-nez v0, :cond_9

    .line 2528
    :cond_8
    :goto_8
    return-void

    .line 2523
    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->duration()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int v0, v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    .line 2524
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->seekTo(I)V
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_1b} :catch_1f

    .line 2527
    :goto_1b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->headNow()V

    goto :goto_8

    .line 2525
    :catch_1f
    move-exception v0

    goto :goto_1b
.end method

.method seekEnd(F)V
    .registers 12

    .prologue
    .line 2505
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    if-nez v0, :cond_10

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-nez v0, :cond_14

    .line 2506
    :cond_10
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seek(F)V

    .line 2516
    :goto_13
    return-void

    .line 2510
    :cond_14
    :try_start_14
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->duration()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int v0, v0

    .line 2511
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "\u21c6 \u043b\u0435\u043d\u0442\u0430\u0442\u0430: %.2f s \u2014 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430 \u043e\u0442\u0442\u0430\u043c"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    int-to-double v6, v0

    const-wide v8, 0x408f400000000000L    # 1000.0

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2512
    const/4 v1, -0x1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    .line 2513
    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resync(I)V
    :try_end_44
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_44} :catch_45

    goto :goto_13

    .line 2514
    :catch_45
    move-exception v0

    goto :goto_13
.end method

.method select(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V
    .registers 3

    .prologue
    .line 1118
    if-nez p1, :cond_3

    .line 1126
    :cond_2
    :goto_2
    return-void

    .line 1121
    :cond_3
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 1122
    if-ltz v0, :cond_2

    .line 1123
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->selected:I

    .line 1124
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    goto :goto_2
.end method

.method sendPart(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V
    .registers 9

    .prologue
    const/4 v5, 0x2

    .line 229
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 230
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_29

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    if-ne v0, v5, :cond_29

    invoke-virtual {p0, v1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->onPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)Z

    move-result v0

    if-nez v0, :cond_29

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->sending(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 245
    :cond_29
    :goto_29
    return-void

    .line 233
    :cond_2a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 234
    if-eqz v0, :cond_3e

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ge v0, v5, :cond_29

    .line 237
    :cond_3e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "#"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "#"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->bytes:[B

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->md5([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 238
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tries:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 239
    if-eqz v0, :cond_90

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x3

    if-lt v3, v4, :cond_90

    .line 240
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_29

    .line 243
    :cond_90
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tries:Ljava/util/Map;

    if-eqz v0, :cond_ba

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    :goto_9a
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v3, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->bytes:[B

    invoke-virtual {v1, v2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->upload(Ljava/lang/String;[B)V

    goto/16 :goto_29

    .line 243
    :cond_ba
    const/4 v0, 0x1

    goto :goto_9a
.end method

.method settings()V
    .registers 11

    .prologue
    const/high16 v5, 0x41a00000    # 20.0f

    const/high16 v9, 0x41900000    # 18.0f

    const/high16 v8, 0x41480000    # 12.5f

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 1047
    new-instance v1, Landroid/app/Dialog;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1048
    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->settingsDialog:Landroid/app/Dialog;

    .line 1049
    invoke-virtual {v1, v7}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1050
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1051
    const/high16 v0, 0x41b00000    # 22.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v0

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-virtual {v2, v0, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1052
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u0423\u0441\u0435\u0449\u0430\u043d\u0435"

    const-string v4, "Feel"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v3, v9, v4, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1053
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

    .line 1054
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 1053
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1055
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u201e\u0426\u044f\u043b\u0430\u0442\u0430 \u043c\u0443\u0437\u0438\u043a\u0430\u201c \u0434\u043e\u0431\u0430\u0432\u044f \u0438 \u043c\u0435\u043b\u043e\u0434\u0438\u044f\u0442\u0430 \u043c\u0435\u0436\u0434\u0443 \u0443\u0434\u0430\u0440\u0438\u0442\u0435 \u2014 \u043f\u043e-\u0431\u044a\u0440\u0437\u043e \u0438 \u043f\u043e-\u043b\u0435\u043a\u043e \u043f\u0440\u0438 \u0441\u0432\u0435\u0442\u044a\u043b \u0437\u0432\u0443\u043a, \u043f\u043e-\u0431\u0430\u0432\u043d\u043e \u0438 \u043f\u043e-\u0434\u044a\u043b\u0431\u043e\u043a\u043e \u043f\u0440\u0438 \u0442\u044a\u043c\u0435\u043d."

    const-string v4, "\u201cThe whole music\u201d adds the melody between the hits."

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v0, v3, v8, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v4, 0x6

    .line 1057
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 1055
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1058
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u0421\u0438\u043d\u0445\u0440\u043e\u043d\u044a\u0442 \u0441\u0435 \u043d\u0430\u0433\u043b\u0430\u0441\u044f\u0432\u0430 \u0441\u0430\u043c \u043f\u0440\u0435\u0437 \u0446\u044f\u043b\u043e\u0442\u043e \u0432\u0440\u0435\u043c\u0435: \u043c\u0435\u0440\u0438 \u043a\u043e\u043b\u043a\u043e \u0431\u044a\u0440\u0437\u043e \u043e\u0442\u0433\u043e\u0432\u0430\u0440\u044f \u0432\u0441\u044f\u043a\u043e \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e \u0438 \u043a\u043e\u043b\u043a\u043e \u0437\u0430\u043a\u044a\u0441\u043d\u044f\u0432\u0430 \u0437\u0432\u0443\u043a\u044a\u0442 \u043d\u0430 \u0442\u0430\u0431\u043b\u0435\u0442\u0430 \u0438\u043b\u0438 \u043a\u043e\u043b\u043e\u043d\u0430\u0442\u0430."

    const-string v4, "Sync adjusts itself all the time: each pad\'s answer time and the sound\'s delay are measured."

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v0, v3, v8, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v4, 0x10

    .line 1061
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 1058
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1062
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v4, "Done"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1063
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Close;

    invoke-direct {v3, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Close;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1064
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/high16 v5, 0x42500000    # 52.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1065
    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1066
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1067
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1068
    if-eqz v0, :cond_120

    .line 1069
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1070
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

    .line 1073
    :cond_120
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderInfo()V

    .line 1074
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 1075
    return-void
.end method

.method showTube()V
    .registers 10

    .prologue
    const/4 v4, -0x1

    const/high16 v8, 0x42500000    # 52.0f

    const/high16 v7, 0x41400000    # 12.0f

    .line 1027
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-nez v0, :cond_a

    .line 1042
    :goto_9
    return-void

    .line 1030
    :cond_a
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const v2, 0x103000a

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 1031
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1032
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->attach(Landroid/view/ViewGroup;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1033
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u2715"

    const/high16 v4, -0x67000000

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v6, 0x34

    invoke-static {v2, v3, v4, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    .line 1034
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Close;

    invoke-direct {v3, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Close;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1035
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    const v6, 0x800035

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1036
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1037
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 1038
    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1039
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1040
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeBack;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeBack;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1041
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto :goto_9
.end method

.method source(I)V
    .registers 4

    .prologue
    .line 1129
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "music_src"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1130
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1131
    return-void
.end method

.method sourceRow(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .registers 12

    .prologue
    .line 513
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    .line 514
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 515
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_15e

    const v1, -0x10bbbc

    .line 516
    :goto_1b
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 517
    const/16 v2, 0x10

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 518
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

    .line 519
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v5, v2

    .line 520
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

    .line 522
    const/4 v1, 0x1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 523
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;

    invoke-direct {v1, p0, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 524
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 525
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

    .line 526
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 527
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/high16 v5, 0x41700000    # 15.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v7, 0x1

    invoke-static {v1, p2, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 528
    const/4 v5, 0x2

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 529
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 530
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 531
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_16d

    const/4 v1, 0x1

    :goto_c4
    invoke-virtual {p0, p1, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stateOf(Landroid/net/Uri;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Z)[Ljava/lang/String;

    move-result-object v0

    .line 532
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

    .line 533
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 534
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 535
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 536
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 537
    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 538
    invoke-virtual {v4, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 539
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

    .line 540
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;

    invoke-direct {v1, p0, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 541
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 542
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_15d

    .line 543
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\u22ef"

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v0, v1, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 544
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$More;

    invoke-direct {v1, p0, p3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$More;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 545
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42400000    # 48.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    const/high16 v3, 0x42400000    # 48.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 546
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 547
    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 549
    :cond_15d
    return-object v4

    .line 515
    :cond_15e
    const v1, -0x1fb430

    goto/16 :goto_1b

    .line 521
    :cond_163
    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v2, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    goto/16 :goto_62

    .line 531
    :cond_16d
    const/4 v1, 0x0

    goto/16 :goto_c4

    .line 539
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

.method speakerRow()Landroid/view/View;
    .registers 13

    .prologue
    const/4 v11, 0x0

    const/high16 v10, 0x41400000    # 12.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v8, 0x41000000    # 8.0f

    const/high16 v7, 0x42400000    # 48.0f

    .line 742
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 743
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 744
    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 745
    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v2, v2

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->STROKE:I

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-static {v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 746
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 747
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\ud83d\udd08 \u041a\u043e\u043b\u043e\u043d\u043a\u0430"

    const-string v4, "\ud83d\udd08 Speaker"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41700000    # 15.0f

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v6, 0x1

    invoke-static {v2, v3, v4, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 748
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, ""

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v2, v3, v10, v4, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerText:Landroid/widget/TextView;

    .line 749
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerText:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 750
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v11, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 751
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "\u2212"

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v1, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    .line 752
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "+"

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v6, 0x30

    invoke-static {v2, v3, v4, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    .line 753
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Speaker;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Speaker;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    const/4 v4, -0x1

    invoke-static {v1, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 754
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Speaker;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Speaker;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    const/4 v4, 0x1

    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 755
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 756
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 757
    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 758
    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 759
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderSpeaker()V

    .line 760
    return-object v0
.end method

.method speakerStep(I)V
    .registers 7

    .prologue
    .line 774
    const/16 v0, -0x12c

    const/16 v1, 0x258

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerMs:I

    mul-int/lit8 v3, p1, 0xa

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerMs:I

    .line 775
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "bt_speaker_ms"

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerMs:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 776
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderSpeaker()V

    .line 777
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "\ud83d\udd08 \u043a\u043e\u043b\u043e\u043d\u043a\u0430 %+d ms (\u043e\u0431\u0449\u043e %d ms)"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerMs:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->audioLatency()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 778
    return-void
.end method

.method started()V
    .registers 9

    .prologue
    const/4 v7, 0x1

    const/4 v2, 0x0

    .line 1946
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padStartAt:J

    .line 1947
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    .line 1948
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 1949
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 1950
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    .line 1951
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1952
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 1953
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_23
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1954
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "music_str_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 1955
    if-le v1, v7, :cond_68

    int-to-float v1, v1

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1956
    :goto_5b
    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    if-lez v5, :cond_65

    .line 1957
    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 1959
    :cond_65
    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    goto :goto_23

    :cond_68
    move v1, v2

    .line 1955
    goto :goto_5b

    .line 1961
    :cond_6a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;

    invoke-direct {v1, p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v4, 0xfa

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1962
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7f

    .line 1970
    :goto_7e
    return-void

    .line 1965
    :cond_7f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->open(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 1966
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->surfaceChanged()V

    .line 1967
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seenStarts:I

    .line 1968
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;

    invoke-direct {v1, p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v2, 0x14

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1969
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    goto :goto_7e
.end method

.method stateOf(Landroid/net/Uri;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Z)[Ljava/lang/String;
    .registers 13

    .prologue
    const/4 v5, 0x2

    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 554
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    invoke-virtual {p1, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    if-nez p2, :cond_22

    .line 555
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

    .line 570
    :goto_21
    return-object v0

    .line 557
    :cond_22
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-ne v0, p2, :cond_6f

    .line 558
    new-array v1, v5, [Ljava/lang/String;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    if-eqz v0, :cond_40

    const-string v0, "\u0437\u0430\u0440\u0435\u0436\u0434\u0430\u043c \u0437\u0430 \u0443\u0447\u0435\u043d\u0435\u2026"

    const-string v2, "loading to learn\u2026"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 559
    :goto_34
    aput-object v0, v1, v7

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v8

    move-object v0, v1

    .line 558
    goto :goto_21

    .line 559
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

    .line 561
    :cond_6f
    iget-boolean v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    if-eqz v0, :cond_88

    .line 562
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

    .line 564
    :cond_88
    iget-object v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-nez v0, :cond_b0

    .line 565
    new-array v1, v5, [Ljava/lang/String;

    iget-boolean v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->learnFail:Z

    if-eqz v0, :cond_a7

    const-string v0, "\u043d\u0435 \u0441\u0435 \u0447\u0443 \u2014 \u22ef \u2192 \u201e\u041a\u0430\u0440\u0442\u0430 \u043e\u0442 \u0444\u0430\u0439\u043b\u201c"

    const-string v2, "not heard \u2014 \u22ef \u2192 \u201cMap from a file\u201d"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 566
    :goto_9a
    aput-object v0, v1, v7

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v8

    move-object v0, v1

    .line 565
    goto/16 :goto_21

    .line 566
    :cond_a7
    const-string v0, "\u0449\u0435 \u0433\u043e \u043d\u0430\u0443\u0447\u0430"

    const-string v2, "will be learned"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_9a

    .line 568
    :cond_b0
    iget-object v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v0

    div-int/lit16 v2, v0, 0x3e8

    .line 569
    iget-object v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->beat:Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;

    if-eqz v0, :cond_135

    iget-object v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->beat:Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->steady()Z

    move-result v0

    if-eqz v0, :cond_135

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

    .line 570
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

    move-result-object v2

    .line 571
    iget-boolean v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->fromLibrary:Z

    if-eqz v0, :cond_138

    const-string v0, " \u00b7 \u043e\u0442 \u0431\u0438\u0431\u043b\u0438\u043e\u0442\u0435\u043a\u0430\u0442\u0430"

    const-string v3, " \u00b7 from the library"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_120
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v7

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v8

    move-object v0, v1

    .line 570
    goto/16 :goto_21

    .line 569
    :cond_135
    const-string v0, ""

    goto :goto_e5

    .line 571
    :cond_138
    const-string v0, ""

    goto :goto_120
.end method

.method stopped()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 2560
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 2561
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

    .line 2562
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x1

    if-le v1, v3, :cond_11

    .line 2563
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

    .line 2566
    :cond_5b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2567
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->releasePlayers()V

    .line 2568
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->closeFull()V

    .line 2569
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    .line 2570
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    .line 2571
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->switchedTo:I

    .line 2572
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padNs:J

    .line 2573
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->aligning:Z

    .line 2574
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    .line 2575
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mapDelta:I

    .line 2576
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lags:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 2577
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncState:I

    .line 2578
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_90

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->hear:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    if-eqz v0, :cond_90

    .line 2579
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->listen(Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;)V

    .line 2581
    :cond_90
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_98
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ab

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2582
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iput-boolean v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->quietStat:Z

    goto :goto_98

    .line 2584
    :cond_ab
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    .line 2585
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 2586
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 2587
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rateNow:F

    .line 2588
    return-void
.end method

.method store(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V
    .registers 16

    .prologue
    const/4 v7, 0x0

    .line 1469
    iget v6, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    .line 1470
    new-array v3, v6, [F

    .line 1471
    new-array v4, v6, [F

    .line 1472
    new-array v5, v6, [F

    move v1, v7

    .line 1473
    :goto_a
    if-ge v1, v6, :cond_3b

    .line 1474
    iget-object v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->loudRms:[F

    aget v0, v0, v1

    float-to-double v8, v0

    .line 1475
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

    .line 1476
    iget-object v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->rhythm:[F

    aget v0, v0, v1

    aput v0, v4, v1

    .line 1477
    iget-object v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    if-eqz v0, :cond_38

    iget-object v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    aget v0, v0, v1

    :goto_2f
    aput v0, v5, v1

    .line 1473
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_a

    .line 1475
    :cond_35
    const/high16 v0, -0x3d380000    # -100.0f

    goto :goto_1f

    .line 1477
    :cond_38
    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_2f

    .line 1480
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

    .line 1481
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_74

    .line 1482
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShareMap;

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    iget-object v9, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    invoke-virtual {v9}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v1, v2, v8, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShareMap;-><init>(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "xems-map-share"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1483
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1484
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_74
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_74} :catch_7d

    .line 1489
    :cond_74
    :goto_74
    invoke-static {v3, v4, v5, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->analyse([F[F[FI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    move-result-object v0

    iput-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    .line 1490
    iput-boolean v7, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    .line 1491
    return-void

    .line 1486
    :catch_7d
    move-exception v0

    .line 1487
    const-string v1, "BluetensMusic.store"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_74
.end method

.method surfaceChanged()V
    .registers 3

    .prologue
    .line 1973
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_14

    .line 1974
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->current()Landroid/view/Surface;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->surface(Landroid/view/Surface;)V

    .line 1975
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fitAll()V

    .line 1977
    :cond_14
    return-void
.end method

.method syncChange(I)V
    .registers 2

    .prologue
    .line 2591
    return-void
.end method

.method thumb(Ljava/lang/String;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;II)Landroid/view/View;
    .registers 14

    .prologue
    const/4 v8, -0x1

    const/high16 v4, 0x41200000    # 10.0f

    const/4 v7, 0x1

    const v6, -0x1fb430

    const/4 v3, 0x0

    .line 876
    new-instance v1, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 877
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 878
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

    .line 879
    invoke-virtual {v1, v7}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 880
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_60

    .line 881
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->thumbs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 882
    if-eqz v0, :cond_4a

    .line 883
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_41
    move-object v0, v1

    .line 898
    :goto_42
    return-object v0

    .line 878
    :cond_43
    const/16 v0, 0x33

    invoke-static {v6, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v0

    goto :goto_1f

    .line 885
    :cond_4a
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 886
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;

    invoke-direct {v2, p0, p1, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Landroid/widget/ImageView;)V

    const-string v3, "xems-yt-thumb"

    invoke-direct {v0, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 887
    invoke-virtual {v0, v7}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 888
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_41

    .line 892
    :cond_60
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 893
    const/16 v0, 0x33

    invoke-static {v6, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v0

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v0, v2, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 894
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

    .line 896
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 897
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v1

    .line 898
    goto :goto_42

    .line 894
    :cond_b3
    const-string v0, "\u266a"

    goto :goto_87
.end method

.method thumbed(Ljava/lang/String;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .registers 5

    .prologue
    .line 928
    if-nez p3, :cond_3

    .line 935
    :cond_2
    :goto_2
    return-void

    .line 931
    :cond_3
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->thumbs:Ljava/util/Map;

    invoke-interface {v0, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 932
    invoke-virtual {p2}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 933
    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_2
.end method

.method titled(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 1335
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_7

    .line 1351
    :cond_6
    :goto_6
    return-void

    .line 1338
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

    .line 1339
    const/4 v2, 0x0

    aget-object v2, v0, v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 1340
    const/4 v2, 0x1

    aput-object p2, v0, v2

    goto :goto_d

    .line 1343
    :cond_26
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1344
    if-eqz v0, :cond_3a

    .line 1345
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 1347
    :cond_3a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->saveYt()V

    .line 1348
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-nez v0, :cond_6

    .line 1349
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    goto :goto_6
.end method

.method toggle(Landroid/net/Uri;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 1544
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_b

    .line 1560
    :cond_a
    :goto_a
    return-void

    .line 1547
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_34

    .line 1548
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_2f

    .line 1549
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u0414\u043e 10 \u0437\u0430\u043f\u0438\u0441\u0430 \u0432 \u043f\u043b\u0435\u0439\u043b\u0438\u0441\u0442\u0430."

    const-string v2, "Up to 10 items."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1550
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_a

    .line 1553
    :cond_2f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1555
    :cond_34
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1556
    if-eqz v0, :cond_44

    .line 1557
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 1559
    :cond_44
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_a
.end method

.method totalMs()J
    .registers 6

    .prologue
    .line 301
    const-wide/16 v0, 0x0

    .line 302
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v2, :cond_24

    .line 303
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-wide v2, v0

    :goto_d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 304
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    int-to-long v0, v0

    add-long/2addr v0, v2

    move-wide v2, v0

    .line 305
    goto :goto_d

    .line 306
    :cond_21
    const-wide/16 v0, 0xbb8

    add-long/2addr v0, v2

    .line 308
    :cond_24
    return-wide v0
.end method

.method tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;
    .registers 5

    .prologue
    .line 252
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-nez v0, :cond_16

    .line 253
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeEvents;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeEvents;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-direct {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;-><init>(Landroid/app/Activity;Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;Landroid/content/SharedPreferences;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    .line 255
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

    .line 845
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 846
    const/high16 v1, -0x1000000

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2, v4, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 847
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->attach(Landroid/view/ViewGroup;Landroid/view/ViewGroup$LayoutParams;)V

    .line 849
    if-eqz p1, :cond_64

    .line 850
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "\u26f6"

    const/high16 v3, -0x67000000

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v1, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    .line 851
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 852
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    const v5, 0x800035

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 853
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 854
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 855
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 857
    :cond_64
    return-object v0
.end method

.method uploadLeft()I
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 365
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v1, :cond_18

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_18

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->bytes:[B

    array-length v0, v0

    :cond_18
    return v0
.end method

.method view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;
    .registers 11

    .prologue
    .line 1201
    if-eqz p1, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_a

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-nez v0, :cond_c

    .line 1202
    :cond_a
    const/4 v0, 0x0

    .line 1229
    :goto_b
    return-object v0

    .line 1204
    :cond_c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 1205
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;-><init>()V

    .line 1206
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v0

    iput v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    .line 1207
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

    .line 1208
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    if-ne v1, v3, :cond_25

    .line 1211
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

    .line 1212
    iget v6, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v7, 0x4

    if-eq v6, v7, :cond_3d

    .line 1215
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    invoke-direct {v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;-><init>()V

    .line 1216
    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->fromMs:I

    iget v8, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    add-int/2addr v7, v8

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v8, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    sub-int/2addr v7, v8

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    .line 1217
    iget v7, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    .line 1218
    iget v7, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    .line 1219
    iget v7, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    .line 1220
    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    iput v1, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    .line 1221
    iget-object v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3d

    .line 1223
    :cond_75
    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    add-int/2addr v1, v5

    iput v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    .line 1224
    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    add-int/2addr v1, v5

    iput v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    .line 1225
    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    add-int/2addr v1, v5

    iput v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    .line 1226
    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->coarse:I

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->coarse:I

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->coarse:I

    goto :goto_25

    .line 1228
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

    .line 1229
    goto/16 :goto_b

    .line 1228
    :cond_b8
    const/4 v0, 0x0

    goto :goto_b3
.end method

.method watch()V
    .registers 15

    .prologue
    .line 1993
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_7

    .line 2139
    :goto_6
    return-void

    .line 1996
    :cond_7
    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 1997
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->primary()Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    move-result-object v1

    .line 1999
    if-eqz v1, :cond_7e

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->aligning:Z

    if-eqz v0, :cond_7e

    iget v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->starts:I

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seenStarts:I

    if-eq v0, v2, :cond_7e

    iget-wide v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->startedNs:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-eqz v0, :cond_7e

    .line 2000
    iget v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->starts:I

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seenStarts:I

    .line 2001
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->aligning:Z

    .line 2002
    iget-wide v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->startedNs:J

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rtt()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-long v6, v0

    const-wide/32 v8, 0xf4240

    mul-long/2addr v6, v8

    sub-long/2addr v4, v6

    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padNs:J

    .line 2003
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->alignFrom:I

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->segFrom:I

    .line 2004
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->alignSongStart:I

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->segSongStart:I

    .line 2005
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->reset()V

    .line 2006
    iget v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSeq:I

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockSeq:I

    .line 2007
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockWarned:Z

    .line 2008
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "\u23f1 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430 \u0442\u0440\u044a\u0433\u043d\u0430: %.2f s \u043e\u0442 \u0437\u0430\u043f\u0438\u0441\u0430 \u043f\u0440\u0438 %d ms \u0432 \u043d\u0435\u044f (rtt %d)"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    iget v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->segFrom:I

    int-to-double v6, v6

    const-wide v8, 0x408f400000000000L    # 1000.0

    div-double/2addr v6, v8

    .line 2009
    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    iget v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->segSongStart:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x2

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rtt()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    .line 2008
    invoke-static {v0, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2011
    :cond_7e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_de

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->aligning:Z

    if-nez v0, :cond_de

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    if-eqz v0, :cond_de

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    if-nez v0, :cond_de

    .line 2013
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->segSongStart:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padNs:J

    sub-long/2addr v4, v6

    const-wide/32 v6, 0xf4240

    div-long/2addr v4, v6

    long-to-int v2, v4

    sub-int/2addr v0, v2

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->audioLatency()I

    move-result v2

    sub-int/2addr v0, v2

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->startLatency()I

    move-result v2

    sub-int/2addr v0, v2

    .line 2014
    const/16 v2, 0x19

    if-gt v0, v2, :cond_de

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->ready()Z

    move-result v0

    if-eqz v0, :cond_de

    .line 2015
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    .line 2017
    :try_start_b8
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I

    move-result v0

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->segFrom:I

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v2, 0x3c

    if-le v0, v2, :cond_d0

    .line 2018
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->segFrom:I

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->seekTo(I)V

    .line 2020
    :cond_d0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->start()V

    .line 2021
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaStartedAt:J

    .line 2022
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z
    :try_end_de
    .catch Ljava/lang/Throwable; {:try_start_b8 .. :try_end_de} :catch_19c

    .line 2029
    :cond_de
    :goto_de
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    instance-of v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-eqz v0, :cond_111

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_111

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    if-nez v0, :cond_111

    .line 2030
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->playAsked:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x5dc

    cmp-long v0, v4, v6

    if-gez v0, :cond_1a4

    const/4 v0, 0x1

    .line 2031
    :goto_fc
    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v2, :cond_1a7

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    const/4 v4, 0x3

    if-ne v2, v4, :cond_1a7

    if-nez v0, :cond_1a7

    .line 2032
    const-string v0, "\u25b6 \u043f\u0443\u0441\u043d\u0430\u0442\u043e \u0432 YouTube \u2014 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430 \u043f\u0440\u043e\u0434\u044a\u043b\u0436\u0430\u0432\u0430 \u043e\u0442\u0442\u0430\u043c"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2033
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resume()V

    .line 2044
    :cond_111
    :goto_111
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_1d7

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v0, :cond_1d7

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v0, :cond_1d7

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    if-nez v0, :cond_1d7

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    if-nez v0, :cond_1d7

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->playing()Z

    move-result v0

    if-eqz v0, :cond_1d7

    const/4 v0, 0x1

    move v2, v0

    .line 2045
    :goto_12f
    if-nez v2, :cond_134

    .line 2046
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    .line 2048
    :cond_134
    if-eqz v2, :cond_401

    .line 2049
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padSongMs()I

    move-result v4

    .line 2050
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardMs()I

    move-result v5

    .line 2051
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 2052
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    if-ltz v0, :cond_1db

    iget-wide v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ourSeekAt:J

    sub-long v8, v6, v8

    const-wide/16 v10, 0x320

    cmp-long v0, v8, v10

    if-lez v0, :cond_1db

    iget-wide v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaStartedAt:J

    sub-long v8, v6, v8

    const-wide/16 v10, 0x5dc

    cmp-long v0, v8, v10

    if-lez v0, :cond_1db

    .line 2053
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    int-to-float v0, v0

    iget-wide v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeardAt:J

    sub-long v8, v6, v8

    long-to-float v8, v8

    iget v9, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rateNow:F

    mul-float/2addr v8, v9

    add-float/2addr v0, v8

    .line 2054
    int-to-float v8, v5

    sub-float v0, v8, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v8, 0x43e10000    # 450.0f

    cmpl-float v0, v0, v8

    if-lez v0, :cond_1db

    .line 2055
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "\u21c6 \u043f\u0440\u0435\u043c\u0435\u0441\u0442\u0435\u043d\u043e \u043d\u0430 %.2f s \u2014 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430 \u043e\u0442\u0442\u0430\u043c"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    int-to-double v6, v5

    const-wide v8, 0x408f400000000000L    # 1000.0

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2056
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    .line 2057
    const/4 v0, 0x0

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resync(I)V

    goto/16 :goto_6

    .line 2023
    :catch_19c
    move-exception v0

    .line 2024
    const-string v2, "BluetensMusic.start"

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_de

    .line 2030
    :cond_1a4
    const/4 v0, 0x0

    goto/16 :goto_fc

    .line 2034
    :cond_1a7
    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v2, :cond_1d2

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v2, :cond_1d2

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    if-nez v2, :cond_1d2

    if-nez v0, :cond_1d2

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1d2

    .line 2035
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeStopTicks:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeStopTicks:I

    const/4 v2, 0x3

    if-lt v0, v2, :cond_111

    .line 2036
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeStopTicks:I

    .line 2037
    const-string v0, "\u23f8 \u043f\u0430\u0443\u0437\u0430 \u0432 YouTube \u2014 \u043f\u0430\u0434\u043e\u0432\u0435\u0442\u0435 \u0441\u043f\u0438\u0440\u0430\u0442"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2038
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pause()V

    goto/16 :goto_111

    .line 2041
    :cond_1d2
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeStopTicks:I

    goto/16 :goto_111

    .line 2044
    :cond_1d7
    const/4 v0, 0x0

    move v2, v0

    goto/16 :goto_12f

    .line 2061
    :cond_1db
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    .line 2062
    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeardAt:J

    .line 2063
    invoke-virtual {p0, v1, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->checkClock(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    .line 2064
    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->checkSound(I)V

    .line 2065
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mapDelta:I

    add-int/2addr v0, v5

    sub-int v1, v0, v4

    .line 2066
    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncErr:I

    .line 2067
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v6, 0x28

    if-gt v0, v6, :cond_2ff

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->samples:I

    const/4 v6, 0x6

    if-lt v0, v6, :cond_2ff

    const/4 v0, 0x1

    :goto_1fc
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncState:I

    .line 2068
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v6, 0x5dc

    if-le v0, v6, :cond_30d

    .line 2069
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v6, "\u21bb \u0440\u0430\u0437\u043b\u0438\u043a\u0430 %d ms (\u043f\u0440\u0435\u0432\u044a\u0440\u0442\u0430\u043d\u0435 / \u0437\u0430\u0441\u0438\u0447\u0430\u043d\u0435) \u2014 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430 \u043e\u0442\u043d\u043e\u0432\u043e \u043e\u0442 %.2f s"

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v7, v8

    const/4 v8, 0x1

    int-to-double v10, v5

    const-wide v12, 0x408f400000000000L    # 1000.0

    div-double/2addr v10, v12

    .line 2070
    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    aput-object v9, v7, v8

    .line 2069
    invoke-static {v0, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2071
    const/4 v0, 0x0

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resync(I)V

    .line 2087
    :cond_231
    :goto_231
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 2088
    iget-wide v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastNote:J

    sub-long v8, v6, v8

    const-wide/16 v10, 0x7d0

    cmp-long v0, v8, v10

    if-ltz v0, :cond_2bc

    .line 2089
    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastNote:J

    .line 2090
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v7, "\u266a \u0437\u0432\u0443\u043a %.2f s \u00b7 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430 %.2f s \u00b7 \u0440\u0430\u0437\u043b\u0438\u043a\u0430 %+d ms \u00b7 \u0441\u043a\u043e\u0440\u043e\u0441\u0442 %.3f \u00b7 rtt %d \u00b7 \u0437\u0432\u0443\u043a %d \u00b7 \u0447\u0430\u0441\u043e\u0432\u043d\u0438\u043a \u043d\u0430 \u043f\u0430\u0434\u0430 \u00b1%d ms (%d \u043e\u0442\u0433.) \u00b7 \u043a\u0430\u0440\u0442\u0430 %+d ms"

    const/16 v0, 0x9

    new-array v8, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    int-to-double v10, v5

    const-wide v12, 0x408f400000000000L    # 1000.0

    div-double/2addr v10, v12

    .line 2092
    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v8, v0

    const/4 v0, 0x1

    int-to-double v10, v4

    const-wide v12, 0x408f400000000000L    # 1000.0

    div-double/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v8, v0

    const/4 v0, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v8, v0

    const/4 v0, 0x3

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rateNow:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, v8, v0

    const/4 v0, 0x4

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rtt()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v8, v0

    const/4 v0, 0x5

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->audioLatency()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v8, v0

    const/4 v1, 0x6

    .line 2093
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->samples:I

    if-lez v0, :cond_38f

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->widthMs()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    :goto_29a
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v8, v1

    const/4 v0, 0x7

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->samples:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v8, v0

    const/16 v0, 0x8

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mapDelta:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v8, v0

    .line 2090
    invoke-static {v6, v7, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2096
    :cond_2bc
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_392

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    move-object v1, v0

    .line 2097
    :goto_2d1
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    add-int/lit8 v5, v0, 0x1

    .line 2098
    if-eqz v1, :cond_401

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_401

    .line 2099
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2e7
    :goto_2e7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_396

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2100
    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v7, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v7, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v7, :cond_2e7

    .line 2101
    invoke-virtual {p0, v0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sendPart(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    goto :goto_2e7

    .line 2067
    :cond_2ff
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v6, 0x28

    if-le v0, v6, :cond_30a

    const/4 v0, 0x2

    goto/16 :goto_1fc

    :cond_30a
    const/4 v0, 0x0

    goto/16 :goto_1fc

    .line 2072
    :cond_30d
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v6, 0x12c

    if-le v0, v6, :cond_33e

    .line 2074
    :try_start_315
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ourSeekAt:J

    .line 2075
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I

    move-result v6

    sub-int/2addr v6, v1

    invoke-virtual {v0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->seekTo(I)V
    :try_end_327
    .catch Ljava/lang/Throwable; {:try_start_315 .. :try_end_327} :catch_4b2

    .line 2078
    :goto_327
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v6, "\u21e5 \u0440\u0430\u0437\u043b\u0438\u043a\u0430 %d ms \u2014 \u043c\u0443\u0437\u0438\u043a\u0430\u0442\u0430 \u0441\u043a\u0430\u0447\u0430 \u043f\u0440\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v7, v8

    invoke-static {v0, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    goto/16 :goto_231

    .line 2080
    :cond_33e
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->correcting:Z

    if-eqz v0, :cond_36c

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v6, 0x6

    if-le v0, v6, :cond_36a

    const/4 v0, 0x1

    :goto_34a
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->correcting:Z

    .line 2081
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->correcting:Z

    if-nez v0, :cond_378

    const/high16 v0, 0x3f800000    # 1.0f

    .line 2082
    :goto_352
    iget v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rateNow:F

    sub-float v6, v0, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v7, 0x3b83126f    # 0.004f

    cmpl-float v6, v6, v7

    if-lez v6, :cond_231

    .line 2083
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rateNow:F

    .line 2084
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v6, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->rate(F)V

    goto/16 :goto_231

    .line 2080
    :cond_36a
    const/4 v0, 0x0

    goto :goto_34a

    :cond_36c
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v6, 0xf

    if-le v0, v6, :cond_376

    const/4 v0, 0x1

    goto :goto_34a

    :cond_376
    const/4 v0, 0x0

    goto :goto_34a

    .line 2081
    :cond_378
    const/high16 v0, 0x3f800000    # 1.0f

    const v6, -0x42dc28f6    # -0.04f

    const v7, 0x3d23d70a    # 0.04f

    int-to-float v8, v1

    const v9, 0x451c4000    # 2500.0f

    div-float/2addr v8, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    sub-float/2addr v0, v6

    goto :goto_352

    .line 2093
    :cond_38f
    const/4 v0, -0x1

    goto/16 :goto_29a

    .line 2096
    :cond_392
    const/4 v0, 0x0

    move-object v1, v0

    goto/16 :goto_2d1

    .line 2104
    :cond_396
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 2105
    iget v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    iget v7, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    if-ne v6, v7, :cond_401

    iget v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->switchedTo:I

    if-eq v6, v5, :cond_401

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextReady(I)Z

    move-result v6

    if-eqz v6, :cond_401

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->toMs:I

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    sub-int/2addr v1, v6

    .line 2106
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rtt()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    sub-int/2addr v1, v6

    if-lt v4, v1, :cond_401

    .line 2107
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->switchedTo:I

    .line 2108
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    .line 2109
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->fromMs:I

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    invoke-virtual {p0, v1, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->expect(II)V

    .line 2110
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    .line 2111
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3d6
    :goto_3d6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_401

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2112
    iget-object v5, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v5, :cond_3d6

    iget-object v5, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_3d6

    .line 2113
    iget-object v5, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-virtual {v5, v6, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->play(Ljava/lang/String;I)V

    goto :goto_3d6

    .line 2119
    :cond_401
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_409
    :goto_409
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_449

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2120
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v1, :cond_409

    .line 2121
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 2122
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    if-eqz v1, :cond_447

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_435
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v5, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_409

    :cond_447
    const/4 v1, 0x0

    goto :goto_435

    .line 2125
    :cond_449
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    if-eqz v0, :cond_45b

    .line 2126
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_477

    .line 2127
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    const/4 v2, 0x0

    const/high16 v4, -0x80000000

    invoke-virtual {v0, v1, v2, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->frame(IZI)V

    .line 2134
    :cond_45b
    :goto_45b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->headNow()V

    .line 2135
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderClock()V

    .line 2136
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderSync()V

    .line 2137
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->renderFull()V

    .line 2138
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;

    invoke-direct {v1, p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_6

    .line 2128
    :cond_477
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    if-nez v0, :cond_487

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->aligning:Z

    if-nez v0, :cond_487

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padNs:J

    const-wide/16 v4, 0x0

    cmp-long v0, v0, v4

    if-nez v0, :cond_496

    .line 2129
    :cond_487
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->now()I

    move-result v1

    const/4 v2, 0x0

    const/high16 v4, -0x80000000

    invoke-virtual {v0, v1, v2, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->frame(IZI)V

    goto :goto_45b

    .line 2131
    :cond_496
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padSongMs()I

    move-result v4

    const/4 v5, 0x1

    if-eqz v2, :cond_4af

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardMs()I

    move-result v0

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mapDelta:I

    add-int/2addr v0, v2

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padSongMs()I

    move-result v2

    sub-int/2addr v0, v2

    :goto_4ab
    invoke-virtual {v1, v4, v5, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->frame(IZI)V

    goto :goto_45b

    :cond_4af
    const/high16 v0, -0x80000000

    goto :goto_4ab

    .line 2076
    :catch_4b2
    move-exception v0

    goto/16 :goto_327
.end method

.method ytAdd()V
    .registers 6

    .prologue
    const/4 v2, 0x0

    .line 1235
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_c

    .line 1258
    :cond_b
    :goto_b
    return-void

    .line 1238
    :cond_c
    const-string v1, ""

    .line 1240
    :try_start_e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "clipboard"

    invoke-virtual {v0, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1241
    if-eqz v0, :cond_5c

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    .line 1242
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

    .line 1243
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

    .line 1247
    :goto_48
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->idOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1248
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_61

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->hasYt(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_61

    .line 1249
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytAdded(Ljava/lang/String;)V

    goto :goto_b

    :cond_5c
    move-object v0, v2

    .line 1241
    goto :goto_20

    .line 1245
    :catch_5e
    move-exception v0

    move-object v0, v1

    goto :goto_48

    .line 1252
    :cond_61
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1253
    const-string v1, "https://youtu.be/\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1254
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1255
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

    .line 1256
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtTyped;

    invoke-direct {v4, p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtTyped;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/widget/EditText;)V

    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043a\u0430\u0437"

    const-string v3, "Cancel"

    .line 1257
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

    .line 1270
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xb

    if-eq v0, v1, :cond_1c

    .line 1271
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u0422\u043e\u0432\u0430 \u043d\u0435 \u0435 \u043b\u0438\u043d\u043a \u043a\u044a\u043c \u043a\u043b\u0438\u043f \u0432 YouTube."

    const-string v2, "That is not a YouTube clip link."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1272
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1288
    :goto_1b
    return-void

    .line 1275
    :cond_1c
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->hasYt(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_45

    .line 1276
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    aput-object p1, v1, v3

    const-string v2, ""

    aput-object v2, v1, v4

    invoke-interface {v0, v3, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1277
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->saveYt()V

    .line 1278
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Title;

    invoke-direct {v1, p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Title;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V

    const-string v2, "xems-yt-title"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1279
    invoke-virtual {v0, v4}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1280
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1282
    :cond_45
    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1283
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_60

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0xa

    if-ge v1, v2, :cond_60

    .line 1284
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1286
    :cond_60
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1287
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_1b
.end method

.method ytForget(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 1299
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_b

    .line 1310
    :cond_a
    :goto_a
    return-void

    .line 1302
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_14
    if-ltz v1, :cond_30

    .line 1303
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 1304
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1302
    :cond_2c
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_14

    .line 1307
    :cond_30
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->saveYt()V

    .line 1308
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1309
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_a
.end method

.method ytName(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v3, 0x1

    .line 1354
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

    .line 1355
    const/4 v2, 0x0

    aget-object v2, v0, v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    aget-object v2, v0, v3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_7

    .line 1356
    aget-object v0, v0, v3

    .line 1359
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
