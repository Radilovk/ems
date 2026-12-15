.class public final Lcom/isaigu/gymapp/bodytech/DwScreen;
.super Ljava/lang/Object;
.source "DwScreen.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$Refresh;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$Dismiss;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$Click;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$ByName;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$Live;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$Step;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$Done;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;
    }
.end annotation


# static fields
.field static final A_AGAIN:I = 0x16

.field static final A_CLIENT:I = 0x4

.field static final A_CLOSE:I = 0x1

.field static final A_CONTRA_HIT:I = 0x11

.field static final A_CONTRA_LIST:I = 0x10

.field static final A_CONTRA_OK:I = 0x17

.field static final A_CS:I = 0x13

.field static final A_GUEST:I = 0x5

.field static final A_INFO:I = 0x2

.field static final A_LETTER:I = 0x6

.field static final A_NEXT:I = 0x9

.field static final A_PAUSE:I = 0xc

.field static final A_PP:I = 0x12

.field static final A_PROG:I = 0x7

.field static final A_PROG_INFO:I = 0x8

.field static final A_RESUME:I = 0xd

.field static final A_SKIP:I = 0xe

.field static final A_SMOOTH:I = 0x18

.field static final A_START:I = 0xb

.field static final A_STEP:I = 0x3

.field static final A_STOP:I = 0xf

.field static final A_TRAINING:I = 0x15

.field static final A_WAVE:I = 0x14

.field static final A_ZONE:I = 0xa

.field static final B_DANGER:I = 0x3

.field static final B_GHOST:I = 0x2

.field static final B_GO:I = 0x1

.field static final B_PAUSE:I = 0x4

.field static final B_PRIMARY:I = 0x0

.field static final CLIENT:I = 0x0

.field static final DONE:I = 0x4

.field static final GOAL:I = 0x1

.field static final RUN:I = 0x3

.field static final TICK_MS:J = 0x1f4L

.field static final ZONES:I = 0x2

.field private static current:Lcom/isaigu/gymapp/bodytech/DwScreen;


# instance fields
.field a:Landroid/app/Activity;

.field body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

.field chosen:Z

.field clientChip:Landroid/widget/TextView;

.field closed:Z

.field content:Landroid/widget/FrameLayout;

.field contraHit:Z

.field d:Landroid/app/Dialog;

.field female:Z

.field footer:Landroid/widget/LinearLayout;

.field header:Landroid/widget/LinearLayout;

.field hiding:Z

.field hint:Landroid/widget/TextView;

.field letter:Ljava/lang/String;

.field mac:Ljava/lang/String;

.field final main:Landroid/os/Handler;

.field final meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

.field pauseBtn:Landroid/widget/TextView;

.field prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

.field ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

.field final run:Lcom/isaigu/gymapp/bodytech/DwRun;

.field shownCur:I

.field final shownOn:[I

.field shownState:I

.field step:I

.field steps:Landroid/widget/LinearLayout;

.field stopArmed:J

.field stopBtn:Landroid/widget/TextView;

.field final store:Lcom/isaigu/gymapp/bodytech/DwStore;

.field strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

.field suitChip:Landroid/widget/TextView;

.field final th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

.field final tick:Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

.field training:Z

.field tvCue:Landroid/widget/TextView;

.field tvFeel:Landroid/widget/TextView;

.field tvLeft:Landroid/widget/TextView;

.field final tvLevel:[Landroid/widget/TextView;

.field tvPhase:Landroid/widget/TextView;

.field tvSpec:Landroid/widget/TextView;

.field tvTotal:Landroid/widget/TextView;

.field uid:J

.field users:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/bean/TrainUser;",
            ">;"
        }
    .end annotation
.end field

.field who:Ljava/lang/String;

.field final zoneBtns:[Landroid/view/View;

.field final zoneCard:[Landroid/widget/LinearLayout;

.field final zoneSub:[Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 5

    .prologue
    const/4 v2, 0x3

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    .line 91
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tick:Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    .line 95
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    .line 99
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    .line 100
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    .line 103
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    .line 127
    new-array v0, v2, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    .line 128
    new-array v0, v2, [Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    .line 129
    new-array v0, v2, [Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    .line 130
    new-array v0, v2, [Landroid/view/View;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneBtns:[Landroid/view/View;

    .line 131
    new-array v0, v2, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    .line 132
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownOn:[I

    .line 135
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownState:I

    .line 136
    const/4 v0, -0x2

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownCur:I

    .line 140
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    .line 141
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->init(Landroid/content/Context;)V

    .line 142
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    sget-boolean v1, Lcom/isaigu/gymapp/widget/XemsUi;->dark:Z

    invoke-direct {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;-><init>(Z)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    .line 143
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-direct {v0, p1}, Lcom/isaigu/gymapp/bodytech/DwStore;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    .line 144
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Refresh;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Refresh;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwRun;-><init>(Lcom/isaigu/gymapp/bodytech/DwStore;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    .line 145
    return-void
.end method

.method static allUsers()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/bean/TrainUser;",
            ">;"
        }
    .end annotation

    .prologue
    .line 577
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 579
    :try_start_5
    invoke-static {}, Lcom/isaigu/gymapp/mgr/DataMgr;->getInstance()Lcom/isaigu/gymapp/mgr/DataMgr;

    move-result-object v1

    .line 580
    if-eqz v1, :cond_14

    iget-object v2, v1, Lcom/isaigu/gymapp/mgr/DataMgr;->trainUsers:Ljava/util/List;

    if-eqz v2, :cond_14

    iget-object v1, v1, Lcom/isaigu/gymapp/mgr/DataMgr;->trainUsers:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_14} :catch_1d

    .line 583
    :cond_14
    :goto_14
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$ByName;

    invoke-direct {v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$ByName;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 584
    return-object v0

    .line 581
    :catch_1d
    move-exception v1

    goto :goto_14
.end method

.method static bucket(I)I
    .registers 2

    .prologue
    .line 931
    const/4 v0, 0x6

    if-ge p0, v0, :cond_5

    const/4 v0, 0x0

    :goto_4
    return v0

    :cond_5
    const/16 v0, 0xc

    if-ge p0, v0, :cond_b

    const/4 v0, 0x1

    goto :goto_4

    :cond_b
    const/16 v0, 0x1a

    if-ge p0, v0, :cond_11

    const/4 v0, 0x2

    goto :goto_4

    :cond_11
    const/4 v0, 0x3

    goto :goto_4
.end method

.method static clock(D)Ljava/lang/String;
    .registers 6

    .prologue
    .line 1347
    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v1, v0

    .line 1348
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit8 v2, v1, 0x3c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    rem-int/lit8 v0, v1, 0x3c

    const/16 v3, 0xa

    if-ge v0, v3, :cond_33

    const-string v0, "0"

    :goto_24
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    rem-int/lit8 v1, v1, 0x3c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_33
    const-string v0, ""

    goto :goto_24
.end method

.method static day(J)Ljava/lang/String;
    .registers 6

    .prologue
    .line 1733
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_9

    const-string v0, ""

    :goto_8
    return-object v0

    :cond_9
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "dd.MM"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    goto :goto_8
.end method

.method static indexOf(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)I
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 740
    move v0, v1

    :goto_2
    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    array-length v2, v2

    if-ge v0, v2, :cond_11

    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    aget-object v2, v2, v0

    if-ne v2, p0, :cond_e

    .line 741
    :goto_d
    return v0

    .line 740
    :cond_e
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_11
    move v0, v1

    .line 741
    goto :goto_d
.end method

.method static name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 570
    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->name:Ljava/lang/String;

    .line 571
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_10

    :cond_e
    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->nickName:Ljava/lang/String;

    .line 572
    :cond_10
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1e

    :cond_1c
    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->username:Ljava/lang/String;

    .line 573
    :cond_1e
    if-nez v0, :cond_23

    const-string v0, ""

    :goto_22
    return-object v0

    :cond_23
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_22
.end method

.method public static open(Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 67
    :try_start_0
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->current:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 68
    if-eqz v0, :cond_c

    iget-boolean v1, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->closed:Z

    if-nez v1, :cond_c

    .line 69
    invoke-virtual {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->reshow(Landroid/app/Activity;)V

    .line 78
    :goto_b
    return-void

    .line 72
    :cond_c
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/BtSettings;->load(Landroid/content/Context;)V

    .line 73
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;-><init>(Landroid/app/Activity;)V

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->current:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 74
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->current:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->show()V
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1b} :catch_1c

    goto :goto_b

    .line 75
    :catch_1c
    move-exception v0

    .line 76
    const-string v1, "DwScreen.open"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_b
.end method

.method public static running()Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 82
    sget-object v1, Lcom/isaigu/gymapp/bodytech/DwScreen;->current:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 83
    if-eqz v1, :cond_17

    iget-boolean v2, v1, Lcom/isaigu/gymapp/bodytech/DwScreen;->closed:Z

    if-nez v2, :cond_17

    iget-object v2, v1, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v2, v0, :cond_16

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_17

    :cond_16
    :goto_16
    return v0

    :cond_17
    const/4 v0, 0x0

    goto :goto_16
.end method

.method static shortName(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 760
    const/4 v0, 0x6

    if-ne p0, v0, :cond_6

    const-string v0, "\u0417\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0435"

    .line 762
    :goto_5
    return-object v0

    .line 761
    :cond_6
    const/4 v0, 0x7

    if-ne p0, v0, :cond_c

    const-string v0, "\u0411\u044a\u0440\u0437\u0438"

    goto :goto_5

    .line 762
    :cond_c
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/DwModel;->kind(I)Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v0

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->name:Ljava/lang/String;

    goto :goto_5
.end method

.method static weeks(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 935
    const/16 v0, 0xd

    if-ge p0, v0, :cond_1e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1b

    const-string v0, " \u0441\u0435\u0434\u043c\u0438\u0446\u0430"

    :goto_12
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 936
    :goto_1a
    return-object v0

    .line 935
    :cond_1b
    const-string v0, " \u0441\u0435\u0434\u043c\u0438\u0446\u0438"

    goto :goto_12

    .line 936
    :cond_1e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    mul-int/lit8 v1, p0, 0x7

    div-int/lit8 v1, v1, 0x1e

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u043c\u0435\u0441\u0435\u0446\u0430"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1a
.end method

.method static when(J)Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v7, 0x7

    const/4 v6, 0x6

    const/4 v5, 0x1

    .line 1719
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_e

    const-string v0, "\u0441\u0435\u0433\u0430"

    .line 1729
    :goto_d
    return-object v0

    .line 1720
    :cond_e
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 1721
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 1722
    invoke-virtual {v1, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 1723
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 1724
    invoke-virtual {v1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v4

    sub-int/2addr v3, v4

    .line 1725
    invoke-virtual {v1, v5}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v0

    sub-int v0, v4, v0

    mul-int/lit16 v0, v0, 0x16d

    add-int/2addr v0, v3

    .line 1726
    if-nez v0, :cond_59

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0434\u043d\u0435\u0441 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 1727
    :cond_59
    if-ne v0, v5, :cond_6f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0443\u0442\u0440\u0435 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 1728
    :cond_6f
    new-array v0, v7, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "\u043d\u0434"

    aput-object v4, v0, v3

    const-string v3, "\u043f\u043d"

    aput-object v3, v0, v5

    const/4 v3, 0x2

    const-string v4, "\u0432\u0442"

    aput-object v4, v0, v3

    const/4 v3, 0x3

    const-string v4, "\u0441\u0440"

    aput-object v4, v0, v3

    const/4 v3, 0x4

    const-string v4, "\u0447\u0442"

    aput-object v4, v0, v3

    const/4 v3, 0x5

    const-string v4, "\u043f\u0442"

    aput-object v4, v0, v3

    const-string v3, "\u0441\u0431"

    aput-object v3, v0, v6

    .line 1729
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/util/Calendar;->get(I)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_d
.end method


# virtual methods
.method act(IILandroid/view/View;)V
    .registers 12

    .prologue
    const/4 v1, 0x0

    const-wide/16 v6, 0x0

    const/4 v4, 0x2

    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 1435
    invoke-static {p3}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 1436
    packed-switch p1, :pswitch_data_1d6

    .line 1561
    :cond_c
    :goto_c
    return-void

    .line 1438
    :pswitch_d
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->closeTapped()V

    goto :goto_c

    .line 1441
    :pswitch_11
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->info()V

    goto :goto_c

    .line 1444
    :pswitch_15
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_c

    .line 1445
    if-ne p2, v2, :cond_20

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_c

    .line 1446
    :cond_20
    if-ne p2, v4, :cond_2a

    .line 1447
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    goto :goto_c

    .line 1450
    :cond_2a
    invoke-virtual {p0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_c

    .line 1453
    :pswitch_2e
    if-ltz p2, :cond_c

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_c

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pickClient(Lcom/isaigu/gymapp/bean/TrainUser;)V

    goto :goto_c

    .line 1456
    :pswitch_44
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pickClient(Lcom/isaigu/gymapp/bean/TrainUser;)V

    goto :goto_c

    .line 1459
    :pswitch_48
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1460
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_53
    :goto_53
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_82

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    .line 1461
    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v0

    .line 1462
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_7f

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 1463
    :goto_75
    invoke-interface {v4, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_53

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_53

    .line 1462
    :cond_7f
    const-string v0, "#"

    goto :goto_75

    .line 1465
    :cond_82
    invoke-static {v4}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 1466
    if-eqz p2, :cond_8f

    add-int/lit8 v0, p2, -0x1

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_97

    :cond_8f
    move-object v0, v1

    :goto_90
    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->letter:Ljava/lang/String;

    .line 1467
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    .line 1466
    :cond_97
    add-int/lit8 v0, p2, -0x1

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_90

    .line 1471
    :pswitch_a0
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    aget-object v0, v0, p2

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 1472
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    .line 1475
    :pswitch_ab
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    aget-object v0, v0, p2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->programInfo(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V

    goto/16 :goto_c

    .line 1478
    :pswitch_b4
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    goto/16 :goto_c

    .line 1481
    :pswitch_bd
    invoke-virtual {p0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toggleZone(I)V

    goto/16 :goto_c

    .line 1484
    :pswitch_c2
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->startRun()V

    goto/16 :goto_c

    .line 1487
    :pswitch_c7
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->pause()V

    .line 1488
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto/16 :goto_c

    .line 1491
    :pswitch_d1
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    .line 1492
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    .line 1493
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->start()V

    .line 1494
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto/16 :goto_c

    .line 1497
    :pswitch_e4
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->skip()V

    .line 1498
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto/16 :goto_c

    .line 1501
    :pswitch_ee
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    cmp-long v0, v0, v6

    if-nez v0, :cond_117

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-wide v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v2

    const-wide v4, 0x3fe3333340000000L    # 0.6000000238418579

    mul-double/2addr v2, v4

    cmpg-double v0, v0, v2

    if-gez v0, :cond_117

    .line 1502
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    .line 1503
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    const-string v1, "\u25a0  \u0421\u0438\u0433\u0443\u0440\u043d\u043e? \u0421\u043f\u0440\u0438"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_c

    .line 1506
    :cond_117
    iput-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    .line 1507
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->stop()V

    .line 1508
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    .line 1511
    :pswitch_124
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraSheet()V

    goto/16 :goto_c

    .line 1514
    :pswitch_129
    if-ne p2, v2, :cond_133

    move v0, v2

    :goto_12c
    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    .line 1515
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    :cond_133
    move v0, v3

    .line 1514
    goto :goto_12c

    .line 1518
    :pswitch_135
    iput-boolean v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    .line 1519
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v0, v6

    if-lez v0, :cond_144

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->setContraOk(J)V

    .line 1520
    :cond_144
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    .line 1523
    :pswitch_149
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v1, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppCsection(J)Z

    move-result v1

    invoke-virtual {v0, v2, v3, p2, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->setBirth(JIZ)V

    .line 1524
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    goto/16 :goto_c

    .line 1527
    :pswitch_15d
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    if-ne p2, v2, :cond_181

    move v0, v2

    :goto_164
    invoke-virtual {v1, v4, v5, v0}, Lcom/isaigu/gymapp/bodytech/DwStore;->setCsection(JZ)V

    .line 1528
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppWeeks(J)I

    move-result v0

    if-gez v0, :cond_17c

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const/16 v1, 0x9

    if-ne p2, v2, :cond_183

    :goto_179
    invoke-virtual {v0, v4, v5, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwStore;->setBirth(JIZ)V

    .line 1529
    :cond_17c
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    goto/16 :goto_c

    :cond_181
    move v0, v3

    .line 1527
    goto :goto_164

    :cond_183
    move v2, v3

    .line 1528
    goto :goto_179

    .line 1532
    :pswitch_185
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v0, p2}, Lcom/isaigu/gymapp/bodytech/DwStore;->setWave(I)V

    .line 1533
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iput p2, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->wave:I

    .line 1534
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    .line 1537
    :pswitch_193
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    if-ne p2, v2, :cond_1a6

    move v0, v2

    :goto_198
    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/bodytech/DwStore;->setSmooth(Z)V

    .line 1538
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    if-ne p2, v2, :cond_1a8

    :goto_19f
    iput-boolean v2, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    .line 1539
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    :cond_1a6
    move v0, v3

    .line 1537
    goto :goto_198

    :cond_1a8
    move v2, v3

    .line 1538
    goto :goto_19f

    .line 1542
    :pswitch_1aa
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hide()V

    .line 1544
    :try_start_1ad
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->goTraining()V
    :try_end_1b0
    .catch Ljava/lang/Throwable; {:try_start_1ad .. :try_end_1b0} :catch_1b2

    goto/16 :goto_c

    .line 1545
    :catch_1b2
    move-exception v0

    .line 1546
    const-string v1, "DwScreen.training"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_c

    .line 1550
    :pswitch_1ba
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwRun;->load(Lcom/isaigu/gymapp/bodytech/DwModel$Program;J)V

    .line 1551
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iput v3, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 1552
    iput-boolean v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    .line 1553
    iput-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 1554
    iput-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    .line 1555
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    .line 1556
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    .line 1436
    :pswitch_data_1d6
    .packed-switch 0x1
        :pswitch_d
        :pswitch_11
        :pswitch_15
        :pswitch_2e
        :pswitch_44
        :pswitch_48
        :pswitch_a0
        :pswitch_ab
        :pswitch_b4
        :pswitch_bd
        :pswitch_c2
        :pswitch_c7
        :pswitch_d1
        :pswitch_e4
        :pswitch_ee
        :pswitch_124
        :pswitch_129
        :pswitch_149
        :pswitch_15d
        :pswitch_185
        :pswitch_1aa
        :pswitch_1ba
        :pswitch_135
        :pswitch_193
    .end packed-switch
.end method

.method addButton(Landroid/widget/TextView;)V
    .registers 5

    .prologue
    .line 387
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x42600000    # 56.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 388
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 389
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 390
    return-void
.end method

.method adjust(II)V
    .registers 5

    .prologue
    .line 1241
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_f

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_f

    .line 1245
    :goto_e
    return-void

    .line 1242
    :cond_f
    if-gez p1, :cond_1a

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0, p2}, Lcom/isaigu/gymapp/bodytech/DwRun;->adjustAll(I)V

    .line 1244
    :goto_16
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto :goto_e

    .line 1243
    :cond_1a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwRun;->adjust(II)V

    goto :goto_16
.end method

.method blocker()Ljava/lang/String;
    .registers 5

    .prologue
    .line 1045
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-nez v0, :cond_7

    const-string v0, "\u0418\u0437\u0431\u0435\u0440\u0438 \u0446\u0435\u043b"

    .line 1054
    :cond_6
    :goto_6
    return-object v0

    .line 1046
    :cond_7
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    if-eqz v0, :cond_e

    const-string v0, "\u0418\u043c\u0430 \u043f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u0435 \u2014 \u0434\u043d\u0435\u0441 \u043d\u0435 \u043f\u0443\u0441\u043a\u0430\u043c\u0435 Deep Wave"

    goto :goto_6

    .line 1047
    :cond_e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->postpartum:Z

    if-eqz v0, :cond_2a

    .line 1048
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppWeeks(J)I

    move-result v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppCsection(J)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwModel;->postpartumBlock(IZ)Ljava/lang/String;

    move-result-object v0

    .line 1049
    if-nez v0, :cond_6

    .line 1051
    :cond_2a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneCount()I

    move-result v0

    if-nez v0, :cond_35

    const-string v0, "\u0418\u0437\u0431\u0435\u0440\u0438 \u043f\u043e\u043d\u0435 \u0435\u0434\u043d\u0430 \u0437\u043e\u043d\u0430"

    goto :goto_6

    .line 1052
    :cond_35
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-nez v0, :cond_3c

    const-string v0, "\u041a\u043e\u0441\u0442\u044e\u043c\u044a\u0442 bodytech \u043d\u0435 \u0435 \u0441\u0432\u044a\u0440\u0437\u0430\u043d \u2014 \u0441\u0432\u044a\u0440\u0436\u0438 \u0433\u043e \u043e\u0442 \u0435\u043a\u0440\u0430\u043d\u0430 \u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430"

    goto :goto_6

    .line 1053
    :cond_3c
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->training:Z

    if-eqz v0, :cond_43

    const-string v0, "\u041d\u0430 \u043a\u043e\u0441\u0442\u044e\u043c\u0430 \u0432\u044a\u0440\u0432\u0438 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430 \u2014 \u0441\u043f\u0440\u0438 \u044f, \u0437\u0430 \u0434\u0430 \u043f\u0443\u0441\u043d\u0435\u0448 Deep Wave"

    goto :goto_6

    .line 1054
    :cond_43
    const/4 v0, 0x0

    goto :goto_6
.end method

.method buildClient()Landroid/view/View;
    .registers 13

    .prologue
    .line 395
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 396
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 397
    const-string v0, "\u0417\u0430 \u043a\u043e\u0433\u043e \u0435 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430\u0442\u0430?"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->title(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 398
    const-string v0, "Deep Wave \u043f\u043e\u043c\u043d\u0438 \u043a\u0443\u0440\u0441\u0430 \u043d\u0430 \u043a\u043b\u0438\u0435\u043d\u0442\u0430, \u0441\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430 \u0438 \u043e\u0442\u0433\u043e\u0432\u043e\u0440\u0438\u0442\u0435 \u043c\u0443 \u2014 \u0441\u043b\u0435\u0434\u0432\u0430\u0449\u0438\u044f \u043f\u044a\u0442 \u0437\u0430\u043f\u043e\u0447\u0432\u0430 \u043e\u0442\u0442\u0430\u043c."

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 400
    const/4 v1, 0x0

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/4 v3, 0x0

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 401
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 402
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/DwScreen;->allUsers()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    .line 404
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 405
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_40
    :goto_40
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_71

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    .line 406
    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v0

    .line 407
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_6e

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 408
    :goto_64
    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_40

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_40

    .line 407
    :cond_6e
    const-string v0, "#"

    goto :goto_64

    .line 410
    :cond_71
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 411
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    if-le v0, v2, :cond_15b

    .line 412
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v2, "\u041f\u044a\u0440\u0432\u0430 \u0431\u0443\u043a\u0432\u0430"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 413
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 414
    const/4 v0, 0x0

    .line 415
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 416
    const-string v2, "\u0412\u0441\u0438\u0447\u043a\u0438"

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 417
    invoke-interface {v8, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 418
    const/4 v1, 0x0

    move v4, v1

    :goto_9c
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_158

    .line 419
    if-eqz v0, :cond_ab

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_bb

    .line 420
    :cond_ab
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 421
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/4 v2, 0x6

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_bb
    move-object v1, v0

    .line 423
    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 424
    if-nez v4, :cond_12b

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->letter:Ljava/lang/String;

    if-nez v2, :cond_129

    const/4 v2, 0x1

    .line 425
    :goto_c9
    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v10, 0x41700000    # 15.0f

    if-eqz v2, :cond_132

    const/4 v3, -0x1

    :goto_d0
    const/4 v11, 0x1

    invoke-static {v9, v0, v10, v3, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 426
    const/16 v0, 0x11

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 427
    if-eqz v2, :cond_137

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    int-to-float v0, v0

    const v2, -0xff5111

    const v9, -0xff5111

    const v10, -0x29e074

    const/high16 v11, 0x3f000000    # 0.5f

    invoke-static {v9, v10, v11}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v9

    invoke-virtual {p0, v0, v2, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->gradient(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    :goto_f6
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 429
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x6

    invoke-direct {v0, p0, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 430
    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 431
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    if-nez v4, :cond_151

    const/high16 v0, 0x42c00000    # 96.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    :goto_10f
    const/high16 v9, 0x42400000    # 48.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    invoke-direct {v2, v0, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 432
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 433
    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 418
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    move-object v0, v1

    goto/16 :goto_9c

    .line 424
    :cond_129
    const/4 v2, 0x0

    goto :goto_c9

    :cond_12b
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->letter:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    goto :goto_c9

    .line 425
    :cond_132
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_d0

    .line 428
    :cond_137
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    invoke-static {v0, v2, v9, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto :goto_f6

    .line 431
    :cond_151
    const/high16 v0, 0x42400000    # 48.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    goto :goto_10f

    .line 435
    :cond_158
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 437
    :cond_15b
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 438
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->facts()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 439
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 440
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x1

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 441
    const-string v0, "\u0413\u043e\u0441\u0442 \u2014 \u0431\u0435\u0437 \u043a\u043b\u0438\u0435\u043d\u0442"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 442
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x5

    const/4 v3, 0x0

    invoke-direct {v1, p0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 443
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/high16 v3, 0x42500000    # 52.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 444
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x43a50000    # 330.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 446
    new-instance v2, Landroid/widget/ScrollView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 447
    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 448
    const/4 v0, 0x2

    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 449
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 450
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 451
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 452
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 453
    const/4 v0, 0x0

    move v1, v0

    :goto_1e5
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_22f

    .line 454
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    .line 455
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->letter:Ljava/lang/String;

    if-eqz v7, :cond_211

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->letter:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_211

    .line 453
    :goto_20d
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1e5

    .line 456
    :cond_211
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v8, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-virtual {v7, v8, v9}, Lcom/isaigu/gymapp/bodytech/DwStore;->lastUse(J)J

    move-result-wide v8

    const-wide/16 v10, 0x0

    cmp-long v0, v8, v10

    if-lez v0, :cond_227

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_20d

    .line 457
    :cond_227
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_20d

    .line 459
    :cond_22f
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-static {v4, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 460
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_24b

    .line 461
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "\u0412 \u043a\u0443\u0440\u0441 Deep Wave"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 462
    invoke-virtual {p0, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->tiles(Landroid/widget/LinearLayout;Ljava/util/List;)V

    .line 464
    :cond_24b
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_27c

    .line 465
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2ec

    const-string v0, "\u041a\u043b\u0438\u0435\u043d\u0442\u0438"

    :goto_25b
    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 466
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_276

    const/4 v1, 0x0

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/4 v7, 0x0

    const/high16 v8, 0x41000000    # 8.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    invoke-virtual {v0, v1, v4, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 467
    :cond_276
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 468
    invoke-virtual {p0, v3, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->tiles(Landroid/widget/LinearLayout;Ljava/util/List;)V

    .line 470
    :cond_27c
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_299

    .line 471
    const-string v0, "\u041e\u0449\u0435 \u043d\u044f\u043c\u0430 \u043a\u043b\u0438\u0435\u043d\u0442\u0438 \u0432 \u0442\u0430\u0431\u043b\u0435\u0442\u0430 \u2014 \u0434\u043e\u0431\u0430\u0432\u0438 \u0433\u0438 \u043e\u0442 \u201e\u041f\u043e\u0442\u0440\u0435\u0431\u0438\u0442\u0435\u043b\u0438\u201c \u0438\u043b\u0438 \u0437\u0430\u043f\u043e\u0447\u043d\u0438 \u043a\u0430\u0442\u043e \u0433\u043e\u0441\u0442."

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 472
    const/4 v1, 0x0

    const/high16 v4, 0x42200000    # 40.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v0, v1, v4, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 473
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 475
    :cond_299
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v3, -0x1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 476
    const/high16 v1, 0x41f00000    # 30.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 477
    invoke-virtual {v5, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 479
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    move-result-object v1

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_2f0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0421\u0435\u0433\u0430: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u2014 \u0438\u0437\u0431\u0435\u0440\u0438 \u0434\u0440\u0443\u0433 \u0438\u043b\u0438 \u043f\u0440\u043e\u0434\u044a\u043b\u0436\u0438"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2d0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 480
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_2eb

    .line 481
    const-string v0, "\u041a\u044a\u043c \u0446\u0435\u043b\u0442\u0430  \u203a"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 482
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x3

    const/4 v3, 0x1

    invoke-direct {v1, p0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 483
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 485
    :cond_2eb
    return-object v5

    .line 465
    :cond_2ec
    const-string v0, "\u0412\u0441\u0438\u0447\u043a\u0438 \u043a\u043b\u0438\u0435\u043d\u0442\u0438"

    goto/16 :goto_25b

    .line 479
    :cond_2f0
    const-string v0, "\u0418\u0437\u0431\u0435\u0440\u0438 \u043a\u043b\u0438\u0435\u043d\u0442, \u0437\u0430 \u0434\u0430 \u043f\u0440\u043e\u0434\u044a\u043b\u0436\u0438\u0448."

    goto :goto_2d0
.end method

.method buildDone()Landroid/view/View;
    .registers 11

    .prologue
    .line 1354
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1355
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v1, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 1356
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 1357
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Done;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Done;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V

    .line 1358
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, -0x1

    const v5, 0x3f666666    # 0.9f

    invoke-direct {v1, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1359
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1360
    const/16 v0, 0x10

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1361
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-boolean v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    .line 1362
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    if-eqz v1, :cond_17f

    const-string v0, "\u2713"

    :goto_46
    const/high16 v5, 0x42300000    # 44.0f

    const/4 v6, -0x1

    const/4 v7, 0x1

    invoke-static {v4, v0, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 1363
    const/16 v0, 0x11

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1364
    if-eqz v1, :cond_183

    const v0, -0xff5111

    const v5, -0x29e074

    invoke-virtual {p0, v0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->gradientOval(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    :goto_5f
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1365
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42b80000    # 92.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/high16 v6, 0x42b80000    # 92.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-direct {v0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1366
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    if-eqz v1, :cond_196

    const-string v0, "\u0413\u043e\u0442\u043e\u0432\u043e"

    :goto_7c
    const/high16 v5, 0x42100000    # 36.0f

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v7, 0x1

    invoke-static {v4, v0, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1367
    const/4 v4, 0x0

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1368
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1369
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v6, v6, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v4, v5, v6}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v4

    .line 1370
    if-eqz v1, :cond_1c7

    .line 1372
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 1371
    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-lez v0, :cond_1c3

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-le v4, v0, :cond_19a

    const-string v0, "\u041f\u043e\u0434\u0434\u0440\u044a\u0436\u043a\u0430 \u00b7 "

    :goto_b9
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v5, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->name:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1374
    :goto_c9
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v6, 0x41880000    # 17.0f

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    const/4 v8, 0x0

    invoke-static {v5, v0, v6, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1375
    const/4 v5, 0x0

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    const/4 v7, 0x0

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    invoke-virtual {v0, v5, v6, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1376
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1377
    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-lez v0, :cond_137

    if-eqz v1, :cond_137

    .line 1378
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    invoke-virtual {p0, v0, v1, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->courseDots(III)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1379
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->readyAt(J)J

    move-result-wide v0

    .line 1380
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-lt v4, v6, :cond_1e9

    .line 1381
    const-string v0, "\u041a\u0443\u0440\u0441\u044a\u0442 \u0435 \u0437\u0430\u0432\u044a\u0440\u0448\u0435\u043d \ud83c\udf89  \u041f\u043e\u0434\u0434\u0440\u044a\u0436\u043a\u0430: \u0435\u0434\u043d\u0430 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430 \u043d\u0430 1\u20132 \u0441\u0435\u0434\u043c\u0438\u0446\u0438 \u043f\u0430\u0437\u0438 \u043f\u043e\u0441\u0442\u0438\u0433\u043d\u0430\u0442\u043e\u0442\u043e."

    .line 1382
    :goto_11d
    const/high16 v1, 0x41700000    # 15.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v6, 0x0

    .line 1380
    invoke-static {v5, v0, v1, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1383
    const/4 v1, 0x0

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1384
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1386
    :cond_137
    const-string v0, ""

    .line 1387
    const/4 v1, 0x0

    :goto_13a
    const/4 v4, 0x3

    if-ge v1, v4, :cond_214

    .line 1388
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v4, v4, Lcom/isaigu/gymapp/bodytech/DwRun;->top:[I

    aget v4, v4, v1

    if-lez v4, :cond_17c

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_210

    const-string v0, "  \u00b7  "

    :goto_156
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v4, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v4, v4, v1

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v4, v4, Lcom/isaigu/gymapp/bodytech/DwRun;->top:[I

    aget v4, v4, v1

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " %"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1387
    :cond_17c
    add-int/lit8 v1, v1, 0x1

    goto :goto_13a

    .line 1362
    :cond_17f
    const-string v0, "\u25a0"

    goto/16 :goto_46

    .line 1364
    :cond_183
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    const/high16 v5, 0x42380000    # 46.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    int-to-float v5, v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v0, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto/16 :goto_5f

    .line 1366
    :cond_196
    const-string v0, "\u0421\u043f\u0440\u044f\u043d\u043e"

    goto/16 :goto_7c

    .line 1371
    :cond_19a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " \u043e\u0442 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " \u00b7 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_b9

    :cond_1c3
    const-string v0, ""

    goto/16 :goto_b9

    .line 1373
    :cond_1c7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u041f\u043e\u0434 "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const v5, 0x42700001    # 60.000004f

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " % \u043e\u0442 \u043f\u043b\u0430\u043d\u0430 \u2014 \u043d\u0435 \u0441\u0435 \u0431\u0440\u043e\u0438 \u0437\u0430 \u043a\u0443\u0440\u0441\u0430"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_c9

    .line 1382
    :cond_1e9
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0421\u043b\u0435\u0434\u0432\u0430\u0449\u0430\u0442\u0430: \u043d\u0430\u0439-\u0440\u0430\u043d\u043e "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->when(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  \u00b7  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->perWeek:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_11d

    .line 1388
    :cond_210
    const-string v0, ""

    goto/16 :goto_156

    .line 1390
    :cond_214
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_249

    .line 1391
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u041d\u0430\u0439-\u0432\u0438\u0441\u043e\u043a\u0430 \u0441\u0438\u043b\u0430:  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v4, 0x41600000    # 14.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    const/4 v6, 0x0

    invoke-static {v1, v0, v4, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1392
    const/4 v1, 0x0

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1393
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1395
    :cond_249
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "\u0427\u0430\u0448\u0430 \u0432\u043e\u0434\u0430 \u0438 10\u201320 \u043c\u0438\u043d\u0443\u0442\u0438 \u043b\u0435\u043a\u043e \u0434\u0432\u0438\u0436\u0435\u043d\u0438\u0435 \u0441\u043b\u0435\u0434 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430\u0442\u0430 \u0437\u0430\u0441\u0438\u043b\u0432\u0430\u0442 \u0434\u0440\u0435\u043d\u0430\u0436\u0430 \u0438 \u0435\u0444\u0435\u043a\u0442\u0430. \u041b\u0435\u043a\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u0443\u043c\u043e\u0440\u0430 \u0443\u0442\u0440\u0435 \u0435 \u043d\u043e\u0440\u043c\u0430\u043b\u043d\u0430."

    const/high16 v4, 0x41500000    # 13.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    const/4 v6, 0x0

    invoke-static {v0, v1, v4, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1397
    const/4 v1, 0x0

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1398
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1399
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v4, -0x1

    const v5, 0x3f8ccccd    # 1.1f

    invoke-direct {v0, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1400
    const/high16 v1, 0x42100000    # 36.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1401
    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1403
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1404
    const-string v0, "\u0417\u0430\u0442\u0432\u043e\u0440\u0438"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1405
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct {v1, p0, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1406
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1407
    const-string v0, "\u0421\u043b\u0435\u0434\u0432\u0430\u0449 \u043a\u043b\u0438\u0435\u043d\u0442  \u203a"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1408
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v3, 0x16

    const/4 v4, 0x0

    invoke-direct {v1, p0, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1409
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1410
    return-object v2
.end method

.method buildGoal()Landroid/view/View;
    .registers 14

    .prologue
    .line 610
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 611
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 612
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v1, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 613
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual {v1, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 614
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v1, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V

    .line 615
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v2, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 616
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v1, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    .line 617
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {p0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->fillStrip(Lcom/isaigu/gymapp/bodytech/DwArt$Strip;Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V

    .line 618
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/high16 v4, 0x42200000    # 40.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 619
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 620
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 621
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v4, -0x1

    const v5, 0x3f51eb85    # 0.82f

    invoke-direct {v1, v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 623
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 624
    const-string v0, "\u041a\u0430\u043a\u0432\u0430 \u0435 \u0446\u0435\u043b\u0442\u0430?"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->title(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 625
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_b6

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->result:Ljava/lang/String;

    :goto_85
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 626
    const/4 v1, 0x0

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/4 v5, 0x0

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-virtual {v0, v1, v2, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 627
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 628
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 629
    sget-object v1, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    array-length v2, v1

    const/4 v0, 0x0

    :goto_a6
    if-ge v0, v2, :cond_bd

    aget-object v6, v1, v0

    .line 630
    iget v7, v6, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->sex:I

    const/4 v8, 0x1

    if-ne v7, v8, :cond_b9

    iget-boolean v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    if-nez v7, :cond_b9

    .line 629
    :goto_b3
    add-int/lit8 v0, v0, 0x1

    goto :goto_a6

    .line 625
    :cond_b6
    const-string v0, "\u041e\u0441\u0435\u043c \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0438, \u043f\u043e 20\u201325 \u043c\u0438\u043d\u0443\u0442\u0438, \u043a\u043b\u0438\u0435\u043d\u0442\u044a\u0442 \u043b\u0435\u0436\u0438 \u0438 \u0441\u0438 \u043f\u043e\u0447\u0438\u0432\u0430."

    goto :goto_85

    .line 631
    :cond_b9
    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b3

    .line 633
    :cond_bd
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 634
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    div-int/lit8 v7, v0, 0x2

    .line 635
    const/4 v0, 0x0

    move v2, v0

    :goto_cd
    if-ge v2, v7, :cond_129

    .line 636
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 637
    const/4 v0, 0x0

    move v1, v0

    :goto_d7
    const/4 v0, 0x2

    if-ge v1, v0, :cond_10f

    .line 638
    mul-int/lit8 v0, v2, 0x2

    add-int/2addr v0, v1

    .line 639
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, 0x0

    const/4 v11, -0x1

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v9, v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 640
    if-lez v1, :cond_f0

    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 641
    :cond_f0
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-ge v0, v10, :cond_107

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->programCard(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)Landroid/view/View;

    move-result-object v0

    :goto_100
    invoke-virtual {v8, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 637
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_d7

    .line 641
    :cond_107
    new-instance v0, Landroid/view/View;

    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v0, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    goto :goto_100

    .line 643
    :cond_10f
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 644
    if-lez v2, :cond_122

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 645
    :cond_122
    invoke-virtual {v6, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 635
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_cd

    .line 647
    :cond_129
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 648
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/high16 v5, 0x3fa00000    # 1.25f

    invoke-direct {v0, v1, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 649
    const/high16 v1, 0x41e00000    # 28.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 650
    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 652
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    .line 653
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-nez v0, :cond_189

    .line 654
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    const-string v1, "\u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u0446\u0435\u043b \u2014 \u0444\u0438\u0433\u0443\u0440\u0430\u0442\u0430 \u043f\u043e\u043a\u0430\u0437\u0432\u0430 \u043a\u0430\u043a \u0440\u0430\u0431\u043e\u0442\u0438. \u24d8 \u043d\u0430 \u043a\u0430\u0440\u0442\u0430\u0442\u0430: \u0444\u0438\u0437\u0438\u043e\u043b\u043e\u0433\u0438\u044f\u0442\u0430."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 667
    :goto_157
    const-string v0, "\u2039  \u041a\u043b\u0438\u0435\u043d\u0442"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 668
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x3

    const/4 v4, 0x0

    invoke-direct {v1, p0, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 669
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 670
    const-string v0, "\u0417\u043e\u043d\u0438 \u0438 \u0441\u0442\u0430\u0440\u0442  \u203a"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 671
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v2, 0x9

    const/4 v4, 0x0

    invoke-direct {v0, p0, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 672
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_282

    const/4 v0, 0x1

    :goto_182
    invoke-virtual {p0, v1, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->enable(Landroid/widget/TextView;Z)V

    .line 673
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 674
    return-object v3

    .line 656
    :cond_189
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v4, v5, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v0

    .line 657
    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-lez v1, :cond_233

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-lt v0, v1, :cond_20f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041f\u043e\u0434\u0434\u0440\u044a\u0436\u043a\u0430 \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-\u0430 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 659
    :goto_1be
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v1, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->readyAt(J)J

    move-result-wide v4

    .line 660
    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v8, 0x0

    cmp-long v1, v6, v8

    if-lez v1, :cond_252

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    cmp-long v1, v4, v6

    if-lez v1, :cond_252

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->motor()Z

    move-result v1

    if-eqz v1, :cond_252

    .line 661
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 \u043c\u0443\u0441\u043a\u0443\u043b\u0438\u0442\u0435 \u043f\u043e\u0447\u0438\u0432\u0430\u0442 \u0434\u043e "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->when(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u2014 \u0434\u043d\u0435\u0441 \u043f\u043e-\u0434\u043e\u0431\u0440\u0435 \u201e\u0414\u0440\u0435\u043d\u0430\u0436\u201c"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 662
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_157

    .line 658
    :cond_20f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u043e\u0442 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1be

    :cond_233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041a\u0443\u0440\u0441 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0438"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1be

    .line 664
    :cond_252
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->minutes:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u043c\u0438\u043d \u00b7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->perWeek:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_157

    .line 672
    :cond_282
    const/4 v0, 0x0

    goto/16 :goto_182
.end method

.method buildHeader()V
    .registers 11

    .prologue
    const/high16 v9, 0x41900000    # 18.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v7, 0x1

    const/high16 v6, 0x42300000    # 44.0f

    const/4 v5, 0x0

    .line 235
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 236
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->letters:I

    invoke-direct {v0, v1, v2, v5, v5}, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;-><init>(Landroid/content/Context;IZZ)V

    .line 237
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x43300000    # 176.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    const/high16 v4, 0x42380000    # 46.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 238
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 239
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 240
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 241
    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 242
    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 243
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    .line 245
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 246
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 247
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    const-string v0, ""

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-virtual {p0, v0, v1, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->chip(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    .line 249
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 250
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->chipLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    const-string v0, ""

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-virtual {p0, v0, v1, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->chip(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    .line 252
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->chipLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    const-string v0, "i"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->round(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 254
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 255
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 256
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 257
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    const-string v0, "\u2715"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->round(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 259
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    invoke-direct {v1, p0, v7, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 260
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 261
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 262
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 263
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateHeader()V

    .line 264
    return-void
.end method

.method buildRun()Landroid/view/View;
    .registers 16

    .prologue
    const/4 v14, 0x1

    const/high16 v13, 0x41200000    # 10.0f

    const/16 v12, 0x11

    const/4 v11, -0x1

    const/4 v1, 0x0

    .line 1094
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1095
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1096
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 1097
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-boolean v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual {v0, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 1098
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v4, Lcom/isaigu/gymapp/bodytech/DwScreen$Live;

    invoke-direct {v4, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Live;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V

    .line 1099
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v4, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;

    invoke-direct {v4, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setOnZone(Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;)V

    .line 1100
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1103
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1104
    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1105
    new-instance v5, Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v5, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1106
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    .line 1107
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v6, v6, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iput-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->minutes:[I

    .line 1108
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwRun;->n:I

    new-array v6, v6, [I

    iput-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->colors:[I

    move v0, v1

    .line 1109
    :goto_73
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwRun;->n:I

    if-ge v0, v6, :cond_8e

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->colors:[I

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v7, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v7, v7, v0

    invoke-virtual {v7}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v7

    iget v7, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    aput v7, v6, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_73

    .line 1110
    :cond_8e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1111
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1112
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1113
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v7, ""

    const/high16 v8, 0x42600000    # 56.0f

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v6, v7, v8, v9, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    .line 1114
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    const-string v7, "sans-serif-light"

    invoke-static {v7, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1115
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 1116
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1117
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v7, ""

    const/high16 v8, 0x41500000    # 13.0f

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v6, v7, v8, v9, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    .line 1118
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 1119
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1120
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v7, ""

    const/high16 v8, 0x41800000    # 16.0f

    invoke-static {v6, v7, v8, v11, v14}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    .line 1121
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 1122
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    const/high16 v7, 0x41800000    # 16.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    const/high16 v9, 0x41800000    # 16.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    invoke-virtual {v6, v7, v8, v9, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1123
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    const/16 v7, 0x8

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1124
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1125
    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1126
    iput v14, v6, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1127
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    invoke-virtual {v0, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1128
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v11, v11, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v5, v0, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1129
    const/high16 v0, 0x43a50000    # 330.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-virtual {v6}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v6, v6

    const v7, 0x3eeb851f    # 0.46f

    mul-float/2addr v6, v7

    float-to-int v6, v6

    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1130
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1131
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v5, ""

    const/high16 v6, 0x41c00000    # 24.0f

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v0, v5, v6, v7, v14}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    .line 1132
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 1133
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {v0, v1, v5, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1134
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1135
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v5, ""

    const/high16 v6, 0x41500000    # 13.0f

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v0, v5, v6, v7, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    .line 1136
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 1137
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {v0, v1, v5, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1138
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1139
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v5, ""

    const/high16 v6, 0x41600000    # 14.0f

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v0, v5, v6, v7, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    .line 1140
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v6, 0x2

    invoke-static {v5, v6}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1141
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 1142
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    const/4 v5, 0x3

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1143
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    invoke-virtual {v0, v5, v6, v7, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1144
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    const v5, 0x3f59999a    # 0.85f

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1145
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1146
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const v5, 0x3f733333    # 0.95f

    invoke-direct {v0, v1, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1149
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    move v0, v1

    .line 1150
    :goto_1f8
    const/4 v5, 0x3

    if-ge v0, v5, :cond_214

    .line 1151
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v5, v11, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1152
    if-lez v0, :cond_20a

    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1153
    :cond_20a
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneControl(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v4, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1150
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f8

    .line 1155
    :cond_214
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1156
    const/16 v5, 0x10

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1157
    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-virtual {v0, v5, v1, v6, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1158
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    const/high16 v6, 0x41900000    # 18.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    int-to-float v6, v6

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    invoke-static {v5, v6, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1159
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v6, "\u0412\u0441\u0438\u0447\u043a\u0438 \u0437\u043e\u043d\u0438"

    const/high16 v7, 0x41700000    # 15.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v5, v6, v7, v8, v14}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 1160
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1161
    const-string v5, "\u2212"

    invoke-virtual {p0, v5, v11, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->stepBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42800000    # 64.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    const/high16 v8, 0x42400000    # 48.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1162
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42800000    # 64.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    const/high16 v7, 0x42400000    # 48.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1163
    const/high16 v6, 0x41000000    # 8.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1164
    const-string v6, "+"

    invoke-virtual {p0, v6, v11, v14}, Lcom/isaigu/gymapp/bodytech/DwScreen;->stepBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v0, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1165
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42800000    # 64.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-direct {v5, v11, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1166
    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1167
    invoke-virtual {v4, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1168
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x43aa0000    # 340.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-direct {v0, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1169
    const/high16 v5, 0x41900000    # 18.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1170
    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1171
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v11, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1173
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    .line 1174
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->fillStrip(Lcom/isaigu/gymapp/bodytech/DwArt$Strip;Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V

    .line 1175
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iput-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    .line 1176
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42180000    # 38.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v0, v11, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1177
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1178
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1180
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    .line 1181
    const-string v0, "\u23ed  \u0421\u043b\u0435\u0434\u0432\u0430\u0449\u0430 \u0444\u0430\u0437\u0430"

    const/4 v3, 0x2

    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1182
    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v4, 0xe

    invoke-direct {v3, p0, v4, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1183
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1184
    const-string v0, "\u275a\u275a  \u041f\u0430\u0443\u0437\u0430"

    const/4 v3, 0x4

    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    .line 1185
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v4, 0xc

    invoke-direct {v3, p0, v4, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1186
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1187
    const-string v0, "\u25a0  \u041a\u0440\u0430\u0439"

    const/4 v3, 0x3

    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    .line 1188
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v4, 0xf

    invoke-direct {v3, p0, v4, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1189
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1190
    return-object v2
.end method

.method buildZones()Landroid/view/View;
    .registers 14

    .prologue
    const/4 v12, 0x2

    const/4 v11, -0x1

    const/16 v10, 0xe

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 768
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 769
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v3, v5}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 770
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-boolean v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual {v0, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 771
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V

    .line 772
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;

    invoke-direct {v3, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setOnZone(Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;)V

    .line 773
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const v5, 0x3f666666    # 0.9f

    invoke-direct {v3, v2, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 775
    new-instance v3, Landroid/widget/ScrollView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v3, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 776
    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 777
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 778
    invoke-virtual {v3, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 779
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0417\u043e\u043d\u0438 \u00b7 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v6, v6, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->name:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->title(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 780
    const-string v0, "\u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u0437\u043e\u043d\u0430 \u043d\u0430 \u0444\u0438\u0433\u0443\u0440\u0430\u0442\u0430 \u0438\u043b\u0438 \u0442\u0443\u043a. \u0421\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0441\u0435 \u0432\u0434\u0438\u0433\u0430 \u043e\u0442\u0434\u0435\u043b\u043d\u043e, \u043f\u043e \u0443\u0441\u0435\u0449\u0430\u043d\u0435\u0442\u043e."

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 781
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    invoke-virtual {v0, v2, v6, v2, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 782
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 783
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    move v0, v2

    .line 784
    :goto_8f
    const/4 v7, 0x3

    if-ge v0, v7, :cond_b3

    .line 785
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42c00000    # 96.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v2, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 786
    if-lez v0, :cond_a9

    const/high16 v8, 0x41200000    # 10.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 787
    :cond_a9
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneToggle(I)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v6, v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 784
    add-int/lit8 v0, v0, 0x1

    goto :goto_8f

    .line 789
    :cond_b3
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 790
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->postpartum:Z

    if-eqz v0, :cond_c9

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->postpartumCard()Landroid/view/View;

    move-result-object v0

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v6, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 791
    :cond_c9
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->safetyCard()Landroid/view/View;

    move-result-object v0

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v6, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 792
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->waveRow()Landroid/view/View;

    move-result-object v0

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v6, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 793
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->planCard()Landroid/view/View;

    move-result-object v0

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/16 v7, 0x10

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 794
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const v5, 0x3f933333    # 1.15f

    invoke-direct {v0, v2, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 795
    const/high16 v5, 0x41e00000    # 28.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 796
    invoke-virtual {v4, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 798
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    .line 799
    const-string v0, "\u2039  \u0426\u0435\u043b"

    invoke-virtual {p0, v0, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 800
    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v5, 0x3

    invoke-direct {v3, p0, v5, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 801
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 802
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-nez v0, :cond_131

    .line 803
    const-string v0, "\u041a\u044a\u043c \u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430  \u203a"

    invoke-virtual {p0, v0, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 804
    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v5, 0x15

    invoke-direct {v3, p0, v5, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 805
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 807
    :cond_131
    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-lez v0, :cond_177

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->contraOk(J)Z

    move-result v0

    if-eqz v0, :cond_177

    move v0, v1

    .line 808
    :goto_144
    if-eqz v0, :cond_179

    const-string v0, "\u25b6  \u0421\u0442\u0430\u0440\u0442"

    :goto_148
    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v5

    .line 809
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v3, 0xb

    invoke-direct {v0, p0, v3, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 810
    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 811
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->blocker()Ljava/lang/String;

    move-result-object v3

    .line 812
    if-nez v3, :cond_17c

    move v0, v1

    :goto_160
    invoke-virtual {p0, v5, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->enable(Landroid/widget/TextView;Z)V

    .line 813
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    if-eqz v3, :cond_17e

    move-object v0, v3

    :goto_168
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 814
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    if-eqz v3, :cond_1a4

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    :goto_173
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 815
    return-object v4

    :cond_177
    move v0, v2

    .line 807
    goto :goto_144

    .line 808
    :cond_179
    const-string v0, "\u2713 \u041d\u044f\u043c\u0430 \u043f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u044f \u00b7 \u0421\u0442\u0430\u0440\u0442"

    goto :goto_148

    :cond_17c
    move v0, v2

    .line 812
    goto :goto_160

    .line 813
    :cond_17e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->minutes:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u043c\u0438\u043d \u00b7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zonesLine()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 \u0441\u0438\u043b\u0430\u0442\u0430 \u0441\u0435 \u0432\u0434\u0438\u0433\u0430 \u0441\u043b\u0435\u0434 \u0441\u0442\u0430\u0440\u0442\u0430"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_168

    .line 814
    :cond_1a4
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    goto :goto_173
.end method

.method button(Ljava/lang/String;I)Landroid/widget/TextView;
    .registers 9

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    const/high16 v3, 0x41c00000    # 24.0f

    .line 1649
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v1, 0x41800000    # 16.0f

    const/4 v2, -0x1

    invoke-static {v0, p1, v1, v2, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1650
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1651
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v4, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1652
    const/high16 v1, 0x430c0000    # 140.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 1653
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1654
    invoke-virtual {p0, v0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->style(Landroid/widget/TextView;I)V

    .line 1655
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 1656
    return-object v0
.end method

.method card()Landroid/widget/LinearLayout;
    .registers 7

    .prologue
    const/high16 v4, 0x41600000    # 14.0f

    const/high16 v5, 0x41900000    # 18.0f

    .line 1026
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1027
    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1028
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-static {v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1029
    return-object v0
.end method

.method chip(Ljava/lang/String;IZ)Landroid/widget/TextView;
    .registers 9

    .prologue
    const/4 v3, 0x0

    const/high16 v2, 0x41800000    # 16.0f

    .line 273
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v0, p1, v1, p2, p3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 274
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 275
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 276
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 277
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-static {v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 278
    return-object v0
.end method

.method chipLp()Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .prologue
    .line 267
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x42200000    # 40.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 268
    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 269
    return-object v0
.end method

.method close()V
    .registers 3

    .prologue
    .line 214
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->closed:Z

    .line 216
    :try_start_3
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->stop()V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_8} :catch_13

    .line 220
    :goto_8
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hide()V

    .line 221
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->current:Lcom/isaigu/gymapp/bodytech/DwScreen;

    if-ne v0, p0, :cond_12

    const/4 v0, 0x0

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->current:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 222
    :cond_12
    return-void

    .line 217
    :catch_13
    move-exception v0

    .line 218
    const-string v1, "DwScreen.stop"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8
.end method

.method closeTapped()V
    .registers 3

    .prologue
    .line 225
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_17

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_13

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_17

    .line 226
    :cond_13
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hide()V

    .line 230
    :goto_16
    return-void

    .line 229
    :cond_17
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->close()V

    goto :goto_16
.end method

.method contraSheet()V
    .registers 11

    .prologue
    const/high16 v9, 0x42500000    # 52.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 1612
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v2, "\u041f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u044f"

    const-string v3, "\u0410\u043a\u043e \u0438\u043c\u0430 \u043d\u0435\u0449\u043e \u043e\u0442 \u0442\u044f\u0445 \u2014 \u0434\u043d\u0435\u0441 \u0431\u0435\u0437 Deep Wave; \u043f\u0440\u0438 \u0441\u044a\u043c\u043d\u0435\u043d\u0438\u0435 \u2014 \u0431\u0435\u043b\u0435\u0436\u043a\u0430 \u043e\u0442 \u043b\u0435\u043a\u0430\u0440"

    const/16 v4, 0x2f8

    invoke-static {v0, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v2

    .line 1614
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1615
    const-string v0, "\u041f\u0435\u0439\u0441\u043c\u0435\u0439\u043a\u044a\u0440, \u0434\u0435\u0444\u0438\u0431\u0440\u0438\u043b\u0430\u0442\u043e\u0440 \u0438\u043b\u0438 \u0434\u0440\u0443\u0433 \u0438\u043c\u043f\u043b\u0430\u043d\u0442\u0438\u0440\u0430\u043d \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u043d\u0435\u043d \u0443\u0440\u0435\u0434\n\u0411\u0440\u0435\u043c\u0435\u043d\u043d\u043e\u0441\u0442\n\u0415\u043f\u0438\u043b\u0435\u043f\u0441\u0438\u044f\n\u0422\u0440\u043e\u043c\u0431\u043e\u0437\u0430 \u0441\u0435\u0433\u0430 \u0438\u043b\u0438 \u0432 \u043c\u0438\u043d\u0430\u043b\u043e\u0442\u043e (\u043a\u0440\u0430\u043a\u0430\u0442\u0430)\n\u0410\u043a\u0442\u0438\u0432\u043d\u043e \u043e\u043d\u043a\u043e\u043b\u043e\u0433\u0438\u0447\u043d\u043e \u0437\u0430\u0431\u043e\u043b\u044f\u0432\u0430\u043d\u0435\n\u0422\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u0430, \u043e\u0441\u0442\u0440\u043e \u0432\u044a\u0437\u043f\u0430\u043b\u0435\u043d\u0438\u0435 \u0438\u043b\u0438 \u0438\u043d\u0444\u0435\u043a\u0446\u0438\u044f\n\u041c\u0435\u0442\u0430\u043b\u0435\u043d \u0438\u043c\u043f\u043b\u0430\u043d\u0442 \u0432 \u0437\u043e\u043d\u0430\u0442\u0430 \u043d\u0430 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438\u0442\u0435\n\u0420\u0430\u043d\u0430, \u0435\u043a\u0437\u0435\u043c\u0430, \u0438\u0437\u0433\u0430\u0440\u044f\u043d\u0435 \u0438\u043b\u0438 \u043f\u0440\u044f\u0441\u043d\u0430 \u043e\u043f\u0435\u0440\u0430\u0446\u0438\u044f \u0432 \u0437\u043e\u043d\u0430\u0442\u0430\n\u041d\u0435\u043a\u043e\u043d\u0442\u0440\u043e\u043b\u0438\u0440\u0430\u043d\u043e \u0432\u0438\u0441\u043e\u043a\u043e \u043a\u0440\u044a\u0432\u043d\u043e \u0438\u043b\u0438 \u0441\u044a\u0440\u0434\u0435\u0447\u043d\u043e \u0437\u0430\u0431\u043e\u043b\u044f\u0432\u0430\u043d\u0435\n\u041d\u0430\u0440\u0443\u0448\u0435\u043d\u0430 \u0447\u0443\u0432\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u043d\u043e\u0441\u0442 \u043d\u0430 \u043a\u043e\u0436\u0430\u0442\u0430 \u0432 \u0437\u043e\u043d\u0430\u0442\u0430"

    const-string v4, "\n"

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v0, v1

    :goto_20
    if-ge v0, v5, :cond_36

    aget-object v6, v4, v0

    const-string v7, "\u2022  "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0xa

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_20

    .line 1616
    :cond_36
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41800000    # 16.0f

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v3, v4, v5, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1617
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3, v8}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1618
    iget-object v3, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1619
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v3, "\u0418\u043c\u0430 \u2014 \u043d\u0435 \u043f\u0443\u0441\u043a\u0430\u043c\u0435"

    const/4 v4, 0x4

    invoke-static {v0, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1620
    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;

    const/16 v4, 0x11

    const/4 v5, 0x1

    invoke-direct {v3, p0, v2, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;Lcom/isaigu/gymapp/widget/XemsUi$Shell;II)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1621
    iget-object v3, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-direct {v4, v1, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1622
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v3, "\u2713 \u041d\u044f\u043c\u0430 \u043d\u0438\u0449\u043e \u043e\u0442 \u0442\u044f\u0445"

    invoke-static {v0, v3, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1623
    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;

    const/16 v4, 0x17

    invoke-direct {v3, p0, v2, v4, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;Lcom/isaigu/gymapp/widget/XemsUi$Shell;II)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1624
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v3, v1, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1625
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1626
    iget-object v1, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1627
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    .line 1628
    return-void
.end method

.method courseDots(III)Landroid/view/View;
    .registers 12

    .prologue
    const/high16 v1, 0x41900000    # 18.0f

    const/4 v3, 0x0

    .line 1414
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 1415
    const/16 v0, 0x10

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    move v4, v3

    .line 1416
    :goto_f
    if-ge v4, p2, :cond_63

    .line 1417
    new-instance v6, Landroid/view/View;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v6, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1418
    if-ge v4, p1, :cond_51

    const/4 v0, 0x1

    move v2, v0

    .line 1419
    :goto_1c
    if-eqz v2, :cond_53

    move v0, p3

    :goto_1f
    const/high16 v7, 0x41100000    # 9.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    int-to-float v7, v7

    invoke-static {v0, v7, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1420
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v2, :cond_61

    add-int/lit8 v0, p1, -0x1

    if-ne v4, v0, :cond_61

    const/high16 v0, 0x41f00000    # 30.0f

    :goto_37
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v7, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1421
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iput v0, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1422
    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1416
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_f

    :cond_51
    move v2, v3

    .line 1418
    goto :goto_1c

    .line 1419
    :cond_53
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_5d

    const v0, 0x26ffffff

    goto :goto_1f

    :cond_5d
    const v0, 0x1f0b2348

    goto :goto_1f

    :cond_61
    move v0, v1

    .line 1420
    goto :goto_37

    .line 1424
    :cond_63
    return-object v5
.end method

.method dp(F)I
    .registers 3

    .prologue
    .line 148
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method enable(Landroid/widget/TextView;Z)V
    .registers 4

    .prologue
    .line 1686
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1687
    if-eqz p2, :cond_b

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_7
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1688
    return-void

    .line 1687
    :cond_b
    const v0, 0x3ecccccd    # 0.4f

    goto :goto_7
.end method

.method facts()Landroid/view/View;
    .registers 14

    .prologue
    const/high16 v4, 0x40c00000    # 6.0f

    const v7, -0xff5111

    const/4 v6, 0x2

    const/4 v12, 0x1

    const/4 v1, 0x0

    .line 490
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 491
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {v3, v0, v2, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 492
    const/16 v0, 0x12

    invoke-virtual {p0, v0, v1, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->glass(IZI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 493
    const/4 v0, 0x3

    new-array v4, v0, [[Ljava/lang/String;

    new-array v0, v6, [Ljava/lang/String;

    const-string v2, "25"

    aput-object v2, v0, v1

    const-string v2, "\u043c\u0438\u043d\u0443\u0442\u0438, \u043b\u0435\u0433\u043d\u0430\u043b"

    aput-object v2, v0, v12

    aput-object v0, v4, v1

    new-array v0, v6, [Ljava/lang/String;

    const-string v2, "3"

    aput-object v2, v0, v1

    const-string v2, "\u0437\u043e\u043d\u0438 \u043d\u0430 \u0441\u043c\u0435\u043d\u0438"

    aput-object v2, v0, v12

    aput-object v0, v4, v12

    new-array v0, v6, [Ljava/lang/String;

    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    array-length v2, v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v2, "\u0433\u043e\u0442\u043e\u0432\u0438 \u0446\u0435\u043b\u0438"

    aput-object v2, v0, v12

    aput-object v0, v4, v6

    .line 494
    const/4 v0, 0x3

    new-array v5, v0, [I

    aput v7, v5, v1

    const v0, -0x29e074

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-static {v7, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v0

    aput v0, v5, v12

    const v0, -0x29e074

    aput v0, v5, v6

    move v0, v1

    .line 495
    :goto_70
    array-length v2, v4

    if-ge v0, v2, :cond_cd

    .line 496
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 497
    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 498
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    aget-object v2, v4, v0

    aget-object v8, v2, v1

    const/high16 v9, 0x41f00000    # 30.0f

    aget v10, v5, v0

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v11, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v2, :cond_c9

    const v2, 0x3dcccccd    # 0.1f

    :goto_93
    invoke-static {v10, v11, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v2

    invoke-static {v7, v8, v9, v2, v12}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 499
    const/16 v7, 0x11

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 500
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 501
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    aget-object v7, v4, v0

    aget-object v7, v7, v12

    const/high16 v8, 0x41300000    # 11.0f

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v2, v7, v8, v9, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 502
    const/16 v7, 0x11

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 503
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 504
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 495
    add-int/lit8 v0, v0, 0x1

    goto :goto_70

    .line 498
    :cond_c9
    const v2, 0x3e99999a    # 0.3f

    goto :goto_93

    .line 506
    :cond_cd
    return-object v3
.end method

.method fillStrip(Lcom/isaigu/gymapp/bodytech/DwArt$Strip;Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 745
    if-nez p2, :cond_8

    .line 746
    new-array v0, v0, [I

    iput-object v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    .line 757
    :goto_7
    return-void

    .line 749
    :cond_8
    invoke-virtual {p2}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->minutesArray()[I

    move-result-object v1

    iput-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    .line 750
    iget-object v1, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v1, v1

    new-array v1, v1, [I

    iput-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->colors:[I

    .line 751
    iget-object v1, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v1, v1

    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->names:[Ljava/lang/String;

    .line 752
    :goto_1c
    iget-object v1, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v1, v1

    if-ge v0, v1, :cond_40

    .line 753
    iget-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->colors:[I

    iget-object v2, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v2

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    aput v2, v1, v0

    .line 754
    iget-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->names:[Ljava/lang/String;

    iget-object v2, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v2, v2, v0

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->kind:I

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->shortName(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    .line 752
    add-int/lit8 v0, v0, 0x1

    goto :goto_1c

    .line 756
    :cond_40
    invoke-virtual {p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->invalidate()V

    goto :goto_7
.end method

.method glass(IZI)Landroid/graphics/drawable/GradientDrawable;
    .registers 9

    .prologue
    .line 1705
    if-eqz p2, :cond_44

    .line 1706
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v0, 0x2

    new-array v3, v0, [I

    const/4 v4, 0x0

    .line 1707
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_3e

    const/16 v0, 0x4a

    :goto_12
    invoke-static {p3, v0}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v0

    aput v0, v3, v4

    const/4 v4, 0x1

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_41

    const/16 v0, 0x14

    :goto_21
    invoke-static {p3, v0}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v0

    aput v0, v3, v4

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1708
    const/high16 v0, 0x40000000    # 2.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-virtual {v1, v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    move-object v0, v1

    .line 1714
    :goto_34
    int-to-float v1, p1

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1715
    return-object v0

    .line 1707
    :cond_3e
    const/16 v0, 0x2e

    goto :goto_12

    :cond_41
    const/16 v0, 0xc

    goto :goto_21

    .line 1710
    :cond_44
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1711
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1712
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_34
.end method

.method go(I)V
    .registers 7

    .prologue
    const/4 v4, 0x3

    const/4 v3, -0x1

    const/4 v2, 0x0

    .line 336
    iput p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    .line 337
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    .line 338
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 339
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 340
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 341
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    .line 342
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    .line 343
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    .line 344
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    .line 345
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    .line 346
    const/4 v0, 0x0

    :goto_2b
    if-ge v0, v4, :cond_3c

    .line 347
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aput-object v2, v1, v0

    .line 348
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aput-object v2, v1, v0

    .line 349
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aput-object v2, v1, v0

    .line 346
    add-int/lit8 v0, v0, 0x1

    goto :goto_2b

    .line 352
    :cond_3c
    packed-switch p1, :pswitch_data_7a

    .line 357
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildDone()Landroid/view/View;

    move-result-object v0

    .line 359
    :goto_43
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->content:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 360
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->enter(Landroid/view/View;)V

    .line 361
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateHeader()V

    .line 362
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownState:I

    .line 363
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownCur:I

    .line 364
    if-ne p1, v4, :cond_64

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    .line 365
    :cond_64
    return-void

    .line 353
    :pswitch_65
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildClient()Landroid/view/View;

    move-result-object v0

    goto :goto_43

    .line 354
    :pswitch_6a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildGoal()Landroid/view/View;

    move-result-object v0

    goto :goto_43

    .line 355
    :pswitch_6f
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildZones()Landroid/view/View;

    move-result-object v0

    goto :goto_43

    .line 356
    :pswitch_74
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildRun()Landroid/view/View;

    move-result-object v0

    goto :goto_43

    .line 352
    nop

    :pswitch_data_7a
    .packed-switch 0x0
        :pswitch_65
        :pswitch_6a
        :pswitch_6f
        :pswitch_74
    .end packed-switch
.end method

.method gradient(FII)Landroid/graphics/drawable/GradientDrawable;
    .registers 8

    .prologue
    .line 1691
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v2, 0x2

    new-array v2, v2, [I

    const/4 v3, 0x0

    aput p2, v2, v3

    const/4 v3, 0x1

    aput p3, v2, v3

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1692
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1693
    return-object v0
.end method

.method gradientOval(II)Landroid/graphics/drawable/GradientDrawable;
    .registers 8

    .prologue
    const/4 v4, 0x1

    .line 1697
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v2, 0x2

    new-array v2, v2, [I

    const/4 v3, 0x0

    aput p1, v2, v3

    aput p2, v2, v4

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1698
    invoke-virtual {v0, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1699
    return-object v0
.end method

.method hide()V
    .registers 3

    .prologue
    .line 200
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hiding:Z

    .line 201
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tick:Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 204
    :try_start_a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    if-eqz v0, :cond_19

    .line 205
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 206
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_19} :catch_1d

    .line 210
    :cond_19
    :goto_19
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hiding:Z

    .line 211
    return-void

    .line 208
    :catch_1d
    move-exception v0

    goto :goto_19
.end method

.method hintView()Landroid/widget/TextView;
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 378
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, ""

    const/high16 v2, 0x41600000    # 14.0f

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v0, v1, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    .line 379
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 380
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 381
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 382
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 383
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    return-object v0
.end method

.method info()V
    .registers 8

    .prologue
    .line 1566
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "Deep Wave \u2014 \u043a\u0430\u043a \u0434\u0435\u0439\u0441\u0442\u0432\u0430"

    const-string v2, "Aussie \u0442\u043e\u043a \u00b7 \u043a\u043e\u0440\u0435\u043c, \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435, \u0431\u0435\u0434\u0440\u0430 \u00b7 \u043f\u0430\u0441\u0438\u0432\u043d\u043e"

    const/16 v3, 0x3ac

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v1

    .line 1567
    const-string v0, "\u0422\u043e\u043a\u044a\u0442"

    const-string v2, "\u0421\u0438\u043d\u0443\u0441\u043e\u0438\u0434\u0430\u043b\u0435\u043d \u0442\u043e\u043a \u0441 \u0447\u0435\u0441\u0442\u043e\u0442\u0430 1 kHz (4 kHz \u0432 \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u043d\u0435\u0442\u043e), \u043f\u043e\u0434\u0430\u0434\u0435\u043d \u043d\u0430 \u043a\u0440\u0430\u0442\u043a\u0438 \u043f\u0430\u043a\u0435\u0442\u0438 \u2014 \u0430\u0432\u0441\u0442\u0440\u0430\u043b\u0438\u0439\u0441\u043a\u0438\u044f\u0442 (Aussie) \u0442\u043e\u043a \u043d\u0430 Alex Ward, La Trobe University. \u041f\u0440\u0438 kHz \u043a\u043e\u0436\u0430\u0442\u0430 \u043f\u0440\u043e\u043f\u0443\u0441\u043a\u0430 \u0442\u043e\u043a\u0430 \u043f\u043e-\u043b\u0435\u0441\u043d\u043e, \u0430 \u043f\u0430\u043a\u0435\u0442\u0438\u0442\u0435 \u043e\u0442 2\u20134 ms \u0434\u0430\u0432\u0430\u0442 \u043d\u0430\u0439-\u0433\u043e\u043b\u044f\u043c\u0430\u0442\u0430 \u0441\u0438\u043b\u0430 (4 ms) \u0438\u043b\u0438 \u043d\u0430\u0439-\u0433\u043e\u043b\u044f\u043c \u043a\u043e\u043c\u0444\u043e\u0440\u0442 (2 ms) \u043e\u0442 kHz \u0442\u043e\u043a\u043e\u0432\u0435\u0442\u0435. \u0420\u0438\u0442\u044a\u043c\u044a\u0442 \u043d\u0430 \u043f\u0430\u043a\u0435\u0442\u0438\u0442\u0435 (2\u201380 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430) \u0440\u0435\u0448\u0430\u0432\u0430 \u043a\u0430\u043a\u0432\u043e \u043f\u0440\u0430\u0432\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u044a\u0442: \u043f\u043e\u0442\u0440\u0435\u043f\u0432\u0430\u043d\u0435, \u0432\u0438\u0431\u0440\u0430\u0446\u0438\u044f \u0438\u043b\u0438 \u043f\u044a\u043b\u043d\u043e \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435. \u041a\u043e\u0441\u0442\u044e\u043c\u044a\u0442 \u0434\u0430\u0432\u0430 \u0435\u0434\u043d\u0430 \u0444\u043e\u0440\u043c\u0430 \u043d\u0430 \u0442\u043e\u043a\u0430 \u043d\u0430 \u0432\u0441\u0438\u0447\u043a\u0438 \u0437\u043e\u043d\u0438, \u0430 \u0441\u0438\u043b\u0430\u0442\u0430 \u2014 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u043e\u0442\u0434\u0435\u043b\u043d\u043e."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1572
    const-string v0, "\u0415\u0434\u043d\u0430 \u0437\u043e\u043d\u0430 \u043d\u0430\u0432\u0435\u0434\u043d\u044a\u0436"

    const-string v2, "\u0417\u043e\u043d\u0438\u0442\u0435 \u043d\u0438\u043a\u043e\u0433\u0430 \u043d\u0435 \u0440\u0430\u0431\u043e\u0442\u044f\u0442 \u0435\u0434\u043d\u043e\u0432\u0440\u0435\u043c\u0435\u043d\u043d\u043e: \u0440\u0435\u0434\u0443\u0432\u0430\u0442 \u0441\u0435 \u043e\u0442 \u043a\u043e\u043b\u044f\u043d\u043e\u0442\u043e \u043d\u0430\u0433\u043e\u0440\u0435 \u2014 \u0431\u0435\u0434\u0440\u0430, \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435, \u043a\u043e\u0440\u0435\u043c \u2014 \u0441 \u043f\u043e\u043b\u043e\u0432\u0438\u043d \u0441\u0435\u043a\u0443\u043d\u0434\u0430 \u043f\u0430\u0443\u0437\u0430 \u043c\u0435\u0436\u0434\u0443 \u0442\u044f\u0445, \u0430 \u043f\u043e\u0447\u0438\u0432\u0430\u0449\u0430\u0442\u0430 \u0437\u043e\u043d\u0430 \u0435 \u0438\u0437\u043a\u043b\u044e\u0447\u0435\u043d\u0430. \u041a\u043e\u0441\u0442\u044e\u043c\u044a\u0442 \u043d\u044f\u043c\u0430 \u0433\u0430\u043b\u0432\u0430\u043d\u0438\u0447\u043d\u043e \u0440\u0430\u0437\u0434\u0435\u043b\u044f\u043d\u0435 \u043c\u0435\u0436\u0434\u0443 \u043a\u0430\u043d\u0430\u043b\u0438\u0442\u0435 \u0438 \u043f\u0440\u0438 Aussie \u0442\u043e\u043a\u0430 \u043f\u0430\u043a\u0435\u0442\u0438\u0442\u0435 \u043d\u0430 \u0437\u043e\u043d\u0438\u0442\u0435, \u043f\u0443\u0441\u043d\u0430\u0442\u0438 \u0437\u0430\u0435\u0434\u043d\u043e, \u0441\u0435 \u0437\u0430\u0441\u0442\u044a\u043f\u0432\u0430\u0442 \u043f\u0440\u0435\u0437 \u0446\u044f\u043b\u043e\u0442\u043e \u0432\u0440\u0435\u043c\u0435 \u2014 \u0442\u043e\u043a\u044a\u0442 \u0431\u0438 \u043c\u0438\u043d\u0430\u0432\u0430\u043b \u0438 \u043c\u0435\u0436\u0434\u0443 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438 \u043d\u0430 \u0440\u0430\u0437\u043b\u0438\u0447\u043d\u0438 \u0437\u043e\u043d\u0438 (\u043f\u0430\u0440\u0435\u043d\u0435 \u0432 \u0435\u0434\u043d\u0430 \u0442\u043e\u0447\u043a\u0430, \u043d\u0435\u0440\u0430\u0432\u043d\u0430 \u0441\u0438\u043b\u0430). \u041d\u0430 \u0441\u043c\u0435\u043d\u0438 \u0432\u0441\u0435\u043a\u0438 \u0442\u043e\u043a \u0441\u0435 \u0437\u0430\u0442\u0432\u0430\u0440\u044f \u0441\u0430\u043c\u043e \u043c\u0435\u0436\u0434\u0443 \u0441\u0432\u043e\u0438\u0442\u0435 \u0434\u0432\u0430 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0430. \u0412\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430 \u043f\u043e\u043b\u0443\u0447\u0430\u0432\u0430 \u043f\u044a\u043b\u043d\u043e\u0442\u043e \u0441\u0438 \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435 \u0438 \u043f\u043e\u0447\u0438\u0432\u043a\u0430\u0442\u0430, \u043a\u043e\u044f\u0442\u043e \u0444\u0438\u0437\u0438\u043e\u043b\u043e\u0433\u0438\u044f\u0442\u0430 \u0438\u0441\u043a\u0430 (\u043b\u0438\u0444\u0442: 6 \u0441 \u0440\u0430\u0431\u043e\u0442\u0430, \u2265 12 \u0441 \u043f\u043e\u0447\u0438\u0432\u043a\u0430)."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1578
    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwModel;->KIND:[Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    array-length v3, v2

    const/4 v0, 0x0

    :goto_1e
    if-ge v0, v3, :cond_55

    aget-object v4, v2, v0

    .line 1579
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v4, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->name:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "  \u00b7  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->spec()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "  \u00b7  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->rhythm()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v4, v4, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->why:Ljava/lang/String;

    invoke-virtual {p0, v1, v5, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1578
    add-int/lit8 v0, v0, 0x1

    goto :goto_1e

    .line 1581
    :cond_55
    const-string v0, "\u0421\u0438\u043b\u0430\u0442\u0430"

    const-string v2, "\u0412\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430 \u0438\u043c\u0430 \u0441\u0432\u043e\u044f \u0441\u0438\u043b\u0430, \u0432\u0434\u0438\u0433\u0430\u043d\u0430 \u043f\u043e \u0443\u0441\u0435\u0449\u0430\u043d\u0435\u0442\u043e \u043d\u0430 \u043a\u043b\u0438\u0435\u043d\u0442\u0430: \u0434\u0432\u0438\u0433\u0430\u0442\u0435\u043b\u043d\u0438\u0442\u0435 \u0444\u0430\u0437\u0438 \u2014 \u201e\u043d\u0430\u0439-\u0441\u0438\u043b\u043d\u043e\u0442\u043e \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435, \u043a\u043e\u0435\u0442\u043e \u0441\u0435 \u0442\u044a\u0440\u043f\u0438 \u0441\u043f\u043e\u043a\u043e\u0439\u043d\u043e, \u0431\u0435\u0437 \u0431\u043e\u043b\u043a\u0430 \u0438 \u043f\u0430\u0440\u0435\u043d\u0435\u201c; \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u043d\u0435\u0442\u043e \u2014 \u0441\u0430\u043c\u043e \u0438\u0437\u0442\u0440\u044a\u043f\u0432\u0430\u043d\u0435. Deep Wave \u043f\u043e\u043c\u043d\u0438 \u0441\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430 \u0437\u0430 \u0432\u0441\u0435\u043a\u0438 \u0432\u0438\u0434 \u0444\u0430\u0437\u0430 \u0438 \u0441\u043b\u0435\u0434\u0432\u0430\u0449\u0438\u044f \u043f\u044a\u0442 \u0437\u0430\u043f\u043e\u0447\u0432\u0430 \u043c\u0430\u043b\u043a\u043e \u043f\u043e-\u043d\u0438\u0441\u043a\u043e \u043e\u0442 \u043d\u0435\u044f. \u0423\u0441\u0438\u043b\u0432\u0430\u043d\u0435\u0442\u043e \u043d\u0430 \u043a\u0430\u043d\u0430\u043b\u0430 \u043e\u0442 \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u041a\u043e\u0441\u0442\u044e\u043c bodytech \u0441\u0435 \u043f\u0440\u0438\u043b\u0430\u0433\u0430 \u043e\u0442\u0433\u043e\u0440\u0435."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1585
    const-string v0, "\u041a\u0443\u0440\u0441 \u0438 \u043f\u043e\u0447\u0438\u0432\u043a\u0430"

    const-string v2, "\u0414\u0432\u0438\u0433\u0430\u0442\u0435\u043b\u043d\u0438\u0442\u0435 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0438 \u2014 \u043f\u0440\u0435\u0437 \u043f\u043e\u043d\u0435 48 \u0447\u0430\u0441\u0430 (\u043c\u0443\u0441\u043a\u0443\u043b\u044a\u0442 \u0443\u043a\u0440\u0435\u043f\u0432\u0430 \u0432 \u043f\u043e\u0447\u0438\u0432\u043a\u0430\u0442\u0430), \u201e\u0410\u043d\u0442\u0438\u0435\u0439\u0434\u0436\u0438\u043d\u0433\u201c \u2014 \u043f\u0440\u0435\u0437 72; \u201e\u0414\u0440\u0435\u043d\u0430\u0436\u201c \u2014 \u0438 \u043f\u0440\u0435\u0437 \u0434\u0435\u043d. \u041f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430\u0442\u0430 \u0441\u0435 \u0431\u0440\u043e\u0438 \u0437\u0430 \u043a\u0443\u0440\u0441\u0430 \u043e\u0442 60 % \u043e\u0442 \u043f\u043b\u0430\u043d\u0430."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1587
    const-string v0, "\u041a\u0430\u043a\u0432\u043e \u0435 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e"

    const-string v2, "\u0415\u043b\u0435\u043a\u0442\u0440\u043e\u0441\u0442\u0438\u043c\u0443\u043b\u0430\u0446\u0438\u044f\u0442\u0430 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e \u0443\u0432\u0435\u043b\u0438\u0447\u0430\u0432\u0430 \u0441\u0438\u043b\u0430\u0442\u0430, \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430\u0442\u0430 \u043c\u0430\u0441\u0430 \u0438 \u0441\u0438\u043d\u0442\u0435\u0437\u0430 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0435\u043d \u043f\u0440\u043e\u0442\u0435\u0438\u043d, \u0443\u0441\u0438\u043b\u0432\u0430 \u0432\u0435\u043d\u043e\u0437\u043d\u0438\u044f \u0438 \u043b\u0438\u043c\u0444\u043d\u0438\u044f \u043e\u0442\u0442\u043e\u043a \u0438 (\u0441 \u0443\u043f\u0440\u0430\u0436\u043d\u0435\u043d\u0438\u044f) \u043f\u0440\u0438\u0431\u0438\u0440\u0430 \u0434\u0438\u0430\u0441\u0442\u0430\u0437\u0430\u0442\u0430 \u0441\u043b\u0435\u0434 \u0440\u0430\u0436\u0434\u0430\u043d\u0435. kHz \u0442\u043e\u043a\u044a\u0442 \u043d\u0435 \u0435 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e \u043f\u043e-\u0441\u0438\u043b\u0435\u043d \u043e\u0442 \u043e\u0431\u0438\u043a\u043d\u043e\u0432\u0435\u043d\u0438\u0442\u0435 \u0438\u043c\u043f\u0443\u043b\u0441\u0438 \u2014 \u0441\u0440\u0430\u0432\u043d\u0438\u043c \u0435, \u0441 \u043f\u043e-\u0433\u043e\u043b\u044f\u043c \u043a\u043e\u043c\u0444\u043e\u0440\u0442 \u043f\u0440\u0438 2.5\u20134 kHz. \u041a\u043e\u043b\u0430\u0433\u0435\u043d\u044a\u0442 \u0438 \u0446\u0435\u043b\u0443\u043b\u0438\u0442\u044a\u0442 \u2014 \u043f\u043e\u0434\u043a\u0440\u0435\u043f\u0435\u043d\u0438 \u043d\u0435\u043f\u0440\u044f\u043a\u043e (\u043a\u0440\u044a\u0432\u043e\u0442\u043e\u043a, \u0434\u0440\u0435\u043d\u0430\u0436, \u043c\u0435\u0445\u0430\u043d\u0438\u0447\u0435\u043d \u0441\u0442\u0438\u043c\u0443\u043b). \u041c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u043d\u0435 \u0441\u0435 \u0442\u043e\u043f\u044f\u0442 \u043b\u043e\u043a\u0430\u043b\u043d\u043e. Deep Wave \u0435 \u043a\u043e\u0437\u043c\u0435\u0442\u0438\u0447\u043d\u0430 \u0438 \u0443\u0435\u043b\u043d\u0435\u0441 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430, \u043d\u0435 \u043b\u0435\u0447\u0435\u043d\u0438\u0435."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1592
    const-string v0, "\u041f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u044f"

    const-string v2, "\u041f\u0435\u0439\u0441\u043c\u0435\u0439\u043a\u044a\u0440, \u0434\u0435\u0444\u0438\u0431\u0440\u0438\u043b\u0430\u0442\u043e\u0440 \u0438\u043b\u0438 \u0434\u0440\u0443\u0433 \u0438\u043c\u043f\u043b\u0430\u043d\u0442\u0438\u0440\u0430\u043d \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u043d\u0435\u043d \u0443\u0440\u0435\u0434\n\u0411\u0440\u0435\u043c\u0435\u043d\u043d\u043e\u0441\u0442\n\u0415\u043f\u0438\u043b\u0435\u043f\u0441\u0438\u044f\n\u0422\u0440\u043e\u043c\u0431\u043e\u0437\u0430 \u0441\u0435\u0433\u0430 \u0438\u043b\u0438 \u0432 \u043c\u0438\u043d\u0430\u043b\u043e\u0442\u043e (\u043a\u0440\u0430\u043a\u0430\u0442\u0430)\n\u0410\u043a\u0442\u0438\u0432\u043d\u043e \u043e\u043d\u043a\u043e\u043b\u043e\u0433\u0438\u0447\u043d\u043e \u0437\u0430\u0431\u043e\u043b\u044f\u0432\u0430\u043d\u0435\n\u0422\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u0430, \u043e\u0441\u0442\u0440\u043e \u0432\u044a\u0437\u043f\u0430\u043b\u0435\u043d\u0438\u0435 \u0438\u043b\u0438 \u0438\u043d\u0444\u0435\u043a\u0446\u0438\u044f\n\u041c\u0435\u0442\u0430\u043b\u0435\u043d \u0438\u043c\u043f\u043b\u0430\u043d\u0442 \u0432 \u0437\u043e\u043d\u0430\u0442\u0430 \u043d\u0430 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438\u0442\u0435\n\u0420\u0430\u043d\u0430, \u0435\u043a\u0437\u0435\u043c\u0430, \u0438\u0437\u0433\u0430\u0440\u044f\u043d\u0435 \u0438\u043b\u0438 \u043f\u0440\u044f\u0441\u043d\u0430 \u043e\u043f\u0435\u0440\u0430\u0446\u0438\u044f \u0432 \u0437\u043e\u043d\u0430\u0442\u0430\n\u041d\u0435\u043a\u043e\u043d\u0442\u0440\u043e\u043b\u0438\u0440\u0430\u043d\u043e \u0432\u0438\u0441\u043e\u043a\u043e \u043a\u0440\u044a\u0432\u043d\u043e \u0438\u043b\u0438 \u0441\u044a\u0440\u0434\u0435\u0447\u043d\u043e \u0437\u0430\u0431\u043e\u043b\u044f\u0432\u0430\u043d\u0435\n\u041d\u0430\u0440\u0443\u0448\u0435\u043d\u0430 \u0447\u0443\u0432\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u043d\u043e\u0441\u0442 \u043d\u0430 \u043a\u043e\u0436\u0430\u0442\u0430 \u0432 \u0437\u043e\u043d\u0430\u0442\u0430"

    const-string v3, "\n"

    const-string v4, " \u00b7 "

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1593
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    .line 1594
    return-void
.end method

.method lastLevel(I)I
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 894
    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_b

    move v0, v1

    .line 899
    :goto_a
    return v0

    .line 895
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->sessions(J)Ljava/util/List;

    move-result-object v3

    .line 896
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    :goto_1a
    if-ltz v2, :cond_3d

    .line 897
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->prog:Ljava/lang/String;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v4, v4, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->levels:[I

    aget v0, v0, p1

    goto :goto_a

    .line 896
    :cond_39
    add-int/lit8 v0, v2, -0x1

    move v2, v0

    goto :goto_1a

    :cond_3d
    move v0, v1

    .line 899
    goto :goto_a
.end method

.method pickClient(Lcom/isaigu/gymapp/bean/TrainUser;)V
    .registers 10

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 588
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_42

    if-eqz p1, :cond_42

    iget-wide v4, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v4, v6

    if-nez v0, :cond_42

    move v3, v1

    .line 589
    :goto_11
    if-nez p1, :cond_44

    .line 590
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    .line 591
    const-string v0, "\u0413\u043e\u0441\u0442"

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    .line 592
    iput-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    .line 598
    :goto_1d
    iput-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    .line 599
    if-nez v3, :cond_2d

    .line 600
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->ongoing(J)Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 601
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    .line 603
    :cond_2d
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_3e

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->sex:I

    if-ne v0, v1, :cond_3e

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    if-nez v0, :cond_3e

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 604
    :cond_3e
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    .line 605
    return-void

    :cond_42
    move v3, v2

    .line 588
    goto :goto_11

    .line 594
    :cond_44
    iget-wide v4, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iput-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    .line 595
    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    .line 596
    iget-object v0, p1, Lcom/isaigu/gymapp/bean/TrainUser;->gender:Lcom/isaigu/gymapp/bean/Gender;

    sget-object v4, Lcom/isaigu/gymapp/bean/Gender;->Male:Lcom/isaigu/gymapp/bean/Gender;

    if-eq v0, v4, :cond_58

    move v0, v1

    :goto_55
    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    goto :goto_1d

    :cond_58
    move v0, v2

    goto :goto_55
.end method

.method pill(Ljava/lang/String;ZI)Landroid/widget/TextView;
    .registers 10

    .prologue
    const/high16 v4, 0x41800000    # 16.0f

    const/high16 v5, 0x41b00000    # 22.0f

    const/4 v3, 0x0

    .line 1033
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v2, 0x41600000    # 14.0f

    if-eqz p2, :cond_43

    const/4 v0, -0x1

    :goto_c
    invoke-static {v1, p1, v2, v0, p2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1034
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1035
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v1, v0, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1036
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1037
    if-eqz p2, :cond_48

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p3, v0, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 1038
    :goto_2f
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    int-to-float v3, v3

    .line 1037
    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1039
    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 1040
    return-object v1

    .line 1033
    :cond_43
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_c

    .line 1038
    :cond_48
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/16 v3, 0x66

    invoke-static {p3, v3}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-static {v0, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto :goto_2f
.end method

.method planCard()Landroid/view/View;
    .registers 9

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 820
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->card()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 821
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 822
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 823
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041a\u0430\u043a \u043c\u0438\u043d\u0430\u0432\u0430\u0442 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->minutes:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u043c\u0438\u043d\u0443\u0442\u0438"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41700000    # 15.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v2, v3, v4, v5, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 825
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->tag:Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41300000    # 11.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    invoke-static {v2, v3, v4, v5, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 826
    const v3, 0x3df5c28f    # 0.12f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 827
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 828
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 829
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    .line 830
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->fillStrip(Lcom/isaigu/gymapp/bodytech/DwArt$Strip;Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V

    .line 831
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v4, 0x42180000    # 38.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 832
    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 833
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 834
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v4, v4, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v0

    .line 835
    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_100

    if-lez v0, :cond_100

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-lt v0, v2, :cond_de

    const-string v0, "\u041a\u0443\u0440\u0441\u044a\u0442 \u0435 \u043c\u0438\u043d\u0430\u0442 \u00b7 \u043f\u043e\u0434\u0434\u0440\u044a\u0436\u043a\u0430"

    .line 837
    :goto_aa
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "  \u00b7  "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->perWeek:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v3, 0x41400000    # 12.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v2, v0, v3, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 838
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v0, v6, v2, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 839
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 840
    return-object v1

    .line 835
    :cond_de
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041c\u0438\u043d\u0430\u0442\u0438 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u043e\u0442 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_aa

    .line 836
    :cond_100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041a\u0443\u0440\u0441 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0438"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_aa
.end method

.method postpartumCard()Landroid/view/View;
    .registers 16

    .prologue
    const/4 v9, 0x4

    const/4 v14, -0x2

    const/high16 v13, 0x42300000    # 44.0f

    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 903
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->card()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 904
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppWeeks(J)I

    move-result v5

    .line 905
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppCsection(J)Z

    move-result v6

    .line 906
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    if-ltz v5, :cond_c7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0421\u043b\u0435\u0434 \u0440\u0430\u0436\u0434\u0430\u043d\u0435\u0442\u043e: "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->weeks(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    if-eqz v6, :cond_c3

    const-string v0, " \u00b7 \u0441\u0435\u043a\u0446\u0438\u043e"

    :goto_35
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 907
    :goto_3d
    const/high16 v7, 0x41800000    # 16.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    .line 906
    invoke-static {v2, v0, v7, v8, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 908
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v2, "\u041e\u0442 6-\u0430\u0442\u0430 \u0441\u0435\u0434\u043c\u0438\u0446\u0430 \u0438 \u0441 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435 \u043e\u0442 \u043b\u0435\u043a\u0430\u0440; \u0441\u043b\u0435\u0434 \u0441\u0435\u043a\u0446\u0438\u043e \u043a\u043e\u0440\u0435\u043c\u044a\u0442 \u2014 \u043e\u0442 12-\u0430\u0442\u0430."

    const/high16 v7, 0x41400000    # 12.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v0, v2, v7, v8, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 910
    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/high16 v7, 0x41200000    # 10.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    invoke-virtual {v0, v1, v2, v1, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 911
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 912
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 913
    new-array v8, v9, [Ljava/lang/String;

    const-string v0, "\u043f\u043e\u0434 6 \u0441\u0435\u0434\u043c."

    aput-object v0, v8, v1

    const-string v0, "6\u201312 \u0441\u0435\u0434\u043c."

    aput-object v0, v8, v3

    const/4 v0, 0x2

    const-string v2, "3\u20136 \u043c\u0435\u0441."

    aput-object v2, v8, v0

    const/4 v0, 0x3

    const-string v2, "\u043d\u0430\u0434 6 \u043c\u0435\u0441."

    aput-object v2, v8, v0

    .line 914
    new-array v9, v9, [I

    fill-array-data v9, :array_10e

    move v0, v1

    .line 915
    :goto_8a
    array-length v2, v8

    if-ge v0, v2, :cond_cd

    .line 916
    if-ltz v5, :cond_cb

    invoke-static {v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->bucket(I)I

    move-result v2

    if-ne v2, v0, :cond_cb

    move v2, v3

    .line 917
    :goto_96
    aget-object v10, v8, v0

    iget-object v11, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v11, v11, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    invoke-virtual {p0, v10, v2, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v2

    .line 918
    new-instance v10, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v11, 0x12

    aget v12, v9, v0

    invoke-direct {v10, p0, v11, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 919
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v11

    invoke-direct {v10, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 920
    const/high16 v11, 0x41000000    # 8.0f

    invoke-virtual {p0, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 921
    invoke-virtual {v7, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 915
    add-int/lit8 v0, v0, 0x1

    goto :goto_8a

    .line 906
    :cond_c3
    const-string v0, ""

    goto/16 :goto_35

    .line 907
    :cond_c7
    const-string v0, "\u041a\u043e\u0433\u0430 \u0431\u0435\u0448\u0435 \u0440\u0430\u0436\u0434\u0430\u043d\u0435\u0442\u043e?"

    goto/16 :goto_3d

    :cond_cb
    move v2, v1

    .line 916
    goto :goto_96

    .line 923
    :cond_cd
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v6, :cond_108

    const-string v0, "\u2713 "

    :goto_d6
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u0421\u0435\u043a\u0446\u0438\u043e"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    invoke-virtual {p0, v0, v6, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v0

    .line 924
    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v5, 0x13

    if-eqz v6, :cond_10b

    :goto_f2
    invoke-direct {v2, p0, v5, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 925
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v1, v14, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 926
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 927
    return-object v4

    .line 923
    :cond_108
    const-string v0, ""

    goto :goto_d6

    :cond_10b
    move v1, v3

    .line 924
    goto :goto_f2

    .line 914
    nop

    :array_10e
    .array-data 4
        0x3
        0x9
        0x12
        0x24
    .end array-data
.end method

.method programCard(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)Landroid/view/View;
    .registers 14

    .prologue
    .line 678
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-ne v0, p1, :cond_12e

    const/4 v0, 0x1

    .line 679
    :goto_5
    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v3, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 680
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 681
    const/16 v1, 0x10

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 682
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-virtual {v4, v1, v2, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 683
    const/16 v1, 0x14

    iget v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->glass(IZI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-static {v1, v2, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 684
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x7

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->indexOf(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)I

    move-result v5

    invoke-direct {v1, p0, v2, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 685
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 686
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget v5, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->glyph:I

    iget v6, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    invoke-direct {v1, v2, v5, v6}, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;-><init>(Landroid/content/Context;II)V

    .line 687
    iput-boolean v0, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->solid:Z

    .line 688
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42580000    # 54.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/high16 v6, 0x42580000    # 54.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 689
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 690
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 691
    const/16 v1, 0x50

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 692
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v6, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->name:Ljava/lang/String;

    const/high16 v7, 0x41880000    # 17.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v9, 0x1

    invoke-static {v1, v6, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 693
    const/4 v6, 0x1

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 694
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 695
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 696
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->tag:Ljava/lang/String;

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x41300000    # 11.0f

    iget v9, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v10, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v1, :cond_131

    const v1, 0x3e4ccccd    # 0.2f

    :goto_cd
    invoke-static {v9, v10, v1}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v1

    const/4 v9, 0x1

    invoke-static {v6, v7, v8, v1, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 698
    const v1, 0x3df5c28f    # 0.12f

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 699
    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x40000000    # 2.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    invoke-virtual {v6, v1, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 700
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 701
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 702
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->result:Ljava/lang/String;

    const/high16 v7, 0x41500000    # 13.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    const/4 v9, 0x0

    invoke-static {v1, v2, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 703
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 704
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 705
    const/4 v2, 0x0

    const/high16 v7, 0x40800000    # 4.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    const/4 v8, 0x0

    const/high16 v9, 0x40800000    # 4.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    invoke-virtual {v1, v2, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 706
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 707
    const-string v1, ""

    .line 708
    const/4 v2, 0x0

    :goto_122
    const/4 v7, 0x3

    if-ge v2, v7, :cond_158

    .line 709
    iget-object v7, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->zones:[Z

    aget-boolean v7, v7, v2

    if-nez v7, :cond_133

    .line 708
    :goto_12b
    add-int/lit8 v2, v2, 0x1

    goto :goto_122

    .line 678
    :cond_12e
    const/4 v0, 0x0

    goto/16 :goto_5

    .line 696
    :cond_131
    const/4 v1, 0x0

    goto :goto_cd

    .line 710
    :cond_133
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_155

    const-string v1, " \u00b7 "

    :goto_144
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v7, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v7, v7, v2

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_12b

    :cond_155
    const-string v1, ""

    goto :goto_144

    .line 712
    :cond_158
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  \u00b7  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->minutes:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u043c\u0438\u043d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 713
    iget-wide v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v10, 0x0

    cmp-long v2, v8, v10

    if-lez v2, :cond_1a8

    .line 714
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v7, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v2, v8, v9, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v2

    .line 715
    if-lez v2, :cond_1a8

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, "  \u00b7  "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v1, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-lt v2, v1, :cond_259

    const-string v1, "\u043a\u0443\u0440\u0441 \u2713"

    :goto_1a0
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 717
    :cond_1a8
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v7, 0x41400000    # 12.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    const/4 v9, 0x0

    invoke-static {v2, v1, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 718
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 719
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 720
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 721
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 722
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 723
    invoke-virtual {v4, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 724
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v5, -0x1

    invoke-direct {v1, v2, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 725
    if-eqz v0, :cond_258

    .line 726
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "i"

    const/high16 v2, 0x41600000    # 14.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v5, 0x1

    invoke-static {v0, v1, v2, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 727
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 728
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_274

    const v0, 0x33ffffff

    :goto_1fe
    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v0, v2, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 729
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v2, 0x8

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->indexOf(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)I

    move-result v4

    invoke-direct {v0, p0, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 730
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/16 v5, 0x35

    invoke-direct {v0, v2, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 731
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 732
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 733
    invoke-virtual {v3, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 734
    const/high16 v0, 0x41000000    # 8.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    const/4 v1, 0x0

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v6, v0, v1, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 736
    :cond_258
    return-object v3

    .line 715
    :cond_259
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_1a0

    .line 728
    :cond_274
    const v0, 0x1a0b2348

    goto :goto_1fe
.end method

.method programInfo(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V
    .registers 11

    .prologue
    .line 1597
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->tag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->result:Ljava/lang/String;

    const/16 v3, 0x384

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v1

    .line 1598
    const-string v0, "\u0417\u0430 \u043a\u043e\u0433\u043e"

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->forWhom:Ljava/lang/String;

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1599
    const-string v0, "\u041a\u0430\u043a \u0434\u0435\u0439\u0441\u0442\u0432\u0430"

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->how:Ljava/lang/String;

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1600
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1601
    iget-object v3, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v4, v3

    const/4 v0, 0x0

    :goto_3c
    if-ge v0, v4, :cond_8e

    aget-object v5, v3, v0

    .line 1602
    iget v6, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->minutes:I

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u043c\u0438\u043d  "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v7

    iget-object v7, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "  \u2014  "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v7

    invoke-virtual {v7}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->spec()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 1603
    invoke-virtual {v5}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v5

    iget-object v7, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->zones:[Z

    invoke-static {v7}, Lcom/isaigu/gymapp/bodytech/DwModel;->count([Z)I

    move-result v7

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v8}, Lcom/isaigu/gymapp/bodytech/DwStore;->smooth()Z

    move-result v8

    invoke-virtual {v5, v7, v8}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->rhythm(IZ)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1601
    add-int/lit8 v0, v0, 0x1

    goto :goto_3c

    .line 1605
    :cond_8e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0424\u0430\u0437\u0438 \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->minutes:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u043c\u0438\u043d"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1606
    const-string v0, "\u041a\u0430\u043a\u0432\u043e \u0435 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e"

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->evidence:Ljava/lang/String;

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1607
    const-string v0, "\u041a\u0443\u0440\u0441"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0438, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->perWeek:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "; \u043c\u0435\u0436\u0434\u0443 \u0434\u0432\u0435 \u2014 \u043f\u043e\u043d\u0435 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->gapH:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u0447\u0430\u0441\u0430."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1608
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    .line 1609
    return-void
.end method

.method reshow(Landroid/app/Activity;)V
    .registers 4

    .prologue
    .line 190
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 196
    :goto_c
    return-void

    .line 191
    :cond_d
    if-eqz p1, :cond_11

    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    .line 192
    :cond_11
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->show()V
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_14} :catch_15

    goto :goto_c

    .line 193
    :catch_15
    move-exception v0

    .line 194
    const-string v1, "DwScreen.reshow"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c
.end method

.method round(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 8

    .prologue
    const/high16 v5, 0x41b00000    # 22.0f

    .line 282
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v1, 0x41880000    # 17.0f

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v3, 0x1

    invoke-static {v0, p1, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 283
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 284
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-static {v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 285
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 286
    return-object v0
.end method

.method safetyCard()Landroid/view/View;
    .registers 14

    .prologue
    const/high16 v12, 0x41000000    # 8.0f

    const/4 v1, 0x1

    const/high16 v11, 0x42200000    # 40.0f

    const/4 v10, -0x2

    const/4 v2, 0x0

    .line 940
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->card()Landroid/widget/LinearLayout;

    move-result-object v5

    .line 941
    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-lez v0, :cond_b9

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->contraOk(J)Z

    move-result v0

    if-eqz v0, :cond_b9

    move v0, v1

    .line 942
    :goto_1e
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 943
    const/16 v3, 0x10

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 944
    iget-boolean v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    if-eqz v3, :cond_bc

    const-string v3, "\u2298  \u0418\u043c\u0430 \u043f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u0435 \u2014 \u0434\u043d\u0435\u0441 \u0431\u0435\u0437 Deep Wave"

    .line 947
    :goto_2f
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v8, 0x41700000    # 15.0f

    iget-boolean v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    if-eqz v4, :cond_e3

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->danger:I

    :goto_3b
    invoke-static {v7, v3, v8, v4, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 948
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v2, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 949
    const-string v3, "\u0421\u043f\u0438\u0441\u044a\u043a\u044a\u0442  \u24d8"

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->accent:I

    invoke-virtual {p0, v3, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v3

    .line 950
    new-instance v4, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v7, 0x10

    invoke-direct {v4, p0, v7, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 951
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    invoke-direct {v4, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 952
    if-nez v0, :cond_f1

    iget-boolean v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    if-nez v3, :cond_f1

    .line 953
    const-string v3, "\u0418\u043c\u0430"

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->danger:I

    invoke-virtual {p0, v3, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v3

    .line 954
    new-instance v4, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v7, 0x11

    invoke-direct {v4, p0, v7, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 955
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v1, v10, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 956
    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 957
    invoke-virtual {v6, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 965
    :cond_95
    :goto_95
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 966
    if-nez v0, :cond_b8

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    if-nez v0, :cond_b8

    .line 967
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "\u041f\u0435\u0439\u0441\u043c\u0435\u0439\u043a\u044a\u0440, \u0431\u0440\u0435\u043c\u0435\u043d\u043d\u043e\u0441\u0442, \u0435\u043f\u0438\u043b\u0435\u043f\u0441\u0438\u044f, \u0442\u0440\u043e\u043c\u0431\u043e\u0437\u0430, \u043e\u043d\u043a\u043e\u043b\u043e\u0433\u0438\u044f, \u043c\u0435\u0442\u0430\u043b \u0432 \u0437\u043e\u043d\u0430\u0442\u0430\u2026 \u0410\u043a\u043e \u043d\u044f\u043c\u0430 \u043d\u0438\u0449\u043e \u2014 \u0431\u0443\u0442\u043e\u043d\u044a\u0442 \u0437\u0430 \u0441\u0442\u0430\u0440\u0442 \u0433\u043e \u043f\u043e\u0442\u0432\u044a\u0440\u0436\u0434\u0430\u0432\u0430."

    const/high16 v3, 0x41400000    # 12.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v0, v1, v3, v4, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 969
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 970
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 972
    :cond_b8
    return-object v5

    :cond_b9
    move v0, v2

    .line 941
    goto/16 :goto_1e

    .line 945
    :cond_bc
    if-eqz v0, :cond_df

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u2713  \u0411\u0435\u0437 \u043f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u044f \u00b7 \u043f\u0440\u043e\u0432\u0435\u0440\u0435\u043d\u043e "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v4, v8, v9}, Lcom/isaigu/gymapp/bodytech/DwStore;->contraAt(J)J

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->day(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_2f

    .line 946
    :cond_df
    const-string v3, "\u0418\u043c\u0430 \u043b\u0438 \u043d\u0435\u0449\u043e \u043e\u0442 \u0441\u043f\u0438\u0441\u044a\u043a\u0430 \u043d\u0430 \u043f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u044f\u0442\u0430?"

    goto/16 :goto_2f

    .line 947
    :cond_e3
    if-eqz v0, :cond_eb

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->go:I

    goto/16 :goto_3b

    :cond_eb
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto/16 :goto_3b

    .line 958
    :cond_f1
    iget-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    if-eqz v1, :cond_95

    .line 959
    const-string v1, "\u0413\u0440\u0435\u0448\u043a\u0430, \u043d\u044f\u043c\u0430"

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->accent:I

    invoke-virtual {p0, v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v1

    .line 960
    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v4, 0x11

    invoke-direct {v3, p0, v4, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 961
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v3, v10, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 962
    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 963
    invoke-virtual {v6, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_95
.end method

.method sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 1631
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v2, 0x41700000    # 15.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v4, 0x1

    invoke-static {v0, p2, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 1632
    iget-object v0, p1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-nez v0, :cond_3f

    move v0, v1

    :goto_15
    const/high16 v3, 0x40800000    # 4.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {v2, v1, v0, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1633
    iget-object v0, p1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1634
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v2, 0x41600000    # 14.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v0, p3, v2, v3, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1635
    const/high16 v1, 0x40400000    # 3.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1636
    iget-object v1, p1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1637
    return-void

    .line 1632
    :cond_3f
    const/high16 v0, 0x41800000    # 16.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    goto :goto_15
.end method

.method show()V
    .registers 10

    .prologue
    const/4 v8, 0x0

    const/high16 v4, 0x41d00000    # 26.0f

    const/high16 v5, 0x41600000    # 14.0f

    const/high16 v7, 0x41200000    # 10.0f

    const/4 v6, -0x1

    .line 154
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const v2, 0x103000a

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    .line 155
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 156
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 157
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 159
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 160
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    .line 161
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 162
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42700000    # 60.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->content:Landroid/widget/FrameLayout;

    .line 164
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v6, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 165
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 166
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 167
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    .line 169
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 170
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42800000    # 64.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 173
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 174
    if-eqz v0, :cond_ce

    .line 175
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->bgTop:I

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 176
    invoke-virtual {v0, v6, v6}, Landroid/view/Window;->setLayout(II)V

    .line 178
    :cond_ce
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0, v8}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 179
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 180
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Dismiss;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Dismiss;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 181
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildHeader()V

    .line 182
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    .line 183
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsFullscreen;->showDialog(Landroid/app/Dialog;)V

    .line 184
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tick:Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 185
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tick:Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 186
    return-void
.end method

.method showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V
    .registers 4

    .prologue
    .line 1640
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const v1, 0x3f666666    # 0.9f

    invoke-static {v0, p1, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->fitHeight(Landroid/app/Activity;Lcom/isaigu/gymapp/widget/XemsUi$Shell;F)V

    .line 1641
    iget-object v0, p1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsFullscreen;->showDialog(Landroid/app/Dialog;)V

    .line 1642
    return-void
.end method

.method smoothNote(Z)Ljava/lang/String;
    .registers 4

    .prologue
    .line 1015
    if-nez p1, :cond_5

    const-string v0, "\u041a\u0440\u0430\u0442\u043a\u0438 \u043f\u0440\u0430\u0432\u0438 \u0440\u0430\u043c\u043f\u0438 \u2014 \u043d\u0430\u0439-\u0431\u044a\u0440\u0437\u0438\u044f\u0442 \u0442\u043b\u0430\u0441\u044a\u043a (\u0434\u0440\u0435\u043d\u0430\u0436, \u0431\u044a\u0440\u0437\u0438 \u0441\u0442\u044f\u0433\u0430\u043d\u0438\u044f); \u043f\u043e-\u0440\u044f\u0437\u043a\u043e \u0443\u0441\u0435\u0449\u0430\u043d\u0435."

    .line 1022
    :goto_4
    return-object v0

    .line 1016
    :cond_5
    const-string v0, "drain"

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1017
    const-string v0, "\u041c\u0435\u043a\u043e \u043d\u0430\u0440\u0430\u0441\u0442\u0432\u0430\u043d\u0435 1\u20131,5 \u0441. \u0417\u0430 \u0434\u0440\u0435\u043d\u0430\u0436\u0430 \u201e\u0421\u0442\u0435\u0433\u043d\u0430\u0442\u043e\u201c \u0438\u0437\u0442\u043b\u0430\u0441\u043a\u0432\u0430 \u043c\u0430\u043b\u043a\u043e \u043f\u043e-\u0441\u0438\u043b\u043d\u043e \u2014 \u0438\u0437\u0431\u0435\u0440\u0438 \u0433\u043e, \u0430\u043a\u043e \u0441\u0435 \u0442\u044a\u0440\u043f\u0438."

    goto :goto_4

    .line 1019
    :cond_14
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->postpartum:Z

    if-nez v0, :cond_26

    const-string v0, "core"

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 1020
    :cond_26
    const-string v0, "\u041c\u0435\u043a\u043e \u043d\u0430\u0440\u0430\u0441\u0442\u0432\u0430\u043d\u0435 1\u20131,5 \u0441, \u043f\u043e-\u0434\u044a\u043b\u0433\u043e \u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0435; \u0431\u044a\u0440\u0437\u0438\u0442\u0435 \u0441\u0442\u044f\u0433\u0430\u043d\u0438\u044f \u0441\u0442\u0430\u0432\u0430\u0442 \u043f\u043e-\u043c\u0435\u043a\u0438."

    goto :goto_4

    .line 1022
    :cond_29
    const-string v0, "\u041c\u0435\u043a\u043e \u043d\u0430\u0440\u0430\u0441\u0442\u0432\u0430\u043d\u0435 \u0438 \u0441\u043f\u0430\u0434 1\u20131,5 \u0441, \u0437\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0435\u0442\u043e \u0435 \u043f\u043e-\u0434\u044a\u043b\u0433\u043e \u2014 \u0441\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u0435\u0444\u0435\u043a\u0442\u0430 \u043e\u0441\u0442\u0430\u0432\u0430."

    goto :goto_4
.end method

.method startRun()V
    .registers 5

    .prologue
    .line 1078
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    .line 1079
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->blocker()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 1080
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    .line 1089
    :goto_d
    return-void

    .line 1083
    :cond_e
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_27

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->contraOk(J)Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->setContraOk(J)V

    .line 1084
    :cond_27
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    .line 1085
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->wave()I

    move-result v1

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->wave:I

    .line 1086
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->smooth()Z

    move-result v1

    iput-boolean v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    .line 1087
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->start()V

    .line 1088
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_d
.end method

.method status(J)Ljava/lang/String;
    .registers 10

    .prologue
    .line 558
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwStore;->last(J)Lcom/isaigu/gymapp/bodytech/DwStore$Entry;

    move-result-object v0

    .line 559
    if-nez v0, :cond_b

    const-string v0, "\u041d\u043e\u0432 \u0432 Deep Wave"

    .line 566
    :cond_a
    :goto_a
    return-object v0

    .line 560
    :cond_b
    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->prog:Ljava/lang/String;

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwModel;->byId(Ljava/lang/String;)Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    move-result-object v0

    .line 561
    if-nez v0, :cond_16

    const-string v0, "Deep Wave"

    goto :goto_a

    .line 562
    :cond_16
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v1, p1, p2, v2}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v1

    .line 563
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->tag:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-lt v1, v3, :cond_67

    const-string v0, "\u043a\u0443\u0440\u0441\u044a\u0442 \u0435 \u0437\u0430\u0432\u044a\u0440\u0448\u0435\u043d"

    :goto_35
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 564
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v1, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwStore;->readyAt(J)J

    move-result-wide v2

    .line 565
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    cmp-long v1, v2, v4

    if-lez v1, :cond_a

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 \u043f\u043e\u0447\u0438\u0432\u0430 \u0434\u043e "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->when(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 563
    :cond_67
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u043e\u0442 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_35
.end method

.method stepBtn(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 10

    .prologue
    const v5, -0xff5111

    const/high16 v4, 0x41600000    # 14.0f

    .line 1231
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v2, 0x41d00000    # 26.0f

    if-lez p3, :cond_3b

    const/4 v0, -0x1

    :goto_c
    const/4 v3, 0x1

    invoke-static {v1, p1, v2, v0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1232
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1233
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 1234
    if-lez p3, :cond_40

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    int-to-float v0, v0

    const v2, -0x29e074

    const v3, 0x3f0ccccd    # 0.55f

    invoke-static {v5, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v2

    invoke-virtual {p0, v0, v5, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->gradient(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    :goto_2f
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1236
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Step;

    invoke-direct {v0, p0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen$Step;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;I)V

    invoke-static {v1, v0, p3}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 1237
    return-object v1

    .line 1231
    :cond_3b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_c

    .line 1235
    :cond_40
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_5d

    const v0, 0x1fffffff

    :goto_49
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-static {v0, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto :goto_2f

    :cond_5d
    const v0, 0x120b2348

    goto :goto_49
.end method

.method style(Landroid/widget/TextView;I)V
    .registers 9

    .prologue
    const v5, -0xff5111

    const/high16 v4, 0x41e00000    # 28.0f

    const/4 v3, 0x0

    .line 1661
    const/4 v0, -0x1

    .line 1662
    packed-switch p2, :pswitch_data_72

    .line 1677
    :pswitch_a
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-static {v3, v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 1678
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    .line 1681
    :goto_21
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1682
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1683
    return-void

    .line 1664
    :pswitch_31
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const v2, -0x29e074

    const v3, 0x3f266666    # 0.65f

    invoke-static {v5, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v2

    invoke-virtual {p0, v1, v5, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->gradient(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    goto :goto_21

    .line 1667
    :pswitch_45
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->go:I

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    goto :goto_21

    .line 1670
    :pswitch_53
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->danger:I

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    goto :goto_21

    .line 1673
    :pswitch_61
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 1674
    const v0, -0xe4ed00

    .line 1675
    goto :goto_21

    .line 1662
    :pswitch_data_72
    .packed-switch 0x0
        :pswitch_31
        :pswitch_45
        :pswitch_a
        :pswitch_53
        :pswitch_61
    .end packed-switch
.end method

.method sub(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 6

    .prologue
    .line 372
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v1, 0x41600000    # 14.0f

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    const/4 v3, 0x0

    invoke-static {v0, p1, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 373
    const/4 v1, 0x0

    const v2, 0x3f933333    # 1.15f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 374
    return-object v0
.end method

.method tile(Lcom/isaigu/gymapp/bean/TrainUser;I)Landroid/view/View;
    .registers 13

    .prologue
    const/high16 v9, 0x42500000    # 52.0f

    const/high16 v4, 0x41600000    # 14.0f

    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 531
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_ca

    iget-wide v0, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_ca

    move v0, v6

    .line 532
    :goto_13
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 533
    const/16 v1, 0x10

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 534
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v8, v1, v7, v2, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 535
    const/16 v1, 0x12

    const v2, -0xff5111

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->glass(IZI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 536
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 537
    invoke-static {v8}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 538
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lcom/isaigu/gymapp/bean/TrainUser;->iconUrl:Ljava/lang/String;

    iget-wide v4, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-direct/range {v0 .. v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    .line 539
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 540
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 541
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41800000    # 16.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v1, v2, v3, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 542
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 543
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 544
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 545
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-wide v2, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-virtual {p0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->status(J)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41500000    # 13.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v1, v2, v3, v4, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 546
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 547
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 548
    const/high16 v2, 0x40a00000    # 5.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v1, v7, v2, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 549
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 550
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v7, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 551
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 552
    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 553
    return-object v8

    :cond_ca
    move v0, v7

    .line 531
    goto/16 :goto_13
.end method

.method tiles(Landroid/widget/LinearLayout;Ljava/util/List;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/high16 v8, 0x42a80000    # 84.0f

    const/high16 v7, 0x41200000    # 10.0f

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    .line 510
    const/4 v0, 0x0

    move v4, v2

    .line 511
    :goto_9
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_64

    .line 512
    rem-int/lit8 v1, v4, 0x3

    if-nez v1, :cond_8e

    .line 513
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 514
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    if-nez v4, :cond_61

    move v0, v2

    :goto_1e
    invoke-static {v3, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v3, v1

    .line 516
    :goto_26
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    .line 517
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-direct {v5, v2, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 518
    rem-int/lit8 v1, v4, 0x3

    if-lez v1, :cond_4b

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 519
    :cond_4b
    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->tile(Lcom/isaigu/gymapp/bean/TrainUser;I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v3, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 511
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    move-object v0, v3

    goto :goto_9

    .line 514
    :cond_61
    const/16 v0, 0xa

    goto :goto_1e

    .line 521
    :cond_64
    if-eqz v0, :cond_8d

    .line 522
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    rem-int/lit8 v1, v1, 0x3

    :goto_6c
    if-lez v1, :cond_8d

    const/4 v3, 0x3

    if-ge v1, v3, :cond_8d

    .line 523
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v3, v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 524
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 525
    new-instance v4, Landroid/view/View;

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 522
    add-int/lit8 v1, v1, 0x1

    goto :goto_6c

    .line 528
    :cond_8d
    return-void

    :cond_8e
    move-object v3, v0

    goto :goto_26
.end method

.method title(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 6

    .prologue
    .line 368
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v1, 0x41c00000    # 24.0f

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v3, 0x1

    invoke-static {v0, p1, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    return-object v0
.end method

.method toZones()V
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 1072
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwRun;->load(Lcom/isaigu/gymapp/bodytech/DwModel$Program;J)V

    move v0, v1

    .line 1073
    :goto_b
    const/4 v2, 0x3

    if-ge v0, v2, :cond_1d

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1a

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aput-boolean v1, v2, v0

    :cond_1a
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 1074
    :cond_1d
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    .line 1075
    return-void
.end method

.method toggleZone(I)V
    .registers 7

    .prologue
    const/4 v4, 0x2

    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 1058
    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-ne v2, v4, :cond_22

    .line 1059
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_e

    .line 1068
    :cond_d
    :goto_d
    return-void

    .line 1060
    :cond_e
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v3, v3, p1

    if-nez v3, :cond_20

    :goto_1a
    aput-boolean v0, v2, p1

    .line 1061
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_d

    :cond_20
    move v0, v1

    .line 1060
    goto :goto_1a

    .line 1062
    :cond_22
    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_d

    .line 1063
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v2, v2, p1

    if-eqz v2, :cond_d

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwRun;->hasChannel(I)Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_d

    .line 1064
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v2, v2, p1

    if-eqz v2, :cond_4b

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneCount()I

    move-result v2

    if-eq v2, v0, :cond_d

    .line 1065
    :cond_4b
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v3, v3, p1

    if-nez v3, :cond_5d

    :goto_57
    aput-boolean v0, v2, p1

    .line 1066
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto :goto_d

    :cond_5d
    move v0, v1

    .line 1065
    goto :goto_57
.end method

.method updateHeader()V
    .registers 16

    .prologue
    const v14, -0xff5111

    const/high16 v13, 0x41800000    # 16.0f

    const/4 v3, 0x1

    const/4 v1, 0x3

    const/4 v4, 0x0

    .line 290
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 291
    new-array v9, v1, [Ljava/lang/String;

    const-string v0, "\u041a\u043b\u0438\u0435\u043d\u0442"

    aput-object v0, v9, v4

    const-string v0, "\u0426\u0435\u043b"

    aput-object v0, v9, v3

    const/4 v0, 0x2

    const-string v2, "\u0417\u043e\u043d\u0438 \u0438 \u0441\u0442\u0430\u0440\u0442"

    aput-object v2, v9, v0

    .line 292
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v2, 0x2

    if-le v0, v2, :cond_ae

    move v0, v1

    :goto_22
    move v8, v4

    .line 293
    :goto_23
    if-ge v8, v1, :cond_e2

    .line 294
    if-ne v8, v0, :cond_b2

    move v7, v3

    :goto_28
    if-ge v8, v0, :cond_b5

    move v2, v3

    .line 295
    :goto_2b
    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v2, :cond_b8

    const-string v5, "\u2713  "

    :goto_36
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-object v6, v9, v8

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/high16 v12, 0x41600000    # 14.0f

    .line 296
    if-eqz v7, :cond_cf

    const/4 v5, -0x1

    move v6, v5

    :goto_4a
    if-nez v7, :cond_4e

    if-eqz v2, :cond_df

    :cond_4e
    move v5, v3

    .line 295
    :goto_4f
    invoke-static {v10, v11, v12, v6, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 297
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 298
    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    invoke-virtual {v5, v6, v4, v10, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 299
    if-eqz v7, :cond_7d

    const/high16 v6, 0x41900000    # 18.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    int-to-float v6, v6

    const v7, -0x29e074

    const v10, 0x3f19999a    # 0.6f

    invoke-static {v14, v7, v10}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v7

    invoke-virtual {p0, v6, v14, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->gradient(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 300
    :cond_7d
    if-eqz v2, :cond_8e

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-ge v2, v1, :cond_8e

    .line 301
    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    invoke-direct {v2, p0, v1, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 302
    invoke-static {v5}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 304
    :cond_8e
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x42100000    # 36.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    invoke-direct {v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 305
    if-lez v8, :cond_a4

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 306
    :cond_a4
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 293
    add-int/lit8 v2, v8, 0x1

    move v8, v2

    goto/16 :goto_23

    .line 292
    :cond_ae
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    goto/16 :goto_22

    :cond_b2
    move v7, v4

    .line 294
    goto/16 :goto_28

    :cond_b5
    move v2, v4

    goto/16 :goto_2b

    .line 295
    :cond_b8
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v11, v8, 0x1

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v11, "  "

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_36

    .line 296
    :cond_cf
    if-eqz v2, :cond_d8

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    move v6, v5

    goto/16 :goto_4a

    :cond_d8
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    move v6, v5

    goto/16 :goto_4a

    :cond_df
    move v5, v4

    goto/16 :goto_4f

    .line 308
    :cond_e2
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-lt v0, v1, :cond_122

    const/16 v0, 0x8

    :goto_ea
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 309
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_124

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u25cf  "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_108
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 310
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_127

    move v0, v4

    :goto_112
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 311
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-ge v2, v1, :cond_12a

    :goto_11b
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 312
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    .line 313
    return-void

    :cond_122
    move v0, v4

    .line 308
    goto :goto_ea

    .line 309
    :cond_124
    const-string v0, ""

    goto :goto_108

    .line 310
    :cond_127
    const/16 v0, 0x8

    goto :goto_112

    :cond_12a
    move v3, v4

    .line 311
    goto :goto_11b
.end method

.method updateRun()V
    .registers 15

    .prologue
    const/4 v13, 0x3

    const/4 v12, 0x2

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 1249
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-ne v0, v13, :cond_e

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    if-nez v0, :cond_f

    .line 1344
    :cond_e
    :goto_e
    return-void

    .line 1250
    :cond_f
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-ne v0, v13, :cond_1a

    .line 1251
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_e

    .line 1254
    :cond_1a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-nez v0, :cond_24

    .line 1255
    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_e

    .line 1258
    :cond_24
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->kind()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v7

    .line 1259
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v8

    .line 1260
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-wide v10, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iput-wide v10, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->elapsed:D

    .line 1261
    const/4 v1, 0x0

    move v0, v3

    .line 1262
    :goto_3a
    if-ge v0, v13, :cond_49

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v4, v4, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v4, v4, v0

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_3a

    .line 1263
    :cond_49
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->live:F

    .line 1264
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget v1, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->liveColor:I

    .line 1265
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->minutes:[I

    .line 1266
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->invalidate()V

    .line 1267
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-wide v10, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    sub-double v10, v8, v10

    invoke-static {v10, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->clock(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1268
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-ne v0, v12, :cond_176

    const-string v0, "\u041f\u0410\u0423\u0417\u0410"

    :goto_79
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1269
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-ne v0, v12, :cond_18f

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    :goto_88
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1270
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_195

    const-string v0, "\u0421\u0442\u0430\u0440\u0442\u2026"

    :goto_95
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1271
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    iget v4, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_199

    const/high16 v0, 0x3e800000    # 0.25f

    :goto_a8
    invoke-static {v4, v6, v0}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1272
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u043e\u0449\u0435 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v4}, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseLeft()D

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->clock(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "  \u00b7  "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v4}, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneCount()I

    move-result v4

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-boolean v6, v6, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    invoke-virtual {v7, v4, v6}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->rhythm(IZ)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "  \u00b7  "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v7}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->spec()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1273
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    iget-object v1, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->feel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1274
    iget-boolean v0, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->cue:Z

    if-eqz v0, :cond_1b4

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-ne v0, v2, :cond_1b4

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-ltz v0, :cond_1b4

    .line 1275
    iget v0, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/DwRun;->inPhase()D

    move-result-wide v8

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    invoke-static {v0, v8, v9, v1}, Lcom/isaigu/gymapp/bodytech/DwModel;->squeeze(IDZ)Z

    move-result v1

    .line 1276
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v1, :cond_19e

    const-string v0, "\u0421\u0422\u0415\u0413\u041d\u0418  "

    :goto_129
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v6, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v8}, Lcom/isaigu/gymapp/bodytech/DwRun;->inPhase()D

    move-result-wide v8

    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-boolean v10, v10, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    invoke-static {v6, v8, v9, v10}, Lcom/isaigu/gymapp/bodytech/DwModel;->cueLeft(IDZ)I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1277
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    if-eqz v1, :cond_1a1

    iget v0, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    :goto_14e
    const/high16 v6, 0x41900000    # 18.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    int-to-float v6, v6

    invoke-static {v0, v6, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1278
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    if-eqz v1, :cond_1af

    const/4 v0, -0x1

    :goto_161
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1279
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_169
    move v6, v3

    .line 1283
    :goto_16a
    if-ge v6, v13, :cond_3c4

    .line 1284
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v0, v0, v6

    if-nez v0, :cond_1bc

    .line 1283
    :goto_172
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_16a

    .line 1268
    :cond_176
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u043e\u0441\u0442\u0430\u0432\u0430\u0442 \u043e\u0442 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->clock(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_79

    .line 1269
    :cond_18f
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    goto/16 :goto_88

    .line 1270
    :cond_195
    iget-object v0, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->name:Ljava/lang/String;

    goto/16 :goto_95

    .line 1271
    :cond_199
    const v0, 0x3eb33333    # 0.35f

    goto/16 :goto_a8

    .line 1276
    :cond_19e
    const-string v0, "\u041e\u0422\u041f\u0423\u0421\u041d\u0418  "

    goto :goto_129

    .line 1277
    :cond_1a1
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_1ab

    const v0, 0x33ffffff

    goto :goto_14e

    :cond_1ab
    const v0, 0x330b2348

    goto :goto_14e

    .line 1278
    :cond_1af
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_161

    .line 1281
    :cond_1b4
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_169

    .line 1285
    :cond_1bc
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v8, v0, v6

    .line 1286
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v0, v0, v6

    iget v1, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->color:I

    .line 1287
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v0, v0, v6

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v1, v1, v6

    int-to-float v1, v1

    const/high16 v4, 0x42700000    # 60.0f

    div-float/2addr v1, v4

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->level:F

    .line 1288
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v1, v0, v6

    if-eqz v8, :cond_332

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v0, v0, v6

    :goto_1e6
    iput v0, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->live:F

    .line 1289
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v0, v0, v6

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->invalidate()V

    .line 1290
    invoke-static {v6}, Lcom/isaigu/gymapp/bodytech/DwRun;->hasChannel(I)Z

    move-result v0

    if-eqz v0, :cond_335

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v0, v0, v6

    if-eqz v0, :cond_335

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_335

    move v1, v2

    .line 1291
    :goto_204
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownOn:[I

    aget v4, v0, v6

    if-eqz v8, :cond_338

    move v0, v2

    :goto_20b
    if-eq v4, v0, :cond_25a

    .line 1293
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownOn:[I

    if-eqz v8, :cond_33b

    move v0, v2

    :goto_212
    aput v0, v4, v6

    .line 1294
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneBtns:[Landroid/view/View;

    aget-object v4, v0, v6

    if-eqz v8, :cond_33e

    move v0, v3

    :goto_21b
    invoke-virtual {v4, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1295
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v4, v0, v6

    if-eqz v8, :cond_342

    move v0, v3

    :goto_225
    invoke-virtual {v4, v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->setVisibility(I)V

    .line 1296
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v0, v0, v6

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 1297
    if-eqz v8, :cond_346

    move v4, v3

    :goto_235
    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 1298
    if-eqz v8, :cond_349

    move v4, v5

    :goto_23a
    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 1299
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v4, v4, v6

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1300
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    aget-object v4, v0, v6

    if-eqz v8, :cond_34c

    invoke-static {v6}, Lcom/isaigu/gymapp/bodytech/DwRun;->channels(I)Ljava/lang/String;

    move-result-object v0

    :goto_24d
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1302
    if-eqz v8, :cond_362

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v0, v0, v6

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1305
    :cond_25a
    :goto_25a
    if-eqz v8, :cond_2ac

    .line 1307
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v0, v0, v6

    const v4, 0x3ca3d70a    # 0.02f

    cmpl-float v0, v0, v4

    if-lez v0, :cond_374

    move v0, v2

    .line 1308
    :goto_26a
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    aget-object v9, v4, v6

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_377

    const-string v4, "\u25cf  \u0440\u0430\u0431\u043e\u0442\u0438 \u0441\u0435\u0433\u0430"

    :goto_277
    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v10, "  \u00b7  "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v6}, Lcom/isaigu/gymapp/bodytech/DwRun;->channels(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1309
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    aget-object v4, v4, v6

    if-eqz v0, :cond_380

    iget v9, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v10, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_37b

    const v0, 0x3e4ccccd    # 0.2f

    :goto_2a5
    invoke-static {v9, v10, v0}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v0

    :goto_2a9
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1311
    :cond_2ac
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v4, v0, v6

    if-eqz v8, :cond_386

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v9, v9, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v9, v9, v6

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, "%"

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2cb
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1312
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v4, v0, v6

    if-eqz v8, :cond_390

    const/high16 v0, 0x41f00000    # 30.0f

    :goto_2d6
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1313
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v4, v0, v6

    if-eqz v8, :cond_394

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    :goto_2e3
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1314
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v4, v0, v6

    if-eqz v8, :cond_3a0

    move v0, v5

    :goto_2ed
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1315
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v1, v0, v6

    if-eqz v8, :cond_3ab

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v0, v0, v6

    const v4, 0x3d4ccccd    # 0.05f

    cmpl-float v0, v0, v4

    if-lez v0, :cond_3ab

    .line 1316
    iget v0, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    const/high16 v4, 0x41a00000    # 20.0f

    const/high16 v8, 0x42400000    # 48.0f

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v9, v9, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v9, v9, v6

    mul-float/2addr v8, v9

    add-float/2addr v4, v8

    float-to-int v4, v4

    invoke-static {v0, v4}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v0

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    int-to-float v4, v4

    iget v8, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    const/16 v9, 0x99

    .line 1317
    invoke-static {v8, v9}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v8

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    .line 1316
    invoke-static {v0, v4, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 1315
    :goto_32d
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_172

    .line 1288
    :cond_332
    const/4 v0, 0x0

    goto/16 :goto_1e6

    :cond_335
    move v1, v3

    .line 1290
    goto/16 :goto_204

    :cond_338
    move v0, v3

    .line 1291
    goto/16 :goto_20b

    :cond_33b
    move v0, v3

    .line 1293
    goto/16 :goto_212

    .line 1294
    :cond_33e
    const/16 v0, 0x8

    goto/16 :goto_21b

    .line 1295
    :cond_342
    const/16 v0, 0x8

    goto/16 :goto_225

    .line 1297
    :cond_346
    const/4 v4, -0x2

    goto/16 :goto_235

    .line 1298
    :cond_349
    const/4 v4, 0x0

    goto/16 :goto_23a

    .line 1300
    :cond_34c
    if-eqz v1, :cond_352

    const-string v0, "\u0438\u0437\u043a\u043b\u044e\u0447\u0435\u043d\u0430 \u00b7 \u0434\u043e\u043a\u043e\u0441\u043d\u0438, \u0437\u0430 \u0434\u0430 \u044f \u0432\u043a\u043b\u044e\u0447\u0438\u0448"

    goto/16 :goto_24d

    .line 1301
    :cond_352
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v0, v0, v6

    if-eqz v0, :cond_35e

    const-string v0, "\u043d\u044f\u043c\u0430 \u043a\u0430\u043d\u0430\u043b"

    goto/16 :goto_24d

    :cond_35e
    const-string v0, "\u043d\u0435 \u0435 \u0432 \u0442\u0430\u0437\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430"

    goto/16 :goto_24d

    .line 1303
    :cond_362
    if-eqz v1, :cond_25a

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v0, v0, v6

    new-instance v4, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v9, 0xa

    invoke-direct {v4, p0, v9, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto/16 :goto_25a

    :cond_374
    move v0, v3

    .line 1307
    goto/16 :goto_26a

    .line 1308
    :cond_377
    const-string v4, "\u043f\u043e\u0447\u0438\u0432\u0430"

    goto/16 :goto_277

    .line 1309
    :cond_37b
    const v0, 0x3ecccccd    # 0.4f

    goto/16 :goto_2a5

    :cond_380
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    goto/16 :goto_2a9

    .line 1311
    :cond_386
    if-eqz v1, :cond_38c

    const-string v0, "+"

    goto/16 :goto_2cb

    :cond_38c
    const-string v0, ""

    goto/16 :goto_2cb

    .line 1312
    :cond_390
    const/high16 v0, 0x41b00000    # 22.0f

    goto/16 :goto_2d6

    .line 1313
    :cond_394
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/16 v9, 0x99

    invoke-static {v0, v9}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v0

    goto/16 :goto_2e3

    .line 1314
    :cond_3a0
    if-eqz v1, :cond_3a6

    const/high16 v0, 0x3f400000    # 0.75f

    goto/16 :goto_2ed

    :cond_3a6
    const v0, 0x3ecccccd    # 0.4f

    goto/16 :goto_2ed

    .line 1318
    :cond_3ab
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    int-to-float v4, v4

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    invoke-static {v0, v4, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto/16 :goto_32d

    .line 1320
    :cond_3c4
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-wide v4, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iput-wide v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->elapsed:D

    .line 1321
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    .line 1322
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->invalidate()V

    .line 1323
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-ne v0, v12, :cond_444

    move v0, v2

    .line 1324
    :goto_3e0
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_402

    .line 1325
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_446

    const-string v1, "\u25b6  \u041f\u0440\u043e\u0434\u044a\u043b\u0436\u0438"

    :goto_3ea
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1326
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_449

    :goto_3f1
    invoke-virtual {p0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->style(Landroid/widget/TextView;I)V

    .line 1327
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    if-eqz v0, :cond_44b

    const/16 v0, 0xd

    :goto_3fc
    invoke-direct {v2, p0, v0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1329
    :cond_402
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_426

    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_426

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-lez v0, :cond_426

    .line 1330
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    .line 1331
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    const-string v1, "\u25a0  \u041a\u0440\u0430\u0439"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1333
    :cond_426
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    .line 1334
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    if-eqz v0, :cond_44e

    .line 1335
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1336
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_e

    :cond_444
    move v0, v3

    .line 1323
    goto :goto_3e0

    .line 1325
    :cond_446
    const-string v1, "\u275a\u275a  \u041f\u0430\u0443\u0437\u0430"

    goto :goto_3ea

    .line 1326
    :cond_449
    const/4 v2, 0x4

    goto :goto_3f1

    .line 1327
    :cond_44b
    const/16 v0, 0xc

    goto :goto_3fc

    .line 1338
    :cond_44e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v0

    .line 1339
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  \u00b7  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-lez v3, :cond_4e9

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "  \u00b7  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "-\u0430 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_498
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1340
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-ltz v0, :cond_4ec

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    add-int/lit8 v0, v0, 0x1

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwRun;->n:I

    if-ge v0, v3, :cond_4ec

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "  \u00b7  \u043f\u043e\u0441\u043b\u0435: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    add-int/lit8 v4, v4, 0x1

    aget-object v3, v3, v4

    invoke-virtual {v3}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v3

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->name:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4d3
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1339
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1341
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_e

    .line 1339
    :cond_4e9
    const-string v0, ""

    goto :goto_498

    .line 1340
    :cond_4ec
    const-string v0, ""

    goto :goto_4d3
.end method

.method updateSuit()V
    .registers 5

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 316
    new-array v2, v0, [I

    .line 317
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/bodytech/BtBridge;->connectedMac(Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    .line 318
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-eqz v3, :cond_1b

    aget v2, v2, v1

    if-ne v2, v0, :cond_1b

    :goto_14
    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->training:Z

    .line 319
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    if-nez v0, :cond_1d

    .line 331
    :goto_1a
    return-void

    :cond_1b
    move v0, v1

    .line 318
    goto :goto_14

    .line 320
    :cond_1d
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-nez v0, :cond_32

    .line 321
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    const-string v1, "\u25cb  \u041d\u044f\u043c\u0430 \u043a\u043e\u0441\u0442\u044e\u043c"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 322
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1a

    .line 323
    :cond_32
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->training:Z

    if-eqz v0, :cond_47

    .line 324
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    const-string v1, "\u25cf  \u041d\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 325
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1a

    .line 327
    :cond_47
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x5

    if-lt v0, v1, :cond_80

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x5

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 328
    :goto_5e
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u25cf  \u041a\u043e\u0441\u0442\u044e\u043c \u2026"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 329
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->go:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1a

    .line 327
    :cond_80
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    goto :goto_5e
.end method

.method waveRow()Landroid/view/View;
    .registers 12

    .prologue
    const/high16 v10, 0x42300000    # 44.0f

    const/high16 v9, 0x42200000    # 40.0f

    const/4 v8, -0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 976
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 977
    const/16 v0, 0x10

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 978
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v4, "\u0422\u043e\u043a"

    const/high16 v5, 0x41500000    # 13.0f

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v0, v4, v5, v6, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 979
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-direct {v4, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 980
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwStore;->wave()I

    move-result v4

    .line 981
    const-string v5, "\u223f  \u0421\u0438\u043d\u0443\u0441 \u00b7 Aussie"

    if-ne v4, v1, :cond_129

    move v0, v1

    :goto_37
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->accent:I

    invoke-virtual {p0, v5, v0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v0

    .line 982
    new-instance v5, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v6, 0x14

    invoke-direct {v5, p0, v6, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 983
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-direct {v5, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 984
    const-string v5, "\u2293  \u041a\u0432\u0430\u0434\u0440\u0430\u0442 \u00b7 \u043f\u043e-\u0441\u0438\u043b\u0435\u043d"

    if-nez v4, :cond_12c

    move v0, v1

    :goto_5a
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->accent:I

    invoke-virtual {p0, v5, v0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v0

    .line 985
    new-instance v4, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v5, 0x14

    invoke-direct {v4, p0, v5, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 986
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-direct {v4, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 987
    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 988
    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 989
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 990
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 992
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 993
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 994
    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v3, v2, v4, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 995
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v5, "\u0425\u043e\u0434"

    const/high16 v6, 0x41500000    # 13.0f

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v4, v5, v6, v7, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 996
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-direct {v5, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 997
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v4}, Lcom/isaigu/gymapp/bodytech/DwStore;->smooth()Z

    move-result v4

    .line 998
    const-string v5, "\u3030  \u041f\u043b\u0430\u0432\u043d\u0430 \u0432\u044a\u043b\u043d\u0430"

    const v6, -0x29e074

    invoke-virtual {p0, v5, v4, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v5

    .line 999
    new-instance v6, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v7, 0x18

    invoke-direct {v6, p0, v7, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1000
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1001
    const-string v5, "\u27cb\u27cd  \u0421\u0442\u0435\u0433\u043d\u0430\u0442\u043e"

    if-nez v4, :cond_12f

    :goto_e0
    const v6, -0x29e074

    invoke-virtual {p0, v5, v1, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v1

    .line 1002
    new-instance v5, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v6, 0x18

    invoke-direct {v5, p0, v6, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1003
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-direct {v5, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1004
    const/high16 v6, 0x41000000    # 8.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1005
    invoke-virtual {v3, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1006
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1007
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->smoothNote(Z)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41400000    # 12.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v1, v3, v4, v5, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1008
    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v1, v3, v4, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1009
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1010
    return-object v0

    :cond_129
    move v0, v2

    .line 981
    goto/16 :goto_37

    :cond_12c
    move v0, v2

    .line 984
    goto/16 :goto_5a

    :cond_12f
    move v1, v2

    .line 1001
    goto :goto_e0
.end method

.method zoneControl(I)Landroid/view/View;
    .registers 14

    .prologue
    const/4 v11, 0x1

    const/high16 v10, 0x41200000    # 10.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v8, -0x1

    const/4 v7, 0x0

    .line 1194
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1195
    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1196
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-static {v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1197
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aput-object v0, v1, p1

    .line 1198
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1199
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1200
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1201
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    sget-object v4, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v4, v4, p1

    const/high16 v5, 0x41880000    # 17.0f

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v3, v4, v5, v6, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 1202
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1203
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwRun;->channels(I)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41300000    # 11.0f

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    invoke-static {v3, v4, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 1204
    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v3, v7, v4, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1205
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1206
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    aput-object v3, v4, p1

    .line 1207
    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v4, 0xa

    invoke-direct {v3, p0, v4, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1208
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownOn:[I

    aput v8, v3, p1

    .line 1209
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v7, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1210
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v4, ""

    const/high16 v5, 0x41f00000    # 30.0f

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v3, v4, v5, v6, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, p1

    .line 1211
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v2, v2, p1

    const/high16 v3, 0x428c0000    # 70.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 1212
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v2, v2, p1

    const/16 v3, 0x15

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 1213
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v2, v2, p1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1214
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1215
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v2, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    aput-object v2, v1, p1

    .line 1216
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v1, v8, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1217
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1218
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1219
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v2, v2, p1

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1220
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1221
    const-string v2, "\u2212"

    invoke-virtual {p0, v2, p1, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->stepBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1222
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1223
    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1224
    const-string v3, "+"

    invoke-virtual {p0, v3, p1, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->stepBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1225
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1226
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneBtns:[Landroid/view/View;

    aput-object v1, v2, p1

    .line 1227
    return-object v0
.end method

.method zoneLock(I)Ljava/lang/String;
    .registers 6

    .prologue
    .line 851
    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwRun;->hasChannel(I)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "\u043d\u044f\u043c\u0430 \u043a\u0430\u043d\u0430\u043b \u2014 \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u041a\u043e\u0441\u0442\u044e\u043c bodytech"

    .line 857
    :goto_8
    return-object v0

    .line 852
    :cond_9
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_14

    const-string v0, "\u043d\u0435 \u0435 \u0437\u0430 \u0442\u0430\u0437\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430"

    goto :goto_8

    .line 853
    :cond_14
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->postpartum:Z

    if-eqz v0, :cond_37

    if-nez p1, :cond_37

    .line 854
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppWeeks(J)I

    move-result v0

    .line 855
    if-ltz v0, :cond_37

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppCsection(J)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwModel;->absAllowedPostpartum(IZ)Z

    move-result v0

    if-nez v0, :cond_37

    const-string v0, "\u0441\u043b\u0435\u0434 \u0441\u0435\u043a\u0446\u0438\u043e \u2014 \u043e\u0442 12-\u0442\u0430 \u0441\u0435\u0434\u043c\u0438\u0446\u0430"

    goto :goto_8

    .line 857
    :cond_37
    const/4 v0, 0x0

    goto :goto_8
.end method

.method zoneToggle(I)Landroid/view/View;
    .registers 14

    .prologue
    const/high16 v11, 0x41880000    # 17.0f

    const/high16 v7, 0x41800000    # 16.0f

    const/high16 v10, 0x41400000    # 12.0f

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 861
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v4

    .line 862
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_b2

    if-nez v4, :cond_b2

    move v0, v1

    .line 863
    :goto_17
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 864
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    invoke-virtual {v5, v3, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 865
    const/16 v3, 0x12

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    invoke-virtual {p0, v3, v0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->glass(IZI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/high16 v7, 0x41900000    # 18.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    int-to-float v7, v7

    invoke-static {v3, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 866
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 867
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    sget-object v3, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v8, v3, p1

    if-eqz v4, :cond_b5

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    :goto_60
    invoke-static {v7, v8, v11, v3, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 868
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v2, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 869
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    if-eqz v4, :cond_ba

    const-string v3, "\u2298"

    :goto_75
    if-eqz v0, :cond_c2

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    :goto_7b
    invoke-static {v7, v3, v11, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 870
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 871
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 873
    if-eqz v4, :cond_c7

    move-object v0, v4

    .line 879
    :goto_88
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v1, v0, v10, v3, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 880
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 881
    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 882
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 883
    if-nez v4, :cond_ff

    .line 884
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v1, 0xa

    invoke-direct {v0, p0, v1, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 885
    invoke-static {v5}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 889
    :goto_b1
    return-object v5

    :cond_b2
    move v0, v2

    .line 862
    goto/16 :goto_17

    .line 867
    :cond_b5
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_60

    .line 869
    :cond_ba
    if-eqz v0, :cond_bf

    const-string v3, "\u2713"

    goto :goto_75

    :cond_bf
    const-string v3, "+"

    goto :goto_75

    :cond_c2
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    goto :goto_7b

    .line 876
    :cond_c7
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->lastLevel(I)I

    move-result v0

    .line 877
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwRun;->channels(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-lez v0, :cond_fc

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "  \u00b7  \u043c\u0438\u043d\u0430\u043b\u0438\u044f \u043f\u044a\u0442 "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " %"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_f3
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_88

    :cond_fc
    const-string v0, ""

    goto :goto_f3

    .line 887
    :cond_ff
    const v0, 0x3f19999a    # 0.6f

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    goto :goto_b1
.end method

.method zonesLine()Ljava/lang/String;
    .registers 4

    .prologue
    .line 844
    const-string v0, ""

    .line 845
    const/4 v1, 0x0

    :goto_3
    const/4 v2, 0x3

    if-ge v1, v2, :cond_35

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_2f

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_32

    const-string v0, ", "

    :goto_1f
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_32
    const-string v0, ""

    goto :goto_1f

    .line 846
    :cond_35
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3c

    :goto_3b
    return-object v0

    :cond_3c
    const-string v0, "\u0431\u0435\u0437 \u0437\u043e\u043d\u0438"

    goto :goto_3b
.end method
