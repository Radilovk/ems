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
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Log;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShowTube;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$CopyLog;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Retry;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Close;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeBack;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Sync;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Feel;,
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
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveStart;,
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

.field static final PART_MS:I = 0x7530

.field static final PLAN_AHEAD_MS:I = 0xfa

.field static final PREFETCH:I = 0x2

.field static final PRE_MS:I = 0x12c

.field static final RAMP_SHARE:F = 0.7f

.field static final RESUME:Ljava/lang/String; = "XMRS"

.field static final STR_EVERY_MS:I = 0x190

.field static final SYNC_MAX_MS:I = 0x258

.field static final SYNC_STEP_MS:I = 0x14

.field static final TAIL_MS:I = 0xbb8

.field static final TAIL_NEXT_MS:I = 0x4e20

.field static final TAIL_PART_MS:I = 0x1f40

.field static final TRIM_MAX_MS:I = 0x12c

.field static final TRIM_STEP_MS:I = 0xa

.field static final UPLOAD_BPS:I = 0x2bc

.field static localLatency:I


# instance fields
.field final app:Landroid/content/Context;

.field final armed:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field autoPaused:Z

.field buildToken:I

.field building:Z

.field chained:Z

.field clockSrc:Ljava/lang/String;

.field clockText:Landroid/widget/TextView;

.field cut:Z

.field feel:I

.field lastHeard:D

.field lastHeardAt:J

.field lastNote:J

.field lastStartAt:J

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

.field liveLevel:I

.field final main:Landroid/os/Handler;

.field final maps:Ljava/io/File;

.field final maxOf:Ljava/util/Map;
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

.field missed:I

.field nextPhrase:I

.field nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

.field nextStartAt:J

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

.field pendingStart:Z

.field planSong:I

.field planTok:I

.field player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

.field playing:Z

.field final prefs:Landroid/content/SharedPreferences;

.field prep:Landroid/widget/TextView;

.field reading:Landroid/net/Uri;

.field readyRow:Landroid/widget/LinearLayout;

.field resumeArmed:Z

.field resuming:Z

.field selected:I

.field final sentAt:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final sentOf:Ljava/util/Map;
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

.field settingsDialog:Landroid/app/Dialog;

.field signature:Ljava/lang/String;

.field song:I

.field starts:I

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
    .line 1779
    const/4 v0, -0x1

    sput v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->localLatency:I

    return-void
.end method

.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;)V
    .registers 12

    .prologue
    const/4 v9, 0x2

    const/4 v3, -0x1

    const/4 v8, 0x1

    const/4 v2, 0x0

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    .line 119
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    .line 121
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    .line 122
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    .line 123
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    .line 124
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    .line 129
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    .line 130
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    .line 132
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    .line 133
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tries:Ljava/util/Map;

    .line 146
    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingPart:I

    .line 147
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    .line 155
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pauseStr:Ljava/util/Map;

    .line 159
    iput-boolean v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    .line 171
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->thumbs:Ljava/util/Map;

    .line 1774
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maxOf:Ljava/util/Map;

    .line 1775
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sentOf:Ljava/util/Map;

    .line 1776
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sentAt:Ljava/util/Map;

    .line 1783
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPhrase:I

    .line 1785
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->armed:Ljava/util/Set;

    .line 1790
    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->planSong:I

    .line 1791
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockSrc:Ljava/lang/String;

    .line 175
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    .line 176
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    .line 177
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->prefs:Landroid/content/SharedPreferences;

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    .line 178
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v3, "xems_bluetens_maps"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    .line 179
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    .line 180
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "music_feel"

    invoke-interface {v0, v1, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    .line 181
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "groove_trim"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    .line 182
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

    :goto_d7
    if-ge v0, v3, :cond_f7

    aget-object v4, v1, v0

    .line 183
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_f4

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    const/16 v6, 0xa

    if-ge v5, v6, :cond_f4

    .line 184
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 182
    :cond_f4
    add-int/lit8 v0, v0, 0x1

    goto :goto_d7

    .line 187
    :cond_f7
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

    :goto_109
    if-ge v1, v4, :cond_136

    aget-object v0, v3, v1

    .line 188
    const-string v5, "\t"

    invoke-virtual {v0, v5, v9}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 189
    aget-object v5, v0, v2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0xb

    if-ne v5, v6, :cond_12f

    .line 190
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    new-array v6, v9, [Ljava/lang/String;

    aget-object v7, v0, v2

    aput-object v7, v6, v2

    array-length v7, v0

    if-le v7, v8, :cond_133

    aget-object v0, v0, v8

    :goto_12a
    aput-object v0, v6, v8

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 187
    :cond_12f
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_109

    .line 190
    :cond_133
    const-string v0, ""

    goto :goto_12a

    .line 193
    :cond_136
    return-void
.end method

.method static build(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILjava/util/List;I)V
    .registers 19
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
    .line 1649
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 1650
    const/4 v10, 0x0

    .line 1652
    const/4 v1, 0x0

    move v8, v1

    :goto_8
    :try_start_8
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v8, v1, :cond_f9

    .line 1653
    move-object/from16 v0, p2

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v11, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    .line 1654
    new-instance v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    invoke-direct {v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;-><init>()V

    .line 1655
    iput v8, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    .line 1656
    const/4 v1, 0x0

    iput v1, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->fromMs:I

    .line 1657
    invoke-virtual {v11}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v1

    iput v1, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->toMs:I

    .line 1658
    const/4 v1, 0x0

    invoke-virtual {v11}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v2

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct {v3, v4, v5, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;-><init>(III)V

    move/from16 v0, p3

    invoke-static {v11, v1, v2, v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->part(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;IIILcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v1

    iput-object v1, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    .line 1659
    const/4 v1, 0x0

    new-array v1, v1, [B

    iput-object v1, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->bytes:[B

    .line 1660
    const-string v1, ""

    iput-object v1, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->file:Ljava/lang/String;

    .line 1661
    invoke-interface {v9, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1662
    move-object/from16 v0, p2

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-object v7, v0

    .line 1663
    iget-object v1, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move/from16 v0, p3

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive;->drive(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;

    move-result-object v1

    iput-object v1, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->drive:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;

    .line 1664
    iget-object v1, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    .line 1665
    new-array v3, v6, [I

    new-array v4, v6, [I

    .line 1666
    new-array v5, v6, [F

    .line 1667
    const/4 v1, 0x0

    move v2, v1

    :goto_6d
    if-ge v2, v6, :cond_95

    .line 1668
    iget-object v1, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 1669
    iget v13, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    iget-object v14, v12, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v14, v14, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    sub-int/2addr v13, v14

    iget v14, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    invoke-static {v14}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->lead(I)I

    move-result v14

    add-int/2addr v13, v14

    aput v13, v3, v2

    .line 1670
    iget v13, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    aput v13, v4, v2

    .line 1671
    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    aput v1, v5, v2

    .line 1667
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_6d

    .line 1673
    :cond_95
    iget-object v1, v11, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->beat:Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->fit(Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;

    move-result-object v1

    .line 1674
    invoke-virtual {v11}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v2

    invoke-static/range {v1 .. v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->score(Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;I[I[I[FI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;

    move-result-object v6

    .line 1675
    const/4 v2, 0x1

    move/from16 v0, p3

    if-ne v0, v2, :cond_d9

    const/4 v2, 0x1

    move v5, v2

    .line 1676
    :goto_aa
    iget-object v2, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->patKind:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-array v11, v2, [[B

    .line 1677
    const/4 v2, 0x0

    move v4, v2

    :goto_b4
    array-length v2, v11

    if-ge v4, v2, :cond_dc

    .line 1678
    iget-object v2, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->patKind:Ljava/util/List;

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    iget-object v3, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->patLevel:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-static {v2, v3, v1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->program([B[BLcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;Z)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    move-result-object v2

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->build()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ascii(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v11, v4

    .line 1677
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_b4

    .line 1675
    :cond_d9
    const/4 v2, 0x0

    move v5, v2

    goto :goto_aa

    .line 1680
    :cond_dc
    iput-object v11, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->files:[[B

    .line 1681
    invoke-static {v1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->waiting(Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;Z)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    move-result-object v1

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->build()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ascii(Ljava/lang/String;)[B

    move-result-object v1

    iput-object v1, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->waitFile:[B

    .line 1682
    iput-object v6, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->score:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;
    :try_end_ee
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_ee} :catch_f3

    .line 1652
    add-int/lit8 v1, v8, 0x1

    move v8, v1

    goto/16 :goto_8

    .line 1684
    :catch_f3
    move-exception v1

    .line 1685
    const-string v2, "BluetensMusic.build"

    invoke-static {v2, v1}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1687
    :cond_f9
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;

    move/from16 v0, p1

    invoke-direct {v2, p0, v0, v9, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Built;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILjava/util/List;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1688
    return-void
.end method

.method static file(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 205
    rem-int/lit8 v0, p0, 0x2

    if-nez v0, :cond_7

    const-string v0, "XMA"

    :goto_6
    return-object v0

    :cond_7
    const-string v0, "XMB"

    goto :goto_6
.end method

.method static hasVideo(Landroid/content/Context;Landroid/net/Uri;)Z
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 1585
    new-instance v2, Landroid/media/MediaExtractor;

    invoke-direct {v2}, Landroid/media/MediaExtractor;-><init>()V

    .line 1587
    const/4 v1, 0x0

    :try_start_7
    invoke-virtual {v2, p0, p1, v1}, Landroid/media/MediaExtractor;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V

    move v1, v0

    .line 1588
    :goto_b
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v3

    if-ge v1, v3, :cond_2d

    .line 1589
    invoke-virtual {v2, v1}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v3

    const-string v4, "mime"

    invoke-virtual {v3, v4}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1590
    if-eqz v3, :cond_2a

    const-string v4, "video/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_22} :catch_31
    .catchall {:try_start_7 .. :try_end_22} :catchall_36

    move-result v3

    if-eqz v3, :cond_2a

    .line 1591
    const/4 v0, 0x1

    .line 1596
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    .line 1598
    :goto_29
    return v0

    .line 1588
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 1596
    :cond_2d
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    goto :goto_29

    .line 1594
    :catch_31
    move-exception v1

    .line 1596
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    goto :goto_29

    :catchall_36
    move-exception v0

    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    .line 1597
    throw v0
.end method

.method static loadThumb(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Landroid/widget/ImageView;)V
    .registers 10

    .prologue
    .line 839
    const/4 v1, 0x0

    .line 840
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

    .line 842
    :try_start_21
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_85

    .line 843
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

    .line 844
    const/16 v3, 0x1770

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 845
    const/16 v3, 0x1770

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 846
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 847
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 848
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 849
    const/16 v4, 0x2000

    new-array v4, v4, [B

    .line 851
    :goto_67
    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_7f

    .line 852
    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_71
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_71} :catch_72

    goto :goto_67

    .line 858
    :catch_72
    move-exception v0

    move-object v0, v1

    .line 860
    :goto_74
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;

    invoke-direct {v2, p0, p1, p2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumbed;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 861
    return-void

    .line 854
    :cond_7f
    :try_start_7f
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 855
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 857
    :cond_85
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;
    :try_end_8c
    .catch Ljava/lang/Throwable; {:try_start_7f .. :try_end_8c} :catch_72

    move-result-object v0

    goto :goto_74
.end method

.method static nowMs()J
    .registers 4

    .prologue
    .line 2095
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    return-wide v0
.end method

.method static patFile(II)Ljava/lang/String;
    .registers 4

    .prologue
    .line 1808
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "XQ"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    rem-int/lit8 v0, p0, 0x2

    if-nez v0, :cond_1e

    const/16 v0, 0x41

    :goto_11
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1e
    const/16 v0, 0x42

    goto :goto_11
.end method

.method static readFile(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Landroid/net/Uri;)V
    .registers 6

    .prologue
    .line 1444
    const/4 v0, 0x0

    .line 1446
    :try_start_1
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    invoke-static {v1, p2}, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine;->buildEnvelope(Landroid/content/Context;Landroid/net/Uri;)Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_6} :catch_12

    move-result-object v0

    .line 1450
    :goto_7
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileRead;

    invoke-direct {v2, p0, p1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$FileRead;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1451
    return-void

    .line 1447
    :catch_12
    move-exception v1

    .line 1448
    const-string v2, "BluetensMusic.readFile"

    invoke-static {v2, v1}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_7
.end method

.method static title(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 1253
    const-string v1, ""

    .line 1255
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

    .line 1256
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 1257
    const/16 v2, 0x1770

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1258
    const/16 v2, 0x1770

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1259
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 1260
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1261
    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 1263
    :goto_37
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_4f

    .line 1264
    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_41} :catch_42

    goto :goto_37

    .line 1268
    :catch_42
    move-exception v0

    move-object v0, v1

    .line 1270
    :goto_44
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Titled;

    invoke-direct {v2, p0, p1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Titled;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1271
    return-void

    .line 1266
    :cond_4f
    :try_start_4f
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 1267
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
    .line 196
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static waitName(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 1812
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "XQW"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    rem-int/lit8 v0, p0, 0x2

    if-nez v0, :cond_1a

    const/16 v0, 0x41

    :goto_11
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1a
    const/16 v0, 0x42

    goto :goto_11
.end method

.method static work(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;Ljava/lang/String;)V
    .registers 19

    .prologue
    .line 1541
    new-instance v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    invoke-direct {v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;-><init>()V

    .line 1542
    move-object/from16 v0, p1

    iput-object v0, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    .line 1543
    move-object/from16 v0, p2

    iput-object v0, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 1544
    const-string v2, "yt"

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    .line 1545
    if-eqz v10, :cond_1f

    .line 1546
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    .line 1549
    :cond_1f
    :try_start_1f
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1550
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->load(Ljava/io/File;Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;

    move-result-object v2

    .line 1551
    if-nez v10, :cond_3d

    .line 1552
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    move-object/from16 v0, p1

    invoke-static {v4, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->hasVideo(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v4

    iput-boolean v4, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    .line 1554
    :cond_3d
    if-eqz v2, :cond_5c

    .line 1555
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->db:[F

    iget-object v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->rhythm:[F

    iget-object v5, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->tone:[F

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps$Map;->n:I

    invoke-static {v3, v4, v5, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->analyse([F[F[FI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    move-result-object v2

    iput-object v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;
    :try_end_4d
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_4d} :catch_ba
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_4d} :catch_c5

    .line 1581
    :cond_4d
    :goto_4d
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;

    move-object/from16 v0, p0

    invoke-direct {v3, v0, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analysed;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1582
    return-void

    .line 1556
    :cond_5c
    if-nez v10, :cond_4d

    .line 1557
    :try_start_5e
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    move-object/from16 v0, p1

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine;->buildEnvelope(Landroid/content/Context;Landroid/net/Uri;)Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;

    move-result-object v11

    .line 1558
    if-eqz v11, :cond_c1

    iget v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    const/4 v4, 0x1

    if-le v2, v4, :cond_c1

    .line 1559
    iget v8, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    .line 1560
    new-array v5, v8, [F

    .line 1561
    new-array v6, v8, [F

    .line 1562
    new-array v7, v8, [F

    .line 1563
    const/4 v2, 0x0

    move v4, v2

    :goto_79
    if-ge v4, v8, :cond_aa

    .line 1564
    iget-object v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->loudRms:[F

    aget v2, v2, v4

    float-to-double v12, v2

    .line 1565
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

    .line 1566
    iget-object v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->rhythm:[F

    aget v2, v2, v4

    aput v2, v6, v4

    .line 1567
    iget-object v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    if-eqz v2, :cond_a7

    iget-object v2, v11, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    aget v2, v2, v4

    :goto_9e
    aput v2, v7, v4

    .line 1563
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_79

    .line 1565
    :cond_a4
    const/high16 v2, -0x3d380000    # -100.0f

    goto :goto_8e

    .line 1567
    :cond_a7
    const/high16 v2, 0x3f000000    # 0.5f

    goto :goto_9e

    .line 1569
    :cond_aa
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maps:Ljava/io/File;

    move-object/from16 v4, p2

    invoke-static/range {v2 .. v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->save(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;[F[F[FI)V

    .line 1570
    invoke-static {v5, v6, v7, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->analyse([F[F[FI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    move-result-object v2

    iput-object v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;
    :try_end_b9
    .catch Ljava/io/IOException; {:try_start_5e .. :try_end_b9} :catch_ba
    .catch Ljava/lang/Throwable; {:try_start_5e .. :try_end_b9} :catch_c5

    goto :goto_4d

    .line 1575
    :catch_ba
    move-exception v2

    .line 1576
    if-nez v10, :cond_d2

    const/4 v2, 0x1

    :goto_be
    iput-boolean v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    goto :goto_4d

    .line 1572
    :cond_c1
    const/4 v2, 0x1

    :try_start_c2
    iput-boolean v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z
    :try_end_c4
    .catch Ljava/io/IOException; {:try_start_c2 .. :try_end_c4} :catch_ba
    .catch Ljava/lang/Throwable; {:try_start_c2 .. :try_end_c4} :catch_c5

    goto :goto_4d

    .line 1577
    :catch_c5
    move-exception v2

    .line 1578
    const-string v3, "BluetensMusic.analyse"

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1579
    if-nez v10, :cond_d4

    const/4 v2, 0x1

    :goto_ce
    iput-boolean v2, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    goto/16 :goto_4d

    .line 1576
    :cond_d2
    const/4 v2, 0x0

    goto :goto_be

    .line 1579
    :cond_d4
    const/4 v2, 0x0

    goto :goto_ce
.end method

.method static ytUri(Ljava/lang/String;)Landroid/net/Uri;
    .registers 3

    .prologue
    .line 235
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
    .line 1751
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_7

    .line 1755
    :goto_6
    return-void

    .line 1754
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
    .line 1758
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_7

    .line 1769
    :goto_6
    return-void

    .line 1761
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/dialog/MusicPlaylistStorage;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    .line 1762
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

    .line 1763
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1764
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_6

    .line 1767
    :cond_2e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1768
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_6
.end method

.method analysed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V
    .registers 4

    .prologue
    .line 1602
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_7

    .line 1619
    :goto_6
    return-void

    .line 1605
    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 1606
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_22

    .line 1607
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4b

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_20
    iput-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 1609
    :cond_22
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1610
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 1611
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 1612
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-nez v0, :cond_3a

    .line 1613
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->autoLearn()V

    .line 1615
    :cond_3a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_45

    .line 1616
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1618
    :cond_45
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_6

    .line 1607
    :cond_4b
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nameOf(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    goto :goto_20
.end method

.method audioLatency()I
    .registers 8

    .prologue
    .line 2220
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    instance-of v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-eqz v1, :cond_15

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v1, :cond_15

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->outLatencyMs:I

    if-lez v1, :cond_15

    .line 2221
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->outLatencyMs:I

    .line 2235
    :goto_14
    return v1

    .line 2223
    :cond_15
    sget v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->localLatency:I

    if-gez v1, :cond_68

    .line 2224
    const/16 v1, 0x78

    sput v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->localLatency:I

    .line 2226
    :try_start_1d
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->app:Landroid/content/Context;

    const-string v2, "audio"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    .line 2227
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

    .line 2228
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 2229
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

    .line 2230
    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sput v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->localLatency:I
    :try_end_68
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_68} :catch_6b

    .line 2235
    :cond_68
    :goto_68
    sget v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->localLatency:I

    goto :goto_14

    .line 2232
    :catch_6b
    move-exception v1

    goto :goto_68
.end method

.method autoLearn()V
    .registers 4

    .prologue
    .line 1075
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

    .line 1085
    :cond_1a
    :goto_1a
    return-void

    .line 1078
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

    .line 1079
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1080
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

    .line 1081
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learn(Ljava/lang/String;)V

    goto :goto_1a
.end method

.method baseLeft()I
    .registers 9

    .prologue
    const/4 v3, 0x0

    .line 1860
    .line 1861
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v2, v3

    :cond_a
    :goto_a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_70

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1862
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v4, 0x2

    if-ne v1, v4, :cond_a

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->files:[[B

    if-eqz v1, :cond_a

    .line 1865
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1866
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 1867
    invoke-static {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->waitName(I)Ljava/lang/String;

    move-result-object v0

    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->waitFile:[B

    invoke-virtual {v6, v0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->has(Ljava/lang/String;[B)Z

    move-result v0

    if-eqz v0, :cond_64

    move v0, v3

    :goto_4a
    add-int/2addr v0, v2

    move v2, v3

    .line 1868
    :goto_4c
    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->files:[[B

    array-length v4, v4

    if-ge v2, v4, :cond_6e

    .line 1869
    invoke-static {v3, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->patFile(II)Ljava/lang/String;

    move-result-object v4

    iget-object v7, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->files:[[B

    aget-object v7, v7, v2

    invoke-virtual {v6, v4, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->has(Ljava/lang/String;[B)Z

    move-result v4

    if-eqz v4, :cond_68

    move v4, v3

    :goto_60
    add-int/2addr v0, v4

    .line 1868
    add-int/lit8 v2, v2, 0x1

    goto :goto_4c

    .line 1867
    :cond_64
    iget-object v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->waitFile:[B

    array-length v0, v0

    goto :goto_4a

    .line 1869
    :cond_68
    iget-object v4, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->files:[[B

    aget-object v4, v4, v2

    array-length v4, v4

    goto :goto_60

    :cond_6e
    move v2, v0

    .line 1871
    goto :goto_a

    .line 1872
    :cond_70
    return v2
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
    .line 1691
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    if-ne p1, v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_b

    .line 1710
    :cond_a
    :goto_a
    return-void

    .line 1694
    :cond_b
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    .line 1695
    iput-boolean p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->cut:Z

    .line 1696
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    .line 1699
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1700
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 1701
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v3, 0x2c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1f

    .line 1703
    :cond_3d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1704
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    .line 1705
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    .line 1706
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_55

    .line 1707
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1709
    :cond_55
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_a
.end method

.method canPause()Z
    .registers 2

    .prologue
    .line 2299
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_14

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-nez v0, :cond_12

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_14

    :cond_12
    const/4 v0, 0x1

    :goto_13
    return v0

    :cond_14
    const/4 v0, 0x0

    goto :goto_13
.end method

.method cardLp(I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 5

    .prologue
    .line 487
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x43380000    # 184.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 488
    if-lez p1, :cond_16

    .line 489
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 491
    :cond_16
    return-object v0
.end method

.method changed()V
    .registers 5

    .prologue
    .line 1497
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1498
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

    .line 1499
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_b

    .line 1501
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

    .line 1502
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 1503
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 1504
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->finished:Z

    .line 1505
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1506
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1507
    return-void
.end method

.method clear()V
    .registers 2

    .prologue
    .line 1489
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_7

    .line 1494
    :goto_6
    return-void

    .line 1492
    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1493
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_6
.end method

.method close()V
    .registers 2

    .prologue
    .line 2413
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stopped()V

    .line 2414
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_f

    .line 2415
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->destroy()V

    .line 2416
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    .line 2418
    :cond_f
    return-void
.end method

.method completed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;)V
    .registers 7

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 1978
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eq p1, v0, :cond_7

    .line 2013
    :cond_6
    :goto_6
    return-void

    .line 1981
    :cond_7
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->chained:Z

    .line 1982
    instance-of v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-nez v0, :cond_10

    .line 1983
    invoke-virtual {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->release()V

    .line 1985
    :cond_10
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    .line 1986
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_48

    .line 1987
    iput-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 1988
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 1989
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2c
    :goto_2c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1990
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v2, :cond_2c

    .line 1991
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->stop()V

    goto :goto_2c

    .line 1996
    :cond_48
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_5b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 1997
    :goto_4e
    iput-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 1998
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->chained:Z

    .line 1999
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 2000
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-nez v0, :cond_6a

    .line 2001
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    goto :goto_6

    .line 1996
    :cond_5b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->open(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    move-result-object v0

    goto :goto_4e

    .line 2004
    :cond_6a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->surfaceChanged()V

    .line 2005
    if-eqz v1, :cond_7d

    .line 2006
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->queueNext()V

    .line 2011
    :goto_72
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 2012
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_6

    .line 2008
    :cond_7d
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 2009
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->startMedia()V

    goto :goto_72
.end method

.method copyLog(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 945
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 946
    const-string v1, "XEMS Bluetens"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 947
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u2713 \u041a\u043e\u043f\u0438\u0440\u0430\u043d\u043e \u2014 \u0438\u0437\u043f\u0440\u0430\u0442\u0438 \u0433\u043e."

    const-string v2, "\u2713 Copied \u2014 send it."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 948
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_26} :catch_27

    .line 951
    :goto_26
    return-void

    .line 949
    :catch_27
    move-exception v0

    goto :goto_26
.end method

.method current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 275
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
    .line 200
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method feel(I)V
    .registers 4

    .prologue
    .line 1740
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    if-ne p1, v0, :cond_b

    .line 1748
    :cond_a
    :goto_a
    return-void

    .line 1743
    :cond_b
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    .line 1744
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "music_feel"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1745
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 1746
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1747
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_a
.end method

.method fileFor(Ljava/lang/String;Landroid/net/Uri;)V
    .registers 7

    .prologue
    .line 1428
    if-eqz p2, :cond_8

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-eqz v0, :cond_9

    .line 1441
    :cond_8
    :goto_8
    return-void

    .line 1431
    :cond_9
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1432
    if-eqz v0, :cond_8

    .line 1435
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->uri:Landroid/net/Uri;

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 1436
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v2, "\u0427\u0435\u0442\u0430 \u0444\u0430\u0439\u043b\u0430 \u043d\u0430 \u043a\u043b\u0438\u043f\u0430\u2026"

    const-string v3, "Reading the clip\'s file\u2026"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1437
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1438
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ReadFile;

    invoke-direct {v2, p0, v0, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ReadFile;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Landroid/net/Uri;)V

    const-string v0, "xems-bluetens-file"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1439
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1440
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_8
.end method

.method fileRead(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;)V
    .registers 6

    .prologue
    .line 1454
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 1455
    if-eqz p2, :cond_b

    iget v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    const/16 v1, 0x32

    if-ge v0, v1, :cond_25

    .line 1456
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u0424\u0430\u0439\u043b\u044a\u0442 \u043d\u0435 \u0441\u0435 \u0447\u0435\u0442\u0435 \u2014 \u0438\u0437\u0431\u0435\u0440\u0438 \u0434\u0440\u0443\u0433."

    const-string v2, "That file cannot be read."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1462
    :goto_17
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 1463
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1464
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1465
    return-void

    .line 1458
    :cond_25
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->store(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V

    .line 1459
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u2713 \u041a\u0430\u0440\u0442\u0430\u0442\u0430 \u0435 \u0433\u043e\u0442\u043e\u0432\u0430 \u2014 \u043a\u043b\u0438\u043f\u044a\u0442 \u0449\u0435 \u0432\u044a\u0440\u0432\u0438 \u043e\u0442 YouTube."

    const-string v2, "\u2713 The map is ready \u2014 the clip plays from YouTube."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1460
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    goto :goto_17
.end method

.method fillPage(Landroid/widget/LinearLayout;)V
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 360
    if-nez p1, :cond_4

    .line 379
    :goto_3
    return-void

    .line 363
    :cond_4
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 364
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    .line 365
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prep:Landroid/widget/TextView;

    .line 366
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    .line 367
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    .line 368
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    .line 369
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 370
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 371
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/dialog/MusicPlaylistStorage;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->library:Ljava/util/List;

    .line 372
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_2f

    .line 373
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->runLayout(Landroid/widget/LinearLayout;)V

    .line 377
    :goto_28
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderInfo()V

    .line 378
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->headNow()V

    goto :goto_3

    .line 375
    :cond_2f
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prepLayout(Landroid/widget/LinearLayout;)V

    goto :goto_28
.end method

.method finishPaused()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 2356
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 2357
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    .line 2358
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->finished:Z

    .line 2359
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stopped()V

    .line 2360
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 2361
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillMinutes()V

    .line 2362
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 2363
    return-void
.end method

.method fromFile(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1421
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_b

    .line 1425
    :cond_a
    :goto_a
    return-void

    .line 1424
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

    .line 1882
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ready()Z

    move-result v0

    if-nez v0, :cond_8

    .line 1900
    :goto_7
    return-void

    .line 1885
    :cond_8
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1886
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->totalMs()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->lengthMs:J

    .line 1887
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iput-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->finished:Z

    .line 1888
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_21
    :goto_21
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_51

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1889
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_21

    .line 1890
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    const/4 v3, 0x1

    iput-boolean v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->quietStr:Z

    .line 1891
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->waitName(I)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->waitFile:[B

    invoke-virtual {v2, v3, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->start(Ljava/lang/String;[B)V

    goto :goto_21

    .line 1894
    :cond_51
    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->starts:I

    .line 1895
    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->missed:I

    .line 1896
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->planSong:I

    .line 1897
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeardAt:J

    .line 1898
    const-string v0, "\u0441\u0442\u0430\u0440\u0442"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->replan(Ljava/lang/String;)V

    .line 1899
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_7
.end method

.method grooveStart(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;Ljava/lang/String;II)V
    .registers 14

    .prologue
    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v1, 0x1

    .line 2194
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 2195
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->planTok:I

    if-ne p4, v0, :cond_1b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_1b

    iget-boolean v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v0, :cond_1b

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    if-eq v0, v7, :cond_1c

    .line 2213
    :cond_1b
    :goto_1b
    return-void

    .line 2198
    :cond_1c
    invoke-static {}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nowMs()J

    move-result-wide v4

    .line 2199
    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastStartAt:J

    .line 2200
    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->idle()Z

    move-result v0

    if-nez v0, :cond_4d

    .line 2201
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->missed:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->missed:I

    .line 2202
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u266a \u043b\u0438\u043d\u0438\u044f\u0442\u0430 \u0435 \u0437\u0430\u0435\u0442\u0430 \u2014 \u0441\u0442\u0430\u0440\u0442\u044a\u0442 \u043d\u0430 \u0444\u0440\u0430\u0437\u0430 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v1, p3, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u043f\u0440\u043e\u043f\u0443\u0441\u043d\u0430\u0442, \u043f\u0430\u0434\u044a\u0442 \u043f\u0440\u043e\u0434\u044a\u043b\u0436\u0430\u0432\u0430"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    goto :goto_1b

    .line 2205
    :cond_4d
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->starts:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->starts:I

    .line 2206
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sentOf:Ljava/util/Map;

    iget-object v3, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 2207
    if-eqz v0, :cond_a8

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 2208
    :goto_65
    invoke-virtual {v2, p2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->play(Ljava/lang/String;I)V

    .line 2209
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sentAt:Ljava/util/Map;

    iget-object v6, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2210
    if-ltz p3, :cond_79

    if-lt p3, v8, :cond_7f

    :cond_79
    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->starts:I

    rem-int/lit8 v3, v3, 0xa

    if-nez v3, :cond_1b

    .line 2211
    :cond_7f
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v4, "\u266a \u2192 %s \u0437\u0430 \u0444\u0440\u0430\u0437\u0430 %d (rtt %d, \u0441\u0438\u043b\u0430 %d)"

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object p2, v5, v6

    add-int/lit8 v6, p3, 0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v1

    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->rttMs:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v5, v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v5, v8

    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    goto/16 :goto_1b

    :cond_a8
    move v0, v1

    .line 2207
    goto :goto_65
.end method

.method halfRtt(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;)I
    .registers 5

    .prologue
    .line 2131
    const/16 v0, 0xf

    const/16 v1, 0x96

    iget v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->rttMs:I

    div-int/lit8 v2, v2, 0x2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method hasBase(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;)Z
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 1855
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->files:[[B

    if-nez v0, :cond_17

    :cond_15
    move v0, v1

    :goto_16
    return v0

    :cond_17
    invoke-virtual {p0, p1, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->missing(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)[Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1f

    const/4 v0, 0x1

    goto :goto_16

    :cond_1f
    move v0, v1

    goto :goto_16
.end method

.method hasYt(Ljava/lang/String;)Z
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 1200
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

    .line 1201
    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1202
    const/4 v0, 0x1

    .line 1205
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

    .line 2239
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    if-nez v0, :cond_6

    .line 2256
    :cond_5
    :goto_5
    return-void

    .line 2242
    :cond_6
    const/high16 v0, -0x40800000    # -1.0f

    .line 2244
    :try_start_8
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v2, :cond_38

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->duration()I

    move-result v2

    .line 2245
    :goto_12
    if-lez v2, :cond_3a

    iget-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-nez v3, :cond_1c

    iget-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v3, :cond_3a

    .line 2246
    :cond_1c
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_21} :catch_42

    move-result v0

    int-to-float v0, v0

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 2252
    :cond_25
    :goto_25
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head(F)V

    .line 2253
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    if-eqz v2, :cond_5

    .line 2254
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->head(F)V

    goto :goto_5

    .line 2244
    :cond_38
    const/4 v2, 0x0

    goto :goto_12

    .line 2247
    :cond_3a
    :try_start_3a
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_3e} :catch_42

    if-eqz v2, :cond_25

    move v0, v1

    .line 2248
    goto :goto_25

    .line 2250
    :catch_42
    move-exception v2

    goto :goto_25
.end method

.method heardNow()D
    .registers 5

    .prologue
    .line 2100
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    instance-of v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;

    if-eqz v0, :cond_19

    .line 2101
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->presented()D

    move-result-wide v0

    .line 2102
    const-wide/16 v2, 0x0

    cmpl-double v2, v0, v2

    if-ltz v2, :cond_19

    .line 2103
    const-string v2, "\u0437\u0432\u0443\u043a"

    iput-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockSrc:Ljava/lang/String;

    .line 2108
    :goto_18
    return-wide v0

    .line 2107
    :cond_19
    const-string v0, "\u043f\u043e\u0437\u0438\u0446\u0438\u044f"

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockSrc:Ljava/lang/String;

    .line 2108
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->position()I

    move-result v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->audioLatency()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-double v0, v0

    goto :goto_18
.end method

.method hint(Z)Ljava/lang/String;
    .registers 5

    .prologue
    .line 299
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_d

    .line 300
    const-string v0, "\u0423\u0447\u0430 \u043a\u043b\u0438\u043f\u0430 \u043d\u0430 \u0442\u0438\u0445\u043e \u2014 \u043c\u0435\u0436\u0434\u0443\u0432\u0440\u0435\u043c\u0435\u043d\u043d\u043e \u0441\u043b\u043e\u0436\u0438 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438\u0442\u0435 \u043d\u0430 \u0445\u043e\u0440\u0430\u0442\u0430."

    const-string v1, "Learning the clip, silently \u2014 place the electrodes meanwhile."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 347
    :goto_c
    return-object v0

    .line 303
    :cond_d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->consent:Z

    if-eqz v0, :cond_20

    .line 304
    const-string v0, "YouTube \u0438\u0441\u043a\u0430 \u0441\u044a\u0433\u043b\u0430\u0441\u0438\u0435 \u0432\u0435\u0434\u043d\u044a\u0436 \u2014 \u043f\u0440\u0438\u0435\u043c\u0438 \u0433\u043e \u0432 \u043a\u0430\u0440\u0442\u0438\u043d\u0430\u0442\u0430."

    const-string v1, "YouTube asks for consent once \u2014 accept it in the picture."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 306
    :cond_20
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resuming:Z

    if-eqz v0, :cond_2d

    .line 307
    const-string v0, "\u041f\u043e\u0434\u0433\u043e\u0442\u0432\u044f\u043c \u043f\u0440\u043e\u0434\u044a\u043b\u0436\u0435\u043d\u0438\u0435\u0442\u043e\u2026"

    const-string v1, "Preparing to go on\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 309
    :cond_2d
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_3a

    .line 310
    const-string v0, "\u041f\u0430\u0443\u0437\u0430. \u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u043b\u0435\u043d\u0442\u0430\u0442\u0430, \u0437\u0430 \u0434\u0430 \u043f\u0440\u0435\u0432\u044a\u0440\u0442\u0438\u0448; \u25b6 \u041f\u0440\u043e\u0434\u044a\u043b\u0436\u0438 \u2014 \u0432\u0435\u0434\u043d\u0430\u0433\u0430 \u043e\u0442\u0442\u0430\u043c."

    const-string v1, "Paused. Touch the strip to move; \u25b6 Resume goes on from there at once."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 313
    :cond_3a
    if-eqz p1, :cond_52

    .line 314
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingStart:Z

    if-eqz v0, :cond_49

    .line 315
    const-string v0, "YouTube \u0437\u0430\u0440\u0435\u0436\u0434\u0430 \u043a\u043b\u0438\u043f\u0430 \u2014 \u0430\u043a\u043e \u043d\u0435 \u0442\u0440\u044a\u0433\u043d\u0435, \u043d\u0430\u0442\u0438\u0441\u043d\u0438 \u25b6 \u0432 \u0441\u0430\u043c\u0438\u044f \u043a\u043b\u0438\u043f."

    const-string v1, "YouTube is loading \u2014 if it does not start, tap \u25b6 in the clip itself."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 318
    :cond_49
    const-string v0, "\u0427\u0438\u0441\u043b\u043e\u0442\u043e \u0435 \u043c\u0430\u043a\u0441\u0438\u043c\u0443\u043c\u044a\u0442 \u043d\u0430 \u0447\u043e\u0432\u0435\u043a\u0430 \u2014 \u043c\u0443\u0437\u0438\u043a\u0430\u0442\u0430 \u0434\u0432\u0438\u0436\u0438 \u0441\u0438\u043b\u0430\u0442\u0430 \u043f\u043e\u0434 \u043d\u0435\u0433\u043e. \u0421\u0432\u0430\u043b\u0438\u0448 \u043b\u0438 \u0441 \u2212, \u0442\u043e\u0432\u0430 \u0435 \u0442\u0430\u0432\u0430\u043d\u044a\u0442 \u043c\u0443."

    const-string v1, "The number is the person\'s maximum \u2014 the music moves the strength under it. Lower with \u2212 = their limit."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 321
    :cond_52
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_63

    .line 322
    const-string v0, "\u0414\u043e\u0431\u0430\u0432\u0438 YouTube \u043b\u0438\u043d\u043a \u0438\u043b\u0438 \u0438\u0437\u0431\u0435\u0440\u0438 \u0437\u0430\u043f\u0438\u0441\u0438 \u043e\u0442\u043b\u044f\u0432\u043e \u2014 \u0432 \u0440\u0435\u0434\u0430, \u0432 \u043a\u043e\u0439\u0442\u043e \u0434\u0430 \u0432\u044a\u0440\u0432\u044f\u0442."

    const-string v1, "Add a YouTube link or pick items on the left \u2014 in the order to play."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 325
    :cond_63
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-nez v0, :cond_6b

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    if-eqz v0, :cond_74

    .line 326
    :cond_6b
    const-string v0, "\u041f\u043e\u0434\u0433\u043e\u0442\u0432\u044f\u043c \u0437\u0430\u043f\u0438\u0441\u0438\u0442\u0435\u2026"

    const-string v1, "Preparing the items\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 328
    :cond_74
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_7a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_aa

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 329
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 330
    if-eqz v0, :cond_7a

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_7a

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-nez v0, :cond_7a

    .line 331
    const-string v0, "\u041d\u0430\u0443\u0447\u0438 \u043a\u043b\u0438\u043f\u0430 (\ud83c\udfa7) \u0438\u043b\u0438 \u0434\u0430\u0439 \u0444\u0430\u0439\u043b\u0430 \u043c\u0443 (\ud83d\udcc1), \u0437\u0430 \u0434\u0430 \u0432\u043b\u0435\u0437\u0435 \u0432 \u043f\u043b\u0435\u0439\u043b\u0438\u0441\u0442\u0430."

    const-string v1, "Learn the clip (\ud83c\udfa7) or give its file (\ud83d\udcc1) to put it in the playlist."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 335
    :cond_aa
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->cut:Z

    if-eqz v0, :cond_b8

    .line 336
    const-string v0, "\u041f\u043b\u0435\u0439\u043b\u0438\u0441\u0442\u044a\u0442 \u0435 \u043f\u043e-\u0434\u044a\u043b\u044a\u0433, \u043e\u0442\u043a\u043e\u043b\u043a\u043e\u0442\u043e \u0441\u044a\u0431\u0438\u0440\u0430\u0442 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 \u2014 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0442\u0435 \u0437\u0430\u043f\u0438\u0441\u0438 \u0441\u0430 \u0438\u0437\u0432\u044a\u043d \u043d\u0435\u0433\u043e."

    const-string v1, "The playlist is longer than the pads hold \u2014 the last items are left out."

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 339
    :cond_b8
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_11f

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ready()Z

    move-result v0

    if-nez v0, :cond_11f

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11f

    .line 340
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 341
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_f3

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->ready(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f3

    .line 342
    const-string v0, "\u0417\u0430\u0440\u0435\u0436\u0434\u0430\u043c \u043a\u043b\u0438\u043f\u0430 \u043e\u0442 YouTube\u2026"

    const-string v1, "Loading the clip from YouTube\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c

    .line 344
    :cond_f3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0421\u043b\u0430\u0433\u0430\u043c \u0437\u0430\u043f\u0438\u0441\u0438\u0442\u0435 \u0432 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 \u2014 \u043e\u043a\u043e\u043b\u043e "

    const-string v2, "Putting the items on the pads \u2014 about "

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x1

    .line 345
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

    .line 347
    :cond_11f
    const/4 v0, 0x0

    goto/16 :goto_c
.end method

.method learn(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1304
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_b

    .line 1316
    :cond_a
    :goto_a
    return-void

    .line 1307
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1308
    if-eqz v0, :cond_a

    .line 1311
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1312
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1313
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->load(Ljava/lang/String;)V

    .line 1314
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1315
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

    .line 611
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 612
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeHost(Z)Landroid/view/View;

    move-result-object v0

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v4, 0x433e0000    # 190.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 613
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v0, :cond_48

    .line 614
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

    .line 616
    invoke-static {v2, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 614
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v1

    .line 633
    :goto_47
    return-object v0

    .line 619
    :cond_48
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 620
    const/16 v0, 0x10

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 621
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, ""

    const/high16 v4, 0x41600000    # 14.0f

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v3, v4, v5, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    .line 622
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 623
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

    .line 624
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnSound;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnSound;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 625
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 626
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u2715"

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v3, v4, v5, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 627
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnStop;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$LearnStop;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 628
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 629
    const/high16 v4, 0x41000000    # 8.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 630
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 631
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 632
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderLearn()V

    move-object v0, v1

    .line 633
    goto/16 :goto_47

    .line 623
    :cond_ce
    const-string v0, "\ud83d\udd08"

    goto :goto_7c
.end method

.method learnSound()V
    .registers 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1320
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    if-nez v0, :cond_3b

    move v0, v1

    :goto_7
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    .line 1321
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    if-eqz v0, :cond_35

    .line 1322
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

    .line 1324
    :cond_35
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1325
    return-void

    :cond_3b
    move v0, v2

    .line 1320
    goto :goto_7

    :cond_3d
    move v2, v1

    .line 1322
    goto :goto_24
.end method

.method learnStop()V
    .registers 2

    .prologue
    .line 1328
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_9

    .line 1329
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->stopLearning()V

    .line 1331
    :cond_9
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1332
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1333
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1334
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1335
    return-void
.end method

.method learned(Ljava/lang/String;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V
    .registers 7

    .prologue
    .line 1376
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1377
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1378
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1379
    if-eqz p2, :cond_c

    if-nez v0, :cond_39

    .line 1380
    :cond_c
    if-eqz v0, :cond_11

    .line 1381
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->learnFail:Z

    .line 1383
    :cond_11
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v0, "silent"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 1384
    const-string v0, "\u041d\u0435 \u0447\u0443\u0432\u0430\u043c \u0437\u0432\u0443\u043a\u0430 \u043d\u0430 \u043a\u043b\u0438\u043f\u0430 \u2014 \u0434\u0430\u0439 \u0444\u0430\u0439\u043b\u0430 \u043c\u0443 \u0441 \ud83d\udcc1."

    const-string v2, "The clip\'s sound cannot be heard \u2014 give its file with \ud83d\udcc1."

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1385
    :goto_23
    iput-object v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1386
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1387
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1396
    :goto_2f
    return-void

    .line 1385
    :cond_30
    const-string v0, "\u0423\u0447\u0435\u043d\u0435\u0442\u043e \u043d\u0435 \u0441\u0442\u0438\u0433\u043d\u0430 \u0434\u043e \u043a\u0440\u0430\u044f \u2014 \u043e\u043f\u0438\u0442\u0430\u0439 \u043f\u0430\u043a."

    const-string v2, "Learning did not finish \u2014 try again."

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_23

    .line 1390
    :cond_39
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, p2, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->store(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V

    .line 1391
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u2713 \u041a\u043b\u0438\u043f\u044a\u0442 \u0435 \u043d\u0430\u0443\u0447\u0435\u043d \u2014 \u043a\u0430\u0440\u0442\u0430\u0442\u0430 \u0435 \u043d\u0430 \u0442\u0430\u0431\u043b\u0435\u0442\u0430."

    const-string v2, "\u2713 Learned \u2014 the map is on the tablet."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1392
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->rebuild()V

    .line 1393
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->autoLearn()V

    .line 1394
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1395
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_2f
.end method

.method legend(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 11

    .prologue
    const/4 v8, 0x3

    const/4 v1, 0x0

    .line 1112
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

    .line 1113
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

    .line 1114
    new-array v4, v8, [I

    fill-array-data v4, :array_64

    move v0, v1

    .line 1115
    :goto_42
    if-ge v0, v8, :cond_62

    .line 1116
    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    .line 1117
    aget-object v6, v3, v0

    invoke-virtual {v2, v6}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v6

    const-string v7, "   "

    invoke-virtual {v6, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1118
    new-instance v6, Landroid/text/style/ForegroundColorSpan;

    aget v7, v4, v0

    invoke-direct {v6, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    add-int/lit8 v7, v5, 0x1

    invoke-virtual {v2, v6, v5, v7, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1115
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 1120
    :cond_62
    return-object v2

    .line 1114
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

    .line 877
    new-instance v3, Landroid/app/Dialog;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v3, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 878
    invoke-virtual {v3, v10}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 879
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 880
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

    .line 881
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

    .line 882
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move v1, v2

    .line 883
    :goto_4e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_f0

    .line 884
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 885
    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 886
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

    .line 887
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

    .line 888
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

    .line 889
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

    .line 890
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_cf

    .line 887
    :cond_e3
    const-string v0, ""

    goto :goto_a2

    :cond_e6
    move v0, v2

    .line 888
    goto :goto_c2

    .line 892
    :cond_e8
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 883
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_4e

    .line 894
    :cond_f0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_127

    .line 895
    const-string v0, "== \u0447\u0430\u0441\u0442\u0438: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 896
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

    .line 897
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

    .line 899
    :cond_124
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 901
    :cond_127
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 902
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/high16 v5, 0x41380000    # 11.5f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v1, v0, v5, v6, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 903
    sget-object v5, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 904
    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 905
    new-instance v5, Landroid/widget/ScrollView;

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 906
    invoke-virtual {v5, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 907
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v7, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    .line 908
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

    .line 907
    invoke-virtual {v4, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 909
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 910
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v6, "\u041a\u043e\u043f\u0438\u0440\u0430\u0439"

    const-string v7, "Copy"

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    invoke-static {v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v5

    .line 911
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$CopyLog;

    invoke-direct {v6, p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$CopyLog;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 912
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v6, "\u041e\u043f\u0438\u0442\u0430\u0439 \u043f\u0430\u043a"

    const-string v7, "Try again"

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 913
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Retry;

    invoke-direct {v6, p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Retry;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/app/Dialog;)V

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 914
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42500000    # 52.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v7

    invoke-direct {v6, v2, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 915
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42500000    # 52.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    invoke-direct {v5, v2, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 916
    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 917
    invoke-virtual {v1, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 918
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v5, 0xe

    invoke-static {v0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v4, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 919
    invoke-virtual {v3, v4}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 920
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 921
    if-eqz v0, :cond_1fb

    .line 922
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 923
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

    .line 925
    :cond_1fb
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    .line 926
    return-void
.end method

.method lok()Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;
    .registers 3

    .prologue
    .line 248
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readNext()V

    .line 249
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

.method maxFor(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;)I
    .registers 4

    .prologue
    .line 1876
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maxOf:Ljava/util/Map;

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 1877
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_12
    return v0

    :cond_13
    const/4 v0, 0x0

    goto :goto_12
.end method

.method missing(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)[Ljava/lang/Object;
    .registers 11

    .prologue
    const/4 v3, 0x0

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v2, 0x0

    .line 1817
    if-ltz p2, :cond_1a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_1a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->files:[[B

    if-nez v0, :cond_1c

    :cond_1a
    move-object v0, v3

    .line 1829
    :goto_1b
    return-object v0

    .line 1820
    :cond_1c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1821
    invoke-static {p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->waitName(I)Ljava/lang/String;

    move-result-object v1

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->waitFile:[B

    invoke-virtual {p1, v1, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->has(Ljava/lang/String;[B)Z

    move-result v1

    if-nez v1, :cond_3e

    .line 1822
    new-array v1, v7, [Ljava/lang/Object;

    invoke-static {p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->waitName(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->waitFile:[B

    aput-object v0, v1, v6

    move-object v0, v1

    goto :goto_1b

    :cond_3e
    move v1, v2

    .line 1824
    :goto_3f
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->files:[[B

    array-length v4, v4

    if-ge v1, v4, :cond_65

    .line 1825
    invoke-static {p2, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->patFile(II)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->files:[[B

    aget-object v5, v5, v1

    invoke-virtual {p1, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->has(Ljava/lang/String;[B)Z

    move-result v4

    if-nez v4, :cond_62

    .line 1826
    new-array v3, v7, [Ljava/lang/Object;

    invoke-static {p2, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->patFile(II)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->files:[[B

    aget-object v0, v0, v1

    aput-object v0, v3, v6

    move-object v0, v3

    goto :goto_1b

    .line 1824
    :cond_62
    add-int/lit8 v1, v1, 0x1

    goto :goto_3f

    :cond_65
    move-object v0, v3

    .line 1829
    goto :goto_1b
.end method

.method more(Ljava/lang/String;Landroid/view/View;)V
    .registers 10

    .prologue
    const/4 v6, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 1018
    new-instance v0, Landroid/widget/PopupMenu;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1, p2}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 1019
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    const-string v2, "\ud83c\udfa7  \u041d\u0430\u0443\u0447\u0438 \u043e\u0442\u043d\u043e\u0432\u043e"

    const-string v3, "\ud83c\udfa7  Learn again"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v5, v4, v5, v2}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1020
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    const-string v2, "\ud83d\udcc1  \u041a\u0430\u0440\u0442\u0430 \u043e\u0442 \u0444\u0430\u0439\u043b"

    const-string v3, "\ud83d\udcc1  Map from a file"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v5, v6, v4, v2}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1021
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    const/4 v2, 0x3

    const-string v3, "\u2715  \u041c\u0430\u0445\u043d\u0438 \u043e\u0442 \u0441\u043f\u0438\u0441\u044a\u043a\u0430"

    const-string v4, "\u2715  Remove from the list"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v5, v2, v6, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1022
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$MoreItem;

    invoke-direct {v1, p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$MoreItem;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 1023
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    .line 1024
    return-void
.end method

.method moreItem(Ljava/lang/String;I)V
    .registers 5

    .prologue
    .line 1027
    const/4 v0, 0x1

    if-ne p2, v0, :cond_1c

    .line 1028
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1029
    if-eqz v0, :cond_18

    .line 1030
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->learnFail:Z

    .line 1032
    :cond_18
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learn(Ljava/lang/String;)V

    .line 1038
    :cond_1b
    :goto_1b
    return-void

    .line 1033
    :cond_1c
    const/4 v0, 0x2

    if-ne p2, v0, :cond_23

    .line 1034
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->fromFile(Ljava/lang/String;)V

    goto :goto_1b

    .line 1035
    :cond_23
    const/4 v0, 0x3

    if-ne p2, v0, :cond_1b

    .line 1036
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytForget(Ljava/lang/String;)V

    goto :goto_1b
.end method

.method move(II)V
    .registers 6

    .prologue
    .line 1041
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_10

    if-ltz p1, :cond_10

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_11

    .line 1055
    :cond_10
    :goto_10
    return-void

    .line 1044
    :cond_11
    if-nez p2, :cond_1c

    .line 1045
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1054
    :goto_18
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_10

    .line 1047
    :cond_1c
    add-int v1, p1, p2

    .line 1048
    if-ltz v1, :cond_10

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_10

    .line 1051
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 1052
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v2, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_18
.end method

.method name()Ljava/lang/String;
    .registers 5

    .prologue
    .line 279
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v0

    .line 280
    if-nez v0, :cond_f

    .line 281
    const-string v0, "\u041c\u0443\u0437\u0438\u043a\u0430"

    const-string v1, "Music"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 284
    :cond_e
    :goto_e
    return-object v0

    .line 283
    :cond_f
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_5a

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 284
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

    .line 283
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
    .line 1531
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

    .line 1532
    iget-object v2, v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->uri:Landroid/net/Uri;

    invoke-virtual {v2, p1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1533
    iget-object v0, v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->name:Ljava/lang/String;

    .line 1536
    :goto_1c
    return-object v0

    :cond_1d
    const-string v0, ""

    goto :goto_1c
.end method

.method note(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 1799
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

    .line 1800
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v2, :cond_8

    .line 1801
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    goto :goto_8

    .line 1804
    :cond_24
    return-void
.end method

.method onPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)Z
    .registers 5

    .prologue
    .line 210
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 211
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

    .line 1352
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->ready(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 1353
    iput-boolean v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    .line 1354
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnSilent:Z

    invoke-virtual {p1, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learn(Ljava/lang/String;Z)V

    .line 1356
    :cond_1e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_26

    .line 1357
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderLearn()V

    .line 1373
    :cond_25
    :goto_25
    return-void

    .line 1360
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

    .line 1361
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

    .line 1362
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

    .line 1363
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->videoId:Ljava/lang/String;

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->title:Ljava/lang/String;

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->titled(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3e

    .line 1367
    :cond_65
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    instance-of v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-eqz v0, :cond_79

    iget v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_79

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    if-eqz v0, :cond_79

    .line 1368
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->completed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;)V

    .line 1370
    :cond_79
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_25

    .line 1371
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_25
.end method

.method padLost(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 1736
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1737
    return-void
.end method

.method padRunning(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)Z
    .registers 4

    .prologue
    .line 2352
    const/4 v0, 0x0

    return v0
.end method

.method pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;
    .registers 8

    .prologue
    .line 383
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 384
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 385
    if-nez p3, :cond_19

    .line 386
    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 388
    :cond_19
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 389
    return-object v0
.end method

.method partsInfo()Ljava/lang/String;
    .registers 7

    .prologue
    const/16 v5, 0xa

    .line 929
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 930
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_3e

    .line 931
    const-string v0, "== \u0447\u0430\u0441\u0442\u0438: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 932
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

    .line 933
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

    .line 935
    :cond_3b
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 937
    :cond_3e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_4f

    .line 938
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->diag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 940
    :cond_4f
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method pause()V
    .registers 2

    .prologue
    .line 2311
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->canPause()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_b

    .line 2322
    :cond_a
    :goto_a
    return-void

    .line 2314
    :cond_b
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 2316
    :try_start_e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->pause()V
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_13} :catch_23

    .line 2319
    :goto_13
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 2320
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 2321
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->renderFull()V

    goto :goto_a

    .line 2317
    :catch_23
    move-exception v0

    goto :goto_13
.end method

.method pauseOrResume()V
    .registers 2

    .prologue
    .line 2303
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_8

    .line 2304
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resume()V

    .line 2308
    :goto_7
    return-void

    .line 2306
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

    .line 797
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 798
    const/high16 v1, -0x1000000

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2, v4, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 799
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->view()Landroid/view/TextureView;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 801
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "\u26f6"

    const/high16 v3, -0x67000000

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v1, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    .line 802
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 803
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    const v5, 0x800035

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 804
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 805
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 806
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 807
    return-object v0
.end method

.method plan(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;DJ)V
    .registers 26

    .prologue
    .line 2136
    move-object/from16 v0, p2

    iget-object v14, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->grid:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;

    .line 2137
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPhrase:I

    const/high16 v3, -0x80000000

    if-ne v2, v3, :cond_bc

    .line 2138
    const-wide/high16 v2, 0x4079000000000000L    # 400.0

    add-double v2, v2, p3

    move-object/from16 v0, p2

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->phraseAt(D)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 2139
    move-object/from16 v0, p0

    iput v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPhrase:I

    .line 2141
    const-wide v4, 0x4072c00000000000L    # 300.0

    add-double v4, v4, p3

    invoke-virtual {v14, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->stepOf(D)J

    move-result-wide v4

    .line 2142
    const-wide/16 v6, 0x4

    div-long/2addr v4, v6

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    const-wide/16 v6, 0x4

    mul-long/2addr v4, v6

    .line 2143
    invoke-virtual {v14, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->at(J)D

    move-result-wide v6

    .line 2144
    move-object/from16 v0, p2

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->phraseStep(I)J

    move-result-wide v2

    invoke-virtual {v14, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->at(J)D

    move-result-wide v2

    sub-double/2addr v2, v6

    const-wide v4, 0x408c200000000000L    # 900.0

    cmpl-double v2, v2, v4

    if-lez v2, :cond_bc

    .line 2145
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :cond_52
    :goto_52
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_bc

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2146
    iget-object v2, v10, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 2147
    iget-boolean v2, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v2, :cond_52

    iget-object v2, v10, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_52

    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->waitName(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->waitFile:[B

    invoke-virtual {v4, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->has(Ljava/lang/String;[B)Z

    move-result v2

    if-eqz v2, :cond_52

    .line 2148
    move-wide/from16 v0, p5

    long-to-double v2, v0

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->halfRtt(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;)I

    move-result v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    move-wide/from16 v4, p3

    invoke-static/range {v2 .. v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->sendAt(DDDII)D

    move-result-wide v2

    .line 2149
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveStart;

    move-object/from16 v0, p0

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->waitName(I)Ljava/lang/String;

    move-result-object v11

    const/4 v12, -0x1

    move-object/from16 v0, p0

    iget v13, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->planTok:I

    move-object/from16 v9, p0

    invoke-direct/range {v8 .. v13}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveStart;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;Ljava/lang/String;II)V

    const-wide/16 v10, 0x0

    move-wide/from16 v0, p5

    long-to-double v12, v0

    sub-double/2addr v2, v12

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    invoke-static {v10, v11, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-virtual {v4, v8, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_52

    .line 2154
    :cond_bc
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPhrase:I

    invoke-virtual/range {p2 .. p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->phrases()I

    move-result v3

    if-lt v2, v3, :cond_cd

    .line 2155
    const-wide/16 v2, 0x0

    move-object/from16 v0, p0

    iput-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextStartAt:J

    .line 2190
    :cond_cc
    :goto_cc
    return-void

    .line 2158
    :cond_cd
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPhrase:I

    move-object/from16 v0, p2

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->phraseStep(I)J

    move-result-wide v2

    invoke-virtual {v14, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->at(J)D

    move-result-wide v6

    .line 2159
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPhrase:I

    if-ltz v2, :cond_144

    move-object/from16 v0, p2

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->phraseOf:[I

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPhrase:I

    aget v2, v2, v3

    move v14, v2

    .line 2160
    :goto_ec
    const/4 v4, 0x1

    .line 2161
    const-wide v2, 0x7fffffffffffffffL

    .line 2162
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    move-wide v12, v2

    move v15, v4

    :cond_fe
    :goto_fe
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1d9

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2163
    iget-object v2, v10, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v11, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 2164
    iget-boolean v2, v11, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v2, :cond_fe

    iget-object v2, v10, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_fe

    .line 2167
    move-wide/from16 v0, p5

    long-to-double v2, v0

    move-object/from16 v0, p0

    invoke-virtual {v0, v11}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->halfRtt(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;)I

    move-result v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    move-wide/from16 v4, p3

    invoke-static/range {v2 .. v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->sendAt(DDDII)D

    move-result-wide v4

    .line 2168
    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    invoke-static {v12, v13, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    .line 2169
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->armed:Ljava/util/Set;

    iget-object v9, v10, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v9, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_147

    move-wide v12, v2

    .line 2170
    goto :goto_fe

    .line 2159
    :cond_144
    const/4 v2, -0x1

    move v14, v2

    goto :goto_ec

    .line 2172
    :cond_147
    move-wide/from16 v0, p5

    long-to-double v8, v0

    sub-double v8, v4, v8

    const-wide v12, 0x406f400000000000L    # 250.0

    cmpl-double v8, v8, v12

    if-lez v8, :cond_159

    .line 2173
    const/4 v4, 0x0

    move-wide v12, v2

    move v15, v4

    .line 2174
    goto :goto_fe

    .line 2176
    :cond_159
    if-ltz v14, :cond_191

    move-object/from16 v0, p0

    iget v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    invoke-static {v8, v14}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->patFile(II)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v0, p1

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->files:[[B

    aget-object v9, v9, v14

    invoke-virtual {v11, v8, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->has(Ljava/lang/String;[B)Z

    move-result v8

    if-eqz v8, :cond_191

    move-object/from16 v0, p0

    iget v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    invoke-static {v8, v14}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->patFile(II)Ljava/lang/String;

    move-result-object v11

    .line 2178
    :goto_177
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->armed:Ljava/util/Set;

    iget-object v9, v10, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v9, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2179
    if-nez v11, :cond_1ae

    .line 2180
    move-object/from16 v0, p0

    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->missed:I

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p0

    iput v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->missed:I

    move-wide v12, v2

    .line 2181
    goto/16 :goto_fe

    .line 2177
    :cond_191
    move-object/from16 v0, p0

    iget v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    invoke-static {v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->waitName(I)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v0, p1

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->waitFile:[B

    invoke-virtual {v11, v8, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->has(Ljava/lang/String;[B)Z

    move-result v8

    if-eqz v8, :cond_1ac

    move-object/from16 v0, p0

    iget v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    invoke-static {v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->waitName(I)Ljava/lang/String;

    move-result-object v11

    goto :goto_177

    :cond_1ac
    const/4 v11, 0x0

    goto :goto_177

    .line 2183
    :cond_1ae
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    move-object/from16 v17, v0

    new-instance v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveStart;

    move-object/from16 v0, p0

    iget v12, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPhrase:I

    move-object/from16 v0, p0

    iget v13, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->planTok:I

    move-object/from16 v9, p0

    invoke-direct/range {v8 .. v13}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$GrooveStart;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;Ljava/lang/String;II)V

    const-wide/16 v10, 0x0

    move-wide/from16 v0, p5

    long-to-double v12, v0

    sub-double/2addr v4, v12

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    move-object/from16 v0, v17

    invoke-virtual {v0, v8, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-wide v12, v2

    .line 2184
    goto/16 :goto_fe

    .line 2185
    :cond_1d9
    const-wide v2, 0x7fffffffffffffffL

    cmp-long v2, v12, v2

    if-nez v2, :cond_1e4

    const-wide/16 v12, 0x0

    :cond_1e4
    move-object/from16 v0, p0

    iput-wide v12, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextStartAt:J

    .line 2186
    if-eqz v15, :cond_cc

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->armed:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_cc

    .line 2187
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->armed:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 2188
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPhrase:I

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    iput v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPhrase:I

    goto/16 :goto_cc
.end method

.method playCard(I)Landroid/view/View;
    .registers 13

    .prologue
    .line 558
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 559
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 560
    const-string v2, "yt"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 561
    if-eqz v1, :cond_206

    iget-object v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_206

    iget-object v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    move-object v4, v2

    .line 562
    :goto_2b
    if-eqz v1, :cond_21a

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->selected:I

    if-ne v2, v3, :cond_21a

    const/4 v2, 0x1

    .line 563
    :goto_38
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 564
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

    .line 565
    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    int-to-float v7, v3

    .line 566
    sget v8, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    if-eqz v2, :cond_21d

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    .line 567
    :goto_68
    if-eqz v2, :cond_221

    const/high16 v2, 0x40000000    # 2.0f

    :goto_6c
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    .line 566
    invoke-static {v8, v7, v3, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v2, v3, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 568
    const/4 v2, 0x1

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 569
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Select;

    invoke-direct {v2, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Select;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 570
    invoke-static {v6}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 571
    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v3, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 572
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

    .line 573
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

    .line 574
    const/16 v7, 0x11

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 575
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

    .line 576
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v8, 0x41d00000    # 26.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    const/high16 v9, 0x41d00000    # 26.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v9

    const v10, 0x800033

    invoke-direct {v7, v8, v9, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 577
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 578
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 579
    invoke-virtual {v3, v2, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 580
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 581
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/high16 v3, 0x41600000    # 14.0f

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v8, 0x1

    invoke-static {v2, v4, v3, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 582
    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 583
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 584
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v4, 0x8

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v6, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 585
    invoke-virtual {p0, v0, v1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stateOf(Landroid/net/Uri;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Z)[Ljava/lang/String;

    move-result-object v0

    .line 586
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

    .line 587
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 588
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 589
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 590
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 591
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "\u25c0"

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v0, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    .line 592
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u2715"

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/16 v7, 0x30

    invoke-static {v0, v3, v4, v5, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v3

    .line 593
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v4, "\u25b6"

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v8, 0x30

    invoke-static {v0, v4, v5, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v4

    .line 594
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;

    const/4 v5, -0x1

    invoke-direct {v0, p0, p1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 595
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;

    const/4 v5, 0x1

    invoke-direct {v0, p0, p1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 596
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;

    const/4 v5, 0x0

    invoke-direct {v0, p0, p1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Move;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;II)V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 597
    if-lez p1, :cond_229

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1bc
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 598
    add-int/lit8 v0, p1, 0x1

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v0, v5, :cond_22d

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1cb
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 599
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 600
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42400000    # 48.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    const/high16 v5, 0x42400000    # 48.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v0, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 601
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 602
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 603
    invoke-virtual {v1, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 604
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 605
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v2, 0x8

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v6, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 606
    return-object v6

    .line 561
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

    .line 562
    :cond_21a
    const/4 v2, 0x0

    goto/16 :goto_38

    .line 566
    :cond_21d
    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->STROKE:I

    goto/16 :goto_68

    .line 567
    :cond_221
    const/high16 v2, 0x3f800000    # 1.0f

    goto/16 :goto_6c

    .line 572
    :cond_225
    const-string v2, ""

    goto/16 :goto_9b

    .line 597
    :cond_229
    const v0, 0x3e99999a    # 0.3f

    goto :goto_1bc

    .line 598
    :cond_22d
    const v0, 0x3e99999a    # 0.3f

    goto :goto_1cb
.end method

.method prepLayout(Landroid/widget/LinearLayout;)V
    .registers 16

    .prologue
    .line 395
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 396
    const/16 v1, 0x30

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 397
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v2, 0x4

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 398
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 399
    const v1, 0x3fa66666    # 1.3f

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 402
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "music_src"

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 403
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

    .line 405
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v1, :cond_62

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v1, :cond_73

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->consent:Z

    if-eqz v1, :cond_73

    .line 406
    :cond_62
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnPanel()Landroid/view/View;

    move-result-object v1

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v5, 0xc

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 408
    :cond_73
    if-nez v0, :cond_125

    .line 409
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\uff0b  \u041f\u043e\u0441\u0442\u0430\u0432\u0438 \u043b\u0438\u043d\u043a \u043e\u0442 YouTube"

    const-string v3, "\uff0b  Paste a YouTube link"

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    invoke-static {v0, v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 410
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtAdd;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtAdd;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 411
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v5, 0x42500000    # 52.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 412
    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 413
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d5

    .line 414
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

    .line 416
    invoke-static {v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 414
    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 418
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

    .line 419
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

    .line 420
    invoke-static {v1, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 419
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

    .line 423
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

    .line 425
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Add;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Add;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 426
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v5, 0x42500000    # 52.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 427
    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 428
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

    .line 429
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

    .line 432
    :cond_184
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v0, :cond_1a1

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v0, :cond_1a1

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->consent:Z

    if-nez v0, :cond_1a1

    .line 433
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeHost(Z)Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x1

    const/4 v5, 0x1

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 437
    :cond_1a1
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 438
    const/16 v0, 0x10

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 439
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 440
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

    .line 441
    const-wide/16 v0, 0x0

    .line 442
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

    .line 443
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-eqz v1, :cond_1f1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v0

    int-to-long v0, v0

    :goto_1ee
    add-long/2addr v0, v2

    move-wide v2, v0

    .line 444
    goto :goto_1d7

    .line 443
    :cond_1f1
    const-wide/16 v0, 0x0

    goto :goto_1ee

    .line 445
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

    .line 447
    :goto_208
    const/high16 v2, 0x41500000    # 13.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v7, 0x0

    .line 445
    invoke-static {v1, v0, v2, v3, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 448
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 449
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\u2699"

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v6, 0x30

    invoke-static {v0, v1, v2, v3, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 450
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Settings;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Settings;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 451
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 452
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 453
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    .line 454
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 455
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 456
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 457
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 459
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 460
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 461
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 462
    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 463
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v3, 0xc

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v4, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 464
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2f5

    .line 465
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

    .line 467
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 468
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

    .line 469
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

    .line 470
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x43d20000    # 420.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    const/high16 v5, 0x432a0000    # 170.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 472
    :cond_2f5
    const/4 v0, 0x0

    :goto_2f6
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_35e

    .line 473
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playCard(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->cardLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 472
    add-int/lit8 v0, v0, 0x1

    goto :goto_2f6

    .line 446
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

    .line 447
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v9, v10

    .line 446
    invoke-static {v0, v8, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 447
    :goto_351
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_208

    :cond_35b
    const-string v0, ""

    goto :goto_351

    .line 475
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

    .line 476
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3c9

    const/4 v0, 0x0

    .line 477
    :goto_37c
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 478
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 479
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x42980000    # 76.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 480
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 481
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {v4, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 482
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, ""

    const/high16 v2, 0x41480000    # 12.5f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v5, 0x0

    invoke-static {v0, v1, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    .line 483
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v2, 0x6

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 484
    return-void

    .line 476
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
    const/4 v6, 0x2

    const/4 v5, 0x0

    .line 1714
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_11

    .line 1733
    :cond_10
    :goto_10
    return-void

    .line 1717
    :cond_11
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1718
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3b

    .line 1719
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->load(Ljava/lang/String;)V

    .line 1720
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_3b

    .line 1721
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1724
    :cond_3b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_43
    :goto_43
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_75

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1725
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v3, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 1726
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 1727
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    if-ne v4, v6, :cond_43

    if-eqz v1, :cond_6d

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ge v1, v6, :cond_43

    .line 1730
    :cond_6d
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-virtual {p0, v3, v5, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->uploadOne(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;ILjava/lang/String;)V

    goto :goto_43

    .line 1732
    :cond_75
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderInfo()V

    goto :goto_10
.end method

.method queueNext()V
    .registers 3

    .prologue
    .line 1960
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->chained:Z

    .line 1961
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

    .line 1975
    :cond_17
    :goto_17
    return-void

    .line 1964
    :cond_18
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v1, v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1965
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3c

    .line 1966
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    instance-of v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-nez v1, :cond_17

    .line 1967
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->load(Ljava/lang/String;)V

    goto :goto_17

    .line 1971
    :cond_3c
    invoke-static {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->open(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 1972
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_17

    .line 1973
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->chain(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->chained:Z

    goto :goto_17
.end method

.method readNext()V
    .registers 5

    .prologue
    .line 1511
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-eqz v0, :cond_5

    .line 1528
    :cond_4
    :goto_4
    return-void

    .line 1514
    :cond_5
    new-instance v1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1515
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

    .line 1516
    const/4 v3, 0x0

    aget-object v0, v0, v3

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 1518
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

    .line 1519
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2d

    .line 1520
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    .line 1521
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

    .line 1522
    :goto_5b
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;

    invoke-direct {v3, p0, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Analyse;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;Ljava/lang/String;)V

    const-string v0, "xems-bluetens-music"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1523
    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1524
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    goto :goto_4

    .line 1521
    :cond_6f
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nameOf(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    goto :goto_5b
.end method

.method ready()Z
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 254
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 271
    :cond_d
    :goto_d
    return v2

    .line 257
    :cond_e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 258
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

    .line 262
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

    .line 263
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_33

    .line 266
    add-int/lit8 v1, v1, 0x1

    .line 267
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->hasBase(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;)Z

    move-result v0

    if-nez v0, :cond_33

    goto :goto_d

    .line 271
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

    .line 764
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/high16 v1, 0x41500000    # 13.0f

    const/4 v2, 0x1

    invoke-static {v0, p1, v1, p2, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 765
    if-eqz p3, :cond_18

    .line 766
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 767
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 769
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

    .line 770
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

    .line 771
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 773
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-lez v2, :cond_60

    .line 774
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 776
    :cond_60
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 777
    return-void
.end method

.method rebuild()V
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1623
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    .line 1624
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->signature:Ljava/lang/String;

    .line 1625
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->cut:Z

    .line 1626
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1627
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

    .line 1628
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1629
    if-nez v0, :cond_39

    .line 1630
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    .line 1631
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    .line 1646
    :cond_38
    :goto_38
    return-void

    .line 1634
    :cond_39
    iget-boolean v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    if-nez v5, :cond_16

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-eqz v5, :cond_16

    .line 1635
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 1638
    :cond_45
    iput-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    .line 1639
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6f

    move v0, v1

    :goto_4e
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    .line 1640
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->buildToken:I

    .line 1641
    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    if-eqz v2, :cond_38

    .line 1642
    new-instance v2, Ljava/lang/Thread;

    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;

    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->feel:I

    invoke-direct {v4, p0, v0, v3, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Build;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;ILjava/util/List;I)V

    const-string v0, "xems-bluetens-parts"

    invoke-direct {v2, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1643
    invoke-virtual {v2, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1644
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    goto :goto_38

    :cond_6f
    move v0, v2

    .line 1639
    goto :goto_4e
.end method

.method releasePlayers()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 2400
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_b

    .line 2401
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->release()V

    .line 2403
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_14

    .line 2404
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->release()V

    .line 2406
    :cond_14
    iput-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 2407
    iput-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPlayer:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 2408
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 2409
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->chained:Z

    .line 2410
    return-void
.end method

.method renderClock()V
    .registers 13

    .prologue
    const-wide/16 v10, 0x3c

    .line 1125
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    if-nez v0, :cond_7

    .line 1137
    :cond_6
    :goto_6
    return-void

    .line 1128
    :cond_7
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v0, :cond_6

    .line 1131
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

    .line 1132
    const-wide/16 v2, 0x3e7

    add-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 1133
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

    .line 1134
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 1135
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6
.end method

.method renderInfo()V
    .registers 8

    .prologue
    const/4 v6, 0x0

    .line 1088
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderReady()V

    .line 1089
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    if-eqz v0, :cond_3e

    .line 1090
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

    .line 1093
    :cond_3e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    if-nez v0, :cond_5c

    .line 1108
    :goto_42
    return-void

    .line 1090
    :cond_43
    const-string v0, ""

    goto :goto_15

    .line 1091
    :cond_46
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    if-lez v0, :cond_53

    const-string v0, "\u0438\u043c\u043f\u0443\u043b\u0441\u044a\u0442 \u043f\u043e-\u043a\u044a\u0441\u043d\u043e"

    const-string v3, "impulse later"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3b

    :cond_53
    const-string v0, "\u0438\u043c\u043f\u0443\u043b\u0441\u044a\u0442 \u043f\u043e-\u0440\u0430\u043d\u043e"

    const-string v3, "impulse earlier"

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3b

    .line 1096
    :cond_5c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_8a

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v0

    .line 1097
    :goto_66
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v1

    .line 1099
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    if-nez v2, :cond_72

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->building:Z

    if-eqz v2, :cond_af

    :cond_72
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-nez v2, :cond_af

    .line 1100
    const-string v0, "\u041f\u0440\u0435\u0432\u0440\u044a\u0449\u0430\u043c \u0437\u0430\u043f\u0438\u0441\u0438\u0442\u0435 \u0432 \u0438\u043c\u043f\u0443\u043b\u0441\u0438\u2026"

    const-string v1, "Turning the items into impulses\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1107
    :goto_7e
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_109

    :goto_86
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_42

    .line 1096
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

    .line 1101
    :cond_af
    if-nez v1, :cond_b4

    .line 1102
    const-string v0, ""

    goto :goto_7e

    .line 1104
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

    .line 1105
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v5, v6

    .line 1104
    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1105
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

    .line 1107
    :cond_109
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->legend(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    goto/16 :goto_86
.end method

.method renderLearn()V
    .registers 5

    .prologue
    .line 1338
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v0, :cond_9

    .line 1349
    :cond_8
    :goto_8
    return-void

    .line 1342
    :cond_9
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    if-eqz v0, :cond_1b

    .line 1343
    const-string v0, "\u0417\u0430\u0440\u0435\u0436\u0434\u0430\u043c \u043a\u043b\u0438\u043f\u0430\u2026"

    const-string v1, "Loading the clip\u2026"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1348
    :goto_15
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8

    .line 1345
    :cond_1b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v0

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learnShare()F

    move-result v0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 1346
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
    .registers 15

    .prologue
    const/4 v13, 0x2

    const/4 v10, 0x0

    const/4 v8, 0x1

    const/4 v3, 0x0

    .line 718
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_f

    .line 761
    :cond_e
    :goto_e
    return-void

    .line 721
    :cond_f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 722
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 723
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

    .line 727
    :goto_2f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_ca

    .line 728
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 729
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    if-ne v1, v13, :cond_ae

    move v7, v8

    .line 730
    :goto_4a
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v9, v9, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 731
    if-eqz v1, :cond_b0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lt v1, v13, :cond_b0

    move v1, v8

    .line 732
    :goto_5f
    or-int/2addr v6, v1

    .line 733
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

    if-eqz v1, :cond_b2

    const-string v9, " \u2717 \u00b7 \u0434\u043d\u0435\u0432\u043d\u0438\u043a"

    const-string v12, " \u2717 \u00b7 log"

    invoke-static {v9, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 734
    :goto_85
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    if-eqz v1, :cond_c0

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->DANGER:I

    :goto_91
    new-instance v11, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Log;

    invoke-direct {v11, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Log;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    .line 733
    invoke-virtual {p0, v9, v1, v11}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 736
    if-eqz v7, :cond_1e4

    .line 737
    add-int/lit8 v1, v4, 0x1

    .line 738
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->hasBase(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;)Z

    move-result v0

    if-eqz v0, :cond_c8

    move v0, v8

    :goto_a8
    add-int/2addr v5, v0

    .line 727
    :goto_a9
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    move v4, v1

    goto :goto_2f

    :cond_ae
    move v7, v3

    .line 729
    goto :goto_4a

    :cond_b0
    move v1, v3

    .line 731
    goto :goto_5f

    .line 733
    :cond_b2
    if-eqz v7, :cond_b7

    const-string v9, " \u2713"

    goto :goto_85

    .line 734
    :cond_b7
    const-string v9, " \u00b7 \u0441\u0432\u044a\u0440\u0437\u0432\u0430\u043c"

    const-string v12, " \u00b7 linking"

    invoke-static {v9, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_85

    :cond_c0
    if-eqz v7, :cond_c5

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    goto :goto_91

    :cond_c5
    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_91

    :cond_c8
    move v0, v3

    .line 738
    goto :goto_a8

    .line 742
    :cond_ca
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v1, v3

    :goto_d1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 743
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 744
    if-eqz v0, :cond_f3

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-eqz v0, :cond_f3

    move v0, v8

    :goto_f0
    add-int/2addr v0, v1

    move v1, v0

    .line 745
    goto :goto_d1

    :cond_f3
    move v0, v3

    .line 744
    goto :goto_f0

    .line 746
    :cond_f5
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_141

    .line 747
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

    if-ne v1, v0, :cond_190

    const-string v0, " \u2713"

    :goto_12c
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 748
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v1, v0, :cond_193

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    .line 747
    :goto_13e
    invoke-virtual {p0, v2, v0, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 750
    :cond_141
    if-lez v4, :cond_15a

    .line 751
    if-lt v5, v4, :cond_196

    const-string v0, "\u0412 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 \u2713"

    const-string v1, "On the pads \u2713"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .line 752
    :goto_14e
    if-lt v5, v4, :cond_1c6

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    .line 753
    :goto_152
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Log;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Log;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    .line 751
    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 755
    :cond_15a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1ce

    move-object v0, v10

    .line 756
    :goto_163
    if-eqz v0, :cond_e

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_e

    .line 757
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->ready(Ljava/lang/String;)Z

    move-result v2

    .line 758
    if-eqz v2, :cond_1d7

    const-string v0, "YouTube \u2713"

    const-string v1, "YouTube \u2713"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .line 759
    :goto_182
    if-eqz v2, :cond_1e1

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    :goto_186
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShowTube;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$ShowTube;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    .line 758
    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->readyChip(Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    goto/16 :goto_e

    .line 747
    :cond_190
    const-string v0, ""

    goto :goto_12c

    .line 748
    :cond_193
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_13e

    .line 752
    :cond_196
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 751
    if-eqz v6, :cond_1bd

    const-string v0, "\u0412 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 \u2717 "

    const-string v2, "On the pads \u2717 "

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 752
    :goto_1a5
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

    goto :goto_14e

    :cond_1bd
    const-string v0, "\u0412 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430\u0442\u0430 "

    const-string v2, "On the pads "

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1a5

    .line 753
    :cond_1c6
    if-eqz v6, :cond_1cb

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->DANGER:I

    goto :goto_152

    :cond_1cb
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_152

    .line 755
    :cond_1ce
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    goto :goto_163

    .line 758
    :cond_1d7
    const-string v0, "YouTube \u0437\u0430\u0440\u0435\u0436\u0434\u0430 \u00b7 \u0432\u0438\u0436"

    const-string v1, "YouTube loading \u00b7 look"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    goto :goto_182

    .line 759
    :cond_1e1
    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    goto :goto_186

    :cond_1e4
    move v1, v4

    goto/16 :goto_a9
.end method

.method replan(Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 2113
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->planTok:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->planTok:I

    .line 2114
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->armed:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 2115
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPhrase:I

    .line 2116
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextStartAt:J

    .line 2117
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->planSong:I

    if-eq v0, v1, :cond_7a

    .line 2118
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->planSong:I

    .line 2119
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v0

    .line 2120
    if-eqz v0, :cond_79

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->score:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;

    if-eqz v1, :cond_79

    .line 2121
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->score:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;

    .line 2122
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "\u266a \u0437\u0430\u043f\u0438\u0441 %d: %.2f BPM (\u043e\u0442\u043a\u043b\u043e\u043d\u0435\u043d\u0438\u0435 %.1f ms, \u0443\u0434\u0430\u0440\u0438 \u043d\u0430 %.1f ms \u043e\u0442 \u0440\u0435\u0448\u0435\u0442\u043a\u0430\u0442\u0430) \u00b7 %d \u0444\u0440\u0430\u0437\u0438 \u00b7 %d \u0448\u0430\u0431\u043b\u043e\u043d\u0430"

    const/4 v3, 0x6

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v5, v5, 0x1

    .line 2123
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->grid:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->bpm:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x2

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->grid:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->residual:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x3

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->onGridMs:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x4

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->phrases()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x5

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->patKind:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v4

    .line 2122
    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2128
    :cond_79
    :goto_79
    return-void

    .line 2126
    :cond_7a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u266a \u043d\u0430\u043d\u043e\u0432\u043e \u0432 \u0442\u0430\u043a\u0442: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    goto :goto_79
.end method

.method resume()V
    .registers 3

    .prologue
    .line 2336
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-nez v0, :cond_9

    .line 2348
    :cond_8
    :goto_8
    return-void

    .line 2339
    :cond_9
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 2341
    :try_start_c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->start()V
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_11} :catch_21

    .line 2345
    :goto_11
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 2346
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 2347
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->renderFull()V

    goto :goto_8

    .line 2342
    :catch_21
    move-exception v0

    .line 2343
    const-string v1, "BluetensMusic.resume"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_11
.end method

.method retry()V
    .registers 3

    .prologue
    .line 954
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 955
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 956
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padHas:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 957
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 958
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 959
    return-void
.end method

.method runLayout(Landroid/widget/LinearLayout;)V
    .registers 15

    .prologue
    const/high16 v12, 0x41200000    # 10.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v10, -0x1

    const/4 v0, 0x0

    const/4 v2, 0x1

    .line 639
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 640
    const/16 v3, 0x30

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 641
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v4, 0x4

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 642
    const v3, 0x3fd33333    # 1.65f

    invoke-virtual {p0, v1, v3, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 643
    invoke-virtual {p0, v1, v11, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pane(Landroid/widget/LinearLayout;FZ)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 644
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v5

    .line 646
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 647
    const/16 v6, 0x10

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 648
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->name()Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x41880000    # 17.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v6, v7, v8, v9, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 649
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 650
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 651
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v0, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 652
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v7, ""

    const/high16 v8, 0x41d00000    # 26.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v6, v7, v8, v9, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    .line 653
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockText:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 654
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 655
    const/high16 v1, 0x43c30000    # 390.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    .line 656
    if-eqz v5, :cond_263

    iget-object v1, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_263

    .line 657
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeHost(Z)Landroid/view/View;

    move-result-object v1

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 661
    :cond_91
    :goto_91
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-eqz v1, :cond_ab

    if-eqz v5, :cond_9f

    iget-object v1, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->yt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_ab

    .line 662
    :cond_9f
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tubeHost(Z)Landroid/view/View;

    move-result-object v1

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 664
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

    .line 665
    :goto_ba
    if-eqz v1, :cond_f0

    .line 666
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v7, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 667
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v7

    invoke-virtual {v1, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 668
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    const/16 v7, 0x2710

    invoke-virtual {v1, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->window(I)V

    .line 669
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x428c0000    # 70.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v7

    sub-int/2addr v6, v7

    invoke-direct {v1, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 670
    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 671
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->now:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {v3, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 673
    :cond_f0
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    .line 674
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->set(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;)V

    .line 675
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    new-instance v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Seek;

    invoke-direct {v5, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Seek;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;->seekable(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip$Seek;)V

    .line 676
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42680000    # 58.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v1, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 677
    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 678
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strip:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicStrip;

    invoke-virtual {v3, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 679
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v5, ""

    const/high16 v6, 0x41480000    # 12.5f

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v1, v5, v6, v7, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    .line 680
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->status:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v6, 0x6

    invoke-static {v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 682
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 683
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 684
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

    .line 685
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

    .line 686
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 687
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

    .line 688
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

    .line 689
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v0, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 690
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v5, "\u2212"

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v8, 0x38

    invoke-static {v3, v5, v6, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v3

    .line 691
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v6, "+"

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v8, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v9, 0x38

    invoke-static {v5, v6, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v5

    .line 692
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-direct {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;)V

    invoke-static {v3, v6, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 693
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-direct {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;)V

    invoke-static {v5, v6, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 694
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 695
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42600000    # 56.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    const/high16 v6, 0x42600000    # 56.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v6

    invoke-direct {v2, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 696
    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 697
    invoke-virtual {v1, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 698
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 699
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_246

    .line 700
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

    .line 701
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 700
    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_246
    move v2, v0

    .line 703
    :goto_247
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_2a6

    .line 704
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 705
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    if-nez v1, :cond_27a

    .line 703
    :goto_25f
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_247

    .line 658
    :cond_263
    if-eqz v5, :cond_91

    iget-boolean v1, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->video:Z

    if-eqz v1, :cond_91

    .line 659
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->picture()Landroid/view/View;

    move-result-object v1

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_91

    :cond_277
    move v1, v0

    .line 664
    goto/16 :goto_ba

    .line 708
    :cond_27a
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_291

    .line 709
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 711
    :cond_291
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->prow:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v5, 0xa

    invoke-static {v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 712
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v1, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->renderPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    goto :goto_25f

    .line 714
    :cond_2a6
    return-void
.end method

.method saveYt()V
    .registers 9

    .prologue
    const/16 v7, 0x20

    const/16 v6, 0xa

    const/16 v5, 0x9

    .line 1230
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1231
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

    .line 1232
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

    .line 1234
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

    .line 1235
    return-void
.end method

.method seek(F)V
    .registers 4

    .prologue
    .line 2325
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_b

    .line 2333
    :cond_a
    :goto_a
    return-void

    .line 2329
    :cond_b
    :try_start_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->duration()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p1

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->seekTo(I)V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_19} :catch_1d

    .line 2332
    :goto_19
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->headNow()V

    goto :goto_a

    .line 2330
    :catch_1d
    move-exception v0

    goto :goto_19
.end method

.method select(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)V
    .registers 3

    .prologue
    .line 1058
    if-nez p1, :cond_3

    .line 1066
    :cond_2
    :goto_2
    return-void

    .line 1061
    :cond_3
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 1062
    if-ltz v0, :cond_2

    .line 1063
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->selected:I

    .line 1064
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    goto :goto_2
.end method

.method sendPart(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V
    .registers 9

    .prologue
    const/4 v5, 0x2

    .line 216
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 217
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

    .line 232
    :cond_29
    :goto_29
    return-void

    .line 220
    :cond_2a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 221
    if-eqz v0, :cond_3e

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ge v0, v5, :cond_29

    .line 224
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

    .line 225
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tries:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 226
    if-eqz v0, :cond_90

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x3

    if-lt v3, v4, :cond_90

    .line 227
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_29

    .line 230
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

    .line 231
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

    .line 230
    :cond_ba
    const/4 v0, 0x1

    goto :goto_9a
.end method

.method settings()V
    .registers 12

    .prologue
    const/high16 v10, 0x41480000    # 12.5f

    const/high16 v9, 0x41a00000    # 20.0f

    const/high16 v8, 0x41900000    # 18.0f

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 983
    new-instance v1, Landroid/app/Dialog;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 984
    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->settingsDialog:Landroid/app/Dialog;

    .line 985
    invoke-virtual {v1, v7}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 986
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 987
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

    .line 988
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u0418\u043c\u043f\u0443\u043b\u0441\u044a\u0442 \u0441\u043f\u0440\u044f\u043c\u043e \u0437\u0432\u0443\u043a\u0430"

    const-string v4, "Impulse against the sound"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v3, v8, v4, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 989
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, ""

    const-string v4, ""

    new-instance v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Sync;

    invoke-direct {v5, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Sync;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-static {v0, v3, v4, v9, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->stepper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FLcom/isaigu/gymapp/widget/XemsUi$OnStep;)Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    .line 990
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sync:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->view:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v4, 0xa

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 991
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u0423\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e \u0441\u0432\u0438\u0440\u0438 \u0443\u0434\u0430\u0440\u0438\u0442\u0435 \u043d\u0430 \u043f\u0435\u0441\u0435\u043d\u0442\u0430 \u043f\u043e \u0441\u0432\u043e\u0439 \u0447\u0430\u0441\u043e\u0432\u043d\u0438\u043a \u0438 \u0442\u0440\u044a\u0433\u0432\u0430 \u043d\u0430\u043d\u043e\u0432\u043e \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0444\u0440\u0430\u0437\u0430 \u0442\u043e\u0447\u043d\u043e \u0441 \u043c\u0443\u0437\u0438\u043a\u0430\u0442\u0430. \u0410\u043a\u043e \u0443\u0441\u0435\u0449\u0430\u0448 \u0443\u0434\u0430\u0440\u0430 \u043f\u043e\u0441\u0442\u043e\u044f\u043d\u043d\u043e \u043f\u043e-\u0440\u0430\u043d\u043e \u0438\u043b\u0438 \u043f\u043e-\u043a\u044a\u0441\u043d\u043e \u043e\u0442 \u0437\u0432\u0443\u043a\u0430 (\u043a\u043e\u043b\u043e\u043d\u0430 \u043f\u043e Bluetooth), \u043f\u0440\u0435\u043c\u0435\u0441\u0442\u0438 \u0433\u043e \u0442\u0443\u043a \u0432\u0435\u0434\u043d\u044a\u0436 \u2014 \u043f\u043e\u043c\u043d\u0438 \u0441\u0435."

    const-string v4, "The pad plays the song\'s hits on its own clock and starts again at every phrase with the music. If the hit is always early or late (a Bluetooth speaker), move it here once."

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v0, v3, v10, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v4, 0x6

    .line 995
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 991
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 996
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u0423\u0441\u0435\u0449\u0430\u043d\u0435"

    const-string v4, "Feel"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v3, v8, v4, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 997
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "\u0421\u0430\u043c\u043e \u0443\u0434\u0430\u0440\u0438\u0442\u0435"

    const-string v5, "Beats only"

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v6

    const-string v4, "\u0423\u0434\u0430\u0440\u0438 + \u0444\u043e\u043d"

    const-string v5, "Beats + background"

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

    .line 998
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 997
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 999
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u0421\u0438\u043b\u0435\u043d \u0443\u0434\u0430\u0440 \u043d\u0430 \u0432\u0441\u0435\u043a\u0438 \u0431\u0438\u0439\u0442 (50 Hz); \u201e\u0444\u043e\u043d\u201c \u0434\u043e\u0431\u0430\u0432\u044f \u043b\u0435\u043a\u0438 \u043f\u043e\u0442\u0443\u043f\u0432\u0430\u043d\u0438\u044f \u043c\u0435\u0436\u0434\u0443 \u0442\u044f\u0445 \u2014 \u043d\u0430 \u0448\u0435\u0441\u0442\u043d\u0430\u0439\u0441\u0435\u0442\u0438\u043d\u0438\u0442\u0435."

    const-string v4, "A strong hit on every beat (50 Hz); \u201cbackground\u201d adds light taps on the 16ths."

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v0, v3, v10, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/16 v4, 0x10

    .line 1001
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 999
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1002
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v4, "Done"

    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1003
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Close;

    invoke-direct {v3, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Close;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1004
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/high16 v5, 0x42500000    # 52.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1005
    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1006
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1007
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1008
    if-eqz v0, :cond_163

    .line 1009
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1010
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

    .line 1013
    :cond_163
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderInfo()V

    .line 1014
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 1015
    return-void
.end method

.method showTube()V
    .registers 10

    .prologue
    const/4 v4, -0x1

    const/high16 v8, 0x42500000    # 52.0f

    const/high16 v7, 0x41400000    # 12.0f

    .line 963
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-nez v0, :cond_a

    .line 978
    :goto_9
    return-void

    .line 966
    :cond_a
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const v2, 0x103000a

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 967
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 968
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->attach(Landroid/view/ViewGroup;Landroid/view/ViewGroup$LayoutParams;)V

    .line 969
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "\u2715"

    const/high16 v4, -0x67000000

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v6, 0x34

    invoke-static {v2, v3, v4, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    .line 970
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Close;

    invoke-direct {v3, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Close;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 971
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v5

    const v6, 0x800035

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 972
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 973
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 974
    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 975
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 976
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeBack;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeBack;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 977
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto :goto_9
.end method

.method source(I)V
    .registers 4

    .prologue
    .line 1069
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "music_src"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1070
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    .line 1071
    return-void
.end method

.method sourceRow(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .registers 12

    .prologue
    .line 496
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    .line 497
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 498
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_15e

    const v1, -0x10bbbc

    .line 499
    :goto_1b
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 500
    const/16 v2, 0x10

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 501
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

    .line 502
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v5, v2

    .line 503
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

    .line 505
    const/4 v1, 0x1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 506
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;

    invoke-direct {v1, p0, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 507
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 508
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

    .line 509
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 510
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const/high16 v5, 0x41700000    # 15.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v7, 0x1

    invoke-static {v1, p2, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 511
    const/4 v5, 0x2

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 512
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 513
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 514
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_16d

    const/4 v1, 0x1

    :goto_c4
    invoke-virtual {p0, p1, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->stateOf(Landroid/net/Uri;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Z)[Ljava/lang/String;

    move-result-object v0

    .line 515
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

    .line 516
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 517
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 518
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 519
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 520
    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 521
    invoke-virtual {v4, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 522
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

    .line 523
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;

    invoke-direct {v1, p0, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Toggle;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/net/Uri;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 524
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 525
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_15d

    .line 526
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "\u22ef"

    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->CARD:I

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v0, v1, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 527
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$More;

    invoke-direct {v1, p0, p3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$More;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 528
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42400000    # 48.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    const/high16 v3, 0x42400000    # 48.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 529
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 530
    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 532
    :cond_15d
    return-object v4

    .line 498
    :cond_15e
    const v1, -0x1fb430

    goto/16 :goto_1b

    .line 504
    :cond_163
    sget v2, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v2, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    goto/16 :goto_62

    .line 514
    :cond_16d
    const/4 v1, 0x0

    goto/16 :goto_c4

    .line 522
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

.method startMedia()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 1940
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_c

    .line 1956
    :cond_b
    :goto_b
    return-void

    .line 1943
    :cond_c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->ready()Z

    move-result v0

    if-nez v0, :cond_17

    .line 1944
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingStart:Z

    goto :goto_b

    .line 1947
    :cond_17
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingStart:Z

    .line 1949
    :try_start_1a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->start()V

    .line 1950
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 1951
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fitAll()V

    .line 1952
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->queueNext()V
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_1a .. :try_end_2a} :catch_2b

    goto :goto_b

    .line 1953
    :catch_2b
    move-exception v0

    .line 1954
    const-string v1, "BluetensMusic.start"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_b
.end method

.method started()V
    .registers 9

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 1903
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padStartAt:J

    .line 1904
    iput v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    .line 1905
    iput-boolean v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 1906
    iput-boolean v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 1907
    iput-boolean v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->autoPaused:Z

    .line 1908
    iput-boolean v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->resuming:Z

    .line 1909
    iput-boolean v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingStart:Z

    .line 1910
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1911
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 1912
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_27
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_88

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 1913
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "music_str_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 1914
    if-le v1, v7, :cond_85

    const/4 v4, 0x2

    int-to-float v1, v1

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1915
    :goto_60
    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    if-lez v4, :cond_6a

    .line 1916
    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 1918
    :cond_6a
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maxOf:Ljava/util/Map;

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v4, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1919
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sentOf:Ljava/util/Map;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_27

    .line 1914
    :cond_85
    const/16 v1, 0xa

    goto :goto_60

    .line 1921
    :cond_88
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_91

    .line 1929
    :goto_90
    return-void

    .line 1924
    :cond_91
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->open(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 1925
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->surfaceChanged()V

    .line 1926
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->startMedia()V

    .line 1927
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;

    invoke-direct {v1, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v2, 0x28

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1928
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    goto :goto_90
.end method

.method stateOf(Landroid/net/Uri;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Z)[Ljava/lang/String;
    .registers 13

    .prologue
    const/4 v5, 0x2

    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 537
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->reading:Landroid/net/Uri;

    invoke-virtual {p1, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    if-nez p2, :cond_22

    .line 538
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

    .line 553
    :goto_21
    return-object v0

    .line 540
    :cond_22
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-ne v0, p2, :cond_6f

    .line 541
    new-array v1, v5, [Ljava/lang/String;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnWaiting:Z

    if-eqz v0, :cond_40

    const-string v0, "\u0437\u0430\u0440\u0435\u0436\u0434\u0430\u043c \u0437\u0430 \u0443\u0447\u0435\u043d\u0435\u2026"

    const-string v2, "loading to learn\u2026"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 542
    :goto_34
    aput-object v0, v1, v7

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v8

    move-object v0, v1

    .line 541
    goto :goto_21

    .line 542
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

    .line 544
    :cond_6f
    iget-boolean v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    if-eqz v0, :cond_88

    .line 545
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

    .line 547
    :cond_88
    iget-object v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-nez v0, :cond_b0

    .line 548
    new-array v1, v5, [Ljava/lang/String;

    iget-boolean v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->learnFail:Z

    if-eqz v0, :cond_a7

    const-string v0, "\u043d\u0435 \u0441\u0435 \u0447\u0443 \u2014 \u22ef \u2192 \u201e\u041a\u0430\u0440\u0442\u0430 \u043e\u0442 \u0444\u0430\u0439\u043b\u201c"

    const-string v2, "not heard \u2014 \u22ef \u2192 \u201cMap from a file\u201d"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 549
    :goto_9a
    aput-object v0, v1, v7

    sget v0, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v8

    move-object v0, v1

    .line 548
    goto/16 :goto_21

    .line 549
    :cond_a7
    const-string v0, "\u0449\u0435 \u0433\u043e \u043d\u0430\u0443\u0447\u0430"

    const-string v2, "will be learned"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_9a

    .line 551
    :cond_b0
    iget-object v0, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v0

    div-int/lit16 v2, v0, 0x3e8

    .line 552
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

    .line 553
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

    .line 552
    :cond_125
    const-string v0, ""

    goto :goto_e5
.end method

.method stepAllMax(I)V
    .registers 10

    .prologue
    const/4 v2, 0x1

    .line 2277
    const/4 v0, 0x0

    .line 2278
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v1, v0

    :cond_b
    :goto_b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_55

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2279
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v4, :cond_b

    .line 2282
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maxFor(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;)I

    move-result v4

    .line 2283
    if-lez p1, :cond_2f

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    if-lez v5, :cond_2f

    iget v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    if-lt v4, v5, :cond_2f

    move v1, v2

    .line 2285
    goto :goto_b

    .line 2287
    :cond_2f
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maxOf:Ljava/util/Map;

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    const/16 v7, 0x3c

    add-int/2addr v4, p1

    invoke-static {v7, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2288
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v5

    invoke-virtual {v4, v0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->renderPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    goto :goto_b

    .line 2290
    :cond_55
    if-eqz v1, :cond_6a

    if-lez p1, :cond_6a

    .line 2291
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\ud83d\udd12 \u041a\u043e\u0439\u0442\u043e \u0435 \u043d\u0430 \u0442\u0430\u0432\u0430\u043d\u0430 \u0441\u0438, \u043e\u0441\u0442\u0430\u0432\u0430 \u0442\u0430\u043c."

    const-string v2, "\ud83d\udd12 Whoever is at their limit stays there."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 2292
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 2294
    :cond_6a
    return-void
.end method

.method stepMax(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V
    .registers 7

    .prologue
    .line 2261
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maxFor(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;)I

    move-result v0

    .line 2262
    if-lez p2, :cond_6c

    iget v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    if-lez v1, :cond_6c

    iget v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    if-lt v0, v1, :cond_6c

    .line 2263
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0422\u0430\u0432\u0430\u043d\u044a\u0442 \u043d\u0430 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->name:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0435 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2014 \u0434\u043e\u043a\u043e\u0441\u043d\u0438 \ud83d\udd12, \u0437\u0430 \u0434\u0430 \u0433\u043e \u043c\u0430\u0445\u043d\u0435\u0448."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->name:Landroid/widget/TextView;

    .line 2264
    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\'s limit is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u2014 tap \ud83d\udd12 to lift it."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2263
    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 2265
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 2274
    :goto_6b
    return-void

    .line 2268
    :cond_6c
    const/4 v1, 0x1

    const/16 v2, 0x3c

    add-int/2addr v0, p2

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 2269
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maxOf:Ljava/util/Map;

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2270
    if-gez p2, :cond_89

    .line 2271
    iput v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    .line 2273
    :cond_89
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->renderPad(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;I)V

    goto :goto_6b
.end method

.method stopped()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 2366
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 2367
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

    .line 2368
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x1

    if-le v1, v3, :cond_11

    .line 2369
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

    .line 2372
    :cond_5b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2373
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->releasePlayers()V

    .line 2374
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->closeFull()V

    .line 2375
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    .line 2376
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingStart:Z

    .line 2377
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    .line 2378
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->playing:Z

    .line 2379
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_78
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2380
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iput-boolean v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->quietStr:Z

    goto :goto_78

    .line 2382
    :cond_8b
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->planTok:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->planTok:I

    .line 2383
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPhrase:I

    .line 2384
    return-void
.end method

.method store(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V
    .registers 16

    .prologue
    const/4 v7, 0x0

    .line 1400
    iget v6, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->length:I

    .line 1401
    new-array v3, v6, [F

    .line 1402
    new-array v4, v6, [F

    .line 1403
    new-array v5, v6, [F

    move v1, v7

    .line 1404
    :goto_a
    if-ge v1, v6, :cond_3b

    .line 1405
    iget-object v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->loudRms:[F

    aget v0, v0, v1

    float-to-double v8, v0

    .line 1406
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

    .line 1407
    iget-object v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->rhythm:[F

    aget v0, v0, v1

    aput v0, v4, v1

    .line 1408
    iget-object v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    if-eqz v0, :cond_38

    iget-object v0, p2, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;->tone:[F

    aget v0, v0, v1

    :goto_2f
    aput v0, v5, v1

    .line 1404
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_a

    .line 1406
    :cond_35
    const/high16 v0, -0x3d380000    # -100.0f

    goto :goto_1f

    .line 1408
    :cond_38
    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_2f

    .line 1411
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

    .line 1415
    :goto_4b
    invoke-static {v3, v4, v5, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->analyse([F[F[FI)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    move-result-object v0

    iput-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    .line 1416
    iput-boolean v7, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->failed:Z

    .line 1417
    return-void

    .line 1412
    :catch_54
    move-exception v0

    .line 1413
    const-string v1, "BluetensMusic.store"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4b
.end method

.method surfaceChanged()V
    .registers 3

    .prologue
    .line 1932
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v0, :cond_14

    .line 1933
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->current()Landroid/view/Surface;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->surface(Landroid/view/Surface;)V

    .line 1934
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fitAll()V

    .line 1936
    :cond_14
    return-void
.end method

.method syncChange(I)V
    .registers 7

    .prologue
    .line 2387
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    .line 2388
    const/16 v1, -0x12c

    const/16 v2, 0x12c

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    mul-int/lit8 v4, p1, 0xa

    add-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    .line 2389
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    if-ne v1, v0, :cond_1a

    .line 2397
    :cond_19
    :goto_19
    return-void

    .line 2392
    :cond_1a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "groove_trim"

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2393
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderInfo()V

    .line 2394
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-eqz v0, :cond_19

    .line 2395
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u043f\u043e\u043f\u0440\u0430\u0432\u043a\u0430 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->replan(Ljava/lang/String;)V

    goto :goto_19
.end method

.method thumb(Ljava/lang/String;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;II)Landroid/view/View;
    .registers 14

    .prologue
    const/4 v8, -0x1

    const/high16 v4, 0x41200000    # 10.0f

    const/4 v7, 0x1

    const v6, -0x1fb430

    const/4 v3, 0x0

    .line 812
    new-instance v1, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 813
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 814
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

    .line 815
    invoke-virtual {v1, v7}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 816
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_60

    .line 817
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->thumbs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 818
    if-eqz v0, :cond_4a

    .line 819
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_41
    move-object v0, v1

    .line 834
    :goto_42
    return-object v0

    .line 814
    :cond_43
    const/16 v0, 0x33

    invoke-static {v6, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v0

    goto :goto_1f

    .line 821
    :cond_4a
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 822
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;

    invoke-direct {v2, p0, p1, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Thumb;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;Landroid/widget/ImageView;)V

    const-string v3, "xems-yt-thumb"

    invoke-direct {v0, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 823
    invoke-virtual {v0, v7}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 824
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_41

    .line 828
    :cond_60
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 829
    const/16 v0, 0x33

    invoke-static {v6, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->alpha(II)I

    move-result v0

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v0, v2, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 830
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

    .line 832
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 833
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v1

    .line 834
    goto :goto_42

    .line 830
    :cond_b3
    const-string v0, "\u266a"

    goto :goto_87
.end method

.method thumbed(Ljava/lang/String;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .registers 5

    .prologue
    .line 864
    if-nez p3, :cond_3

    .line 871
    :cond_2
    :goto_2
    return-void

    .line 867
    :cond_3
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->thumbs:Ljava/util/Map;

    invoke-interface {v0, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 868
    invoke-virtual {p2}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 869
    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_2
.end method

.method titled(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 1274
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_7

    .line 1290
    :cond_6
    :goto_6
    return-void

    .line 1277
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

    .line 1278
    const/4 v2, 0x0

    aget-object v2, v0, v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 1279
    const/4 v2, 0x1

    aput-object p2, v0, v2

    goto :goto_d

    .line 1282
    :cond_26
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1283
    if-eqz v0, :cond_3a

    .line 1284
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 1286
    :cond_3a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->saveYt()V

    .line 1287
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->closed:Z

    if-nez v0, :cond_6

    .line 1288
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->fillPrograms()V

    goto :goto_6
.end method

.method toggle(Landroid/net/Uri;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 1470
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_b

    .line 1486
    :cond_a
    :goto_a
    return-void

    .line 1473
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_34

    .line 1474
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_2f

    .line 1475
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u0414\u043e 10 \u0437\u0430\u043f\u0438\u0441\u0430 \u0432 \u043f\u043b\u0435\u0439\u043b\u0438\u0441\u0442\u0430."

    const-string v2, "Up to 10 items."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1476
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    goto :goto_a

    .line 1479
    :cond_2f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1481
    :cond_34
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tracks:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    .line 1482
    if-eqz v0, :cond_44

    .line 1483
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->name:Ljava/lang/String;

    .line 1485
    :cond_44
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_a
.end method

.method totalMs()J
    .registers 6

    .prologue
    .line 288
    const-wide/16 v0, 0x0

    .line 289
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v2, :cond_21

    .line 290
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-wide v2, v0

    :goto_d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;

    .line 291
    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    int-to-long v0, v0

    add-long/2addr v0, v2

    move-wide v2, v0

    .line 292
    goto :goto_d

    :cond_21
    move-wide v2, v0

    .line 294
    :cond_22
    return-wide v2
.end method

.method tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;
    .registers 5

    .prologue
    .line 239
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    if-nez v0, :cond_16

    .line 240
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeEvents;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$TubeEvents;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->prefs:Landroid/content/SharedPreferences;

    invoke-direct {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;-><init>(Landroid/app/Activity;Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;Landroid/content/SharedPreferences;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    .line 242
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

    .line 781
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 782
    const/high16 v1, -0x1000000

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2, v4, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 783
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->attach(Landroid/view/ViewGroup;Landroid/view/ViewGroup$LayoutParams;)V

    .line 785
    if-eqz p1, :cond_64

    .line 786
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v2, "\u26f6"

    const/high16 v3, -0x67000000

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/16 v5, 0x30

    invoke-static {v1, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    .line 787
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Full;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 788
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v4

    const v5, 0x800035

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 789
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 790
    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 791
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 793
    :cond_64
    return-object v0
.end method

.method uploadLeft()I
    .registers 2

    .prologue
    .line 351
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->baseLeft()I

    move-result v0

    return v0
.end method

.method uploadOne(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;ILjava/lang/String;)V
    .registers 11

    .prologue
    const/4 v3, 0x1

    .line 1834
    invoke-virtual {p0, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->missing(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)[Ljava/lang/Object;

    move-result-object v1

    .line 1835
    if-nez v1, :cond_8

    .line 1851
    :cond_7
    :goto_7
    return-void

    .line 1838
    :cond_8
    const/4 v0, 0x0

    aget-object v0, v1, v0

    check-cast v0, Ljava/lang/String;

    .line 1839
    aget-object v1, v1, v3

    check-cast v1, [B

    .line 1840
    invoke-virtual {p1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->sending(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7

    iget-boolean v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->uploading:Z

    if-nez v2, :cond_7

    .line 1843
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "#"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "#"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->md5([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1844
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tries:Ljava/util/Map;

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 1845
    if-eqz v2, :cond_5c

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v6, 0x3

    if-lt v5, v6, :cond_5c

    .line 1846
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->padFail:Ljava/util/Map;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, p3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    .line 1849
    :cond_5c
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tries:Ljava/util/Map;

    if-eqz v2, :cond_71

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    :goto_66
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v5, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1850
    invoke-virtual {p1, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->upload(Ljava/lang/String;[B)V

    goto :goto_7

    :cond_71
    move v2, v3

    .line 1849
    goto :goto_66
.end method

.method view(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;
    .registers 11

    .prologue
    .line 1140
    if-eqz p1, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->parts:Ljava/util/List;

    if-eqz v0, :cond_a

    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    if-nez v0, :cond_c

    .line 1141
    :cond_a
    const/4 v0, 0x0

    .line 1168
    :goto_b
    return-object v0

    .line 1143
    :cond_c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 1144
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;-><init>()V

    .line 1145
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->song:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v0

    iput v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    .line 1146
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

    .line 1147
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->track:I

    if-ne v1, v3, :cond_25

    .line 1150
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

    .line 1151
    iget v6, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v7, 0x4

    if-eq v6, v7, :cond_3d

    .line 1154
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    invoke-direct {v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;-><init>()V

    .line 1155
    iget v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->fromMs:I

    iget v8, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    add-int/2addr v7, v8

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v8, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    sub-int/2addr v7, v8

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    .line 1156
    iget v7, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    .line 1157
    iget v7, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    .line 1158
    iget v7, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    .line 1159
    iget v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    iput v1, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    .line 1160
    iget-object v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3d

    .line 1162
    :cond_75
    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    add-int/2addr v1, v5

    iput v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    .line 1163
    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    add-int/2addr v1, v5

    iput v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    .line 1164
    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    add-int/2addr v1, v5

    iput v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    .line 1165
    iget v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->coarse:I

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Part;->r:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->coarse:I

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->coarse:I

    goto :goto_25

    .line 1167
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

    .line 1168
    goto/16 :goto_b

    .line 1167
    :cond_b8
    const/4 v0, 0x0

    goto :goto_b3
.end method

.method watch()V
    .registers 21

    .prologue
    .line 2022
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v2, :cond_9

    .line 2091
    :goto_8
    return-void

    .line 2025
    :cond_9
    move-object/from16 v0, p0

    iget v12, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->token:I

    .line 2026
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pendingStart:Z

    if-eqz v2, :cond_26

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v2, :cond_26

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->ready()Z

    move-result v2

    if-eqz v2, :cond_26

    .line 2027
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->startMedia()V

    .line 2029
    :cond_26
    invoke-static {}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nowMs()J

    move-result-wide v8

    .line 2030
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    if-eqz v2, :cond_b9

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-nez v2, :cond_b9

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;->playing()Z

    move-result v2

    if-eqz v2, :cond_b9

    const/4 v2, 0x1

    move v10, v2

    .line 2031
    :goto_42
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->current()Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    move-result-object v4

    .line 2032
    if-eqz v4, :cond_bc

    iget-object v5, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->score:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;

    .line 2033
    :goto_4a
    const/4 v11, 0x0

    .line 2034
    const-wide/16 v6, 0x0

    .line 2035
    if-eqz v10, :cond_2a1

    if-eqz v5, :cond_2a1

    .line 2036
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->heardNow()D

    move-result-wide v6

    .line 2037
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeardAt:J

    const-wide/16 v14, 0x0

    cmp-long v2, v2, v14

    if-lez v2, :cond_be

    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:D

    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeardAt:J

    sub-long v14, v8, v14

    long-to-double v14, v14

    add-double/2addr v2, v14

    sub-double v2, v6, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    const-wide v14, 0x406f400000000000L    # 250.0

    cmpl-double v2, v2, v14

    if-lez v2, :cond_be

    const/4 v2, 0x1

    .line 2038
    :goto_7b
    if-nez v2, :cond_87

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    move-object/from16 v0, p0

    iget v13, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->planSong:I

    if-eq v3, v13, :cond_90

    .line 2039
    :cond_87
    if-eqz v2, :cond_c0

    const-string v2, "\u043f\u0435\u0440\u0435\u043c\u043e\u0442\u043a\u0430 / \u043f\u0430\u0443\u0437\u0430"

    :goto_8b
    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->replan(Ljava/lang/String;)V

    .line 2041
    :cond_90
    move-object/from16 v0, p0

    iput-wide v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeard:D

    .line 2042
    move-object/from16 v0, p0

    iput-wide v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeardAt:J

    move-object/from16 v3, p0

    .line 2043
    invoke-virtual/range {v3 .. v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->plan(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;DJ)V

    .line 2044
    iget-object v2, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->drive:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;

    if-eqz v2, :cond_c3

    .line 2045
    iget-object v2, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->grid:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;

    iget-wide v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->beatMs:D

    double-to-int v13, v2

    .line 2046
    const/4 v3, 0x0

    move v2, v11

    :goto_a8
    if-ge v3, v13, :cond_c4

    .line 2047
    iget-object v11, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;->drive:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;

    double-to-int v14, v6

    add-int/2addr v14, v3

    invoke-static {v11, v14}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive;->level(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;I)I

    move-result v11

    invoke-static {v2, v11}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 2046
    add-int/lit8 v3, v3, 0x14

    goto :goto_a8

    .line 2030
    :cond_b9
    const/4 v2, 0x0

    move v10, v2

    goto :goto_42

    .line 2032
    :cond_bc
    const/4 v5, 0x0

    goto :goto_4a

    .line 2037
    :cond_be
    const/4 v2, 0x0

    goto :goto_7b

    .line 2039
    :cond_c0
    const-string v2, "\u043d\u043e\u0432 \u0437\u0430\u043f\u0438\u0441"

    goto :goto_8b

    :cond_c3
    move v2, v11

    :cond_c4
    move v11, v2

    .line 2054
    :cond_c5
    :goto_c5
    move-object/from16 v0, p0

    iput v11, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->liveLevel:I

    .line 2055
    if-eqz v10, :cond_183

    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastNote:J

    sub-long v2, v8, v2

    const-wide/16 v14, 0x3e8

    cmp-long v2, v2, v14

    if-ltz v2, :cond_183

    if-eqz v5, :cond_183

    .line 2056
    move-object/from16 v0, p0

    iput-wide v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastNote:J

    .line 2057
    invoke-virtual {v5, v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->phraseAt(D)I

    move-result v3

    .line 2058
    if-ltz v3, :cond_2b8

    invoke-virtual {v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->phrases()I

    move-result v2

    if-ge v3, v2, :cond_2b8

    iget-object v2, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->phraseOf:[I

    aget v2, v2, v3

    .line 2059
    :goto_ed
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v13, "\u266a %.2f s \u00b7 %.1f BPM \u00b7 \u0444\u0440\u0430\u0437\u0430 %d/%d [%s] \u00b7 \u0441\u0442\u0430\u0440\u0442 \u0441\u043b\u0435\u0434 %.1f s \u00b7 \u0441\u0442\u0430\u0440\u0442\u043e\u0432\u0435 %d (\u043f\u0440\u043e\u043f\u0443\u0441\u043d\u0430\u0442\u0438 %d) \u00b7 \u043f\u043e\u043f\u0440\u0430\u0432\u043a\u0430 %+d ms \u00b7 \u0447\u0430\u0441\u043e\u0432\u043d\u0438\u043a %s \u00b7 \u043d\u0438\u0432\u043e %d"

    const/16 v14, 0xb

    new-array v14, v14, [Ljava/lang/Object;

    const/4 v15, 0x0

    const-wide v16, 0x408f400000000000L    # 1000.0

    div-double v6, v6, v16

    .line 2060
    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    aput-object v6, v14, v15

    const/4 v6, 0x1

    iget-object v7, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->grid:Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;

    iget v7, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Grid;->bpm:F

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    aput-object v7, v14, v6

    const/4 v6, 0x2

    add-int/lit8 v3, v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v14, v6

    const/4 v3, 0x3

    invoke-virtual {v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove$Score;->phrases()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v14, v3

    const/4 v3, 0x4

    if-gez v2, :cond_2bb

    const-string v2, "\u2014"

    :goto_127
    aput-object v2, v14, v3

    const/4 v2, 0x5

    const-wide/16 v6, 0x0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextStartAt:J

    move-wide/from16 v16, v0

    sub-long v16, v16, v8

    .line 2061
    move-wide/from16 v0, v16

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    long-to-double v6, v6

    const-wide v16, 0x408f400000000000L    # 1000.0

    div-double v6, v6, v16

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    aput-object v3, v14, v2

    const/4 v2, 0x6

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->starts:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v14, v2

    const/4 v2, 0x7

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->missed:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v14, v2

    const/16 v2, 0x8

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->syncMs:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v14, v2

    const/16 v2, 0x9

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->clockSrc:Ljava/lang/String;

    aput-object v3, v14, v2

    const/16 v2, 0xa

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v14, v2

    .line 2059
    invoke-static {v4, v13, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->note(Ljava/lang/String;)V

    .line 2064
    :cond_183
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextStartAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_198

    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextStartAt:J

    sub-long/2addr v2, v8

    const-wide/16 v4, 0x12c

    cmp-long v2, v2, v4

    if-lez v2, :cond_2d0

    :cond_198
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastStartAt:J

    sub-long v2, v8, v2

    const-wide/16 v4, 0x96

    cmp-long v2, v2, v4

    if-lez v2, :cond_2d0

    const/4 v2, 0x1

    move v5, v2

    .line 2065
    :goto_1a6
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_1b0
    :goto_1b0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2db

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 2066
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v13, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    .line 2067
    iget-boolean v3, v13, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v3, :cond_1b0

    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->state:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1b0

    .line 2070
    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->maxFor(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;)I

    move-result v14

    .line 2071
    if-eqz v10, :cond_2d4

    invoke-static {v11, v14}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->strength(II)I

    move-result v3

    move v6, v3

    .line 2072
    :goto_1d8
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sentOf:Ljava/util/Map;

    iget-object v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 2073
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sentAt:Ljava/util/Map;

    iget-object v15, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v15, v15, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v4, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    .line 2074
    if-eqz v5, :cond_230

    if-eqz v3, :cond_1fe

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eq v3, v6, :cond_230

    :cond_1fe
    const/4 v3, 0x1

    if-eq v6, v3, :cond_20f

    if-eqz v4, :cond_20f

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    sub-long v16, v8, v16

    const-wide/16 v18, 0x190

    cmp-long v3, v16, v18

    if-ltz v3, :cond_230

    .line 2075
    :cond_20f
    invoke-virtual {v13, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength(I)V

    .line 2076
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sentOf:Ljava/util/Map;

    iget-object v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2077
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->sentAt:Ljava/util/Map;

    iget-object v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v3, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2079
    :cond_230
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    iget-object v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 2080
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->strongest:Ljava/util/Map;

    iget-object v6, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v6, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    if-eqz v3, :cond_2d8

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :goto_24c
    invoke-static {v3, v14}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2082
    if-eqz v10, :cond_1b0

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->order:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1b0

    invoke-virtual {v13}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->idle()Z

    move-result v3

    if-eqz v3, :cond_1b0

    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastStartAt:J

    sub-long v14, v8, v14

    const-wide/16 v16, 0xc8

    cmp-long v3, v14, v16

    if-lez v3, :cond_1b0

    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextStartAt:J

    const-wide/16 v16, 0x0

    cmp-long v3, v14, v16

    if-eqz v3, :cond_290

    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextStartAt:J

    sub-long/2addr v14, v8

    const-wide/16 v16, 0x9c4

    cmp-long v3, v14, v16

    if-lez v3, :cond_1b0

    .line 2084
    :cond_290
    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->song:I

    add-int/lit8 v3, v3, 0x1

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->mac:Ljava/lang/String;

    move-object/from16 v0, p0

    invoke-virtual {v0, v13, v3, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->uploadOne(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;ILjava/lang/String;)V

    goto/16 :goto_1b0

    .line 2050
    :cond_2a1
    move-object/from16 v0, p0

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->nextPhrase:I

    const/high16 v3, -0x80000000

    if-eq v2, v3, :cond_c5

    .line 2051
    const-string v2, "\u043f\u0430\u0443\u0437\u0430"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->replan(Ljava/lang/String;)V

    .line 2052
    const-wide/16 v2, 0x0

    move-object/from16 v0, p0

    iput-wide v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->lastHeardAt:J

    goto/16 :goto_c5

    .line 2058
    :cond_2b8
    const/4 v2, -0x1

    goto/16 :goto_ed

    .line 2060
    :cond_2bb
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "P"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_127

    .line 2064
    :cond_2d0
    const/4 v2, 0x0

    move v5, v2

    goto/16 :goto_1a6

    .line 2071
    :cond_2d4
    const/4 v3, 0x1

    move v6, v3

    goto/16 :goto_1d8

    .line 2080
    :cond_2d8
    const/4 v3, 0x0

    goto/16 :goto_24c

    .line 2087
    :cond_2db
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->headNow()V

    .line 2088
    invoke-virtual/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->renderClock()V

    .line 2089
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->video:Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->renderFull()V

    .line 2090
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->main:Landroid/os/Handler;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;

    move-object/from16 v0, p0

    invoke-direct {v3, v0, v12}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Watch;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;I)V

    const-wide/16 v4, 0x14

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_8
.end method

.method ytAdd()V
    .registers 6

    .prologue
    const/4 v2, 0x0

    .line 1174
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_c

    .line 1197
    :cond_b
    :goto_b
    return-void

    .line 1177
    :cond_c
    const-string v1, ""

    .line 1179
    :try_start_e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v3, "clipboard"

    invoke-virtual {v0, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1180
    if-eqz v0, :cond_5c

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    .line 1181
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

    .line 1182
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

    .line 1186
    :goto_48
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->idOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1187
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_61

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->hasYt(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_61

    .line 1188
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytAdded(Ljava/lang/String;)V

    goto :goto_b

    :cond_5c
    move-object v0, v2

    .line 1180
    goto :goto_20

    .line 1184
    :catch_5e
    move-exception v0

    move-object v0, v1

    goto :goto_48

    .line 1191
    :cond_61
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1192
    const-string v1, "https://youtu.be/\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1193
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1194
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

    .line 1195
    invoke-static {v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtTyped;

    invoke-direct {v4, p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$YtTyped;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Landroid/widget/EditText;)V

    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043a\u0430\u0437"

    const-string v3, "Cancel"

    .line 1196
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

    .line 1209
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xb

    if-eq v0, v1, :cond_1c

    .line 1210
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u0422\u043e\u0432\u0430 \u043d\u0435 \u0435 \u043b\u0438\u043d\u043a \u043a\u044a\u043c \u043a\u043b\u0438\u043f \u0432 YouTube."

    const-string v2, "That is not a YouTube clip link."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1211
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V

    .line 1227
    :goto_1b
    return-void

    .line 1214
    :cond_1c
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->hasYt(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_45

    .line 1215
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    aput-object p1, v1, v3

    const-string v2, ""

    aput-object v2, v1, v4

    invoke-interface {v0, v3, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1216
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->saveYt()V

    .line 1217
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Title;

    invoke-direct {v1, p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Title;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;Ljava/lang/String;)V

    const-string v2, "xems-yt-title"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1218
    invoke-virtual {v0, v4}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1219
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1221
    :cond_45
    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1222
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_60

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0xa

    if-ge v1, v2, :cond_60

    .line 1223
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1225
    :cond_60
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1226
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_1b
.end method

.method ytForget(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 1238
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->running:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->learnTrack:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab$Track;

    if-eqz v0, :cond_b

    .line 1249
    :cond_a
    :goto_a
    return-void

    .line 1241
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_14
    if-ltz v1, :cond_30

    .line 1242
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 1243
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytItems:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1241
    :cond_2c
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_14

    .line 1246
    :cond_30
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->saveYt()V

    .line 1247
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->list:Ljava/util/List;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->ytUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1248
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->changed()V

    goto :goto_a
.end method

.method ytName(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v3, 0x1

    .line 1293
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

    .line 1294
    const/4 v2, 0x0

    aget-object v2, v0, v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    aget-object v2, v0, v3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_7

    .line 1295
    aget-object v0, v0, v3

    .line 1298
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
