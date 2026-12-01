.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;
.super Ljava/lang/Object;
.source "BluetensTube.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Bridge;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Chrome;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$End;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Rows;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;
    }
.end annotation


# static fields
.field static final ID:Ljava/util/regex/Pattern;

.field static final S_AD:I = 0x5

.field static final S_BUFFERING:I = 0x4

.field static final S_ENDED:I = 0x6

.field static final S_ERROR:I = 0x7

.field static final S_LOADING:I = 0x1

.field static final S_NONE:I = 0x0

.field static final S_PLAYING:I = 0x3

.field static final S_READY:I = 0x2


# instance fields
.field final a:Landroid/app/Activity;

.field anchorMs:D

.field anchorWall:J

.field consent:Z

.field docStart:Z

.field durMs:D

.field heard:J

.field final l:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;

.field lBass:[F

.field lCount:I

.field lLoud:[F

.field lMid:[F

.field lSet:[Z

.field lTreble:[F

.field latencyMs:I

.field learnId:Ljava/lang/String;

.field learning:Z

.field loaded:Ljava/lang/String;

.field final main:Landroid/os/Handler;

.field final prefs:Landroid/content/SharedPreferences;

.field rate:D

.field script:Ljava/lang/String;

.field startAsked:J

.field startFrom:D

.field state:I

.field title:Ljava/lang/String;

.field videoId:Ljava/lang/String;

.field web:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 50
    const-string v0, "(?:youtu\\.be/|[?&]v=|/shorts/|/embed/|/live/|/v/)([A-Za-z0-9_-]{11})(?![A-Za-z0-9_-])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->ID:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;Landroid/content/SharedPreferences;)V
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->main:Landroid/os/Handler;

    .line 59
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->script:Ljava/lang/String;

    .line 60
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->loaded:Ljava/lang/String;

    .line 63
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->videoId:Ljava/lang/String;

    .line 64
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->title:Ljava/lang/String;

    .line 66
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->rate:D

    .line 76
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learnId:Ljava/lang/String;

    .line 77
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    new-array v0, v2, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lBass:[F

    new-array v0, v2, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lMid:[F

    new-array v0, v2, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lTreble:[F

    .line 78
    new-array v0, v2, [Z

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lSet:[Z

    .line 83
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->a:Landroid/app/Activity;

    .line 84
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->l:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;

    .line 85
    iput-object p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->prefs:Landroid/content/SharedPreferences;

    .line 86
    const-string v0, "yt_latency"

    const/16 v1, 0x96

    invoke-interface {p3, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->latencyMs:I

    .line 87
    return-void
.end method

.method static idOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 91
    if-nez p0, :cond_5

    .line 92
    const-string v0, ""

    .line 99
    :cond_4
    :goto_4
    return-object v0

    .line 94
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 95
    const-string v1, "[A-Za-z0-9_-]{11}"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 98
    sget-object v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->ID:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 99
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_23

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_23
    const-string v0, ""

    goto :goto_4
.end method


# virtual methods
.method attach(Landroid/view/ViewGroup;Landroid/view/ViewGroup$LayoutParams;)V
    .registers 5

    .prologue
    .line 142
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web()Landroid/webkit/WebView;

    move-result-object v1

    .line 143
    invoke-virtual {v1}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-ne v0, p1, :cond_b

    .line 150
    :goto_a
    return-void

    .line 146
    :cond_b
    invoke-virtual {v1}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1c

    .line 147
    invoke-virtual {v1}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 149
    :cond_1c
    invoke-virtual {p1, v1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_a
.end method

.method destroy()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 346
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    .line 347
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_2a

    .line 349
    :try_start_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1e

    .line 350
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 352
    :cond_1e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    const-string v1, "about:blank"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 353
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_2a} :catch_34

    .line 357
    :cond_2a
    :goto_2a
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    .line 358
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->loaded:Ljava/lang/String;

    .line 359
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    .line 360
    return-void

    .line 354
    :catch_34
    move-exception v0

    goto :goto_2a
.end method

.method durationMs()I
    .registers 3

    .prologue
    .line 196
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->durMs:D

    double-to-int v0, v0

    return v0
.end method

.method grow(I)V
    .registers 4

    .prologue
    .line 259
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    array-length v0, v0

    if-gt p1, v0, :cond_6

    .line 268
    :goto_5
    return-void

    .line 262
    :cond_6
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 263
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    .line 264
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lBass:[F

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lBass:[F

    .line 265
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lMid:[F

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lMid:[F

    .line 266
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lTreble:[F

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lTreble:[F

    .line 267
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lSet:[Z

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([ZI)[Z

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lSet:[Z

    goto :goto_5
.end method

.method js(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 200
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_1d

    .line 201
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "window.XEMSYT && "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 203
    :cond_1d
    return-void
.end method

.method learn(Ljava/lang/String;Z)V
    .registers 6

    .prologue
    const/16 v2, 0x1000

    .line 208
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    .line 209
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learnId:Ljava/lang/String;

    .line 210
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lCount:I

    .line 211
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->heard:J

    .line 212
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    .line 213
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lBass:[F

    .line 214
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lMid:[F

    .line 215
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lTreble:[F

    .line 216
    new-array v0, v2, [Z

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lSet:[Z

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "XEMSYT.learn(2,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->js(Ljava/lang/String;)V

    .line 218
    return-void
.end method

.method learnEnd()V
    .registers 9

    .prologue
    const-wide/16 v6, 0x0

    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 271
    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    if-nez v2, :cond_9

    .line 296
    :goto_8
    return-void

    .line 274
    :cond_9
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    .line 275
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learnId:Ljava/lang/String;

    .line 276
    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->heard:J

    cmp-long v3, v4, v6

    if-eqz v3, :cond_19

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lCount:I

    const/16 v4, 0x32

    if-ge v3, v4, :cond_2a

    .line 277
    :cond_19
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->l:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->heard:J

    cmp-long v0, v4, v6

    if-nez v0, :cond_27

    const-string v0, "silent"

    :goto_23
    invoke-interface {v3, p0, v2, v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;->onLearned(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;Ljava/lang/String;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V

    goto :goto_8

    :cond_27
    const-string v0, "short"

    goto :goto_23

    .line 281
    :cond_2a
    :goto_2a
    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lCount:I

    if-ge v0, v3, :cond_61

    .line 282
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lSet:[Z

    aget-boolean v3, v3, v0

    if-nez v3, :cond_5e

    if-lez v0, :cond_5e

    .line 283
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    add-int/lit8 v5, v0, -0x1

    aget v4, v4, v5

    aput v4, v3, v0

    .line 284
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lBass:[F

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lBass:[F

    add-int/lit8 v5, v0, -0x1

    aget v4, v4, v5

    aput v4, v3, v0

    .line 285
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lMid:[F

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lMid:[F

    add-int/lit8 v5, v0, -0x1

    aget v4, v4, v5

    aput v4, v3, v0

    .line 286
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lTreble:[F

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lTreble:[F

    add-int/lit8 v5, v0, -0x1

    aget v4, v4, v5

    aput v4, v3, v0

    .line 281
    :cond_5e
    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    .line 291
    :cond_61
    :try_start_61
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lBass:[F

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lMid:[F

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lTreble:[F

    iget v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lCount:I

    invoke-static {v0, v3, v4, v5, v6}, Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine;->fromBuckets([F[F[F[FI)Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;
    :try_end_6e
    .catch Ljava/lang/Throwable; {:try_start_61 .. :try_end_6e} :catch_79

    move-result-object v0

    .line 295
    :goto_6f
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->l:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;

    if-nez v0, :cond_81

    const-string v1, "engine"

    :goto_75
    invoke-interface {v3, p0, v2, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;->onLearned(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;Ljava/lang/String;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V

    goto :goto_8

    .line 292
    :catch_79
    move-exception v0

    .line 293
    const-string v3, "BluetensTube.learnEnd"

    invoke-static {v3, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v0, v1

    goto :goto_6f

    .line 295
    :cond_81
    const-string v1, ""

    goto :goto_75
.end method

.method learnShare()F
    .registers 7

    .prologue
    .line 300
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->durMs:D

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-lez v0, :cond_19

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lCount:I

    int-to-double v2, v2

    const-wide/high16 v4, 0x4034000000000000L    # 20.0

    mul-double/2addr v2, v4

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->durMs:D

    div-double/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    double-to-float v0, v0

    :goto_18
    return v0

    :cond_19
    const/4 v0, 0x0

    goto :goto_18
.end method

.method load(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 153
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->loaded:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    const/4 v1, 0x7

    if-eq v0, v1, :cond_e

    .line 161
    :goto_d
    return-void

    .line 156
    :cond_e
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->loaded:Ljava/lang/String;

    .line 157
    const/4 v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    .line 158
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->videoId:Ljava/lang/String;

    .line 159
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorMs:D

    .line 160
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web()Landroid/webkit/WebView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://m.youtube.com/watch?v="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_d
.end method

.method pause()V
    .registers 2

    .prologue
    .line 174
    const-string v0, "XEMSYT.pause()"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->js(Ljava/lang/String;)V

    .line 175
    return-void
.end method

.method play()V
    .registers 3

    .prologue
    .line 168
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->startAsked:J

    .line 169
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorMs:D

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->startFrom:D

    .line 170
    const-string v0, "XEMSYT.play()"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->js(Ljava/lang/String;)V

    .line 171
    return-void
.end method

.method position()I
    .registers 7

    .prologue
    .line 189
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_15

    .line 190
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorMs:D

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorWall:J

    sub-long/2addr v2, v4

    long-to-double v2, v2

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->rate:D

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    double-to-int v0, v0

    .line 192
    :goto_14
    return v0

    :cond_15
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorMs:D

    double-to-int v0, v0

    goto :goto_14
.end method

.method ready(Ljava/lang/String;)Z
    .registers 4

    .prologue
    .line 164
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->videoId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->loaded:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1a

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1c

    :cond_1a
    const/4 v0, 0x1

    :goto_1b
    return v0

    :cond_1c
    const/4 v0, 0x0

    goto :goto_1b
.end method

.method report(DDIDLjava/lang/String;Ljava/lang/String;)V
    .registers 24

    .prologue
    .line 306
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 307
    iget v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    .line 308
    const-wide/16 v6, 0x0

    cmpg-double v5, p1, v6

    if-gez v5, :cond_15

    .line 309
    const/4 v2, 0x1

    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    .line 310
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->l:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;

    invoke-interface {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;->onTube(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V

    .line 343
    :cond_14
    :goto_14
    return-void

    .line 313
    :cond_15
    move/from16 v0, p5

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    .line 314
    const-wide v6, 0x408f400000000000L    # 1000.0

    mul-double v6, v6, p3

    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->durMs:D

    .line 315
    const-wide/16 v6, 0x0

    cmpl-double v5, p6, v6

    if-lez v5, :cond_c9

    :goto_28
    move-wide/from16 v0, p6

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->rate:D

    .line 316
    if-eqz p8, :cond_cd

    :goto_2e
    move-object/from16 v0, p8

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->videoId:Ljava/lang/String;

    .line 317
    if-eqz p9, :cond_4a

    invoke-virtual/range {p9 .. p9}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_4a

    .line 318
    const-string v5, "\\s*[-\u2013]\\s*YouTube\\s*$"

    const-string v6, ""

    move-object/from16 v0, p9

    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->title:Ljava/lang/String;

    .line 320
    :cond_4a
    const-wide v6, 0x408f400000000000L    # 1000.0

    mul-double/2addr v6, p1

    .line 321
    const/4 v5, 0x3

    move/from16 v0, p5

    if-ne v0, v5, :cond_dc

    .line 322
    iget-wide v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorMs:D

    iget-wide v10, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorWall:J

    sub-long v10, v2, v10

    long-to-double v10, v10

    iget-wide v12, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->rate:D

    mul-double/2addr v10, v12

    add-double/2addr v8, v10

    .line 323
    const/4 v5, 0x3

    if-ne v4, v5, :cond_6f

    sub-double v10, v6, v8

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    const-wide/high16 v12, 0x405e000000000000L    # 120.0

    cmpl-double v5, v10, v12

    if-lez v5, :cond_d1

    .line 324
    :cond_6f
    const/4 v5, 0x3

    if-eq v4, v5, :cond_b2

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->startAsked:J

    const-wide/16 v8, 0x0

    cmp-long v4, v4, v8

    if-lez v4, :cond_b2

    .line 325
    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->startFrom:D

    sub-double v4, v6, v4

    iget-wide v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->rate:D

    div-double/2addr v4, v8

    double-to-long v4, v4

    sub-long v4, v2, v4

    .line 326
    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x5dc

    iget-wide v12, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->startAsked:J

    sub-long/2addr v4, v12

    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-static {v8, v9, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    .line 327
    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->latencyMs:I

    mul-int/lit8 v5, v5, 0x3

    add-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x4

    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->latencyMs:I

    .line 328
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "yt_latency"

    iget v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->latencyMs:I

    invoke-interface {v4, v5, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 329
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->startAsked:J

    .line 331
    :cond_b2
    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorMs:D

    .line 338
    :goto_b4
    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorWall:J

    .line 339
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->l:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;

    invoke-interface {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;->onTube(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V

    .line 340
    const/4 v2, 0x6

    move/from16 v0, p5

    if-ne v0, v2, :cond_14

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    if-eqz v2, :cond_14

    .line 341
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learnEnd()V

    goto/16 :goto_14

    .line 315
    :cond_c9
    const-wide/high16 p6, 0x3ff0000000000000L    # 1.0

    goto/16 :goto_28

    .line 316
    :cond_cd
    const-string p8, ""

    goto/16 :goto_2e

    .line 333
    :cond_d1
    const-wide v4, 0x3fc3333333333333L    # 0.15

    sub-double/2addr v6, v8

    mul-double/2addr v4, v6

    add-double/2addr v4, v8

    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorMs:D

    goto :goto_b4

    .line 336
    :cond_dc
    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorMs:D

    goto :goto_b4
.end method

.method rows(Ljava/lang/String;J)V
    .registers 12

    .prologue
    const/4 v0, 0x0

    .line 228
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    if-nez v1, :cond_6

    .line 256
    :cond_5
    return-void

    .line 231
    :cond_6
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->heard:J

    invoke-static {v2, v3, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->heard:J

    .line 232
    const-string v1, ";"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    :goto_15
    if-ge v0, v2, :cond_5

    aget-object v3, v1, v0

    .line 233
    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 234
    array-length v4, v3

    const/4 v5, 0x5

    if-ge v4, v5, :cond_26

    .line 232
    :cond_23
    :goto_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    .line 238
    :cond_26
    const/4 v4, 0x0

    :try_start_27
    aget-object v4, v3, v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 239
    if-ltz v4, :cond_23

    const v5, 0x1e8480

    if-gt v4, v5, :cond_23

    .line 242
    add-int/lit8 v5, v4, 0x1

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->grow(I)V

    .line 243
    const/4 v5, 0x1

    aget-object v5, v3, v5

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    .line 244
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lSet:[Z

    aget-boolean v6, v6, v4

    if-eqz v6, :cond_4e

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    aget v6, v6, v4

    cmpg-float v6, v5, v6

    if-lez v6, :cond_23

    .line 247
    :cond_4e
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    aput v5, v6, v4

    .line 248
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lBass:[F

    const/4 v6, 0x2

    aget-object v6, v3, v6

    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    aput v6, v5, v4

    .line 249
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lMid:[F

    const/4 v6, 0x3

    aget-object v6, v3, v6

    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    aput v6, v5, v4

    .line 250
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lTreble:[F

    const/4 v6, 0x4

    aget-object v3, v3, v6

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    aput v3, v5, v4

    .line 251
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lSet:[Z

    const/4 v5, 0x1

    aput-boolean v5, v3, v4

    .line 252
    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lCount:I

    add-int/lit8 v4, v4, 0x1

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lCount:I
    :try_end_82
    .catch Ljava/lang/NumberFormatException; {:try_start_27 .. :try_end_82} :catch_83

    goto :goto_23

    .line 253
    :catch_83
    move-exception v3

    goto :goto_23
.end method

.method seek(I)V
    .registers 4

    .prologue
    .line 178
    int-to-double v0, p1

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorMs:D

    .line 179
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorWall:J

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "XEMSYT.seek("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->js(Ljava/lang/String;)V

    .line 181
    return-void
.end method

.method speed(D)V
    .registers 8

    .prologue
    .line 184
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "XEMSYT.rate(%.2f)"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->js(Ljava/lang/String;)V

    .line 185
    return-void
.end method

.method stopLearning()V
    .registers 2

    .prologue
    .line 221
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    if-eqz v0, :cond_c

    .line 222
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    .line 223
    const-string v0, "XEMSYT.unlearn()"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->js(Ljava/lang/String;)V

    .line 225
    :cond_c
    return-void
.end method

.method web()Landroid/webkit/WebView;
    .registers 8

    .prologue
    const/4 v1, 0x0

    const/4 v6, 0x1

    .line 103
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_9

    .line 104
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    .line 137
    :goto_8
    return-object v0

    .line 107
    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v2, "xems/yt-xems.js"

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 108
    invoke-virtual {v2}, Ljava/io/InputStream;->available()I

    move-result v0

    new-array v3, v0, [B

    move v0, v1

    .line 110
    :goto_1c
    array-length v4, v3

    if-ge v0, v4, :cond_27

    .line 111
    array-length v4, v3

    sub-int/2addr v4, v0

    invoke-virtual {v2, v3, v0, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    .line 112
    if-gez v4, :cond_9a

    .line 117
    :cond_27
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 118
    new-instance v2, Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "UTF-8"

    invoke-direct {v2, v3, v4, v0, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    iput-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->script:Ljava/lang/String;
    :try_end_34
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_34} :catch_9c

    .line 122
    :goto_34
    new-instance v0, Landroid/webkit/WebView;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 123
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    .line 124
    invoke-virtual {v2, v6}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 125
    invoke-virtual {v2, v6}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 126
    invoke-virtual {v2, v1}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 128
    invoke-virtual {v2}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "; wv)"

    const-string v4, ")"

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v3, " Version/4.0"

    const-string v4, ""

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 129
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    .line 130
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v1

    invoke-virtual {v1, v0, v6}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    .line 131
    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 132
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Bridge;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Bridge;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V

    const-string v2, "XemsTube"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 133
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 134
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Chrome;

    invoke-direct {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Chrome;-><init>()V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 135
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->script:Ljava/lang/String;

    const-string v2, "https://m.youtube.com"

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensDocStart;->add(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->docStart:Z

    .line 136
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    goto/16 :goto_8

    .line 115
    :cond_9a
    add-int/2addr v0, v4

    .line 116
    goto :goto_1c

    .line 119
    :catch_9c
    move-exception v0

    .line 120
    const-string v2, "BluetensTube.script"

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_34
.end method
