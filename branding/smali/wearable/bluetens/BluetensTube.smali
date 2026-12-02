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
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Info;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Rows;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Report;
    }
.end annotation


# static fields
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

.field info:Ljava/lang/String;

.field final l:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;

.field lBass:[F

.field lCount:I

.field lLoud:[F

.field lMid:[F

.field lSet:[Z

.field lTreble:[F

.field lastReport:J

.field latencyMs:I

.field learnId:Ljava/lang/String;

.field learning:Z

.field loaded:Ljava/lang/String;

.field final main:Landroid/os/Handler;

.field playAsked:J

.field final prefs:Landroid/content/SharedPreferences;

.field rate:D

.field script:Ljava/lang/String;

.field startAsked:J

.field startFrom:D

.field state:I

.field title:Ljava/lang/String;

.field url:Ljava/lang/String;

.field videoId:Ljava/lang/String;

.field web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;Landroid/content/SharedPreferences;)V
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->main:Landroid/os/Handler;

    .line 54
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->script:Ljava/lang/String;

    .line 55
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->loaded:Ljava/lang/String;

    .line 58
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->videoId:Ljava/lang/String;

    .line 59
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->title:Ljava/lang/String;

    .line 61
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->rate:D

    .line 63
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->url:Ljava/lang/String;

    .line 64
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->info:Ljava/lang/String;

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
    .registers 2

    .prologue
    .line 90
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMaps;->youtubeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method attach(Landroid/view/ViewGroup;Landroid/view/ViewGroup$LayoutParams;)V
    .registers 5

    .prologue
    .line 133
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web()Landroid/webkit/WebView;

    move-result-object v1

    .line 134
    invoke-virtual {v1}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-ne v0, p1, :cond_b

    .line 141
    :goto_a
    return-void

    .line 137
    :cond_b
    invoke-virtual {v1}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1c

    .line 138
    invoke-virtual {v1}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 140
    :cond_1c
    invoke-virtual {p1, v1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_a
.end method

.method destroy()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 348
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    .line 349
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_2a

    .line 351
    :try_start_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1e

    .line 352
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 354
    :cond_1e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    const-string v1, "about:blank"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 355
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_2a} :catch_34

    .line 359
    :cond_2a
    :goto_2a
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    .line 360
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->loaded:Ljava/lang/String;

    .line 361
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    .line 362
    return-void

    .line 356
    :catch_34
    move-exception v0

    goto :goto_2a
.end method

.method diag()Ljava/lang/String;
    .registers 11

    .prologue
    const-wide/high16 v8, 0x4024000000000000L    # 10.0

    .line 299
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lastReport:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_b7

    const-wide/16 v0, -0x1

    .line 300
    :goto_c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "== YouTube: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    if-nez v2, :cond_c3

    const-string v2, "\u043d\u044f\u043c\u0430 \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0430"

    :goto_1d
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 \u0437\u0430\u0440\u0435\u0434\u0435\u043d\u043e "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->loaded:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 \u0432\u0438\u0434\u0435\u043e "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->videoId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 \u0441\u044a\u0441\u0442\u043e\u044f\u043d\u0438\u0435 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 301
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->position()I

    move-result v3

    div-int/lit8 v3, v3, 0x64

    int-to-float v3, v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-double v4, v3

    div-double/2addr v4, v8

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->durMs:D

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-double v4, v4

    div-double/2addr v4, v8

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " s \u00b7 \u043f\u0440\u0435\u0434\u0438 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " s \u00b7 document-start "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->docStart:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 302
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->consent:Z

    if-eqz v0, :cond_c7

    const-string v0, " \u00b7 \u0421\u042a\u0413\u041b\u0410\u0421\u0418\u0415"

    :goto_8d
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 303
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->info:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_ca

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n   \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0430\u0442\u0430: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->info:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_ae
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 300
    return-object v0

    .line 299
    :cond_b7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lastReport:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    goto/16 :goto_c

    .line 300
    :cond_c3
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->url:Ljava/lang/String;

    goto/16 :goto_1d

    .line 302
    :cond_c7
    const-string v0, ""

    goto :goto_8d

    .line 303
    :cond_ca
    const-string v0, ""

    goto :goto_ae
.end method

.method durationMs()I
    .registers 3

    .prologue
    .line 188
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->durMs:D

    double-to-int v0, v0

    return v0
.end method

.method grow(I)V
    .registers 4

    .prologue
    .line 251
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    array-length v0, v0

    if-gt p1, v0, :cond_6

    .line 260
    :goto_5
    return-void

    .line 254
    :cond_6
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 255
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    .line 256
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lBass:[F

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lBass:[F

    .line 257
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lMid:[F

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lMid:[F

    .line 258
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lTreble:[F

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lTreble:[F

    .line 259
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lSet:[Z

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([ZI)[Z

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lSet:[Z

    goto :goto_5
.end method

.method js(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 192
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_1d

    .line 193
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

    .line 195
    :cond_1d
    return-void
.end method

.method learn(Ljava/lang/String;Z)V
    .registers 6

    .prologue
    const/16 v2, 0x1000

    .line 200
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    .line 201
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learnId:Ljava/lang/String;

    .line 202
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lCount:I

    .line 203
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->heard:J

    .line 204
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    .line 205
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lBass:[F

    .line 206
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lMid:[F

    .line 207
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lTreble:[F

    .line 208
    new-array v0, v2, [Z

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lSet:[Z

    .line 209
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

    .line 210
    return-void
.end method

.method learnEnd()V
    .registers 9

    .prologue
    const-wide/16 v6, 0x0

    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 263
    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    if-nez v2, :cond_9

    .line 288
    :goto_8
    return-void

    .line 266
    :cond_9
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    .line 267
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learnId:Ljava/lang/String;

    .line 268
    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->heard:J

    cmp-long v3, v4, v6

    if-eqz v3, :cond_19

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lCount:I

    const/16 v4, 0x32

    if-ge v3, v4, :cond_2a

    .line 269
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

    .line 273
    :cond_2a
    :goto_2a
    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lCount:I

    if-ge v0, v3, :cond_61

    .line 274
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lSet:[Z

    aget-boolean v3, v3, v0

    if-nez v3, :cond_5e

    if-lez v0, :cond_5e

    .line 275
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    add-int/lit8 v5, v0, -0x1

    aget v4, v4, v5

    aput v4, v3, v0

    .line 276
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lBass:[F

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lBass:[F

    add-int/lit8 v5, v0, -0x1

    aget v4, v4, v5

    aput v4, v3, v0

    .line 277
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lMid:[F

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lMid:[F

    add-int/lit8 v5, v0, -0x1

    aget v4, v4, v5

    aput v4, v3, v0

    .line 278
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lTreble:[F

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lTreble:[F

    add-int/lit8 v5, v0, -0x1

    aget v4, v4, v5

    aput v4, v3, v0

    .line 273
    :cond_5e
    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    .line 283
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

    .line 287
    :goto_6f
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->l:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;

    if-nez v0, :cond_81

    const-string v1, "engine"

    :goto_75
    invoke-interface {v3, p0, v2, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;->onLearned(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;Ljava/lang/String;Lcom/isaigu/gymapp/train/utils/MusicPlayerEngine$Envelope;Ljava/lang/String;)V

    goto :goto_8

    .line 284
    :catch_79
    move-exception v0

    .line 285
    const-string v3, "BluetensTube.learnEnd"

    invoke-static {v3, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v0, v1

    goto :goto_6f

    .line 287
    :cond_81
    const-string v1, ""

    goto :goto_75
.end method

.method learnShare()F
    .registers 7

    .prologue
    .line 292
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
    .line 144
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->loaded:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    const/4 v1, 0x7

    if-eq v0, v1, :cond_e

    .line 152
    :goto_d
    return-void

    .line 147
    :cond_e
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->loaded:Ljava/lang/String;

    .line 148
    const/4 v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    .line 149
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->videoId:Ljava/lang/String;

    .line 150
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorMs:D

    .line 151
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
    .line 166
    const-string v0, "XEMSYT.pause()"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->js(Ljava/lang/String;)V

    .line 167
    return-void
.end method

.method play()V
    .registers 3

    .prologue
    .line 159
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->startAsked:J

    .line 160
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->startAsked:J

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->playAsked:J

    .line 161
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorMs:D

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->startFrom:D

    .line 162
    const-string v0, "XEMSYT.play()"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->js(Ljava/lang/String;)V

    .line 163
    return-void
.end method

.method position()I
    .registers 7

    .prologue
    .line 181
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_15

    .line 182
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

    .line 184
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
    .line 155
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
    .line 307
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 308
    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lastReport:J

    .line 309
    iget v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    .line 310
    const-wide/16 v6, 0x0

    cmpg-double v5, p1, v6

    if-gez v5, :cond_17

    .line 311
    const/4 v2, 0x1

    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    .line 312
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->l:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;

    invoke-interface {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;->onTube(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V

    .line 345
    :cond_16
    :goto_16
    return-void

    .line 315
    :cond_17
    move/from16 v0, p5

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->state:I

    .line 316
    const-wide v6, 0x408f400000000000L    # 1000.0

    mul-double v6, v6, p3

    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->durMs:D

    .line 317
    const-wide/16 v6, 0x0

    cmpl-double v5, p6, v6

    if-lez v5, :cond_cb

    :goto_2a
    move-wide/from16 v0, p6

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->rate:D

    .line 318
    if-eqz p8, :cond_cf

    :goto_30
    move-object/from16 v0, p8

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->videoId:Ljava/lang/String;

    .line 319
    if-eqz p9, :cond_4c

    invoke-virtual/range {p9 .. p9}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_4c

    .line 320
    const-string v5, "\\s*[-\u2013]\\s*YouTube\\s*$"

    const-string v6, ""

    move-object/from16 v0, p9

    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->title:Ljava/lang/String;

    .line 322
    :cond_4c
    const-wide v6, 0x408f400000000000L    # 1000.0

    mul-double/2addr v6, p1

    .line 323
    const/4 v5, 0x3

    move/from16 v0, p5

    if-ne v0, v5, :cond_de

    .line 324
    iget-wide v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorMs:D

    iget-wide v10, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorWall:J

    sub-long v10, v2, v10

    long-to-double v10, v10

    iget-wide v12, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->rate:D

    mul-double/2addr v10, v12

    add-double/2addr v8, v10

    .line 325
    const/4 v5, 0x3

    if-ne v4, v5, :cond_71

    sub-double v10, v6, v8

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    const-wide/high16 v12, 0x405e000000000000L    # 120.0

    cmpl-double v5, v10, v12

    if-lez v5, :cond_d3

    .line 326
    :cond_71
    const/4 v5, 0x3

    if-eq v4, v5, :cond_b4

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->startAsked:J

    const-wide/16 v8, 0x0

    cmp-long v4, v4, v8

    if-lez v4, :cond_b4

    .line 327
    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->startFrom:D

    sub-double v4, v6, v4

    iget-wide v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->rate:D

    div-double/2addr v4, v8

    double-to-long v4, v4

    sub-long v4, v2, v4

    .line 328
    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x5dc

    iget-wide v12, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->startAsked:J

    sub-long/2addr v4, v12

    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-static {v8, v9, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    .line 329
    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->latencyMs:I

    mul-int/lit8 v5, v5, 0x3

    add-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x4

    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->latencyMs:I

    .line 330
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "yt_latency"

    iget v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->latencyMs:I

    invoke-interface {v4, v5, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 331
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->startAsked:J

    .line 333
    :cond_b4
    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorMs:D

    .line 340
    :goto_b6
    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorWall:J

    .line 341
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->l:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;

    invoke-interface {v2, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;->onTube(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V

    .line 342
    const/4 v2, 0x6

    move/from16 v0, p5

    if-ne v0, v2, :cond_16

    iget-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    if-eqz v2, :cond_16

    .line 343
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learnEnd()V

    goto/16 :goto_16

    .line 317
    :cond_cb
    const-wide/high16 p6, 0x3ff0000000000000L    # 1.0

    goto/16 :goto_2a

    .line 318
    :cond_cf
    const-string p8, ""

    goto/16 :goto_30

    .line 335
    :cond_d3
    const-wide v4, 0x3fc3333333333333L    # 0.15

    sub-double/2addr v6, v8

    mul-double/2addr v4, v6

    add-double/2addr v4, v8

    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorMs:D

    goto :goto_b6

    .line 338
    :cond_de
    iput-wide v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorMs:D

    goto :goto_b6
.end method

.method rows(Ljava/lang/String;J)V
    .registers 12

    .prologue
    const/4 v0, 0x0

    .line 220
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    if-nez v1, :cond_6

    .line 248
    :cond_5
    return-void

    .line 223
    :cond_6
    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->heard:J

    invoke-static {v2, v3, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->heard:J

    .line 224
    const-string v1, ";"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    :goto_15
    if-ge v0, v2, :cond_5

    aget-object v3, v1, v0

    .line 225
    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 226
    array-length v4, v3

    const/4 v5, 0x5

    if-ge v4, v5, :cond_26

    .line 224
    :cond_23
    :goto_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    .line 230
    :cond_26
    const/4 v4, 0x0

    :try_start_27
    aget-object v4, v3, v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 231
    if-ltz v4, :cond_23

    const v5, 0x1e8480

    if-gt v4, v5, :cond_23

    .line 234
    add-int/lit8 v5, v4, 0x1

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->grow(I)V

    .line 235
    const/4 v5, 0x1

    aget-object v5, v3, v5

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    .line 236
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lSet:[Z

    aget-boolean v6, v6, v4

    if-eqz v6, :cond_4e

    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    aget v6, v6, v4

    cmpg-float v6, v5, v6

    if-lez v6, :cond_23

    .line 239
    :cond_4e
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lLoud:[F

    aput v5, v6, v4

    .line 240
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lBass:[F

    const/4 v6, 0x2

    aget-object v6, v3, v6

    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    aput v6, v5, v4

    .line 241
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lMid:[F

    const/4 v6, 0x3

    aget-object v6, v3, v6

    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    aput v6, v5, v4

    .line 242
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lTreble:[F

    const/4 v6, 0x4

    aget-object v3, v3, v6

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    aput v3, v5, v4

    .line 243
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lSet:[Z

    const/4 v5, 0x1

    aput-boolean v5, v3, v4

    .line 244
    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lCount:I

    add-int/lit8 v4, v4, 0x1

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->lCount:I
    :try_end_82
    .catch Ljava/lang/NumberFormatException; {:try_start_27 .. :try_end_82} :catch_83

    goto :goto_23

    .line 245
    :catch_83
    move-exception v3

    goto :goto_23
.end method

.method seek(I)V
    .registers 4

    .prologue
    .line 170
    int-to-double v0, p1

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorMs:D

    .line 171
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->anchorWall:J

    .line 172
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

    .line 173
    return-void
.end method

.method speed(D)V
    .registers 8

    .prologue
    .line 176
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

    .line 177
    return-void
.end method

.method stopLearning()V
    .registers 2

    .prologue
    .line 213
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    if-eqz v0, :cond_c

    .line 214
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->learning:Z

    .line 215
    const-string v0, "XEMSYT.unlearn()"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->js(Ljava/lang/String;)V

    .line 217
    :cond_c
    return-void
.end method

.method web()Landroid/webkit/WebView;
    .registers 8

    .prologue
    const/4 v1, 0x0

    const/4 v6, 0x1

    .line 94
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_9

    .line 95
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    .line 128
    :goto_8
    return-object v0

    .line 98
    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v2, "xems/yt-xems.js"

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 99
    invoke-virtual {v2}, Ljava/io/InputStream;->available()I

    move-result v0

    new-array v3, v0, [B

    move v0, v1

    .line 101
    :goto_1c
    array-length v4, v3

    if-ge v0, v4, :cond_27

    .line 102
    array-length v4, v3

    sub-int/2addr v4, v0

    invoke-virtual {v2, v3, v0, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    .line 103
    if-gez v4, :cond_9a

    .line 108
    :cond_27
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 109
    new-instance v2, Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "UTF-8"

    invoke-direct {v2, v3, v4, v0, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    iput-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->script:Ljava/lang/String;
    :try_end_34
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_34} :catch_9c

    .line 113
    :goto_34
    new-instance v0, Landroid/webkit/WebView;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 114
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    .line 115
    invoke-virtual {v2, v6}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 116
    invoke-virtual {v2, v6}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 117
    invoke-virtual {v2, v1}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 119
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

    .line 120
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    .line 121
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v1

    invoke-virtual {v1, v0, v6}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    .line 122
    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 123
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Bridge;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Bridge;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V

    const-string v2, "XemsTube"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 124
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 125
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Chrome;

    invoke-direct {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Chrome;-><init>()V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 126
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->script:Ljava/lang/String;

    const-string v2, "https://m.youtube.com"

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensDocStart;->add(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->docStart:Z

    .line 127
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->web:Landroid/webkit/WebView;

    goto/16 :goto_8

    .line 106
    :cond_9a
    add-int/2addr v0, v4

    .line 107
    goto :goto_1c

    .line 110
    :catch_9c
    move-exception v0

    .line 111
    const-string v2, "BluetensTube.script"

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_34
.end method
