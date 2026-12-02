.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;
.super Ljava/lang/Object;
.source "BluetensMusicTab.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeEvents;,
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
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveGo;,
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

.field grooveBeat:I

.field grooveGen:I

.field grooveOn:Z

.field groovePending:Z

.field grooveStartAt:J

.field grooveStartNs:J

.field grooveVar:I

.field final heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

.field final keepStr:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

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
    .line 1962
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

    .line 197
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    .line 124
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    .line 126
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    .line 127
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    .line 128
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    .line 129
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    .line 134
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    .line 135
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    .line 137
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    .line 138
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tries:Ljava/util/Map;

    .line 151
    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingPart:I

    .line 152
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    .line 160
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pauseStr:Ljava/util/Map;

    .line 164
    iput-boolean v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    .line 178
    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    .line 189
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->keepStr:Ljava/util/HashMap;

    .line 194
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->thumbs:Ljava/util/Map;

    .line 1952
    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seenStarts:I

    .line 1959
    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->switchedTo:I

    .line 1960
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rateNow:F

    .line 1965
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    .line 1966
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    .line 1967
    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockSeq:I

    .line 1973
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lags:Ljava/util/ArrayList;

    .line 198
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    .line 199
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    .line 200
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->prefs:Landroid/content/SharedPreferences;

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    .line 201
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "bt_speaker_ms"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerMs:I

    .line 202
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v3, "xems_bluetens_maps"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    .line 203
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    .line 204
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "music_feel"

    invoke-interface {v0, v1, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    .line 205
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    .line 206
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

    :goto_db
    if-ge v0, v3, :cond_fb

    aget-object v4, v1, v0

    .line 207
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_f8

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    const/16 v6, 0xa

    if-ge v5, v6, :cond_f8

    .line 208
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 206
    :cond_f8
    add-int/lit8 v0, v0, 0x1

    goto :goto_db

    .line 211
    :cond_fb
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

    :goto_10d
    if-ge v1, v4, :cond_13a

    aget-object v0, v3, v1

    .line 212
    const-string v5, "\t"

    invoke-virtual {v0, v5, v9}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 213
    aget-object v5, v0, v2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0xb

    if-ne v5, v6, :cond_133

    .line 214
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    new-array v6, v9, [Ljava/lang/String;

    aget-object v7, v0, v2

    aput-object v7, v6, v2

    array-length v7, v0

    if-le v7, v8, :cond_137

    aget-object v0, v0, v8

    :goto_12e
    aput-object v0, v6, v8

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 211
    :cond_133
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_10d

    .line 214
    :cond_137
    const-string v0, ""

    goto :goto_12e

    .line 217
    :cond_13a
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
    .line 1800
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1801
    const/4 v1, 0x0

    .line 1803
    const/4 v0, 0x0

    move v5, v0

    :goto_8
    :try_start_8
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_88

    if-nez v1, :cond_88

    .line 1804
    invoke-interface {p2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    .line 1805
    invoke-virtual {v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v3

    .line 1806
    const/4 v2, 0x0

    move v4, v2

    :goto_1e
    if-ge v4, v3, :cond_eb

    .line 1807
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    const/16 v2, 0x258

    if-lt v0, v2, :cond_2e

    .line 1808
    const/4 v0, 0x1

    .line 1803
    :goto_29
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    move v1, v0

    goto :goto_8

    .line 1811
    :cond_2e
    const v0, 0x1d4c0

    add-int/2addr v0, v4

    add-int/lit16 v2, v3, -0x7530

    if-lt v0, v2, :cond_71

    move v2, v3

    .line 1812
    :goto_37
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_77

    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;

    const/16 v8, 0xbb8

    const/4 v9, 0x0

    const/16 v10, 0x4e20

    invoke-direct {v0, v8, v9, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;-><init>(III)V

    .line 1814
    :goto_47
    new-instance v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    invoke-direct {v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;-><init>()V

    .line 1815
    iput v5, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    .line 1816
    iput v4, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->fromMs:I

    .line 1817
    iput v2, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->toMs:I

    .line 1818
    invoke-static {v7, v4, v2, p3, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->part(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;IIILcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v0

    iput-object v0, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    .line 1819
    iget-object v0, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->text:Ljava/lang/String;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ascii(Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->bytes:[B

    .line 1820
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->file(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    .line 1821
    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v4, v2

    .line 1823
    goto :goto_1e

    .line 1811
    :cond_71
    const v0, 0x1d4c0

    add-int/2addr v0, v4

    move v2, v0

    goto :goto_37

    .line 1813
    :cond_77
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;

    const/4 v8, 0x0

    const/16 v9, 0x12c

    const/16 v10, 0x4e20

    invoke-direct {v0, v8, v9, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;-><init>(III)V
    :try_end_81
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_81} :catch_82

    goto :goto_47

    .line 1825
    :catch_82
    move-exception v0

    .line 1826
    const-string v2, "BluetensMusic.build"

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1828
    :cond_88
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_8c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1830
    :try_start_98
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    invoke-static {v2, p3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->of(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;

    move-result-object v5

    .line 1831
    if-eqz v5, :cond_d3

    .line 1832
    const/16 v2, 0x8

    new-array v7, v2, [[B

    .line 1833
    const/4 v2, 0x0

    move v3, v2

    :goto_a6
    const/4 v2, 0x2

    if-ge v3, v2, :cond_c5

    .line 1834
    const/4 v2, 0x0

    :goto_aa
    const/4 v8, 0x4

    if-ge v2, v8, :cond_c1

    .line 1835
    mul-int/lit8 v8, v3, 0x4

    add-int/2addr v8, v2

    invoke-virtual {v5, v3, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->lok(II)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    move-result-object v9

    invoke-virtual {v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->build()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ascii(Ljava/lang/String;)[B

    move-result-object v9

    aput-object v9, v7, v8

    .line 1834
    add-int/lit8 v2, v2, 0x1

    goto :goto_aa

    .line 1833
    :cond_c1
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_a6

    .line 1838
    :cond_c5
    iput-object v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->gBytes:[[B

    .line 1839
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v2

    invoke-virtual {v5, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->view(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v2

    iput-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->gView:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    .line 1841
    :cond_d3
    iput-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->groove:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;
    :try_end_d5
    .catch Ljava/lang/Throwable; {:try_start_98 .. :try_end_d5} :catch_d6

    goto :goto_8c

    .line 1842
    :catch_d6
    move-exception v2

    .line 1843
    const/4 v3, 0x0

    iput-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->groove:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;

    .line 1844
    const-string v0, "BluetensGroove"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8c

    .line 1847
    :cond_e0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;

    invoke-direct {v2, p0, p1, v6, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILjava/util/List;Z)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1848
    return-void

    :cond_eb
    move v0, v1

    goto/16 :goto_29
.end method

.method static file(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 229
    rem-int/lit8 v0, p0, 0x2

    if-nez v0, :cond_7

    const-string v0, "XSA"

    :goto_6
    return-object v0

    :cond_7
    const-string v0, "XSB"

    goto :goto_6
.end method

.method static g(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;
    .registers 2

    .prologue
    .line 2529
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->groove:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;

    return-object v0
.end method

.method static gFile(III)Ljava/lang/String;
    .registers 4

    .prologue
    .line 274
    rem-int/lit8 v0, p0, 0x2

    invoke-static {v0, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->file(III)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static hasVideo(Landroid/content/Context;Landroid/net/Uri;)Z
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 1731
    new-instance v2, Landroid/media/MediaExtractor;

    invoke-direct {v2}, Landroid/media/MediaExtractor;-><init>()V

    .line 1733
    const/4 v1, 0x0

    :try_start_7
    invoke-virtual {v2, p0, p1, v1}, Landroid/media/MediaExtractor;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V

    move v1, v0

    .line 1734
    :goto_b
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v3

    if-ge v1, v3, :cond_2d

    .line 1735
    invoke-virtual {v2, v1}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v3

    const-string v4, "mime"

    invoke-virtual {v3, v4}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1736
    if-eqz v3, :cond_2a

    const-string v4, "video/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_22} :catch_31
    .catchall {:try_start_7 .. :try_end_22} :catchall_36

    move-result v3

    if-eqz v3, :cond_2a

    .line 1737
    const/4 v0, 0x1

    .line 1742
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    .line 1744
    :goto_29
    return v0

    .line 1734
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 1742
    :cond_2d
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    goto :goto_29

    .line 1740
    :catch_31
    move-exception v1

    .line 1742
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    goto :goto_29

    :catchall_36
    move-exception v0

    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    .line 1743
    throw v0
.end method

.method static loadThumb(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Landroid/widget/ImageView;)V
    .registers 10

    .prologue
    .line 968
    const/4 v1, 0x0

    .line 969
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

    .line 971
    :try_start_21
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_85

    .line 972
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

    .line 973
    const/16 v3, 0x1770

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 974
    const/16 v3, 0x1770

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 975
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 976
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 977
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 978
    const/16 v4, 0x2000

    new-array v4, v4, [B

    .line 980
    :goto_67
    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_7f

    .line 981
    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_71
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_71} :catch_72

    goto :goto_67

    .line 987
    :catch_72
    move-exception v0

    move-object v0, v1

    .line 989
    :goto_74
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;

    invoke-direct {v2, p0, p1, p2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 990
    return-void

    .line 983
    :cond_7f
    :try_start_7f
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 984
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 986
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
    .line 1586
    const/4 v0, 0x0

    .line 1588
    :try_start_1
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    invoke-static {v1, p2}, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine;->buildEnvelope(Landroid/content/Context;Landroid/net/Uri;)Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_6} :catch_12

    move-result-object v0

    .line 1592
    :goto_7
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileRead;

    invoke-direct {v2, p0, p1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileRead;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1593
    return-void

    .line 1589
    :catch_12
    move-exception v1

    .line 1590
    const-string v2, "BluetensMusic.readFile"

    invoke-static {v2, v1}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_7
.end method

.method static render(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;II)V
    .registers 13

    .prologue
    .line 2681
    const/4 v0, 0x0

    .line 2683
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

    .line 2688
    :goto_1f
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Rendered;

    invoke-direct {v2, p0, p1, p3, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Rendered;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II[B)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2689
    return-void

    .line 2685
    :catch_2a
    move-exception v1

    .line 2686
    const-string v2, "BluetensMusic.resync"

    invoke-static {v2, v1}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1f
.end method

.method static title(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 1382
    const-string v1, ""

    .line 1384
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

    .line 1385
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 1386
    const/16 v2, 0x1770

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1387
    const/16 v2, 0x1770

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1388
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 1389
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1390
    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 1392
    :goto_37
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_4f

    .line 1393
    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_41} :catch_42

    goto :goto_37

    .line 1397
    :catch_42
    move-exception v0

    move-object v0, v1

    .line 1399
    :goto_44
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Titled;

    invoke-direct {v2, p0, p1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Titled;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1400
    return-void

    .line 1395
    :cond_4f
    :try_start_4f
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 1396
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
    .line 220
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static work(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;Ljava/lang/String;)V
    .registers 19

    .prologue
    .line 1683
    new-instance v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    invoke-direct {v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;-><init>()V

    .line 1684
    move-object/from16 v0, p1

    iput-object v0, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    .line 1685
    move-object/from16 v0, p2

    iput-object v0, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 1686
    const-string v2, "yt"

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    .line 1687
    if-eqz v10, :cond_1f

    .line 1688
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    .line 1691
    :cond_1f
    :try_start_1f
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1692
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->load(Ljava/io/File;Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;

    move-result-object v2

    .line 1693
    if-nez v2, :cond_4a

    if-eqz v10, :cond_4a

    iget-object v4, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    invoke-static {v4, v5, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMapShare;->fetch(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4a

    .line 1694
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->load(Ljava/io/File;Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;

    move-result-object v2

    .line 1695
    const/4 v4, 0x1

    iput-boolean v4, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->fromLibrary:Z

    .line 1697
    :cond_4a
    if-nez v10, :cond_58

    .line 1698
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    move-object/from16 v0, p1

    invoke-static {v4, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->hasVideo(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v4

    iput-boolean v4, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    .line 1700
    :cond_58
    if-eqz v2, :cond_77

    .line 1701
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

    .line 1727
    :cond_68
    :goto_68
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;

    move-object/from16 v0, p0

    invoke-direct {v3, v0, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1728
    return-void

    .line 1702
    :cond_77
    if-nez v10, :cond_68

    .line 1703
    :try_start_79
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    move-object/from16 v0, p1

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine;->buildEnvelope(Landroid/content/Context;Landroid/net/Uri;)Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;

    move-result-object v11

    .line 1704
    if-eqz v11, :cond_dc

    iget v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    const/4 v4, 0x1

    if-le v2, v4, :cond_dc

    .line 1705
    iget v8, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    .line 1706
    new-array v5, v8, [F

    .line 1707
    new-array v6, v8, [F

    .line 1708
    new-array v7, v8, [F

    .line 1709
    const/4 v2, 0x0

    move v4, v2

    :goto_94
    if-ge v4, v8, :cond_c5

    .line 1710
    iget-object v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->loudRms:[F

    aget v2, v2, v4

    float-to-double v12, v2

    .line 1711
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

    .line 1712
    iget-object v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->rhythm:[F

    aget v2, v2, v4

    aput v2, v6, v4

    .line 1713
    iget-object v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    if-eqz v2, :cond_c2

    iget-object v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    aget v2, v2, v4

    :goto_b9
    aput v2, v7, v4

    .line 1709
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_94

    .line 1711
    :cond_bf
    const/high16 v2, -0x3d380000    # -100.0f

    goto :goto_a9

    .line 1713
    :cond_c2
    const/high16 v2, 0x3f000000    # 0.5f

    goto :goto_b9

    .line 1715
    :cond_c5
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    move-object/from16 v4, p2

    invoke-static/range {v2 .. v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->save(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;[F[F[FI)V

    .line 1716
    invoke-static {v5, v6, v7, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->analyse([F[F[FI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    move-result-object v2

    iput-object v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;
    :try_end_d4
    .catch Ljava/io/IOException; {:try_start_79 .. :try_end_d4} :catch_d5
    .catch Ljava/lang/Throwable; {:try_start_79 .. :try_end_d4} :catch_e0

    goto :goto_68

    .line 1721
    :catch_d5
    move-exception v2

    .line 1722
    if-nez v10, :cond_ed

    const/4 v2, 0x1

    :goto_d9
    iput-boolean v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    goto :goto_68

    .line 1718
    :cond_dc
    const/4 v2, 0x1

    :try_start_dd
    iput-boolean v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z
    :try_end_df
    .catch Ljava/io/IOException; {:try_start_dd .. :try_end_df} :catch_d5
    .catch Ljava/lang/Throwable; {:try_start_dd .. :try_end_df} :catch_e0

    goto :goto_68

    .line 1723
    :catch_e0
    move-exception v2

    .line 1724
    const-string v3, "BluetensMusic.analyse"

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1725
    if-nez v10, :cond_ef

    const/4 v2, 0x1

    :goto_e9
    iput-boolean v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    goto/16 :goto_68

    .line 1722
    :cond_ed
    const/4 v2, 0x0

    goto :goto_d9

    .line 1725
    :cond_ef
    const/4 v2, 0x0

    goto :goto_e9
.end method

.method static ytUri(Ljava/lang/String;)Landroid/net/Uri;
    .registers 3

    .prologue
    .line 306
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
    .line 1911
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_7

    .line 1915
    :goto_6
    return-void

    .line 1914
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
    .line 1918
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_7

    .line 1929
    :goto_6
    return-void

    .line 1921
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/dialog/MusicPlaylistStorage;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    .line 1922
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

    .line 1923
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1924
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_6

    .line 1927
    :cond_2e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1928
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_6
.end method

.method analysed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V
    .registers 4

    .prologue
    .line 1748
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_7

    .line 1765
    :goto_6
    return-void

    .line 1751
    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 1752
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_22

    .line 1753
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4b

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_20
    iput-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 1755
    :cond_22
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1756
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 1757
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 1758
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-nez v0, :cond_3a

    .line 1759
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->autoLearn()V

    .line 1761
    :cond_3a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_45

    .line 1762
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1764
    :cond_45
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_6

    .line 1753
    :cond_4b
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nameOf(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    goto :goto_20
.end method

.method audioLatency()I
    .registers 3

    .prologue
    .line 2784
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->measuredLatency()I

    move-result v0

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerMs:I

    add-int/2addr v0, v1

    return v0
.end method

.method autoLearn()V
    .registers 4

    .prologue
    .line 1200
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

    .line 1210
    :cond_1a
    :goto_1a
    return-void

    .line 1203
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

    .line 1204
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1205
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

    .line 1206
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
    .line 1851
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    if-ne p1, v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_b

    .line 1871
    :cond_a
    :goto_a
    return-void

    .line 1854
    :cond_b
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    .line 1855
    iput-boolean p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->cut:Z

    .line 1856
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    .line 1859
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1860
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 1861
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v3, 0x2c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1f

    .line 1863
    :cond_3d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1864
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1865
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    .line 1866
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    .line 1867
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_5a

    .line 1868
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1870
    :cond_5a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_a
.end method

.method canPause()Z
    .registers 2

    .prologue
    .line 2854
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
    .line 569
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x43380000    # 184.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 570
    if-lez p1, :cond_16

    .line 571
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 573
    :cond_16
    return-object v0
.end method

.method changed()V
    .registers 5

    .prologue
    .line 1639
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1640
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

    .line 1641
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_b

    .line 1643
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

    .line 1644
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 1645
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 1646
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->finished:Z

    .line 1647
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1648
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1649
    return-void
.end method

.method checkClock(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V
    .registers 15

    .prologue
    const-wide/32 v10, 0xf4240

    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 2265
    if-nez p1, :cond_8

    .line 2298
    :cond_7
    :goto_7
    return-void

    .line 2268
    :cond_8
    iget v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSeq:I

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockSeq:I

    if-eq v0, v1, :cond_2d

    .line 2269
    iget v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSeq:I

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockSeq:I

    .line 2270
    iget-wide v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSentNs:J

    iget-wide v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->startedNs:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_2d

    iget-wide v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statGotNs:J

    iget-wide v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSentNs:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_2d

    .line 2271
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    iget-wide v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSentNs:J

    iget-wide v4, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statGotNs:J

    iget v6, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->tickS:I

    invoke-virtual/range {v1 .. v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->sample(JJI)V

    .line 2274
    :cond_2d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 2275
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

    .line 2276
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

    .line 2277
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

    .line 2278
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

    .line 2279
    iput-boolean v7, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->quietStat:Z

    .line 2280
    invoke-virtual {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statQuery()V

    .line 2281
    const-wide/16 v0, 0xe6

    add-long/2addr v0, v2

    const-wide/16 v4, 0x29

    rem-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextStatAt:J

    .line 2283
    :cond_95
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->widthMs()I

    move-result v0

    .line 2284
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

    .line 2285
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->centreNs()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padNs:J

    sub-long/2addr v2, v4

    div-long/2addr v2, v10

    long-to-int v1, v2

    .line 2286
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/16 v3, 0x190

    if-le v2, v3, :cond_e3

    .line 2287
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockWarned:Z

    if-nez v0, :cond_7

    .line 2288
    iput-boolean v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockWarned:Z

    .line 2289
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

    .line 2275
    :cond_de
    const/4 v0, 0x0

    goto/16 :goto_45

    :cond_e1
    move v0, v8

    .line 2277
    goto :goto_73

    .line 2291
    :cond_e3
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/16 v3, 0xf

    if-le v2, v3, :cond_7

    .line 2292
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padNs:J

    int-to-long v4, v1

    mul-long/2addr v4, v10

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padNs:J

    .line 2293
    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockFixMs:I

    .line 2294
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v3, "\u23f1 \u0447\u0430\u0441\u043e\u0432\u043d\u0438\u043a\u044a\u0442 \u043d\u0430 \u043f\u0430\u0434\u0430: \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430 \u0435 \u0442\u0440\u044a\u0433\u043d\u0430\u043b\u0430 \u0441 %+d ms \u0441\u043f\u0440\u044f\u043c\u043e \u201eok\u201c \u2192 \u043f\u043e\u043f\u0440\u0430\u0432\u0435\u043d\u043e (\u043f\u0440\u043e\u0437\u043e\u0440\u0435\u0446 %d ms, %d \u043e\u0442\u0433\u043e\u0432\u043e\u0440\u0430)"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    .line 2295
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

    .line 2294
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

    .line 2305
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v0

    .line 2306
    if-eqz v0, :cond_1c

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-eqz v1, :cond_1c

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1c

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-nez v1, :cond_1d

    .line 2344
    :cond_1c
    :goto_1c
    return-void

    .line 2309
    :cond_1d
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->hear:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    if-eq v1, v2, :cond_3e

    .line 2310
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->clear()V

    .line 2311
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lags:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 2312
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->listen(Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;)V

    .line 2313
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    add-long/2addr v0, v10

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextHearAt:J

    goto :goto_1c

    .line 2316
    :cond_3e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 2317
    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextHearAt:J

    cmp-long v1, v2, v4

    if-ltz v1, :cond_1c

    .line 2320
    add-long/2addr v2, v10

    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextHearAt:J

    .line 2321
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->felt:[F

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->rhythm:[F

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->n:I

    invoke-virtual {v1, v2, v3, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->offset([F[FI)F

    move-result v1

    .line 2322
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_85

    .line 2323
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "\ud83d\udc42 \u0437\u0432\u0443\u043a\u044a\u0442 \u0441\u0440\u0435\u0449\u0443 \u043a\u0430\u0440\u0442\u0430\u0442\u0430: \u043e\u0449\u0435 \u043d\u044f\u043c\u0430 \u044f\u0441\u0435\u043d \u043e\u0442\u0433\u043e\u0432\u043e\u0440 (\u0441\u044a\u0432\u043f\u0430\u0434\u0435\u043d\u0438\u0435 %.2f, %d \u043e\u0442\u0447\u0435\u0442\u0430)"

    new-array v2, v8, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->quality:F

    .line 2324
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v2, v6

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->count:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    .line 2323
    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    goto :goto_1c

    .line 2327
    :cond_85
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lags:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2328
    :goto_8e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lags:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x5

    if-le v0, v2, :cond_9d

    .line 2329
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lags:Ljava/util/ArrayList;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_8e

    .line 2331
    :cond_9d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lags:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v0, v9, :cond_106

    .line 2332
    new-instance v2, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lags:Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2333
    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 2334
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v3

    .line 2335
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

    .line 2336
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 2337
    const/high16 v3, 0x42700000    # 60.0f

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_106

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mapDelta:I

    sub-int v0, v2, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v3, 0xf

    if-le v0, v3, :cond_106

    .line 2338
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v3, "\ud83d\udc42 \u0437\u0432\u0443\u043a\u044a\u0442 \u0441\u0440\u0435\u0449\u0443 \u043a\u0430\u0440\u0442\u0430\u0442\u0430: \u043a\u0430\u0440\u0442\u0430\u0442\u0430 \u0435 \u0441 %+d ms \u2192 \u043f\u043e\u043f\u0440\u0430\u0432\u0435\u043d\u043e"

    new-array v4, v7, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-static {v0, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2339
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mapDelta:I

    .line 2342
    :cond_106
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "\ud83d\udc42 \u0437\u0432\u0443\u043a\u044a\u0442 \u0441\u0440\u0435\u0449\u0443 \u043a\u0430\u0440\u0442\u0430\u0442\u0430: %+.0f ms (\u0441\u044a\u0432\u043f\u0430\u0434\u0435\u043d\u0438\u0435 %.2f) \u00b7 \u0432 \u0441\u0438\u043b\u0430 %+d ms"

    new-array v3, v9, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, v3, v6

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardCheck:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;->quality:F

    .line 2343
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, v3, v7

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mapDelta:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v8

    .line 2342
    invoke-static {v0, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    goto/16 :goto_1c
.end method

.method clear()V
    .registers 2

    .prologue
    .line 1631
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_7

    .line 1636
    :goto_6
    return-void

    .line 1634
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1635
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_6
.end method

.method close()V
    .registers 2

    .prologue
    .line 3038
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stopped()V

    .line 3039
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_f

    .line 3040
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->destroy()V

    .line 3041
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    .line 3043
    :cond_f
    return-void
.end method

.method completed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;)V
    .registers 8

    .prologue
    .line 2722
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eq p1, v0, :cond_5

    .line 2765
    :cond_4
    :goto_4
    return-void

    .line 2725
    :cond_5
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveMode()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 2726
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveNext(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;)V

    goto :goto_4

    .line 2729
    :cond_f
    instance-of v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-nez v0, :cond_16

    .line 2730
    invoke-virtual {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->release()V

    .line 2732
    :cond_16
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    .line 2733
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 2734
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_50

    .line 2735
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 2736
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_34
    :goto_34
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2737
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v2, :cond_34

    .line 2738
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->stop()V

    goto :goto_34

    .line 2743
    :cond_50
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->open(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 2744
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->surfaceChanged()V

    .line 2745
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->firstPart(I)I

    move-result v2

    .line 2746
    if-ltz v2, :cond_4

    .line 2749
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    .line 2750
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->switchedTo:I

    .line 2751
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 2752
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->fromMs:I

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    invoke-virtual {p0, v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->expect(II)V

    .line 2753
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_88
    :goto_88
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2754
    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v4, :cond_88

    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_88

    .line 2755
    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {p0, v4, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->onPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)Z

    move-result v4

    if-eqz v4, :cond_bd

    .line 2756
    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-virtual {v4, v5, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->play(Ljava/lang/String;I)V

    goto :goto_88

    .line 2758
    :cond_bd
    invoke-virtual {p0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sendPart(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    .line 2759
    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-virtual {v4, v5, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->play(Ljava/lang/String;I)V

    goto :goto_88

    .line 2763
    :cond_d0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 2764
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto/16 :goto_4
.end method

.method copyLog(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 1074
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1075
    const-string v1, "XEMS Bluetens"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1076
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u2713 \u041a\u043e\u043f\u0438\u0440\u0430\u043d\u043e \u2014 \u0438\u0437\u043f\u0440\u0430\u0442\u0438 \u0433\u043e."

    const-string v2, "\u2713 Copied \u2014 send it."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1077
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_26} :catch_27

    .line 1080
    :goto_26
    return-void

    .line 1078
    :catch_27
    move-exception v0

    goto :goto_26
.end method

.method current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 346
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
    .line 224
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

    .line 2032
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->alignFrom:I

    .line 2033
    iput p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->alignSongStart:I

    .line 2034
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->aligning:Z

    .line 2035
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    .line 2036
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->primary()Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    move-result-object v0

    .line 2037
    if-eqz v0, :cond_14

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->starts:I

    :goto_11
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seenStarts:I

    .line 2038
    return-void

    .line 2037
    :cond_14
    const/4 v0, -0x1

    goto :goto_11
.end method

.method feel(I)V
    .registers 4

    .prologue
    .line 1900
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    if-ne p1, v0, :cond_b

    .line 1908
    :cond_a
    :goto_a
    return-void

    .line 1903
    :cond_b
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    .line 1904
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "music_feel"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1905
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 1906
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1907
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_a
.end method

.method fileFor(Ljava/lang/String;Landroid/net/Uri;)V
    .registers 7

    .prologue
    .line 1570
    if-eqz p2, :cond_8

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_9

    .line 1583
    :cond_8
    :goto_8
    return-void

    .line 1573
    :cond_9
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1574
    if-eqz v0, :cond_8

    .line 1577
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 1578
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v2, "\u0427\u0435\u0442\u0430 \u0444\u0430\u0439\u043b\u0430 \u043d\u0430 \u043a\u043b\u0438\u043f\u0430\u2026"

    const-string v3, "Reading the clip\'s file\u2026"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1579
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1580
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ReadFile;

    invoke-direct {v2, p0, v0, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ReadFile;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Landroid/net/Uri;)V

    const-string v0, "xems-bluetens-file"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1581
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1582
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_8
.end method

.method fileRead(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;)V
    .registers 6

    .prologue
    .line 1596
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 1597
    if-eqz p2, :cond_b

    iget v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    const/16 v1, 0x32

    if-ge v0, v1, :cond_25

    .line 1598
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u0424\u0430\u0439\u043b\u044a\u0442 \u043d\u0435 \u0441\u0435 \u0447\u0435\u0442\u0435 \u2014 \u0438\u0437\u0431\u0435\u0440\u0438 \u0434\u0440\u0443\u0433."

    const-string v2, "That file cannot be read."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1604
    :goto_17
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 1605
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1606
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1607
    return-void

    .line 1600
    :cond_25
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->store(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V

    .line 1601
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u2713 \u041a\u0430\u0440\u0442\u0430\u0442\u0430 \u0435 \u0433\u043e\u0442\u043e\u0432\u0430 \u2014 \u043a\u043b\u0438\u043f\u044a\u0442 \u0449\u0435 \u0432\u044a\u0440\u0432\u0438 \u043e\u0442 YouTube."

    const-string v2, "\u2713 The map is ready \u2014 the clip plays from YouTube."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1602
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    goto :goto_17
.end method

.method fillPage(Landroid/widget/LinearLayout;)V
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 439
    if-nez p1, :cond_4

    .line 461
    :goto_3
    return-void

    .line 442
    :cond_4
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 443
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    .line 444
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prep:Landroid/widget/TextView;

    .line 445
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    .line 446
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    .line 447
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    .line 448
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    .line 449
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 450
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 451
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    .line 452
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerText:Landroid/widget/TextView;

    .line 453
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/dialog/MusicPlaylistStorage;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    .line 454
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_35

    .line 455
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->runLayout(Landroid/widget/LinearLayout;)V

    .line 459
    :goto_2e
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderInfo()V

    .line 460
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->headNow()V

    goto :goto_3

    .line 457
    :cond_35
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prepLayout(Landroid/widget/LinearLayout;)V

    goto :goto_2e
.end method

.method finishPaused()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 2977
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 2978
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    .line 2979
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->finished:Z

    .line 2980
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stopped()V

    .line 2981
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 2982
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillMinutes()V

    .line 2983
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 2984
    return-void
.end method

.method firstPart(I)I
    .registers 4

    .prologue
    .line 2768
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_1f

    .line 2769
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    if-ne v0, p1, :cond_1b

    .line 2773
    :goto_1a
    return v1

    .line 2768
    :cond_1b
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    .line 2773
    :cond_1f
    const/4 v1, -0x1

    goto :goto_1a
.end method

.method fromFile(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1563
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_b

    .line 1567
    :cond_a
    :goto_a
    return-void

    .line 1566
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

    .line 2009
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ready()Z

    move-result v0

    if-nez v0, :cond_8

    .line 2028
    :goto_7
    return-void

    .line 2012
    :cond_8
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 2013
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->totalMs()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->lengthMs:J

    .line 2014
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->finished:Z

    .line 2015
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveMode()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 2016
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->beginMusic()V

    goto :goto_7

    .line 2019
    :cond_25
    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    .line 2020
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    invoke-virtual {p0, v4, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->expect(II)V

    .line 2021
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3e
    :goto_3e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_73

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2022
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3e

    .line 2023
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iput-boolean v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->quietStr:Z

    .line 2024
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

    goto :goto_3e

    .line 2027
    :cond_73
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_7
.end method

.method grooveClock(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;)V
    .registers 12

    .prologue
    const-wide/32 v8, 0xf4240

    const/4 v7, 0x1

    .line 2534
    if-nez p1, :cond_7

    .line 2557
    :cond_6
    :goto_6
    return-void

    .line 2537
    :cond_7
    iget v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSeq:I

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockSeq:I

    if-eq v0, v1, :cond_2c

    .line 2538
    iget v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSeq:I

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockSeq:I

    .line 2539
    iget-wide v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSentNs:J

    iget-wide v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->startedNs:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_2c

    iget-wide v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statGotNs:J

    iget-wide v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSentNs:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_2c

    .line 2540
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    iget-wide v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSentNs:J

    iget-wide v4, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statGotNs:J

    iget v6, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->tickS:I

    invoke-virtual/range {v1 .. v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->sample(JJI)V

    .line 2543
    :cond_2c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 2544
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextStatAt:J

    cmp-long v2, v0, v2

    if-ltz v2, :cond_54

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->groovePending:Z

    if-nez v2, :cond_54

    iget-boolean v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->uploading:Z

    if-nez v2, :cond_54

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_54

    .line 2545
    iput-boolean v7, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->quietStat:Z

    .line 2546
    invoke-virtual {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statQuery()V

    .line 2547
    const-wide/16 v2, 0xe6

    add-long/2addr v2, v0

    const-wide/16 v4, 0x29

    rem-long/2addr v0, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextStatAt:J

    .line 2549
    :cond_54
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->widthMs()I

    move-result v0

    .line 2550
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->samples:I

    const/4 v2, 0x6

    if-lt v1, v2, :cond_6

    const/16 v1, 0x46

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rtt()I

    move-result v2

    add-int/lit8 v2, v2, 0x1e

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-gt v0, v1, :cond_6

    .line 2551
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->centreNs()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveStartNs:J

    sub-long/2addr v2, v4

    div-long/2addr v2, v8

    long-to-int v1, v2

    .line 2552
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/16 v3, 0xf

    if-le v2, v3, :cond_6

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/16 v3, 0x190

    if-gt v2, v3, :cond_6

    .line 2553
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveStartNs:J

    int-to-long v4, v1

    mul-long/2addr v4, v8

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveStartNs:J

    .line 2554
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v3, "\u23f1 \u0447\u0430\u0441\u043e\u0432\u043d\u0438\u043a\u044a\u0442 \u043d\u0430 \u043f\u0430\u0434\u0430: \u0442\u0440\u044a\u0433\u043d\u0430\u043b \u0441 %+d ms \u2192 \u043f\u043e\u043f\u0440\u0430\u0432\u0435\u043d\u043e (\u043f\u0440\u043e\u0437\u043e\u0440\u0435\u0446 %d ms)"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v7

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    goto/16 :goto_6
.end method

.method grooveGo(IIIF)V
    .registers 16

    .prologue
    const/4 v10, 0x2

    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 2481
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveGen:I

    if-ne p1, v0, :cond_1d

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_1d

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->playing()Z

    move-result v0

    if-nez v0, :cond_24

    .line 2482
    :cond_1d
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveGen:I

    if-ne p1, v0, :cond_23

    .line 2483
    iput-boolean v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->groovePending:Z

    .line 2526
    :cond_23
    :goto_23
    return-void

    .line 2487
    :cond_24
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardMs()I

    move-result v0

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mapDelta:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    .line 2488
    sub-float v6, p4, v0

    .line 2489
    const/high16 v0, 0x40c00000    # 6.0f

    cmpl-float v0, v6, v0

    if-lez v0, :cond_45

    .line 2490
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveGo;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveGo;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;IIIF)V

    float-to-long v2, v6

    invoke-virtual {v7, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_23

    .line 2493
    :cond_45
    const/high16 v0, -0x3de00000    # -40.0f

    cmpg-float v0, v6, v0

    if-gez v0, :cond_4e

    .line 2494
    iput-boolean v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->groovePending:Z

    goto :goto_23

    .line 2497
    :cond_4e
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v2

    .line 2498
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 2499
    rem-int/lit8 v1, p2, 0x4

    invoke-static {v0, p3, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->gFile(III)Ljava/lang/String;

    move-result-object v3

    .line 2500
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_72
    :goto_72
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2501
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v5, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 2502
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    if-ne v1, v10, :cond_72

    if-eqz v2, :cond_72

    iget-object v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->gBytes:[[B

    mul-int/lit8 v6, p3, 0x4

    rem-int/lit8 v7, p2, 0x4

    add-int/2addr v6, v7

    aget-object v1, v1, v6

    invoke-virtual {v5, v3, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->has(Ljava/lang/String;[B)Z

    move-result v1

    if-eqz v1, :cond_72

    .line 2505
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->keepStr:Ljava/util/HashMap;

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 2506
    if-eqz v1, :cond_bb

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 2507
    :goto_ab
    iget v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    if-lez v6, :cond_b5

    .line 2508
    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 2510
    :cond_b5
    iput-boolean v9, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->quietStr:Z

    .line 2511
    invoke-virtual {v5, v3, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->play(Ljava/lang/String;I)V

    goto :goto_72

    .line 2506
    :cond_bb
    iget v1, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-static {v9, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_ab

    .line 2513
    :cond_c2
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->keepStr:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 2514
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rtt()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    int-to-long v4, v4

    const-wide/32 v6, 0xf4240

    mul-long/2addr v4, v6

    add-long/2addr v0, v4

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveStartNs:J

    .line 2515
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveStartAt:J

    .line 2516
    iput p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveBeat:I

    .line 2517
    iput p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveVar:I

    .line 2518
    iput-boolean v9, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveOn:Z

    .line 2519
    iput-boolean v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->groovePending:Z

    .line 2520
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->reset()V

    .line 2521
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->primary()Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    move-result-object v0

    .line 2522
    if-eqz v0, :cond_13c

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSeq:I

    :goto_f4
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockSeq:I

    .line 2523
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveStartAt:J

    const-wide/16 v4, 0x4b0

    add-long/2addr v0, v4

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextStatAt:J

    .line 2524
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v4, "\u25b6 %s \u043e\u0442 \u0443\u0434\u0430\u0440 %d (%.2f s) \u00b7 %s \u00b7 rtt %d"

    const/4 v0, 0x5

    new-array v5, v0, [Ljava/lang/Object;

    aput-object v3, v5, v8

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v5, v9

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->g(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;

    move-result-object v0

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beats:[F

    aget v0, v0, p2

    float-to-double v2, v0

    const-wide v6, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v6

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    aput-object v0, v5, v10

    const/4 v2, 0x3

    .line 2525
    if-nez p3, :cond_13e

    const-string v0, "\u0446\u044f\u043b \u0442\u0430\u043a\u0442"

    :goto_126
    aput-object v0, v5, v2

    const/4 v0, 0x4

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rtt()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v5, v0

    .line 2524
    invoke-static {v1, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    goto/16 :goto_23

    .line 2522
    :cond_13c
    const/4 v0, -0x1

    goto :goto_f4

    .line 2525
    :cond_13e
    const-string v0, "\u0442\u0438\u0445 \u0442\u0430\u043a\u0442"

    goto :goto_126
.end method

.method grooveMode()Z
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 262
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-nez v0, :cond_13

    :cond_11
    move v0, v1

    .line 270
    :goto_12
    return v0

    .line 265
    :cond_13
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_19
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 266
    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->groove:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;

    if-eqz v3, :cond_2d

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->gBytes:[[B

    if-nez v0, :cond_19

    :cond_2d
    move v0, v1

    .line 267
    goto :goto_12

    .line 270
    :cond_2f
    const/4 v0, 0x1

    goto :goto_12
.end method

.method grooveNext(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;)V
    .registers 6

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 2575
    instance-of v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-nez v0, :cond_9

    .line 2576
    invoke-virtual {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->release()V

    .line 2578
    :cond_9
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padsOff()V

    .line 2579
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    .line 2580
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 2581
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_3c

    .line 2582
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 2583
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    .line 2584
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->finished:Z

    .line 2585
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stopped()V

    .line 2586
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 2587
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillMinutes()V

    .line 2588
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 2609
    :goto_3b
    return-void

    .line 2591
    :cond_3c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->open(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 2592
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->surfaceChanged()V

    .line 2593
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    .line 2594
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_59
    :goto_59
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2595
    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sendGroove(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    .line 2596
    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v2, v2, 0x1

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_59

    .line 2597
    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sendGroove(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    goto :goto_59

    .line 2600
    :cond_7e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    if-eqz v0, :cond_8f

    .line 2601
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 2603
    :cond_8f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    if-eqz v0, :cond_a0

    .line 2604
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 2606
    :cond_a0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\ud83e\udd41 \u0442\u0430\u043a\u0442: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->groove:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->describe()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2607
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 2608
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto/16 :goto_3b
.end method

.method grooveOnPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)Z
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 278
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_1a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-object v2, v0

    .line 279
    :goto_12
    if-eqz v2, :cond_18

    iget-object v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->gBytes:[[B

    if-nez v0, :cond_1d

    :cond_18
    move v0, v1

    .line 287
    :goto_19
    return v0

    .line 278
    :cond_1a
    const/4 v0, 0x0

    move-object v2, v0

    goto :goto_12

    :cond_1d
    move v0, v1

    .line 282
    :goto_1e
    const/16 v3, 0x8

    if-ge v0, v3, :cond_39

    .line 283
    div-int/lit8 v3, v0, 0x4

    rem-int/lit8 v4, v0, 0x4

    invoke-static {p2, v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->gFile(III)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->gBytes:[[B

    aget-object v4, v4, v0

    invoke-virtual {p1, v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->has(Ljava/lang/String;[B)Z

    move-result v3

    if-nez v3, :cond_36

    move v0, v1

    .line 284
    goto :goto_19

    .line 282
    :cond_36
    add-int/lit8 v0, v0, 0x1

    goto :goto_1e

    .line 287
    :cond_39
    const/4 v0, 0x1

    goto :goto_19
.end method

.method grooveSchedule(Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;FII)V
    .registers 13

    .prologue
    const/high16 v5, 0x43820000    # 260.0f

    const/high16 v7, 0x42200000    # 40.0f

    .line 2466
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rtt()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 2467
    int-to-float v1, v0

    add-float/2addr v1, p2

    const/high16 v2, 0x42b40000    # 90.0f

    add-float/2addr v1, v2

    .line 2468
    if-ltz p4, :cond_2f

    iget v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->count:I

    if-ge p4, v2, :cond_2f

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beats:[F

    aget v2, v2, p4

    sub-float/2addr v2, v5

    sub-float/2addr v2, v7

    cmpl-float v2, v2, v1

    if-ltz v2, :cond_2f

    move v3, p4

    .line 2470
    :goto_20
    if-ltz v3, :cond_2e

    if-ltz p4, :cond_34

    if-eq v3, p4, :cond_34

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveVar:I

    if-eq p3, v1, :cond_34

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveOn:Z

    if-eqz v1, :cond_34

    .line 2478
    :cond_2e
    :goto_2e
    return-void

    .line 2469
    :cond_2f
    invoke-virtual {p1, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beatAfter(F)I

    move-result v3

    goto :goto_20

    .line 2473
    :cond_34
    if-ltz p3, :cond_5f

    move v4, p3

    .line 2474
    :goto_37
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beats:[F

    aget v1, v1, v3

    sub-float/2addr v1, v5

    sub-float/2addr v1, v7

    int-to-float v0, v0

    sub-float v5, v1, v0

    .line 2475
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->groovePending:Z

    .line 2476
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveGen:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveGen:I

    .line 2477
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveGo;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveGo;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;IIIF)V

    const-wide/16 v2, 0x0

    sub-float v1, v5, p2

    sub-float/2addr v1, v7

    float-to-long v4, v1

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-virtual {v6, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2e

    .line 2473
    :cond_5f
    div-int/lit8 v1, v3, 0x4

    invoke-virtual {p1, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->variant(I)I

    move-result v4

    goto :goto_37
.end method

.method grooveWatch()V
    .registers 19

    .prologue
    .line 2348
    move-object/from16 v0, p0

    iget v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 2349
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v2

    .line 2350
    if-eqz v2, :cond_29

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->groove:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;

    .line 2351
    :goto_c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    .line 2352
    if-eqz v2, :cond_18

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-nez v3, :cond_2b

    .line 2353
    :cond_18
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;

    move-object/from16 v0, p0

    invoke-direct {v3, v0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v4, 0x32

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2459
    :goto_28
    return-void

    .line 2350
    :cond_29
    const/4 v2, 0x0

    goto :goto_c

    .line 2357
    :cond_2b
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    if-eqz v3, :cond_5b

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v3, :cond_5b

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->ready()Z

    move-result v3

    if-eqz v3, :cond_5b

    .line 2359
    :try_start_41
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->start()V

    .line 2360
    const/4 v3, 0x1

    move-object/from16 v0, p0

    iput-boolean v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 2361
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput-boolean v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    .line 2362
    move-object/from16 v0, p0

    iput-wide v10, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaStartedAt:J

    .line 2363
    const/4 v3, -0x1

    move-object/from16 v0, p0

    iput v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I
    :try_end_5b
    .catch Ljava/lang/Throwable; {:try_start_41 .. :try_end_5b} :catch_2f7

    .line 2369
    :cond_5b
    :goto_5b
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    instance-of v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-eqz v3, :cond_9f

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v3, :cond_9f

    .line 2370
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-wide v4, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->playAsked:J

    sub-long v4, v10, v4

    const-wide/16 v6, 0x5dc

    cmp-long v3, v4, v6

    if-gez v3, :cond_2ff

    const/4 v3, 0x1

    .line 2371
    :goto_78
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v4, :cond_302

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    const/4 v5, 0x3

    if-ne v4, v5, :cond_302

    if-nez v3, :cond_302

    .line 2372
    const-string v3, "\u25b6 \u043f\u0443\u0441\u043d\u0430\u0442\u043e \u0432 YouTube \u2014 \u043f\u0430\u0434\u043e\u0432\u0435\u0442\u0435 \u0432\u043b\u0438\u0437\u0430\u0442 \u043d\u0430 \u0443\u0434\u0430\u0440\u0430"

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2373
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I

    move-result v3

    move-object/from16 v0, p0

    iput v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    .line 2374
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resume()V

    .line 2385
    :cond_9f
    :goto_9f
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v3, :cond_344

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v3, :cond_344

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    if-nez v3, :cond_344

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->playing()Z

    move-result v3

    if-eqz v3, :cond_344

    const/4 v3, 0x1

    move v7, v3

    .line 2386
    :goto_bd
    if-nez v7, :cond_ea

    .line 2387
    const/4 v3, -0x1

    move-object/from16 v0, p0

    iput v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    .line 2388
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveOn:Z

    if-eqz v3, :cond_ea

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v3, :cond_ea

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v3, :cond_ea

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->stalled()Z

    move-result v3

    if-eqz v3, :cond_ea

    .line 2389
    const-string v3, "\u231b \u043a\u043b\u0438\u043f\u044a\u0442 \u0441\u043f\u0440\u044f \u0434\u0430 \u0437\u0430\u0440\u0435\u0436\u0434\u0430 \u2014 \u043f\u0430\u0434\u043e\u0432\u0435\u0442\u0435 \u0447\u0430\u043a\u0430\u0442"

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2390
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padsOff()V

    .line 2393
    :cond_ea
    const/high16 v4, 0x7fc00000    # Float.NaN

    .line 2394
    const/4 v3, 0x0

    .line 2395
    if-eqz v7, :cond_36b

    .line 2396
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardMs()I

    move-result v6

    .line 2397
    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    if-ltz v5, :cond_14a

    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaStartedAt:J

    sub-long v12, v10, v12

    const-wide/16 v14, 0x5dc

    cmp-long v5, v12, v14

    if-lez v5, :cond_14a

    .line 2398
    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeardAt:J

    sub-long v12, v10, v12

    long-to-float v9, v12

    move-object/from16 v0, p0

    iget v12, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rateNow:F

    mul-float/2addr v9, v12

    add-float/2addr v5, v9

    .line 2399
    int-to-float v9, v6

    sub-float v5, v9, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/high16 v9, 0x43e10000    # 450.0f

    cmpl-float v5, v5, v9

    if-lez v5, :cond_14a

    .line 2400
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v9, "\u21c6 \u043f\u0440\u0435\u043c\u0435\u0441\u0442\u0435\u043d\u043e \u043d\u0430 %.2f s \u2014 \u043f\u0430\u0434\u043e\u0432\u0435\u0442\u0435 \u0432\u043b\u0438\u0437\u0430\u0442 \u043d\u0430 \u0443\u0434\u0430\u0440\u0430"

    const/4 v12, 0x1

    new-array v12, v12, [Ljava/lang/Object;

    const/4 v13, 0x0

    int-to-double v14, v6

    const-wide v16, 0x408f400000000000L    # 1000.0

    div-double v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    aput-object v14, v12, v13

    invoke-static {v5, v9, v12}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, p0

    invoke-virtual {v0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2401
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padsOff()V

    .line 2402
    move-object/from16 v0, p0

    iput-wide v10, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaStartedAt:J

    .line 2405
    :cond_14a
    move-object/from16 v0, p0

    iput v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    .line 2406
    move-object/from16 v0, p0

    iput-wide v10, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeardAt:J

    .line 2407
    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mapDelta:I

    add-int/2addr v5, v6

    int-to-float v9, v5

    .line 2408
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveOn:Z

    if-nez v5, :cond_177

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->groovePending:Z

    if-nez v5, :cond_177

    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaStartedAt:J

    sub-long v12, v10, v12

    const-wide/16 v14, 0xfa

    cmp-long v5, v12, v14

    if-lez v5, :cond_177

    .line 2409
    const/4 v5, -0x1

    const/4 v12, -0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v9, v5, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveSchedule(Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;FII)V

    .line 2411
    :cond_177
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveOn:Z

    if-eqz v5, :cond_3e6

    .line 2412
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->primary()Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    move-result-object v3

    .line 2413
    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveClock(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;)V

    .line 2414
    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveBeat:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveStartNs:J

    sub-long/2addr v4, v12

    long-to-float v4, v4

    const v5, 0x49742400    # 1000000.0f

    div-float/2addr v4, v5

    invoke-virtual {v2, v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->soundAt(IF)F

    move-result v5

    .line 2415
    sub-float v3, v9, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 2416
    move-object/from16 v0, p0

    iput v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncErr:I

    .line 2417
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v3

    const/16 v12, 0x28

    if-gt v3, v12, :cond_348

    const/4 v3, 0x1

    :goto_1af
    move-object/from16 v0, p0

    iput v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncState:I

    .line 2418
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v12

    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveStartNs:J

    sub-long/2addr v12, v14

    long-to-float v3, v12

    const v12, 0x49742400    # 1000000.0f

    div-float/2addr v3, v12

    const/high16 v12, 0x43820000    # 260.0f

    sub-float/2addr v3, v12

    const/high16 v12, 0x42200000    # 40.0f

    sub-float/2addr v3, v12

    iget v12, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beatMs:F

    div-float/2addr v3, v12

    .line 2420
    move-object/from16 v0, p0

    iget v12, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveBeat:I

    float-to-double v14, v3

    invoke-static {v14, v15}, Ljava/lang/Math;->floor(D)D

    move-result-wide v14

    double-to-int v3, v14

    add-int/2addr v3, v12

    .line 2421
    const/4 v12, 0x0

    invoke-static {v12, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    div-int/lit8 v3, v3, 0x4

    add-int/lit8 v3, v3, 0x1

    .line 2422
    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->groovePending:Z

    if-nez v12, :cond_34b

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v12

    const/16 v13, 0x23

    if-le v12, v13, :cond_34b

    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveStartAt:J

    sub-long v12, v10, v12

    const-wide/16 v14, 0x1770

    cmp-long v12, v12, v14

    if-lez v12, :cond_34b

    .line 2423
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v12, "\u21bb \u0440\u0430\u0437\u043b\u0438\u043a\u0430 %+d ms \u2014 \u043f\u0430\u0434\u044a\u0442 \u0432\u043b\u0438\u0437\u0430 \u043e\u0442\u043d\u043e\u0432\u043e \u043d\u0430 \u0441\u043b\u0435\u0434\u0432\u0430\u0449\u0438\u044f \u0443\u0434\u0430\u0440"

    const/4 v13, 0x1

    new-array v13, v13, [Ljava/lang/Object;

    const/4 v14, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v13, v14

    invoke-static {v3, v12, v13}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2424
    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveVar:I

    const/4 v12, -0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v9, v3, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveSchedule(Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;FII)V

    .line 2428
    :cond_219
    :goto_219
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastNote:J

    sub-long v2, v10, v2

    const-wide/16 v12, 0x7d0

    cmp-long v2, v2, v12

    if-ltz v2, :cond_2a4

    .line 2429
    move-object/from16 v0, p0

    iput-wide v10, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastNote:J

    .line 2430
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v10, "\u266a \u0437\u0432\u0443\u043a %.2f s \u00b7 \u043f\u0430\u0434\u044a\u0442 %.2f s \u00b7 \u0440\u0430\u0437\u043b\u0438\u043a\u0430 %+d ms \u00b7 rtt %d \u00b7 \u0437\u0432\u0443\u043a %d \u00b7 \u0447\u0430\u0441\u043e\u0432\u043d\u0438\u043a \u00b1%d ms (%d) \u00b7 \u043a\u0430\u0440\u0442\u0430 %+d ms"

    const/16 v2, 0x8

    new-array v11, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    float-to-double v12, v9

    const-wide v14, 0x408f400000000000L    # 1000.0

    div-double/2addr v12, v14

    .line 2431
    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    aput-object v9, v11, v2

    const/4 v2, 0x1

    float-to-double v12, v5

    const-wide v14, 0x408f400000000000L    # 1000.0

    div-double/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    aput-object v9, v11, v2

    const/4 v2, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v11, v2

    const/4 v2, 0x3

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rtt()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v11, v2

    const/4 v2, 0x4

    .line 2432
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->audioLatency()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v11, v2

    const/4 v9, 0x5

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->samples:I

    if-lez v2, :cond_368

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->widthMs()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    :goto_27d
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v11, v9

    const/4 v2, 0x6

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    iget v9, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->samples:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v11, v2

    const/4 v2, 0x7

    move-object/from16 v0, p0

    iget v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mapDelta:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v11, v2

    .line 2430
    invoke-static {v3, v10, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    :cond_2a4
    move v2, v4

    .line 2435
    :goto_2a5
    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->checkSound(I)V

    move v6, v2

    .line 2439
    :goto_2ab
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2b5
    :goto_2b5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_377

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2440
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v3, :cond_2b5

    .line 2441
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    iget-object v9, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v9, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v3, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 2442
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    iget-object v10, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v10, v10, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    if-eqz v3, :cond_374

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :goto_2e5
    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v9, v10, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2b5

    .line 2364
    :catch_2f7
    move-exception v3

    .line 2365
    const-string v4, "BluetensGroove.start"

    invoke-static {v4, v3}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_5b

    .line 2370
    :cond_2ff
    const/4 v3, 0x0

    goto/16 :goto_78

    .line 2375
    :cond_302
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v4, :cond_33d

    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v4, :cond_33d

    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    if-nez v4, :cond_33d

    if-nez v3, :cond_33d

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_33d

    .line 2376
    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeStopTicks:I

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    iput v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeStopTicks:I

    const/4 v4, 0x3

    if-lt v3, v4, :cond_9f

    .line 2377
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeStopTicks:I

    .line 2378
    const-string v3, "\u23f8 \u043f\u0430\u0443\u0437\u0430 \u0432 YouTube \u2014 \u043f\u0430\u0434\u043e\u0432\u0435\u0442\u0435 \u0441\u043f\u0438\u0440\u0430\u0442"

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2379
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pause()V

    goto/16 :goto_9f

    .line 2382
    :cond_33d
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeStopTicks:I

    goto/16 :goto_9f

    .line 2385
    :cond_344
    const/4 v3, 0x0

    move v7, v3

    goto/16 :goto_bd

    .line 2417
    :cond_348
    const/4 v3, 0x2

    goto/16 :goto_1af

    .line 2425
    :cond_34b
    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->groovePending:Z

    if-nez v12, :cond_219

    invoke-virtual {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->variant(I)I

    move-result v12

    move-object/from16 v0, p0

    iget v13, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveVar:I

    if-eq v12, v13, :cond_219

    .line 2426
    invoke-virtual {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->variant(I)I

    move-result v12

    mul-int/lit8 v3, v3, 0x4

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v9, v12, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveSchedule(Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;FII)V

    goto/16 :goto_219

    .line 2432
    :cond_368
    const/4 v2, -0x1

    goto/16 :goto_27d

    .line 2437
    :cond_36b
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncState:I

    move v6, v3

    move v5, v4

    goto/16 :goto_2ab

    .line 2442
    :cond_374
    const/4 v3, 0x0

    goto/16 :goto_2e5

    .line 2445
    :cond_377
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    if-eqz v2, :cond_395

    .line 2446
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveOn:Z

    if-eqz v2, :cond_3b7

    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-nez v2, :cond_3b7

    .line 2447
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->frame(IZI)V

    .line 2454
    :cond_395
    :goto_395
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->headNow()V

    .line 2455
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderClock()V

    .line 2456
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderSync()V

    .line 2457
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->renderFull()V

    .line 2458
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;

    move-object/from16 v0, p0

    invoke-direct {v3, v0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v4, 0x32

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_28

    .line 2448
    :cond_3b7
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v2, :cond_3cc

    .line 2449
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    const/4 v4, 0x0

    const/high16 v5, -0x80000000

    invoke-virtual {v2, v3, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->frame(IZI)V

    goto :goto_395

    .line 2451
    :cond_3cc
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    if-eqz v7, :cond_3dd

    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardMs()I

    move-result v2

    :goto_3d6
    const/4 v4, 0x0

    const/high16 v5, -0x80000000

    invoke-virtual {v3, v2, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->frame(IZI)V

    goto :goto_395

    :cond_3dd
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->now()I

    move-result v2

    goto :goto_3d6

    :cond_3e6
    move v2, v3

    move v5, v4

    goto/16 :goto_2a5
.end method

.method hasYt(Ljava/lang/String;)Z
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 1329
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

    .line 1330
    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1331
    const/4 v0, 0x1

    .line 1334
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

    .line 2807
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    if-nez v0, :cond_6

    .line 2824
    :cond_5
    :goto_5
    return-void

    .line 2810
    :cond_6
    const/high16 v0, -0x40800000    # -1.0f

    .line 2812
    :try_start_8
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v2, :cond_38

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->duration()I

    move-result v2

    .line 2813
    :goto_12
    if-lez v2, :cond_3a

    iget-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-nez v3, :cond_1c

    iget-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v3, :cond_3a

    .line 2814
    :cond_1c
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_21} :catch_42

    move-result v0

    int-to-float v0, v0

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 2820
    :cond_25
    :goto_25
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head(F)V

    .line 2821
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    if-eqz v2, :cond_5

    .line 2822
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head(F)V

    goto :goto_5

    .line 2812
    :cond_38
    const/4 v2, 0x0

    goto :goto_12

    .line 2815
    :cond_3a
    :try_start_3a
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_3e} :catch_42

    if-eqz v2, :cond_25

    move v0, v1

    .line 2816
    goto :goto_25

    .line 2818
    :catch_42
    move-exception v2

    goto :goto_25
.end method

.method heardMs()I
    .registers 3

    .prologue
    .line 2103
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
    .line 371
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_d

    .line 372
    const-string v0, "\u0423\u0447\u0430 \u043a\u043b\u0438\u043f\u0430 \u043d\u0430 \u0442\u0438\u0445\u043e \u2014 \u043c\u0435\u0436\u0434\u0443\u0432\u0440\u0435\u043c\u0435\u043d\u043d\u043e \u0441\u043b\u043e\u0436\u0438 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438\u0442\u0435 \u043d\u0430 \u0445\u043e\u0440\u0430\u0442\u0430."

    const-string v1, "Learning the clip, silently \u2014 place the electrodes meanwhile."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 419
    :goto_c
    return-object v0

    .line 375
    :cond_d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->consent:Z

    if-eqz v0, :cond_20

    .line 376
    const-string v0, "YouTube \u0438\u0441\u043a\u0430 \u0441\u044a\u0433\u043b\u0430\u0441\u0438\u0435 \u0432\u0435\u0434\u043d\u044a\u0436 \u2014 \u043f\u0440\u0438\u0435\u043c\u0438 \u0433\u043e \u0432 \u043a\u0430\u0440\u0442\u0438\u043d\u0430\u0442\u0430."

    const-string v1, "YouTube asks for consent once \u2014 accept it in the picture."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 378
    :cond_20
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resuming:Z

    if-eqz v0, :cond_2d

    .line 379
    const-string v0, "\u041f\u043e\u0434\u0433\u043e\u0442\u0432\u044f\u043c \u043f\u0440\u043e\u0434\u044a\u043b\u0436\u0435\u043d\u0438\u0435\u0442\u043e\u2026"

    const-string v1, "Preparing to go on\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 381
    :cond_2d
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_3a

    .line 382
    const-string v0, "\u041f\u0430\u0443\u0437\u0430. \u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u043b\u0435\u043d\u0442\u0430\u0442\u0430, \u0437\u0430 \u0434\u0430 \u043f\u0440\u0435\u0432\u044a\u0440\u0442\u0438\u0448; \u25b6 \u041f\u0440\u043e\u0434\u044a\u043b\u0436\u0438 \u2014 \u0432\u0435\u0434\u043d\u0430\u0433\u0430 \u043e\u0442\u0442\u0430\u043c."

    const-string v1, "Paused. Touch the strip to move; \u25b6 Resume goes on from there at once."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 385
    :cond_3a
    if-eqz p1, :cond_56

    .line 386
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->aligning:Z

    if-nez v0, :cond_44

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    if-eqz v0, :cond_4d

    .line 387
    :cond_44
    const-string v0, "\u041f\u0443\u0441\u043a\u0430\u043c \u2014 \u043c\u0443\u0437\u0438\u043a\u0430\u0442\u0430 \u0442\u0440\u044a\u0433\u0432\u0430 \u0437\u0430\u0435\u0434\u043d\u043e \u0441 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430 \u043d\u0430 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e\u2026"

    const-string v1, "Starting \u2014 the music starts with the pad\'s program\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 390
    :cond_4d
    const-string v0, "\u0421\u0438\u043d\u0445\u0440\u043e\u043d\u044a\u0442 \u0441\u0435 \u043f\u0430\u0437\u0438 \u0441\u0430\u043c. \u0421\u0432\u0430\u043b\u0438\u0448 \u043b\u0438 \u043d\u044f\u043a\u043e\u0433\u043e \u0441 \u2212, \u0442\u043e\u0432\u0430 \u0441\u0442\u0430\u0432\u0430 \u043d\u0435\u0433\u043e\u0432\u0438\u044f\u0442 \u0442\u0430\u0432\u0430\u043d."

    const-string v1, "Sync keeps itself. Lower someone with \u2212 and that becomes their limit."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 393
    :cond_56
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_67

    .line 394
    const-string v0, "\u0414\u043e\u0431\u0430\u0432\u0438 YouTube \u043b\u0438\u043d\u043a \u0438\u043b\u0438 \u0438\u0437\u0431\u0435\u0440\u0438 \u0437\u0430\u043f\u0438\u0441\u0438 \u043e\u0442\u043b\u044f\u0432\u043e \u2014 \u0432 \u0440\u0435\u0434\u0430, \u0432 \u043a\u043e\u0439\u0442\u043e \u0434\u0430 \u0432\u044a\u0440\u0432\u044f\u0442."

    const-string v1, "Add a YouTube link or pick items on the left \u2014 in the order to play."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 397
    :cond_67
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-nez v0, :cond_6f

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    if-eqz v0, :cond_78

    .line 398
    :cond_6f
    const-string v0, "\u041f\u043e\u0434\u0433\u043e\u0442\u0432\u044f\u043c \u0437\u0430\u043f\u0438\u0441\u0438\u0442\u0435\u2026"

    const-string v1, "Preparing the items\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 400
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

    .line 401
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 402
    if-eqz v0, :cond_7e

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_7e

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-nez v0, :cond_7e

    .line 403
    const-string v0, "\u041d\u0430\u0443\u0447\u0438 \u043a\u043b\u0438\u043f\u0430 (\ud83c\udfa7) \u0438\u043b\u0438 \u0434\u0430\u0439 \u0444\u0430\u0439\u043b\u0430 \u043c\u0443 (\ud83d\udcc1), \u0437\u0430 \u0434\u0430 \u0432\u043b\u0435\u0437\u0435 \u0432 \u043f\u043b\u0435\u0439\u043b\u0438\u0441\u0442\u0430."

    const-string v1, "Learn the clip (\ud83c\udfa7) or give its file (\ud83d\udcc1) to put it in the playlist."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 407
    :cond_ae
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->cut:Z

    if-eqz v0, :cond_bc

    .line 408
    const-string v0, "\u041f\u043b\u0435\u0439\u043b\u0438\u0441\u0442\u044a\u0442 \u0435 \u043f\u043e-\u0434\u044a\u043b\u044a\u0433, \u043e\u0442\u043a\u043e\u043b\u043a\u043e\u0442\u043e \u0441\u044a\u0431\u0438\u0440\u0430\u0442 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 \u2014 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0442\u0435 \u0437\u0430\u043f\u0438\u0441\u0438 \u0441\u0430 \u0438\u0437\u0432\u044a\u043d \u043d\u0435\u0433\u043e."

    const-string v1, "The playlist is longer than the pads hold \u2014 the last items are left out."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 411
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

    .line 412
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 413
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

    .line 414
    const-string v0, "\u0417\u0430\u0440\u0435\u0436\u0434\u0430\u043c \u043a\u043b\u0438\u043f\u0430 \u043e\u0442 YouTube\u2026"

    const-string v1, "Loading the clip from YouTube\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 416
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

    .line 417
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

    .line 419
    :cond_123
    const/4 v0, 0x0

    goto/16 :goto_c
.end method

.method learn(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1433
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_b

    .line 1445
    :cond_a
    :goto_a
    return-void

    .line 1436
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1437
    if-eqz v0, :cond_a

    .line 1440
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1441
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1442
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->load(Ljava/lang/String;)V

    .line 1443
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1444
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

    .line 694
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 695
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeHost(Z)Landroid/view/View;

    move-result-object v0

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v4, 0x433e0000    # 190.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 696
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v0, :cond_48

    .line 697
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

    .line 699
    invoke-static {v2, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 697
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v1

    .line 716
    :goto_47
    return-object v0

    .line 702
    :cond_48
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 703
    const/16 v0, 0x10

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 704
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, ""

    const/high16 v4, 0x41600000    # 14.0f

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v3, v4, v5, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    .line 705
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 706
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

    .line 707
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnSound;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnSound;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 708
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 709
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u2715"

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v3, v4, v5, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 710
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnStop;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnStop;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 711
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 712
    const/high16 v4, 0x41000000    # 8.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 713
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 714
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 715
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderLearn()V

    move-object v0, v1

    .line 716
    goto/16 :goto_47

    .line 706
    :cond_ce
    const-string v0, "\ud83d\udd08"

    goto :goto_7c
.end method

.method learnSound()V
    .registers 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1449
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    if-nez v0, :cond_3b

    move v0, v1

    :goto_7
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    .line 1450
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    if-eqz v0, :cond_35

    .line 1451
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

    .line 1453
    :cond_35
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1454
    return-void

    :cond_3b
    move v0, v2

    .line 1449
    goto :goto_7

    :cond_3d
    move v2, v1

    .line 1451
    goto :goto_24
.end method

.method learnStop()V
    .registers 2

    .prologue
    .line 1457
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_9

    .line 1458
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->stopLearning()V

    .line 1460
    :cond_9
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1461
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1462
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1463
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1464
    return-void
.end method

.method learned(Ljava/lang/String;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 1505
    const-string v0, "redo"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_2b

    .line 1506
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1507
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->load(Ljava/lang/String;)V

    .line 1508
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->seek(I)V

    .line 1509
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    const/4 v2, 0x2

    invoke-virtual {v0, p1, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learn(Ljava/lang/String;ZI)V

    .line 1510
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1533
    :goto_2a
    return-void

    .line 1513
    :cond_2b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1514
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1515
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1516
    if-eqz p2, :cond_36

    if-nez v0, :cond_63

    .line 1517
    :cond_36
    if-eqz v0, :cond_3b

    .line 1518
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->learnFail:Z

    .line 1520
    :cond_3b
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v0, "silent"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 1521
    const-string v0, "\u041d\u0435 \u0447\u0443\u0432\u0430\u043c \u0437\u0432\u0443\u043a\u0430 \u043d\u0430 \u043a\u043b\u0438\u043f\u0430 \u2014 \u0434\u0430\u0439 \u0444\u0430\u0439\u043b\u0430 \u043c\u0443 \u0441 \ud83d\udcc1."

    const-string v2, "The clip\'s sound cannot be heard \u2014 give its file with \ud83d\udcc1."

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1522
    :goto_4d
    iput-object v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1523
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1524
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_2a

    .line 1522
    :cond_5a
    const-string v0, "\u0423\u0447\u0435\u043d\u0435\u0442\u043e \u043d\u0435 \u0441\u0442\u0438\u0433\u043d\u0430 \u0434\u043e \u043a\u0440\u0430\u044f \u2014 \u043e\u043f\u0438\u0442\u0430\u0439 \u043f\u0430\u043a."

    const-string v2, "Learning did not finish \u2014 try again."

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4d

    .line 1527
    :cond_63
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, p2, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->store(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V

    .line 1528
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u2713 \u041a\u043b\u0438\u043f\u044a\u0442 \u0435 \u043d\u0430\u0443\u0447\u0435\u043d \u2014 \u043a\u0430\u0440\u0442\u0430\u0442\u0430 \u0435 \u043d\u0430 \u0442\u0430\u0431\u043b\u0435\u0442\u0430."

    const-string v2, "\u2713 Learned \u2014 the map is on the tablet."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1529
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 1530
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->autoLearn()V

    .line 1531
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1532
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_2a
.end method

.method legend(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 11

    .prologue
    const/4 v8, 0x3

    const/4 v1, 0x0

    .line 1237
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

    .line 1238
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

    .line 1239
    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    .line 1240
    new-array v4, v8, [I

    fill-array-data v4, :array_64

    move v0, v1

    .line 1241
    :goto_42
    if-ge v0, v8, :cond_62

    .line 1242
    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    .line 1243
    aget-object v6, v3, v0

    invoke-virtual {v2, v6}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v6

    const-string v7, "   "

    invoke-virtual {v6, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1244
    new-instance v6, Landroid/text/style/ForegroundColorSpan;

    aget v7, v4, v0

    invoke-direct {v6, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    add-int/lit8 v7, v5, 0x1

    invoke-virtual {v2, v6, v5, v7, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1241
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 1246
    :cond_62
    return-object v2

    .line 1240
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

    .line 1006
    new-instance v3, Landroid/app/Dialog;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v3, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1007
    invoke-virtual {v3, v10}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1008
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1009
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

    .line 1010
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

    .line 1011
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move v1, v2

    .line 1012
    :goto_4e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_f0

    .line 1013
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1014
    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 1015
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

    .line 1016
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

    .line 1017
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

    .line 1018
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

    .line 1019
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_cf

    .line 1016
    :cond_e3
    const-string v0, ""

    goto :goto_a2

    :cond_e6
    move v0, v2

    .line 1017
    goto :goto_c2

    .line 1021
    :cond_e8
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1012
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_4e

    .line 1023
    :cond_f0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_127

    .line 1024
    const-string v0, "== \u0447\u0430\u0441\u0442\u0438: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1025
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

    .line 1026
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

    .line 1028
    :cond_124
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1030
    :cond_127
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1031
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/high16 v5, 0x41380000    # 11.5f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v1, v0, v5, v6, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1032
    sget-object v5, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1033
    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 1034
    new-instance v5, Landroid/widget/ScrollView;

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1035
    invoke-virtual {v5, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1036
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v7, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    .line 1037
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

    .line 1036
    invoke-virtual {v4, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1038
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1039
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v6, "\u041a\u043e\u043f\u0438\u0440\u0430\u0439"

    const-string v7, "Copy"

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    invoke-static {v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v5

    .line 1040
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$CopyLog;

    invoke-direct {v6, p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$CopyLog;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1041
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v6, "\u041e\u043f\u0438\u0442\u0430\u0439 \u043f\u0430\u043a"

    const-string v7, "Try again"

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1042
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Retry;

    invoke-direct {v6, p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Retry;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/app/Dialog;)V

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1043
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42500000    # 52.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v7

    invoke-direct {v6, v2, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1044
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42500000    # 52.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    invoke-direct {v5, v2, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1045
    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1046
    invoke-virtual {v1, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1047
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v5, 0xe

    invoke-static {v0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v4, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1048
    invoke-virtual {v3, v4}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1049
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1050
    if-eqz v0, :cond_1fb

    .line 1051
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1052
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

    .line 1054
    :cond_1fb
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    .line 1055
    return-void
.end method

.method lok()Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;
    .registers 3

    .prologue
    .line 319
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 320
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
    .line 2788
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    instance-of v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-eqz v1, :cond_15

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v1, :cond_15

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->outLatencyMs:I

    if-lez v1, :cond_15

    .line 2789
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->outLatencyMs:I

    .line 2803
    :goto_14
    return v1

    .line 2791
    :cond_15
    sget v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->localLatency:I

    if-gez v1, :cond_68

    .line 2792
    const/16 v1, 0x78

    sput v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->localLatency:I

    .line 2794
    :try_start_1d
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    const-string v2, "audio"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    .line 2795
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

    .line 2796
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 2797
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

    .line 2798
    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sput v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->localLatency:I
    :try_end_68
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_68} :catch_6b

    .line 2803
    :cond_68
    :goto_68
    sget v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->localLatency:I

    goto :goto_14

    .line 2800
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

    .line 1143
    new-instance v0, Landroid/widget/PopupMenu;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1, p2}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 1144
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    const-string v2, "\ud83c\udfa7  \u041d\u0430\u0443\u0447\u0438 \u043e\u0442\u043d\u043e\u0432\u043e"

    const-string v3, "\ud83c\udfa7  Learn again"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v5, v4, v5, v2}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1145
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    const-string v2, "\ud83d\udcc1  \u041a\u0430\u0440\u0442\u0430 \u043e\u0442 \u0444\u0430\u0439\u043b"

    const-string v3, "\ud83d\udcc1  Map from a file"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v5, v6, v4, v2}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1146
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    const/4 v2, 0x3

    const-string v3, "\u2715  \u041c\u0430\u0445\u043d\u0438 \u043e\u0442 \u0441\u043f\u0438\u0441\u044a\u043a\u0430"

    const-string v4, "\u2715  Remove from the list"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v5, v2, v6, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1147
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$MoreItem;

    invoke-direct {v1, p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$MoreItem;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 1148
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    .line 1149
    return-void
.end method

.method moreItem(Ljava/lang/String;I)V
    .registers 5

    .prologue
    .line 1152
    const/4 v0, 0x1

    if-ne p2, v0, :cond_1c

    .line 1153
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1154
    if-eqz v0, :cond_18

    .line 1155
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->learnFail:Z

    .line 1157
    :cond_18
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learn(Ljava/lang/String;)V

    .line 1163
    :cond_1b
    :goto_1b
    return-void

    .line 1158
    :cond_1c
    const/4 v0, 0x2

    if-ne p2, v0, :cond_23

    .line 1159
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->fromFile(Ljava/lang/String;)V

    goto :goto_1b

    .line 1160
    :cond_23
    const/4 v0, 0x3

    if-ne p2, v0, :cond_1b

    .line 1161
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytForget(Ljava/lang/String;)V

    goto :goto_1b
.end method

.method move(II)V
    .registers 6

    .prologue
    .line 1166
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_10

    if-ltz p1, :cond_10

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_11

    .line 1180
    :cond_10
    :goto_10
    return-void

    .line 1169
    :cond_11
    if-nez p2, :cond_1c

    .line 1170
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1179
    :goto_18
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_10

    .line 1172
    :cond_1c
    add-int v1, p1, p2

    .line 1173
    if-ltz v1, :cond_10

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_10

    .line 1176
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 1177
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v2, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_18
.end method

.method name()Ljava/lang/String;
    .registers 5

    .prologue
    .line 350
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v0

    .line 351
    if-nez v0, :cond_f

    .line 352
    const-string v0, "\u041c\u0443\u0437\u0438\u043a\u0430"

    const-string v1, "Music"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 355
    :cond_e
    :goto_e
    return-object v0

    .line 354
    :cond_f
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_5a

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 355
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

    .line 354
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
    .line 1673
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

    .line 1674
    iget-object v2, v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->uri:Landroid/net/Uri;

    invoke-virtual {v2, p1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1675
    iget-object v0, v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->name:Ljava/lang/String;

    .line 1678
    :goto_1c
    return-object v0

    :cond_1d
    const-string v0, ""

    goto :goto_1c
.end method

.method nextReady(I)Z
    .registers 6

    .prologue
    .line 2639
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

    .line 2640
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

    .line 2641
    const/4 v0, 0x0

    .line 2644
    :goto_2e
    return v0

    :cond_2f
    const/4 v0, 0x1

    goto :goto_2e
.end method

.method note(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 1980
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

    .line 1981
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v2, :cond_8

    .line 1982
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    goto :goto_8

    .line 1985
    :cond_24
    return-void
.end method

.method onPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)Z
    .registers 5

    .prologue
    .line 234
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 235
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

    .line 1481
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->ready(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 1482
    iput-boolean v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1483
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    invoke-virtual {p1, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learn(Ljava/lang/String;Z)V

    .line 1485
    :cond_1e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_26

    .line 1486
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderLearn()V

    .line 1502
    :cond_25
    :goto_25
    return-void

    .line 1489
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

    .line 1490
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

    .line 1491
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

    .line 1492
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->videoId:Ljava/lang/String;

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->title:Ljava/lang/String;

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->titled(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3e

    .line 1496
    :cond_65
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    instance-of v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-eqz v0, :cond_79

    iget v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_79

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v0, :cond_79

    .line 1497
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->completed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;)V

    .line 1499
    :cond_79
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_25

    .line 1500
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_25
.end method

.method padLost(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 1896
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1897
    return-void
.end method

.method padRunning(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)Z
    .registers 5

    .prologue
    const/4 v0, 0x1

    .line 2970
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveMode()Z

    move-result v1

    if-eqz v1, :cond_e

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v1, :cond_e

    .line 2973
    :cond_d
    :goto_d
    return v0

    :cond_e
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v1, :cond_d

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    if-nez v1, :cond_d

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->aligning:Z

    if-eqz v1, :cond_1c

    if-eqz p2, :cond_d

    :cond_1c
    const/4 v0, 0x0

    goto :goto_d
.end method

.method padSongMs()I
    .registers 7

    .prologue
    .line 2095
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padNs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_a

    .line 2096
    const/4 v0, -0x1

    .line 2098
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

.method padsOff()V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 2561
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveGen:I

    .line 2562
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->groovePending:Z

    .line 2563
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveOn:Z

    .line 2564
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_13
    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2565
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 2566
    iget-boolean v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v3, :cond_13

    .line 2567
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->keepStr:Ljava/util/HashMap;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    iget v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2568
    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->stop()V

    goto :goto_13

    .line 2571
    :cond_3a
    return-void
.end method

.method pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;
    .registers 8

    .prologue
    .line 465
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 466
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 467
    if-nez p3, :cond_19

    .line 468
    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 470
    :cond_19
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 471
    return-object v0
.end method

.method partsInfo()Ljava/lang/String;
    .registers 7

    .prologue
    const/16 v5, 0xa

    .line 1058
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1059
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_3e

    .line 1060
    const-string v0, "== \u0447\u0430\u0441\u0442\u0438: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1061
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

    .line 1062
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

    .line 1064
    :cond_3b
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1066
    :cond_3e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_4f

    .line 1067
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->diag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1069
    :cond_4f
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method pause()V
    .registers 6

    .prologue
    const/4 v2, 0x0

    .line 2866
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->canPause()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_c

    .line 2893
    :cond_b
    :goto_b
    return-void

    .line 2869
    :cond_c
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 2870
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedAt:J

    .line 2871
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveMode()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 2872
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveGen:I

    .line 2873
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->groovePending:Z

    .line 2874
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveOn:Z

    .line 2877
    :cond_25
    :try_start_25
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    .line 2878
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->pause()V
    :try_end_32
    .catch Ljava/lang/Throwable; {:try_start_25 .. :try_end_32} :catch_78

    .line 2881
    :goto_32
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 2882
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pauseStr:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2883
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_41
    :goto_41
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_68

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2884
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 2885
    iget-boolean v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v3, :cond_41

    .line 2886
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pauseStr:Ljava/util/Map;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    iget v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2887
    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->stop()V

    goto :goto_41

    .line 2890
    :cond_68
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 2891
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 2892
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->renderFull()V

    goto :goto_b

    .line 2879
    :catch_78
    move-exception v0

    goto :goto_32
.end method

.method pauseOrResume()V
    .registers 2

    .prologue
    .line 2858
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_8

    .line 2859
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resume()V

    .line 2863
    :goto_7
    return-void

    .line 2861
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

    .line 926
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 927
    const/high16 v1, -0x1000000

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2, v4, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 928
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->view()Landroid/view/TextureView;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 930
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "\u26f6"

    const/high16 v3, -0x67000000

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v1, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    .line 931
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 932
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    const v5, 0x800035

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 933
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 934
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 935
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 936
    return-object v0
.end method

.method playCard(I)Landroid/view/View;
    .registers 13

    .prologue
    .line 641
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 642
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 643
    const-string v2, "yt"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 644
    if-eqz v1, :cond_206

    iget-object v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_206

    iget-object v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    move-object v4, v2

    .line 645
    :goto_2b
    if-eqz v1, :cond_21a

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->selected:I

    if-ne v2, v3, :cond_21a

    const/4 v2, 0x1

    .line 646
    :goto_38
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 647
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

    .line 648
    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    int-to-float v7, v3

    .line 649
    sget v8, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    if-eqz v2, :cond_21d

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    .line 650
    :goto_68
    if-eqz v2, :cond_221

    const/high16 v2, 0x40000000    # 2.0f

    :goto_6c
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    .line 649
    invoke-static {v8, v7, v3, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v2, v3, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 651
    const/4 v2, 0x1

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 652
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Select;

    invoke-direct {v2, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Select;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 653
    invoke-static {v6}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 654
    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v3, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 655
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

    .line 656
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

    .line 657
    const/16 v7, 0x11

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 658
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

    .line 659
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v8, 0x41d00000    # 26.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    const/high16 v9, 0x41d00000    # 26.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v9

    const v10, 0x800033

    invoke-direct {v7, v8, v9, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 660
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 661
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 662
    invoke-virtual {v3, v2, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 663
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 664
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/high16 v3, 0x41600000    # 14.0f

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v8, 0x1

    invoke-static {v2, v4, v3, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 665
    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 666
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 667
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v4, 0x8

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v6, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 668
    invoke-virtual {p0, v0, v1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stateOf(Landroid/net/Uri;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Z)[Ljava/lang/String;

    move-result-object v0

    .line 669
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

    .line 670
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 671
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 672
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 673
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 674
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "\u25c0"

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v0, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    .line 675
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u2715"

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/16 v7, 0x30

    invoke-static {v0, v3, v4, v5, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v3

    .line 676
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v4, "\u25b6"

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v8, 0x30

    invoke-static {v0, v4, v5, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v4

    .line 677
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;

    const/4 v5, -0x1

    invoke-direct {v0, p0, p1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 678
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;

    const/4 v5, 0x1

    invoke-direct {v0, p0, p1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 679
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;

    const/4 v5, 0x0

    invoke-direct {v0, p0, p1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 680
    if-lez p1, :cond_229

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1bc
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 681
    add-int/lit8 v0, p1, 0x1

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v0, v5, :cond_22d

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1cb
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 682
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 683
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42400000    # 48.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    const/high16 v5, 0x42400000    # 48.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v0, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 684
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 685
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 686
    invoke-virtual {v1, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 687
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 688
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v2, 0x8

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v6, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 689
    return-object v6

    .line 644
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

    .line 645
    :cond_21a
    const/4 v2, 0x0

    goto/16 :goto_38

    .line 649
    :cond_21d
    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->STROKE:I

    goto/16 :goto_68

    .line 650
    :cond_221
    const/high16 v2, 0x3f800000    # 1.0f

    goto/16 :goto_6c

    .line 655
    :cond_225
    const-string v2, ""

    goto/16 :goto_9b

    .line 680
    :cond_229
    const v0, 0x3e99999a    # 0.3f

    goto :goto_1bc

    .line 681
    :cond_22d
    const v0, 0x3e99999a    # 0.3f

    goto :goto_1cb
.end method

.method prepLayout(Landroid/widget/LinearLayout;)V
    .registers 16

    .prologue
    .line 477
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 478
    const/16 v1, 0x30

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 479
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v2, 0x4

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 480
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 481
    const v1, 0x3fa66666    # 1.3f

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 484
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "music_src"

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 485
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

    .line 487
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v1, :cond_62

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v1, :cond_73

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->consent:Z

    if-eqz v1, :cond_73

    .line 488
    :cond_62
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnPanel()Landroid/view/View;

    move-result-object v1

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v5, 0xc

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 490
    :cond_73
    if-nez v0, :cond_125

    .line 491
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\uff0b  \u041f\u043e\u0441\u0442\u0430\u0432\u0438 \u043b\u0438\u043d\u043a \u043e\u0442 YouTube"

    const-string v3, "\uff0b  Paste a YouTube link"

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    invoke-static {v0, v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 492
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtAdd;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtAdd;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 493
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v5, 0x42500000    # 52.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 494
    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 495
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d5

    .line 496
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

    .line 498
    invoke-static {v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 496
    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 500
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

    .line 501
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

    .line 502
    invoke-static {v1, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 501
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

    .line 505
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

    .line 507
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Add;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Add;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 508
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v5, 0x42500000    # 52.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 509
    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 510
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

    .line 511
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

    .line 514
    :cond_184
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_1a1

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v0, :cond_1a1

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->consent:Z

    if-nez v0, :cond_1a1

    .line 515
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeHost(Z)Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x1

    const/4 v5, 0x1

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 519
    :cond_1a1
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 520
    const/16 v0, 0x10

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 521
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 522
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

    .line 523
    const-wide/16 v0, 0x0

    .line 524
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

    .line 525
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-eqz v1, :cond_1f1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v0

    int-to-long v0, v0

    :goto_1ee
    add-long/2addr v0, v2

    move-wide v2, v0

    .line 526
    goto :goto_1d7

    .line 525
    :cond_1f1
    const-wide/16 v0, 0x0

    goto :goto_1ee

    .line 527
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

    .line 529
    :goto_208
    const/high16 v2, 0x41500000    # 13.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v7, 0x0

    .line 527
    invoke-static {v1, v0, v2, v3, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 530
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 531
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\u2699"

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v6, 0x30

    invoke-static {v0, v1, v2, v3, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 532
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Settings;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Settings;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 533
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 534
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 535
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    .line 536
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 537
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 538
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 539
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 541
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 542
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 543
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 544
    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 545
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v3, 0xc

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v4, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 546
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2f5

    .line 547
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

    .line 549
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 550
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

    .line 551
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

    .line 552
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x43d20000    # 420.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    const/high16 v5, 0x432a0000    # 170.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 554
    :cond_2f5
    const/4 v0, 0x0

    :goto_2f6
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_35e

    .line 555
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playCard(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->cardLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 554
    add-int/lit8 v0, v0, 0x1

    goto :goto_2f6

    .line 528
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

    .line 529
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v9, v10

    .line 528
    invoke-static {v0, v8, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 529
    :goto_351
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_208

    :cond_35b
    const-string v0, ""

    goto :goto_351

    .line 557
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

    .line 558
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3c9

    const/4 v0, 0x0

    .line 559
    :goto_37c
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 560
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 561
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x42980000    # 76.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 562
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 563
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {v4, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 564
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, ""

    const/high16 v2, 0x41480000    # 12.5f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v5, 0x0

    invoke-static {v0, v1, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    .line 565
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v2, 0x6

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 566
    return-void

    .line 558
    :cond_3c9
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    goto :goto_37c
.end method

.method prepare()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 1875
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_10

    .line 1893
    :cond_f
    :goto_f
    return-void

    .line 1878
    :cond_10
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1879
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3a

    .line 1880
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->load(Ljava/lang/String;)V

    .line 1881
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_3a

    .line 1882
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1885
    :cond_3a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_42
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1886
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveMode()Z

    move-result v2

    if-eqz v2, :cond_58

    .line 1887
    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sendGroove(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    goto :goto_42

    .line 1889
    :cond_58
    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sendPart(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    goto :goto_42

    .line 1892
    :cond_5c
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderInfo()V

    goto :goto_f
.end method

.method primary()Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;
    .registers 5

    .prologue
    .line 1988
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

    .line 1989
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_8

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v2, :cond_8

    .line 1990
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 1993
    :goto_27
    return-object v0

    :cond_28
    const/4 v0, 0x0

    goto :goto_27
.end method

.method queueNext()V
    .registers 1

    .prologue
    .line 2777
    return-void
.end method

.method ramp()V
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 2827
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_8

    .line 2849
    :cond_7
    :goto_7
    return-void

    .line 2831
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

    .line 2832
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 2833
    iget-boolean v5, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v5, :cond_11

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    if-lez v5, :cond_11

    iget v5, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    iget v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    if-ge v5, v6, :cond_11

    .line 2836
    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    iget v6, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    add-int/lit8 v6, v6, 0x2

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 2837
    iput v5, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 2838
    invoke-virtual {v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength(I)V

    .line 2839
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->value:Landroid/widget/TextView;

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2840
    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    if-ge v5, v0, :cond_4f

    const/4 v0, 0x1

    :goto_4c
    or-int/2addr v0, v1

    move v1, v0

    .line 2841
    goto :goto_11

    :cond_4f
    move v0, v2

    .line 2840
    goto :goto_4c

    .line 2842
    :cond_51
    if-eqz v1, :cond_6f

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padStartAt:J

    sub-long/2addr v0, v4

    const-wide/16 v4, 0xbb8

    cmp-long v0, v0, v4

    if-gez v0, :cond_6f

    .line 2843
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    invoke-direct {v1, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v2, 0x96

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_7

    .line 2845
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

    .line 2846
    iput v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    goto :goto_77
.end method

.method readNext()V
    .registers 5

    .prologue
    .line 1653
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-eqz v0, :cond_5

    .line 1670
    :cond_4
    :goto_4
    return-void

    .line 1656
    :cond_5
    new-instance v1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1657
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

    .line 1658
    const/4 v3, 0x0

    aget-object v0, v0, v3

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 1660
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

    .line 1661
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2d

    .line 1662
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 1663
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

    .line 1664
    :goto_5b
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;

    invoke-direct {v3, p0, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;Ljava/lang/String;)V

    const-string v0, "xems-bluetens-music"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1665
    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1666
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    goto :goto_4

    .line 1663
    :cond_6f
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nameOf(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    goto :goto_5b
.end method

.method ready()Z
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 325
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 342
    :cond_d
    :goto_d
    return v2

    .line 328
    :cond_e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 329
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

    .line 333
    :cond_2a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v1, v2

    :cond_33
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_64

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 334
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_33

    .line 337
    add-int/lit8 v1, v1, 0x1

    .line 338
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveMode()Z

    move-result v4

    if-eqz v4, :cond_59

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveOnPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)Z

    move-result v0

    if-nez v0, :cond_33

    goto :goto_d

    :cond_59
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->onPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)Z

    move-result v0

    if-nez v0, :cond_33

    goto :goto_d

    .line 342
    :cond_64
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

    .line 893
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/high16 v1, 0x41500000    # 13.0f

    const/4 v2, 0x1

    invoke-static {v0, p1, v1, p2, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 894
    if-eqz p3, :cond_18

    .line 895
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 896
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 898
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

    .line 899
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

    .line 900
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 902
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-lez v2, :cond_60

    .line 903
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 905
    :cond_60
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 906
    return-void
.end method

.method rebuild()V
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1769
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    .line 1770
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    .line 1771
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->cut:Z

    .line 1772
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1773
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

    .line 1774
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1775
    if-nez v0, :cond_39

    .line 1776
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    .line 1777
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    .line 1792
    :cond_38
    :goto_38
    return-void

    .line 1780
    :cond_39
    iget-boolean v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    if-nez v5, :cond_16

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-eqz v5, :cond_16

    .line 1781
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 1784
    :cond_45
    iput-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    .line 1785
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6f

    move v0, v1

    :goto_4e
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    .line 1786
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    .line 1787
    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    if-eqz v2, :cond_38

    .line 1788
    new-instance v2, Ljava/lang/Thread;

    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;

    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    invoke-direct {v4, p0, v0, v3, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILjava/util/List;I)V

    const-string v0, "xems-bluetens-parts"

    invoke-direct {v2, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1789
    invoke-virtual {v2, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1790
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    goto :goto_38

    :cond_6f
    move v0, v2

    .line 1785
    goto :goto_4e
.end method

.method releasePlayers()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 3025
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_b

    .line 3026
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->release()V

    .line 3028
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_14

    .line 3029
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->release()V

    .line 3031
    :cond_14
    iput-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 3032
    iput-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 3033
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 3034
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->chained:Z

    .line 3035
    return-void
.end method

.method renderClock()V
    .registers 13

    .prologue
    const-wide/16 v10, 0x3c

    .line 1251
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    if-nez v0, :cond_7

    .line 1263
    :cond_6
    :goto_6
    return-void

    .line 1254
    :cond_7
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v0, :cond_6

    .line 1257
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

    .line 1258
    const-wide/16 v2, 0x3e7

    add-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 1259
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

    .line 1260
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 1261
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6
.end method

.method renderInfo()V
    .registers 8

    .prologue
    const/4 v6, 0x0

    .line 1213
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderReady()V

    .line 1214
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    if-eqz v0, :cond_3e

    .line 1215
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

    .line 1218
    :cond_3e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    if-nez v0, :cond_5c

    .line 1233
    :goto_42
    return-void

    .line 1215
    :cond_43
    const-string v0, ""

    goto :goto_15

    .line 1216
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

    .line 1221
    :cond_5c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_8a

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v0

    .line 1222
    :goto_66
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v1

    .line 1224
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-nez v2, :cond_72

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    if-eqz v2, :cond_af

    :cond_72
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-nez v2, :cond_af

    .line 1225
    const-string v0, "\u041f\u0440\u0435\u0432\u0440\u044a\u0449\u0430\u043c \u0437\u0430\u043f\u0438\u0441\u0438\u0442\u0435 \u0432 \u0438\u043c\u043f\u0443\u043b\u0441\u0438\u2026"

    const-string v1, "Turning the items into impulses\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1232
    :goto_7e
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_109

    :goto_86
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_42

    .line 1221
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

    .line 1226
    :cond_af
    if-nez v1, :cond_b4

    .line 1227
    const-string v0, ""

    goto :goto_7e

    .line 1229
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

    .line 1230
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v5, v6

    .line 1229
    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1230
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

    .line 1232
    :cond_109
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->legend(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    goto/16 :goto_86
.end method

.method renderLearn()V
    .registers 5

    .prologue
    .line 1467
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v0, :cond_9

    .line 1478
    :cond_8
    :goto_8
    return-void

    .line 1471
    :cond_9
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    if-eqz v0, :cond_1b

    .line 1472
    const-string v0, "\u0417\u0430\u0440\u0435\u0436\u0434\u0430\u043c \u043a\u043b\u0438\u043f\u0430\u2026"

    const-string v1, "Loading the clip\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1477
    :goto_15
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8

    .line 1474
    :cond_1b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learnShare()F

    move-result v0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 1475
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

    .line 847
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_f

    .line 890
    :cond_e
    :goto_e
    return-void

    .line 850
    :cond_f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 851
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 852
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

    .line 856
    :goto_2f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_e0

    .line 857
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 858
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    if-ne v1, v13, :cond_ba

    move v7, v8

    .line 859
    :goto_4a
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v9, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 860
    if-eqz v1, :cond_bc

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lt v1, v13, :cond_bc

    move v1, v8

    .line 861
    :goto_5f
    or-int/2addr v6, v1

    .line 862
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

    if-eqz v1, :cond_be

    const-string v9, " \u2717 \u00b7 \u0434\u043d\u0435\u0432\u043d\u0438\u043a"

    const-string v12, " \u2717 \u00b7 log"

    invoke-static {v9, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 863
    :goto_85
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    if-eqz v1, :cond_cc

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->DANGER:I

    :goto_91
    new-instance v11, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Log;

    invoke-direct {v11, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Log;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    .line 862
    invoke-virtual {p0, v9, v1, v11}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 865
    if-eqz v7, :cond_1fa

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v1, :cond_1fa

    .line 866
    add-int/lit8 v4, v4, 0x1

    .line 867
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveMode()Z

    move-result v1

    if-eqz v1, :cond_d4

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveOnPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)Z

    move-result v0

    if-eqz v0, :cond_de

    :cond_b1
    move v0, v8

    :goto_b2
    add-int/2addr v5, v0

    move v1, v4

    .line 856
    :goto_b4
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    move v4, v1

    goto/16 :goto_2f

    :cond_ba
    move v7, v3

    .line 858
    goto :goto_4a

    :cond_bc
    move v1, v3

    .line 860
    goto :goto_5f

    .line 862
    :cond_be
    if-eqz v7, :cond_c3

    const-string v9, " \u2713"

    goto :goto_85

    .line 863
    :cond_c3
    const-string v9, " \u00b7 \u0441\u0432\u044a\u0440\u0437\u0432\u0430\u043c"

    const-string v12, " \u00b7 linking"

    invoke-static {v9, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_85

    :cond_cc
    if-eqz v7, :cond_d1

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    goto :goto_91

    :cond_d1
    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_91

    .line 867
    :cond_d4
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->onPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)Z

    move-result v0

    if-nez v0, :cond_b1

    :cond_de
    move v0, v3

    goto :goto_b2

    .line 871
    :cond_e0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v1, v3

    :goto_e7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 872
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 873
    if-eqz v0, :cond_109

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-eqz v0, :cond_109

    move v0, v8

    :goto_106
    add-int/2addr v0, v1

    move v1, v0

    .line 874
    goto :goto_e7

    :cond_109
    move v0, v3

    .line 873
    goto :goto_106

    .line 875
    :cond_10b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_157

    .line 876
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

    if-ne v1, v0, :cond_1a6

    const-string v0, " \u2713"

    :goto_142
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 877
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v1, v0, :cond_1a9

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    .line 876
    :goto_154
    invoke-virtual {p0, v2, v0, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 879
    :cond_157
    if-lez v4, :cond_170

    .line 880
    if-lt v5, v4, :cond_1ac

    const-string v0, "\u0412 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 \u2713"

    const-string v1, "On the pads \u2713"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .line 881
    :goto_164
    if-lt v5, v4, :cond_1dc

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    .line 882
    :goto_168
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Log;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Log;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    .line 880
    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 884
    :cond_170
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1e4

    move-object v0, v10

    .line 885
    :goto_179
    if-eqz v0, :cond_e

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_e

    .line 886
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->ready(Ljava/lang/String;)Z

    move-result v2

    .line 887
    if-eqz v2, :cond_1ed

    const-string v0, "YouTube \u2713"

    const-string v1, "YouTube \u2713"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .line 888
    :goto_198
    if-eqz v2, :cond_1f7

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    :goto_19c
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShowTube;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShowTube;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    .line 887
    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    goto/16 :goto_e

    .line 876
    :cond_1a6
    const-string v0, ""

    goto :goto_142

    .line 877
    :cond_1a9
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_154

    .line 881
    :cond_1ac
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 880
    if-eqz v6, :cond_1d3

    const-string v0, "\u0412 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 \u2717 "

    const-string v2, "On the pads \u2717 "

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 881
    :goto_1bb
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

    goto :goto_164

    :cond_1d3
    const-string v0, "\u0412 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 "

    const-string v2, "On the pads "

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1bb

    .line 882
    :cond_1dc
    if-eqz v6, :cond_1e1

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->DANGER:I

    goto :goto_168

    :cond_1e1
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_168

    .line 884
    :cond_1e4
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    goto :goto_179

    .line 887
    :cond_1ed
    const-string v0, "YouTube \u0437\u0430\u0440\u0435\u0436\u0434\u0430 \u00b7 \u0432\u0438\u0436"

    const-string v1, "YouTube loading \u00b7 look"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    goto :goto_198

    .line 888
    :cond_1f7
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_19c

    :cond_1fa
    move v1, v4

    goto/16 :goto_b4
.end method

.method renderSpeaker()V
    .registers 7

    .prologue
    .line 829
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerText:Landroid/widget/TextView;

    if-nez v0, :cond_5

    .line 835
    :goto_4
    return-void

    .line 832
    :cond_5
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerText:Landroid/widget/TextView;

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerMs:I

    if-nez v0, :cond_17

    .line 833
    const-string v0, "0 \u043c\u0441 \u00b7 \u043f\u043e \u0441\u043b\u0443\u0445\u0430, \u0431\u0435\u0437 \u0441\u043f\u0438\u0440\u0430\u043d\u0435"

    const-string v2, "0 ms \u00b7 by ear, no stopping"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 832
    :goto_13
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 834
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
    .line 2613
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    if-nez v0, :cond_5

    .line 2636
    :cond_4
    :goto_4
    return-void

    .line 2618
    :cond_5
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v0, :cond_11

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    if-nez v0, :cond_11

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-nez v0, :cond_38

    .line 2619
    :cond_11
    const-string v1, ""

    .line 2620
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    .line 2631
    :goto_15
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 2632
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2633
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2634
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_c7

    const/4 v0, 0x0

    :goto_34
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_4

    .line 2621
    :cond_38
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_7d

    .line 2622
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

    .line 2623
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    goto :goto_15

    .line 2624
    :cond_7d
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_bb

    .line 2625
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

    .line 2626
    const v0, -0x1f5fd0

    goto/16 :goto_15

    .line 2625
    :cond_b8
    const-string v0, ""

    goto :goto_99

    .line 2628
    :cond_bb
    const-string v0, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u0432\u0430\u043c \u0441\u0438\u043d\u0445\u0440\u043e\u043d\u0430\u2026"

    const-string v1, "Checking sync\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2629
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    goto/16 :goto_15

    .line 2634
    :cond_c7
    const/16 v0, 0x8

    goto/16 :goto_34
.end method

.method rendered(II[B)V
    .registers 10

    .prologue
    const/4 v5, 0x0

    .line 2692
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    if-ne p1, v0, :cond_d

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_d

    if-nez p3, :cond_10

    .line 2693
    :cond_d
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    .line 2718
    :goto_f
    return-void

    .line 2696
    :cond_10
    const/16 v0, 0x12c

    invoke-virtual {p0, p2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->expect(II)V

    .line 2697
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

    .line 2698
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 2699
    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1d

    .line 2702
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pauseStr:Ljava/util/Map;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 2703
    if-eqz v0, :cond_55

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 2704
    :goto_46
    const-string v3, "XSR"

    invoke-virtual {v2, v3, p3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->upload(Ljava/lang/String;[B)V

    .line 2705
    iget-boolean v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v3, :cond_5d

    .line 2706
    const-string v3, "XSR"

    invoke-virtual {v2, v3, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->play(Ljava/lang/String;I)V

    goto :goto_1d

    .line 2703
    :cond_55
    const/4 v0, 0x1

    iget v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_46

    .line 2708
    :cond_5d
    const-string v3, "XSR"

    invoke-virtual {v2, v3, p3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->start(Ljava/lang/String;[B)V

    .line 2709
    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength(I)V

    goto :goto_1d

    .line 2712
    :cond_66
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    .line 2713
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 2714
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    invoke-direct {v1, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2715
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 2716
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 2717
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_f
.end method

.method resume()V
    .registers 10

    .prologue
    const/4 v8, 0x1

    const/4 v1, 0x0

    .line 2935
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-nez v0, :cond_b

    .line 2966
    :cond_a
    :goto_a
    return-void

    .line 2938
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    instance-of v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-eqz v0, :cond_19

    .line 2940
    :try_start_11
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_19} :catch_80

    .line 2944
    :cond_19
    :goto_19
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->startedAt:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedAt:J

    sub-long/2addr v4, v6

    add-long/2addr v2, v4

    iput-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->startedAt:J

    .line 2945
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveMode()Z

    move-result v0

    if-eqz v0, :cond_76

    .line 2947
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 2948
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->keepStr:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pauseStr:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 2950
    :try_start_36
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I

    move-result v0

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v1, 0x50

    if-le v0, v1, :cond_53

    .line 2951
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    const/4 v1, 0x0

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->seekTo(I)V

    .line 2953
    :cond_53
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->start()V

    .line 2954
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 2955
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z
    :try_end_5e
    .catch Ljava/lang/Throwable; {:try_start_36 .. :try_end_5e} :catch_72

    .line 2959
    :goto_5e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaStartedAt:J

    .line 2960
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    .line 2961
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 2962
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_a

    .line 2956
    :catch_72
    move-exception v0

    .line 2957
    iput-boolean v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    goto :goto_5e

    .line 2965
    :cond_76
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resync(I)V

    goto :goto_a

    .line 2941
    :catch_80
    move-exception v0

    goto :goto_19
.end method

.method resync(I)V
    .registers 10

    .prologue
    const/4 v7, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 2652
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    if-nez v1, :cond_c

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-nez v1, :cond_d

    .line 2678
    :cond_c
    :goto_c
    return-void

    .line 2655
    :cond_d
    iput-boolean v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    .line 2656
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rateNow:F

    .line 2658
    :try_start_11
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->pause()V

    .line 2659
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->rate(F)V

    .line 2660
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v1, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->seekTo(I)V
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_22} :catch_8c

    .line 2663
    :goto_22
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    move v1, v0

    move v4, v0

    .line 2665
    :goto_26
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_4e

    .line 2666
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

    .line 2665
    :goto_49
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    move v4, v2

    goto :goto_26

    .line 2670
    :cond_4e
    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    .line 2671
    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->switchedTo:I

    .line 2672
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v3

    .line 2673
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

    .line 2674
    invoke-virtual {v6, v7}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 2675
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 2676
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u041f\u043e\u0434\u0433\u043e\u0442\u0432\u044f\u043c \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430 \u043e\u0442\u0442\u0443\u043a\u2026"

    const-string v2, "Preparing the program from here\u2026"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 2677
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_c

    .line 2661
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
    .line 1083
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1084
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1085
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1086
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1087
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1088
    return-void
.end method

.method rtt()I
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 1997
    .line 1998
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

    .line 1999
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v4, :cond_32

    .line 2000
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->rttMs:I

    add-int/2addr v2, v0

    .line 2001
    add-int/lit8 v0, v1, 0x1

    :goto_28
    move v1, v0

    .line 2003
    goto :goto_b

    .line 2004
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

    .line 722
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 723
    const/16 v3, 0x30

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 724
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v4, 0x4

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 725
    const v3, 0x3fd33333    # 1.65f

    invoke-virtual {p0, v0, v3, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 726
    invoke-virtual {p0, v0, v12, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 727
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v5

    .line 729
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 730
    const/16 v6, 0x10

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 731
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->name()Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x41880000    # 17.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v6, v7, v8, v9, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 732
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 733
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 734
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v1, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 735
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v7, ""

    const/high16 v8, 0x41500000    # 13.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v6, v7, v8, v9, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    .line 736
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    new-instance v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$ShowLog;

    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-direct {v7, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$ShowLog;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 737
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 738
    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 739
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 740
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v7, ""

    const/high16 v8, 0x41d00000    # 26.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v6, v7, v8, v9, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    .line 741
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 742
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 743
    const/high16 v0, 0x43c30000    # 390.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    .line 744
    const/high16 v0, 0x438d0000    # 282.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v7

    .line 745
    if-eqz v5, :cond_291

    iget-object v0, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_291

    .line 746
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeHost(Z)Landroid/view/View;

    move-result-object v0

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 750
    :cond_c5
    :goto_c5
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_df

    if-eqz v5, :cond_d3

    iget-object v0, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_df

    .line 751
    :cond_d3
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeHost(Z)Landroid/view/View;

    move-result-object v0

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 753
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

    .line 755
    :goto_ee
    new-instance v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    iget-object v9, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v9, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v8, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;-><init>(Landroid/content/Context;)V

    iput-object v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    .line 756
    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 757
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 758
    if-eqz v0, :cond_2a8

    const/high16 v0, 0x428c0000    # 70.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v0

    sub-int v0, v6, v0

    :goto_10e
    invoke-direct {v8, v11, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 759
    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v0

    iput v0, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 760
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    invoke-virtual {v3, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 761
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 762
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 763
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    new-instance v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Seek;

    invoke-direct {v5, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Seek;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->seekable(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip$Seek;)V

    .line 764
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42680000    # 58.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v0, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 765
    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 766
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {v3, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 767
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v5, ""

    const/high16 v6, 0x41480000    # 12.5f

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v0, v5, v6, v7, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    .line 768
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v6, 0x6

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 770
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 771
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 772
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

    .line 773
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

    .line 774
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 775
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

    .line 776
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

    .line 777
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v1, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 778
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v5, "\u2212"

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v8, 0x38

    invoke-static {v3, v5, v6, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v3

    .line 779
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v6, "+"

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v8, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v9, 0x38

    invoke-static {v5, v6, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v5

    .line 780
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-direct {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;)V

    invoke-static {v3, v6, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 781
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-direct {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;)V

    invoke-static {v5, v6, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 782
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 783
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42600000    # 56.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    const/high16 v6, 0x42600000    # 56.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    invoke-direct {v2, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 784
    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 785
    invoke-virtual {v0, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 786
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 787
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_274

    .line 788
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

    .line 789
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 788
    invoke-virtual {v4, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_274
    move v2, v1

    .line 791
    :goto_275
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_2dd

    .line 792
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 793
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    if-nez v1, :cond_2b1

    .line 791
    :goto_28d
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_275

    .line 747
    :cond_291
    if-eqz v5, :cond_c5

    iget-boolean v0, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    if-eqz v0, :cond_c5

    .line 748
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->picture()Landroid/view/View;

    move-result-object v0

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_c5

    :cond_2a5
    move v0, v1

    .line 753
    goto/16 :goto_ee

    .line 758
    :cond_2a8
    sub-int v0, v6, v7

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    sub-int/2addr v0, v6

    goto/16 :goto_10e

    .line 796
    :cond_2b1
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_2c8

    .line 797
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 799
    :cond_2c8
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v5, 0xa

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 800
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v1, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->renderPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    goto :goto_28d

    .line 802
    :cond_2dd
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerRow()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v2, 0xe

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 803
    return-void
.end method

.method saveYt()V
    .registers 9

    .prologue
    const/16 v7, 0x20

    const/16 v6, 0xa

    const/16 v5, 0x9

    .line 1359
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1360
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

    .line 1361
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

    .line 1363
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

    .line 1364
    return-void
.end method

.method seek(F)V
    .registers 4

    .prologue
    .line 2923
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-nez v0, :cond_9

    .line 2932
    :cond_8
    :goto_8
    return-void

    .line 2927
    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->duration()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int v0, v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    .line 2928
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->seekTo(I)V
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_1b} :catch_1f

    .line 2931
    :goto_1b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->headNow()V

    goto :goto_8

    .line 2929
    :catch_1f
    move-exception v0

    goto :goto_1b
.end method

.method seekEnd(F)V
    .registers 12

    .prologue
    const-wide v8, 0x408f400000000000L    # 1000.0

    .line 2897
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_15

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    if-nez v0, :cond_15

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-nez v0, :cond_19

    .line 2898
    :cond_15
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seek(F)V

    .line 2920
    :goto_18
    return-void

    .line 2901
    :cond_19
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveMode()Z

    move-result v0

    if-eqz v0, :cond_53

    .line 2903
    :try_start_1f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->duration()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int v0, v0

    .line 2904
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "\u21c6 \u043b\u0435\u043d\u0442\u0430\u0442\u0430: %.2f s \u2014 \u043f\u0430\u0434\u043e\u0432\u0435\u0442\u0435 \u0432\u043b\u0438\u0437\u0430\u0442 \u043d\u0430 \u0441\u043b\u0435\u0434\u0432\u0430\u0449\u0438\u044f \u0443\u0434\u0430\u0440"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    int-to-double v6, v0

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2905
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padsOff()V

    .line 2906
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->seekTo(I)V

    .line 2907
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaStartedAt:J

    .line 2908
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I
    :try_end_50
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_50} :catch_51

    goto :goto_18

    .line 2909
    :catch_51
    move-exception v0

    goto :goto_18

    .line 2914
    :cond_53
    :try_start_53
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->duration()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int v0, v0

    .line 2915
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "\u21c6 \u043b\u0435\u043d\u0442\u0430\u0442\u0430: %.2f s \u2014 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430 \u043e\u0442\u0442\u0430\u043c"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    int-to-double v6, v0

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2916
    const/4 v1, -0x1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    .line 2917
    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resync(I)V
    :try_end_7e
    .catch Ljava/lang/Throwable; {:try_start_53 .. :try_end_7e} :catch_7f

    goto :goto_18

    .line 2918
    :catch_7f
    move-exception v0

    goto :goto_18
.end method

.method select(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V
    .registers 3

    .prologue
    .line 1183
    if-nez p1, :cond_3

    .line 1191
    :cond_2
    :goto_2
    return-void

    .line 1186
    :cond_3
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 1187
    if-ltz v0, :cond_2

    .line 1188
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->selected:I

    .line 1189
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    goto :goto_2
.end method

.method sendGroove(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V
    .registers 8

    .prologue
    .line 292
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_1f

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-object v1, v0

    .line 293
    :goto_11
    if-eqz v1, :cond_1e

    iget-object v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->gBytes:[[B

    if-eqz v0, :cond_1e

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_22

    .line 303
    :cond_1e
    return-void

    .line 292
    :cond_1f
    const/4 v0, 0x0

    move-object v1, v0

    goto :goto_11

    .line 296
    :cond_22
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 297
    const/4 v0, 0x0

    :goto_27
    const/16 v3, 0x8

    if-ge v0, v3, :cond_1e

    .line 298
    div-int/lit8 v3, v0, 0x4

    rem-int/lit8 v4, v0, 0x4

    invoke-static {p2, v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->gFile(III)Ljava/lang/String;

    move-result-object v3

    .line 299
    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->gBytes:[[B

    aget-object v4, v4, v0

    invoke-virtual {v2, v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->has(Ljava/lang/String;[B)Z

    move-result v4

    if-nez v4, :cond_4a

    invoke-virtual {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->sending(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4a

    .line 300
    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->gBytes:[[B

    aget-object v4, v4, v0

    invoke-virtual {v2, v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->upload(Ljava/lang/String;[B)V

    .line 297
    :cond_4a
    add-int/lit8 v0, v0, 0x1

    goto :goto_27
.end method

.method sendPart(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V
    .registers 9

    .prologue
    const/4 v5, 0x2

    .line 240
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 241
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

    .line 256
    :cond_29
    :goto_29
    return-void

    .line 244
    :cond_2a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 245
    if-eqz v0, :cond_3e

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ge v0, v5, :cond_29

    .line 248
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

    .line 249
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tries:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 250
    if-eqz v0, :cond_90

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x3

    if-lt v3, v4, :cond_90

    .line 251
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_29

    .line 254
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

    .line 255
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

    .line 254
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

    .line 1112
    new-instance v1, Landroid/app/Dialog;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1113
    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->settingsDialog:Landroid/app/Dialog;

    .line 1114
    invoke-virtual {v1, v7}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1115
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1116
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

    .line 1117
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

    .line 1118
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

    .line 1119
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 1118
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1120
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

    .line 1122
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 1120
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1123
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

    .line 1126
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 1123
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1127
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v4, "Done"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1128
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Close;

    invoke-direct {v3, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Close;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1129
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/high16 v5, 0x42500000    # 52.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1130
    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1131
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1132
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1133
    if-eqz v0, :cond_120

    .line 1134
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1135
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

    .line 1138
    :cond_120
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderInfo()V

    .line 1139
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 1140
    return-void
.end method

.method showTube()V
    .registers 10

    .prologue
    const/4 v4, -0x1

    const/high16 v8, 0x42500000    # 52.0f

    const/high16 v7, 0x41400000    # 12.0f

    .line 1092
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-nez v0, :cond_a

    .line 1107
    :goto_9
    return-void

    .line 1095
    :cond_a
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const v2, 0x103000a

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 1096
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1097
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->attach(Landroid/view/ViewGroup;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1098
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u2715"

    const/high16 v4, -0x67000000

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v6, 0x34

    invoke-static {v2, v3, v4, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    .line 1099
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Close;

    invoke-direct {v3, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Close;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1100
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    const v6, 0x800035

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1101
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1102
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 1103
    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1104
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1105
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeBack;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeBack;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1106
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto :goto_9
.end method

.method source(I)V
    .registers 4

    .prologue
    .line 1194
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "music_src"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1195
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1196
    return-void
.end method

.method sourceRow(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .registers 12

    .prologue
    .line 578
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    .line 579
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 580
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_15e

    const v1, -0x10bbbc

    .line 581
    :goto_1b
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 582
    const/16 v2, 0x10

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 583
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

    .line 584
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v5, v2

    .line 585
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

    .line 587
    const/4 v1, 0x1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 588
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;

    invoke-direct {v1, p0, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 589
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 590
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

    .line 591
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 592
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/high16 v5, 0x41700000    # 15.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v7, 0x1

    invoke-static {v1, p2, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 593
    const/4 v5, 0x2

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 594
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 595
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 596
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_16d

    const/4 v1, 0x1

    :goto_c4
    invoke-virtual {p0, p1, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stateOf(Landroid/net/Uri;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Z)[Ljava/lang/String;

    move-result-object v0

    .line 597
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

    .line 598
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 599
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 600
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 601
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 602
    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 603
    invoke-virtual {v4, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 604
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

    .line 605
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;

    invoke-direct {v1, p0, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 606
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 607
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_15d

    .line 608
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\u22ef"

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v0, v1, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 609
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$More;

    invoke-direct {v1, p0, p3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$More;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 610
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42400000    # 48.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    const/high16 v3, 0x42400000    # 48.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 611
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 612
    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 614
    :cond_15d
    return-object v4

    .line 580
    :cond_15e
    const v1, -0x1fb430

    goto/16 :goto_1b

    .line 586
    :cond_163
    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v2, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    goto/16 :goto_62

    .line 596
    :cond_16d
    const/4 v1, 0x0

    goto/16 :goto_c4

    .line 604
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

    .line 807
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 808
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 809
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

    .line 810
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

    .line 811
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 812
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

    .line 813
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, ""

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v2, v3, v10, v4, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerText:Landroid/widget/TextView;

    .line 814
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerText:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 815
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v11, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 816
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "\u2212"

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v1, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    .line 817
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "+"

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v6, 0x30

    invoke-static {v2, v3, v4, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    .line 818
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Speaker;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Speaker;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    const/4 v4, -0x1

    invoke-static {v1, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 819
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Speaker;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Speaker;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    const/4 v4, 0x1

    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 820
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 821
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 822
    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 823
    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 824
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderSpeaker()V

    .line 825
    return-object v0
.end method

.method speakerStep(I)V
    .registers 7

    .prologue
    .line 839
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

    .line 840
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "bt_speaker_ms"

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->speakerMs:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 841
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderSpeaker()V

    .line 842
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

    .line 843
    return-void
.end method

.method started()V
    .registers 9

    .prologue
    const/4 v7, 0x1

    const/4 v2, 0x0

    .line 2041
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padStartAt:J

    .line 2042
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    .line 2043
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 2044
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 2045
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    .line 2046
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2047
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 2048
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

    .line 2049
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

    .line 2050
    if-le v1, v7, :cond_68

    int-to-float v1, v1

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 2051
    :goto_5b
    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    if-lez v5, :cond_65

    .line 2052
    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 2054
    :cond_65
    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    goto :goto_23

    :cond_68
    move v1, v2

    .line 2050
    goto :goto_5b

    .line 2056
    :cond_6a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;

    invoke-direct {v1, p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Ramp;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v4, 0xfa

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2057
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7f

    .line 2084
    :goto_7e
    return-void

    .line 2060
    :cond_7f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->open(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 2061
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->surfaceChanged()V

    .line 2062
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveMode()Z

    move-result v0

    if-eqz v0, :cond_113

    .line 2063
    iput-boolean v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    .line 2064
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveOn:Z

    .line 2065
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->groovePending:Z

    .line 2066
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveGen:I

    .line 2067
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->keepStr:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 2068
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_af
    :goto_af
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_cf

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2069
    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    if-le v4, v7, :cond_af

    .line 2070
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->keepStr:Ljava/util/HashMap;

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->rampTo:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4, v5, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_af

    .line 2073
    :cond_cf
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 2074
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\ud83e\udd41 \u0442\u0430\u043a\u0442: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->groove:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->describe()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2075
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_fb
    :goto_fb
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_113

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2076
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v7, :cond_fb

    .line 2077
    invoke-virtual {p0, v0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sendGroove(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    goto :goto_fb

    .line 2081
    :cond_113
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seenStarts:I

    .line 2082
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;

    invoke-direct {v1, p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v2, 0x14

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2083
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    goto/16 :goto_7e
.end method

.method stateOf(Landroid/net/Uri;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Z)[Ljava/lang/String;
    .registers 13

    .prologue
    const/4 v5, 0x2

    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 619
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    invoke-virtual {p1, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    if-nez p2, :cond_22

    .line 620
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

    .line 635
    :goto_21
    return-object v0

    .line 622
    :cond_22
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-ne v0, p2, :cond_6f

    .line 623
    new-array v1, v5, [Ljava/lang/String;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    if-eqz v0, :cond_40

    const-string v0, "\u0437\u0430\u0440\u0435\u0436\u0434\u0430\u043c \u0437\u0430 \u0443\u0447\u0435\u043d\u0435\u2026"

    const-string v2, "loading to learn\u2026"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 624
    :goto_34
    aput-object v0, v1, v7

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v8

    move-object v0, v1

    .line 623
    goto :goto_21

    .line 624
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

    .line 626
    :cond_6f
    iget-boolean v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    if-eqz v0, :cond_88

    .line 627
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

    .line 629
    :cond_88
    iget-object v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-nez v0, :cond_b0

    .line 630
    new-array v1, v5, [Ljava/lang/String;

    iget-boolean v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->learnFail:Z

    if-eqz v0, :cond_a7

    const-string v0, "\u043d\u0435 \u0441\u0435 \u0447\u0443 \u2014 \u22ef \u2192 \u201e\u041a\u0430\u0440\u0442\u0430 \u043e\u0442 \u0444\u0430\u0439\u043b\u201c"

    const-string v2, "not heard \u2014 \u22ef \u2192 \u201cMap from a file\u201d"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 631
    :goto_9a
    aput-object v0, v1, v7

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v8

    move-object v0, v1

    .line 630
    goto/16 :goto_21

    .line 631
    :cond_a7
    const-string v0, "\u0449\u0435 \u0433\u043e \u043d\u0430\u0443\u0447\u0430"

    const-string v2, "will be learned"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_9a

    .line 633
    :cond_b0
    iget-object v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v0

    div-int/lit16 v2, v0, 0x3e8

    .line 634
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

    .line 635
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

    .line 636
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

    .line 635
    goto/16 :goto_21

    .line 634
    :cond_135
    const-string v0, ""

    goto :goto_e5

    .line 636
    :cond_138
    const-string v0, ""

    goto :goto_120
.end method

.method stopped()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 2987
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 2988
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

    .line 2989
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x1

    if-le v1, v3, :cond_11

    .line 2990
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

    .line 2993
    :cond_5b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2994
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->releasePlayers()V

    .line 2995
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->closeFull()V

    .line 2996
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    .line 2997
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    .line 2998
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->switchedTo:I

    .line 2999
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padNs:J

    .line 3000
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->aligning:Z

    .line 3001
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    .line 3002
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mapDelta:I

    .line 3003
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lags:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 3004
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncState:I

    .line 3005
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveOn:Z

    .line 3006
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->groovePending:Z

    .line 3007
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveGen:I

    .line 3008
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->keepStr:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 3009
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_9f

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->hear:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;

    if-eqz v0, :cond_9f

    .line 3010
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->listen(Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck;)V

    .line 3012
    :cond_9f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ba

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 3013
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iput-boolean v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->quietStat:Z

    goto :goto_a7

    .line 3015
    :cond_ba
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    .line 3016
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 3017
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 3018
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rateNow:F

    .line 3019
    return-void
.end method

.method store(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V
    .registers 16

    .prologue
    const/4 v7, 0x0

    .line 1537
    iget v6, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    .line 1538
    new-array v3, v6, [F

    .line 1539
    new-array v4, v6, [F

    .line 1540
    new-array v5, v6, [F

    move v1, v7

    .line 1541
    :goto_a
    if-ge v1, v6, :cond_3b

    .line 1542
    iget-object v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->loudRms:[F

    aget v0, v0, v1

    float-to-double v8, v0

    .line 1543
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

    .line 1544
    iget-object v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->rhythm:[F

    aget v0, v0, v1

    aput v0, v4, v1

    .line 1545
    iget-object v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    if-eqz v0, :cond_38

    iget-object v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    aget v0, v0, v1

    :goto_2f
    aput v0, v5, v1

    .line 1541
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_a

    .line 1543
    :cond_35
    const/high16 v0, -0x3d380000    # -100.0f

    goto :goto_1f

    .line 1545
    :cond_38
    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_2f

    .line 1548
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

    .line 1549
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_74

    .line 1550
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

    .line 1551
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1552
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_74
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_74} :catch_7d

    .line 1557
    :cond_74
    :goto_74
    invoke-static {v3, v4, v5, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->analyse([F[F[FI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    move-result-object v0

    iput-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    .line 1558
    iput-boolean v7, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    .line 1559
    return-void

    .line 1554
    :catch_7d
    move-exception v0

    .line 1555
    const-string v1, "BluetensMusic.store"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_74
.end method

.method surfaceChanged()V
    .registers 3

    .prologue
    .line 2087
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_14

    .line 2088
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->current()Landroid/view/Surface;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->surface(Landroid/view/Surface;)V

    .line 2089
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fitAll()V

    .line 2091
    :cond_14
    return-void
.end method

.method syncChange(I)V
    .registers 2

    .prologue
    .line 3022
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

    .line 941
    new-instance v1, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 942
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 943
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

    .line 944
    invoke-virtual {v1, v7}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 945
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_60

    .line 946
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->thumbs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 947
    if-eqz v0, :cond_4a

    .line 948
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_41
    move-object v0, v1

    .line 963
    :goto_42
    return-object v0

    .line 943
    :cond_43
    const/16 v0, 0x33

    invoke-static {v6, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v0

    goto :goto_1f

    .line 950
    :cond_4a
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 951
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;

    invoke-direct {v2, p0, p1, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Landroid/widget/ImageView;)V

    const-string v3, "xems-yt-thumb"

    invoke-direct {v0, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 952
    invoke-virtual {v0, v7}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 953
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_41

    .line 957
    :cond_60
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 958
    const/16 v0, 0x33

    invoke-static {v6, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v0

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v0, v2, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 959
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

    .line 961
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 962
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v1

    .line 963
    goto :goto_42

    .line 959
    :cond_b3
    const-string v0, "\u266a"

    goto :goto_87
.end method

.method thumbed(Ljava/lang/String;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .registers 5

    .prologue
    .line 993
    if-nez p3, :cond_3

    .line 1000
    :cond_2
    :goto_2
    return-void

    .line 996
    :cond_3
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->thumbs:Ljava/util/Map;

    invoke-interface {v0, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 997
    invoke-virtual {p2}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 998
    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_2
.end method

.method titled(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 1403
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_7

    .line 1419
    :cond_6
    :goto_6
    return-void

    .line 1406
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

    .line 1407
    const/4 v2, 0x0

    aget-object v2, v0, v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 1408
    const/4 v2, 0x1

    aput-object p2, v0, v2

    goto :goto_d

    .line 1411
    :cond_26
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1412
    if-eqz v0, :cond_3a

    .line 1413
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 1415
    :cond_3a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->saveYt()V

    .line 1416
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-nez v0, :cond_6

    .line 1417
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    goto :goto_6
.end method

.method toggle(Landroid/net/Uri;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 1612
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_b

    .line 1628
    :cond_a
    :goto_a
    return-void

    .line 1615
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_34

    .line 1616
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_2f

    .line 1617
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u0414\u043e 10 \u0437\u0430\u043f\u0438\u0441\u0430 \u0432 \u043f\u043b\u0435\u0439\u043b\u0438\u0441\u0442\u0430."

    const-string v2, "Up to 10 items."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1618
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_a

    .line 1621
    :cond_2f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1623
    :cond_34
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1624
    if-eqz v0, :cond_44

    .line 1625
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 1627
    :cond_44
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_a
.end method

.method totalMs()J
    .registers 6

    .prologue
    .line 359
    const-wide/16 v0, 0x0

    .line 360
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v2, :cond_24

    .line 361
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

    .line 362
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    int-to-long v0, v0

    add-long/2addr v0, v2

    move-wide v2, v0

    .line 363
    goto :goto_d

    .line 364
    :cond_21
    const-wide/16 v0, 0xbb8

    add-long/2addr v0, v2

    .line 366
    :cond_24
    return-wide v0
.end method

.method tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;
    .registers 5

    .prologue
    .line 310
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-nez v0, :cond_16

    .line 311
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeEvents;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeEvents;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-direct {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;-><init>(Landroid/app/Activity;Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;Landroid/content/SharedPreferences;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    .line 313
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

    .line 910
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 911
    const/high16 v1, -0x1000000

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2, v4, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 912
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->attach(Landroid/view/ViewGroup;Landroid/view/ViewGroup$LayoutParams;)V

    .line 914
    if-eqz p1, :cond_64

    .line 915
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "\u26f6"

    const/high16 v3, -0x67000000

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v1, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    .line 916
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 917
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    const v5, 0x800035

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 918
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 919
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 920
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 922
    :cond_64
    return-object v0
.end method

.method uploadLeft()I
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 423
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveMode()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 425
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->gBytes:[[B

    array-length v4, v3

    move v2, v1

    move v0, v1

    :goto_14
    if-ge v2, v4, :cond_35

    aget-object v1, v3, v2

    .line 426
    array-length v1, v1

    add-int/2addr v0, v1

    .line 425
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_14

    .line 430
    :cond_1e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_36

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->bytes:[B

    array-length v0, v0

    :cond_35
    :goto_35
    return v0

    :cond_36
    move v0, v1

    goto :goto_35
.end method

.method view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;
    .registers 11

    .prologue
    .line 1266
    if-eqz p1, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_a

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-nez v0, :cond_c

    .line 1267
    :cond_a
    const/4 v0, 0x0

    .line 1297
    :goto_b
    return-object v0

    .line 1269
    :cond_c
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveMode()Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->gView:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    if-eqz v0, :cond_19

    .line 1270
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->gView:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    goto :goto_b

    .line 1272
    :cond_19
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 1273
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;-><init>()V

    .line 1274
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v0

    iput v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    .line 1275
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_32
    :goto_32
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_aa

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 1276
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    if-ne v1, v3, :cond_32

    .line 1279
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4a
    :goto_4a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_82

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 1280
    iget v6, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v7, 0x4

    if-eq v6, v7, :cond_4a

    .line 1283
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    invoke-direct {v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;-><init>()V

    .line 1284
    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->fromMs:I

    iget v8, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    add-int/2addr v7, v8

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v8, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    sub-int/2addr v7, v8

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    .line 1285
    iget v7, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    .line 1286
    iget v7, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    .line 1287
    iget v7, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    .line 1288
    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    iput v1, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    .line 1289
    iget-object v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4a

    .line 1291
    :cond_82
    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    add-int/2addr v1, v5

    iput v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    .line 1292
    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    add-int/2addr v1, v5

    iput v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    .line 1293
    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    add-int/2addr v1, v5

    iput v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    .line 1294
    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->coarse:I

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->coarse:I

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->coarse:I

    goto :goto_32

    .line 1296
    :cond_aa
    iget v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    if-lez v0, :cond_c5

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

    :goto_c0
    iput v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->perMinute:I

    move-object v0, v2

    .line 1297
    goto/16 :goto_b

    .line 1296
    :cond_c5
    const/4 v0, 0x0

    goto :goto_c0
.end method

.method watch()V
    .registers 15

    .prologue
    .line 2107
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_7

    .line 2257
    :goto_6
    return-void

    .line 2110
    :cond_7
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveMode()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 2111
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->grooveWatch()V

    goto :goto_6

    .line 2114
    :cond_11
    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 2115
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->primary()Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    move-result-object v1

    .line 2117
    if-eqz v1, :cond_88

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->aligning:Z

    if-eqz v0, :cond_88

    iget v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->starts:I

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seenStarts:I

    if-eq v0, v2, :cond_88

    iget-wide v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->startedNs:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-eqz v0, :cond_88

    .line 2118
    iget v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->starts:I

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seenStarts:I

    .line 2119
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->aligning:Z

    .line 2120
    iget-wide v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->startedNs:J

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rtt()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-long v6, v0

    const-wide/32 v8, 0xf4240

    mul-long/2addr v6, v8

    sub-long/2addr v4, v6

    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padNs:J

    .line 2121
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->alignFrom:I

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->segFrom:I

    .line 2122
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->alignSongStart:I

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->segSongStart:I

    .line 2123
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->reset()V

    .line 2124
    iget v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->statSeq:I

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockSeq:I

    .line 2125
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockWarned:Z

    .line 2126
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "\u23f1 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430 \u0442\u0440\u044a\u0433\u043d\u0430: %.2f s \u043e\u0442 \u0437\u0430\u043f\u0438\u0441\u0430 \u043f\u0440\u0438 %d ms \u0432 \u043d\u0435\u044f (rtt %d)"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    iget v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->segFrom:I

    int-to-double v6, v6

    const-wide v8, 0x408f400000000000L    # 1000.0

    div-double/2addr v6, v8

    .line 2127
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

    .line 2126
    invoke-static {v0, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2129
    :cond_88
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_e8

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->aligning:Z

    if-nez v0, :cond_e8

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    if-eqz v0, :cond_e8

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    if-nez v0, :cond_e8

    .line 2131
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

    .line 2132
    const/16 v2, 0x19

    if-gt v0, v2, :cond_e8

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->ready()Z

    move-result v0

    if-eqz v0, :cond_e8

    .line 2133
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    .line 2135
    :try_start_c2
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I

    move-result v0

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->segFrom:I

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v2, 0x3c

    if-le v0, v2, :cond_da

    .line 2136
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->segFrom:I

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->seekTo(I)V

    .line 2138
    :cond_da
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->start()V

    .line 2139
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaStartedAt:J

    .line 2140
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z
    :try_end_e8
    .catch Ljava/lang/Throwable; {:try_start_c2 .. :try_end_e8} :catch_1a6

    .line 2147
    :cond_e8
    :goto_e8
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    instance-of v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-eqz v0, :cond_11b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_11b

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    if-nez v0, :cond_11b

    .line 2148
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-wide v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->playAsked:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x5dc

    cmp-long v0, v4, v6

    if-gez v0, :cond_1ae

    const/4 v0, 0x1

    .line 2149
    :goto_106
    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v2, :cond_1b1

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    const/4 v4, 0x3

    if-ne v2, v4, :cond_1b1

    if-nez v0, :cond_1b1

    .line 2150
    const-string v0, "\u25b6 \u043f\u0443\u0441\u043d\u0430\u0442\u043e \u0432 YouTube \u2014 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430 \u043f\u0440\u043e\u0434\u044a\u043b\u0436\u0430\u0432\u0430 \u043e\u0442\u0442\u0430\u043c"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2151
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resume()V

    .line 2162
    :cond_11b
    :goto_11b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_1e1

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v0, :cond_1e1

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v0, :cond_1e1

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    if-nez v0, :cond_1e1

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    if-nez v0, :cond_1e1

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->playing()Z

    move-result v0

    if-eqz v0, :cond_1e1

    const/4 v0, 0x1

    move v2, v0

    .line 2163
    :goto_139
    if-nez v2, :cond_13e

    .line 2164
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    .line 2166
    :cond_13e
    if-eqz v2, :cond_40b

    .line 2167
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padSongMs()I

    move-result v4

    .line 2168
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardMs()I

    move-result v5

    .line 2169
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 2170
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    if-ltz v0, :cond_1e5

    iget-wide v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ourSeekAt:J

    sub-long v8, v6, v8

    const-wide/16 v10, 0x320

    cmp-long v0, v8, v10

    if-lez v0, :cond_1e5

    iget-wide v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaStartedAt:J

    sub-long v8, v6, v8

    const-wide/16 v10, 0x5dc

    cmp-long v0, v8, v10

    if-lez v0, :cond_1e5

    .line 2171
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    int-to-float v0, v0

    iget-wide v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeardAt:J

    sub-long v8, v6, v8

    long-to-float v8, v8

    iget v9, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rateNow:F

    mul-float/2addr v8, v9

    add-float/2addr v0, v8

    .line 2172
    int-to-float v8, v5

    sub-float v0, v8, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v8, 0x43e10000    # 450.0f

    cmpl-float v0, v0, v8

    if-lez v0, :cond_1e5

    .line 2173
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

    .line 2174
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    .line 2175
    const/4 v0, 0x0

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resync(I)V

    goto/16 :goto_6

    .line 2141
    :catch_1a6
    move-exception v0

    .line 2142
    const-string v2, "BluetensMusic.start"

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_e8

    .line 2148
    :cond_1ae
    const/4 v0, 0x0

    goto/16 :goto_106

    .line 2152
    :cond_1b1
    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v2, :cond_1dc

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v2, :cond_1dc

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    if-nez v2, :cond_1dc

    if-nez v0, :cond_1dc

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1dc

    .line 2153
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeStopTicks:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeStopTicks:I

    const/4 v2, 0x3

    if-lt v0, v2, :cond_11b

    .line 2154
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeStopTicks:I

    .line 2155
    const-string v0, "\u23f8 \u043f\u0430\u0443\u0437\u0430 \u0432 YouTube \u2014 \u043f\u0430\u0434\u043e\u0432\u0435\u0442\u0435 \u0441\u043f\u0438\u0440\u0430\u0442"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2156
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pause()V

    goto/16 :goto_11b

    .line 2159
    :cond_1dc
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeStopTicks:I

    goto/16 :goto_11b

    .line 2162
    :cond_1e1
    const/4 v0, 0x0

    move v2, v0

    goto/16 :goto_139

    .line 2179
    :cond_1e5
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:I

    .line 2180
    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeardAt:J

    .line 2181
    invoke-virtual {p0, v1, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->checkClock(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    .line 2182
    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->checkSound(I)V

    .line 2183
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mapDelta:I

    add-int/2addr v0, v5

    sub-int v1, v0, v4

    .line 2184
    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncErr:I

    .line 2185
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v6, 0x28

    if-gt v0, v6, :cond_309

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->samples:I

    const/4 v6, 0x6

    if-lt v0, v6, :cond_309

    const/4 v0, 0x1

    :goto_206
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncState:I

    .line 2186
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v6, 0x5dc

    if-le v0, v6, :cond_317

    .line 2187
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

    .line 2188
    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    aput-object v9, v7, v8

    .line 2187
    invoke-static {v0, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2189
    const/4 v0, 0x0

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resync(I)V

    .line 2205
    :cond_23b
    :goto_23b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 2206
    iget-wide v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastNote:J

    sub-long v8, v6, v8

    const-wide/16 v10, 0x7d0

    cmp-long v0, v8, v10

    if-ltz v0, :cond_2c6

    .line 2207
    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastNote:J

    .line 2208
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v7, "\u266a \u0437\u0432\u0443\u043a %.2f s \u00b7 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430 %.2f s \u00b7 \u0440\u0430\u0437\u043b\u0438\u043a\u0430 %+d ms \u00b7 \u0441\u043a\u043e\u0440\u043e\u0441\u0442 %.3f \u00b7 rtt %d \u00b7 \u0437\u0432\u0443\u043a %d \u00b7 \u0447\u0430\u0441\u043e\u0432\u043d\u0438\u043a \u043d\u0430 \u043f\u0430\u0434\u0430 \u00b1%d ms (%d \u043e\u0442\u0433.) \u00b7 \u043a\u0430\u0440\u0442\u0430 %+d ms"

    const/16 v0, 0x9

    new-array v8, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    int-to-double v10, v5

    const-wide v12, 0x408f400000000000L    # 1000.0

    div-double/2addr v10, v12

    .line 2210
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

    .line 2211
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->samples:I

    if-lez v0, :cond_399

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padClock:Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSyncCheck$Clock;->widthMs()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    :goto_2a4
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

    .line 2208
    invoke-static {v6, v7, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2214
    :cond_2c6
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_39c

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    move-object v1, v0

    .line 2215
    :goto_2db
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    add-int/lit8 v5, v0, 0x1

    .line 2216
    if-eqz v1, :cond_40b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_40b

    .line 2217
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2f1
    :goto_2f1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3a0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2218
    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v7, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v7, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v7, :cond_2f1

    .line 2219
    invoke-virtual {p0, v0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sendPart(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    goto :goto_2f1

    .line 2185
    :cond_309
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v6, 0x28

    if-le v0, v6, :cond_314

    const/4 v0, 0x2

    goto/16 :goto_206

    :cond_314
    const/4 v0, 0x0

    goto/16 :goto_206

    .line 2190
    :cond_317
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v6, 0x12c

    if-le v0, v6, :cond_348

    .line 2192
    :try_start_31f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ourSeekAt:J

    .line 2193
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I

    move-result v6

    sub-int/2addr v6, v1

    invoke-virtual {v0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->seekTo(I)V
    :try_end_331
    .catch Ljava/lang/Throwable; {:try_start_31f .. :try_end_331} :catch_4bc

    .line 2196
    :goto_331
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

    goto/16 :goto_23b

    .line 2198
    :cond_348
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->correcting:Z

    if-eqz v0, :cond_376

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v6, 0x6

    if-le v0, v6, :cond_374

    const/4 v0, 0x1

    :goto_354
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->correcting:Z

    .line 2199
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->correcting:Z

    if-nez v0, :cond_382

    const/high16 v0, 0x3f800000    # 1.0f

    .line 2200
    :goto_35c
    iget v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rateNow:F

    sub-float v6, v0, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v7, 0x3b83126f    # 0.004f

    cmpl-float v6, v6, v7

    if-lez v6, :cond_23b

    .line 2201
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rateNow:F

    .line 2202
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v6, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->rate(F)V

    goto/16 :goto_23b

    .line 2198
    :cond_374
    const/4 v0, 0x0

    goto :goto_354

    :cond_376
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v6, 0xf

    if-le v0, v6, :cond_380

    const/4 v0, 0x1

    goto :goto_354

    :cond_380
    const/4 v0, 0x0

    goto :goto_354

    .line 2199
    :cond_382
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

    goto :goto_35c

    .line 2211
    :cond_399
    const/4 v0, -0x1

    goto/16 :goto_2a4

    .line 2214
    :cond_39c
    const/4 v0, 0x0

    move-object v1, v0

    goto/16 :goto_2db

    .line 2222
    :cond_3a0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 2223
    iget v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    iget v7, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    if-ne v6, v7, :cond_40b

    iget v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->switchedTo:I

    if-eq v6, v5, :cond_40b

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextReady(I)Z

    move-result v6

    if-eqz v6, :cond_40b

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->toMs:I

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    sub-int/2addr v1, v6

    .line 2224
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rtt()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    sub-int/2addr v1, v6

    if-lt v4, v1, :cond_40b

    .line 2225
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->switchedTo:I

    .line 2226
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->seg:I

    .line 2227
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->fromMs:I

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    invoke-virtual {p0, v1, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->expect(II)V

    .line 2228
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mediaDue:Z

    .line 2229
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3e0
    :goto_3e0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2230
    iget-object v5, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v5, :cond_3e0

    iget-object v5, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_3e0

    .line 2231
    iget-object v5, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-virtual {v5, v6, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->play(Ljava/lang/String;I)V

    goto :goto_3e0

    .line 2237
    :cond_40b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_413
    :goto_413
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_453

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2238
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v1, :cond_413

    .line 2239
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 2240
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    if-eqz v1, :cond_451

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_43f
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v5, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_413

    :cond_451
    const/4 v1, 0x0

    goto :goto_43f

    .line 2243
    :cond_453
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    if-eqz v0, :cond_465

    .line 2244
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_481

    .line 2245
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pausedPos:I

    const/4 v2, 0x0

    const/high16 v4, -0x80000000

    invoke-virtual {v0, v1, v2, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->frame(IZI)V

    .line 2252
    :cond_465
    :goto_465
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->headNow()V

    .line 2253
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderClock()V

    .line 2254
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderSync()V

    .line 2255
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->renderFull()V

    .line 2256
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;

    invoke-direct {v1, p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_6

    .line 2246
    :cond_481
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resyncing:Z

    if-nez v0, :cond_491

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->aligning:Z

    if-nez v0, :cond_491

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padNs:J

    const-wide/16 v4, 0x0

    cmp-long v0, v0, v4

    if-nez v0, :cond_4a0

    .line 2247
    :cond_491
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->now()I

    move-result v1

    const/4 v2, 0x0

    const/high16 v4, -0x80000000

    invoke-virtual {v0, v1, v2, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->frame(IZI)V

    goto :goto_465

    .line 2249
    :cond_4a0
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pulse:Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padSongMs()I

    move-result v4

    const/4 v5, 0x1

    if-eqz v2, :cond_4b9

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardMs()I

    move-result v0

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->mapDelta:I

    add-int/2addr v0, v2

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padSongMs()I

    move-result v2

    sub-int/2addr v0, v2

    :goto_4b5
    invoke-virtual {v1, v4, v5, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensPulseView;->frame(IZI)V

    goto :goto_465

    :cond_4b9
    const/high16 v0, -0x80000000

    goto :goto_4b5

    .line 2194
    :catch_4bc
    move-exception v0

    goto/16 :goto_331
.end method

.method ytAdd()V
    .registers 6

    .prologue
    const/4 v2, 0x0

    .line 1303
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_c

    .line 1326
    :cond_b
    :goto_b
    return-void

    .line 1306
    :cond_c
    const-string v1, ""

    .line 1308
    :try_start_e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "clipboard"

    invoke-virtual {v0, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1309
    if-eqz v0, :cond_5c

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    .line 1310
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

    .line 1311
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

    .line 1315
    :goto_48
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->idOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1316
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_61

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->hasYt(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_61

    .line 1317
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytAdded(Ljava/lang/String;)V

    goto :goto_b

    :cond_5c
    move-object v0, v2

    .line 1309
    goto :goto_20

    .line 1313
    :catch_5e
    move-exception v0

    move-object v0, v1

    goto :goto_48

    .line 1320
    :cond_61
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1321
    const-string v1, "https://youtu.be/\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1322
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1323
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

    .line 1324
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtTyped;

    invoke-direct {v4, p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtTyped;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/widget/EditText;)V

    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043a\u0430\u0437"

    const-string v3, "Cancel"

    .line 1325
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

    .line 1338
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xb

    if-eq v0, v1, :cond_1c

    .line 1339
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u0422\u043e\u0432\u0430 \u043d\u0435 \u0435 \u043b\u0438\u043d\u043a \u043a\u044a\u043c \u043a\u043b\u0438\u043f \u0432 YouTube."

    const-string v2, "That is not a YouTube clip link."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1340
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1356
    :goto_1b
    return-void

    .line 1343
    :cond_1c
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->hasYt(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_45

    .line 1344
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    aput-object p1, v1, v3

    const-string v2, ""

    aput-object v2, v1, v4

    invoke-interface {v0, v3, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1345
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->saveYt()V

    .line 1346
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Title;

    invoke-direct {v1, p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Title;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V

    const-string v2, "xems-yt-title"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1347
    invoke-virtual {v0, v4}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1348
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1350
    :cond_45
    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1351
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_60

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0xa

    if-ge v1, v2, :cond_60

    .line 1352
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1354
    :cond_60
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1355
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_1b
.end method

.method ytForget(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 1367
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_b

    .line 1378
    :cond_a
    :goto_a
    return-void

    .line 1370
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_14
    if-ltz v1, :cond_30

    .line 1371
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 1372
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1370
    :cond_2c
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_14

    .line 1375
    :cond_30
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->saveYt()V

    .line 1376
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1377
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_a
.end method

.method ytName(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v3, 0x1

    .line 1422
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

    .line 1423
    const/4 v2, 0x0

    aget-object v2, v0, v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    aget-object v2, v0, v3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_7

    .line 1424
    aget-object v0, v0, v3

    .line 1427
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
